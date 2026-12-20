#!/usr/bin/env bash
cd ~/dotfiles || exit 1
git add -A
git commit -m "${1:-update dotfiles}"
git push
