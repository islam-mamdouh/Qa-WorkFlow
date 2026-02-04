# API TEST SUITE: Atlobha Product & Cart APIs

Base URL: https://staging-api.atlobha.com/api/v1
Total Test Cases: 16
Authentication: Bearer Token (Customer role)

---

## Endpoint 1: Get Product Details — `GET /products/{productId}`

---

### API-TC-001
**Endpoint:** GET /products/{productId}
**Feature:** Retrieve product details with valid ID
**Priority:** High
**Type:** Positive

**AUTHENTICATION:**
- Method: Bearer Token
- Required: Yes (Customer role)

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/12345
Headers:
  Authorization: Bearer {token}
  Accept-Language: ar

**EXPECTED RESPONSE:**
Status Code: 200 OK
Response Time: < 500 ms

Body:
```json
{
  "productId": "12345",
  "nameAr": "لابتوب ديل",
  "nameEn": "Dell Laptop",
  "price": 2999.99,
  "currency": "SAR",
  "inStock": true,
  "category": "Electronics",
  "images": ["url1", "url2"]
}
```

**VALIDATION:**
- ✓ Status code is 200
- ✓ Response time < 500ms
- ✓ All fields present: productId, nameAr, nameEn, price, currency, inStock, category, images
- ✓ Price is a positive number
- ✓ Currency is "SAR"
- ✓ images is an array

**TEST DATA:**
- Valid product ID: 12345
- Valid auth token for customer role

---

### API-TC-002
**Endpoint:** GET /products/{productId}
**Feature:** Retrieve product details with English language header
**Priority:** Medium
**Type:** Positive

**AUTHENTICATION:**
- Method: Bearer Token
- Required: Yes

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/12345
Headers:
  Authorization: Bearer {token}
  Accept-Language: en

**EXPECTED RESPONSE:**
Status Code: 200 OK
Response Time: < 500 ms

**VALIDATION:**
- ✓ Status code is 200
- ✓ nameEn field populated
- ✓ Response structure identical to Arabic request

**TEST DATA:**
- Valid product ID: 12345

---

### API-TC-003
**Endpoint:** GET /products/{productId}
**Feature:** Request non-existent product
**Priority:** High
**Type:** Negative

**AUTHENTICATION:**
- Method: Bearer Token
- Required: Yes

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/999999
Headers:
  Authorization: Bearer {token}
  Accept-Language: ar

**EXPECTED RESPONSE:**
Status Code: 404 Not Found
Response Time: < 300 ms

Body:
```json
{
  "error": "NotFound",
  "messageAr": "المنتج غير موجود",
  "messageEn": "Product not found"
}
```

**VALIDATION:**
- ✓ Status code is 404
- ✓ Error message present in Arabic and English

**TEST DATA:**
- Non-existent product ID: 999999

---

### API-TC-004
**Endpoint:** GET /products/{productId}
**Feature:** Request product without authentication
**Priority:** High
**Type:** Security

**AUTHENTICATION:**
- Method: None
- Required: Yes (but omitted)

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/12345
Headers:
  Accept-Language: ar

**EXPECTED RESPONSE:**
Status Code: 401 Unauthorized
Response Time: < 300 ms

**VALIDATION:**
- ✓ Status code is 401
- ✓ No product data leaked in response

**TEST DATA:**
- No auth token provided

---

### API-TC-005
**Endpoint:** GET /products/{productId}
**Feature:** Request product with invalid/expired token
**Priority:** High
**Type:** Security

**AUTHENTICATION:**
- Method: Bearer Token (invalid)
- Required: Yes

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/12345
Headers:
  Authorization: Bearer invalid_token_abc
  Accept-Language: ar

**EXPECTED RESPONSE:**
Status Code: 401 Unauthorized
Response Time: < 300 ms

**VALIDATION:**
- ✓ Status code is 401
- ✓ No product data returned

**TEST DATA:**
- Invalid token: invalid_token_abc

---

