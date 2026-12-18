# WEEKLY WORKLOG

**Dự án:** Advanced ALB: Routing by Path/Host/Header, Weighted Target Groups, and Lambda Targets

**Môn học:** Cloud Computing (CLCO332779E_01FIE)

**Môi trường:** AWS Learner Lab — `us-east-1`

**GVHD:** Huỳnh Xuân Phụng

---

# WEEKLY WORKLOG — TUẦN 1

## 1. Thành viên A — Nguyễn Công Thành (24110131)

**Vai trò:** Trưởng nhóm — Networking, ALB Routing, Security Groups và GitHub.

| STT | Công việc | Kết quả | Giờ thực tế |
| --- | --- | --- | ---: |
| 1 | Nghiên cứu cơ sở lý thuyết | Tìm hiểu ALB, VPC, SG Chaining | 2,5 |
| 2 | Thiết kế định tuyến và bảo mật | Bảng Listener Rules, Security Groups và Tags | 3,0 |
| 3 | Thiết lập nền tảng AWS | Kiểm tra VPC, IAM và tạo 3 Security Groups | 2,0 |
| 4 | Khởi tạo GitHub và Worklog | Quản lý tài liệu và phân công nhóm | 1,5 |
| | **Tổng cộng** | | **9,0** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

**Vai trò:** Compute, S3, Athena và sơ đồ kiến trúc.

| STT | Công việc | Kết quả | Giờ thực tế |
| --- | --- | --- | ---: |
| 1 | Nghiên cứu cơ sở lý thuyết | Tìm hiểu EC2, ECS Fargate, Lambda, S3 và Athena | 3,0 |
| 2 | Thiết kế sơ đồ kiến trúc | Hoàn thiện sơ đồ kiến trúc tổng thể trên Draw.io | 3,0 |
| 3 | Thiết lập nền tảng AWS | Tạo 2 S3 Buckets, Bucket Policy và Tags | 3,0 |
| 4 | Cập nhật GitHub và Worklog | Tổng hợp tài liệu và ảnh minh chứng | 1,0 |
| | **Tổng cộng** | | **10,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | ---: |
| A — Nguyễn Công Thành | 8,0 | 9,0 |
| B — Nguyễn Tuấn Anh | 8,0 | 10,0 |
| **Tổng cộng** | **16,0** | **19,0** |

## 4. Kết quả tuần 1

- Hoàn thiện thiết kế Listener Rules, ma trận Security Groups và sơ đồ kiến trúc.
- Kiểm tra Default VPC, hai Public Subnets (us-east-1a, us-east-1b) và LabRole.
- Khởi tạo alb-sg, ec2-sg và ecs-sg theo cơ chế SG Chaining.
- Tạo hai S3 Buckets phục vụ ALB Access Logs và Athena Results.
- Cấu hình Bucket Policy và Tags.
- Khởi tạo GitHub Repository, tổ chức tài liệu và tổng hợp minh chứng.

## 5. Kế hoạch tuần 2

- Triển khai EC2 V1/V2, ECS Fargate, Lambda và ALB.
- Cấu hình Target Groups và Listener Rules.
- Kiểm thử phân phối Weighted Canary 90/10.
- Tích hợp toàn bộ backend vào cùng một ALB.
- Hoàn thiện source code và ảnh minh chứng.

## 6. Ghi nhận sử dụng AI

Nhóm sử dụng ChatGPT Plus để hỗ trợ nghiên cứu lý thuyết, giải thích cấu hình, tham khảo thiết kế, hướng dẫn triển khai, xử lý lỗi và chuẩn hóa báo cáo.

Các thao tác triển khai AWS và thu thập minh chứng do thành viên trực tiếp thực hiện.

---

# WEEKLY WORKLOG — TUẦN 2

**Mục tiêu:** Triển khai Core Features, tích hợp toàn bộ backend và kiểm thử hệ thống Advanced ALB trên AWS Learner Lab.

**Ngày kiểm thử tích hợp:** 18/12/2026.

## 1. Thành viên A — Nguyễn Công Thành (24110131)

**Vai trò:** Trưởng nhóm — EC2 V1/V2, ALB Listener Rules, Script Test và tích hợp hệ thống.

