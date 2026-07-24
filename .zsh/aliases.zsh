alias v="nvim"
alias sourcerc="source ~/.zshrc && source ~/.zprofile"
alias update="brew update && brew upgrade"

alias lms="cd ~/Works/lms/ && source .venv/bin/activate && nvm use v22.16.0 && ulimit -n 4095"
alias lms2="cd ~/Works/lms-web/ && nvm use v22.16.0"
alias runfront="no_cache=yes WEBPACK_PUBLIC_HOST=localhost yarn dev"
alias runserver="ENV=local no_cache=yes invoke server"
alias dbup="./run alembic -x dburl='mysql+pymysql://root:@localhost/lms_dev?charset=utf8,mysql+pymysql://root:@localhost/lms_test?charset=utf8' upgrade head"
dbdown() {
  local steps="${1:-1}"
  ./run alembic \
    -x "dburl=mysql+pymysql://root:@localhost/lms_dev?charset=utf8,mysql+pymysql://root:@localhost/lms_test?charset=utf8" \
    downgrade "-$steps"
}
