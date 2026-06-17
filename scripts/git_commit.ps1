# git_commit.ps1
param(
    [string] = "Обновление кода"
)

cd C:\Users\Andrey\AI_Sandbox
git add .
git commit -m 
if (True) {
    Write-Host "✅ Коммит создан: "
} else {
    Write-Host "❌ Ошибка при создании коммита"
}
