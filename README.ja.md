<div align="center">

<p>
  <img src="assets/readme/header-ja.svg" alt="m3code-hide-plugins-button-patch 日本語ヘッダーバナー" width="100%" />
</p>

<h1>m3code-hide-plugins-button-patch</h1>

<p>
  M3 Code の右下に固定表示される <strong>Plugins</strong> ボタンを削除し、スマホや狭い画面でチャット送信ボタンに重なる問題を解消するパッチです。
</p>

<p>
  <a href="https://github.com/Sunwood-ai-labs/m3code-hide-plugins-button-patch/actions/workflows/ci.yml"><img src="https://github.com/Sunwood-ai-labs/m3code-hide-plugins-button-patch/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI ステータス" /></a>
  <a href="https://github.com/MiaAI-Lab/m3code"><img src="https://img.shields.io/badge/Target-MiaAI--Lab%2Fm3code-F472B6?style=flat-square" alt="対象リポジトリ MiaAI-Lab/m3code" /></a>
  <a href="https://github.com/Sunwood-ai-labs/m3code-hide-plugins-button-patch/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-MIT-60A5FA?style=flat-square" alt="MIT ライセンス" /></a>
</p>

<p>
  <a href="README.md"><img src="https://img.shields.io/badge/Language-English-2D2640?style=for-the-badge" alt="英語 README" /></a>
  <a href="README.ja.md"><img src="https://img.shields.io/badge/%E8%A8%80%E8%AA%9E-%E6%97%A5%E6%9C%AC%E8%AA%9E-7C3AED?style=for-the-badge" alt="日本語 README" /></a>
</p>

</div>

## 📱 同じ位置を押すとどうなる？

幅390pxで送信ボタンの中央をクリックしました。ピンクの送信ボタンの下半分に注目してください。

**適用前**　Plugins が開き、送信は0件でした。

<a href="assets/readme/ja-before-detail.png"><img src="assets/readme/ja-before-detail.png" alt="Plugins が送信ボタンの下半分を覆う" width="560" /></a>

**適用後**　入力したメッセージが1件、ローカルのテスト環境に届きました。

<a href="assets/readme/ja-after-detail.png"><img src="assets/readme/ja-after-detail.png" alt="送信ボタンの矢印全体が見える" width="560" /></a>

### チャット画面全体

左が適用前、右が適用後です。画像を選ぶと原寸で開きます。

<p><a href="assets/readme/ja-before.png"><img src="assets/readme/ja-before.png" alt="適用前の会話画面" width="48%" /></a> <a href="assets/readme/ja-after.png"><img src="assets/readme/ja-after.png" alt="適用後の会話画面" width="48%" /></a></p>

### PCでの表示

幅1280pxでは、適用前から送信ボタンと Plugins が離れています。どちらも同じ位置（931, 799）で1件ずつ送信できました。

<a href="assets/readme/ja-pc-before.png"><img src="assets/readme/ja-pc-before.png" alt="PCでの適用前" width="100%" /></a>

<a href="assets/readme/ja-pc-after.png"><img src="assets/readme/ja-pc-after.png" alt="PCでの適用後" width="100%" /></a>

**撮影条件**　M3 Code `b04a1049` の実際のチャット画面を、架空の開発会話とローカルのテスト接続で描画しました。390 × 844 と 1280 × 844、ズーム100%、DPR 2、Iris ダークを使用。狭幅では入力欄を展開し、同じ文を入力して（351, 801）をクリックしました。実サーバーやモデルには送信していません。

全プロジェクト・全環境で、Settings → Labs の「Boring sidebar (group by project)」をオン、「Two-line folder rows」をオフにしました。

## ✨ 概要

