#!/bin/sh
# The public half of an ed25519 key as 64 hex digits, which is what key.pub holds. usage: pubkey.sh <private key>
openssl pkey -in "$1" -pubout -outform DER | tail -c 32 | od -An -v -tx1 | tr -d ' \n'