| STT | Công việc | Kết quả thực hiện | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | Triển khai EC2 V1/V2 | Tạo 2 EC2 t3.micro, cấu hình User Data và HTTP Port 80 | 1,5 | 2,0 |
| 2 | Triển khai Target Groups và ALB | Tạo tg-ec2-v1, tg-ec2-v2 và ALB trên 2 AZ | 1,5 | 1,0 |
| 3 | Cấu hình Routing và Canary | Cấu hình Listener Rules, Weighted 90/10 và xử lý lỗi Health Check | 1,5 | 1,0 |
| 4 | Tích hợp ECS và Lambda | Triển khai lại cấu hình của B trên tài khoản chính, tích hợp đủ 4 Target Groups | 1,5 | 1,5 |
| 5 | Kiểm thử hệ thống | Kiểm thử Routing, gửi 200 request và thống kê Canary | 1,0 | 1,5 |
| 6 | Hoàn thiện GitHub | Chuẩn bị User Data, script kiểm thử, ảnh minh chứng và Worklog | 1,0 | 1,0 |
| | **Tổng cộng** | | **8,0** | **8,0** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

**Vai trò:** ECS Fargate, AWS Lambda và Target Groups.

| STT | Công việc | Kết quả thực hiện | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | Triển khai ECS Fargate | Xây dựng ECS Cluster, Task Definition, Service và cấu hình container Nginx | 3,0 | 2,5 |
| 2 | Triển khai AWS Lambda | Xây dựng Lambda Function Python trả JSON theo định dạng ALB | 2,5 | 2,5 |
| 3 | Kiểm thử và bàn giao cấu hình | Kiểm thử ECS, Lambda độc lập và cung cấp cấu hình để tích hợp trên tài khoản chính | 1,5 | 1,0 |
| 4 | Cập nhật GitHub | Cung cấp source code ECS, Lambda và ảnh minh chứng | 1,0 | 1,0 |
| | **Tổng cộng** | | **8,0** | **8,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | ---: |
| A — Nguyễn Công Thành | 8,0 | 8,0 |
| B — Nguyễn Tuấn Anh | 8,0 | 8,0 |
| **Tổng cộng** | **16,0** | **16,0** |

## 4. Kết quả triển khai hệ thống

### 4.1. EC2 V1/V2

- Triển khai hai EC2 Instances tại us-east-1a và us-east-1b.
- Cấu hình ứng dụng trả JSON nhận diện từng phiên bản.
- Cấu hình HTTP Port 80 và endpoint /health.
- Đăng ký EC2 V1 vào tg-ec2-v1.
- Đăng ký EC2 V2 vào tg-ec2-v2.
- Hai EC2 Targets đạt trạng thái Healthy sau khi xử lý lỗi Health Check.

### 4.2. ECS Fargate

- Cluster: advanced-alb-cluster.
- Task Definition: advanced-alb-ecs-task.
- Service: advanced-alb-ecs-service.
- Container: ecs-app.
- Image: public.ecr.aws/nginx/nginx:alpine.
- CPU: 0.25 vCPU.
- Memory: 0.5 GB.
- Container Port: 80.
- Service đạt trạng thái Active.
- Deployment hoàn thành với 1/1 Task Running.
- Target Group tg-ecs đạt trạng thái Healthy.

### 4.3. AWS Lambda

- Function: advanced-alb-lambda.
- Runtime: Python 3.12.
- Sử dụng IAM LabRole.
- Trả response JSON theo định dạng ALB.
- Kiểm thử Lambda Function thành công.
- Đăng ký Lambda vào tg-lambda.
- Target Group đạt trạng thái Healthy.
- Kiểm thử thành công Path Routing và Query Routing.

### 4.4. Application Load Balancer

- Load Balancer: advanced-alb.
- Scheme: Internet-facing.
- Listener: HTTP Port 80.
- Triển khai trên 2 Availability Zones.
- Tích hợp đủ 4 Target Groups.
- Cấu hình 6 Custom Rules và 1 Default Rule.

| Priority | Rule | Điều kiện | Target Group |
| ---: | --- | --- | --- |
| 10 | host-ecs | Host = ecs.lab.local | tg-ecs |
| 20 | header-canary | X-Canary = true | tg-ec2-v2 |
| 30 | query-lambda | backend=lambda | tg-lambda |
| 40 | path-ecs | /ecs* | tg-ecs |
| 50 | path-lambda | /lambda* | tg-lambda |
| 60 | weighted-canary | /app* | tg-ec2-v1 (90%) / tg-ec2-v2 (10%) |
| Default | Default | Các request còn lại | tg-ec2-v1 |

