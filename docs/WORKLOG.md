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

# WEEKLY WORKLOG — TUẦN 3

**Chủ đề:** Logging, Monitoring, Security & Infrastructure as Code (IaC).

**Ngày thực hiện có minh chứng:** 24–25/12/2026. Region: `us-east-1`.

## 1. Thành viên A — Nguyễn Công Thành (24110131)

| STT | Công việc | Kết quả thực hiện | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | Tích hợp Logging và tạo traffic | Phối hợp với B, kiểm tra luồng request và log S3 trên Full Stack | 2,0 | 2,0 |
| 2 | Rà soát bảo mật | Kiểm thử truy cập trực tiếp EC2 V1/V2, ECS và truy cập qua ALB | 1,5 | 1,5 |
| 3 | Đóng gói và tích hợp IaC | Xây dựng member-a-stack.yaml, tích hợp cấu hình B vào advanced-alb-full-stack.yaml, triển khai và kiểm thử | 3,0 | 3,0 |
| 4 | Kiểm thử và tài liệu | Chạy script Bash trên hai ALB, thu thập minh chứng, kiểm tra và dọn stack thử nghiệm | 2,0 | 2,0|
| | **Tổng cộng** | | **8,0** | **8,5** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

| STT | Công việc | Kết quả thực hiện | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | S3 Access Logs | Cập nhật bucket policy, kiểm tra log ALB được lưu đúng bucket và prefix | 1,5 | 1,5 |
| 2 | Amazon Athena | Tạo database, external table, truy vấn Canary và latency; chuẩn bị SQL thống kê status code và listener priority | 3,0 | 3,5 |
| 3 | CloudWatch | Tạo Dashboard, theo dõi metrics và cấu hình 5XX Alarm | 2,5 | 2,0 |
| 4 | GitHub và IaC | Cập nhật SQL, policy, minh chứng; xây dựng và triển khai member-b-stack.yaml với 11 tài nguyên, bàn giao cấu hình tích hợp | 1,0 | 1,0 |
| | **Tổng cộng** | | **8,0** | **8,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | ---: |
| A — Nguyễn Công Thành | 8,0 | 8,5 |
| B — Nguyễn Tuấn Anh | 8,0 | 8,0 |
| **Tổng cộng** | **16,0** | **16,5** |

Giờ dự kiến được giữ theo kế hoạch tuần 3; giờ thực tế cần hai thành viên xác nhận, không suy ra từ thời gian tạo tài nguyên hoặc Git Commit.

## 4. Security Group Chaining

ALB nhận HTTP Port 80 từ Internet; EC2 và ECS chỉ cho phép HTTP từ Security Group của ALB theo thiết kế. Ngày 25/12/2026, kiểm thử trên hệ thống chính `advanced-alb`:

| Backend | Truy cập trực tiếp Public IP | Truy cập qua ALB | Kết quả |
| --- | --- | --- | --- |
| EC2 V1 | Connection timed out | HTTP 200, EC2 V1 | PASS |
| EC2 V2 | Connection timed out | HTTP 200, EC2 V2 (X-Canary: true) | PASS |
| ECS Fargate | Connection timed out | HTTP 200, ECS (/ecs) | PASS |

Kết quả phù hợp với cơ chế SG Chaining đối với HTTP từ máy kiểm thử. Không mở thêm inbound HTTP trực tiếp cho backend. Minh chứng: [Security test](evidence/week3/01-security-block-direct.png).

## 5. Kiểm thử Routing và Weighted Canary

Chạy `bash scripts/test_routing.sh <ALB-DNS>` bằng Git Bash. Sáu trường hợp định tuyến đều trả về đúng backend trên cả hệ thống chính và Full Stack IaC.

| Test case | Backend | Hệ thống chính | Full Stack IaC |
| --- | --- | --- | --- |
| Default | EC2 V1 | PASS | PASS |
| Header | EC2 V2 | PASS | PASS |
| Host | ECS Fargate | PASS | PASS |
| Query | Lambda | PASS | PASS |
| Path /ecs | ECS Fargate | PASS | PASS |
| Path /lambda | Lambda | PASS | PASS |

| Lần kiểm thử | Tổng request Canary | EC2 V1 | EC2 V2 | Lỗi ghi nhận |
| --- | ---: | ---: | ---: | ---: |
| Hệ thống chính (25/12) | 200 | 176 (88%) | 24 (12%) | 0 |
| Full Stack IaC (25/12) | 200 | 178 (89%) | 22 (11%) | 0 |

Cả hai kết quả gần trọng số cấu hình 90/10. Mỗi lần chạy script ghi nhận 276 lượt gửi request, gồm 6 kiểm thử routing, 200 Canary và 70 lượt tạo traffic bổ sung cho S3/CloudWatch. Số lượt gửi không đồng nghĩa tất cả 276 request đều thành công; thống kê lỗi bằng 0 áp dụng cho phần Canary.

Minh chứng: [Traffic generation](evidence/week3/07-traffic-generation.png), [Full Stack routing](evidence/week3/06d-iac-full-stack-routing-test.png).

## 6. Amazon S3 — ALB Access Logs

- Bật Access Logs trên ALB chính và cấu hình bucket policy cho dịch vụ ELB ghi log.
- Bucket log chính: `advanced-alb-logs-566520405475`.
- Bucket kết quả Athena: `advanced-alb-athena-566520405475`.
- Log được lưu dưới prefix `AWSLogs/566520405475/elasticloadbalancing/us-east-1/`.
- Full Stack IaC tạo hai bucket riêng với prefix `iac-full`; kiểm tra ngày 25/12 thấy 3 file `.log.gz` trong bucket log của stack.
- Minh chứng: [S3 logs](evidence/week3/02-alb-access-logs-s3.png), [IaC logs](evidence/week3/06f-iac-full-stack-access-logs.png).

## 7. Amazon Athena — Phân tích Access Logs (thành viên B)

