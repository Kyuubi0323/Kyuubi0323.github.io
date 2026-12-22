---
title: Bộ lọc FIR
date: 2026-11-16 09:00:00 +0700
categories: [TIL]
tags: [sharing]
comments: false
math: true
---

---

<h3 id="classification" style="font-weight: bold;">Phân loại bộ lọc theo đặc tính tần</h3>

- **Low-pass (LPF):** cho tần số thấp đi qua, triệt tiêu tần số cao.
- **High-pass (HPF):** cho tần số cao đi qua, triệt tiêu tần số thấp.
- **Band-pass (BPF):** chỉ cho một dải tần xác định đi qua.
- **Band-stop (BSF):** triệt một dải tần xác định (ví dụ lọc nhiễu lưới 50 Hz).

FIR làm được cả bốn loại. Bài này sẽ cover phần LPF nhé :) 

---

<h3 id="intro" style="font-weight: bold;">FIR là gì?</h3>

**FIR** (Finite Impulse Response) là bộ lọc số có đáp ứng xung hữu hạn: đưa vào một xung đơn vị $\delta[n]$ thì đầu ra chỉ khác 0 trong $N$ mẫu rồi về 0.

Phương trình sai phân của FIR bậc $M$ (có $N = M+1$ hệ số):

$$y[n] = \sum_{k=0}^{M} b_k \, x[n-k]$$

Khai triển ra là $y[n] = b_0 x[n] + b_1 x[n-1] + \dots + b_M x[n-M]$, với $b_k$ là các hệ số lọc.

Đây là phép tích chập giữa $x[n]$ và đáp ứng xung $h[n] = b_n$. Đầu ra chỉ phụ thuộc vào đầu vào hiện tại và quá khứ, không có hồi tiếp từ đầu ra.

Hàm truyền đạt:

$$H(z) = \sum_{k=0}^{M} b_k z^{-k}$$

