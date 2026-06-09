#!/bin/bash
export MSYS_NO_PATHCONV=1

case "$1" in
  build_generator)
    docker build -t generator ./generator
    ;;
  run_generator)
    docker run --rm -v "$(pwd)/data:/data" generator
    ;;
  create_local_data)
    python generator/generate.py local_data
    ;;
  build_reporter)
    docker build -t reporter ./analyzer
    ;;
  run_reporter)
    docker run --rm -v "$(pwd)/data:/data" reporter
    ;;
  structure)
    find .
    ;;
  clear_data)
    rm -f data/*.csv data/*.html
    ;;
  inside_generator)
    docker run --rm -v "$(pwd)/data:/data" --entrypoint ls generator -la /data
    ;;
  inside_reporter)
    docker run --rm -v "$(pwd)/data:/data" --entrypoint ls reporter -la /data
    ;;
  *)
    echo "Неизвестная команда: $1"
    ;;
esac
