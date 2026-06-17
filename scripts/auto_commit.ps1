# auto_commit.ps1
param(
    [string] = "Auto-commit: 2026-06-17 12:00"
)

 = "C:\Users\Andrey\AI_Sandbox"
Set-Location 

# Проверяем, есть ли изменения
git add .
 = git status --porcelain

if () {
    Write-Host "📝 Обнаружены изменения:"
    git status --short
    
    # Проверяем, запущен ли бот
     = Get-Process python* | Where-Object { .Path -like "*telegram_bot*" }
    if () {
        Write-Host "⚠️ Бот запущен! Остановите его перед commit? (Y/N)"
        # Здесь можно добавить остановку, но пока просто предупреждаем
    }
    
    git commit -m 
    Write-Host "✅ Commit создан: "
    
    # Опционально: git push
    # git push origin main
} else {
    Write-Host "✅ Нет изменений для commit"
}
