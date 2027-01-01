# Advanced ALB: Routing by Path/Host/Header, Weighted Target Groups, and Lambda Targets

> **Môn học:** Cloud Computing (Đợt 2 - HK1 2026–2027)
> **Nhóm chuyên đề:** Networking & Compute
> **Giảng viên hướng dẫn (GVHD):** Huỳnh Xuân Phụng

## 1. Thông tin nhóm

| Thành viên | MSSV | Vai trò chính |
| :--- | :--- | :--- |
| Nguyễn Công Thành | 24110131 | Trưởng nhóm, VPC/SG, ALB Listener Rules, EC2 Canary, Script Test, tích hợp hệ thống |
| Nguyễn Tuấn Anh | 24110074 | ECS Fargate, AWS Lambda, S3 Access Logs, Athena SQL, CloudWatch, sơ đồ kiến trúc |

---

## 2. Mục tiêu dự án (Phase 1)

Khai thác khả năng định tuyến Layer 7 của AWS Application Load Balancer (ALB) để phục vụ đồng thời nhiều ứng dụng và triển khai Canary Deployment:

- Sử dụng một ALB duy nhất phục vụ 4 backend trên 3 nền tảng compute: EC2 V1/V2, ECS Fargate và AWS Lambda.
- Cấu hình đầy đủ 4 loại Listener Rules: Host, Header, Query String và Path.
- Kiểm thử Host-based Routing thông qua HTTP Host Header, không cần mua domain thật.
- Triển khai Canary Deployment sử dụng Weighted Target Groups với tỷ lệ 90% / 10%.
- Bật ALB Access Logs lưu về Amazon S3 và phân tích bằng Amazon Athena.
- Giám sát hệ thống bằng Amazon CloudWatch và đóng gói hạ tầng bằng IaC.

Định hướng mở rộng Phase 2–3: tự động điều chỉnh trọng số Canary dựa trên Error Metrics, A/B Testing và đánh giá thống kê Rollback.

---

## 3. Kiến trúc hệ thống

![Architecture Diagram](docs/architecture.png)

### 3.1. Các ứng dụng Backend và Target Groups

| Target Group | Target Type | Compute | Vai trò |
| :--- | :--- | :--- | :--- |
| `tg-ec2-v1` | `instance` | EC2 t3.micro (us-east-1a) | Phiên bản ổn định V1 — 90% |
| `tg-ec2-v2` | `instance` | EC2 t3.micro (us-east-1b) | Phiên bản thử nghiệm V2 — 10% |
| `tg-ecs` | `ip` | ECS Fargate (0.25 vCPU, 0.5 GB RAM) | Ứng dụng container hóa sử dụng Nginx |
| `tg-lambda` | `lambda` | AWS Lambda (Python 3.12) | Ứng dụng Serverless trả JSON theo định dạng ALB |

Cả 4 Target Groups được tích hợp vào Application Load Balancer `advanced-alb` trên tài khoản AWS Learner Lab chính của nhóm.

### 3.2. ALB Listener Rules (HTTP Port 80)

| Priority | Rule | Điều kiện | Target Group |
| :---: | :--- | :--- | :--- |
| 10 | Host | `Host = ecs.lab.local` | `tg-ecs` (100%) |
| 20 | Header | `X-Canary = true` | `tg-ec2-v2` (100%) |
| 30 | Query | `backend=lambda` | `tg-lambda` (100%) |
| 40 | Path | `/ecs*` | `tg-ecs` (100%) |
| 50 | Path | `/lambda*` | `tg-lambda` (100%) |
| 60 | Path + Weighted | `/app*` | `tg-ec2-v1` (90%) / `tg-ec2-v2` (10%) |
| Default | Default | Các request còn lại | `tg-ec2-v1` (100%) |

Các Listener Rules được xử lý theo thứ tự Priority từ thấp đến cao. Target Group Stickiness được tắt để kiểm thử phân phối Canary.

### 3.3. Bảo mật mạng (Security Group Chaining)

- `alb-sg`: Cho phép TCP Port 80 từ `0.0.0.0/0`.
- `ec2-sg`: Cho phép TCP Port 80 từ `alb-sg`.
- `ecs-sg`: Cho phép TCP Port 80 từ `alb-sg`.
- Hạn chế truy cập HTTP trực tiếp từ Internet vào các backend.
- Sử dụng IAM Role có sẵn trong AWS Learner Lab.

