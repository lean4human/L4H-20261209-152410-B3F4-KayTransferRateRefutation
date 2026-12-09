# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kay’s transfer-rate conjecture for perfect state transfer chains

## Original statement

    For a spectrum and transfer time satisfying the assumptions, put
    $$
    B'(\lambda_n)=\prod_{\substack{1\le j\le N\\j\ne n}}(\lambda_n-\lambda_j),
    \qquad
    z_n=\frac{t_0}{\pi}(\lambda_n-\lambda_1).
    $$
    The gap condition makes every $z_n$ an integer. For an integer $M>2$ and each $k=0,\ldots,M-1$, define
    $$
    R_k=\sum_{\substack{1\le n\le N\\z_n\equiv k\pmod M}}
    \frac{(-1)^n}{B'(\lambda_n)}.
    $$
    Is it true that for every such $N$, spectrum, transfer time and integer $M>2$, the sums $R_0,\ldots,R_{M-1}$ cannot all be equal?

## Source or original work

    Alastair Kay, A Review of Perfect, Efficient, State Transfer and its Application as a Constructive Tool, arXiv:0903.4274v3 (16 June 2010). DOI 10.1142/S0219749910006514. §3.4, “Transfer Rate,” printed and PDF p. 11, conjecture immediately after the proof of Lemma 6. Lemma 6 and Eq. (13) start on p. 10, and the residue-class condition continues on p. 11. Eq. (4) on p. 4 gives the gap condition, and p. 5 defines the derivative of the characteristic polynomial.

## Definitions and assumptions

    Let $N\ge 1$ be an integer, let $\lambda_1<\cdots<\lambda_N$ be real energy levels, and let $t_0>0$. For each $2\le n\le N$, assume there is a positive integer $m_n$ with
    $$
    \lambda_n-\lambda_{n-1}=(2m_n+1)\frac{\pi}{t_0}.
    $$
    This is the perfect state transfer condition for the ordered spectrum in Eq. (4). The multipliers may vary between gaps.
