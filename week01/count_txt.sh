#!/bin/bash

if [[ $# -gt 1 ]]; then
    echo "用法：bash count_txt.sh [文件夹路径]" >&2
    exit 1
fi

directory=${1-.}
if [[ ! -d "$directory" || ! -r "$directory" || ! -x "$directory" ]]; then
    echo "无法访问文件夹：$directory" >&2
    exit 1
fi

# 包含隐藏文件，空目录中没有匹配项时跳过循环。
shopt -s dotglob nullglob
count=0
for file in "$directory"/*.txt; do
    if [[ -f "$file" && ! -L "$file" ]]; then
        count=$((count + 1))
    fi
done

echo "$count"
