export PAGER=moor
export MOOR='-style=tokyonight-moon'
export GROFF_NO_SGR=1 # For Konsole and Gnome-terminal

# glow can only emit 16 colors into a pipe, so let it render markdown on the
# real terminal and page it through the pager itself (PAGER=moor).
moor() {
  if [ $# -eq 1 ] && [[ $1 == *.md || $1 == *.markdown ]] && [ -f "$1" ]; then
    glow --pager "$1"
  else
    command moor "$@"
  fi
}

alias less=moor
alias lessj='jq -C . | moor'
alias lessy='moor -lang yaml'