---

## 4. Môi trường triển khai

- Region: `us-east-1`.
- VPC: Default VPC.
- Availability Zones: `us-east-1a` và `us-east-1b`.
- ALB: `advanced-alb`, Internet-facing, HTTP Port 80.
- ECS Cluster: `advanced-alb-cluster`.
- ECS Task Definition: `advanced-alb-ecs-task`.
- ECS Service: `advanced-alb-ecs-service`.
- Lambda Function: `advanced-alb-lambda`.
- IAM: `LabRole` và `LabInstanceProfile`.
- Tagging theo quy ước: `Project=Advanced-ALB` và `Owner=<Tên SV>`.

---

## 5. Hướng dẫn kiểm thử

Thay `<ALB-DNS>` bằng DNS Name của ALB đang hoạt động.

### 5.1. Default Routing

```bash
curl http://<ALB-DNS>/
```

Kết quả mong đợi: EC2 V1.

### 5.2. Header-based Routing

```bash
curl -H "X-Canary: true" http://<ALB-DNS>/
```

Kết quả mong đợi: EC2 V2.

### 5.3. Host-based Routing

```bash
curl -H "Host: ecs.lab.local" http://<ALB-DNS>/
```

Kết quả mong đợi: ECS Fargate.

### 5.4. Query-based Routing

```bash
curl "http://<ALB-DNS>/?backend=lambda"
```

Kết quả mong đợi: AWS Lambda.

### 5.5. Path-based Routing

```bash
curl http://<ALB-DNS>/ecs
curl http://<ALB-DNS>/lambda
```

Kết quả mong đợi: ECS Fargate và AWS Lambda tương ứng.

### 5.6. Kiểm thử tổng hợp và Weighted Canary

```bash
bash scripts/test_routing.sh "$ALB_DNS"
```

Script thực hiện kiểm thử các loại Routing và gửi 200 request vào `/app` để thống kê tỷ lệ phân phối giữa EC2 V1 và V2.

---

## 6. Kết quả triển khai và kiểm thử

### Tuần 2 — Core Features

Ngày kiểm thử: 18/12/2026.

### 6.1. Trạng thái hệ thống

| Thành phần | Kết quả |
| :--- | :--- |
| EC2 V1 | Running, Healthy |
| EC2 V2 | Running, Healthy |
| ECS Fargate | Active, 1/1 Task Running, Healthy |
| AWS Lambda | Invoked successfully; Health Check tùy cấu hình |
| Application Load Balancer | Hoạt động và tích hợp 4 Target Groups |
| Listener Rules | 6 Custom Rules + 1 Default Rule |

### 6.2. Kết quả kiểm thử Routing

| Test Case | Backend thực tế | Kết quả |
| :--- | :--- | :---: |
| Default Routing | EC2 V1 | PASS |
| Header Routing | EC2 V2 | PASS |
| Host Routing | ECS Fargate | PASS |
| Query Routing | AWS Lambda | PASS |
| Path Routing - ECS | ECS Fargate | PASS |
| Path Routing - Lambda | AWS Lambda | PASS |

### 6.3. Kết quả Weighted Canary

| Backend | Trọng số cấu hình | Số request | Tỷ lệ thực tế |
| :--- | ---: | ---: | ---: |
| EC2 V1 | 90% | 175 | 87.5% |
| EC2 V2 | 10% | 25 | 12.5% |
| Tổng cộng | 100% | 200 | 100% |

Kết quả thực nghiệm thu được từ PowerShell với 200 request.

Tỷ lệ phân phối thực tế gần với trọng số 90/10 đã cấu hình. Chênh lệch 2.5 điểm phần trăm là phù hợp với tính ngẫu nhiên của cơ chế phân phối và số lượng request thử nghiệm hữu hạn.

---

### 6.4. Kết quả tuần 3 — Security, Logging, Monitoring & IaC (24–25/12/2026)

**Security Group Chaining:** kiểm thử HTTP trực tiếp từ máy người dùng đến EC2 V1, EC2 V2 và ECS đều timeout; truy cập qua ALB đến cả ba backend trả HTTP 200. Kết quả phù hợp với cấu hình giới hạn HTTP inbound từ ALB Security Group.

