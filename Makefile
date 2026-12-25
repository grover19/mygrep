CXX ?= c++
CXXFLAGS ?= -std=c++17 -Wall -Wextra -pedantic -g

mygrep: main.cpp
	$(CXX) $(CXXFLAGS) -o $@ main.cpp

# Same program, plus runtime checks for memory bugs and undefined behaviour.
debug: main.cpp
	$(CXX) $(CXXFLAGS) -fsanitize=address,undefined -o mygrep-debug main.cpp

test: mygrep
	@bash tests/step1.sh ./mygrep

clean:
	rm -rf mygrep mygrep-debug *.dSYM

.PHONY: debug test clean
