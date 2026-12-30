#!/usr/bin/env bash
# Pretend to be a queue of customers. Stop with Ctrl + C.
menu=("cake=1" "cookie=3" "bread=2&cookie=1" "dragon=1")
while true; do
  order=${menu[RANDOM % 4]}
  curl -s "http://localhost:8080/order?$order" || echo "The shop is closed!"
  sleep 1
done
