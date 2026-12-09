rm -rf .mygive
./mygive-add hello samples/hello.tests
./mygive-test hello hello.sh
./mygive-test hello hello_wrong0.sh
FAKETIME="1994-09-16 11:51:06" ./mygive-submit hello z5000000 hello.sh

FAKETIME="1994-09-16 11:51:15" ./mygive-submit hello z6000000 hello_wrong0.sh

FAKETIME="1994-09-16 11:53:11" ./mygive-mark hello
