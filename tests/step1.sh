#!/usr/bin/env bash
# Usage: bash tests/step1.sh ./mygrep
# Works with the bash 3.2 that ships with macOS.

bin=${1:-./mygrep}
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
pass=0
fail=0

# check NAME EXPECTED_OUTPUT PATTERN FILE_CONTENTS
# Output and contents are printf formats, so \n means a newline.
check() {
    printf "$4" > "$tmp/input"
    printf "$2" > "$tmp/want"
    "$bin" "$3" "$tmp/input" > "$tmp/got" 2> "$tmp/err"
    code=$?
    if cmp -s "$tmp/want" "$tmp/got" && [ "$code" -le 1 ]; then
        ok "$1"
    else
        bad "$1"
        echo "      pattern:  '$3'"
        echo "      expected:"; sed 's/^/        | /' "$tmp/want"
        echo "      got:";      sed 's/^/        | /' "$tmp/got"
        echo "      exit code: $code"
    fi
}

# check_error NAME ARGS...
# Expects nothing on stdout, a message on stderr, and exit code 2.
check_error() {
    name=$1; shift
    "$bin" "$@" > "$tmp/got" 2> "$tmp/err" < /dev/null
    code=$?
    if [ "$code" -eq 2 ] && [ ! -s "$tmp/got" ] && [ -s "$tmp/err" ] &&
       ! grep -q 'not implemented yet' "$tmp/err"; then
        ok "$name"
    else
        bad "$name"
        echo "      expected: exit code 2, a message on stderr, nothing on stdout"
        echo "      got:      exit code $code, stderr: $(cat "$tmp/err")"
    fi
}

ok()  { pass=$((pass + 1)); echo "ok    $1"; }
bad() { fail=$((fail + 1)); echo "FAIL  $1"; }

check "prints the one matching line"        'banana\n'            'nan'   'apple\nbanana\ncherry\n'
check "prints every match, in file order"   'red one\nred two\n'  'red'   'red one\nblue\nred two\n'
check "prints a line once if it matches twice" 'abab\n'           'ab'    'abab\ncd\n'
check "matches at the start of a line"      'hello world\n'       'hello' 'hello world\nbye\n'
check "matches at the end of a line"        'hello world\n'       'world' 'hello world\nbye\n'
check "is case sensitive"                   'cat\n'               'cat'   'Cat\ncat\nCAT\n'
check "allows spaces in the pattern"        'a big dog\n'         'big d' 'a big dog\nbigdog\n'
check "keeps leading and trailing spaces"   '  x  \n'             'x'     '  x  \ny\n'
check "treats . as a plain character"       'a.c\n'               'a.c'   'abc\na.c\n'
check "treats * as a plain character"       'a*\n'                'a*'    'aaa\na*\n'
check "empty pattern matches every line"    'a\n\nb\n'            ''      'a\n\nb\n'
check "handles a last line with no newline" 'last\n'              'last'  'first\nlast'
check "prints nothing for an empty file"    ''                    'x'     ''

# Prints nothing AND doesn't report an error (codes 0 and 1 are both fine in step 1).
printf 'a\nb\n' > "$tmp/input"
"$bin" zzz "$tmp/input" > "$tmp/got" 2> "$tmp/err"
code=$?
if [ "$code" -le 1 ] && [ ! -s "$tmp/got" ] && [ ! -s "$tmp/err" ]; then
    ok "prints nothing when no line matches"
else
    bad "prints nothing when no line matches"
    echo "      expected: no output and exit code 0 or 1; got exit code $code"
fi

check_error "reports a missing file"        'x' "$tmp/does-not-exist"
check_error "reports missing arguments"

echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
