#!/bin/bash

book_path="/home/heisenberg/Documents/books/Hands-On Machine Learning with Scikit-Learn and PyTorch (Second Early Release) (Aurelien Geron) (Z-Library).pdf"

i3-msg "workspace 3: "

xdg-open "$book_path" &
sleep 1

i3-msg "fullscreen toggle"

cd /home/heisenberg/ml
source venv/bin/activate
code .

i3-msg "workspace 1:  "
i3-msg "fullscreen toggle"


