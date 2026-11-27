# dotfiles

## macOS のアプリ

Homebrew を導入済みの Mac で、リポジトリ直下から実行します。

```sh
brew bundle install --file=./Brewfile --no-upgrade
```

Windows の一覧と同じ開発ツール・アプリに加え、macOS では Zsh の追加補完を導入します。Docker Desktop と Chrome を使わない端末では、該当する行を Brewfile から外してから実行できます。

## Windows のアプリ

リポジトリ直下から WinGet でまとめて導入します。

```powershell
winget import -i .\windows\winget.json --no-upgrade
```

- 基本ツールは Git、GitHub CLI、VS Code、Neovim、fzf、zoxide、ripgrep です。Git for Windows には Git Bash も含まれます。
- Windows では、PowerShell で使えるページャーとして less も導入します。
- Docker Desktop と Chrome は macOS の Brewfile に合わせて含めています。使わない端末では、該当する項目を一覧から外してから実行できます。
- mise は両 OS の一覧に含まれます。Node や Yarn のバージョンは各プロジェクトで管理します。Zsh の追加補完は macOS 側に含まれます。

バージョン指定は省略しています。`--no-upgrade` を付けると、既に導入済みのアプリは更新をスキップします。

インポート後は PowerShell 7 で `./setup.ps1 -SkipInstall` を実行すると、Neovim の設定だけ配置できます。

## Windows の Neovim

Windows ネイティブの PowerShell 7 で、リポジトリ直下から実行します。

```powershell
./setup.ps1 -WhatIf
./setup.ps1
```

`nvim.exe` が PATH に見つからなければ WinGet で安定版を導入します。posh-git が見つからなければ PowerShell Gallery から現在のユーザー向けに導入します。Neovim 設定の配置だけ行う場合は `./setup.ps1 -SkipInstall` を使います。

設定は通常 `%LOCALAPPDATA%\nvim\init.lua` にコピーされます。`XDG_CONFIG_HOME` と `NVIM_APPNAME` を設定している場合は、その値に従います。同じ設定を再配置する必要はありません。差分がある `init.lua` や既存の `init.vim` がある場合は、先に内容を確認し、必要な設定を手動で移してください。

インストール後はターミナルを開き直し、`nvim --version` と `nvim` で確認できます。`jj` で挿入モードを抜ける操作や `sh` などの分割移動を引き継ぎ、`Ctrl+E` で組み込みのファイルブラウザーを開きます。

## シェル設定

Windows では WinGet でアプリを導入したあと、`./setup.ps1` で posh-git を、`Install-Module PSFzf -Scope CurrentUser` で PSFzf を導入できます。既存の `$PROFILE` に以下を追加し、リポジトリの実際のパスに合わせてください。

```powershell
. "$HOME/Development/dotfiles/powershell/profile.ps1"
```

`Ctrl+R` で履歴、`Ctrl+T` でファイルを検索できます。`z` は訪問済みのディレクトリへ移動し、`zi` は候補を一覧から選びます。

macOS では、アプリ導入後に `bash setup.sh` で Zsh・VS Code・Neovim の設定をリンクします。リポジトリのパスはスクリプトの位置から解決します。既存の設定と衝突した場合は、対象のパスを表示し、上書きせず終了コード 1 を返します。Zsh を開き直すと `Ctrl+R`、`Ctrl+T`、`z`、`zi` が使えます。

## mise

WinGet または Homebrew で導入したあと、ターミナルを開き直して `mise --version` で確認します。`mise.toml` があるプロジェクトでは、内容を確認してから以下を実行します。

```sh
mise install
mise exec -- node --version
```

`mise exec` は対象コマンドだけプロジェクトの環境で実行できます。普段使いの fnm や nvm から切り替える前に、この方法で動作を確認できます。既存の `.node-version` や `.nvmrc` を mise で使う場合は、`mise settings add idiomatic_version_file_enable_tools node` で読み込みを有効にします。

## VS Code の設定と日本語 IME

VS Code の「Preferences: Open User Settings (JSON)」を開き、`vscode/settings.json` の共通設定と、対応する OS の IME 設定のキーを既存の JSON オブジェクトに追加・更新します。IME ファイルは設定の差分です。

- Windows は `vscode/ime.windows.json` を使います。今使っている `im-select.exe` を VS Code から PATH で実行できるようにします。
- macOS は `vscode/ime.macos.json` を使います。`brew tap daipeihust/tap` と `brew install im-select` で導入できます。英数入力に切り替えた状態で `im-select` を実行し、表示された ID が `com.apple.keylayout.ABC` と異なる場合は `defaultIM` をその値に調整します。VS Code から PATH で見つからない場合は、2つのコマンド設定に `command -v im-select` で確認した絶対パスを指定します。

`setup.sh` で共通設定をリンク済みの場合、User Settings への編集はリポジトリにも反映されます。IME の差分を適用する前に、リンクをローカルのコピーへ置き換えてください。

VSCodeVim の Ex コマンド連携には、VS Code から PATH で見える `nvim` が必要です。適用後は VS Code を再起動し、Markdown で日本語入力からノーマルモードに戻ると英数へ切り替わり、挿入モードへ入ると元の入力方式に戻ることを確認します。
