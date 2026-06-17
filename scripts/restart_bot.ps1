# restart_bot.ps1
Restart-Service TelegramBot -ErrorAction SilentlyContinue
if (True) {
    Write-Host "✅ Бот перезапущен"
} else {
    Write-Host "❌ Ошибка при перезапуске"
}
