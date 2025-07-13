#!/bin/dash
# 
# Test if all assignment scripts are present and executable.
# 
#
# @author: Jin Liu, z5596858@ad.unsw.edu.au
# @update: 13/07/2025, v1.0

script_dir=$(dirname "$0")          # get current script path 
. "${script_dir}/test0.sh"          # run helper script (in the same directory)
cmd=$(basename "$0")                # get current script basename
test_title="Test 1. mygive-add test"
test_cmd="mygive-add"

if [ $? -eq 0 ]; then
    test_present                    # test if the script file is present
fi

if [ $? -eq 0 ]; then
    test_executable                 # test if the script is executable
fi

if [ $? -eq 0 ]; then
    usage_info="usage: $test_cmd <assignment> <tests>"
    test_usage "$usage_info" 2      # test usage
fi

if [ $? -eq 0 ]; then
    test_add_existed_assignment     # test: add an existed assignment
fi

# All test items passed or not
if [ $? -eq 0 ]; then
    print_pass
else
    print_fail 
fi

