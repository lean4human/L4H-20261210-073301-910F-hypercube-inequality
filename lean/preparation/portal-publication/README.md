# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Hypercube Inequality in all positive dimensions

## Original statement

    Let $d\ge 1$ be an integer and let $V=\{0,1\}^d$. Give each vertex $v\in V$ a nonnegative real weight $x_v$. For $S\subseteq V$ with $|S|=d+1$, let $A_S$ have columns $(v,1)^{\mathsf T}$ for $v\in S$. Prove that
    
    $$
    \left(\sum_{\substack{S\subseteq V\\ |S|=d+1}}
      |\det A_S|\prod_{v\in S}x_v\right)
    \left(\sum_{v\in V}x_v\right)^{d-1}
    \le
    \prod_{i=1}^{d}
      \left(\sum_{\substack{v\in V\\ v_i=0}}x_v\right)
      \left(\sum_{\substack{v\in V\\ v_i=1}}x_v\right).
    $$

## Source or original work

    Gennadiy Averkov, Katherina von Dichter, and Ivan Soprunov, “On the Log-Submodularity for Zonoids: From Mixed Volume Inequalities to the Hypercube,” arXiv:2608.14909v1 (2026). §4.4, Eq. (16), printed pp. 14–15 (equation on p. 15). See also §1, Eq. (2), p. 5.

## Definitions and assumptions

    The dimension $d$ is a positive integer. The weights $x_v$ are arbitrary nonnegative real numbers, one for each vertex $v\in V=\{0,1\}^d$. For each $(d+1)$-element subset $S\subseteq V$, let $A_S$ be the integer matrix with columns $(v,1)^{\mathsf T}$ for $v\in S$, in any order. The coefficient $|\det A_S|$ is the normalized volume $d!\operatorname{vol}_d(\operatorname{conv}S)$, which is zero when $S$ is affinely dependent. Each subset contributes once.
