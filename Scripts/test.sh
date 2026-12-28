#!/bin/bash
# Runs all automated checks: tests with coverage, security, both builds and performance.
# Exits non-zero if anything fails.
# Never uses real hardware or live services (TEST-001).
set -uo pipefail

root=$(cd "$(dirname "$0")/.." && pwd) || exit 1
logs="$root/.build/logs"
# Temporary files stay inside the project (SAFE-006).
export TMPDIR="$root/.build/tmp"
mkdir -p "$logs" "$TMPDIR" || exit 1

# Compares a result with what a requirement expects. The caller declares "failed".
expect() { # requirement, description, expected, actual
    if [ "$3" = "$4" ]; then
        echo "ok    $1: $2"
    else
        echo "FAIL  $1: $2 (expected '$3', got '$4')"
        failed=1
    fi
}

unit_tests() {
    # {{TEST_COMMAND}}: replace the two lines below. The command must also fail when
    # line or branch coverage is not full (TEST-005).
    echo "test.sh is not set up yet: no command to run the unit tests" >&2
    return 1
}

security_checks() {
    # {{SECURITY_COMMAND}}: replace the two lines below (SEC-003).
    echo "test.sh is not set up yet: no command to run the security checks" >&2
    return 1
}

performance_tests() {
    # {{PERFORMANCE_COMMAND}}: replace the two lines below. The command must fail when
    # the result is worse than the recorded baseline (PERF-003).
    echo "test.sh is not set up yet: no command to measure performance" >&2
    return 1
}

check_build() { # configuration
    local failed=0
    "$root/Scripts/build.sh" "$1" || return 1
    # Check the finished product here, such as its version, architecture or signature:
    # expect BUILD-002 "$1 has the right version" 1.0 "$(command that prints it)"
    return $failed
}

check_usage() {
    local failed=0 status
    "$root/Scripts/build.sh" nonsense 2>/dev/null
    status=$?
    expect BUILD-002 "build.sh rejects unknown configurations" 2 "$status"
    return $failed
}

unit_tests >"$logs/unit.log" 2>&1 & unit=$!
security_checks >"$logs/security.log" 2>&1 & security=$!
check_build debug >"$logs/debug.log" 2>&1 & debug=$!
check_build production >"$logs/production.log" 2>&1 & production=$!

result=0
check_usage || result=1

report() { # name, process
    if wait "$2"; then
        echo "PASS  $1"
        grep '^ok ' "$logs/$1.log"
    else
        echo "FAIL  $1 (full log: $logs/$1.log)"
        cat "$logs/$1.log"
        result=1
    fi
}
report unit "$unit"
report security "$security"
report debug "$debug"
report production "$production"

# Measured last and alone, so that the other checks do not disturb the result.
performance_tests >"$logs/performance.log" 2>&1 & performance=$!
report performance "$performance"
exit $result
