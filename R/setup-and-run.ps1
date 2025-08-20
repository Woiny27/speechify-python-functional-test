# --- Step 0: Set project folder ---
\ = 'C:\Users\user1\R'
Set-Location \

# --- Step 1: Check PostgreSQL service ---
\ = Get-Service -Name *postgres* -ErrorAction SilentlyContinue
if (\ -and \.Status -eq 'Running') {
    Write-Host '✅ PostgreSQL service is running.'
} else {
    Write-Host '❌ PostgreSQL service is NOT running. Start it in services.msc and rerun this script.'
    exit
}

# --- Step 2: Check if port 5432 is listening ---
if ((netstat -ano | findstr 5432) -match 'LISTENING') {
    Write-Host '✅ Port 5432 is open and listening.'
} else {
    Write-Host '❌ Port 5432 is not listening. Check PostgreSQL configuration and rerun this script.'
    exit
}

# --- Step 3: Install Prisma client ---
Write-Host 'Installing Prisma client...'
npm install @prisma/client

# --- Step 4: Run Prisma migration ---
Write-Host 'Running Prisma migration...'
npx prisma migrate dev --name init

# --- Step 5: Generate Prisma Client ---
Write-Host 'Generating Prisma Client...'
npx prisma generate

# --- Step 6: Run Node.js test script ---
if (Test-Path "\index.js") {
    Write-Host 'Running Node.js test script...'
    node index.js
} else {
    Write-Host '❌ index.js not found in project folder. Create the file and rerun this script.'
}
