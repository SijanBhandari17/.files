#!/bin/bash

book_path="https://d2l.ai/index.html"

xdg-open "$book_path" &

sleep 1

cd /home/heisenberg/ddl
code .

i3-msg "workspace 1:  "
i3-msg "fullscreen toggle"


