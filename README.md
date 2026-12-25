# mygrep

A grep clone in C++, built one step at a time.
This is a programming project just for the sake of practicing programming.

## Commands

    make          # build ./mygrep
    make test     # build, then run the step 1 tests
    make debug    # build ./mygrep-debug, which reports memory bugs as it runs

If `make` says there is no compiler, run `xcode-select --install` once.

## Step 1: print the lines that contain a string

    ./mygrep PATTERN FILE

- Print each line of FILE that contains PATTERN, in order, once each.
- PATTERN is plain text. `.` and `*` mean themselves until step 5.
- Matching is case sensitive.
- An empty PATTERN matches every line.
- End every printed line with a newline, even if the file's last line has none.
- If FILE can't be opened or an argument is missing, print a message to
  stderr, print nothing to stdout, and exit with code 2.

Write it all in `main.cpp`. When you're unsure how something should behave,
try the real one: `grep -F PATTERN FILE`.

Worth reading about: `argc`/`argv`, `std::ifstream`, `std::getline`,
`std::string`, and `std::cout` versus `std::cerr`.

## Later steps

2. Read from stdin when no file is given, so `cat file | ./mygrep hi` works.
3. Add `-i`, `-v`, `-n` and `-c`, and grep's exit codes: 0 for a match,
   1 for no match, 2 for an error.
4. Search folders with `-r`.
5. Write your own regex matcher for `.` `*` `^` `$` and `[abc]`.
