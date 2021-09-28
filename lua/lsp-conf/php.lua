local lspconfig = require "lspconfig"

phplsp = {}

phplsp.init = function(on_attach)
    lspconfig.intelephense.setup{
        cmd={"intelephense", "--stdio"},
        filetypes={ "php", "phtml"},
        on_attach=on_attach,
        settings={
            intelephense={
                files={
                    maxSize=1000000
                },
                stubs={
                    "bcmath",
                    "bz2",
                    "calendar",
                    "Core",
                    "ctype",
                    "curl",
                    "date",
                    "dba",
                    "dom",
                    "enchant",
                    "exif",
                    "FFI",
                    "fileinfo",
                    "filter",
                    "gd",
                    "gettext",
                    "gmp",
                    "grpc",  
                    "hash",
                    "iconv",
                    "imap",
                    "intl",
                    "json",
                    "ldap",
                    "libxml",
                    "mbstring",
                    "meta",
                    "mysqli",
                    "oci8",
                    "openssl",
                    "pcntl",
                    "pcre",
                    "PDO",
                    "pdo_ibm",
                    "pdo_mysql",
                    "pdo_pgsql",
                    "pdo_sqlite",
                    "pgsql",
                    "Phar",
                    "posix",
                    "/home/tobi/projects/protobuf-php/src",
                    "pspell",
                    "readline",
                    "Reflection",
                    "session",
                    "shmop",
                    "SimpleXML",
                    "soap",
                    "sockets",
                    "SPL",
                    "standard",
                    "superglobals",
                    "sysvmsg",
                    "sysvsem",
                    "sysvshm",
                    "tidy",
                    "tokenizer",
                    "xml",
                    "xmlreader",
                    "xmlrpc",
                    "xmlwriter",
                    "xsl",
                    "Zend OPcache",
                    "zip",
                    "zlib"
                }
            }
        },
    }
end

return phplsp
