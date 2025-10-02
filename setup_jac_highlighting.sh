#!/bin/bash

echo "Setting up Jac syntax highlighting..."

# Install bat if not present
if ! command -v bat &> /dev/null; then
    echo "Installing bat..."
    sudo apt update && sudo apt install bat
fi

# Create bat alias for Jac files
echo 'alias batjac="bat --language=python"' >> ~/.bashrc

# Setup nano syntax highlighting
echo "Setting up nano syntax highlighting..."
sudo tee /usr/share/nano/jac.nanorc > /dev/null << 'EOF'
syntax "jac" "\.jac$"
color brightblue "\b(node|edge|walker|impl|with|entry|can|has|visit|here|spawn|import)\b"
color brightgreen "\b(str|int|float|bool|list|dict)\b"
color brightred "\b(if|else|elif|for|while|return|break|continue)\b"
color brightyellow "\b(print|len|sum|range)\b"
color brightcyan "\".*\""
color brightmagenta "#.*$"
color white "->|<-|\+\+>|\+>|<\+|\+\+"
EOF

# Add to nanorc if not already present
if ! grep -q "jac.nanorc" /etc/nanorc; then
    echo 'include "/usr/share/nano/jac.nanorc"' | sudo tee -a /etc/nanorc
fi

# Setup vim syntax highlighting
echo "Setting up vim syntax highlighting..."
mkdir -p ~/.vim/syntax ~/.vim/ftdetect

tee ~/.vim/syntax/jac.vim > /dev/null << 'EOF'
if exists("b:current_syntax")
  finish
endif

syn keyword jacKeyword node edge walker impl with entry can has visit here spawn import
syn keyword jacType str int float bool list dict
syn keyword jacConditional if else elif
syn keyword jacRepeat for while
syn keyword jacStatement return break continue
syn keyword jacBuiltin print len sum range

syn match jacComment "#.*$"
syn region jacString start='"' end='"'
syn match jacOperator "->|<-|\+\+>|\+>|<\+|\+\+"

hi def link jacKeyword Statement
hi def link jacType Type
hi def link jacConditional Conditional
hi def link jacRepeat Repeat
hi def link jacStatement Statement
hi def link jacBuiltin Function
hi def link jacComment Comment
hi def link jacString String
hi def link jacOperator Operator

let b:current_syntax = "jac"
EOF

echo 'au BufRead,BufNewFile *.jac set filetype=jac' > ~/.vim/ftdetect/jac.vim

echo "Setup complete!"
echo "- Use 'batjac filename.jac' to view files with syntax highlighting"
echo "- Use 'nano filename.jac' for nano with Jac syntax highlighting"
echo "- Use 'vim filename.jac' for vim with Jac syntax highlighting"
echo ""
echo "Run 'source ~/.bashrc' to enable the batjac alias"