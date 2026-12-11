function behat-interactive
  set -l scenarios "$(grep -REn 'Scenario' features)"
  if [ (count $argv) -gt 0 ];
    set -l file "$argv[1]"
    set feature_file (find features -name '*.feature' | grep "$file" | head -1)

    if [ -n "$feature_file" ]; 
      vendor/bin/behat "$feature_file"
      return $status
    end
 
    if [ -f "$file" ] || [ -d "$file" ]; 
      vendor/bin/behat "$file"
      return $status
    end

    set -l tags (string match --regex --groups-only "@(.+)" $argv)
    if [ -n "$tags" ];
      vendor/bin/behat --tags (string join " --tags " $tags)
      return $status
    end

    set scenarios "$(echo $scenarios | grep -i "$argv")"
  end

  set -l labels "$(echo $scenarios | cut -d" " -f4-)"
  set -l title (echo $labels | gum filter --select-if-one)
  if [ -z "$title" ];
    return 1
  end

  set -l paths (echo $scenarios | grep "$title" | cut -d":" -f1-2)
  vendor/bin/behat "$paths"
end
