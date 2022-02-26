# Personal Telegram Bot

> Vendored from [JafarBadour/Personal-Telegram-Bot](https://github.com/JafarBadour/Personal-Telegram-Bot).
> It is not part of the classification pipeline — it was used to drive the
> training machine remotely (kick off runs, pull down checkpoints and plots)
> while the experiments in `../../models/` were running.

Runs bash commands on a host and sends files back to the user over Telegram.

Code is pretty simple

Steps to run


* Create new telegram bot using @BotFather from telegram. The @BotFather will send you an
API token then you can insert in the code, check below
  
* Configure it through the environment -- nothing is hard-coded:

| Variable | Meaning | Default |
|---|---|---|
| `TELEGRAM_API_TOKEN` | the token @BotFather gave you | -- (required) |
| `DEVICE_PASSWORD` | sudo password of the host the bot runs on | -- (required) |
| `WHITELIST_PATH` | file of telegram chat_ids allowed to use the bot; created on first login, appended on every login | `./whitelist` |
| `LAST_DATE_PATH` | file holding the id of the last message the bot processed | `./last_date` |

```bash
export TELEGRAM_API_TOKEN=...
export DEVICE_PASSWORD=...
pip install -r requirements.txt
python personal_bot.py
```

## Using the bot

* ```jlogin *password*``` you type password of the device

    You will get a verdict

* ```jlogout``` to logout from this account

* ```sendme file relative_path``` where ```relative_path``` is the relative path for the file required to be sent

* ```sendme photo relative_path``` to send as a photo
  
* ```sendme video relative_path``` to send as a video

* ```sudo nordvpn connect germany``` this is just a bash command to run on your server machine


* Any other command is possible here is an animated gif for the possibility

![Demo](./animated.gif)


