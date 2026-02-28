# This script allows you to run git commands with a deploy key using docker.

set -e

read -rp "Enter deploy key path (absolute path): " DEPLOY_KEY_PATH
read -rp "Enter git command (without 'git'): " GIT_SUBCOMMAND

sudo docker run --rm \
  -v "$DEPLOY_KEY_PATH":/root/.ssh/id_ed25519:ro \
  -v "$(pwd)":/repo \
  -e GIT_SSH_COMMAND="ssh -i /root/.ssh/id_ed25519 -o StrictHostKeyChecking=no" \
  -w /repo \
  alpine/git $GIT_SUBCOMMAND