[MiaAI-Lab/m3code](https://github.com/MiaAI-Lab/m3code) の `M3PluginSlotHost` は、画面右下に `position: fixed; bottom: 14px; right: 16px; z-index: 50` でフローティングの `Plugins` ボタンを表示します。モバイルブラウザや狭いウィンドウ幅ではチャット入力欄の送信ボタンに重なり、誤タップの原因になります。

このリポジトリでは、そのフローティングボタンだけを最小限の差分で削除し、`apps/web` の再ビルドと `apps/server/dist/client` への反映まで 1 コマンドで行えるパッチとスクリプトを提供します。

## 🎯 対象

| 項目 | 内容 |
| --- | --- |
| 対象リポジトリ | [`MiaAI-Lab/m3code`](https://github.com/MiaAI-Lab/m3code) |
| 動作確認コミット | `b04a1049af3a1d33ac37f7da6d01d90894575278` |
| 対象ファイル | `apps/web/src/components/M3PluginSlotHost.tsx` |

## 🧩 パッチ内容

- [`patches/hide-plugins-button.patch`](patches/hide-plugins-button.patch) は `M3PluginSlotHost` 末尾の右下固定 `<button aria-label={gt("M3 Plugins")}>...</button>` のみを削除します。
- プラグインの iframe スロット本体、`postMessage` ブリッジ、サーバー側の `/api/m3-plugins` API には手を加えません。

## 🚀 使い方

### Windows (PowerShell)

パッチ適用・`apps/web` の再ビルド・`apps/server/dist/client` への反映（ディレクトリが存在する場合）をまとめて実行します。

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code"
```

パッチ適用のみ行う場合（ビルドを省略）:

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code" -SkipBuild
```

パッチを元に戻す場合:

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code" -Revert
```

### macOS / Linux

```bash
./apply-patch.sh /path/to/m3code
```

ビルド省略・復元オプション:

```bash
./apply-patch.sh /path/to/m3code --skip-build
./apply-patch.sh /path/to/m3code --revert
```

### `git apply` で直接適用する場合

```bash
git -C /path/to/m3code apply /path/to/m3code-hide-plugins-button-patch/patches/hide-plugins-button.patch
```

> [!TIP]
> M3 Code サーバーは `apps/server/dist/client` から静的ファイルを直接配信するため、反映後はサーバーを再起動せずブラウザやアプリをリロードするだけで表示が切り替わります。

## 🗂️ リポジトリ構成

```text
m3code-hide-plugins-button-patch/
├── .github/workflows/ci.yml           # パッチ・スクリプト構文・README 検証 CI
├── .readme-polish.json                # README 構成・アセット検証マニフェスト
├── assets/readme/
│   ├── *.png                          # 英日版の実画面比較
│   ├── icon.svg                       # フラットジオメトリックアイコン
│   ├── header.svg                     # 英語版 README ヘッダーバナー
│   └── header-ja.svg                  # 日本語版 README ヘッダーバナー
├── patches/
│   └── hide-plugins-button.patch      # M3PluginSlotHost.tsx 用の最小パッチ
├── scripts/
│   └── lint_readme_polish.py          # ローカル README・アセットチェッカー
├── apply-patch.ps1                    # Windows 用 適用・ビルド・反映・復元スクリプト
├── apply-patch.sh                     # macOS/Linux 用 適用・ビルド・反映・復元スクリプト
├── README.md                          # 英語ドキュメント
├── README.ja.md                       # 日本語ドキュメント
└── LICENSE                            # MIT ライセンス
```

## 🧪 検証

外部依存なしでローカルの README・パッチチェックを実行できます。

```bash
python scripts/lint_readme_polish.py --repo .
git apply --stat patches/hide-plugins-button.patch
```

## 📄 ライセンス

[MIT License](LICENSE) のもとで公開しています。

画面の出典 [M3 Code](https://github.com/MiaAI-Lab/m3code/tree/b04a1049af3a1d33ac37f7da6d01d90894575278) · [MIT](https://github.com/MiaAI-Lab/m3code/blob/b04a1049af3a1d33ac37f7da6d01d90894575278/LICENSE) · © 2026 T3 Tools Inc. and MiaAI-Lab.
