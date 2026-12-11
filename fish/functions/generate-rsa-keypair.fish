function generate-rsa-keypair
  openssl genrsa 2048 | tee /dev/stderr | openssl rsa -pubout 1>/dev/stderr 2>/dev/null
end
