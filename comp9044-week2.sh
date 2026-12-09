# COMP9044 Week2, shell.pdf

# Loop
loop
    # ...
end loop

# tilde expansion
$ echo ~                # /Users/leo

# parameter and variable expansion
$ echo $HOME            # /Users/leo
$ echo $PATH | tr ':' '\n'

# command substitution
$ echo $(whoami)        # leo

# cmd args
first word used as program name, other words passed as arguments


# echo
    # -n (No newline) do not output a trailing newline
    # -e (Escape valid) enable interpretation of backslash escapes (on by default in dash)
$ echo '\n'             # \n
$ echo -e '\n'          # print a extra NEWLINE
$ echo -n Hello Andrew  # no trailing newline

# example
$ now="$(date)"
$ echo $now
Sun 23 Jun 1912 02:31:00 GMT
$