- Database: `alb_analytics`; external table: `alb_logs`.
- Sử dụng RegexSerDe để phân tích định dạng ALB Access Logs từ S3 của hệ thống chính.
- Source SQL: [queries.sql](../athena/queries.sql), gồm DDL và 4 truy vấn phân tích.

### 7.1. Canary Distribution

| Target Group | Số request | Tỷ lệ thực tế |
| --- | ---: | ---: |
| tg-ec2-v1 | 182 | 91% |
| tg-ec2-v2 | 18 | 9% |
| **Tổng cộng** | **200** | **100%** |

Athena báo Completed, runtime 549 ms, dữ liệu quét 22,67 KB. Đây là mẫu log riêng của B, không đồng nhất với hai lần chạy script ngày 25/12.

Minh chứng: [Athena Canary](evidence/week3/03-athena-canary-query.png).

### 7.2. So sánh Target Processing Time

| Target Group | Số request | Avg (ms) | p95 (ms) |
| --- | ---: | ---: | ---: |
| tg-ecs | 22 | 0,45 | 2,0 |
| tg-ec2-v1 | 196 | 0,98 | 1,0 |
| tg-ec2-v2 | 19 | 1,05 | 2,0 |
| tg-lambda | 22 | 25,27 | 43,0 |

Athena báo Completed, runtime 719 ms, dữ liệu quét 22,67 KB. Lambda có target processing time cao hơn trong mẫu thử này; không kết luận hiệu năng tổng quát từ mẫu nhỏ. Đây không phải độ trễ end-to-end.

Minh chứng: [Athena latency](evidence/week3/04-athena-latency-status.png).

### 7.3. Các truy vấn bổ sung

Đã xây dựng SQL thống kê ELB/target HTTP status codes và top URL theo listener rule priority. Repository chưa có ảnh kết quả riêng cho hai truy vấn này; cần chạy bổ sung nếu yêu cầu minh chứng thực thi đầy đủ. SQL hiện trỏ vào bucket chính, không phải bucket IaC đã dọn.

## 8. Amazon CloudWatch — Monitoring (thành viên B và tích hợp nhóm)

Dashboard `Advanced-ALB-Dashboard` hiển thị RequestCount, TargetResponseTime, HealthyHostCount và HTTPCode_ELB_4XX_Count/HTTPCode_ELB_5XX_Count.

Alarm `alb-high-5xx-alarm` theo dõi HTTPCode_ELB_5XX_Count, ngưỡng từ 5 lỗi trong 1 phút. Full Stack tạo thêm `iac-full-dashboard` và `iac-full-high-5xx-alarm`; alarm Full Stack ghi nhận trạng thái OK. Trạng thái OK không chứng minh chưa từng có lỗi; chưa kiểm thử kích hoạt alarm hoặc auto-rollback.

Minh chứng: [Dashboard](evidence/week3/05-cloudwatch-dashboard.png), [Alarm](evidence/week3/05b-cloudwatch-alarm.png), [IaC Dashboard](evidence/week3/06g-iac-full-stack-dashboard.png), [IaC Alarm](evidence/week3/06h-iac-full-stack-alarm.png).

## 9. Infrastructure as Code — AWS CloudFormation

| Template | Thành viên | Phạm vi | Trạng thái |
| --- | --- | --- | --- |
| [member-a-stack.yaml](../infra/iac/member-a-stack.yaml) | A | EC2, ALB, Security Groups và routing | Đã xây dựng; kiểm thử qua Full Stack |
| [member-b-stack.yaml](../infra/iac/member-b-stack.yaml) | B | S3, ECS, Lambda, Target Groups, CloudWatch Alarm | CREATE_COMPLETE (11 tài nguyên, 24/12) |
| [advanced-alb-full-stack.yaml](../infra/iac/advanced-alb-full-stack.yaml) | A và B | Tích hợp toàn bộ hạ tầng ứng dụng | CREATE_COMPLETE (25/12) |

Stack `advanced-alb-member-b-iac` được triển khai để xác nhận khả năng tạo tài nguyên của B. Stack độc lập không có đầy đủ liên kết ALB/ECS như Full Stack.

Stack `advanced-alb-full-stack` sử dụng Default VPC, hai public subnet khác AZ, EC2 t3.micro, Amazon Linux 2023, ECS DesiredCount = 1 và IAM role có sẵn của Learner Lab. Prefix tài nguyên: `iac-full`.

- Bắt đầu tạo stack lúc 09:26:37, hoàn thành lúc 09:30:18 (25/12/2026, UTC+7), khoảng 3 phút 41 giây.
- CloudFormation cung cấp 19 Outputs, gồm ALB DNS, URL, Security Group IDs, Target Group ARNs, bucket names và CloudWatch names.
- Bốn Target Groups được tạo và gắn vào ALB mới; EC2 V1/V2 và ECS Healthy theo kiểm tra của nhóm.
- Lambda Target Group hiển thị Unavailable do health check bị tắt trong template; kiểm thử routing Lambda vẫn trả đúng JSON.
- Kiểm thử routing, Canary, S3 log delivery và CloudWatch trên ALB IaC thành công theo các minh chứng nêu trên.

Minh chứng: [Member B stack](evidence/week3/06-iac-stack-deployed.png), [Full Stack](evidence/week3/06b-iac-full-stack-deployed.png), [Outputs](evidence/week3/06c-iac-full-stack-outputs.png), [Target Groups](evidence/week3/06e-iac-full-stack-target-groups.png).

## 10. Cleanup và quản lý chi phí

Sau khi lưu minh chứng, nhóm dọn các stack IaC thử nghiệm. Bucket log cần được làm rỗng trước khi xóa; bucket Athena IaC đã không có object tại thời điểm kiểm tra.

| Stack | Trạng thái cuối |
| --- | --- |
| advanced-alb-member-b-iac | DELETE_COMPLETE |
| advanced-alb-full-stack | DELETE_COMPLETE |

