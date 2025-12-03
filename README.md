4-bit ALU on Quartus (Add, Sub, NAND, OR, XOR)

🧩 Giới thiệu

Dự án này hiện thực một ALU 4-bit bao gồm năm phép toán:

ADD (cộng)

SUB (trừ – theo bù 2)

NAND

OR

XOR

ALU được thiết kế bằng Block Diagram File (.bdf) trong Quartus, theo hướng module hóa, giúp dễ debug, dễ mở rộng và có khả năng tái sử dụng từng khối.

⚙️ Kiến trúc tổng quan
🔹 1. Tín hiệu điều khiển ALUControl

ALU chọn phép toán thông qua bus điều khiển:

| ALUControl | Phép toán |
| ---------- | --------- |
| 000        | ADD       |
| 001        | SUB       |
| 010        | NAND      |
| 011        | OR        |
| 100        | XOR       |

Tín hiệu này được đưa vào bộ multiplexer để chọn một trong năm đầu ra tương ứng.

🔹 2. Cộng 4-bit sử dụng Carry Look-Ahead Adder (CLA)

Để tối ưu tốc độ, bộ cộng sử dụng Carry Look-Ahead (CLA) thay vì ripple-carry.

Khối CLA được thiết kế tách biệt:

Tính tín hiệu Generate (G) và Propagate (P)

Tạo các bit carry C1, C2, C3, C4 bằng logic CLA

Xuất ra tổng 4-bit và Carry Out

Nhờ đó, phép cộng trong ALU chạy nhanh và chính xác, có thể mở rộng lên 8 hoặc 16 bit nếu cần.

🔹 3. Phép trừ bằng cơ chế 2's Complement

Phép trừ A – B được quy đổi thành:

            A+(NOT B)+1

Để hiện thực điều này, module thực hiện như sau:

Dùng 4 cổng XOR để tạo 

            B′= B⊕Sub

Sub = 1 → B bị đảo bit (NOT B)

Sub = 0 → B giữ nguyên

Bit carry-in đầu tiên của CLA = Sub

Sub = 1 → cộng thêm 1

Sub = 0 → cộng bình thường

→ Nhờ vậy, bộ cộng duy nhất trong ALU xử lý cả ADD và SUB.

🔹 4. Các phép toán logic

Các phép toán này đều được hiện thực bằng cổng cơ bản:

NAND → dùng cổng NAND

OR → cổng OR

XOR → cổng XOR

Chúng được đưa vào multiplexer để tạo ALU unified output.

🧱 Cấu trúc phân tầng (Modular Design)

ALU được chia thành các khối nhỏ:

CLA_adder.bdf – Carry Look-Ahead Adder

conditional_inverter.bdf – Cụm XOR dùng để đảo B khi trừ

nand4bit.bdf

or4bit.bdf

xor4bit.bdf

Selector.bdf – Bộ chọn kết quả theo ALUControl

alu4bit.bdf – File top-level ghép tất cả module

Mô hình này giúp:

Dễ debug từng phần

Có thể thay CLA bằng Ripple-Carry nếu muốn

Có thể tái sử dụng trong CPU tự thiết kế

Tăng khả năng mở rộng nhiều bit

🧪 Mô phỏng

File Waveform.vwf kèm theo cho phép kiểm chứng:

ADD với carry

SUB với số âm theo bù 2

Logic NAND, OR, XOR đúng với bảng chân trị

Chuyển đổi ALUControl hợp lệ

Hoạt động của CLA và đường đi carry

Hình Ảnh

![Schematic Top Module](./images/SchematicTopModule.png)
![Schematic CLA Adder](./images/SchematicCLAadder.png)
![Schematic CLA Logic](./images/SchematicCLALogic.png)
![Waveform](./images/Waveform.png)

📌 Kết luận

Dự án thể hiện:

Thiết kế ALU theo phong cách CPU thực

Ứng dụng Carry Look-Ahead để tăng tốc

Triển khai phép trừ bằng bù 2

Kiến trúc module hóa sạch, dễ mở rộng

ALU có thể dễ dàng mở rộng thành:

ALU 8-bit

ALU có thêm AND, NOR, SLT, XOR, XNOR

ALU dùng trong CPU RISC-V mini