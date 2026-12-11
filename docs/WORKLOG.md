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
| A — Nguyễn Công Thành | 8,0 | 9,0 |
| B — Nguyễn Tuấn Anh | 8,0 | 10,0 |
| **Tổng cộng** | **16,0** | **19,00** |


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

**Mục tiêu:** Triển khai Core Features và kiểm thử từng thành phần của hệ thống Advanced ALB trên AWS Learner Lab.

## 1. Thành viên A — Nguyễn Công Thành (24110131)

**Vai trò:** Trưởng nhóm — EC2 V1/V2, ALB Listener Rules và Script Test.

| STT | Công việc | Kết quả dự kiến | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Triển khai EC2 V1/V2 và Target Groups | 2 EC2 t3.micro, User Data, tg-ec2-v1 và tg-ec2-v2 | 2,5 |
| 2 | Triển khai ALB và Listener Rules | Internet-facing ALB trên 2 AZ, cấu hình 6 rules và Weighted 90/10 | 2,5 |
| 3 | Viết script kiểm thử | Kiểm thử Host, Header, Query, Path và thống kê Canary với 100–200 request | 2,0 |
| 4 | Cập nhật GitHub và Worklog | User Data, test_routing.sh, ảnh minh chứng và Worklog | 1,0 |
| | **Tổng cộng** | | **8,0** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

**Vai trò:** ECS Fargate, AWS Lambda và Target Groups.

| STT | Công việc | Kết quả dự kiến | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Triển khai ECS Fargate | ECS Cluster, Task Definition, ECS Service và tg-ecs | 3,0 |
| 2 | Triển khai AWS Lambda | Hàm Python 3.12 trả JSON theo định dạng ALB và tg-lambda | 2,5 |
| 3 | Kiểm thử và tích hợp ALB | Kiểm thử độc lập ECS, Lambda và tích hợp vào ALB trên tài khoản chính | 1,5 |
| 4 | Cập nhật GitHub và Worklog | Source code ECS, Lambda, ảnh minh chứng và Worklog | 1,0 |
| | **Tổng cộng** | | **8,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | --- |
| A — Nguyễn Công Thành | 8,0 | Chưa thực hiện |
| B — Nguyễn Tuấn Anh | 8,0 | Chưa thực hiện |
| **Tổng cộng** | **16,0** | Chưa thực hiện |

## 4. Kế hoạch tích hợp và kiểm thử

- Hai thành viên triển khai và kiểm thử độc lập trên tài khoản riêng.
- Tích hợp EC2 V1/V2, ECS Fargate và Lambda vào một ALB trên tài khoản chính.
- Kiểm tra trạng thái hoạt động của 4 Target Groups.
- Kiểm thử 6 Listener Rules:
  - Host: ecs.lab.local.
  - Header: X-Canary=true.
  - Query: backend=lambda.
  - Path: /ecs*.
  - Path: /lambda*.
  - Weighted 90/10: /app*.
- Chạy scripts/test_routing.sh với 100–200 request để đánh giá tỷ lệ Canary thực tế.

## 5. Sản phẩm dự kiến trên GitHub

| Thành viên | Source code / Tài liệu |
| --- | --- |
| A | apps/ec2-app/ |
| A | scripts/test_routing.sh |
| B | apps/ecs-app/ |
| B | apps/lambda-app/ |
| A và B | docs/evidence/week2/ |
| A và B | WORKLOG.md |

## 6. Danh sách ảnh minh chứng

- [ ] Hai EC2 Instances ở trạng thái Running và có Tags.
- [ ] ECS Cluster/Service ACTIVE và Task RUNNING.
- [ ] Lambda Function và cấu hình Trigger/Target.
- [ ] Danh sách 4 Target Groups và trạng thái hoạt động.
- [ ] ALB Listener Rules đầy đủ các điều kiện định tuyến.
- [ ] Kết quả chạy test_routing.sh và thống kê Canary 90/10.

Ảnh minh chứng phải thể hiện Account ID, Region và ngày giờ.

## 7. Quản lý chi phí AWS

- Stop hoặc Terminate EC2 sau khi kiểm thử.
- Giảm ECS Service về 0 task hoặc xóa Service.
- Xóa ALB khi không tiếp tục sử dụng.
- Kiểm tra chi phí và tài nguyên còn hoạt động cuối phiên Lab.

## 8. Ghi nhận sử dụng AI

Cập nhật theo nội dung hỗ trợ AI thực tế trong tuần 2.

## 9. Trạng thái thực hiện

Chưa triển khai — Kế hoạch và phân công công việc tuần 2.