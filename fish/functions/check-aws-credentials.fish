function check-aws-credentials
  env AWS_ACCESS_KEY_ID=$argv[1] AWS_SECRET_ACCESS_KEY=$argv[2] aws sts get-caller-identity
end
