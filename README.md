# 💄 Lumière Artistry Studio - Mobile Booking Solution (Flutter)

[![Flutter](https://img.shields.io/badge/Framework-Flutter-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Language-Dart-0175C2?logo=dart)](https://dart.dev)
[![University](https://img.shields.io/badge/University-Dai%20Nam-red.svg)](https://dainam.edu.vn)

## 📌 Giới thiệu
**Lumière Artistry Studio** là ứng dụng di động hỗ trợ đặt lịch làm đẹp chuyên nghiệp, được xây dựng để tối ưu hóa trải nghiệm khách hàng và quản lý vận hành Studio. Dự án tập trung vào tính thẩm mỹ cao (UI) và luồng xử lý dữ liệu logic (UX).

## 📱 Video Demo
Dưới đây là video giới thiệu toàn bộ luồng hoạt động của ứng dụng, bao gồm các tính năng: Khám phá dịch vụ, Đặt lịch hẹn, Quản lý My Bookings và Chỉnh sửa hồ sơ cá nhân.

<div align="center">
  <video >[Uploading Recording 2026-03-26 001259.zip…]()
</video>
  <p><i>Trải nghiệm người dùng trên Lumière App</i></p>
</div>

## ✨ Các tính năng chính (Key Features)

### 1. Hệ thống Khám phá Dịch vụ (Explore)
*   **Phân loại thông minh:** Hỗ trợ tìm kiếm theo danh mục (Spa, Hair, Nails, Makeup, Brows).
*   **Chi tiết dịch vụ:** Hiển thị đánh giá (Rating), khoảng cách và giá thành minh bạch.

### 2. Luồng đặt lịch "Smart Booking"
*   **Horizontal Calendar:** Trình chọn ngày được thiết kế ngang giúp tối ưu không gian màn hình.
*   **Time Slot Management:** Tự động phân loại khung giờ Buổi sáng và Buổi chiều để khách hàng dễ dàng lựa chọn.
*   **Xác nhận QR Code:** Sau khi đặt lịch thành công, hệ thống sinh mã QR giúp khách hàng check-in tại quầy nhanh chóng.

### 3. Quản lý Tài khoản & Cá nhân hóa
*   **Profile Management:** Cho phép cập nhật thông tin cá nhân, số điện thoại và ngày sinh với Validation chặt chẽ.
<img width="352" height="566" alt="image" src="https://github.com/user-attachments/assets/1b6eafe4-e54f-4478-b4ce-378719ebfc4c" />
<img width="370" height="617" alt="image" src="https://github.com/user-attachments/assets/a8a7cb45-5c4d-4636-b102-2ff625dd9cef" />
<img width="367" height="575" alt="image" src="https://github.com/user-attachments/assets/eba06f99-9c28-404e-9982-c5da917e6445" />
<img width="435" height="642" alt="image" src="https://github.com/user-attachments/assets/cdbf5e2d-3b7e-42f0-8ff5-1ae93521aca8" />


*   **My Bookings:** Theo dõi trạng thái các lịch hẹn (Đã xác nhận, Chờ xác nhận) và xem chi tiết dịch vụ đã đặt.
*   <img width="367" height="568" alt="image" src="https://github.com/user-attachments/assets/3367981d-d746-41d7-854d-4daacf1a74f2" />
<img width="388" height="568" alt="image" src="https://github.com/user-attachments/assets/6ea2a6f8-1b04-44d7-8e31-0cd8d2821a46" />
<img width="367" height="592" alt="image" src="https://github.com/user-attachments/assets/52a27300-f0ac-4e41-9357-223cb7acdd8b" />






*   **Payment Methods:** Tích hợp giả lập thanh toán qua Apple Pay, Google Pay và thẻ Visa/Mastercard.

## 🛠 Thách thức kỹ thuật & Giải pháp

### Tối ưu hóa UI/UX
*   **Vấn đề:** Giao diện nhiều hình ảnh chất lượng cao dễ gây giật lag (stuttering).
*   **Giải pháp:** Áp dụng `CachedNetworkImage` và tối ưu hóa việc render danh sách bằng `ListView.builder` để đạt 60 FPS.

### Xử lý Logic thời gian
*   **Thách thức:** Định dạng ngày tháng tiếng Việt đồng bộ trên mọi nền tảng.
*   **Giải pháp:** Sử dụng thư viện `intl` kết hợp với `initializeDateFormatting('vi_VN')` để đảm bảo hiển thị đúng Thứ/Ngày/Tháng như trong video demo.

## 📂 Cấu trúc thư mục (Architecture)
```text
lib/
├── core/
│   └── constants/        # Mã màu #F2426E và Style của Lumière
├── models/               # Cấu trúc dữ liệu cho Services, Bookings
├── screens/              
│   ├── home/             # Màn hình chính & Dashboard
│   ├── booking/          # Logic đặt lịch & QR Receipt
│   └── profile/          # Chỉnh sửa hồ sơ & Cài đặt
└── widgets/              # Các thành phần tái sử dụng (CustomButton, CategoryIcon)
