# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Local Nijenhuis polynomial representations of symplectic Haantjes operators

## Original statement

    Let $(M^{2n},\omega)$ be a smooth symplectic manifold and let $K$ be a smooth Haantjes operator on $M$. Assume that $K$ is compatible with $\omega$ in the sense of (50) and that $\mathrm{Id},K,\ldots,K^{n-1}$ are linearly independent in $\operatorname{End}(T_pM)$ at almost every point $p$.
    
    Is it true that, in a neighborhood $U$ of almost every point, there is a smooth Nijenhuis operator $L$ compatible with $\omega|_U$ such that $K|_U$ is a polynomial in $L$ with smooth, position-dependent coefficients? The polynomial means that there are a finite $d$ and smooth functions $a_0,\ldots,a_d$ on $U$ with
    $$K|_U=\sum_{j=0}^{d}a_jL^j.$$
    
    Both occurrences of “almost every point” use the local generic sense of Section 7. Each property is required on an open dense subset of $M$.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, arXiv:2611.39065v1 (28 November 2026), Section 7, Problem 45, PDF p. 49, with equations (49)–(50) on pp. 48–49.

## Definitions and assumptions

    A symplectic form $\omega$ is a closed, nondegenerate differential $2$-form. Let $A$ be a smooth tangent-bundle endomorphism. For smooth vector fields $X,Y$, the Nijenhuis torsion of $A$ is
    $$N_A(X,Y)=A^2[X,Y]+[AX,AY]-A[AX,Y]-A[X,AY].$$
    Its Haantjes torsion in (49) is
    $$H_A(X,Y)=A^2N_A(X,Y)+N_A(AX,AY)-A N_A(AX,Y)-A N_A(X,AY).$$
    When $N_A=0$, $A$ is a Nijenhuis operator. When $H_A=0$, $A$ is a Haantjes operator. Compatibility in (50) requires that at every point $p$ in the operator's domain and for all tangent vectors $v,w\in T_pM$,
    $$\omega_p(v,A_p w)=\omega_p(A_p v,w).$$
    
    The source cites Tempesta and Tondo, Propositions 37–38, for the affirmative case in which $K$ has $n$ distinct eigenvalues. The paper identifies the non-semisimple case as the main open part of the question.