Minh chứng: [Cleanup](evidence/week3/week3-iac-cleanup-success.png).

Không đồng nhất cleanup hai stack thử nghiệm với cleanup toàn bộ hệ thống chính. Tiếp tục kiểm tra EC2, ECS, ALB, EBS, S3 và các tài nguyên còn lại để kiểm soát ngân sách.

## 11. Source code, GitHub và minh chứng

| Thành viên | File / thư mục | Nội dung |
| --- | --- | --- |
| A | `scripts/test_routing.sh` | Routing, Canary, traffic generation |
| A | `infra/iac/member-a-stack.yaml` | IaC phần A |
| B | `athena/queries.sql` | DDL và truy vấn phân tích |
| B | `infra/policies/s3-alb-logs-policy.json` | Bucket policy |
| B | `infra/iac/member-b-stack.yaml` | IaC phần B |
| A và B | `infra/iac/advanced-alb-full-stack.yaml` | Full Stack IaC |
| A và B | `docs/evidence/week3/` | 16 ảnh minh chứng tuần 3 |

Git Commit của B ngày 24/12/2026:

- `8eb9488`: update S3 logs policy, add Athena SQL queries and evidence.
- `d1cd09d`: add CloudWatch and 5xx alarm evidence.
- `205194c`: add CloudWatch evidence and TuanAnh CloudFormation IaC.

Repository: https://github.com/nguyentuananh000/Advanced-ALB-Routing-by-Path-Host-Header-Weighted-Target-Groups-and-Lambda-Targets

Tại thời điểm đóng gói ZIP, các file IaC của A, Full Stack và nhiều ảnh tuần 3 vẫn chưa được Git theo dõi; cần commit và push các thay đổi của A trước khi nộp báo cáo. Không ghi nhận commit chưa tồn tại.

## 12. Ghi nhận sử dụng AI

Nhóm sử dụng AI để hỗ trợ tham khảo kiến thức, rà soát Security Groups, xây dựng mẫu CloudFormation, script kiểm thử, xử lý lỗi và chuẩn hóa tài liệu. Các thao tác triển khai, kiểm thử và thu thập minh chứng được thành viên trực tiếp thực hiện trên AWS Learner Lab.

## 13. Trạng thái tuần 3

- [x] ALB Access Logs và kiểm tra log S3.
- [x] Athena database, external table, truy vấn Canary và latency.
- [x] Kiểm thử Security Group Chaining.
- [x] Kiểm thử Routing và Weighted Canary bằng Bash.
- [x] CloudWatch Dashboard và 5XX Alarm.
- [x] Xây dựng IaC của hai thành viên và tích hợp Full Stack.
- [x] Triển khai, kiểm thử và cleanup Full Stack IaC.
- [x] Thu thập minh chứng tuần 3.

**Kết luận:** Các mục tiêu kỹ thuật chính của tuần 3 đã được triển khai và có minh chứng. Các công việc hành chính và minh chứng bổ sung nêu trên cần hoàn tất trước khi chốt báo cáo.

---

# WEEKLY WORKLOG — TUẦN 4

**Chủ đề:** Final Testing, System Evaluation, Cost Management, Documentation & Resource Cleanup.

**Dự án:** Advanced ALB: Routing by Path/Host/Header, Weighted Target Groups, and Lambda Targets.

**Ngày kiểm thử tổng hợp:** 01/01/2027.

**Môi trường:** AWS Learner Lab — `us-east-1`.

## 1. Thành viên A — Nguyễn Công Thành (24110131)

**Vai trò:** Trưởng nhóm — Networking, ALB Routing, Security Groups, Full Stack IaC, tích hợp hệ thống, kiểm thử tổng hợp và quản lý GitHub.

| STT | Công việc | Kết quả thực hiện | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | Rà soát source code và triển khai lại Full Stack IaC | Kiểm tra cấu hình tích hợp, triển khai CloudFormation Stack đạt CREATE_COMPLETE và xác nhận 19 Outputs | 1,5 | 1,5 |
| 2 | Final End-to-End Testing | Kiểm thử Default, Host, Header, Query String, Path Routing và Weighted Canary với hai lần gửi 200 request | 1,5 | 2,0 |
| 3 | Kiểm thử bảo mật mạng | Rà soát Security Group Chaining, kiểm thử chặn HTTP trực tiếp đến EC2 V1/V2 và ECS, xác nhận truy cập qua ALB | 1,0 | 1,0 |
| 4 | Kiểm thử tích hợp Logging, Analytics và Monitoring | Kiểm tra ECS, Lambda, S3 Access Logs, chạy Athena SQL và xác nhận CloudWatch trên Full Stack | 1,0 | 1,5 |
| 5 | Đánh giá chi phí và chuẩn bị video trình diễn | Kiểm tra ngân sách Learner Lab, AWS Billing và quay video demo hệ thống | 1,0 | 1,5 |
| 6 | Final Resource Cleanup | Làm rỗng S3 Buckets, xóa Full Stack, dọn tài nguyên triển khai thủ công và kiểm tra tài nguyên còn sót | 1,0 | 1,5 |
| 7 | Hoàn thiện tài liệu và minh chứng | Tổng hợp Evidence tuần 4, cập nhật README, Worklog và lý do lựa chọn CloudFormation | 1,0 | 1,0 |
| | **Tổng cộng** | | **8,0** | **10,0** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

**Vai trò:** ECS Fargate, AWS Lambda, Amazon S3, Amazon Athena, Amazon CloudWatch, IaC và tài liệu kỹ thuật.

