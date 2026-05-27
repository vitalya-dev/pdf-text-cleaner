#!/bin/bash

get_clipboard_text() {
    wl-paste -p
}

clean_text() {
    tr '\n' ' ' | tr -s ' '
}

set_clipboard_text() {
    wl-copy
}

# Запуск конвейера обработки текста
get_clipboard_text | clean_text | set_clipboard_text