[Minh chứng Security Group Chaining](docs/evidence/week3/01-security-block-direct.png)

**Weighted Canary:**

| Lần kiểm thử | Tổng request Canary | EC2 V1 | EC2 V2 | Tỷ lệ V1/V2 |
| :--- | ---: | ---: | ---: | :--- |
| Tuần 2 — PowerShell | 200 | 175 | 25 | 87.5% / 12.5% |
| Tuần 3 — Athena (B) | 200 | 182 | 18 | 91% / 9% |
| Tuần 3 — ALB chính (A) | 200 | 176 | 24 | 88% / 12% |
| Tuần 3 — Full Stack IaC | 200 | 178 | 22 | 89% / 11% |

Hai lần chạy Bash tuần 3 đều trả đúng backend cho sáu test routing và ghi nhận 0 lỗi trong 200 request Canary. Mỗi lần chạy có tổng cộng 276 lượt gửi request, bao gồm 70 lượt bổ sung phục vụ logging và monitoring. Các mẫu kiểm thử độc lập, không yêu cầu tỷ lệ thực tế đúng tuyệt đối 90/10.

**Logging và Athena (thành viên B):** ALB Access Logs được lưu vào S3 dưới dạng `.log.gz`; database và external table Athena được tạo để phân tích log. Kết quả target processing time từ mẫu truy vấn của B:

| Target Group | Requests | Trung bình (ms) | P95 (ms) |
| :--- | ---: | ---: | ---: |
| tg-ecs | 22 | 0.45 | 2 |
| tg-ec2-v1 | 196 | 0.98 | 1 |
| tg-ec2-v2 | 19 | 1.05 | 2 |
| tg-lambda | 22 | 25.27 | 43 |

Đây là thời gian xử lý tại target, không phải độ trễ end-to-end; mẫu nhỏ không đại diện cho hiệu năng tổng quát. SQL thống kê status code và URL đã được chuẩn bị; chưa có minh chứng riêng cho mọi truy vấn.

**CloudWatch:** Dashboard theo dõi RequestCount, TargetResponseTime, HealthyHostCount và HTTPCode_ELB_4XX_Count/HTTPCode_ELB_5XX_Count. Alarm theo dõi `HTTPCode_ELB_5XX_Count >= 5` trong 1 phút, trạng thái quan sát được là `OK`. Đây là nền tảng giám sát, chưa phải cơ chế auto-rollback đã triển khai.

**Infrastructure as Code:** thành viên A và B xây dựng template riêng và tích hợp Full Stack gồm EC2, ECS Fargate, Lambda, ALB, Security Groups, S3 và CloudWatch. Stack `advanced-alb-full-stack` đạt `CREATE_COMPLETE` ngày 25/12/2026; các target EC2/ECS Healthy, Lambda trả JSON đúng khi gọi qua ALB (Health Check tắt nên có thể hiển thị Unavailable). Hai stack thử nghiệm Full Stack và Member B đã đạt `DELETE_COMPLETE` sau khi lưu minh chứng.

### 6.5. Triển khai lại bằng CloudFormation

1. Mở AWS CloudFormation tại `us-east-1`, chọn Create stack → With new resources.
2. Upload [advanced-alb-full-stack.yaml](infra/iac/advanced-alb-full-stack.yaml).
3. Đặt stack name `advanced-alb-full-stack`, StackPrefix `iac-full` (hoặc prefix chưa sử dụng), InstanceType `t3.micro`, giữ AMI mặc định, chọn Default VPC và hai public subnets thuộc hai AZ khác nhau. Đặt EcsDesiredCount = 1 để kiểm thử đầy đủ.
4. Review và tạo stack bằng quyền Learner Lab hiện có. Chờ `CREATE_COMPLETE`.
5. Mở Outputs, lấy `AlbDnsName` và chạy script ở mục 5.6 với DNS mới.
6. Kiểm tra target health, S3 access logs và CloudWatch; lưu minh chứng trước khi cleanup.

Template sử dụng VPC/subnets và IAM roles có sẵn, không tạo toàn bộ môi trường từ đầu. Việc triển khai tạo tài nguyên tính phí; kiểm tra ngân sách trước khi chạy. Hai stack IaC thử nghiệm đã bị xóa, vì vậy DNS của chúng không còn dùng để demo; cần triển khai lại nếu muốn kiểm thử.

