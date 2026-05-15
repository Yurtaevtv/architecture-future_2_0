# Task 1 
## Устанавливаем terraform через зеркало
Выполняем инструкции из https://yandex.cloud/ru/docs/cli/quickstart#yandex-account_1

```
curl -sSL https://storage.yandexcloud.net/yandexcloud-yc/install.sh | bash
```

```
brew install zsh-completion
```

Скрипт установки автоматически дополнит конфигурационный файл ~/.zshrc: (заменить )
```
# The next line updates PATH for Yandex Cloud CLI.
if [ -f '/Users/yurtaevtv/yandex-cloud/path.bash.inc' ]; then source '/Users/yurtaevtv/yandex-cloud/path.bash.inc'; fi
# The next line enables shell command completion for yc.
if [ -f '/Users/yurtaevtv/yandex-cloud/completion.zsh.inc' ]; then source '/Users/yurtaevtv/yandex-cloud/completion.zsh.inc'; fi
````


```
if [ -f $(brew --prefix)/etc/zsh_completion ]; then
. $(brew --prefix)/etc/zsh_completion
fi
```

Инициализируем yc 
yc init --username=tim-20051@yandex.ru


Обновляем токены
```
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```
