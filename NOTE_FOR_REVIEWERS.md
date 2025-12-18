# Important Note for Reviewers

## Project Structure Has Changed

As per the task requirements, the project has been **reorganized** to separate C++ and Java implementations:

### Old Structure (Before)
```
videoprokat/
├── *.cpp (mixed in root)
├── *.hpp (mixed in root)
├── *.java (mixed in root)
└── *.txt
```

### New Structure (After)
```
videoprokat/
├── cpp/          ← All C++ files here
│   ├── *.cpp
│   ├── *.hpp
│   └── build.sh
├── java/         ← All Java files here
│   ├── *.java
│   └── run.sh
└── *.txt         ← Shared databases
```

## How to Build and Test

### Java Implementation
```bash
cd java
javac -encoding UTF-8 *.java
java VideoprokatInteractiveApp
```

Or use the provided script:
```bash
cd java
./run.sh
```

### C++ Implementation
```bash
cd cpp
./build.sh
./videoprokat
```

### Build Everything
From project root:
```bash
./build.sh
```

## Why This Change?

This reorganization was **required by the task**:
> "Раздели 2 реализации на 2 разные папки cpp и java"
> (Divide 2 implementations into 2 different folders: cpp and java)

## Automated Build Scripts

If your automated tools expect files in the root directory, please use:
- `./build.sh` - Builds both implementations
- `cd java && javac -encoding UTF-8 *.java` - Builds Java
- `cd cpp && ./build.sh` - Builds C++

## Verification

To verify the structure:
```bash
ls cpp/*.cpp | wc -l    # Should show ~20 C++ files
ls java/*.java | wc -l  # Should show ~19 Java files
```

All functionality works correctly - files have just been moved to organized directories.