| STT | Công việc | Nội dung và kết quả công việc | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | Rà soát ECS Fargate và Lambda | Kiểm tra cấu hình container, Task Definition, Lambda Function và khả năng tích hợp với ALB Target Groups | 1,5 | 2,0 |
| 2 | Rà soát S3 Access Logs | Kiểm tra Bucket Policy, cấu trúc lưu trữ log, định dạng log và dữ liệu phục vụ Athena | 1,0 | 1,5 |
| 3 | Hoàn thiện Amazon Athena Analytics | Rà soát SQL phân tích Canary Distribution, AVG/P95 Target Processing Time, HTTP Status Codes và Listener Rules | 2,0 | 2,5 |
| 4 | Rà soát CloudWatch Monitoring | Kiểm tra Dashboard, các chỉ số giám sát, cấu hình 5XX Alarm và giới hạn của cơ chế monitoring hiện tại | 1,5 | 2,0 |
| 5 | Rà soát IaC và phối hợp tích hợp | Kiểm tra template Member B, cấu hình Full Stack, các thành phần Compute, Logging và Monitoring | 0,5 | 1,0 |
| 6 | Quản lý chi phí và cleanup tài khoản riêng | Rà soát tài nguyên thuộc phạm vi triển khai của thành viên B và chuẩn bị minh chứng quản lý chi phí, cleanup | 0,5 | 1,0 |
| 7 | Tổng hợp source code và minh chứng | Cập nhật tài liệu kỹ thuật, ảnh minh chứng, phối hợp hoàn thiện nội dung demo và báo cáo tổng kết | 1,0 | 2,0 |
| | **Tổng cộng** | | **8,0** | **12,0** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế | Tỷ lệ so với kế hoạch |
| --- | ---: | ---: | ---: |
| A — Nguyễn Công Thành | 8,0 | 10,0 | 125% |
| B — Nguyễn Tuấn Anh | 8,0 | 12,0 | 150% |
| **Tổng cộng** | **16,0** | **22,0** | **137,5%** |

Tổng thời gian thực hiện tuần 4 là 22 giờ công, tăng 6 giờ so với kế hoạch ban đầu. Thời gian bổ sung tập trung vào kiểm thử tích hợp, phân tích kết quả, thu thập minh chứng, chuẩn bị video và dọn dẹp tài nguyên.

Thời lượng theo từng hạng mục được phân bổ ước tính từ tổng giờ thực hiện của mỗi thành viên.

### 3.1. Tổng hợp thời gian toàn bộ Phase 1

| Tuần | Thành viên A | Thành viên B | Tổng giờ công |
| --- | ---: | ---: | ---: |
| Tuần 1 — Foundation | 9,0 | 10,0 | 19,0 |
| Tuần 2 — Core Features | 8,0 | 8,0 | 16,0 |
| Tuần 3 — Logging, Monitoring & IaC | 8,5 | 8,0 | 16,5 |
| Tuần 4 — Final Testing & Reporting | 10,0 | 12,0 | 22,0 |
| **Tổng cộng** | **35,5** | **38,0** | **73,5** |

## 4. Final Infrastructure as Code Deployment

Nhóm sử dụng template `infra/iac/advanced-alb-full-stack.yaml` để triển khai lại toàn bộ hạ tầng ứng dụng trên AWS Learner Lab.

### 4.1. Cấu hình triển khai

| Thông số | Giá trị |
| --- | --- |
| Stack Name | `advanced-alb-full-stack` |
| Stack Prefix | `iac-full` |
| AWS Region | `us-east-1` |
| VPC | Default VPC |
| Availability Zones | `us-east-1a`, `us-east-1b` |
| EC2 Instance Type | `t3.micro` |
| Operating System | Amazon Linux 2023 |
| ECS Desired Count | 1 |
| IAM | LabRole, LabInstanceProfile |
| CloudFormation Status | CREATE_COMPLETE |
| Outputs | 19 |

### 4.2. Kết quả triển khai

- Tạo thành công Application Load Balancer và bốn Target Groups.
- Triển khai EC2 V1/V2, ECS Fargate và Lambda Function.
- Thiết lập đầy đủ Listener Rules và Weighted Target Groups.
- Cấu hình Security Group Chaining.
- Tạo S3 Buckets phục vụ Access Logs và Athena.
- Tạo CloudWatch Dashboard và Alarm.
- Cung cấp Outputs phục vụ kiểm thử và xác minh tài nguyên.

Kết quả triển khai xác nhận khả năng tái sử dụng CloudFormation template và tái tạo môi trường ứng dụng sau khi các stack thử nghiệm trước đó đã được dọn dẹp.

Minh chứng:

- [CloudFormation CREATE_COMPLETE](evidence/week4/02a-iac-create-complete.png).
- [CloudFormation Outputs](evidence/week4/02b-iac-outputs.png).

### 4.3. Lý do lựa chọn CloudFormation thay vì Terraform

Trong quá trình hoàn thiện Phase 1, nhóm rà soát hai giải pháp Infrastructure as Code là AWS CloudFormation và Terraform.

| Tiêu chí | AWS CloudFormation | Terraform |
| --- | --- | --- |
| Phạm vi hỗ trợ | AWS | Đa nền tảng cloud |
| Ngôn ngữ cấu hình | YAML/JSON | HCL |
| Môi trường thực thi | AWS Management Console, CLI | Terraform CLI hoặc nền tảng thực thi Terraform |
| Quản lý trạng thái | AWS quản lý thông qua Stack | Quản lý Terraform State |
| Quản lý vòng đời | Create, Update, Delete Stack | Plan, Apply, Destroy |
| Phù hợp với dự án | Cao | Có thể sử dụng nhưng không cần thiết |

Nhóm lựa chọn CloudFormation vì dự án chỉ triển khai trên AWS Learner Lab. Công cụ này tích hợp trực tiếp với các dịch vụ AWS, tận dụng IAM Role có sẵn, không yêu cầu cài đặt Terraform CLI hoặc quản lý State File riêng.

CloudFormation đáp ứng đầy đủ yêu cầu về tự động hóa hạ tầng, khả năng tái triển khai, quản lý tài nguyên theo Stack và cleanup sau kiểm thử.

