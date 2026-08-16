#!/bin/bash

# 1. Dọn dẹp container cũ nếu có để tránh trùng tên
docker rm -f rikkei-frontend-qa > /dev/null 2>&1

echo "--- Đang khởi tạo container rikkei-frontend-qa ---"
# 2. Khởi chạy container với biến môi trường API_ENDPOINT
docker run -d \
  --name rikkei-frontend-qa \
  -e API_ENDPOINT=https://qa-api.rikkei.edu.vn \
  nginx

echo "--- Kiểm tra biến môi trường bên trong container ---"
# 3. Sử dụng docker exec để in giá trị biến môi trường
# Lưu ý: Dùng sh -c để container hiểu lệnh echo của hệ thống bên trong nó
echo -n "Giá trị của API_ENDPOINT là: "
docker exec rikkei-frontend-qa sh -c 'echo $API_ENDPOINT'

echo "--- Hoàn thành ---"
