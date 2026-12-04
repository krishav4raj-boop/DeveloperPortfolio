# Linux System Profile — Q1 / CO1

**Student:** Krishav Raj · **Roll No.:** 2601730210 · **University:** KR Mangalam University

> Capture the hardware values on your own Linux/WSL workstation before submission. Do not guess or copy another machine's specifications. Run the commands in the table and replace each `[CAPTURE ...]` field with the real result.

## Workstation specifications

| Component | Specification |
|---|---|
| CPU model and core count | [CAPTURE from `lscpu`: Model name and CPU(s)] |
| Total RAM | [CAPTURE from `free -h`: Mem total] |
| Available RAM | [CAPTURE from `free -h`: Mem available] |
| Primary storage size | [CAPTURE from `lsblk`: main disk SIZE] |
| Primary storage type | [CAPTURE from `lsblk -d -o NAME,ROTA,TYPE,SIZE,MODEL`; ROTA=0 generally indicates non-rotational SSD, ROTA=1 rotational HDD] |
| Operating system | [CAPTURE from `cat /etc/os-release`] |
| Kernel version | [CAPTURE from `uname -r`] |

### Commands used

```bash
lscpu
free -h
lsblk -d -o NAME,ROTA,TYPE,SIZE,MODEL
uname -a
cat /etc/os-release
```

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Binary 110101 to decimal (positional weight method)

`110101₂` has six bit positions, from (2^5) down to (2^0):

```text
1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰
= 32 + 16 + 0 + 4 + 0 + 1
= 53₁₀
```

**Computers use binary internally because digital circuits can reliably represent and process two stable electrical states, represented as 0 and 1.**

## Evidence

The command output file is [commands_output.txt](commands_output.txt). Generate it locally using `./Linux/capture_commands.sh` and retain the terminal window for live evaluation.
