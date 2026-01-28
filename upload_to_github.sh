#!/bin/bash

echo "🚀 开始上传 Model-Parameter-Analysis-Tool 到 GitHub..."
echo ""

cd "/Users/liuqing8/我的project-产品经理第一课/projects 模型参数分析玩具"

# 配置远程仓库
echo "📦 配置远程仓库..."
git remote add origin https://github.com/qingliu1617-art/Model-Parameter-Analysis-Tool.git 2>/dev/null || git remote set-url origin https://github.com/qingliu1617-art/Model-Parameter-Analysis-Tool.git

# 推送到GitHub
echo ""
echo "📤 正在推送到GitHub..."
echo "⚠️  如果要求输入凭证："
echo "   Username: qingliu1617-art"
echo "   Password: 使用你的Personal Access Token（不是GitHub密码！）"
echo ""
echo "如果没有Token，请访问: https://github.com/settings/tokens/new"
echo ""

git branch -M main
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 上传成功！"
    echo ""
    echo "🌐 查看你的仓库："
    echo "   https://github.com/qingliu1617-art/Model-Parameter-Analysis-Tool"
    echo ""
    open "https://github.com/qingliu1617-art/Model-Parameter-Analysis-Tool"
else
    echo ""
    echo "❌ 上传失败。可能需要配置认证。"
    echo ""
    echo "请选择以下方式之一："
    echo ""
    echo "方式1: 使用GitHub Desktop (最简单)"
    echo "  1. 下载: https://desktop.github.com/"
    echo "  2. 登录GitHub账号"
    echo "  3. Add Local Repository: $(pwd)"
    echo "  4. 点击 Publish repository"
    echo ""
    echo "方式2: 创建Personal Access Token"
    echo "  1. 访问: https://github.com/settings/tokens/new"
    echo "  2. 勾选 'repo' 权限"
    echo "  3. 生成Token并复制"
    echo "  4. 重新运行此脚本，用Token作为密码"
    echo ""
fi
