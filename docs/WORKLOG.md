# WEEKLY WORKLOG — TUẦN 1

**Dự án:** Advanced ALB: Routing by Path/Host/Header, Weighted Target Groups, and Lambda Targets  
**Môn học:** Cloud Computing (CLCO332779E_01FIE)  
**Môi trường:** AWS Learner Lab — `us-east-1`

## 1. Thành viên A — Nguyễn Công Thành (24110131)

**Vai trò:** Trưởng nhóm — Networking, ALB Routing, Security Groups và GitHub.

| STT | Công việc | Kết quả | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Nghiên cứu cơ sở lý thuyết | Tìm hiểu ALB, VPC, SG Chaining | 2,5 |
| 2 | Thiết kế định tuyến và bảo mật | Bảng Listener Rules, Security Groups và Tags | 3,0 |
| 3 | Thiết lập nền tảng AWS | Kiểm tra VPC, IAM và tạo 3 Security Groups | 2,0 |
| 4 | Khởi tạo GitHub và Worklog | Quản lý tài liệu và phân công nhóm | 1,5 |
| | **Tổng cộng** | | **9,0** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

**Vai trò:** Compute (EC2, ECS Fargate, Lambda), S3, Athena và sơ đồ kiến trúc.

| STT | Công việc | Kết quả | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Nghiên cứu cơ sở lý thuyết | Tìm hiểu EC2, ECS Fargate, Lambda, S3 và Athena | 3,0 |
| 2 | Thiết kế sơ đồ kiến trúc | Hoàn thiện sơ đồ kiến trúc tổng thể trên Draw.io | 3,0 |
| 3 | Thiết lập nền tảng AWS | Tạo 2 S3 Buckets, cấu hình Bucket Policy và Tags | 3,0 |
| 4 | Cập nhật GitHub và Worklog | Tổng hợp tài liệu, ảnh minh chứng và nhật ký công việc | 1,0 |
| | **Tổng cộng** | | **10,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | --- |
| A — Nguyễn Công Thành | 9,0 | Cần xác nhận |
| B — Nguyễn Tuấn Anh | 10,0 | Cần xác nhận |
| **Tổng cộng** | **19,0** | Cần xác nhận |

> Số giờ dự kiến được giữ nguyên theo mục 4.3 của báo cáo Word tuần 1 mới nhất. Nhóm cần xác nhận số giờ thực tế trước khi nộp Worklog chính thức.

## 4. Kết quả tuần 1

- Hoàn thiện thiết kế Listener Rules, ma trận Security Groups và sơ đồ kiến trúc.
- Kiểm tra Default VPC, hai Public Subnets (`us-east-1a`, `us-east-1b`) và `LabRole`.
- Khởi tạo `alb-sg`, `ec2-sg`, `ecs-sg` theo cơ chế SG Chaining.
- Tạo hai S3 Buckets phục vụ ALB Access Logs và Athena Results; cấu hình Bucket Policy và Tags.
- Khởi tạo GitHub Repository, tổ chức tài liệu và tổng hợp minh chứng.

## 5. Kế hoạch tuần 2

- Triển khai EC2 V1/V2, ECS Fargate, Lambda và ALB.
- Cấu hình Target Groups, Listener Rules và kiểm thử phân phối 90/10.
- Kiểm thử ghi Access Logs vào S3 và truy vấn bằng Athena.

## 6. Ghi nhận sử dụng AI

Nhóm sử dụng ChatGPT Plus để hỗ trợ nghiên cứu lý thuyết, giải thích cấu hình, tham khảo thiết kế, hướng dẫn triển khai, xử lý lỗi và chuẩn hóa báo cáo. Theo báo cáo tuần 1, các thao tác triển khai AWS và thu thập minh chứng do thành viên trực tiếp thực hiện.
