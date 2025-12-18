# Changelog - C++ Implementation Fixes and Reorganization

## Project Reorganization

### Directory Structure
The project has been reorganized into separate directories for better maintainability:

```
videoprokat/
├── cpp/                  # C++ Implementation
│   ├── *.cpp            # All C++ source files
│   ├── *.hpp            # All C++ header files
│   ├── build.sh         # Build script for Linux/Mac
│   ├── videoprokat.vcxproj  # Visual Studio project
│   └── README.md        # C++ specific documentation
│
├── java/                 # Java Implementation
│   ├── *.java           # All Java source files
│   ├── run.sh           # Run script
│   └── README.md        # Java specific documentation
│
├── *.txt                # Shared text database files
└── *.md                 # Project documentation
```

## C++ Implementation Fixes

### 1. Fixed File I/O Encoding Issues

**Problem:** Russian locale imbue was causing encoding corruption in text database files, resulting in � symbols.

**Solution:**
- Removed `setupRussianLocale()` function's locale imbue calls
- Renamed to `setupConsoleEncoding()` - now only sets console encoding, not file I/O
- All file I/O operations now use standard UTF-8 without locale interference
- Text database files are now properly saved and loaded without corruption

### 2. Improved File Save Operations

**Changes:**
- Added `findSaveFilePath()` helper function
- Attempts to save to parent directory first (for running from cpp/ subdirectory)
- Falls back to current directory if needed
- All save functions now use `std::ios::out | std::ios::trunc` flags for clean writes

**Affected Functions:**
- `saveClientsToFile()`
- `saveVideoCarriersToFile()`
- `saveUsersToFile()`
- `saveFinancialDataToFile()`

### 3. Added "Press Enter or 0 to Return" Functionality

**Problem:** After successful add/edit/delete operations, users couldn't easily return to the previous menu.

**Solution:**
- Created unified `waitForBackPrompt()` helper function
- Accepts either empty input (Enter) or "0" to return to menu
- Applied to all database modification operations:
  - `addNewCarrier()` - After adding video carrier
  - `registerNewClient()` - After registering client
  - `registerNewUser()` - After adding user
  - `blockUnblockClient()` - After blocking/unblocking client
  - All other edit/delete operations

### 4. Added Comprehensive Code Comments

**Added comments to explain:**
- Main application flow and initialization
- Database loading and saving operations
- File path resolution logic
- Input validation functions
- Screen management and UI helpers
- Memory cleanup procedures
- Each function's purpose and operation

**Comment Style:** Simple, clear explanations in English that explain WHAT and WHY, not just HOW.

### 5. Fixed Database Load Operations

**Improvements:**
- Added detailed comments explaining pipe-delimited format
- Proper error handling for corrupted lines
- BOM (Byte Order Mark) removal for clean UTF-8 processing
- Automatic ID tracking and updates

## Build System Improvements

### New Build Script
Created `cpp/build.sh` for easy compilation:
```bash
chmod +x build.sh
./build.sh
```

Automatically compiles all required source files and creates executable.

## Documentation Updates

### New README Files
1. **cpp/README.md** - C++ specific build and run instructions
2. **java/README.md** - Java specific build and run instructions
3. **Updated main README.md** - Added project structure section

## Database Files

### Location
All text database files remain in the project root directory for easy access by both implementations:
- `users_si.txt` - User accounts
- `clients_si.txt` - Client database  
- `videos_si.txt` - Video catalog
- `financial_data_si.txt` - Financial data
- `rentals_si.txt` - Rental log
- `returns_si.txt` - Return log

### Format
Pipe-delimited text files with UTF-8 encoding (without BOM when possible).

## Key Technical Improvements

1. **Encoding Stability**: Removed locale-based file I/O that was causing corruption
2. **User Experience**: Added consistent "press Enter or 0" prompts after operations
3. **Code Clarity**: Comprehensive commenting throughout the codebase
4. **Build Process**: Simplified with build scripts
5. **Project Organization**: Clean separation of C++ and Java implementations
6. **Cross-Platform**: Better handling of file paths for both Windows and Unix systems

## Testing

The C++ implementation successfully:
- Compiles without errors using g++ with C++17 standard
- Loads data from text database files
- Saves data back to files without encoding corruption
- Provides proper user feedback and menu navigation
- Works from both project root and cpp/ subdirectory

## Migration Notes

If you have existing database files:
- They should continue to work without modification
- Files are still read from project root directory
- Both Java and C++ implementations share the same database files
- No data migration required
