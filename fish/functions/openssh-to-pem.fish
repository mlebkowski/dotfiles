function openssh-to-pem
  argparse --name openssh-to-pem 'f/file=' 'k/key=' -- $argv
  or return

  set -l key "$_flag_key"

  if test -z "$key";
    if test -n "$_flag_file";
      set key (cat "$_flag_file")
    else 
      read --null --list --delimiter=\n key
    end
  end

  ssh-keygen -f (echo "$key" | psub) -e -m pem
end
