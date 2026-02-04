@echo off
echo =========================================
echo CarHub API Test - Creating Sample Data
echo =========================================

set BASE_URL=http://localhost:8080

echo.
echo 1. Creating DEALER User (will be ID 1)...
curl -X POST %BASE_URL%/api/users -H "Content-Type: application/json" -d "{\"name\":\"Mike Dealer\",\"email\":\"mike@dealer.com\",\"password\":\"password123\",\"role\":\"DEALER\",\"phone\":\"9876543210\"}"

echo.
echo.
echo 2. Creating CUSTOMER User (will be ID 2)...
curl -X POST %BASE_URL%/api/users -H "Content-Type: application/json" -d "{\"name\":\"John Customer\",\"email\":\"john@customer.com\",\"password\":\"password123\",\"role\":\"CUSTOMER\",\"phone\":\"1234567890\"}"

echo.
echo.
echo 3. Creating ADMIN User (will be ID 3)...
curl -X POST %BASE_URL%/api/users -H "Content-Type: application/json" -d "{\"name\":\"Admin User\",\"email\":\"admin@carhub.com\",\"password\":\"admin123\",\"role\":\"ADMIN\",\"phone\":\"5555555555\"}"

echo.
echo.
echo 4. Creating Dealer 1...
curl -X POST %BASE_URL%/api/dealers -H "Content-Type: application/json" -d "{\"name\":\"Premium Auto Sales\",\"address\":\"123 Main Street, New York, NY\",\"phone\":\"2125551234\"}"

echo.
echo.
echo 5. Creating Dealer 2...
curl -X POST %BASE_URL%/api/dealers -H "Content-Type: application/json" -d "{\"name\":\"Best Cars Dealership\",\"address\":\"456 Oak Avenue, Los Angeles, CA\",\"phone\":\"3105559876\"}"

echo.
echo.
echo 6. Creating Cars...
curl -X POST %BASE_URL%/api/cars -H "Content-Type: application/json" -d "{\"brand\":\"Toyota\",\"model\":\"Camry\",\"year\":2020,\"mileage\":35000,\"fuelType\":\"Gasoline\",\"transmission\":\"Automatic\",\"basePrice\":22000,\"dealerId\":1}"

echo.
curl -X POST %BASE_URL%/api/cars -H "Content-Type: application/json" -d "{\"brand\":\"Honda\",\"model\":\"Accord\",\"year\":2021,\"mileage\":15000,\"fuelType\":\"Gasoline\",\"transmission\":\"Automatic\",\"basePrice\":25000,\"dealerId\":1}"

echo.
curl -X POST %BASE_URL%/api/cars -H "Content-Type: application/json" -d "{\"brand\":\"BMW\",\"model\":\"3 Series\",\"year\":2019,\"mileage\":45000,\"fuelType\":\"Diesel\",\"transmission\":\"Automatic\",\"basePrice\":32000,\"dealerId\":2}"

echo.
echo.
echo 7. Testing Listing Creation...
echo.
echo Checking if User ID 1 exists and has DEALER role:
curl %BASE_URL%/api/users/1
echo.
echo.
echo Checking if Car ID 1 exists:
curl %BASE_URL%/api/cars/1
echo.
echo.
echo Now attempting to create Listing for Car 1 with User 1 (DEALER)...
curl -v -X POST %BASE_URL%/api/listings/user/1 -H "Content-Type: application/json" -d "{\"title\":\"2020 Toyota Camry - Excellent Condition\",\"description\":\"Well-maintained Toyota Camry\",\"carId\":1}"

echo.
echo.
echo Attempting to create Listing for Car 2 with User 1 (DEALER)...
curl -v -X POST %BASE_URL%/api/listings/user/1 -H "Content-Type: application/json" -d "{\"title\":\"2021 Honda Accord - Like New\",\"description\":\"Almost new Honda Accord\",\"carId\":2}"

echo.
echo.
echo Attempting to create Listing for Car 3 with User 1 (DEALER)...
curl -v -X POST %BASE_URL%/api/listings/user/1 -H "Content-Type: application/json" -d "{\"title\":\"2019 BMW 3 Series - Luxury\",\"description\":\"Premium BMW\",\"carId\":3}"

echo.
echo.
echo 8. Creating Service Appointment (User ID 2 = CUSTOMER)...
curl -X POST %BASE_URL%/api/appointments/customer/2 -H "Content-Type: application/json" -d "{\"dateTime\":\"2026-01-15T10:00:00\",\"serviceType\":\"Oil Change\",\"totalCost\":150.00,\"dealerId\":1}"

echo.
echo.
echo 9. Creating Review (User ID 2 = CUSTOMER)...
curl -X POST %BASE_URL%/api/reviews/user/2 -H "Content-Type: application/json" -d "{\"rating\":5,\"comment\":\"Excellent service!\",\"dealerId\":1}"

echo.
echo.
echo =========================================
echo Testing GET endpoints...
echo =========================================

echo.
echo All Users:
curl %BASE_URL%/api/users

echo.
echo.
echo All Cars:
curl %BASE_URL%/api/cars

echo.
echo.
echo All Listings:
curl %BASE_URL%/api/listings

echo.
echo.
echo =========================================
echo Test Complete!
echo =========================================
pause
