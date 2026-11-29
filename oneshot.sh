#!/bin/bash

length="${1:-64}"
./genkey.sh $length > key.hex
./ft_otp -g key.hex
./ft_otp -k ./ft_otp.key
echo
./oathtool --totp $(cat key.hex)
