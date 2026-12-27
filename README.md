# 球衣修衣样张图册

GitHub Pages 单链接图册：浏览、单张下载、浏览器内打包下载全部。

## 本地更新图片

1. 把新的 `.jpg` 放进 `images/`
2. 在本目录运行（PowerShell）：

```powershell
Get-ChildItem .\images -Filter *.jpg | Sort-Object Name | ForEach-Object Name |
  ConvertTo-Json | Set-Content .\images.json -Encoding utf8
```

3. `git add` / `commit` / `push`

## Pages 地址

发布后形如：`https://<用户名>.github.io/jersey-gallery/`
