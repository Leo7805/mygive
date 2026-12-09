#!/bin/dash

# import helper script
# script_dir=$(dirname "$0")
# . "$script_dir"/mygive-helper

# read_verbatim "samples/leo.txt"
# echo -n "$verbatim_output"


# To test whether a line ends with a newline character (\n)
# last_byte=$(tail -c 1 a.txt)         # remove the '\n'
# if [ "$last_byte" = "" ]; then       # the last '\n' is stripped by $() on last line
#   echo "Ends with newline"
# else
#   echo "No newline at end"
# fi


# str1="Hello world"
# str2="$str1
# "
# echo --"$str1"--
# echo --"$str2"--

# str1='123'
# read str2 <<END
#     $str1


# END
# echo --"$str1"--
# echo --"$str2"--


# hand test "options"
# handle_option() {
#     local option_
#     option_="$1"
#     echo " ✅ : Let's get started"
#     if echo "$option_" | grep -Eq "b"; then
#         echo "found b"
#     fi
#     if echo "$option_" | grep -Eq "c"; then
#         echo "found c"
#     fi
#     if echo "$option_" | grep -Eq "d"; then
#         echo "found d"
#     fi
#     if echo "$option_" | grep -Eq "w"; then
#         echo "found w"
#     fi
#     echo " end--------------\n"
# }

# handle_option "b"
# handle_option "c"
# handle_option "d"
# handle_option "w"
# handle_option "bcdw"
# handle_option "-a-b-c-d-"
# handle_option ""
# handle_option "xxxx"
# handle_option




# a=$(echo "123")
# echo -n "$a"
# echo "123"




# 1. test options
. ./mygive-helper

# hand test "options"
handle_option() {
    local option_ expected_ actual_
    option_="$1"
    expected_="$2"
    actual_="$3"
    echo "✅ option_: $option_"
    echo "✅ expected_: $expected_"
    echo "✅ actual_: $actual_"

    echo -n "$expected_" > "$tmp_expected_file"
    echo -n "$actual_" > "$tmp_actual_file"

    if echo "$option_" | grep -Eq "d"; then     # differences regarding characters other than [0-9] and '\n' should be ignored.
        echo "✅ found d"
        read_verbatim "$tmp_expected_file"
        expected_="$verbatim_output"
        read_verbatim "$tmp_actual_file"
        actual_="$verbatim_output"
        echo -n "$expected_" | tr -cd '0-9\n' > "$tmp_expected_file"
        echo -n "$actual_" | tr -cd '0-9\n' > "$tmp_actual_file"

    fi

    if echo "$option_" | grep -Eq "w"; then     # differences in space (' ') and tab ('\t') characters should be ignored.
        echo "✅ found w"
        read_verbatim "$tmp_expected_file"
        expected_="$verbatim_output"
        read_verbatim "$tmp_actual_file"
        actual_="$verbatim_output"
        echo -n "$expected_" | tr -d '\t ' > "$tmp_expected_file"
        echo -n "$actual_" | tr -d '\t ' > "$tmp_actual_file"
    fi

    if echo "$option_" | grep -Eq "b"; then     # differences regarding empty lines should be ignored
        echo "✅ found b"
        read_verbatim "$tmp_expected_file"
        expected_="$verbatim_output"
        read_verbatim "$tmp_actual_file"
        actual_="$verbatim_output"
        echo -n "$expected_" | grep -Ev "^$" > "$tmp_expected_file"
        echo -n "$actual_" | grep -Ev "^$" > "$tmp_actual_file"
    fi

    if echo "$option_" | grep -Eq "c"; then     # differences in case (uppercase versus lowercase) should be ignored.
        echo "✅ found c"
        read_verbatim "$tmp_expected_file"
        expected_="$verbatim_output"
        read_verbatim "$tmp_actual_file"
        actual_="$verbatim_output"
        echo -n "$expected_" | tr 'A-Z' 'a-z' > "$tmp_expected_file"
        echo -n "$actual_" | tr 'A-Z' 'a-z' > "$tmp_actual_file"
    fi
}

    name='stdout'
    # expected=
    while IFS= read -r line; do
        expected="${expected}${line}\n"
    done < samples/1.txt
    while IFS= read -r line; do
        actual="${actual}${line}\n"
    done < samples/2.txt
    options=
    expected=
    actual=

    # handle options
    tmp_expected_file=$(mktemp)
    tmp_actual_file=$(mktemp)
    handle_option "$options" "$expected" "$actual"
    read_verbatim "$tmp_expected_file"
    expected="$verbatim_output"
    read_verbatim "$tmp_actual_file"
    actual="$verbatim_output"
    rm "$tmp_expected_file"
    rm "$tmp_actual_file"
    echo " ℹ️ expected $name: $expected"
    echo " ℹ️ actual $name: $actual"


    if [ "$expected" = "$actual" ]; then
        echo "Result: ✅"
    else
        echo "Result: ❌"
    fi





# 2. test exit code

exit 2586
