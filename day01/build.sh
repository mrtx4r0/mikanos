#! /bin/sh -ex

# day01のhello.cのビルドスクリプト
cd $HOME/osbook/day01/c

# -target x86_64-pc-win32-coff はWindows向けのCOFF形式のファイルを出力する
clang -target x86_64-pc-win32-coff \
	-mno-red-zone -fno-stack-protector -fshort-wchar -Wall -c hello.c

# lld-link PE形式の実行可能ファイルを作るリンカ
# 入力はCOFF形式である必要があり、そのためコンパイルをCOFF形式としている
lld-link /subsystem:efi_application /entry:EfiMain /out:hello.efi hello.o
