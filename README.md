# scp-tool

SCP一括ファイル転送スクリプト

## 概要

複数のサーバに対してファイルまたはディレクトリを SCP 経由で一括転送するためのシンプルなシェルスクリプトです。

サーバ一覧を `server.txt` に記載し、実行時に転送元ファイル（またはディレクトリ）と転送先ディレクトリを指定します。

---

## ファイル構成

```text
.
├── README.md
├── run.sh
└── server.txt.sample
```

### server.txt

サンプルファイルをコピーして作成します。

```bash
cp server.txt.sample server.txt
```

実行対象サーバを1行ずつ記載します。

```text
server01
server02
server03
```

ユーザ名を含めることも可能です。

```text
user1@server01
user2@server02
user3@server03
```

---

## インストール

実行権限を付与します。

```bash
chmod +x run.sh
```

---

## 使用方法

### ファイル転送

```bash
./run.sh test.sh /tmp
```

実際には以下のように実行されます。

```bash
scp -pr test.sh server01:/tmp
scp -pr test.sh server02:/tmp
scp -pr test.sh server03:/tmp
```

---

### ディレクトリ転送

```bash
./run.sh scripts/ /tmp
```

実際には以下のように実行されます。

```bash
scp -pr scripts/ server01:/tmp
scp -pr scripts/ server02:/tmp
scp -pr scripts/ server03:/tmp
```

---

## 出力例

```text
=== server01 2026-06-11 20:00:01 ===
test.sh                                     100%   15KB   1.2MB/s   00:00
SUCCESS

=== server02 2026-06-11 20:00:03 ===
test.sh                                     100%   15KB   1.1MB/s   00:00
SUCCESS
```

---

## 前提条件

* SSH 接続が可能であること
* 公開鍵認証が設定されていること
* 実行ユーザに対象サーバへの接続権限があること
* 転送先ディレクトリが事前に作成されていること

---

## 制限事項

* 本ツールはサーバごとに順次転送を行います。
* 大容量ファイルの転送には時間がかかる場合があります。
* 差分転送には対応していません。
* 転送先ディレクトリは事前に存在している必要があります。
* ファイルの同期機能はありません。

---

## 推奨用途

* スクリプトの一括配布
* 設定ファイルの配布
* ログ取得用ツールの配布
* メンテナンス用ファイルの配布

大量ファイルの同期や定期的な配布を行う場合は、rsync の利用を推奨します。

### 補足

SCP はファイルの所有者（Owner）およびグループ（Group）情報を転送する機能を持っていません。
そのため、転送先では SSH 接続ユーザおよびそのプライマリグループが設定されます。
