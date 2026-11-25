# dotfiles

## Windows の Neovim

Windows ネイティブの PowerShell 7 で、リポジトリ直下から実行します。

```powershell
./setup.ps1 -WhatIf
./setup.ps1
```

`nvim.exe` が PATH に見つからなければ WinGet で安定版を導入します。設定の配置だけ行う場合は `./setup.ps1 -SkipInstall` を使います。

設定は通常 `%LOCALAPPDATA%\nvim\init.lua` にコピーされます。`XDG_CONFIG_HOME` と `NVIM_APPNAME` を設定している場合は、その値に従います。同じ設定を再配置する必要はありません。差分がある `init.lua` や既存の `init.vim` がある場合は、先に内容を確認し、必要な設定を手動で移してください。

インストール後はターミナルを開き直し、`nvim --version` と `nvim` で確認できます。`jj` で挿入モードを抜ける操作や `sh` などの分割移動を引き継ぎ、`Ctrl+E` で組み込みのファイルブラウザーを開きます。

macOS 用のセットアップは `setup.sh` です。
