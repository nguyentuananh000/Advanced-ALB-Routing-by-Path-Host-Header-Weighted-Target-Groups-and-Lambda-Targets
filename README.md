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
bash scripts/test_routing.sh <ALB-DNS>
```

Script thực hiện kiểm thử các loại Routing và gửi 200 request vào `/app` để thống kê tỷ lệ phân phối giữa EC2 V1 và V2.

---

## 6. Kết quả triển khai tuần 2

Ngày kiểm thử: 18/12/2026.

### 6.1. Trạng thái hệ thống

| Thành phần | Kết quả |
| :--- | :--- |
| EC2 V1 | Running, Healthy |
| EC2 V2 | Running, Healthy |
| ECS Fargate | Active, 1/1 Task Running, Healthy |
| AWS Lambda | Executing Successfully, Healthy |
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

- [ ] Bật ALB Access Logs.
- [ ] Kiểm tra Access Logs được lưu vào Amazon S3.
- [ ] Tạo bảng và truy vấn bằng Amazon Athena.
- [ ] Rà soát Security Groups.
- [ ] Cấu hình CloudWatch Dashboard và Alarm.
- [ ] Đóng gói hạ tầng bằng IaC.

### Tuần 4 — Final Testing & Reporting

- [ ] Kiểm thử End-to-End.
- [ ] Tối ưu hệ thống và đánh giá chi phí.
- [ ] Hoàn thiện tài liệu và báo cáo.
- [ ] Quay video demo (không quá 10 phút).
- [ ] Dọn dẹp tài nguyên AWS.

---

## 8. Quản lý chi phí AWS

- Stop hoặc Terminate EC2 khi không còn sử dụng.
- Giảm ECS Service về 0 task hoặc xóa Service.
- Xóa ALB khi không cần tiếp tục kiểm thử.
- Kiểm tra tài nguyên còn hoạt động và chi phí cuối mỗi phiên Lab.
- Lưu ý: EBS và một số tài nguyên khác vẫn có thể phát sinh chi phí khi EC2 đã dừng.

---

## 9. Nhật ký và minh chứng

- Nhật ký công việc: [WORKLOG.md](WORKLOG.md).
- Source code EC2, ECS và Lambda: thư mục `apps/`.
- Script kiểm thử: `scripts/test_routing.sh`.
- Truy vấn Athena: `athena/queries.sql`.
- Ảnh minh chứng triển khai: thư mục Evidence của dự án.

---

## 10. Ghi nhận sử dụng AI

Nhóm sử dụng AI để hỗ trợ tham khảo kiến thức, rà soát kiến trúc, xây dựng mẫu cấu hình, viết script kiểm thử, xử lý lỗi và chuẩn hóa tài liệu.

Các thao tác triển khai tài nguyên, tích hợp hệ thống, chạy kiểm thử và thu thập kết quả được thành viên trực tiếp thực hiện trên AWS Learner Lab.