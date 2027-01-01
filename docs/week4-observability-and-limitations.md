# Tuần 4 — Phân tích Athena, CloudWatch & Giới hạn hệ thống

**Dự án:** Advanced ALB: Layer 7 Routing, Weighted Canary & Lambda Targets  
**Phụ trách chính:** Nguyễn Tuấn Anh (24110074)  
**Region:** us-east-1

---

## 1. Phân tích kết quả Amazon Athena

Dữ liệu ALB Access Logs được lưu dưới dạng file `.log.gz` trên Amazon S3 và truy vấn bằng Amazon Athena thông qua RegexSerDe.

### 1.1. Phân phối lưu lượng Canary 90/10

Weighted Target Groups được cấu hình với tỷ lệ:

- EC2 V1: 90%.
- EC2 V2: 10%.

Kết quả kiểm thử tuần 2 với 200 request:

- EC2 V1: 175 request (87.5%).
- EC2 V2: 25 request (12.5%).

Kết quả kiểm thử Full Stack IaC tuần 3:

- EC2 V1: 178 request (89%).
- EC2 V2: 22 request (11%).
- Errors: 0.

Kết quả phân tích Athena trước đó ghi nhận tỷ lệ xấp xỉ 91/9.

Các kết quả trên phù hợp với cơ chế phân phối theo trọng số. Tỷ lệ thực tế không nhất thiết bằng chính xác 90/10 do số lượng request hữu hạn.

Kết quả kiểm thử và truy vấn mới của tuần 4 sẽ được bổ sung sau khi tái triển khai hệ thống.

### 1.2. Phân tích độ trễ

Sử dụng các hàm:

- AVG(target_processing_time).
- approx_percentile(target_processing_time, 0.95).

Các truy vấn cho phép so sánh thời gian xử lý của EC2, ECS Fargate và AWS Lambda theo đơn vị milliseconds.

EC2 và ECS thường có ứng dụng chạy thường trực. Lambda có thể phát sinh độ trễ cold start ở một số lần gọi.

Cần dựa trên số liệu thực nghiệm để kết luận về hiệu năng của từng backend.

### 1.3. Phân bố mã trạng thái HTTP

Kết quả truy vấn được ghi nhận trong ảnh `04-athena-final-analysis.png`:

| ELB Status | Target Status | Requests | Ý nghĩa |
|---|---|---:|---|
| 404 | 404 | 5148 | Backend không tìm thấy tài nguyên được yêu cầu |
| 503 | - | 2769 | ALB không thể phục vụ request, có thể do thiếu target khả dụng |
| 200 | 200 | 548 | Request được xử lý thành công |
| 400 | - | 201 | Request không hợp lệ |
| 502 | - | 61 | Lỗi phản hồi hoặc kết nối với backend |
| 460/501/504 | -/501 | 4 | Các lỗi kết nối, phương thức hoặc timeout |

Default Listener Rule của Full Stack CloudFormation chuyển request về EC2 V1, không phải Fixed Response 404.

Mã 404 có thể được trả về bởi backend khi đường dẫn không tồn tại. Không thể khẳng định toàn bộ request 404 là bot hoặc scanner nếu chưa phân tích thêm client IP, User-Agent và URL.

Các nguyên nhân cụ thể của lỗi 5XX cần được đối chiếu với thời gian triển khai, trạng thái target và Access Logs.

---

## 2. CloudWatch Monitoring và S3 Logging

### 2.1. Amazon S3

- Lưu ALB Access Logs trong bucket dành riêng cho logging.
- Sử dụng bucket riêng để lưu kết quả truy vấn Athena.
- Bật Block Public Access.
- Bucket Policy chỉ cấp quyền ghi log cần thiết cho dịch vụ ELB.
- Kiểm tra log được ghi đúng prefix AWSLogs của tài khoản triển khai.

### 2.2. CloudWatch Dashboard

Theo dõi các nhóm chỉ số:

- RequestCount.
- TargetResponseTime.
- HealthyHostCount.
- HTTPCode_ELB_4XX_Count.
- HTTPCode_ELB_5XX_Count.

