# safe_deploy.ps1
param(
    [string] = "main"
)

 = "C:\Users\Andrey\AI_Sandbox"
 = "\projects\python\telegram_bot"

Set-Location 

Write-Host "🔄 Pull последних изменений из Git..."
git pull origin 

if (True) {
    Write-Host "✅ Pull успешен"
    
    # 1. Запускаем тесты (если есть)
    Write-Host "🧪 Запуск тестов..."
    Set-Location 
    
    # Простой тест: проверяем синтаксис Python
     = python -m py_compile main.py 2>&1
    if (0 -eq 0) {
        Write-Host "✅ Синтаксис корректен"
        
        # 2. Останавливаем старую службу
        Write-Host "🛑 Остановка службы TelegramBot..."
        Stop-Service TelegramBot -ErrorAction SilentlyContinue
        
        # 3. Запускаем новую службу
        Write-Host "🚀 Запуск службы TelegramBot..."
        Start-Service TelegramBot
        
        if (True) {
            Write-Host "✅ Деплой успешен! Бот перезапущен."
        } else {
            Write-Host "❌ Ошибка при запуске службы"
        }
    } else {
        Write-Host "❌ Ошибка в синтаксисе Python:"
        Write-Host 
        Write-Host "⚠️ Деплой остановлен из-за ошибки"
    }
} else {
    Write-Host "❌ Ошибка при pull"
}
