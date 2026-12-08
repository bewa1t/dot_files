# --- Default editor: micro when vim mode is off (DOT_VIM_MODE=0), else Neovim ---
if [[ "$DOT_VIM_MODE" == 0 ]] && has micro /opt/homebrew/bin/micro; then
    export EDITOR=micro VISUAL=micro
elif has nvim /opt/homebrew/bin/nvim; then
    export EDITOR=nvim VISUAL=nvim
fi