## 5. Kết quả kiểm thử

### 5.1. Kiểm thử Routing

| STT | Test Case | Backend mong đợi | Backend thực tế | Kết quả |
| --- | --- | --- | --- | --- |
| 1 | Default Routing | EC2 V1 | EC2 V1 | PASS |
| 2 | Header Routing | EC2 V2 | EC2 V2 | PASS |
| 3 | Host Routing | ECS Fargate | ECS Fargate | PASS |
| 4 | Query Routing | Lambda | Lambda | PASS |
| 5 | Path Routing /ecs | ECS Fargate | ECS Fargate | PASS |
| 6 | Path Routing /lambda | Lambda | Lambda | PASS |

### 5.2. Kiểm thử Weighted Canary 90/10

- Endpoint: /app.
- Tổng số request: 200.
- Target Group Stickiness: Off.
- Công cụ kiểm thử thực tế: PowerShell và curl.exe.

| Backend | Tỷ lệ cấu hình | Số request | Tỷ lệ thực tế |
| --- | ---: | ---: | ---: |
| EC2 V1 | 90% | 175 | 87,5% |
| EC2 V2 | 10% | 25 | 12,5% |
| **Tổng cộng** | **100%** | **200** | **100%** |

Nhận xét:

Kết quả phân phối request thực tế gần với tỷ lệ 90/10 đã cấu hình. Sai lệch 2,5 điểm phần trăm phù hợp với cơ chế phân phối theo trọng số và số lượng request thử nghiệm hữu hạn.

### 5.3. Script kiểm thử tổng hợp

Hoàn thiện nội dung scripts/test_routing.sh để thực hiện:

- Default Routing.
- Header-based Routing.
- Host-based Routing.
- Query-based Routing.
- Path-based Routing cho ECS và Lambda.
- Weighted Canary với 200 request.
- Thống kê số lượng request, tỷ lệ phân phối và request lỗi.

Kết quả kiểm thử ghi nhận ở trên được thực hiện bằng PowerShell. Script Bash cần được chạy xác nhận trước khi ghi nhận kết quả thực thi riêng.

## 6. Vấn đề phát sinh và cách xử lý

| Vấn đề | Cách xử lý | Kết quả |
| --- | --- | --- |
| EC2 Targets báo Unhealthy, Request timed out | Rà soát cấu hình Security Groups, kết nối HTTP Port 80 và Health Check | EC2 Targets chuyển sang Healthy |
| DNS Name nhập sai khi kiểm thử | Kiểm tra và sử dụng đúng DNS Name của ALB | Request thành công |
| ECS và Lambda triển khai trên tài khoản riêng | Sử dụng source code và cấu hình của B để triển khai trên tài khoản chính | Tích hợp thành công vào advanced-alb |
| ECS Target Group chưa liên kết ALB | Cấu hình Listener Rules và liên kết ECS Service với tg-ecs | ECS Target đạt Healthy |

## 7. Source code và tài liệu GitHub

| Thành viên | Source code / Tài liệu | Nội dung |
| --- | --- | --- |
| A | apps/ec2-app/ | User Data cho EC2 V1/V2 |
| A | scripts/test_routing.sh | Script kiểm thử Routing và Canary |
| B | Source code ECS trong apps/ | ECS Task Definition và cấu hình container |
| B | Source code Lambda trong apps/ | Lambda Function |
| A và B | Thư mục Evidence | Ảnh minh chứng triển khai tuần 2 |
| A và B | README.md | Kiến trúc, cấu hình và kết quả dự án |
| A và B | WORKLOG.md | Nhật ký công việc và kết quả thực hiện |

## 8. Danh sách ảnh minh chứng

- [x] Hai EC2 Instances.
- [x] ECS Service Active và 1/1 Task Running.
- [x] Lambda Function thực thi thành công.
- [x] Danh sách 4 Target Groups.
- [x] Target Group EC2 V1 Healthy.
- [x] Target Group EC2 V2 Healthy.
- [x] Target Group ECS Healthy.
- [x] Target Group Lambda Healthy.
- [x] ALB Listener Rules đầy đủ.
- [x] Lệnh kiểm thử Canary với 200 request.
- [x] Kết quả phân phối Canary 87,5% / 12,5%.
- [x] Kết quả kiểm thử Routing sau tích hợp.
- [x] ALB Overview.