### API-TC-006
**Endpoint:** GET /products/{productId}
**Feature:** Request product with invalid ID format
**Priority:** Medium
**Type:** Negative

**AUTHENTICATION:**
- Method: Bearer Token
- Required: Yes

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/abc!@#
Headers:
  Authorization: Bearer {token}

**EXPECTED RESPONSE:**
Status Code: 400 Bad Request
Response Time: < 300 ms

**VALIDATION:**
- ✓ Status code is 400
- ✓ Error message indicates invalid product ID format

**TEST DATA:**
- Invalid product ID: abc!@#

---

### API-TC-007
**Endpoint:** GET /products/{productId}
**Feature:** SQL injection attempt in product ID
**Priority:** High
**Type:** Security

**AUTHENTICATION:**
- Method: Bearer Token
- Required: Yes

**REQUEST:**
Method: GET
URL: https://staging-api.atlobha.com/api/v1/products/1' OR '1'='1
Headers:
  Authorization: Bearer {token}

**EXPECTED RESPONSE:**
Status Code: 400 Bad Request
Response Time: < 300 ms

**VALIDATION:**
- ✓ Status code is 400 (not 200 or 500)
- ✓ No database error exposed in response
- ✓ Injection blocked

**TEST DATA:**
- Malicious product ID: 1' OR '1'='1

---

## Endpoint 2: Add to Cart — `POST /cart/items`

---

### API-TC-008
**Endpoint:** POST /cart/items
**Feature:** Add product to cart with valid data
**Priority:** High
**Type:** Positive

**AUTHENTICATION:**
- Method: Bearer Token
- Required: Yes (Customer role)

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "12345",
  "quantity": 2
}
```

**EXPECTED RESPONSE:**
Status Code: 201 Created
Response Time: < 500 ms

Body:
```json
{
  "cartItemId": "cart-456",
  "productId": "12345",
  "quantity": 2,
  "addedAt": "2026-01-28T10:00:00Z"
}
```

**VALIDATION:**
- ✓ Status code is 201
- ✓ cartItemId is generated and non-empty
- ✓ productId matches request
- ✓ quantity matches request
- ✓ addedAt is valid ISO 8601 timestamp

**TEST DATA:**
- Valid product ID: 12345
- Quantity: 2

---

### API-TC-009
**Endpoint:** POST /cart/items
**Feature:** Add product with minimum quantity (boundary)
**Priority:** Medium
**Type:** Positive

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "12345",
  "quantity": 1
}
```

**EXPECTED RESPONSE:**
Status Code: 201 Created

**VALIDATION:**
- ✓ Status code is 201
- ✓ quantity is 1 in response

---

### API-TC-010
**Endpoint:** POST /cart/items
**Feature:** Add product with maximum quantity (boundary)
**Priority:** Medium
**Type:** Positive

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "12345",
  "quantity": 10
}
```

**EXPECTED RESPONSE:**
Status Code: 201 Created

**VALIDATION:**
- ✓ Status code is 201
- ✓ quantity is 10 in response

---

### API-TC-011
**Endpoint:** POST /cart/items
**Feature:** Add product with missing quantity field
**Priority:** High
**Type:** Negative

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "12345"
}
```

**EXPECTED RESPONSE:**
Status Code: 400 Bad Request

Body:
```json
{
  "error": "ValidationError",
  "message": "Quantity is required",
  "messageAr": "الكمية مطلوبة",
  "field": "quantity"
}
```

**VALIDATION:**
- ✓ Status code is 400
- ✓ Error identifies missing field
- ✓ Bilingual error messages present
- ✓ Cart not modified

---

### API-TC-012
**Endpoint:** POST /cart/items
**Feature:** Add product with missing productId field
**Priority:** High
**Type:** Negative

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "quantity": 2
}
```

**EXPECTED RESPONSE:**
Status Code: 400 Bad Request

**VALIDATION:**
- ✓ Status code is 400
- ✓ Error identifies missing productId field

---

### API-TC-013
**Endpoint:** POST /cart/items
**Feature:** Add product with quantity exceeding max (boundary)
**Priority:** High
**Type:** Negative

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "12345",
  "quantity": 11
}
```