### 6.6. Lý do lựa chọn AWS CloudFormation thay vì Terraform

Nhóm lựa chọn AWS CloudFormation vì toàn bộ hạ tầng của dự án được triển khai trên AWS Learner Lab. CloudFormation là dịch vụ Infrastructure as Code (IaC) tích hợp trực tiếp với AWS, cho phép quản lý các tài nguyên EC2, ECS Fargate, Lambda, ALB, Security Groups, S3 và CloudWatch thông qua template YAML thống nhất.

So với Terraform, CloudFormation phù hợp hơn với phạm vi dự án hiện tại vì không yêu cầu cài đặt công cụ bên ngoài, cấu hình AWS Provider hoặc quản lý Terraform State riêng. Nhóm có thể triển khai, theo dõi trạng thái, kiểm tra Outputs và dọn dẹp tài nguyên trực tiếp trên AWS Management Console bằng quyền IAM có sẵn trong Learner Lab.

Terraform có ưu điểm về khả năng hỗ trợ đa nền tảng cloud và tính linh hoạt trong các dự án lớn. Tuy nhiên, do dự án chỉ sử dụng AWS, CloudFormation đáp ứng đầy đủ yêu cầu về tự động hóa, khả năng tái triển khai, quản lý vòng đời tài nguyên và kiểm soát chi phí mà không làm tăng độ phức tạp của môi trường thực hành.

---
### 6.7. Kết quả tuần 4 — Final Testing, Evaluation & Cleanup

**Ngày kiểm thử:** 01/01/2027.

**Môi trường:** AWS Learner Lab — `us-east-1`.

#### 6.7.1. Final End-to-End Testing

Nhóm triển khai lại toàn bộ hệ thống bằng template `advanced-alb-full-stack.yaml` để kiểm chứng khả năng tái triển khai và tính nhất quán của hạ tầng.

CloudFormation Stack `advanced-alb-full-stack` đạt trạng thái `CREATE_COMPLETE` và cung cấp 19 Outputs phục vụ kiểm thử, bao gồm ALB DNS, Security Group IDs, Target Group ARNs, S3 Bucket Names và thông tin CloudWatch.

| Test Case | Backend mong đợi | Kết quả |
| :--- | :--- | :---: |
| Default Routing | EC2 V1 | PASS |
| Host-based Routing | ECS Fargate | PASS |
| Header-based Routing | EC2 V2 | PASS |
| Query String Routing | AWS Lambda | PASS |
| Path-based Routing `/ecs` | ECS Fargate | PASS |
| Path-based Routing `/lambda` | AWS Lambda | PASS |
| Weighted Canary 90/10 | EC2 V1/V2 | PASS |
| Direct HTTP Access — EC2 V1 | Connection timeout | PASS |
| Direct HTTP Access — EC2 V2 | Connection timeout | PASS |
| Direct HTTP Access — ECS | Connection timeout | PASS |
| Backend Access via ALB | HTTP 200 | PASS |

**Kết quả kiểm thử tổng hợp: 11 PASS — 0 FAIL — 0 SKIP.**

#### 6.7.2. Weighted Canary Deployment

| Lần kiểm thử | Tổng request | EC2 V1 | EC2 V2 | Tỷ lệ V1/V2 |
| :--- | ---: | ---: | ---: | :--- |
| Final Test 1 | 200 | 187 | 13 | 93.5% / 6.5% |
| Final Test 2 | 200 | 177 | 23 | 88.5% / 11.5% |
| Tổng hợp bằng Athena | 400 | 364 | 36 | 91% / 9% |

Hai lần kiểm thử độc lập đều cho kết quả phân phối phù hợp với cơ chế Weighted Target Groups. Khi tổng hợp 400 request bằng Athena, tỷ lệ thực tế đạt 91% / 9%, chênh lệch 1 điểm phần trăm so với trọng số cấu hình 90% / 10%.

Không ghi nhận request lỗi trong các lần kiểm thử Canary.

#### 6.7.3. Security Group Chaining

Nhóm kiểm thử truy cập HTTP trực tiếp đến Public IP của EC2 V1, EC2 V2 và ECS Fargate. Các kết nối trực tiếp đều timeout, trong khi truy cập thông qua ALB trả về HTTP 200.

