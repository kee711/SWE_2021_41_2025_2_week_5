#!/bin/bash

# 정리할 파일들이 있는 폴더
FILES_DIR="./files"

# files 폴더 안의 파일들을 하나씩 확인
for file in "$FILES_DIR"/*; do
    # 파일 이름만 추출
    filename=$(basename "$file")

    # 파일인지 확인 (디렉토리 무시)
    if [ -f "$file" ]; then
        # 첫 글자 추출 → 소문자로 변환
        first_char=$(echo "${filename:0:1}" | tr '[:upper:]' '[:lower:]')
        # 이동할 대상 폴더
        target_dir="./$first_char"
        mv "$file" "$target_dir/"
    fi
done