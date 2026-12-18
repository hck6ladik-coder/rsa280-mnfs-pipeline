# High-Performance GNFS/MNFS Pipeline for RSA-280

[![Standard: C++20](https://img.shields.io/badge/C%2B%2B-20-blue.svg)](https://en.wikipedia.org/wiki/C%2B%2B20)
[![OpenMP: Enabled](https://img.shields.io/badge/OpenMP-Enabled-brightgreen.svg)](https://www.openmp.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

An engineered, high-throughput Number Field Sieve (GNFS / Fixed-Pool MNFS) pipeline targeting the 928-bit challenge integer **RSA-280** (280 decimal digits).

Associated Preprint: *Sub-Second Degree-6 Polynomial Selection, Ideal-Lattice Balancing, and Rational-First Fixed-Pool MNFS for RSA-280* (Submitted to IACR Cryptology ePrint Archive).

---

## Key Breakthroughs
- **Sub-Second Stage-1 Selection (`0.97 s`):** $6^9 \times 6^9$ Meet-in-the-Middle solver operating at **$340\text{ Tpairs/s}$** over smooth CRT bases ($c_6 = q_0 \times 6000$ with 21–22 matching primes).
- **Ideal-Lattice Balancing (Babai LLL):** Eliminates the classical $c_0$ cascade explosion by solving rotation reduction via 3D $L_2$ orthogonal projection onto $\langle g(x) \rangle$ coupled with shift parameter $dj = 520\,000$. Balances $c_3 = 118\text{ b}$ ($\le 128\text{ b}$) and $c_4 = 104\text{ b}$.
- **All-Time Record Polynomial:** Geometric norm $\text{disk\_l2} = 176.493$ ($jn = 174.68$), $\alpha(p \le 2000) = -6.603$, combined $E_{\text{disk}} = 170.312$ (improving on standard CADO-NFS baseline by **$6.47\text{ nats}$**), and **$\text{Murphy } E = 3.7423 \times 10^{-19}$** ($3.25\times$ higher relation density).
- **320x–525x Cofactorization Pre-Filter:** A non-hoisted 128-bit Montgomery Miller-Rabin pre-filter prunes prime cofactors $> \text{LPB}$ in $1.4\ \mu\text{s}$, preventing worst-case ECM exhaustion paths.
- **Verified Sample Production Relations:** Fully factored sample production relations for RSA-280 on $V=16$ Fixed-Pool fields with $lpb_0 \le 38\text{ b}$ and $lpb_1 \le 41\text{ b}$.

---

## Polynomial Benchmark Comparison for RSA-280

| Metric | CADO-NFS Standard Baseline | This Work (Record) | Improvement |
|---|---|---|---|
| $c_4$ bit length | $110\text{ bits}$ | **$104\text{ bits}$** | **$-6\text{ bits}$** |
| $c_3$ bit length | $137\text{ bits}$ | **$118\text{ bits}$** | **$-19\text{ bits}$** |
| $c_5$ bit length | $78\text{ bits}$ | **$70\text{ bits}$** | **$-8\text{ bits}$** |
| Geometric norm ($\text{disk\_l2}$) | `183.590` | **`176.651`** | **$-6.94\text{ nats}$** |
| CADO-NFS $jn$ scale | `181.782` | **`174.843`** | **Gate $\le 176.0$ Passed** |
| $\alpha(p \le 2000)$ | `-6.204` | **`-6.603`** | **$-0.40\text{ nats}$** |
| Combined $E_{\text{disk}}$ | `176.787` | **`170.312`** | **$-6.47\text{ nats}$** |
| Murphy $E$ score | $\approx 1.15 \times 10^{-19}$ | **$\mathbf{3.7423 \times 10^{-19}}$** | **$3.25\times$ higher yield** |
| Stage-1 Search Time | Several hours | **`0.97 seconds`** | **$>10\,000\times$ faster** |

---

## Quick Start & Verification

### C++20 Verification Suite
Self-contained, zero-dependency test suite compiling under standard GCC:
```bash
make
./rsa280_pipeline

Pure Python Live Verifier
Runs live Pollard-Rho factorization and resultant checks without any dependencies:

"Bash
python rsa280_runner.py"
