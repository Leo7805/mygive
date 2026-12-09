#!/bin/dash
# 
# Test helper script, no output
#
# @author: Jin Liu, z5596858@ad.unsw.edu.au
# @update: 13/07/2025, v1.0

# Colors & Colored signs
RED='\033[0;31m'        # red error
R='\033[0;31m'
GREEN='\033[0;32m'      # green pass
G='\033[0;32m'
YELLOW='\033[0;33m'     # yellow warning
Y='\033[0;33m'
NC='\033[0m'            # No Color (reset)
N='\033[0m'             # No Color (reset)

# print test pass, test fail or error info
print_pass() { echo "$test_title ${GREEN}✔ PASS${NC}"; }
print_fail() { echo "$test_title ${RED}✖ FAIL${NC}"; }
print_error() { echo "${RED}error: ${NC}"; }


# Test if the script file is present
test_present() {
    if [ ! -f "$cmd" ]; then
        echo "${R}Error (test present): ${Y}$cmd doesn't exist!${N}"
        return 1
    fi
}

# Test if the script is executable
test_executable() {
    if [ ! -x "$cmd" ]; then
        echo "${R}Error (test executable)${N}: ${Y}$cmd is not executable!${N}" >&2
        return 1
    fi
}

# If .mygive directory is present
mygive_exist() {
    if [ ! -d "${script_dir}/.mygive" ]; then
        return 1
    fi
}

test_usage() {
    local expected_stderr_ expected_args_cnt_ 
    # expected_stdout_=
    expected_stderr_="$1"
    expected_args_cnt_="$2"

    local stdout_file_ stderr_file_
    stdout_file_=$(mktemp)
    stderr_file_=$(mktemp)

    local i_ args_
    i_=1
    args_="a"
    while [ "$i_" -le "$expected_args_cnt_" ]; do
        args_="${args_} a"
        i_=$((i_ + 1))
    done
    
    "${script_dir}/$test_cmd" $args "$expected_args_cnt_" > "$stdout_file_" 2> "$stderr_file_"

    local stderr_
    stderr_=$(cat "$stderr_file_")
    rm -f "$stdout_file_" "$stderr_file_"

    if [ "$expected_stderr_" != "$stderr_" ]; then
        echo "${R}Error (test usage)${N}: ${Y}${test_cmd} has different stderr output!${N}" >&2
        echo "${R}Yours   : ${stderr_}${N}"
        echo "${G}Expected: ${expected_stderr_}${N}"
        return 1
    fi
}

test_add_existed_assignment() {
    local expected_stderr_ assignment_
    assignment_="test_assign"

    local stdout_file_ stderr_file_
    stdout_file_=$(mktemp)
    stderr_file_=$(mktemp)

    rm -rf "${script_dir}/.mygive"
    "${script_dir}/$test_cmd" "$assignment_" "samples/assignment.tests" > /dev/null 2>&1
    "${script_dir}/$test_cmd" "$assignment_" "samples/assignment.tests" > "$stdout_file_" 2> "$stderr_file_"
    expected_stderr_="$test_cmd: assignment $assignment_ already exists"

    local stderr_
    stderr_=$(cat "$stderr_file_")
    rm -f "$stdout_file_" "$stderr_file_"

    if [ "$expected_stderr_" != "$stderr_" ]; then
        echo "${R}Error (test-add existed assignment)${N}: ${Y}${test_cmd} has different stderr output!${N}" >&2
        echo "${R}Yours   : ${stderr_}${N}"
        echo "${G}Expected: ${expected_stderr_}${N}"
        return 1
    fi
}
