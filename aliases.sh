#!/usr/bin/env bash
# ============================================================
# aliases.sh — набор повседневных алиасов для unix-систем
# Подключение: source ~/aliases.sh  (или добавить в ~/.bashrc)
# ============================================================

# ---------- Навигация ----------
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'          # вернуться в предыдущую директорию

# ---------- Просмотр файлов (ls) ----------
alias ls='ls --color=auto'
alias ll='ls -lh'          # подробный список, размеры в человекочитаемом виде
alias la='ls -lha'         # то же + скрытые файлы
alias lt='ls -lht'         # сортировка по времени изменения
alias lS='ls -lhS'         # сортировка по размеру
alias l.='ls -d .*'        # только скрытые файлы

# ---------- Безопасность файловых операций ----------
alias cp='cp -iv'          # спрашивать перед перезаписью, показывать что копируется
alias mv='mv -iv'
alias rm='rm -Iv'          # подтверждение при удалении 3+ файлов
alias mkdir='mkdir -pv'    # создавать родительские директории

# ---------- Поиск ----------
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias hg='history | grep'  # поиск по истории команд
alias ff='find . -type f -name'   # ff "*.log" — поиск файла по имени
alias fd.='find . -type d -name'  # поиск директории по имени

# ---------- Диск и размеры ----------
alias df='df -h'
alias du='du -h'
alias dus='du -sh * | sort -h'    # размеры всего в текущей папке, по возрастанию
alias free='free -h'

# ---------- Процессы и система ----------
alias psg='ps aux | grep -v grep | grep -i'  # psg nginx — найти процесс
alias topc='ps aux --sort=-%cpu | head -15'  # топ по CPU
alias topm='ps aux --sort=-%mem | head -15'  # топ по памяти
alias k9='kill -9'
alias ports='ss -tulanp'                     # открытые порты
alias path='echo -e ${PATH//:/\\n}'          # PATH построчно
alias now='date +"%Y-%m-%d %H:%M:%S"'

# ---------- Сеть ----------
alias myip='curl -s ifconfig.me && echo'     # внешний IP
alias localip="ip -4 addr show | grep -oP '(?<=inet\s)\d+(\.\d+){3}'"
alias ping='ping -c 5'                       # не пинговать бесконечно
alias wget='wget -c'                         # докачивать файлы
alias headers='curl -sI'                     # headers example.com — HTTP-заголовки

# ---------- Git ----------
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit -m'
alias gca='git commit --amend'
alias gp='git push'
alias gpl='git pull --rebase'
alias gco='git checkout'
alias gb='git branch -vv'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate -15'
alias gst='git stash'
alias gstp='git stash pop'

# ---------- Архивы ----------
alias tarc='tar -czvf'     # tarc archive.tar.gz dir/ — создать
alias tarx='tar -xzvf'     # tarx archive.tar.gz — распаковать
alias tart='tar -tzvf'     # посмотреть содержимое

# ---------- Пакеты (apt / debian-подобные) ----------
alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias search='apt search'

# ---------- Разное ----------
alias c='clear'
alias h='history'
alias j='jobs -l'
alias e='$EDITOR'
alias v='vim'
alias sv='sudo vim'
alias reload='source ~/.bashrc'   # перечитать конфиг шелла
alias week='date +%V'             # номер недели
alias timer='echo "Таймер запущен. Ctrl-D — стоп." && date && time cat && date'
alias sha='shasum -a 256'
alias untabify="sed -i 's/\t/    /g'"   # заменить табы на пробелы в файле
alias count='ls -1 | wc -l'             # число файлов в текущей папке
alias biggest='du -ah . | sort -rh | head -20'  # 20 самых больших файлов/папок
alias watch='watch '        # пробел в конце позволяет watch работать с алиасами
alias sudo='sudo '          # то же для sudo

# ---------- Docker ----------
alias d='docker'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias di='docker images'
alias dex='docker exec -it'         # dex <container> bash
alias dlog='docker logs -f --tail 100'
alias dstop='docker stop $(docker ps -q)'      # остановить все контейнеры
alias dclean='docker system prune -f'          # почистить неиспользуемое
alias dc='docker compose'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs -f --tail 100'

# ---------- systemd / логи ----------
alias sc='sudo systemctl'
alias scs='sudo systemctl status'
alias scr='sudo systemctl restart'
alias sce='sudo systemctl enable --now'
alias jc='journalctl -u'            # jc nginx — логи юнита
alias jcf='journalctl -f'           # логи в реальном времени
alias jce='journalctl -p err -b'    # ошибки с последней загрузки

# ---------- Python / Node ----------
alias py='python3'
alias venv='python3 -m venv .venv && source .venv/bin/activate'
alias act='source .venv/bin/activate'
alias pipup='pip install --upgrade pip'
alias serve='python3 -m http.server 8000'   # быстрый веб-сервер в текущей папке
alias json='python3 -m json.tool'           # cat data.json | json — красивый вывод
alias ni='npm install'
alias nr='npm run'
alias ns='npm start'

# ---------- tmux ----------
alias t='tmux'
alias ta='tmux attach -t'
alias tls='tmux ls'
alias tn='tmux new -s'
alias tk='tmux kill-session -t'

# ---------- Права доступа ----------
alias chx='chmod +x'                # сделать исполняемым
alias 644='chmod 644'
alias 755='chmod 755'
alias own='sudo chown -R $USER:$USER'   # забрать файлы себе
alias perms='stat -c "%a %n"'       # perms file — показать права числом

# ---------- SSH ----------
alias sshconfig='$EDITOR ~/.ssh/config'
alias sshkey='cat ~/.ssh/id_ed25519.pub'   # показать публичный ключ
alias keygen='ssh-keygen -t ed25519'
alias tunnel='ssh -N -L'            # tunnel 8080:localhost:80 user@host

# ---------- Буфер обмена (X11 / Wayland) ----------
alias copy='xclip -selection clipboard'    # cat file | copy
alias paste='xclip -selection clipboard -o'
# для Wayland: alias copy='wl-copy' ; alias paste='wl-paste'

# ---------- Ещё мелочи ----------
alias weather='curl -s wttr.in/?format=3'  # погода одной строкой
alias cheat='curl -s cheat.sh'             # cheat tar — шпаргалка по команде
alias please='sudo $(fc -ln -1)'           # повторить последнюю команду с sudo
alias diskspace='df -h | grep -E "^/dev"'  # только реальные диски
alias listening='ss -tlnp'                 # кто слушает порты (TCP)
alias reboot-required='[ -f /var/run/reboot-required ] && echo "Нужна перезагрузка" || echo "Перезагрузка не нужна"'
alias tailf='tail -f -n 100'
alias mnt='mount | column -t'              # список монтирований красиво
alias genpass='openssl rand -base64 16'    # сгенерировать пароль
alias epoch='date +%s'                     # unix timestamp
alias usage='du -sh .[!.]* * 2>/dev/null | sort -h'  # размеры всего, включая скрытое
