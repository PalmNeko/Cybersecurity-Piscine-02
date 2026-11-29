#!/bin/bash

file="$1" # ft_otp.key
if ! [ -f $file ] || [ -z "$file" ]; then
    echo "$file: not found"
    exit 1
fi

ft_otp_res="$(./ft_otp -k $file)"
oathtool_res="$(./oathtool --totp "$(./ft_otp -d $file)")"

(
    echo FT_OTP_RES OATHTOOL_RES;
    echo $ft_otp_res $oathtool_res;
) | column -t
