# apple-cleanup-windows
Windows用 Appleゴミ掃除ツール
Apple Cleanup for Windows

🍎 iPhone・Mac由来の不要ファイルをWindowsから削除！

WindowsパソコンでiPhoneを使い、USBメモリーなどの外部ストレージにファイルを保存していると、環境によってはApple製品が作成する不要な管理ファイルが残ることがあります。

これらは本来の写真や文書などとは別に作られる、いわば「ファイルのゴミ」のようなものです。

WindowsでUSBメモリーのファイルを整理するときに邪魔になることもあります。

Apple Cleanup for Windows は、こうした不要ファイルを簡単に見つけて削除するためのツールです。

🧹 削除対象

._ で始まるファイル（AppleDoubleファイル）
.DS_Store（Finderが作成する管理ファイル）
💻 使い方

使い方はとても簡単です。

AppleCleanup.bat と AppleCleanup.ps1 を同じフォルダーに置きます。
AppleCleanup.bat を実行します。
対象ドライブを選択します。
検出されたファイル一覧を確認します。
削除してよければ確認に進みます。
これだけで不要ファイルを整理できます。

⚠️ 注意事項

Windows環境で使用するツールです。
BATファイルとPS1ファイルは必ず同じフォルダーに置いてください。
削除前に対象ファイルの一覧が表示されます。内容を確認してから削除してください。
必要なファイルが含まれていないか、削除前に確認してください。
