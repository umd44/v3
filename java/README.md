# Videoprokat Java Implementation

This directory contains the Java implementation of the Video Rental Management System.

## Building and Running

### Using the run script (Linux/Mac):
```bash
chmod +x run.sh
./run.sh
```

### Manual compilation:
```bash
javac videoprokat/*.java
java videoprokat.VideoprokatInteractiveApp
```

### Or compile all Java files:
```bash
javac *.java
java VideoprokatInteractiveApp
```

## Database Files

All database files are stored in the parent directory (`../`) as pipe-delimited text files:
- `users.txt` - User accounts
- `clients.txt` - Client database
- `videos.txt` - Video catalog
- `financial_data.txt` - Financial data
- `rentals.txt` - Rental transactions

## Default Users

- `operator` / `1234` - Basic operator
- `senior` / `5678` - Senior operator
- `admin` / `admin` - Administrator

## Features

- Role-based access control
- Client management
- Video catalog management
- Rental processing
- Financial reports
- Text-based database persistence
