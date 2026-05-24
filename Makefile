CXX = g++
CXXFLAGS = -std=c++17 -O3 -pthread -Wall -Wextra -pedantic
TARGET = pi_monte_carlo_parallel
SRC = src/main.cpp

all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET)

quick: $(TARGET)
	./$(TARGET) --quick --output results/pi_monte_carlo_parallel_quick.csv

clean:
	rm -f $(TARGET)
