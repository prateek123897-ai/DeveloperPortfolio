#!/bin/bash

echo "===== GITHUB PROFILE ====="
jq '{login, name, public_repos, followers}' API/github_profile.json

echo ""
echo "===== FIRST 5 POST TITLES ====="
jq -r '.[0:5] | .[].title' API/posts.json
