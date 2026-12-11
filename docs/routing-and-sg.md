# TUẦN 1 – Bảng Listener Rules và ma trận Security Groups

**Dự án:** Advanced-ALB  
**Phụ trách:** Thành viên A – Nguyễn Công Thành (24110131)  
**Region:** `us-east-1`  
**Trạng thái:** Thiết kế Listener Rules; Security Groups đã khởi tạo theo báo cáo tuần 1.

## 1. Thiết kế Listener Rules

- ALB: `advanced-alb`
- Listener: HTTP, port 80.
- Availability Zones: `us-east-1a`, `us-east-1b`.

### 1.1. Danh sách Target Groups

| Tên Target Group | Target Type | Cổng | Vai trò |
| --- | --- | --- | --- |
| tg-ec2-v1 | Instance | 80 | Phiên bản ổn định (V1) |
| tg-ec2-v2 | Instance | 80 | Phiên bản thử nghiệm (V2) |
| tg-ecs | IP | 80 | Ứng dụng ECS Fargate |
| tg-lambda | Lambda | — | Ứng dụng Serverless |

### 1.2. Bảng Listener Rules

| Priority | Điều kiện | Giá trị | Hành động / Target Group |
| --- | --- | --- | --- |
| 10 | HTTP Header | X-Canary: True | tg-ec2-v2 |
| 20 | Host | ecs.lab.local | tg-ecs |
| 30 | Query String | backend=lambda | tg-lambda |
| 40 | Path | `/lambda*` | tg-lambda |
| 50 | Path | `/ecs*` | tg-ecs |
| 60 | Path | `/app*` | tg-ec2-v1 (90%) + tg-ec2-v2 (10%) |
| Default | Không khớp các Rule trên | — | Fixed Response – HTTP 404 |

ALB kiểm tra Rule theo Priority tăng dần và thực hiện Rule đầu tiên khớp điều kiện. Header, Host và Query được ưu tiên trước Path. Tỷ lệ 90/10 chỉ áp dụng cho Rule 60; Default Rule trả HTTP 404.

### 1.3. Kịch bản kiểm thử dự kiến

| Testcase | Request / Điều kiện | Kết quả mong đợi |
| --- | --- | --- |
| TC01 | Header X-Canary: True | EC2 V2 |
| TC02 | Host ecs.lab.local | ECS |
| TC03 | /?backend=lambda | Lambda |
| TC04 | /lambda | Lambda |
| TC05 | /ecs | ECS |
| TC06 | 1.000 request đến /app | Tỷ lệ xấp xỉ 90/10 |
| TC07 | /unknown | HTTP 404 |

Khi kiểm thử từng Rule, request không được chứa điều kiện của Rule có mức ưu tiên cao hơn. Đây là kết quả mong đợi, chưa phải kết quả kiểm thử thực tế.

## 2. Ma trận Security Groups

### 2.1. Inbound Rules

| Security Group | Type | Protocol | Port | Source |
| --- | --- | --- | --- | --- |
| alb-sg | HTTP | TCP | 80 | 0.0.0.0/0 |
| ec2-sg | HTTP | TCP | 80 | alb-sg |
| ecs-sg | HTTP | TCP | 80 | alb-sg |

### 2.2. Outbound Rules

| Security Group | Type | Protocol | Port | Destination |
| --- | --- | --- | --- | --- |
| alb-sg | HTTP | TCP | 80 | ec2-sg |
| alb-sg | HTTP | TCP | 80 | ecs-sg |
| ec2-sg | All traffic | All | All | 0.0.0.0/0 |
| ecs-sg | All traffic | All | All | 0.0.0.0/0 |

### 2.3. SG Chaining

```mermaid
flowchart TD
    A[Client / Internet] -->|HTTP 80| B[alb-sg]
    B -->|TCP 80| C[ec2-sg: EC2 V1/V2]
    B -->|TCP 80| D[ecs-sg: ECS Fargate]
```

- `alb-sg` tiếp nhận HTTP từ Internet.
- `ec2-sg` và `ecs-sg` chỉ nhận lưu lượng ứng dụng từ `alb-sg`.
- EC2 và ECS được phép kết nối ra ngoài để cài đặt thư viện, tải container image và vận hành ứng dụng.
- Lambda không cần Security Group riêng trong thiết kế này; quyền gọi Lambda từ ALB được kiểm soát qua Resource-based Policy.

## 3. Tagging

| Tag Key | Tag Value |
| --- | --- |
| Project | Advanced-ALB |
| Owner | Nguyen Cong Thanh |

Áp dụng cho ba Security Groups do thành viên A phụ trách.

## 4. Nguồn đối chiếu

Báo cáo tiến độ tuần 1, Chương 2 (mục 2.1–2.3) và Chương 3 (mục 3.3).