Kết quả xác nhận cơ chế Security Group Chaining hoạt động phù hợp với thiết kế, hạn chế truy cập trực tiếp vào backend và tập trung luồng HTTP thông qua Application Load Balancer.

#### 6.7.4. ECS Fargate, Lambda và S3 Access Logs

- ECS Fargate Service hoạt động với 1 Running Task và Target Group đạt trạng thái Healthy.
- Lambda Function trả về HTTP 200 và JSON đúng định dạng khi được gọi thông qua Path-based Routing và Query String Routing.
- ALB Access Logs được lưu thành công vào S3 dưới dạng `.log.gz`.
- Athena external table được cập nhật để phân tích dữ liệu từ bucket của Full Stack IaC.

#### 6.7.5. Amazon Athena — Final Analytics

Nhóm phân tích 556 bản ghi ALB Access Logs nhằm đánh giá phân phối request, thời gian xử lý backend và HTTP Status Codes.

**Target Processing Time:**

| Backend | Requests | AVG (ms) | P95 (ms) |
| :--- | ---: | ---: | ---: |
| EC2 V1 | 408 | 1.15 | 1.00 |
| EC2 V2 | 58 | 0.81 | 2.00 |
| ECS Fargate | 44 | 1.18 | 1.00 |
| AWS Lambda | 46 | 29.98 | 50.00 |
| **Tổng cộng** | **556** | — | — |

Kết quả cho thấy các backend EC2 và ECS có thời gian xử lý trung bình thấp trong môi trường kiểm thử. Lambda có thời gian xử lý cao hơn trong mẫu quan sát. Các giá trị trên là Target Processing Time, không phải độ trễ end-to-end và không đại diện cho hiệu năng tổng quát trong môi trường production.

**HTTP Status Codes:**

| HTTP Status | Requests | Tỷ lệ |
| :--- | ---: | ---: |
| 200 — OK | 536 | 96.4% |
| 404 — Not Found | 20 | 3.6% |
| 5XX — Server Error | 0 | 0% |
| **Tổng cộng** | **556** | **100%** |

Không ghi nhận HTTP 5XX trong tập dữ liệu được phân tích. Các phản hồi HTTP 404 cần được phân biệt với lỗi hệ thống 5XX và không đồng nghĩa với lỗi phân phối Canary.

#### 6.7.6. Amazon CloudWatch — Final Monitoring

Dashboard `iac-full-dashboard` được sử dụng để theo dõi:

- RequestCount.
- TargetResponseTime.
- HealthyHostCount.
- HTTPCode_ELB_5XX_Count.

Alarm `iac-full-high-5xx-alarm` được cấu hình với ngưỡng từ 5 lỗi HTTP 5XX trong khoảng thời gian 1 phút.

Tại thời điểm kiểm tra, Alarm đạt trạng thái `OK`. Nhóm đã xác nhận cấu hình và khả năng quan sát metrics; chưa triển khai cơ chế tự động rollback hoặc kiểm thử kích hoạt Alarm bằng lỗi thực tế.

#### 6.7.7. Đánh giá chi phí AWS

| Chỉ số | Giá trị quan sát |
| :--- | ---: |
| Ngân sách AWS Learner Lab | 50 USD |
| Ngân sách đã sử dụng | Khoảng 16.70 USD |
| Ngân sách còn lại | Khoảng 33.30 USD |
| Tỷ lệ ngân sách đã sử dụng | 33.4% |
| Chi phí tháng 12/2026 trên Billing | 16.72 USD |

Các số liệu trên được ghi nhận tại thời điểm kiểm tra ngày 01/01/2027 và phản ánh mức sử dụng của tài khoản AWS Learner Lab, không phải chi phí được tách riêng hoàn toàn cho dự án Advanced ALB.

Nhóm kiểm soát chi phí thông qua việc sử dụng EC2 t3.micro, ECS Fargate với cấu hình tài nguyên nhỏ, Lambda theo nhu cầu thực thi và dọn dẹp tài nguyên sau khi hoàn tất kiểm thử.

#### 6.7.8. Final Resource Cleanup

