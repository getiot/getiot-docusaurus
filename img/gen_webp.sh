#!/bin/bash

# 检查是否提供了文件名
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <image-file.jpg/png>"
    exit 1
fi

# 获取输入文件名和扩展名
input_file="$1"
output_file="${input_file%.*}.webp"

# 检查文件是否存在
if [ ! -f "$input_file" ]; then
    echo "Error: File '$input_file' not found!"
    exit 1
fi

# 使用 cwebp 转换文件
cwebp -q 80 "$input_file" -o "$output_file"

# 检查转换是否成功
if [ $? -eq 0 ]; then
    echo "Conversion successful: '$output_file' created."
else
    echo "Error: Conversion failed."
    exit 1
fi

