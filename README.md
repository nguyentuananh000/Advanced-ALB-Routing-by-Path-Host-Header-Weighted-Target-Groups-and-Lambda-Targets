# Advanced ALB: Routing by Path/Host/Header, Weighted Target Groups, and Lambda Targets

> **Môn học:** Cloud Computing (Đợt 2 - HK1 2026–2027)  
> **Nhóm chuyên đề:** Networking & Compute  
> **Giảng viên hướng dẫn (GVHD):** Huỳnh Xuân Phụng  

## 1. Thông tin nhóm
| Thành viên | MSSV | Vai trò chính |
| :--- | :--- | :--- |
| `Nguyễn Công Thành` | `24110131` | Mạng (VPC/SG), ALB Listener Rules, EC2 Canary (v1/v2), Script test |
| `Nguyễn Tuấn Anh` | `24110074` | ECS Fargate, AWS Lambda, S3 Access Logs, Athena SQL, CloudWatch, Sơ đồ kiến trúc |

---

## 2. Mục tiêu dự án (Phase 1)
Khai thác khả năng định tuyến Layer 7 của **AWS Application Load Balancer (ALB)** để phục vụ đồng thời nhiều ứng dụng và triển khai Canary Deployment:
- **1 ALB duy nhất** phục vụ tối thiểu **3 ứng dụng** trên 3 nền tảng compute khác nhau: **EC2**, **ECS (Fargate)** và **AWS Lambda**.
- Cấu hình đầy đủ **4 loại Listener Rules**: **Host**, **Header**, **Query string** và **Path** *(test Host-based routing qua HTTP `Host` header, không cần mua domain thật)*.
- Triển khai **Canary Deployment** sử dụng **Weighted Target Group (90% / 10%)**.
- Bật **ALB Access Logs** lưu về **Amazon S3** và phân tích log truy cập bằng **Amazon Athena**.
- Giám sát hệ thống bằng **Amazon CloudWatch** và đóng gói hạ tầng bằng **IaC**.

*(Định hướng mở rộng Phase 2–3: tự động điều chỉnh trọng số canary dựa trên error metric, A/B testing và đánh giá thống kê rollback).*

---

## 3. Kiến trúc hệ thống

![Architecture Diagram](docs/architecture.png)

### 3.1. Các ứng dụng Backend & Target Groups
| Target Group | Target Type | Compute | Vai trò |
| :--- | :--- | :--- | :--- |
| `tg-ec2-v1` | `instance` | EC2 `t3.micro` (`us-east-1a`) | Ứng dụng EC2 bản ổn định (**v1 — 90%**) |
| `tg-ec2-v2` | `instance` | EC2 `t3.micro` (`us-east-1b`) | Ứng dụng EC2 bản thử nghiệm (**v2 Canary — 10%**) |
| `tg-ecs` | `ip` | ECS Fargate (`0.25 vCPU`, `0.5 GB`) | Ứng dụng container hóa, dùng `LabRole` |
| `tg-lambda` | `lambda` | AWS Lambda (Python 3.12) | Ứng dụng Serverless trả JSON chuẩn ALB, dùng `LabRole` |

### 3.2. Thiết kế ALB Listener Rules (HTTP Port 80)
| Priority | Loại Rule | Điều kiện | Đích (Target Group) | Cách kiểm thử (`curl`) |
| :---: | :--- | :--- | :--- | :--- |
| **10** | **Host** | `Host = ecs.lab.local` | `tg-ecs` (100%) | `curl -H "Host: ecs.lab.local" http://<ALB-DNS>/` |
| **20** | **Header** | `X-Canary = true` | `tg-ec2-v2` (100%) | `curl -H "X-Canary: true" http://<ALB-DNS>/` |
| **30** | **Query** | `backend=lambda` | `tg-lambda` (100%) | `curl "http://<ALB-DNS>/?backend=lambda"` |
| **40** | **Path** | `/ecs*` | `tg-ecs` (100%) | `curl http://<ALB-DNS>/ecs` |
| **50** | **Path** | `/lambda*` | `tg-lambda` (100%) | `curl http://<ALB-DNS>/lambda` |
| **60** | **Path + Weighted** | `/app*` | **90%** `tg-ec2-v1` / **10%** `tg-ec2-v2` | Chạy vòng lặp 100–200 request vào `/app` |
| **Default** | Default | Các request còn lại | Fixed response `200 OK` | `curl http://<ALB-DNS>/` |

