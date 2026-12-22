# RNOKPP Telegram Bot

[![Build Status](https://img.shields.io/github/actions/workflow/status/fre5h/rnokpp-telegram-bot/ci.yml?branch=main&style=flat-square)](https://github.com/fre5h/rnokpp-telegram-bot/actions?query=workflow%3ACI+branch%3Amain+)

Source code of [https://t.me/rnokpp_bot](https://t.me/rnokpp_bot)

This bot decodes an РНОКПП (Ukrainian tax number) into gender and date of birth, and generates random valid numbers.

The bot runs as an AWS Lambda behind a Function URL, and receives updates through a Telegram webhook.

## Commands

- `/start` – help text;
- `/getinfo` – asks for an РНОКПП and replies with its gender and birthdate. Typing a number without a command does the same;
- `/random` – one random valid РНОКПП;
- `/randomn` – choose 2, 3, 5, 10 or 20 random valid РНОКПП.

## Build

```sh
make test
make aws_lambda              # archive.zip with the bootstrap binary (linux/arm64)
make aws_lambda ARCH=amd64   # the same for an x86_64 function
```

> 🧠 Fully written by humans
