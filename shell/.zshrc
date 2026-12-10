export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
[[ ! -f "$ZSH/oh-my-zsh.sh" ]] || source "$ZSH/oh-my-zsh.sh"

# External PC keyboards send several different Home/End sequences.
bindkey "^[[H"  beginning-of-line
bindkey "^[OH"  beginning-of-line
bindkey "^[[1~" beginning-of-line
bindkey "^[[7~" beginning-of-line
bindkey "^[[F"  end-of-line
bindkey "^[OF"  end-of-line
bindkey "^[[4~" end-of-line
bindkey "^[[8~" end-of-line
