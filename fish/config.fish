fish_add_path /opt/homebrew/bin
fish_add_path $HOME/go/bin
fish_add_path /Applications/diagon

# Directory aliases
alias python="/usr/bin/python3"

# Cloud aliases

alias n="nvim ."

# Git aliases
alias gst="git status"
alias gd="git diff"
alias gpl="git pull"
alias gc="git commit"
alias gp="git push"
alias gs="git switch"
alias gsl="git switch @{-1}"
alias gaa="git add ."
alias gac="git commit -a -m"

# Task warrior aliases
alias ta="task add"
alias tl="task list"
alias td="task done"
alias trm="task delete"

# Colors
set theme_primary                                   1e0b13 
set theme_secondary                                 e46876 
set theme_primary_variant                           8e79af 
set theme_time                                      6780b1 
set theme_prompt                                    ffffff 
set theme_hilight                                   e4c284 

set -g theme_color_user                             $theme_hilight
set -g theme_color_host                             $theme_primary_variant
set -g theme_color_separator                        brblack
set -g theme_color_normal                           normal
set -g theme_color_time                             $theme_time
set -g theme_color_path                             $theme_primary
set -g theme_color_prompt                           $theme_prompt
set -g theme_color_virtualenv                       $theme_secondary
set -g theme_color_status_prefix                    $theme_hilight
set -g theme_color_status_jobs                      $theme_primary
set -g theme_color_status_rw                        $theme_primary
set -g theme_display_group                          no
set -g theme_prompt_segment_separator_color         $theme_primary
set -g theme_prompt_userhost_separator              '.'
set -g __fish_git_prompt_char_branch_begin          '['
set -g __fish_git_prompt_char_branch_end            ']'
set -g __fish_git_prompt_color_branch_begin         brblack
set -g __fish_git_prompt_color_branch_end           brblack
set -g __fish_git_prompt_color_branch               $theme_secondary
