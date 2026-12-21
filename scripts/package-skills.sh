#!/usr/bin/env bash
set -euo pipefail

# Read the committed tree so local notes and untracked files stay out of releases.
skills=$(git ls-tree -d --name-only HEAD:skills)
if [[ -z "$skills" ]]; then
  echo "No skill directories found in HEAD:skills" >&2
  exit 1
fi

mkdir -p dist
while IFS= read -r name; do
  if [[ ! "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
    echo "Invalid skill directory name: $name" >&2
    exit 1
  fi
  if ! git cat-file -e "HEAD:skills/$name/SKILL.md"; then
    echo "Missing skills/$name/SKILL.md" >&2
    exit 1
  fi
  # HEAD:skills excludes the repository's top-level .gitattributes.
  git -c core.autocrlf=false archive --format=zip --output="dist/$name.zip" HEAD:skills -- "$name"
  echo "Created dist/$name.zip"
done <<< "$skills"
