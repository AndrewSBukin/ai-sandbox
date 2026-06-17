import os
import logging
from dotenv import load_dotenv
from telegram import Update
from telegram.ext import Application, CommandHandler, MessageHandler, filters, ContextTypes

load_dotenv()

BOT_TOKEN = os.getenv("BOT_TOKEN")
ENV = os.getenv("BOT_ENV", "production")

if not BOT_TOKEN:
    raise ValueError("BOT_TOKEN не найден!")

# Настройка логирования
if ENV == "dev":
    logging.basicConfig(level=logging.DEBUG, format="%(asctime)s - %(levelname)s - %(message)s")
    print("🚀 Запуск в режиме РАЗРАБОТКИ (dev)")
else:
    logging.basicConfig(level=logging.INFO, format="%(asctime)s - %(levelname)s - %(message)s")
    print("🚀 Запуск в ПРОДАКШН-режиме")


async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    chat_id = update.effective_chat.id
    await update.message.reply_text(
        f"Привет! ID этого чата: {chat_id}\n"
        "Отправь любое сообщение — я повторю его.\n"
        "Команды: /start, /help, /say <текст>"
    )


async def help_command(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "Команды:\n"
        "/start — приветствие\n"
        "/help — справка\n"
        "/say <текст> — отправить сообщение в чат"
    )


async def say(update: Update, context: ContextTypes.DEFAULT_TYPE):
    if not context.args:
        await update.message.reply_text("Укажите текст: /say Привет")
        return
    text = " ".join(context.args)
    await update.message.reply_text(f"📢 {text}")


async def echo(update: Update, context: ContextTypes.DEFAULT_TYPE):
    user_message = update.message.text
    await update.message.reply_text(f"Эхо: {user_message}")


def main():
    app = Application.builder().token(BOT_TOKEN).build()

    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("help", help_command))
    app.add_handler(CommandHandler("say", say))
    app.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, echo))

    print(f"✅ Бот запущен в режиме: {ENV}")
    app.run_polling()


if __name__ == "__main__":
    main()
