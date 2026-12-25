// mygrep, step 1
//
// Usage: ./mygrep PATTERN FILE
//
// Print every line of FILE that contains PATTERN.
// README.md has the full spec. `make test` checks your work.

#include <iostream>
#include <fstream>
using namespace std;

int main(int argc, char* argv[]) {
    // Your code goes here.
    
    if (argc < 3) {
        cerr << "usage: mygrep: PATTERN FILE" << endl;
        return 2;
    }

    string filename = argv[2];

    cout << "Opening a file" << endl;
    ifstream file(filename);
    if (!file) {
        cerr << "Could not open " << filename << endl;
        return 2;
    }

    int line_number{0};
    string line;
    while (getline(file, line)) {
        cout << line_number++ << ": ";
        cout << line << endl;
    }

    return 2;
}
