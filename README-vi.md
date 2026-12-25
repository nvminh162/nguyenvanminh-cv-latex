<div align="center">

# 📄 Modular LaTeX CV

**Hệ thống CV LaTeX có cấu trúc module, hỗ trợ tạo nhiều phiên bản CV cho từng vị trí ứng tuyển.**
Viết một lần, tuỳ chỉnh cho mọi công việc — tất cả trong một repository duy nhất.

[![LaTeX](https://img.shields.io/badge/LaTeX-pdflatex-008080?style=for-the-badge&logo=latex&logoColor=white)](https://www.latex-project.org)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

[English](README.md)

</div>

---

## Mục Lục

- [Tại Sao Dùng Template Này](#tại-sao-dùng-template-này)
- [Cấu Trúc Thư Mục](#cấu-trúc-thư-mục)
- [Cách Hoạt Động](#cách-hoạt-động)
- [Bắt Đầu](#bắt-đầu)
- [Tạo CV Cho Vị Trí Cụ Thể](#tạo-cv-cho-vị-trí-cụ-thể)
- [Sử Dụng Trên Overleaf](#sử-dụng-trên-overleaf)
- [Tác Giả](#tác-giả)
- [Giấy Phép](#giấy-phép)

---

## Tại Sao Dùng Template Này

| Vấn đề | Giải pháp |
|---|---|
| Copy nguyên file `.tex` cho mỗi lần ứng tuyển | Thư mục `base/` dùng chung — sửa một lần, áp dụng mọi nơi |
| Quên cập nhật nội dung trên nhiều bản CV | Các role import trực tiếp từ `base/`, thay đổi tự động lan truyền |
| Thư mục lộn xộn với nhiều file PDF rời rạc | Mỗi vị trí có thư mục riêng trong `position/` |

---

## Cấu Trúc Thư Mục

```text
nguyenvanminh-cv-latex/
├── build.ps1
├── public/
├── base/                          # Nội dung CV chung (nguồn dữ liệu duy nhất)
│   ├── main.tex                   # File entry point chính
│   ├── preamble.tex               # Packages, page geometry, fonts
│   ├── commands.tex               # Các lệnh & môi trường LaTeX tuỳ chỉnh
│   └── sections/
│       ├── header.tex             # Tên, chức danh, thông tin liên hệ
│       ├── summary.tex            # Tóm tắt chuyên môn
│       ├── education.tex          # Học vấn
│       ├── skills.tex             # Kỹ năng kỹ thuật
│       ├── projects.tex           # Dự án nổi bật
│       ├── experience.tex         # Kinh nghiệm làm việc
│       └── awards.tex             # Giải thưởng & chứng chỉ
│
├── position/                      # Các phiên bản CV theo vị trí
│   └── company-position-role/
│       └── main.tex               # Mẫu import nội dung CV gốc
│
├── project/                       # Mã nguồn tham khảo cục bộ, Git bỏ qua
│
├── README.md                      # Tài liệu tiếng Anh
├── README-vi.md                   # Tài liệu tiếng Việt
└── LICENSE
```

### Thư Mục Chính

| Thư mục | Mục đích |
|---|---|
| `base/` | CV gốc — toàn bộ nội dung dùng chung nằm ở đây. Build trực tiếp để có PDF tổng quát. |
| `position/company-position-role/` | Mẫu để sao chép cho mỗi hồ sơ ứng tuyển. |
| `project/` | Các repository cục bộ dùng để tham khảo khi tuỳ chỉnh CV. |

---

## Cách Hoạt Động

Mẫu import preamble, các lệnh và các section từ `base/` theo đúng thứ tự trong `base/main.tex`. Mỗi hồ sơ có thể tuỳ chỉnh từng section trong thư mục riêng.

---

## Bắt Đầu

### Yêu Cầu

- **TeX distribution** — [MiKTeX](https://miktex.org) (Windows) hoặc [TeX Live](https://tug.org/texlive/) (đa nền tảng)
- **pdflatex** — đã bao gồm trong cả hai distribution trên

### Build CV Gốc

```powershell
pwsh -File ./build.ps1
```

Kết quả: [public/NguyenVanMinh_FullStack_CV.pdf](public/NguyenVanMinh_FullStack_CV.pdf) · [Build requirements and automatic updates](README.md#build-the-base-cv)

### Build Mẫu CV Theo Vị Trí

```powershell
cd position/company-position-role
pdflatex main.tex
```

PDF được lưu tại `position/company-position-role/main.pdf`.

---

## Tạo CV Cho Vị Trí Cụ Thể

1. Sao chép thư mục mẫu và đặt tên thư mục mới theo dạng `<công-ty>-<vị-trí>-<vai-trò>`. Dùng chữ thường và dấu gạch nối.

    ```powershell
    Copy-Item -Recurse position/company-position-role position/acme-backend-developer-intern
    ```

2. Sao chép các section cần tuỳ chỉnh từ `base/sections/` vào thư mục `sections/` của bản mới. Ví dụ, sao chép `header.tex` để đổi chức danh.
3. Trong `main.tex` của bản mới, đổi đường dẫn import của từng section đã chỉnh sang file cục bộ, chẳng hạn `\input{sections/header}`. Các section còn lại tiếp tục lấy từ `base/`.
4. Chạy `pdflatex main.tex` từ thư mục mới.

---

## Sử Dụng Trên Overleaf

1. Upload file ZIP chứa hai thư mục mã nguồn LaTeX `base/` và `position/`.
2. Đặt main document là `base/main.tex` hoặc `position/<công-ty>-<vị-trí>-<vai-trò>/main.tex` tuỳ mục đích.
3. Recompile.

> **Lưu ý:** Không compile trực tiếp các file section riêng lẻ (VD: `sections/projects.tex`) — chúng là các fragment, không phải document độc lập.

---

## Tác Giả

<div align="center">

| Thông tin | Giá trị |
|---|---|
| **Họ tên** | Nguyễn Văn Minh |
| **GitHub** | [@nvminh162](https://github.com/nvminh162) |
| **Website** | [nvminh162.id.vn](https://nvminh162.id.vn) |
| **Email** | [nvminh162@gmail.com](mailto:nvminh162@gmail.com) |

</div>

---

## Giấy Phép

Dự án được cấp phép theo **MIT License** — xem file [LICENSE](LICENSE) để biết chi tiết.

---

<div align="center">

**Được xây dựng với ❤️ và LaTeX**

</div>
