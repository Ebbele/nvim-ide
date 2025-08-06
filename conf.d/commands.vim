" creates a random string
command Random :r !tr -cd "[:alnum:]" < /dev/urandom | fold -w32 | head -n1 | tr -d "\n"
