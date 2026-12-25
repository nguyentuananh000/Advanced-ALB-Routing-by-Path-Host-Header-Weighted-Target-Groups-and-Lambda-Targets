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
| 1 | Tích hợp Logging và tạo traffic | Phối hợp với B, kiểm tra luồng request và log S3 trên Full Stack | 2,0 | Chờ xác nhận |
| 2 | Rà soát bảo mật | Kiểm thử truy cập trực tiếp EC2 V1/V2, ECS và truy cập qua ALB | 1,5 | Chờ xác nhận |
| 3 | Đóng gói và tích hợp IaC | Xây dựng member-a-stack.yaml, tích hợp cấu hình B vào advanced-alb-full-stack.yaml, triển khai và kiểm thử | 3,0 | Chờ xác nhận |
| 4 | Kiểm thử và tài liệu | Chạy script Bash trên hai ALB, thu thập minh chứng, kiểm tra và dọn stack thử nghiệm | 1,5 | Chờ xác nhận |
| | **Tổng cộng** | | **8,0** | **Chờ xác nhận** |

## 2. Thành viên B — Nguyễn Tuấn Anh (24110074)

| STT | Công việc | Kết quả thực hiện | Giờ dự kiến | Giờ thực tế |
| --- | --- | --- | ---: | ---: |
| 1 | S3 Access Logs | Cập nhật bucket policy, kiểm tra log ALB được lưu đúng bucket và prefix | 1,5 | Chờ xác nhận |
| 2 | Amazon Athena | Tạo database, external table, truy vấn Canary và latency; chuẩn bị SQL thống kê status code và listener priority | 3,0 | Chờ xác nhận |
| 3 | CloudWatch | Tạo Dashboard, theo dõi metrics và cấu hình 5XX Alarm | 2,5 | Chờ xác nhận |
| 4 | GitHub và IaC | Cập nhật SQL, policy, minh chứng; xây dựng và triển khai member-b-stack.yaml với 11 tài nguyên, bàn giao cấu hình tích hợp | 1,0 | Chờ xác nhận |
| | **Tổng cộng** | | **8,0** | **Chờ xác nhận** |

## 3. Tổng hợp thời gian

| Thành viên | Giờ dự kiến | Giờ thực tế |
| --- | ---: | ---: |
| A — Nguyễn Công Thành | 8,0 | Chờ xác nhận |
| B — Nguyễn Tuấn Anh | 8,0 | Chờ xác nhận |
| **Tổng cộng** | **16,0** | **Chờ xác nhận** |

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
- [ ] Xác nhận giờ thực tế của hai thành viên.
- [ ] Commit/push phần cập nhật còn lại và chốt báo cáo tuần 3.
- [ ] Bổ sung minh chứng truy vấn status code và top URL nếu cần.

**Kết luận:** Các mục tiêu kỹ thuật chính của tuần 3 đã được triển khai và có minh chứng. Các công việc hành chính và minh chứng bổ sung nêu trên cần hoàn tất trước khi chốt báo cáo.

---

# WEEKLY WORKLOG — TUẦN 4 (KẾ HOẠCH ĐỀ XUẤT)

## 1. Mục tiêu

Kiểm thử End-to-End, hoàn thiện Phase 1, đánh giá kết quả, chi phí và chuẩn bị báo cáo/demo.

## 2. Phân công dự kiến

| Thành viên | Công việc | Giờ dự kiến |
| --- | --- | ---: |
| A | Kiểm thử End-to-End, routing, Canary và bảo mật | 2,5 |
| A | Rà soát IaC, khả năng tái triển khai và chi phí | 2,0 |
| A | Tổng hợp báo cáo, README, Worklog | 2,0 |
| A | Chuẩn bị demo và cleanup | 1,5 |
| | **Tổng A** | **8,0** |
| B | Kiểm thử ECS, Lambda và rà soát log S3 | 2,0 |
| B | Hoàn thiện truy vấn Athena và phân tích kết quả | 2,5 |
| B | Rà soát CloudWatch Dashboard, Alarm và giới hạn hệ thống | 2,0 |
| B | Hoàn thiện minh chứng, báo cáo và phối hợp demo | 1,5 |
| | **Tổng B** | **8,0** |

## 3. Sản phẩm dự kiến

- Báo cáo tổng kết Phase 1 và kết quả kiểm thử End-to-End.
- Source code, IaC, SQL và hướng dẫn triển khai lại trên GitHub.
- Video demo không quá 10 phút.
- Đánh giá chi phí, hạn chế và hướng phát triển Phase 2–3.
- Minh chứng cleanup tài nguyên không còn sử dụng.

**Trạng thái:** Kế hoạch đề xuất, chưa ghi nhận thực hiện.