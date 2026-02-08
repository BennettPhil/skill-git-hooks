#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RUN="$SCRIPT_DIR/run.sh"
PASS=0; FAIL=0; TOTAL=0
TMPDIR=$(mktemp -d)
trap "rm -rf $TMPDIR" EXIT

assert_contains() {
  local desc="$1" needle="$2" haystack="$3"
  ((TOTAL++))
  if echo "$haystack" | grep -qF -- "$needle"; then
    ((PASS++)); echo "  PASS: $desc"
  else
    ((FAIL++)); echo "  FAIL: $desc (output missing '$needle')"
  fi
}

assert_exit_code() {
  local desc="$1" expected="$2"
  shift 2
  local output
  set +e; output=$("$@" 2>&1); local actual=$?; set -e
  ((TOTAL++))
  if [ "$expected" -eq "$actual" ]; then
    ((PASS++)); echo "  PASS: $desc"
  else
    ((FAIL++)); echo "  FAIL: $desc (expected exit $expected, got $actual)"
  fi
}

# Create a test git repo
git init "$TMPDIR/repo" >/dev/null 2>&1

echo "=== Tests for git-hooks ==="

echo "Core:"
# Install pre-commit hook
result=$("$RUN" --repo "$TMPDIR/repo" --hook pre-commit --check lint 2>&1 || true)
assert_contains "installs pre-commit" "Installed" "$result"

# Verify hook file exists
((TOTAL++))
if [[ -f "$TMPDIR/repo/.git/hooks/pre-commit" ]]; then
  ((PASS++)); echo "  PASS: hook file created"
else
  ((FAIL++)); echo "  FAIL: hook file not created"
fi

# Hook is executable
((TOTAL++))
if [[ -x "$TMPDIR/repo/.git/hooks/pre-commit" ]]; then
  ((PASS++)); echo "  PASS: hook is executable"
else
  ((FAIL++)); echo "  FAIL: hook is not executable"
fi

# List installed hooks
echo "List:"
result=$("$RUN" --repo "$TMPDIR/repo" --list 2>&1 || true)
assert_contains "lists installed hooks" "pre-commit" "$result"

echo "Errors:"
assert_exit_code "no args fails" 1 "$RUN"

echo "Help:"
result=$("$RUN" --help 2>&1)
assert_contains "help works" "Usage:" "$result"

echo ""
echo "=== Results: $PASS/$TOTAL passed ==="
[ "$FAIL" -eq 0 ] || { echo "BLOCKED: $FAIL test(s) failed"; exit 1; }