### 2.3. CloudWatch Alarm

Cấu hình cảnh báo:

- Metric: HTTPCode_ELB_5XX_Count.
- Threshold: >= 5.
- Period: 60 seconds.
- Evaluation Periods: 1.
- TreatMissingData: notBreaching.

Trạng thái OK cho biết điều kiện kích hoạt cảnh báo hiện không được đáp ứng.

Do cấu hình notBreaching, Alarm cũng có thể ở trạng thái OK khi không có dữ liệu. Vì vậy, trạng thái OK không đủ để khẳng định toàn bộ hệ thống không có lỗi.

---

## 3. Giới hạn hệ thống Phase 1

### 3.1. Lambda Target Group

Lambda Target Group có thể hiển thị Unavailable khi Health Check bị tắt.

Trạng thái này không đồng nghĩa Lambda bị lỗi. Khả năng hoạt động được kiểm chứng bằng request thực tế qua ALB và kết quả HTTP 200.

### 3.2. Giám sát lỗi

Phase 1 sử dụng HTTPCode_ELB_5XX_Count để theo dõi lỗi phát sinh từ ALB.

Chỉ số này không bao gồm toàn bộ lỗi 5XX do backend trả về. Cần bổ sung HTTPCode_Target_5XX_Count trong các giai đoạn tiếp theo.

### 3.3. HTTPS và tên miền

Hệ thống sử dụng HTTP Port 80 trong phạm vi AWS Learner Lab.

Host-based Routing được kiểm thử bằng HTTP Host Header mà không cần đăng ký tên miền thực tế.

HTTPS, ACM Certificate và Route 53 là các hướng mở rộng khi triển khai production.

### 3.4. AWS Learner Lab

- Sử dụng LabRole và LabInstanceProfile có sẵn.
- Giới hạn quyền tạo và quản lý một số tài nguyên IAM.
- Sử dụng Public Subnets kết hợp Security Group Chaining.
- Không sử dụng NAT Gateway nhằm giảm chi phí.
- Sử dụng CloudFormation để hỗ trợ tái triển khai và cleanup.

---

## 4. Định hướng Phase 2 — Automated Canary & Rollback

- Bổ sung CloudWatch Metrics cho lỗi ALB và lỗi backend.
- Theo dõi Error Rate, RequestCount và TargetResponseTime.
- Sử dụng CloudWatch Alarm kết hợp AWS Lambda để điều chỉnh trọng số Target Groups.
- Khi phiên bản V2 vượt ngưỡng lỗi, thực hiện rollback về V1.
- Tăng dần trọng số V2 từ 10% lên 25%, 50% và 100% khi đáp ứng điều kiện an toàn.
- Thiết lập số lượng request tối thiểu và thời gian quan sát trước mỗi lần thay đổi trọng số.

Các chức năng trên là định hướng mở rộng, chưa được triển khai trong Phase 1.

---

## 5. Định hướng Phase 3 — A/B Testing & Advanced Analytics

- Phân chia người dùng thành các nhóm thử nghiệm A/B.
- Duy trì tính nhất quán của nhóm người dùng trong quá trình thử nghiệm.
- Phân tích Error Rate, Latency và các chỉ số nghiệp vụ bằng Athena.
- Đánh giá kết quả bằng phương pháp thống kê.
- Tự động lựa chọn phiên bản phù hợp dựa trên tiêu chí hiệu năng và độ ổn định.
- Hoàn thiện HTTPS, IAM Least Privilege và bảo mật production.

Các chức năng trên là định hướng nghiên cứu tiếp theo.

---

## 6. Kết luận

Phase 1 đã xây dựng nền tảng tích hợp EC2, ECS Fargate và AWS Lambda thông qua Application Load Balancer.

Hệ thống hỗ trợ định tuyến Layer 7, Weighted Canary, Access Logging, Monitoring và Infrastructure as Code.

Đây là nền tảng để tiếp tục nghiên cứu Automated Canary Deployment, Auto Rollback và A/B Testing trong các giai đoạn tiếp theo.
