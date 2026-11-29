# Cybersecurity-Piscine-02

# ファイル一覧
| ファイル名 | 概要 |
| --- | --- |
| `ft_otp` | 本体プログラム、-g でキーを暗号化して、 -k でそのファイルでHOTPアルゴリズムを使ってワンタイムパスワードを出力する |
| `hotp.sh` | アルゴリズム本体。`$0 [key] [counter]`でその時点でのワンタイムパスワードを生成する |
| `genkey.sh` | 補助プログラム。keyを生成する。32バイトの１６進数文字列（６４文字）を生成する |
| `differ.sh` | 補助プログラム。ft_otp.keyを使って、ft_otpとoathtoolの結果を出力する |
| `test.sh` | テストプログラム。ft_otpのテストを行う |
| `oathtool` | oathtoolプログラム。42の環境でこのコマンドが使えなかったので、dockerで実装 |
