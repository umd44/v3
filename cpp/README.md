# Videoprokat C++ Implementation

This directory contains the C++ implementation of the Video Rental Management System.

## Building

### Linux/Mac:
```bash
chmod +x build.sh
./build.sh
```

Or manually:
```bash
g++ -std=c++17 -o videoprokat videoprokat.cpp User.cpp UserReal.cpp Client.cpp ClientReal.cpp VideoCarrier.cpp VideoCarrierReal.cpp Catalog.cpp CatalogReal.cpp Rental.cpp RentalReal.cpp RentalManager.cpp RentalManagerReal.cpp FinancialCalculator.cpp FinancialCalculatorReal.cpp ReportGenerator.cpp ReportGeneratorReal.cpp -lstdc++fs
```

### Windows (Visual Studio):
Open `videoprokat.vcxproj` in Visual Studio and build.

Or use command line:
```cmd
cl /EHsc /std:c++17 videoprokat.cpp User.cpp UserReal.cpp Client.cpp ClientReal.cpp VideoCarrier.cpp VideoCarrierReal.cpp Catalog.cpp CatalogReal.cpp Rental.cpp RentalReal.cpp RentalManager.cpp RentalManagerReal.cpp FinancialCalculator.cpp FinancialCalculatorReal.cpp ReportGenerator.cpp ReportGeneratorReal.cpp
```

## Running

```bash
./videoprokat
```

The application will:
1. Load data from text database files in the parent directory (*.txt files)
2. Create default users if no user database exists
3. Display login screen
4. Allow role-based operations based on user permissions

## Database Files

All database files are stored in the parent directory (`../`) as pipe-delimited text files:
- `users_si.txt` - User accounts
- `clients_si.txt` - Client database
- `videos_si.txt` - Video catalog
- `financial_data_si.txt` - Financial data
- `rentals_si.txt` - Rental transactions
- `returns_si.txt` - Return transactions

## Key Features

- **No Russian Locale Dependency**: Removed problematic locale settings that caused file I/O encoding issues
- **Proper File I/O**: All text files use standard UTF-8 encoding without locale imbue
- **Return to Menu**: All add/edit/delete operations now properly wait for Enter or "0" to return
- **Automatic Save**: Changes are immediately saved to text database files
- **Comments**: Code includes clear, simple comments explaining each block's purpose

## Default Users

- `operator` / `1234` - Basic operator
- `senior` / `5678` - Senior operator
- `admin` / `admin` - Administrator
