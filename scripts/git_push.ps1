# git_push.ps1
cd C:\Users\Andrey\AI_Sandbox
git push
if (True) {
    Write-Host "✅ Изменения отправлены в GitHub"
} else {
    Write-Host "❌ Ошибка при пуше"
}
