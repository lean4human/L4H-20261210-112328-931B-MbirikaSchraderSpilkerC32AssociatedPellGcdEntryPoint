# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mbirika–Schrader–Spilker Conjecture 32 on Associated Pell Numbers and Entry Points

## Original statement

    Let $(Q_n)_{n\ge 0}$ be the associated Pell sequence
    $$
    Q_0=Q_1=1,\qquad Q_{n+2}=2Q_{n+1}+Q_n\quad(n\ge 0).
    $$
    For a prime $p$, the entry point (rank of apparition) $e_Q(p)$ is the least positive index $r$ such that $p\mid Q_r$, when such an index exists.
    
    Is the following biconditional true for every positive integer $k$?
    $$
    \gcd(Q_k,k)>1
    \quad\Longleftrightarrow\quad
    \exists\,p\ \text{prime with }p\mid k\text{ and }e_Q(p)\text{ defined and dividing }k.
    $$

## Source or original work

    aBa Mbirika, Janee Schrader, Jürgen Spilker, “Pell and Associated Pell Braid Sequences as GCDs of Sums of k Consecutive Pell, Balancing, and Related Numbers,” Journal of Integer Sequences 26 (2023), Article 23.6.4. Preprint DOI 10.48550/arXiv.2301.05758. §6.2, Conjecture 32, printed and PDF p. 22, after the definition of the entry point. Definition 3 and Remark 4 are on p. 4.

## Definitions and assumptions

    The index $k$ ranges over all positive integers. A prime with no entry point in the associated Pell sequence cannot witness the right-hand side.
