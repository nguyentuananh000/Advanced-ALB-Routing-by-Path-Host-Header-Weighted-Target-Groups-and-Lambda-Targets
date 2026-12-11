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
---

# WEEKLY WORKLOG — TUẦN 2

**Mục tiêu:** Triển khai các chức năng chính của hệ thống Advanced ALB trên AWS Learner Lab và kiểm thử từng thành phần.

## 1. Thành viên A — Nguyễn Công Thành (24110131)

**Vai trò:** Networking, ALB Routing, Security Groups và kiểm thử hệ thống.

| STT | Công việc | Kết quả dự kiến | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Khởi tạo Application Load Balancer | ALB hoạt động trên 2 Availability Zones | 2,0 |
| 2 | Cấu hình Target Groups và Listener Rules | Định tuyến theo Path, Host, Header và Query String | 2,5 |
| 3 | Cấu hình Canary Deployment | Phân phối lưu lượng EC2 V1/V2 theo tỷ lệ 90/10 | 2,0 |
| 4 | Kiểm thử và cập nhật GitHub | Script kiểm thử Routing, ảnh minh chứng và Worklog | 1,5 |
| | **Tổng cộng** | | **8,0** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

**Vai trò:** Compute (EC2, ECS Fargate, Lambda), S3 và Athena.

| STT | Công việc | Kết quả dự kiến | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Triển khai EC2 V1/V2 | Hai phiên bản ứng dụng hoạt động trên EC2 | 2,0 |
| 2 | Triển khai ECS Fargate | Container hoạt động và đăng ký vào Target Group | 2,5 |
| 3 | Triển khai AWS Lambda | Lambda xử lý request từ ALB và trả về JSON | 1,5 |
| 4 | Kiểm thử Access Logs và Athena | Ghi log vào S3, tạo bảng và thực hiện truy vấn SQL | 1,5 |
| 5 | Cập nhật GitHub và Worklog | Source code, cấu hình và ảnh minh chứng | 0,5 |
| | **Tổng cộng** | | **8,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | --- |
| A — Nguyễn Công Thành | 8,0 | Chưa thực hiện |
| B — Nguyễn Tuấn Anh | 8,0 | Chưa thực hiện |
| **Tổng cộng** | **16,0** | Chưa thực hiện |

## 4. Kết quả dự kiến tuần 2

- Triển khai thành công EC2 V1/V2, ECS Fargate và Lambda.
- Hoàn thiện ALB và 4 Target Groups.
- Kiểm thử định tuyến theo Path, Host, Header và Query String.
- Kiểm thử Host-based Routing bằng Host Header, không cần tên miền thực.
- Kiểm thử Canary Deployment với tỷ lệ 90/10.
- Kiểm tra ALB Access Logs trên S3 và truy vấn bằng Athena.
- Cập nhật source code, commit, ảnh minh chứng và Worklog trên GitHub.

## 5. Trạng thái thực hiện

Chưa triển khai — Kế hoạch công việc tuần 2.