Terraform có lợi thế đối với hệ thống đa cloud và các dự án cần khả năng tích hợp nhiều nhà cung cấp. Tuy nhiên, trong phạm vi Phase 1, CloudFormation giúp giảm độ phức tạp và phù hợp hơn với môi trường thực hành.

Nhóm giữ nguyên phương án CloudFormation đã triển khai, không chuyển đổi hoặc xây dựng lại hạ tầng bằng Terraform.

## 5. Final End-to-End Testing

### 5.1. Kiểm thử Routing

| STT | Test Case | Backend mong đợi | Kết quả |
| --- | --- | --- | --- |
| 1 | Default Routing | EC2 V1 | PASS |
| 2 | Header-based Routing | EC2 V2 | PASS |
| 3 | Host-based Routing | ECS Fargate | PASS |
| 4 | Query String Routing | AWS Lambda | PASS |
| 5 | Path Routing `/ecs` | ECS Fargate | PASS |
| 6 | Path Routing `/lambda` | AWS Lambda | PASS |

Các Listener Rules hoạt động đúng theo thứ tự Priority đã cấu hình. Toàn bộ sáu trường hợp định tuyến trả về backend mong đợi.

Minh chứng: [Final Routing Test](evidence/week4/01a-routing-test.png).

### 5.2. Weighted Canary Deployment

Nhóm thực hiện hai lần kiểm thử độc lập, mỗi lần gửi 200 request đến endpoint `/app`.

| Lần kiểm thử | Tổng request | EC2 V1 | EC2 V2 | Lỗi |
| --- | ---: | ---: | ---: | ---: |
| Final Test 1 | 200 | 187 (93,5%) | 13 (6,5%) | 0 |
| Final Test 2 | 200 | 177 (88,5%) | 23 (11,5%) | 0 |
| **Tổng cộng** | **400** | **364 (91%)** | **36 (9%)** | **0** |

Kết quả tổng hợp đạt tỷ lệ 91% / 9%, gần với trọng số 90% / 10% được cấu hình trên Application Load Balancer.

Sự chênh lệch giữa các lần kiểm thử phù hợp với tính ngẫu nhiên của cơ chế phân phối theo trọng số và số lượng request hữu hạn.

Minh chứng: [Weighted Canary Test](evidence/week4/01b-canary-200-requests.png).

### 5.3. Security Group Chaining

| Backend | Truy cập trực tiếp Public IP | Truy cập qua ALB | Kết quả |
| --- | --- | --- | --- |
| EC2 V1 | Timeout / HTTP 000 | HTTP 200 | PASS |
| EC2 V2 | Timeout / HTTP 000 | HTTP 200 | PASS |
| ECS Fargate | Timeout / HTTP 000 | HTTP 200 | PASS |

Security Groups của EC2 và ECS giới hạn HTTP inbound từ Security Group của ALB.

Kết quả kiểm thử xác nhận các kết nối HTTP trực tiếp từ máy kiểm thử bị chặn, trong khi luồng truy cập thông qua ALB hoạt động bình thường.

Minh chứng:

- [Security Group Chaining](evidence/week4/01c-security-group-chaining.png).
- [Direct Access Blocked](evidence/week4/01d-direct-access-blocked.png).

### 5.4. Tổng hợp kết quả kiểm thử

| Chỉ số | Kết quả |
| --- | ---: |
| PASS | 11 |
| FAIL | 0 |
| SKIP | 0 |

Lần kiểm thử tổng hợp có đầy đủ thông tin Public IP của backend đã hoàn thành 11 trường hợp kiểm thử, không ghi nhận FAIL hoặc SKIP.

## 6. Final Compute & Logging Verification

### 6.1. ECS Fargate

- ECS Service hoạt động với Desired Count = 1.
- Running Task = 1.
- Target Group ECS đạt trạng thái Healthy.
- Host-based Routing và Path-based Routing trả về đúng ứng dụng ECS.

Minh chứng: [ECS Healthy](evidence/week4/03a-ecs-healthy.png).

### 6.2. AWS Lambda

- Lambda Function hoạt động thông qua Lambda Target Group.
- Endpoint `/lambda` trả về HTTP 200.
- Query String `backend=lambda` trả về HTTP 200.
- Response JSON phù hợp với định dạng Application Load Balancer.

Minh chứng: [Lambda Routing](evidence/week4/03b-lambda-routing.png).

### 6.3. Amazon S3 Access Logs

- Bucket log của Full Stack: `iac-full-logs-566520405475`.
- Log được lưu dưới prefix `AWSLogs/566520405475/elasticloadbalancing/us-east-1/`.
- Các file log sử dụng định dạng `.log.gz`.
- Dữ liệu được sử dụng để phân tích request, Target Groups và HTTP Status Codes bằng Athena.

Minh chứng: [S3 Access Logs](evidence/week4/03c-s3-access-logs.png).

## 7. Amazon Athena — Final Analytics

Nhóm sử dụng Database `alb_analytics` và External Table `alb_logs` để phân tích ALB Access Logs của Full Stack IaC.

Table được cập nhật vị trí dữ liệu từ bucket triển khai thủ công sang bucket của Full Stack nhằm bảo đảm kết quả phân tích thuộc đúng môi trường kiểm thử tuần 4.

Tổng số bản ghi được phân tích: **556 requests**.

### 7.1. Canary Distribution

Truy vấn sử dụng endpoint `/app` và Listener Rule Priority = 60 để xác định các request thuộc Weighted Canary.

| Target Group | Số request | Tỷ lệ thực tế |
| --- | ---: | ---: |
| EC2 V1 | 364 | 91% |
| EC2 V2 | 36 | 9% |
| **Tổng cộng** | **400** | **100%** |

Kết quả Athena phù hợp với số liệu tổng hợp từ hai lần kiểm thử Canary bằng script.

Minh chứng: [Athena Canary Distribution](evidence/week4/04a-athena-canary-distribution.png).

