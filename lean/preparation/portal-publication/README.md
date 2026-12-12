# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Trajectory and Liouville fiber continuation at an eigenvalue collision in the Korteweg–de Vries reduction

## Original statement

    Establish or refute the following local description of Problem 9. Consider every common level $(E,J)$ and every nontrivial maximal interval $I$ of $\{a\in\mathbb R:P(a)\ge 0\}$. The triangular region consists of the ordered pairs $\lambda_1>\lambda_2$ with both eigenvalues in $I$. Describe how its Hamiltonian trajectories and its portions of the common level attach along the diagonal, including when the separation polynomial has a multiple root there.
    
    Use $x=-w/2$, $y=w^2/4-z$, $s=p_w-xp_z$ and $v=p_z$. Thus the diagonal is $y=0$, the distinct real region is $y>0$, and the nonreal region is $y<0$. Put
    $$G(x,y)=c'(x)+\frac{c^{(3)}(x)}6y+\frac{c^{(5)}(x)}{120}y^2,\qquad C(x,y)=c(x)+\frac{c''(x)}2y+\frac{c^{(4)}(x)}{24}y^2.$$
    The proposed model for the whole common level, with its topology from phase space, is
    $$sv=E-G(x,y),\qquad s^2+yv^2=2\bigl(xE-J-C(x,y)\bigr).$$
    Show that the chart identifies the original flow with $\dot x=-v/2$, $\dot y=-s$, $\dot s=G_x/2$, $\dot v=G_y$. At $y=0$, the model should consist of the points with $s\ne 0$, $s^2=2P(x)$ and $sv=E-c'(x)$, together with the points with $s=0$, $P(x)=0$ and $E=c'(x)$, where any $v$ is allowed in the latter case.
    
    Prove the proposed attachment criteria in the full phase space. The closure of the triangular portion of the level meets $y=0$ in exactly the diagonal points of the model with $x\in I$. Among these points, a point also belongs to the closure of the nonreal portion of the same level precisely when at least one of the following holds.
    
    - $s\ne 0$.
    - $c''(x)<0$ and $v^2=-c''(x)$.
    - $c''(x)=0$ and at least one of $c^{(3)}(x)\ne 0$, $c^{(4)}(x)=0$, or $v=0$ holds.
    
    For any trajectory in this triangular portion that approaches $(\lambda_1,\lambda_2)=(a,a)$ at a finite original Hamiltonian time, show that it has a finite phase-space limit and a unique local continuation on the same level, in either direction of time. Give the contact behavior for every diagonal phase point. With $t=0$ at the collision and $t$ measured in forward Hamiltonian time, the leading term of $y(t)$ should be as follows, with all conditions evaluated at the collision point.
    
    - For $s\ne 0$ it is $-st$.
    - For $s=0$ and $c''(x)\ne 0$ it is $-c''(x)t^2/4$.
    - For $s=c''(x)=0$ and $c^{(3)}(x)\ne 0$ it is $c^{(3)}(x)vt^3/24$ if $v\ne 0$, and $(c^{(3)}(x))^2t^4/576$ if $v=0$.
    - For $s=c''(x)=c^{(3)}(x)=0$ and $v\ne 0$ it is $-c^{(4)}(x)v^2t^4/192$ if $c^{(4)}(x)\ne 0$, and $c^{(5)}(x)v^3t^5/1920$ if $c^{(4)}(x)=0$.
    - For $s=v=c''(x)=c^{(3)}(x)=0$ the trajectory is locally stationary.
    
    Here a leading term $kt^n$ means $y(t)/t^n\to k$ as $t\to 0$ through nonzero times. The sign and order distinguish crossing from tangency and determine the sides of the diagonal on which the continued germ lies.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev and Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, first preprint version, 2026, section Four point Two, Problem Nine, printed page Thirty.

## Definitions and assumptions

    Use the two-degree-of-freedom Benenti system of the paper's Korteweg–de Vries case with $m(\lambda)=1$. The potential polynomial $c\in\mathbb R[\lambda]$ is monic of degree five and has five distinct real roots. In the original canonical coordinates $(w,z,p_w,p_z)$ of $T^*\mathbb R^2$, put
    $$M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad c(M)=g_1M+g_2\operatorname{Id}.$$
    The commuting integrals are
    $$H=\frac{2p_wp_z+wp_z^2}{2}+g_1,\qquad F=\frac{-p_w^2-2wp_wp_z+(z-w^2)p_z^2}{2}-g_2.$$
    The trajectory is an integral curve of $X_H$ in the original time, and the Liouville foliation is described by the connected components of the common levels of $(H,F)$, including singular fibers. At $H=E$ and $F=J$ use $P(a)=aE-J-c(a)$. For $w^2-4z>0$ the ordered real eigenvalues are $\lambda_{1,2}=(-w\pm\sqrt{w^2-4z})/2$ and the squared separated momenta are $2P(\lambda_i)$. No simplicity assumption is imposed on the roots of $P$.
