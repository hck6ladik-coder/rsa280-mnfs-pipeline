CXX = g++
CXXFLAGS = -O3 -march=native -fopenmp -std=c++20 -Wall -Wextra
TARGET = rsa280_pipeline
SRC = rsa280_pipeline.cpp

all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET)

run: $(TARGET)
	./$(TARGET)

.PHONY: all clean run