### 7.2. AVG và P95 Target Processing Time

| Backend | Requests | AVG (ms) | P95 (ms) |
| --- | ---: | ---: | ---: |
| EC2 V1 | 408 | 1,15 | 1,00 |
| EC2 V2 | 58 | 0,81 | 2,00 |
| ECS Fargate | 44 | 1,18 | 1,00 |
| AWS Lambda | 46 | 29,98 | 50,00 |
| **Tổng cộng** | **556** | — | — |

Kết quả ghi nhận thời gian xử lý trung bình thấp đối với EC2 và ECS trong mẫu kiểm thử. Lambda có AVG và P95 cao hơn các backend còn lại.

Các số liệu phản ánh Target Processing Time từ ALB Access Logs, không phải thời gian phản hồi end-to-end. Kích thước mẫu còn giới hạn nên chưa đủ cơ sở để kết luận hiệu năng trong môi trường production.

Minh chứng: [Athena AVG/P95 Latency](evidence/week4/04b-athena-latency-avg-p95.png).

### 7.3. HTTP Status Codes

| HTTP Status | Số request | Tỷ lệ |
| --- | ---: | ---: |
| HTTP 200 | 536 | 96,4% |
| HTTP 404 | 20 | 3,6% |
| HTTP 5XX | 0 | 0% |
| **Tổng cộng** | **556** | **100%** |

Không ghi nhận HTTP 5XX trong tập log được phân tích. Các phản hồi HTTP 404 được ghi nhận riêng, không đồng nhất với lỗi server hoặc lỗi phân phối Canary.

Minh chứng: [Athena HTTP Status](evidence/week4/04c-athena-http-status.png).

## 8. Amazon CloudWatch — Final Monitoring

Nhóm kiểm tra Dashboard `iac-full-dashboard` để theo dõi trạng thái và hoạt động của hệ thống.

| Metric | Mục đích |
| --- | --- |
| RequestCount | Theo dõi lưu lượng request |
| TargetResponseTime | Theo dõi thời gian phản hồi của target |
| HealthyHostCount | Theo dõi số lượng target Healthy |
| HTTPCode_ELB_5XX_Count | Theo dõi lỗi 5XX từ Load Balancer |

CloudWatch Alarm `iac-full-high-5xx-alarm` được cấu hình với điều kiện:

- Metric: `HTTPCode_ELB_5XX_Count`.
- Threshold: lớn hơn hoặc bằng 5.
- Period: 1 phút.
- Evaluation Periods: 1.
- Trạng thái tại thời điểm kiểm tra: OK.

Trạng thái OK xác nhận Alarm không ở trạng thái cảnh báo tại thời điểm quan sát. Nhóm chưa thực hiện kiểm thử kích hoạt Alarm bằng lỗi thực tế hoặc tích hợp cơ chế tự động rollback.

Minh chứng:

- [CloudWatch Dashboard](evidence/week4/05a-cloudwatch-dashboard.png).
- [CloudWatch Alarm](evidence/week4/05b-cloudwatch-alarm.png).

## 9. Cost Management & System Evaluation

### 9.1. Đánh giá ngân sách AWS

| Chỉ số | Giá trị |
| --- | ---: |
| AWS Learner Lab Budget | 50 USD |
| Budget Used | Khoảng 16,70 USD |
| Remaining Budget | Khoảng 33,30 USD |
| Budget Utilization | 33,4% |
| Billing tháng 12/2026 | 16,72 USD |

Số liệu được ghi nhận trước khi thực hiện Final Cleanup ngày 01/01/2027.

Chi phí quan sát là chi phí cấp tài khoản Learner Lab, không phải số liệu được phân bổ riêng cho dự án Advanced ALB. Dữ liệu Billing có thể được cập nhật trễ so với thời điểm sử dụng tài nguyên.

### 9.2. Biện pháp kiểm soát chi phí

- Sử dụng EC2 t3.micro phù hợp với môi trường thực hành.
- Sử dụng ECS Fargate với cấu hình 0,25 vCPU và 0,5 GB RAM.
- Duy trì số lượng ECS Tasks tối thiểu phục vụ kiểm thử.
- Sử dụng một ALB cho nhiều backend.
- Sử dụng Lambda theo nhu cầu thực thi.
- Kiểm tra ngân sách Learner Lab và AWS Billing.
- Dọn dẹp các tài nguyên không còn sử dụng sau khi hoàn tất demo.

Minh chứng: [Main Account Cost](evidence/week4/02c-main-account-cost.png).

## 10. Video Demonstration

Nhóm thực hiện video trình diễn hệ thống Advanced ALB trước khi dọn dẹp tài nguyên AWS.

Video được sử dụng để trình bày kết quả triển khai và kiểm thử Phase 1, kết thúc tại phần kiểm tra chi phí AWS Billing.