Sau khi hoàn thành kiểm thử, quay video trình diễn và lưu ảnh minh chứng, nhóm tiến hành dọn dẹp tài nguyên trên tài khoản AWS chính.

| Tài nguyên | Kết quả Cleanup |
| :--- | :--- |
| CloudFormation Full Stack | DELETE_COMPLETE |
| Application Load Balancers | Không còn Load Balancer |
| EC2 Instances | 4/4 Instances Terminated |
| ECS Services và Clusters | Đã xóa, không còn Cluster |
| EBS Volumes | Không còn Volume |
| Elastic IPs | Không còn Elastic IP |
| Target Groups | Đã xóa 4 Target Groups thủ công |
| AWS Lambda | Đã xóa Function của dự án |
| Amazon S3 | Không còn 4 Bucket thuộc dự án |
| Amazon Athena / AWS Glue | Đã xóa Table và Database của dự án |
| CloudWatch Alarm | Đã xóa Alarm của dự án |
| Security Groups | Đã xóa 3 Security Groups thủ công |

Các tài nguyên mặc định và tài nguyên quản lý hệ thống của AWS Academy Learner Lab được giữ nguyên.

Minh chứng Cleanup được lưu tại `docs/evidence/week4/`. Source code, CloudFormation templates, SQL và script kiểm thử được giữ lại để phục vụ khả năng tái triển khai.

### 6.8. Đánh giá tổng kết Phase 1

#### Kết quả đạt được

- Tích hợp thành công bốn backend trên ba nền tảng compute vào một Application Load Balancer.
- Triển khai đầy đủ Host, Header, Query String và Path-based Routing.
- Kiểm chứng Weighted Canary Deployment với tỷ lệ tổng hợp 91% / 9% trên 400 request.
- Xác nhận Security Group Chaining thông qua kiểm thử truy cập trực tiếp và truy cập qua ALB.
- Xây dựng hệ thống Logging, Analytics và Monitoring bằng S3, Athena và CloudWatch.
- Đóng gói hạ tầng bằng CloudFormation và kiểm chứng khả năng tái triển khai.
- Thực hiện quản lý chi phí và cleanup sau khi hoàn thành kiểm thử.

#### Hạn chế

- Hệ thống sử dụng HTTP Port 80, chưa triển khai HTTPS và chứng chỉ TLS.
- Host-based Routing được kiểm thử thông qua HTTP Host Header, chưa sử dụng domain thực tế.
- Số lượng request kiểm thử còn giới hạn, chưa thực hiện Stress Testing ở quy mô production.
- Chưa triển khai cơ chế tự động điều chỉnh trọng số Canary hoặc rollback dựa trên CloudWatch Alarm.
- Môi trường AWS Learner Lab có giới hạn về ngân sách, IAM và thời gian thực hành.

#### Hướng phát triển Phase 2–3

- Tự động điều chỉnh Weighted Target Groups dựa trên Error Rate và Latency.
- Tích hợp CloudWatch Alarm, EventBridge và Lambda để xây dựng cơ chế Canary Rollback.
- Mở rộng A/B Testing và phân tích hành vi request.
- Triển khai HTTPS bằng AWS Certificate Manager và Route 53.
- Tích hợp CI/CD để tự động hóa quá trình triển khai và cập nhật hạ tầng.

Hệ thống Phase 1 đã hoàn thành các mục tiêu kỹ thuật chính. Các tài nguyên triển khai phục vụ demo đã được dọn dẹp; việc kiểm thử lại yêu cầu triển khai CloudFormation Stack mới.

## 7. Tiến độ thực hiện

### Tuần 1 — Foundation

- [x] Nghiên cứu cơ sở lý thuyết.
- [x] Thiết kế sơ đồ kiến trúc.
- [x] Thiết kế Listener Rules và Security Groups.
- [x] Kiểm tra VPC, Subnets và IAM.
- [x] Tạo 3 Security Groups.
- [x] Tạo 2 S3 Buckets và Bucket Policy.
- [x] Khởi tạo GitHub Repository.

### Tuần 2 — Core Features

