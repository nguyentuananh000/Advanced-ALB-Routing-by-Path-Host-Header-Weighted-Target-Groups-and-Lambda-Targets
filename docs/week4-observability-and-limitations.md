# Tuần 4 — Phân tích Athena, Rà soát CloudWatch & Giới hạn hệ thống

**Dự án:** Advanced ALB: Layer 7 Routing, Weighted Canary & Lambda Targets  
**Phụ trách:** Thành viên B — Nguyễn Tuấn Anh (24110074)  
**Tài khoản Chính:** `5665-2040-5475` (`us-east-1`) | **Tài khoản nháp B:** `0522-7584-4369` (đã dọn sạch, chi phí tháng: `$0.01`)

---

## 1. Phân tích kết quả truy vấn Amazon Athena (`alb_analytics.alb_logs`)

Dữ liệu được truy vấn trực tiếp trên các file nén `.log.gz` lưu tại `s3://advanced-alb-logs-566520405475/AWSLogs/566520405475/elasticloadbalancing/us-east-1/` thông qua `RegexSerDe` (có nhóm không bắt `(?: .*)?` ở cuối để tương thích các trường mở rộng mới của AWS ALB Access Logs).

### 1.1. Phân phối lưu lượng Canary 90/10 (Query 1)
- Kết quả thống kê từ log thật trên đường dẫn `/app` đạt tỷ lệ xấp xỉ **91% (`tg-ec2-v1`) / 9% (`tg-ec2-v2`)**, khớp sát với cấu hình Weighted Target Group **90/10** và tương đồng với kết quả kiểm thử đầu cuối qua script (`87.5% / 12.5%`).

### 1.2. So sánh độ trễ xử lý giữa 3 nền tảng Compute (Query 2)
- Truy vấn `AVG(target_processing_time)` và `approx_percentile(target_processing_time, 0.95)` cho phép so sánh trực tiếp độ trễ xử lý giữa **EC2 (`instance`)**, **ECS Fargate (`ip`)** và **AWS Lambda (`lambda`)**:
  - **EC2 & ECS Fargate:** Độ trễ ổn định, thấp do container/web server luôn thường trực (warm).
  - **AWS Lambda:** Có thể xuất hiện độ trễ cao hơn ở các request đầu tiên (cold start) và thấp ổn định ở các request kế tiếp (warm invocation).

### 1.3. Phân bố mã trạng thái HTTP (Query 3 — `Data scanned: 1007.03 KB`, `04-athena-final-analysis.png`)
| `elb_status_code` | `target_status_code` | Số lượng request | Giải thích kỹ thuật |
| :---: | :---: | ---: | :--- |
| **404** | `404` | **5,148** | Lưu lượng rà quét tự động (bot/scanner) từ Internet gọi vào DNS công khai của ALB và bị chặn đúng thiết kế bởi Default Rule trả `404` + các request test `/unknown`. |
| **503** | `-` | **2,769** | Phát sinh trong khoảng thời gian ALB đang mở nhưng backend EC2/ECS đang khởi động hoặc đã tắt (`0 healthy targets`). |
| **200** | `200` | **548** | Các request kiểm thử hợp lệ đi qua đủ 6 Listener Rules (Host, Header, Query, Path và Canary `/app`). |
| **400** | `-` | **201** | Request sai định dạng HTTP từ lưu lượng quét tự động bên ngoài. |
| **502** | `-` | **61** | Lỗi kết nối/khởi tạo ngắn hạn tới backend trong quá trình triển khai/cấu hình. |
| **460 / 501 / 504** | `-` / `501` | **4** | Client đóng kết nối sớm (`460`), method không hỗ trợ (`501`) và timeout (`504`) ở mức rất nhỏ. |

> **Nhận xét:** Phân tích log thật bằng Athena giúp tách bạch rõ traffic kiểm thử hợp lệ (`200 OK`) với nhiễu từ Internet (`404`/`400`) và các lỗi `503` xảy ra lúc dừng backend giữa các phiên Lab.

---

## 2. Rà soát CloudWatch Monitoring & Bảo mật Logging

- **S3 Access Logs:** Hai bucket `advanced-alb-logs-566520405475` và `advanced-alb-athena-566520405475` đều bật **`Block all public access`**. ALB ghi log qua mạng nội bộ AWS bằng Bucket Policy cấp riêng quyền `s3:PutObject` cho ELB service account `us-east-1` (`127311923021`). Tên các file `.log.gz` ghi nhận 2 IP node khác nhau xác nhận ALB hoạt động **Multi-AZ**.
- **CloudWatch Dashboard (`Advanced-ALB-Dashboard`):** Theo dõi đủ 4 nhóm chỉ số (`RequestCount`, `TargetResponseTime`, `HealthyHostCount` theo từng Target Group, `HTTPCode_ELB_4XX_Count` & `HTTPCode_ELB_5XX_Count`) trong khung thời gian `1w` (`05-cloudwatch-final-review.png`).
- **CloudWatch Alarm (`alb-high-5xx-alarm`):** Ngưỡng `HTTPCode_ELB_5XX_Count >= 5` trong 1 phút, cấu hình `TreatMissingData = notBreaching`, duy trì trạng thái `OK` khi hệ thống hoạt động ổn định.

---

## 3. Đánh giá giới hạn hệ thống (Phase 1)

1. **Trạng thái `Unavailable` trên `tg-lambda`:** Nhóm chủ động tắt Health Check cho Target Group Lambda nhằm tránh ALB tự động invoke hàm mỗi 30 giây gây lãng phí lượt gọi; thực tế Lambda vẫn phục vụ traffic `200 OK` bình thường.
2. **Trạng thái Alarm & Metric thưa trên CloudWatch:** Khi các backend không phát sinh lỗi Target 5XX, metric `HTTPCode_Target_5XX_Count` không được sinh ra trên CloudWatch nên nhóm giám sát qua `HTTPCode_ELB_5XX_Count`; Alarm ở trạng thái `OK` khi không có kịch bản bơm lỗi 5XX có chủ đích.
3. **Chưa cấu hình HTTPS/TLS (Port 443):** Do không mua tên miền công khai và không cấp chứng chỉ ACM trong phạm vi Lab, hệ thống kiểm thử Host-based routing qua HTTP Header `Host: ecs.lab.local` trên cổng 80.
4. **Ràng buộc môi trường AWS Learner Lab:**
   - Bắt buộc dùng chung `LabRole` / `LabInstanceProfile` thay vì thiết kế IAM Role riêng theo nguyên tắc quyền tối thiểu (Least Privilege).
   - Triển khai EC2/ECS trong Public Subnets kết hợp **Security Group Chaining** thay vì Private Subnets + NAT Gateway để tiết kiệm chi phí (~$32/tháng).
   - Phiên Lab giới hạn 4 giờ nên cần tái triển khai bằng CloudFormation IaC và dọn sạch tài nguyên sau mỗi phiên.
