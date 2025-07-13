# Test


# ✅ Test001: one empty dir

# ℹ️ test.sh
#!/bin/dash

echo hi, Leo

# ℹ️ add
$ 2041 mygive-add test05 test_file_empty.tar
# assignment test05 created

# ℹ️ test
$ 2041 mygive-test test05 test.sh
# * Test test_file_empty failed.
# --- No stdout expected, these 8 bytes produced:
# hi, Leo

# ** 0 tests passed, 1 tests failed



# ✅ Test002: one file: a.txt

# ℹ️ a.txt
echo hi, Leo

$ 2041 mygive-add test06 a.txt.tar
# assignment test06 created

$ 2041 mygive-test test06 test.sh
# No supplied tests


# ✅ Test003: one dir + one error file (not one of these names: arguments, stdin, options, stdout, stderr, exit_status, marks)
# dir_errorfile/error

$ 2041 mygive-add test07 dir_errorfile.tar
# assignment test07 created

$ 2041 mygive-test test07 test.sh
# * Test dir_errorfile failed.
# --- No stdout expected, these 8 bytes produced:
# hi, Leo

# ** 0 tests passed, 1 tests failed


# ✅ Test004: dir1_dir1/dir2/ dir1_dir1/dir3/
$ 2041 mygive-add test08 dir1_dir1.tar
# mygive-add: dir1_dir1.tar: invalid test_name


# ✅ Test005: dir_invalidfile: dir_invalidfile/abc+
$ 2041 mygive-add test09 dir_invalidfile.tar
# assignment test09 created



./mygive/test01, _TESTS: a.txt                              # No supplied tests
./mygive/test01, _TESTS: sample_tests/multiply.tests

# 10/07/2025
./mygive/.ref/test03, _TESTS tar: a_dir, a.txt



# 10/07/2025
./mygive/.ref/test_multiply_1output, only one \n in test_b output



# TODO: 10/07/2025
2041 autotest mygive Test 23, mygive-test (test incorrect stderr & incorrect exit)
  rm -rf .mygive
  mygive-add project stderr.tests
mygive-test project stderr_wrong.sh

2041 autotest mygive Test 24, mygive-test (test incorrect stderr with no new line + incorrect exit)


# stderr_wrong.sh
#!/bin/dash
echo "$2"
echo "$3" 1>&2
exit "$1"

# Test 1
argument: 3 3 3




# frequently used command 
scp leo_test.sh z5596858@login.cse.unsw.edu.au:~/COMP9044/as1
scp mygive-test z5596858@login.cse.unsw.edu.au:~/COMP9044/as1
scp leo_test.sh z5596858@login.cse.unsw.edu.au:~/COMP9044/as1
scp mygive-add z5596858@login.cse.unsw.edu.au:~/COMP9044/as1
scp multiply.noOutFile.tests z5596858@login.cse.unsw.edu.au:~/COMP9044/as1

scp z5596858@login.cse.unsw.edu.au:~/COMP9044/as1/sample_tests/stderr.tests .
scp z5596858@login.cse.unsw.edu.au:~/COMP9044/as1/sample_tests/hello.tests .

tar --no-xattrs --no-mac-metadata -cf ../multiply.new4.tests *
tar --no-xattrs --no-mac-metadata -cf ../multiply.noOutFile.tests *
tar --no-xattrs --no-mac-metadata -cf assignment.tests blank
tar -xf multiply.new4.tests -C multiply.new4_dir

echo " ✅ zid = $zid"
echo " ℹ️ zid = $zid"
echo " ❤️ zid = $zid"
echo " ❌ zid = $zid"




# 7 parameters
stdout
    if stdout file doesn't exist, and there is no actual stdout, do nothing!
    if stdout file doesn't exist, and there is actual stdout, 
        echo "No stdout expected, these 2 bytes produced:"
    if stdout file doesn't exist, and there is an '\n' output,
        echo "Extra newline at end of stdout" 

stderr
    0. if stderr file doesn't exist and there is no actual stderr, do nothing
    1. if stderr file doesn't exist, but there is actual stderr output
        echo "No stderr expected, these 2 bytes produced:"

exit_status
    if exit_status file doesn't exist and there is no exit code (or 0), do nothing
    if exit_status file doesn't exist and there is exit code (not 0), 
        echo "Exit status of 50 incorrect should be 0"
    if exit_status file doe


ignore is delete:
e.g., 1abc2 == 12?
'




# global variable in mygive-mark
$script_dir
$cmd
$assignment
$usage_info
$last_submission
$zid_path
$zid
$last_submission
$submission_file
$submission_info
$mark_info_headline



# global variable in mygive-helper
$assignment_pattern
$assignment_file_pattern

$test_cnt
$test_pass_cnt
$mark_total
$mark_got
$test_name
$arguments
$stdin
$options
$stdout
$stderr
$exit_status
$marks
fail_info_file
item_test_failed
tmp_expected_file
tmp_actual_file
