function trace-start
  argparse --name=trace-start 'j/json' -- $argv
  or return

  set socket (mktemp)
  rm "$socket"

  set --export --universal TRACE_CONNECT "$socket"

  echo -e "Tracing over socket started: \e[32m$socket\e[0m"

  if set -q _flag_json
    nc -lkU "$socket" | 
      jq -C --raw-input --raw-output \
      '. as $line | try fromjson catch $line' &
  else
    nc -lkU "$socket" &
  end

  trap 'test -S "$TRACE_CONNECT" && rm -f "$TRACE_CONNECT"; set --erase TRACE_CONNECT; jobs -p | xargs kill' SIGINT

  wait

end