- [x] Triển khai EC2 V1/V2.
- [x] Triển khai ECS Fargate.
- [x] Triển khai AWS Lambda.
- [x] Tạo và tích hợp 4 Target Groups.
- [x] Triển khai Application Load Balancer.
- [x] Cấu hình đầy đủ 7 Listener Rules.
- [x] Kiểm thử Host, Header, Query và Path Routing.
- [x] Kiểm thử Weighted Canary với 200 request.
- [x] Thu thập ảnh minh chứng.
- [x] Hoàn thiện nội dung script kiểm thử tổng hợp.

### Tuần 3 — Logging, Monitoring & IaC

- [x] Bật ALB Access Logs và xác nhận log trong S3 (B).
- [x] Tạo bảng Athena, kiểm thử Canary và latency (B).
- [x] Rà soát Security Groups và kiểm thử chặn HTTP trực tiếp (A).
- [x] Cập nhật script routing, Canary và tạo traffic (A).
- [x] Cấu hình CloudWatch Dashboard và Alarm (B).
- [x] Xây dựng template IaC riêng cho hai thành viên (A, B).
- [x] Tích hợp và triển khai Full Stack IaC (A, B).
- [x] Kiểm thử Full Stack, lưu minh chứng và cleanup stack thử nghiệm (A, B).

### Tuần 4 — Final Testing & Reporting

- [x] Triển khai lại Full Stack bằng AWS CloudFormation.
- [x] Kiểm thử End-to-End toàn bộ chức năng Advanced ALB.
- [x] Kiểm thử Weighted Canary và Security Group Chaining.
- [x] Xác nhận ECS Fargate, Lambda và S3 Access Logs.
- [x] Phân tích Canary Distribution, AVG/P95 Latency và HTTP Status Codes bằng Athena.
- [x] Rà soát CloudWatch Dashboard và Alarm.
- [x] Đánh giá chi phí và mức sử dụng ngân sách AWS Learner Lab.
- [x] Bổ sung lý do lựa chọn CloudFormation thay vì Terraform.
- [x] Quay video trình diễn hệ thống.
- [x] Xóa CloudFormation Full Stack và các tài nguyên chính của dự án trên tài khoản tích hợp.
- [x] Tổng hợp ảnh minh chứng tuần 4.
- [x] Cập nhật README và Worklog.
- [x] Hoàn tất báo cáo tổng kết và rà soát hồ sơ nộp cuối kỳ.


---

## 8. Quản lý chi phí AWS

- Stop hoặc Terminate EC2 khi không còn sử dụng.
- Giảm ECS Service về 0 task hoặc xóa Service.
- Xóa ALB khi không cần tiếp tục kiểm thử.
- Với stack IaC, lưu minh chứng và dữ liệu cần giữ, ngừng ghi log hoặc xử lý tài nguyên phụ thuộc, làm rỗng bucket cần xóa rồi Delete stack; kiểm tra `DELETE_COMPLETE` và tài nguyên còn sót.
- Không xóa stack nền Learner Lab hoặc tài nguyên triển khai chính nếu còn cần cho demo.
- Kiểm tra tài nguyên còn hoạt động và chi phí cuối mỗi phiên Lab.
- Lưu ý: EBS và một số tài nguyên khác vẫn có thể phát sinh chi phí khi EC2 đã dừng.

---

## 9. Nhật ký và minh chứng

| Tài liệu / Source code | Đường dẫn |
| :--- | :--- |
| Nhật ký công việc | [WORKLOG.md](docs/WORKLOG.md) |
| Routing và Security Groups | [routing-and-sg.md](docs/routing-and-sg.md) |
| Backend source code | [apps/](apps/) |
| Script kiểm thử | [test_routing.sh](scripts/test_routing.sh) |
| Athena SQL | [queries.sql](athena/queries.sql) |
| Member A IaC | [member-a-stack.yaml](infra/iac/member-a-stack.yaml) |
| Member B IaC | [member-b-stack.yaml](infra/iac/member-b-stack.yaml) |
| Full Stack IaC | [advanced-alb-full-stack.yaml](infra/iac/advanced-alb-full-stack.yaml) |
| Evidence tuần 1 | [week1/](docs/evidence/week1/) |
| Evidence tuần 2 | [week2/](docs/evidence/week2/) |
| Evidence tuần 3 | [week3/](docs/evidence/week3/) |

### Minh chứng nổi bật tuần 3

