function to-hex-heredoc
  echo "return implode(["
  fold -w 2 \
    | tr '[:lower:]' '[:upper:]' \
    | sed s/^/"\\\x"/ \
    | tr -d "\n" \
    | fold -w 64 \
    | sed -e s/^/'  "'/ -e s/'$'/'",'/
  echo
  echo "]);"
end
