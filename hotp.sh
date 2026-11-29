#!/bin/bash

Digit=6

hotp() {
	local key="$2" counter="$1"
	HS=$(HMAC_SHA_1 "$key" "$counter")
	Sbits="$(DT "$HS")"
	Snum="$(StToNum "$Sbits")"
	D="$((Snum % (10 ** Digit)))"
	printf "%06d" "$D"
}

# generate HMAC_SHA_1 
# e.g. HMAC_SHA_1 1233 323 -> 352DCCF4ED7620F5564D881BC6DB61C4E912CC7B%
HMAC_SHA_1() {
	local key="$1" counter="$2"
	printf "%016x" "$counter" \
		| xxd -r -ps \
		| openssl mac -digest SHA1 -macopt hexkey:"$1" HMAC \
		| tr -d '\n'
}

# truncate decimal
# *** String[0] is 1 byte. 1 byte is 2 characters in this function.
# DT(String) // String = String[0]...String[19]
#  Let OffsetBits be the low-order 4 bits of String[19]
#  Offset = StToNum(OffsetBits) // 0 <= OffSet <= 15
#  Let P = String[OffSet]...String[OffSet+3]
#  Return the Last 31 bits of P # 右端から31ビットを取り出したものが「Last 31 bits」
DT() {
	String="$(echo -n "$1")"
	OffsetBits="${String:39:1}"
	Offset="$((16#$OffsetBits * 2))" # multiply by 2 because 1 byte is 2 characters
	P="${String:$Offset:8}"
	printf "%x" "$((16#$P & 16#7fffffff))"
}

# hex
StToNum() {
	Hex2Dec "$1"
}

# hex to decimal
Hex2Dec() {
	echo -n "$((16#$1))"
}

hotp "$@"