**Video:** [Advanced ALB — Phase 1 Final Demonstration](https://drive.google.com/file/d/1QbXdCLhODUNx944UnEQo1C_8y5Fp5FFR/view?usp=sharing).

Bằng chứng dọn dẹp tài nguyên được cung cấp riêng dưới dạng ảnh chụp màn hình AWS Management Console.

## 11. Final Resource Cleanup

### 11.1. Cleanup Full Stack IaC

Sau khi hoàn thành kiểm thử và lưu minh chứng, nhóm thực hiện:

1. Kiểm tra cấu hình ALB Access Logs.
2. Xác nhận bucket Athena đã trống.
3. Làm rỗng bucket lưu ALB Access Logs.
4. Xóa CloudFormation Stack `advanced-alb-full-stack`.
5. Xác nhận trạng thái `DELETE_COMPLETE`.
6. Kiểm tra tài nguyên còn sót lại sau khi xóa Stack.

Trong quá trình làm rỗng bucket log của Full Stack, AWS ghi nhận xóa thành công 8 objects với tổng dung lượng khoảng 47,7 KB và không có object xóa thất bại.

Minh chứng: [CloudFormation DELETE_COMPLETE](evidence/week4/06a-stack-delete-complete.png).

### 11.2. Cleanup tài khoản AWS chính — Thành viên A

Ngoài các tài nguyên được quản lý bởi CloudFormation, nhóm tiếp tục dọn dẹp những tài nguyên đã được triển khai thủ công từ các tuần trước.

| STT | Tài nguyên | Kết quả xác nhận |
| --- | --- | --- |
| 1 | CloudFormation Stack | DELETE_COMPLETE |
| 2 | Application Load Balancer | Không còn Load Balancer |
| 3 | ECS Service | Đã giảm Desired Count về 0 và xóa Service |
| 4 | ECS Cluster | Đã xóa, không còn Cluster |
| 5 | EC2 Instances | 4/4 Instances Terminated |
| 6 | EBS Volumes | Không còn Volume |
| 7 | Elastic IPs | Không còn Elastic IP |
| 8 | Target Groups | Đã xóa 4 Target Groups thủ công |
| 9 | Lambda Function | Đã xóa advanced-alb-lambda |
| 10 | Amazon S3 | Không còn 4 Bucket thuộc dự án |
| 11 | AWS Glue / Athena | Đã xóa alb_logs và alb_analytics |
| 12 | CloudWatch Alarm | Đã xóa alb-high-5xx-alarm |
| 13 | Security Groups | Đã xóa ecs-sg, ec2-sg và alb-sg |

Nhóm giữ nguyên các tài nguyên mặc định của AWS Academy, bao gồm Default Security Group, tài nguyên quản lý IAM, Lambda Functions hệ thống và S3 Bucket phục vụ CloudFormation Templates.

Minh chứng: [Main Account Cleanup](evidence/week4/06b-main-account-cleanup.png).

### 11.3. Cleanup tài khoản thành viên B

Phạm vi rà soát bao gồm ECS Fargate, Lambda, S3, Athena, CloudWatch và các tài nguyên IaC thuộc phần triển khai của thành viên B.

Minh chứng quản lý chi phí và cleanup của thành viên B được quản lý riêng trong thư mục Evidence tuần 4. Kết quả xác nhận cuối cùng của tài khoản này được đối chiếu độc lập với tài khoản AWS tích hợp chính.

### 11.4. Nguyên tắc dọn dẹp

- Chỉ xóa tài nguyên thuộc phạm vi dự án Advanced ALB.
- Lưu source code, template IaC, SQL, script và ảnh minh chứng trước khi xóa.
- Không xóa tài nguyên quản lý mặc định của AWS Academy Learner Lab.
- Kiểm tra các tài nguyên có khả năng phát sinh chi phí sau khi dừng hoặc xóa Compute Services.
- Giữ khả năng tái triển khai thông qua CloudFormation template.

## 12. Vấn đề phát sinh và cách xử lý

| Vấn đề | Cách xử lý | Kết quả |
| --- | --- | --- |
| Athena external table trỏ đến bucket của môi trường cũ | Cập nhật vị trí dữ liệu sang bucket Full Stack IaC | Phân tích đúng 556 bản ghi của môi trường kiểm thử |
| Tỷ lệ Canary khác nhau giữa các lần chạy | Thực hiện hai lần kiểm thử độc lập và tổng hợp bằng Athena | Kết quả tổng hợp 91% / 9% |
| S3 Bucket không thể xóa khi còn objects | Sao lưu minh chứng, Empty Bucket trước khi Delete | Đã xóa các Bucket thuộc dự án |
| ECS Service không thể xóa khi Desired Count lớn hơn 0 | Cập nhật Desired Count về 0, chờ Task dừng và xóa Service | ECS Service và Cluster được xóa |
| Security Groups có quan hệ phụ thuộc | Gỡ các rule tham chiếu giữa ALB, EC2 và ECS Security Groups | Xóa thành công 3 Security Groups |
| Learner Lab từ chối quyền truy cập trong quá trình kiểm tra EBS | Khởi động lại phiên Lab và mở lại AWS Management Console | Xác nhận không còn EBS Volume |
| Bucket kết quả Athena đã bị xóa | Sử dụng AWS Glue Data Catalog để xóa metadata | Xóa Table alb_logs và Database alb_analytics |

## 13. Source Code, GitHub và minh chứng

| Thành viên | File / Thư mục | Nội dung |
| --- | --- | --- |
| A | `scripts/test_routing.sh` | Final Routing, Canary và Security Testing |
| A | `infra/iac/member-a-stack.yaml` | IaC phần Networking và EC2 |
| B | `apps/` | Source code ECS Fargate và Lambda |
| B | `athena/queries.sql` | SQL phân tích ALB Access Logs |
| B | `infra/iac/member-b-stack.yaml` | IaC phần Compute, Logging và Monitoring |
| A và B | `infra/iac/advanced-alb-full-stack.yaml` | Full Stack IaC |
| A và B | `README.md` | Tài liệu kiến trúc, triển khai và kết quả dự án |
| A và B | `docs/WORKLOG.md` | Nhật ký công việc tuần 1–4 |
| A và B | `docs/evidence/week4/` | Minh chứng kiểm thử, chi phí và cleanup |
| A và B | Google Drive | Video trình diễn Phase 1 |

Repository: https://github.com/nguyentuananh000/Advanced-ALB-Routing-by-Path-Host-Header-Weighted-Target-Groups-and-Lambda-Targets

## 14. Danh sách minh chứng tuần 4

| STT | Tên file | Nội dung |
| --- | --- | --- |
| 1 | `01a-routing-test.png` | Final Routing Test |
| 2 | `01b-canary-200-requests.png` | Weighted Canary Testing |
| 3 | `01c-security-group-chaining.png` | Security Group Chaining |
| 4 | `01d-direct-access-blocked.png` | Chặn truy cập HTTP trực tiếp |
| 5 | `02a-iac-create-complete.png` | CloudFormation CREATE_COMPLETE |
| 6 | `02b-iac-outputs.png` | CloudFormation Outputs |
| 7 | `02c-main-account-cost.png` | AWS Learner Lab Budget |
| 8 | `03a-ecs-healthy.png` | ECS Target Health |
| 9 | `03b-lambda-routing.png` | Lambda Routing |
| 10 | `03c-s3-access-logs.png` | ALB Access Logs |
| 11 | `04a-athena-canary-distribution.png` | Athena Canary Distribution |
| 12 | `04b-athena-latency-avg-p95.png` | Athena AVG/P95 Latency |
| 13 | `04c-athena-http-status.png` | Athena HTTP Status Codes |
| 14 | `05a-cloudwatch-dashboard.png` | CloudWatch Dashboard |
| 15 | `05b-cloudwatch-alarm.png` | CloudWatch Alarm |
| 16 | `06a-stack-delete-complete.png` | CloudFormation DELETE_COMPLETE |
| 17 | `06b-main-account-cleanup.png` | Main Account Cleanup |
| 18 | `06c-member-b-cleanup.png` | Member B Cleanup — minh chứng đối chiếu riêng |

Thư mục lưu trữ: [Week 4 Evidence](evidence/week4/).

## 15. Đánh giá kết quả Phase 1

### 15.1. Kết quả đạt được

- Hoàn thành kiến trúc Advanced ALB tích hợp EC2 V1/V2, ECS Fargate và AWS Lambda.
- Triển khai đầy đủ các cơ chế định tuyến Layer 7.
- Kiểm thử tổng hợp đạt 11 PASS, 0 FAIL và 0 SKIP.
- Weighted Canary đạt tỷ lệ tổng hợp 91% / 9% trên 400 request.
- Xác nhận cơ chế Security Group Chaining.
- Phân tích thành công 556 bản ghi ALB Access Logs bằng Athena.
- Không ghi nhận HTTP 5XX trong mẫu log được phân tích.
- Triển khai CloudWatch Dashboard và Alarm.
- Kiểm chứng khả năng tái triển khai bằng CloudFormation.
- Hoàn thành video trình diễn và dọn dẹp các tài nguyên chính trên tài khoản tích hợp.

### 15.2. Hạn chế

- Chưa triển khai HTTPS và chứng chỉ TLS.
- Chưa sử dụng domain thực tế cho Host-based Routing.
- Chưa thực hiện kiểm thử tải lớn trong môi trường production.
- Chưa xây dựng cơ chế tự động điều chỉnh Canary Weight.
- Chưa tích hợp Auto-Rollback dựa trên CloudWatch Alarm.
- Môi trường Learner Lab có giới hạn về IAM, ngân sách và thời gian sử dụng.

### 15.3. Hướng phát triển

- Tự động hóa Canary Deployment và Rollback.
- Tích hợp CloudWatch, EventBridge và Lambda để điều chỉnh trọng số Target Groups.
- Mở rộng A/B Testing và phân tích thống kê.
- Triển khai HTTPS với AWS Certificate Manager.
- Tích hợp CI/CD để tự động hóa triển khai ứng dụng và hạ tầng.
- Mở rộng kiểm thử hiệu năng, khả năng chịu tải và tính sẵn sàng.

## 16. Ghi nhận sử dụng AI

Trong tuần 4, nhóm sử dụng ChatGPT và các công cụ AI để hỗ trợ:

- Rà soát source code và CloudFormation templates.
- Phân tích cấu hình Listener Rules và Security Groups.
- Hướng dẫn kiểm thử End-to-End.
- Hỗ trợ xây dựng và kiểm tra Athena SQL.
- Giải thích các chỉ số CloudWatch và kết quả phân tích log.
- So sánh CloudFormation với Terraform.
- Hỗ trợ xử lý lỗi trong quá trình cleanup.
- Chuẩn hóa nội dung README, Worklog và tài liệu tổng kết.

Các thao tác triển khai, kiểm thử, quay video, thu thập minh chứng và dọn dẹp tài nguyên AWS được thực hiện trực tiếp bởi các thành viên. Kết quả kỹ thuật được ghi nhận dựa trên dữ liệu thực tế từ AWS Management Console và công cụ kiểm thử.

## 17. Trạng thái tuần 4

- [x] Final Full Stack IaC Deployment.
- [x] End-to-End Routing Testing.
- [x] Weighted Canary Testing.
- [x] Security Group Chaining Verification.
- [x] ECS Fargate và Lambda Verification.
- [x] S3 Access Logs Verification.
- [x] Athena Final Analytics.
- [x] CloudWatch Final Monitoring.
- [x] AWS Cost Evaluation.
- [x] Bổ sung lý do lựa chọn CloudFormation thay vì Terraform.
- [x] Video trình diễn hệ thống.
- [x] CloudFormation Full Stack Cleanup.
- [x] Cleanup các tài nguyên chính trên tài khoản tích hợp.
- [x] Cập nhật README và Worklog tuần 4.
- [x] Đối chiếu minh chứng cleanup cuối cùng của thành viên B.
- [x] Hoàn tất báo cáo tổng kết và rà soát hồ sơ nộp.

**Kết luận:** Nhóm đã hoàn thành các mục tiêu kỹ thuật chính của Phase 1. Hệ thống Advanced ALB được triển khai, tích hợp, kiểm thử và đánh giá trên AWS Learner Lab. Kết quả thực nghiệm xác nhận khả năng định tuyến nhiều backend, phân phối Weighted Canary, bảo mật mạng, Logging, Monitoring và tái triển khai bằng Infrastructure as Code.

Tổng thời gian thực hiện của hai thành viên trong bốn tuần là **73,5 giờ công**. Source code, tài liệu kỹ thuật, video trình diễn và ảnh minh chứng được sử dụng làm cơ sở hoàn thiện báo cáo tổng kết dự án.