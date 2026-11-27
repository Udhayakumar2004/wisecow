#!/usr/bin/env bash

SRVPORT=4499
RSPFILE=response

rm -f "$RSPFILE"
mkfifo "$RSPFILE"

handleRequest() {
    while IFS= read -r line; do
        line=${line%$'\r'}
        [ -z "$line" ] && break
    done

    mod=$(fortune)
    body="<html><body><pre>$(cowsay "$mod")</pre></body></html>"

    {
        printf 'HTTP/1.1 200 OK\r\n'
        printf 'Content-Type: text/html; charset=utf-8\r\n'
        printf 'Connection: close\r\n'
        printf 'Content-Length: %s\r\n' "${#body}"
        printf '\r\n%s' "$body"
    } > "$RSPFILE"
}

prerequisites() {
    command -v cowsay >/dev/null 2>&1 &&
    command -v fortune >/dev/null 2>&1 || {
        echo "Install prerequisites."
        exit 1
    }
}

main() {
    prerequisites
    echo "Wisdom served on port=$SRVPORT..."

    while true; do
        cat "$RSPFILE" | nc -lN "$SRVPORT" | handleRequest
        sleep 0.01
    done
}

main