
# Acceptance Criteria – Online Grocery Delivery

## 1. Browse Available Grocery Products

### Scenario 1: Successfully display products
- Given the customer opens the grocery product page
- When the application loads the product catalogue
- Then available products are displayed with names, prices and images

### Scenario 2: Empty product catalogue
- Given no grocery products are currently available
- When the customer opens the product page
- Then the application displays "No products available"

## 2. Search Grocery Products

### Scenario 1: Successful search
- Given the customer is on the grocery product page
- When the customer searches for "Milk"
- Then matching milk products are displayed

### Scenario 2: No matching products
- Given the customer is on the grocery product page
- When the customer searches for a product that does not exist
- Then the application displays "No matching products found"

## 3. Filter Products by Category

### Scenario 1: Apply category filter
- Given the catalogue contains multiple categories
- When the customer selects Dairy
- Then only Dairy products are displayed

### Scenario 2: Clear category filter
- Given the customer has selected a category
- When the customer clears the filter
- Then products from all categories are displayed

## 4. Add Products to Cart

### Scenario 1: Successfully add a product
- Given the customer is viewing an available product
- When the customer clicks Add to Cart
- Then the product is added and cart quantity is updated

### Scenario 2: Product unavailable
- Given a product is out of stock
- When the customer attempts to add it to the cart
- Then the application prevents the addition and displays "Out of stock"

## 5. Update Cart Product Quantity

### Scenario 1: Increase quantity
- Given the customer has one product in the cart
- When the customer increases quantity from 1 to 2
- Then the quantity and item subtotal are updated

### Scenario 2: Prevent invalid quantity
- Given the customer has a product with quantity 1
- When the customer attempts to decrease below 1
- Then the application prevents the invalid quantity

