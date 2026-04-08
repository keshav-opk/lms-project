# API Test Script
# Save this as test-api.ps1 and run: powershell -File test-api.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Testing Backend API" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Health Check
Write-Host "[Test 1] Health Check..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/" -Method Get
    Write-Host "✅ PASSED: Server is running" -ForegroundColor Green
    Write-Host "   Response: $($response.status)" -ForegroundColor Gray
} catch {
    Write-Host "❌ FAILED: Cannot connect to server" -ForegroundColor Red
    Write-Host "   Make sure backend is running on port 3000" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Test 2: Register with valid data
Write-Host "[Test 2] Valid Registration..." -ForegroundColor Yellow
$validData = @{
    name = "Test User"
    email = "test@example.com"
    phone = "9876543210"
    course = "Java"
    message = "This is a test registration"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/register" -Method Post -Body $validData -ContentType "application/json"
    if ($response.success -eq $true) {
        Write-Host "✅ PASSED: Registration successful" -ForegroundColor Green
        Write-Host "   Message: $($response.message)" -ForegroundColor Gray
        Write-Host "   ID: $($response.id)" -ForegroundColor Gray
    } else {
        Write-Host "❌ FAILED: Registration unsuccessful" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ FAILED: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# Test 3: Register with missing fields
Write-Host "[Test 3] Missing Required Fields..." -ForegroundColor Yellow
$invalidData = @{
    name = "Test User"
    email = "test@example.com"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/register" -Method Post -Body $invalidData -ContentType "application/json"
    Write-Host "❌ FAILED: Should have rejected missing fields" -ForegroundColor Red
} catch {
    if ($_.Exception.Response.StatusCode -eq 400) {
        Write-Host "✅ PASSED: Correctly rejected missing fields" -ForegroundColor Green
    } else {
        Write-Host "⚠️  WARNING: Unexpected error" -ForegroundColor Yellow
    }
}

Write-Host ""

# Test 4: Register with invalid email
Write-Host "[Test 4] Invalid Email Format..." -ForegroundColor Yellow
$invalidEmail = @{
    name = "Test User"
    email = "invalid-email"
    phone = "9876543210"
    course = "Java"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/register" -Method Post -Body $invalidEmail -ContentType "application/json"
    Write-Host "❌ FAILED: Should have rejected invalid email" -ForegroundColor Red
} catch {
    if ($_.Exception.Response.StatusCode -eq 400) {
        Write-Host "✅ PASSED: Correctly rejected invalid email" -ForegroundColor Green
    } else {
        Write-Host "⚠️  WARNING: Unexpected error" -ForegroundColor Yellow
    }
}

Write-Host ""

# Test 5: Register with invalid phone
Write-Host "[Test 5] Invalid Phone Format..." -ForegroundColor Yellow
$invalidPhone = @{
    name = "Test User"
    email = "test@example.com"
    phone = "123"
    course = "Java"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/register" -Method Post -Body $invalidPhone -ContentType "application/json"
    Write-Host "❌ FAILED: Should have rejected invalid phone" -ForegroundColor Red
} catch {
    if ($_.Exception.Response.StatusCode -eq 400) {
        Write-Host "✅ PASSED: Correctly rejected invalid phone" -ForegroundColor Green
    } else {
        Write-Host "⚠️  WARNING: Unexpected error" -ForegroundColor Yellow
    }
}

Write-Host ""

# Test 6: Get all registrations
Write-Host "[Test 6] Get All Registrations..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/registrations" -Method Get
    if ($response.success -eq $true) {
        Write-Host "✅ PASSED: Retrieved registrations" -ForegroundColor Green
        Write-Host "   Count: $($response.count)" -ForegroundColor Gray
    } else {
        Write-Host "❌ FAILED: Could not retrieve registrations" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ FAILED: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Test Complete" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
