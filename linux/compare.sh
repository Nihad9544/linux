if [ $# -ne 2 ]
then
echo "syntax is $0 <file> <file2>"
exit 1
fi
if [ -f $1 -a -f $2 ]
then
cmp $1 $2 > /dev/null
if [ $? -eq 0 ]
then
echo "file are same"
rm -f $1
echo "$1 deleted"
else
echo "files $1 and $2 are not same"
fi
else
echo "file are not readable file or ordinary file 1"
fi 
