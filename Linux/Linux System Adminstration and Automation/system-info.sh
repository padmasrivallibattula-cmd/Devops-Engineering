
echo  "========================="
echo   " System information"
echo  "========================="

echo  "User : $(whoami)"
echo  "Hostname : $(hostname)"

echo  " Kernel information :"
uname -a

echo "Cpu information" : "
lscpu | grep "model name"

echo "System uptime : "
uptime

echo " Current Date :"
date

echo "Memory usage :"
free-h
