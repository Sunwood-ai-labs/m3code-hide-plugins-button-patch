# m3code-hide-plugins-button-patch

M3 Code (`MiaAI-Lab/m3code`) の画面右下に固定表示されるフローティング `Plugins` ボタン（`position: fixed; bottom: 14px; right: 16px; z-index: 50`）を削除するためのパッチです。

モバイルブラウザや狭い画面幅でチャット入力欄の送信ボタンに重なって誤タップしやすい問題を解消します。

## 対象

- 対象リポジトリ: `MiaAI-Lab/m3code`
- 動作確認コミット: `b04a1049af3a1d33ac37f7da6d01d90894575278`
- 対象ファイル: `apps/web/src/components/M3PluginSlotHost.tsx`

## パッチ内容

- [patches/hide-plugins-button.patch](patches/hide-plugins-button.patch)
  - `M3PluginSlotHost` 末尾のフローティング `<button aria-label={gt("M3 Plugins")}>...</button>` を削除します。
  - プラグインスロット本体やサーバー側の API は変更しません。

## 使い方

### Windows (PowerShell)

パッチ適用・`apps/web` の再ビルド・`apps/server/dist/client` への反映までまとめて実行します。

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code"
```

パッチ適用のみ行う場合:

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code" -SkipBuild
```

元に戻す場合:

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code" -Revert
```

### macOS / Linux

```bash
./apply-patch.sh /path/to/m3code
```

### `git apply` で直接適用する場合

```bash
git -C /path/to/m3code apply /path/to/m3code-hide-plugins-button-patch/patches/hide-plugins-button.patch
```

反映後、稼働中の M3 Code サーバーがある場合は再起動せずブラウザ / アプリをリロードするだけで表示が更新されます。

## License

MIT
