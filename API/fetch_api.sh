#!/usr/bin/env bash
# Author: Krishav Raj — Roll No. 2601730210
# Fetch live public GitHub profile and JSONPlaceholder post data.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
API_DIR="$ROOT_DIR/API"
USERNAME="krishav4raj-boop"

for cmd in curl jq; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Error: $cmd is required. On Ubuntu/WSL run: sudo apt install curl jq -y" >&2
    exit 1
  fi
done

curl --fail --silent --show-error --location "https://api.github.com/users/$USERNAME" -o "$API_DIR/github_profile.json"
curl --fail --silent --show-error --location "https://jsonplaceholder.typicode.com/posts" -o "$API_DIR/sample_posts.json"

echo "GitHub profile summary:"
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' "$API_DIR/github_profile.json"
echo "JSONPlaceholder post count:"
jq 'length' "$API_DIR/sample_posts.json"
echo "API responses saved in $API_DIR"
