#!/bin/bash

byte_num="${1:-64}"
openssl rand -hex "$(($byte_num / 2 + 1))" \
    | cut -c -$byte_num \
    | tr -d '\n'