**EXPECTED RESPONSE:**
Status Code: 400 Bad Request

**VALIDATION:**
- ✓ Status code is 400
- ✓ Error indicates quantity exceeds maximum of 10
- ✓ Cart not modified

---

### API-TC-014
**Endpoint:** POST /cart/items
**Feature:** Add product with quantity zero or negative
**Priority:** Medium
**Type:** Negative

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "12345",
  "quantity": 0
}
```

**EXPECTED RESPONSE:**
Status Code: 400 Bad Request

**VALIDATION:**
- ✓ Status code is 400
- ✓ Error indicates quantity must be at least 1

---

### API-TC-015
**Endpoint:** POST /cart/items
**Feature:** Add non-existent product to cart
**Priority:** High
**Type:** Negative

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Body:
```json
{
  "productId": "999999",
  "quantity": 1
}
```

**EXPECTED RESPONSE:**
Status Code: 404 Not Found

**VALIDATION:**
- ✓ Status code is 404
- ✓ Error indicates product not found
- ✓ Cart not modified

---

### API-TC-016
**Endpoint:** POST /cart/items
**Feature:** Add to cart without authentication
**Priority:** High
**Type:** Security

**REQUEST:**
Method: POST
URL: https://staging-api.atlobha.com/api/v1/cart/items
Headers:
  Content-Type: application/json

Body:
```json
{
  "productId": "12345",
  "quantity": 1
}
```

**EXPECTED RESPONSE:**
Status Code: 401 Unauthorized

**VALIDATION:**
- ✓ Status code is 401
- ✓ Cart not modified
- ✓ No user data leaked

---

## TEST DATA SUMMARY

**Valid Test Data:**
- Product ID: 12345 (existing product)
- Quantity: 1 (min), 2 (typical), 10 (max)
- Auth token: Valid customer-role JWT

**Invalid Test Data:**
- Product ID: 999999 (non-existent), abc!@# (bad format), SQL injection string
- Quantity: 0 (below min), 11 (above max), missing
- Auth token: invalid_token_abc, empty, missing

**Authentication Tokens:**
- Valid customer token
- Invalid/expired token
- No token (unauthenticated)

---

## EXECUTION NOTES

**Prerequisites:**
- API server running at https://api.atlobha.sa
- Product ID 12345 exists in database and is in stock
- Valid customer auth token generated
- Clean cart state before cart tests

**Test Execution Order:**
1. Run GET product tests first (API-TC-001 to API-TC-007)
2. Run POST cart tests second (API-TC-008 to API-TC-016)

---

## cURL EXAMPLES

```bash
# API-TC-001: Get product (positive)
curl -X GET "https://staging-api.atlobha.com/api/v1/products/12345" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Accept-Language: ar"

# API-TC-003: Get non-existent product (negative)
curl -X GET "https://staging-api.atlobha.com/api/v1/products/999999" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Accept-Language: ar"

# API-TC-004: Get product without auth (security)
curl -X GET "https://staging-api.atlobha.com/api/v1/products/12345" \
  -H "Accept-Language: ar"

# API-TC-008: Add to cart (positive)
curl -X POST "https://staging-api.atlobha.com/api/v1/cart/items" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": "12345",
    "quantity": 2
  }'

# API-TC-011: Add to cart missing quantity (negative)
curl -X POST "https://staging-api.atlobha.com/api/v1/cart/items" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": "12345"
  }'

# API-TC-013: Add to cart exceeding max quantity (negative)
curl -X POST "https://staging-api.atlobha.com/api/v1/cart/items" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": "12345",
    "quantity": 11
  }'

# API-TC-016: Add to cart without auth (security)
curl -X POST "https://staging-api.atlobha.com/api/v1/cart/items" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": "12345",
    "quantity": 1
  }'
```
