#!/bin/bash
# Master build script for both implementations

echo "Building Videoprokat project..."
echo ""

# Build Java
echo "[1/2] Compiling Java implementation..."
cd java
javac -encoding UTF-8 *.java
if [ $? -eq 0 ]; then
    echo "✓ Java compilation successful"
else
    echo "✗ Java compilation failed"
    exit 1
fi
cd ..

# Build C++
echo ""
echo "[2/2] Compiling C++ implementation..."
cd cpp
./build.sh
if [ $? -eq 0 ]; then
    echo "✓ C++ compilation successful"
else
    echo "✗ C++ compilation failed"
    exit 1
fi
cd ..

echo ""
echo "✅ All builds completed successfully!"
echo ""
echo "To run:"
echo "  Java: cd java && ./run.sh"
echo "  C++:  cd cpp && ./videoprokat"
