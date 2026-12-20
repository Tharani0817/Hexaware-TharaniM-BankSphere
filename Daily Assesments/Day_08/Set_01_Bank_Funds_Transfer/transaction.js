
// =====================================================
// HEXAWARE DAY 08
// SET 01: BANK FUNDS TRANSFER
// MONGODB 8.0
// =====================================================

use("BankFundsDB");

const session = db.getMongo().startSession();

const bankDB = session.getDatabase("BankFundsDB");

try {

    session.startTransaction();

    const fromAccount = 101;
    const toAccount = 102;
    const amount = 2000;

    // CHECK SOURCE ACCOUNT

    const source = bankDB.accounts.findOne({
        account_id: fromAccount,
        account_status: "Active",
        balance: { $gte: amount }
    });

    if (!source) {
        throw new Error(
            "Source account unavailable or insufficient balance."
        );
    }

    // CHECK DESTINATION ACCOUNT

    const destination = bankDB.accounts.findOne({
        account_id: toAccount,
        account_status: "Active"
    });

    if (!destination) {
        throw new Error("Destination account unavailable.");
    }

    // DEBIT SOURCE

    const debit = bankDB.accounts.updateOne(
        {
            account_id: fromAccount,
            account_status: "Active",
            balance: { $gte: amount }
        },
        {
            $inc: { balance: -amount }
        }
    );

    if (debit.modifiedCount !== 1) {
        throw new Error("Debit operation failed.");
    }

    // CREDIT DESTINATION

    const credit = bankDB.accounts.updateOne(
        {
            account_id: toAccount,
            account_status: "Active"
        },
        {
            $inc: { balance: amount }
        }
    );

    if (credit.modifiedCount !== 1) {
        throw new Error("Credit operation failed.");
    }

    // RECORD TRANSACTION

    bankDB.transactions.insertOne({
        from_account: fromAccount,
        to_account: toAccount,
        amount: amount,
        transaction_type: "Transfer",
        transaction_date: new Date()
    });

    session.commitTransaction();

    print("Bank transfer completed successfully.");

} catch (error) {

    session.abortTransaction();

    print("Transaction aborted: " + error.message);

} finally {

    session.endSession();

}