### 3.3. Bảo mật mạng (Security Group Chaining)
- `alb-sg`: Mở `TCP 80` từ `0.0.0.0/0`.
- `ec2-sg` & `ecs-sg`: Chỉ mở `TCP 80` **từ nguồn `alb-sg`** (chặn truy cập trực tiếp từ Internet).

---

## 4. Ràng buộc AWS Learner Lab
- **Region:** `us-east-1`
- **IAM:** Chỉ sử dụng `LabRole` và `LabInstanceProfile` (không tạo IAM User/Role mới).
- **Compute & Storage:** EC2 `t3.micro` (trong giới hạn `nano`–`large`), EBS ≤ 100 GB.
- **Tagging:** Mọi tài nguyên đều gắn tag `Project=Advanced-ALB` và `Owner=<Tên SV>`.
- **Quản lý chi phí:** Dừng/xóa các tài nguyên tốn phí (ALB, ECS, EC2) sau mỗi phiên làm việc và tổng hợp chi phí cuối đợt.

---

## 5. Cấu trúc thư mục

```text
.
├── README.md
├── docs/
│   ├── architecture.drawio           # File gốc sơ đồ kiến trúc (Draw.io)
│   ├── architecture.png              # Ảnh sơ đồ kiến trúc
│   ├── evidence/                     # Ảnh chụp AWS Console/CLI (Account ID, Region, thời gian)
│   │   └── week1/
│   └── report/                       # Báo cáo tổng hợp cuối kỳ
├── infra/
│   └── policies/
│       └── s3-alb-logs-policy.json   # S3 Bucket Policy cho phép ELB (127311923021) ghi Access Logs
├── apps/                             # (Tuần 2) Mã nguồn EC2, ECS, Lambda
├── athena/                           # (Tuần 3) Câu truy vấn SQL phân tích ALB Access Logs
└── scripts/                          # (Tuần 2) Script kiểm thử routing & đo tỷ lệ 90/10
```

---

## 6. Kế hoạch thực hiện (4 tuần)
- **Tuần 1:** Nghiên cứu dịch vụ, thiết kế kiến trúc, vẽ sơ đồ, dựng nền tảng (VPC/Subnets, `LabRole`, 2 S3 Buckets + Bucket Policy, 3 Security Groups) và gắn Tags.
- **Tuần 2:** Triển khai 3 ứng dụng (EC2 v1/v2, ECS Fargate, Lambda), dựng ALB + các Listener Rules + Weighted 90/10 và kiểm thử từng thành phần.
- **Tuần 3:** Bật ALB Access Logs → S3 → truy vấn Athena, siết bảo mật Security Groups, cấu hình CloudWatch Dashboard/Alarm và đóng gói IaC.
- **Tuần 4:** Kiểm thử tổng thể End-to-End, tối ưu & báo cáo chi phí, dọn dẹp tài nguyên, hoàn thiện báo cáo và quay video demo (≤ 10 phút).

---

## 7. Ghi nhận sử dụng AI
- Nhóm có sử dụng AI để hỗ trợ tham khảo kiến thức, rà soát thiết kế kiến trúc, soạn mẫu cấu hình/policy và debug lỗi.
- Toàn bộ tài nguyên đều được nhóm tự triển khai, kiểm thử thực tế trên **AWS Learner Lab** và cả hai thành viên đều nắm rõ để giải thích khi vấn đáp.
