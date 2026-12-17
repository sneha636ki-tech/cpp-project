CXX := g++
CXXFLAGS := -std=c++20 -Wall -Wextra -Iincludes -MMD -MP

SRC_DIR := src
OBJ_DIR := obj
TARGET := bin\app.exe

SOURCES := $(wildcard $(SRC_DIR)/*.cpp)
OBJECTS := $(patsubst $(SRC_DIR)/%.cpp,$(OBJ_DIR)/%.o,$(SOURCES))
DEPS := $(OBJECTS:.o=.d)

.PHONY: all clean run

all: $(TARGET)

# Create object directory
$(OBJ_DIR):
	@if not exist "$(OBJ_DIR)" mkdir "$(OBJ_DIR)"

# Compile each .cpp into .o
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp | $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Link all objects
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $@

# Run executable
run: $(TARGET)
	.\$(TARGET)

# Clean build files (Windows CMD)
clean:
	@if exist "$(OBJ_DIR)" rmdir /S /Q "$(OBJ_DIR)"
	@if exist "$(TARGET)" del /Q "$(TARGET)"

# Track header dependencies
-include $(DEPS)