| Nội dung | Minh chứng |
| :--- | :--- |
| Security Group Chaining | [Security test](docs/evidence/week3/01-security-block-direct.png) |
| S3 Access Logs | [S3 logs](docs/evidence/week3/02-alb-access-logs-s3.png) |
| Athena Canary | [Canary query](docs/evidence/week3/03-athena-canary-query.png) |
| Athena latency | [Latency query](docs/evidence/week3/04-athena-latency-status.png) |
| CloudWatch Dashboard | [Dashboard](docs/evidence/week3/05-cloudwatch-dashboard.png) |
| CloudWatch Alarm | [Alarm](docs/evidence/week3/05b-cloudwatch-alarm.png) |
| Member B IaC | [Stack deployed](docs/evidence/week3/06-iac-stack-deployed.png) |
| Full Stack IaC | [CREATE_COMPLETE](docs/evidence/week3/06b-iac-full-stack-deployed.png) |
| Full Stack routing | [Routing test](docs/evidence/week3/06d-iac-full-stack-routing-test.png) |
| Full Stack access logs | [S3 logs](docs/evidence/week3/06f-iac-full-stack-access-logs.png) |
| Cleanup | [DELETE_COMPLETE](docs/evidence/week3/week3-iac-cleanup-success.png) |

### Minh chứng nổi bật tuần 4

| Nội dung | Minh chứng |
| :--- | :--- |
| Final Routing Test | [Routing test](docs/evidence/week4/01a-routing-test.png) |
| Weighted Canary — 200 Requests | [Canary test](docs/evidence/week4/01b-canary-200-requests.png) |
| Security Group Chaining | [Security Groups](docs/evidence/week4/01c-security-group-chaining.png) |
| Direct Access Blocked | [Security test](docs/evidence/week4/01d-direct-access-blocked.png) |
| CloudFormation CREATE_COMPLETE | [IaC deployment](docs/evidence/week4/02a-iac-create-complete.png) |
| CloudFormation Outputs | [Stack outputs](docs/evidence/week4/02b-iac-outputs.png) |
| AWS Cost Management | [Main account cost](docs/evidence/week4/02c-main-account-cost.png) |
| ECS Target Health | [ECS healthy](docs/evidence/week4/03a-ecs-healthy.png) |
| Lambda Routing | [Lambda routing](docs/evidence/week4/03b-lambda-routing.png) |
| S3 Access Logs | [S3 logs](docs/evidence/week4/03c-s3-access-logs.png) |
| Athena Canary Distribution | [Canary distribution](docs/evidence/week4/04a-athena-canary-distribution.png) |
| Athena AVG/P95 Latency | [Latency analytics](docs/evidence/week4/04b-athena-latency-avg-p95.png) |
| Athena HTTP Status | [HTTP status analytics](docs/evidence/week4/04c-athena-http-status.png) |
| CloudWatch Dashboard | [Dashboard](docs/evidence/week4/05a-cloudwatch-dashboard.png) |
| CloudWatch Alarm | [Alarm](docs/evidence/week4/05b-cloudwatch-alarm.png) |
| CloudFormation DELETE_COMPLETE | [Stack cleanup](docs/evidence/week4/06a-stack-delete-complete.png) |
| Main Account Cleanup | [Main account cleanup](docs/evidence/week4/06b-main-account-cleanup.png) |

Toàn bộ minh chứng tuần 4: [Week 4 Evidence](docs/evidence/week4/).

### Video trình diễn dự án

**Advanced ALB — Phase 1 Final Demonstration**

[Xem video trình diễn trên Google Drive](https://drive.google.com/file/d/1QbXdCLhODUNx944UnEQo1C_8y5Fp5FFR/view?usp=sharing)

Video được quay trước khi dọn dẹp tài nguyên AWS. Bằng chứng cleanup được cung cấp riêng thông qua ảnh chụp AWS Management Console trong thư mục Evidence tuần 4.

---

## 10. Ghi nhận sử dụng AI

Nhóm sử dụng AI để hỗ trợ tham khảo kiến thức, rà soát kiến trúc, xây dựng mẫu cấu hình, viết script kiểm thử, xử lý lỗi và chuẩn hóa tài liệu.

Các thao tác triển khai tài nguyên, tích hợp hệ thống, chạy kiểm thử và thu thập kết quả được thành viên trực tiếp thực hiện trên AWS Learner Lab.
