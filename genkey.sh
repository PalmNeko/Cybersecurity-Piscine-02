#!/bin/bash

byte_num="${1:-32}"
openssl rand -hex "$byte_num" | tr -d '\n'