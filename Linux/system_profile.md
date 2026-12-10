# Linux System Profile

## 1. Hardware and System Specifications

| Component | Specification |
|---|---|
| CPU Model | 13th Gen Intel(R) Core(TM) i7-13645HX |
| CPU Cores | 10 Cores |
| CPU Threads | 20 Threads |
| Architecture | x86_64 |
| Total RAM (WSL) | 7.6 GiB |
| Used RAM | 561 MiB |
| Available RAM | 7.1 GiB |
| Swap Memory | 2.0 GiB |
| Operating System | Ubuntu on WSL2 |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |
| Storage | 1 TB virtual disk visible in WSL |
| Storage Type | Not confirmed by lsblk |

## 2. Binary Number Representation

### A. Decimal 75 to Binary

Repeated division by 2:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading remainders from bottom to top:

**75 (Decimal) = 1001011 (Binary)**

### B. Binary 110101 to Decimal

Using positional weights:

110101 = (1 × 2^5) + (1 × 2^4) + (0 × 2^3) + (1 × 2^2) + (0 × 2^1) + (1 × 2^0)

= 32 + 16 + 0 + 4 + 0 + 1

**110101 (Binary) = 53 (Decimal)**

### C. Why Computers Use Binary

Computers use binary internally because electronic circuits can reliably represent two states, ON (1) and OFF (0).
