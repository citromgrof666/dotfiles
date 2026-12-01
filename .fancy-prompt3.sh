#!/usr/bin/env bash
# SOURCE: https://github.com/pombadev/fancy-linux-prompt
# I slightly modified it to my own preference

# Prevent Python's venv activate script from modifying PS1 on its own
export VIRTUAL_ENV_DISABLE_PROMPT=1

__powerline() {
    if [[ -z ${__POWERLINE_COLORS_LOADED+6769420} ]]; then
        readonly __POWERLINE_COLORS_LOADED=1

        # Unicode symbols
        readonly GIT_BRANCH_CHANGED_SYMBOL='+'
        readonly GIT_NEED_PULL_SYMBOL='⇣'
        readonly GIT_NEED_PUSH_SYMBOL='⇡'
        readonly PS_SYMBOL='🐧'

        # Solarized & custom 256-color palette
        readonly BG_BASE00="\\[$(tput setab 11)\\]"
        readonly BG_BASE01="\\[$(tput setab 10)\\]"
        readonly BG_BASE02="\\[$(tput setab 0)\\]"
        readonly BG_BASE03="\\[$(tput setab 8)\\]"
        readonly BG_BASE0="\\[$(tput setab 12)\\]"
        readonly BG_BASE1="\\[$(tput setab 14)\\]"
        readonly BG_BASE2="\\[$(tput setab 7)\\]"
        readonly BG_BASE3="\\[$(tput setab 15)\\]"
        readonly BG_BLUE="\\[$(tput setab 4)\\]"
        readonly BG_DEEP_COBALT='\[\e[48;5;24m\]'
        readonly BG_ROYAL_BLUE='\[\e[48;5;26m\]'
        readonly BG_DARK_PLUM='\[\e[48;5;54m\]'
        readonly BG_DARK_TEAL='\[\e[48;5;23m\]'
        readonly BG_COLOR1='\[\e[48;5;240m\]'
        readonly BG_COLOR2='\[\e[48;5;238m\]'
        readonly BG_COLOR3='\[\e[48;5;238m\]'
        readonly BG_COLOR4='\[\e[48;5;31m\]'
        readonly BG_COLOR5='\[\e[48;5;31m\]'
        readonly BG_COLOR6='\[\e[48;5;237m\]'
        readonly BG_COLOR7='\[\e[48;5;237m\]'
        readonly BG_COLOR8='\[\e[48;5;161m\]'
        readonly BG_COLOR9='\[\e[48;5;161m\]'
        readonly BG_CYAN="\\[$(tput setab 6)\\]"
        readonly BG_GREEN="\\[$(tput setab 2)\\]"
        readonly BG_FOREST_GREEN='\[\e[48;5;28m\]'
        readonly BG_DEEP_HUNTER_GREEN='\[\e[48;5;22m\]'
        readonly BG_MAGENTA="\\[$(tput setab 5)\\]"
        readonly BG_ORANGE="\\[$(tput setab 9)\\]"
        readonly BG_RED="\\[$(tput setab 1)\\]"
        readonly BG_DEEP_CRIMSON_RED='\[\e[48;5;124m\]'
        readonly BG_DARK_MAROON_RED='\[\e[48;5;88m\]'
        readonly BG_VIOLET="\\[$(tput setab 13)\\]"
        readonly BG_YELLOW="\\[$(tput setab 3)\\]"
        readonly BOLD="\\[$(tput bold)\\]"
        readonly DIM="\\[$(tput dim)\\]"
        readonly FG_BASE00="\\[$(tput setaf 11)\\]"
        readonly FG_BASE01="\\[$(tput setaf 10)\\]"
        readonly FG_BASE02="\\[$(tput setaf 0)\\]"
        readonly FG_BASE03="\\[$(tput setaf 8)\\]"
        readonly FG_BASE0="\\[$(tput setaf 12)\\]"
        readonly FG_BASE1="\\[$(tput setaf 14)\\]"
        readonly FG_BASE2="\\[$(tput setaf 7)\\]"
        readonly FG_BASE3="\\[$(tput setaf 15)\\]"
        readonly FG_BLUE="\\[$(tput setaf 4)\\]"
        readonly FG_DEEP_COBALT='\[\e[38;5;24m\]'
        readonly FG_ROYAL_BLUE='\[\e[38;5;26m\]'
        readonly FG_DARK_PLUM='\[\e[38;5;54m\]'
        readonly FG_DARK_TEAL='\[\e[38;5;23m\]'
        readonly FG_COLOR1='\[\e[38;5;250m\]'
        readonly FG_COLOR2='\[\e[38;5;240m\]'
        readonly FG_COLOR3='\[\e[38;5;250m\]'
        readonly FG_COLOR4='\[\e[38;5;238m\]'
        readonly FG_COLOR6='\[\e[38;5;31m\]'
        readonly FG_COLOR7='\[\e[38;5;250m\]'
        readonly FG_COLOR8='\[\e[38;5;237m\]'
        readonly FG_COLOR9='\[\e[38;5;161m\]'
        readonly FG_CYAN="\\[$(tput setaf 6)\\]"
        readonly FG_GREEN="\\[$(tput setaf 2)\\]"
        readonly FG_FOREST_GREEN='\[\e[38;5;28m\]'
        readonly FG_DEEP_HUNTER_GREEN='\[\e[38;5;22m\]'
        readonly FG_MAGENTA="\\[$(tput setaf 5)\\]"
        readonly FG_ORANGE="\\[$(tput setaf 9)\\]"
        readonly FG_RED="\\[$(tput setaf 1)\\]"
        readonly FG_DEEP_CRIMSON_RED='\[\e[38;5;124m\]'
        readonly FG_DARK_MAROON_RED='\[\e[38;5;88m\]'
        readonly FG_VIOLET="\\[$(tput setaf 13)\\]"
        readonly FG_YELLOW="\\[$(tput setaf 3)\\]"
        readonly RESET="\\[$(tput sgr0)\\]"
        readonly REVERSE="\\[$(tput rev)\\]"
    fi

    __git_info() {
        # Work inside any subdirectory of a Git repository
        git rev-parse --is-inside-work-tree >/dev/null 2>&1 || return

        local aheadN
        local behindN
        local branch
        local detached
        local sync_marks
        local label
        local stats

        # Get current branch name, or mark detached HEAD if not on a symbolic branch
        detached=0
        if branch="$(git symbolic-ref --short HEAD 2>/dev/null)"; then
            :
        elif branch="$(git describe --tags --always 2>/dev/null)"; then
            detached=1
        else
            return
        fi

        # How many commits local branch is ahead/behind of remote
        stats="$(git status --porcelain --branch 2>/dev/null | grep '^##' | grep -o '\[.\+\]$')"
        aheadN="$(echo "$stats" | grep -o 'ahead [0-9]\+' | grep -o '[0-9]\+')"
        behindN="$(echo "$stats" | grep -o 'behind [0-9]\+' | grep -o '[0-9]\+')"

        sync_marks=""
        [ -n "$aheadN" ] && sync_marks+="${GIT_NEED_PUSH_SYMBOL}${aheadN}"
        if [ -n "$behindN" ]; then
            [ -n "$sync_marks" ] && sync_marks+=" "
            sync_marks+="${GIT_NEED_PULL_SYMBOL}${behindN}"
        fi

        label="$branch"
        [ "$detached" -eq 1 ] && label="HEAD@$branch"
        [ -n "$sync_marks" ] && label+=" ($sync_marks)"

        # Return "dirty|..." or "clean|..." so ps1() can match arrow colors
        if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
            printf "dirty|%s [%s]" "$label" "$GIT_BRANCH_CHANGED_SYMBOL"
        else
            printf "clean|%s" "$label"
        fi
    }

    ps1() {
        local exit_code=$?

        local bg_exit fg_exit
        if [ "$exit_code" -eq 0 ]; then
            bg_exit="$BG_DEEP_HUNTER_GREEN"
            fg_exit="$FG_DEEP_HUNTER_GREEN"
            exit_label="•ᴗ•"
        else
            bg_exit="$BG_DARK_MAROON_RED"
            fg_exit="$FG_DARK_MAROON_RED"
            exit_label="$exit_code"
            case "${#exit_code}" in
                1) exit_label=" ${exit_code} " ;;
                2) exit_label=" ${exit_code}" ;;
                *) exit_label="${exit_code}" ;;
            esac
        fi

        # 0. newline
        PS1="\n"

        # 1. exit status
        PS1+="${bg_exit}${FG_BASE3}${BOLD}"
        PS1+="  $exit_label "
        PS1+="${RESET}"

        local prev_fg="$fg_exit"

        # 2. git (only when inside a git repo)
        local git_raw
        git_raw="$(__git_info)"

        if [ -n "$git_raw" ]; then
            local git_state="${git_raw%%|*}"
            local git_text="${git_raw#*|}"
            local bg_git fg_git

            bg_git="$BG_DEEP_COBALT"
            fg_git="$FG_DEEP_COBALT"

            # Arrow from Exit pill -> Git pill, then Git text
            PS1+="${bg_git}${prev_fg}${RESET}${bg_git}${FG_BASE3}"
            PS1+=" ${git_text} "
            PS1+="${RESET}"

            prev_fg="$fg_git"
        fi

        # 3. python venv (only when a virtualenv is active)
        if [ -n "$VIRTUAL_ENV" ]; then
            local venv_name="${VIRTUAL_ENV##*/}"

            local bg_venv='\[\e[48;5;61m\]'
            local fg_venv='\[\e[38;5;61m\]'

            # Optional: if your venv folder is generically named ".venv" or "venv",
            # uncomment the next 3 lines to display the parent project folder name instead:
            # if [[ "$venv_name" == ".venv" || "$venv_name" == "venv" ]]; then
            #     venv_name="$(basename "$(dirname "$VIRTUAL_ENV")")"
            # fi

            PS1+="${bg_venv}${prev_fg}${RESET}${bg_venv}${FG_BASE3}"
            PS1+=" ${venv_name} "
            PS1+="${RESET}"

            prev_fg="$fg_venv"
        fi

        # 4. cwd
        PS1+="${BG_DARK_PLUM}${prev_fg}${RESET}${BG_DARK_PLUM}${FG_BASE3}"
        PS1+=' \w '
        PS1+="${RESET}${FG_DARK_PLUM}${RESET}"

        # 5. second line prompt symbol
        PS1+="\n ${FG_MAGENTA}${BOLD}"
        local second_line_prompt_symbol
        if [ "$UID" -eq 0 ]; then
            second_line_prompt_symbol='#'
        else
            second_line_prompt_symbol='$'
        fi
        PS1+="${second_line_prompt_symbol} "
        PS1+="${RESET}"
    }

    PROMPT_COMMAND=ps1
}

# Skip if not interactive shell
[[ $- == *i* ]] || return
__powerline
unset __powerline
