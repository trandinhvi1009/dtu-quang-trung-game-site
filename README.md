# Ca Trực Quang Trung

Game mô phỏng 3D góc nhìn thứ nhất/thứ ba tại khuôn viên Đại học Duy Tân, cơ sở Quang Trung, Đà Nẵng. Cảnh trường, cổng hai làn, nhà xe, xe máy và đạo cụ được dựng trong Three.js; nhân vật là model 3D rigged có animation.

## Chạy game

### Windows

Nhấp đúp `start-game.bat`. Tệp sẽ dùng Node.js nếu có, nếu không sẽ thử Python 3. Cửa sổ máy chủ sẽ hiện địa chỉ `http://localhost:8080`; mở địa chỉ đó trong trình duyệt. Giữ cửa sổ máy chủ mở trong lúc chơi; đóng cửa sổ sẽ dừng game.

Nếu Windows báo không tìm thấy Node.js hoặc Python, cài [Node.js](https://nodejs.org/) hoặc [Python 3](https://www.python.org/downloads/windows/), sau đó chạy lại tệp `.bat`.

### Các hệ điều hành khác hoặc chạy thủ công

Mở terminal tại thư mục project và chạy một trong các lệnh sau (cần Node.js hoặc Python 3):

```powershell
node serve.mjs
```

Hoặc dùng máy chủ Python có sẵn:

```sh
python3 -m http.server 8080
```

Trên Windows có thể dùng `py -m http.server 8080` hoặc `python -m http.server 8080`. Sau khi máy chủ khởi động, mở `http://localhost:8080` trong trình duyệt. Không mở tệp HTML trực tiếp bằng `file://`, vì game dùng JavaScript modules cần máy chủ web.

Game tải Three.js từ jsDelivr và font Be Vietnam Pro từ Google Fonts, vì vậy trình duyệt cần kết nối Internet. Có thể mở cấu hình **Duy Tan Campus Guard** trong `.vscode/launch.json` khi máy chủ đang chạy.

Nếu cổng 8080 đang được dùng, dừng ứng dụng đang dùng cổng đó hoặc chạy `python -m http.server <cổng-khác>` rồi mở `http://localhost:<cổng-khác>`.

## Điều khiển

- `W A S D` hoặc các phím mũi tên: di chuyển; giữ `Shift` để chạy.
- Chuột: quan sát; bấm vào cảnh để khóa chuột, `Esc` để mở khóa.
- `Space`: nhảy qua chướng ngại vật thấp, hẹp; vật thể cao hoặc quá rộng vẫn chặn đường.
- `E`: kiểm tra thẻ, căn xe vào ô, xác nhận thẻ ra cổng, ngồi ở ghế hoặc ngủ tại giường phòng trực.
- `V`: chuyển góc nhìn thứ nhất/thứ ba.
- Góc nhìn thứ ba lùi xa hơn để quan sát khu vực; sơ đồ góc phải hiển thị toàn khuôn viên.
- `J`, `B`, `I`: mở nhiệm vụ, cửa hàng và tủ đồ.
- Nút **Bắt đầu tan học** trong bảng nhiệm vụ gọi sinh viên đã gửi xe ra lấy xe.
- Mở **Cài đặt → Phím di chuyển** để xem hoặc gán lại phím. Nhấn vào phím muốn đổi, rồi nhấn phím mới; nhấn `Esc` để hủy. Lựa chọn được lưu riêng trên trình duyệt đang chơi.

Tiến trình, tiền và vật phẩm được lưu cục bộ trong trình duyệt.

Một ngày trong game kéo dài 12 phút thời gian thực. Đồng hồ, trời sáng/tối, mặt trời, mặt trăng và đèn khuôn viên thay đổi theo thời gian. Từ 18:30 đến trước 06:00, có thể đến giường trong phòng trực để ngủ và chuyển thẳng sang 06:00 ngày hôm sau. Ngày và giờ trong game được lưu cục bộ cùng tiến trình.

## Tài nguyên

Nguồn và giấy phép nhân vật 3D được ghi trong [`assets/ATTRIBUTION.md`](assets/ATTRIBUTION.md).
