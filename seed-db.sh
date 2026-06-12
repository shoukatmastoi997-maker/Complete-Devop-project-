#!/bin/bash

# Seed database with sample employees
# Run after deployment is complete

set -e

NAMESPACE=${1:-default}
PORT=${2:-3000}

echo "🌱 Seeding Database"
echo "==================="
echo ""

# Sample employees data
EMPLOYEES=(
  '{"name":"Ali Khan","email":"ali@example.com","department":"IT","designation":"DevOps Engineer"}'
  '{"name":"Fatima Ahmed","email":"fatima@example.com","department":"IT","designation":"Backend Developer"}'
  '{"name":"Hassan Ibrahim","email":"hassan@example.com","department":"HR","designation":"HR Manager"}'
  '{"name":"Aisha Mohammed","email":"aisha@example.com","department":"Finance","designation":"Finance Officer"}'
  '{"name":"Omar Hassan","email":"omar@example.com","department":"IT","designation":"Frontend Developer"}'
  '{"name":"Layla Abdullah","email":"layla@example.com","department":"Operations","designation":"Operations Manager"}'
  '{"name":"Karim Saleh","email":"karim@example.com","department":"IT","designation":"System Administrator"}'
  '{"name":"Noor Zaki","email":"noor@example.com","department":"HR","designation":"Recruiter"}'
)

# Get token
echo "Getting authentication token..."
LOGIN_RESPONSE=$(curl -s -X POST http://localhost:$PORT/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@example.com","password":"admin123"}')

TOKEN=$(echo $LOGIN_RESPONSE | grep -o '"token":"[^"]*' | cut -d'"' -f4)

if [ -z "$TOKEN" ]; then
    echo "❌ Failed to get authentication token"
    echo "Response: $LOGIN_RESPONSE"
    exit 1
fi

echo "✅ Token obtained"
echo ""

# Add employees
echo "Adding sample employees..."
for i in "${!EMPLOYEES[@]}"; do
    EMPLOYEE=${EMPLOYEES[$i]}
    echo -n "Adding employee $((i+1))/${#EMPLOYEES[@]}... "
    
    RESPONSE=$(curl -s -X POST http://localhost:$PORT/api/employees \
      -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" \
      -d "$EMPLOYEE")
    
    if echo $RESPONSE | grep -q '"message":"Employee created"'; then
        echo "✅"
    else
        echo "⚠️  (might already exist)"
    fi
done

echo ""
echo "✅ Database seeding completed!"
echo ""
echo "Verify with:"
echo "curl -H 'Authorization: Bearer $TOKEN' http://localhost:$PORT/api/employees"
