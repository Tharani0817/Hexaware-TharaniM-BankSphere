-- Set 3: Capacity guard and admission audit.
-- Guard: reject an INSERT/UPDATE if active admissions would exceed ward capacity.
CREATE OR ALTER TRIGGER dbo.trg_Admissions_CapacityGuard
ON dbo.Admissions
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1
        FROM dbo.Wards w
        INNER JOIN (
            SELECT a.WardID, COUNT_BIG(*) AS OccupiedBeds
            FROM dbo.Admissions a
            WHERE a.AdmissionStatus='Admitted'
            GROUP BY a.WardID
        ) occ ON occ.WardID=w.WardID
        WHERE occ.OccupiedBeds > w.BedCapacity
    )
        THROW 53001, 'Admission rejected: the selected ward has no available beds.', 1;
END;
GO

-- Audit every INSERT, UPDATE and DELETE. Multi-row safe through inserted/deleted joins.
CREATE OR ALTER TRIGGER dbo.trg_Admissions_Audit
ON dbo.Admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AdmissionAudit
        (AdmissionID,ActionType,OldWardID,NewWardID,OldStatus,NewStatus,ChangedAt,ChangedBy)
    SELECT i.AdmissionID,'INSERT',NULL,i.WardID,NULL,i.AdmissionStatus,SYSDATETIME(),ORIGINAL_LOGIN()
    FROM inserted i LEFT JOIN deleted d ON d.AdmissionID=i.AdmissionID
    WHERE d.AdmissionID IS NULL;

    INSERT INTO dbo.AdmissionAudit
        (AdmissionID,ActionType,OldWardID,NewWardID,OldStatus,NewStatus,ChangedAt,ChangedBy)
    SELECT d.AdmissionID,'DELETE',d.WardID,NULL,d.AdmissionStatus,NULL,SYSDATETIME(),ORIGINAL_LOGIN()
    FROM deleted d LEFT JOIN inserted i ON i.AdmissionID=d.AdmissionID
    WHERE i.AdmissionID IS NULL;

    INSERT INTO dbo.AdmissionAudit
        (AdmissionID,ActionType,OldWardID,NewWardID,OldStatus,NewStatus,ChangedAt,ChangedBy)
    SELECT i.AdmissionID,'UPDATE',d.WardID,i.WardID,d.AdmissionStatus,i.AdmissionStatus,
           SYSDATETIME(),ORIGINAL_LOGIN()
    FROM inserted i INNER JOIN deleted d ON d.AdmissionID=i.AdmissionID;
END;
GO