Ảnh minh chứng được tổng hợp từ AWS Console và Terminal trong quá trình triển khai thực tế.

## 9. Quản lý chi phí AWS

Kế hoạch thực hiện sau khi hoàn tất kiểm thử và thu thập minh chứng:

- Stop hoặc Terminate EC2.
- Giảm ECS Service về 0 task hoặc xóa Service.
- Xóa ALB khi không còn sử dụng.
- Kiểm tra EBS, Public IPv4 và các tài nguyên có khả năng phát sinh chi phí.
- Giữ lại source code, cấu hình và tài liệu phục vụ triển khai lại.

## 10. Ghi nhận sử dụng AI

Trong tuần 2, nhóm sử dụng ChatGPT để hỗ trợ:

- Tham khảo và xây dựng EC2 User Data.
- Hướng dẫn cấu hình ALB Listener Rules và Target Groups.
- Phân tích lỗi Health Check và kết nối backend.
- Hỗ trợ tích hợp ECS Fargate và AWS Lambda.
- Xây dựng script kiểm thử Routing và Weighted Canary.
- Chuẩn hóa tài liệu README và Worklog.

Các thành viên trực tiếp thao tác trên AWS Learner Lab, triển khai tài nguyên, chạy lệnh kiểm thử và thu thập kết quả thực tế.

## 11. Trạng thái thực hiện

**Đã hoàn thành phần triển khai kỹ thuật Core Features tuần 2.**

Hệ thống đã tích hợp thành công EC2 V1/V2, ECS Fargate và AWS Lambda vào cùng một Application Load Balancer.

Các chức năng Host, Header, Query, Path Routing và Weighted Canary đã được kiểm thử thực tế.

Công việc chốt tuần: đã xác nhận giờ thực tế, kiểm tra source code trên GitHub, chạy xác nhận script Bash và cập nhật đầy đủ ảnh minh chứng.

---

# WEEKLY WORKLOG — TUẦN 3 (KẾ HOẠCH)

## 1. Mục tiêu

Hoàn thiện Logging, Monitoring, Security và Infrastructure as Code cho hệ thống Advanced ALB.

## 2. Thành viên A — Nguyễn Công Thành (24110131)

| STT | Công việc | Kết quả dự kiến | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Bật ALB Access Logs | Cấu hình ALB ghi log về S3 | 2,0 |
| 2 | Rà soát bảo mật | Kiểm tra Security Groups và SG Chaining | 1,5 |
| 3 | Đóng gói hạ tầng bằng IaC | Xây dựng cấu hình tái triển khai ALB, EC2 và Security Groups | 3,0 |
| 4 | Kiểm thử và cập nhật GitHub | Source code, ảnh minh chứng và Worklog | 1,5 |
| | **Tổng cộng** | | **8,0** |

## 3. Thành viên B — Nguyễn Tuấn Anh (24110074)

| STT | Công việc | Kết quả dự kiến | Giờ dự kiến |
| --- | --- | --- | ---: |
| 1 | Kiểm tra S3 Access Logs | Xác nhận log được lưu đúng Bucket và Prefix | 1,5 |
| 2 | Triển khai Amazon Athena | Tạo bảng và truy vấn ALB Access Logs | 3,0 |
| 3 | Cấu hình CloudWatch | Dashboard, Metrics và Alarm | 2,5 |
| 4 | Cập nhật GitHub | Athena SQL, cấu hình, ảnh minh chứng và Worklog | 1,0 |
| | **Tổng cộng** | | **8,0** |

## 4. Sản phẩm dự kiến tuần 3

- ALB Access Logs được lưu thành công vào Amazon S3.
- Athena Table phục vụ phân tích Access Logs.
- Truy vấn thống kê HTTP Status Codes, Response Time và Target Groups.
- CloudWatch Dashboard và Alarm.
- Source code IaC phục vụ tái triển khai hạ tầng.
- Ảnh minh chứng và báo cáo kết quả tuần 3.

## 5. Trạng thái

Chưa triển khai — Kế hoạch và phân công công việc tuần 3.
