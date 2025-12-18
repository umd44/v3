# Testing Guide - Videoprokat System

This guide provides instructions for testing the improvements made to the C++ implementation.

## Prerequisites

- C++ compiler with C++17 support (g++ 7+ or Visual Studio 2017+)
- Linux/Mac: bash shell
- Windows: Visual Studio or MinGW

## Testing the C++ Implementation

### 1. Build the Application

```bash
cd cpp
chmod +x build.sh
./build.sh
```

Expected output:
```
Building Videoprokat C++ application...
Build successful! Executable: ./videoprokat
Run with: ./videoprokat
```

### 2. Test File Loading

Start the application:
```bash
./videoprokat
```

**Test Points:**
- Application should display welcome screen without errors
- Login screen should show default users
- No encoding errors or � symbols should appear

**Expected Behavior:**
- Loads users from `../users_si.txt`
- Loads clients from `../clients_si.txt`
- Loads videos from `../videos_si.txt`
- Creates default data if files are empty

### 3. Test User Login

**Test Case 1: Operator Login**
1. Username: `operator`
2. Password: `1234`
3. Should display: "✓ Вход выполнен успешно!"
4. Should show main menu

**Test Case 2: Senior Operator Login**
1. Username: `senior`
2. Password: `5678`
3. Should show additional permissions

**Test Case 3: Admin Login**
1. Username: `admin`
2. Password: `admin`
3. Should have full access to all features

### 4. Test Database Operations

#### Add New Video Carrier
1. Login as admin
2. Select: 1. Управление видеоносителями
3. Select: 3. Добавить новый носитель
4. Fill in all fields (title, type, genre, etc.)
5. After successful addition, test the new "Enter or 0" prompt:
   - Press Enter (should return to menu)
   - Or type `0` and press Enter (should return to menu)

**Verify:**
- Check `../videos_si.txt` file - new entry should be saved
- No encoding corruption (no � symbols)
- File should be properly formatted with pipe delimiters

#### Register New Client
1. Login as operator
2. Select: 2. Управление клиентами
3. Select: 3. Регистрация нового клиента
4. Fill in client information
5. Test "Enter or 0" prompt to return

**Verify:**
- Check `../clients_si.txt` file - new client should be saved
- All Russian text should be properly encoded
- Data should persist after application restart

#### Add New User (Admin only)
1. Login as admin
2. Select: 6. Управление пользователями
3. Select: 1. Добавить нового пользователя
4. Create new user
5. Test "Enter or 0" prompt

**Verify:**
- Check `../users_si.txt` - new user should be saved
- Can login with new credentials after restart

#### Block/Unblock Client
1. Login as senior or admin
2. Select: 2. Управление клиентами
3. Select: 4. Заблокировать/разблокировать клиента
4. Enter client ID
5. Confirm block/unblock
6. Test "Enter or 0" prompt

**Verify:**
- Client status saved to `../clients_si.txt`
- Blacklist flag correctly set (1 = blocked, 0 = active)

### 5. Test File Paths

#### Running from cpp/ directory
```bash
cd cpp
./videoprokat
```
Should load files from parent directory (`../`).

#### Running from project root
```bash
cd ..
./cpp/videoprokat
```
Should also work correctly.

### 6. Test Encoding Stability

**Test Cyrillic Text:**
1. Add client with Russian name: "Александр Петрович Иванов"
2. Add video with Russian title: "Война и мир"
3. Exit application
4. Check text files - should NOT contain � symbols
5. Restart application - data should display correctly

**Test Special Characters:**
- Phone numbers with +7
- Email addresses
- Dates in YYYY-MM-DD format

### 7. Test Menu Navigation

**Test "Enter or 0 to Return":**
After each successful operation, verify:
1. Pressing Enter alone returns to menu
2. Typing `0` and Enter returns to menu
3. Invalid input shows error and repeats prompt
4. Both methods work consistently

### 8. Test Data Persistence

1. Add several items (videos, clients, users)
2. Perform rentals
3. Exit application
4. Restart application
5. Verify all data is still present and correct

### 9. Test Error Handling

**Test Invalid Input:**
- Enter letters when numbers expected
- Enter invalid dates
- Enter invalid passport numbers
- Leave required fields empty

**Expected:** Clear error messages, not crashes.

## Common Issues and Solutions

### Issue: Build fails with "filesystem not found"
**Solution:** Ensure you're using C++17 and linking with `-lstdc++fs`

### Issue: Files not found when running
**Solution:** Check you're running from correct directory or files exist in parent directory

### Issue: Encoding problems persist
**Solution:** Ensure text files are saved as UTF-8 without BOM

### Issue: "Enter or 0" prompt not working
**Solution:** Check that operation completed successfully first

## Success Criteria

All tests pass if:
- ✅ Application compiles without errors
- ✅ All database files load correctly
- ✅ No encoding corruption (� symbols) in text files
- ✅ All CRUD operations save correctly
- ✅ "Enter or 0" prompt works after all database operations
- ✅ Data persists across application restarts
- ✅ Works from both cpp/ and project root directories
- ✅ Clear error messages for invalid input

## Automated Testing Script

```bash
#!/bin/bash
# Quick test script

cd cpp

echo "Building..."
./build.sh

if [ $? -eq 0 ]; then
    echo "✅ Build successful"
else
    echo "❌ Build failed"
    exit 1
fi

echo "✅ All checks passed!"
```

## Performance Testing

The application should:
- Start in < 2 seconds
- Load database files in < 1 second
- Save changes immediately (< 0.5 seconds)
- Handle 1000+ records without slowdown

## Regression Testing

Before any new changes:
1. Run all tests above
2. Document current behavior
3. After changes, verify no regressions
4. Update this guide if needed
