# Ergodicity and positive metric entropy for the symplectic billiard in a stadium

**Theorem.** Take the open unit neighborhood $D$ of $[-1,1]\times\{0\}$ in the plane. Give its boundary counterclockwise arclength $s$, with position $q(s)$ and unit tangent $T(s)$. On the phase space

$$
 P=\{(s_0,s_1)\mid b(s_0,s_1):=\det(T(s_0),T(s_1))>0\}
$$

the map $F(s_0,s_1)=(s_1,s_2)$ defined by taking the second intersection $q(s_2)\ne q(s_0)$ of the boundary with the line through $q(s_0)$ parallel to $T(s_1)$ is ergodic and has positive Kolmogorov–Sinai entropy for the probability proportional to $b(s_0,s_1)\,ds_0\,ds_1$.

The two unit semicircles and the two horizontal segments of the boundary meet with common tangent. Thus $D$ is bounded and convex, with regular $C^1$ boundary. Separating the smooth pieces in phase space allows a continuous invariant cone field. The key geometric fact is that the horizontal coordinate of the center of the unit disk tangent at a boundary point is a nondecreasing function of the horizontal coordinate of that point.

The question arose in work on the planar symplectic billiard introduced in [2], with the stadium singled out in [3, Problem 3, Question 3] and [4, p. 19]. A recent result [5, Theorem 1.2] establishes positive topological entropy on a compact set of orbits visiting only the caps of a longer stadium. Its Section 6, question 4, explicitly leaves the invariant-area problem open. Here the side visits are part of both the expansion and the analysis of the singularities.

## 1. The local ergodicity criterion

We state the specialization we use of the local ergodic theorem of Del Magno and Markarian [1, Definitions 1.1–1.6, 1.11–1.18, 2.1, 2.7, Proposition 2.4, Lemma 2.6 and Theorem 3.1]. This is the dynamical systems input to the proof.

Let $M$ be a compact Riemannian surface with regular boundary, allowing corners, with a $C^2$ area form $\Omega$ allowed to vanish only on the boundary. A regular set of curves is a finite union of compact $C^2$ embedded arcs, meeting only at endpoints after subdivision. Write $R_1^\pm=\partial M\cup S^\pm$ where the regular sets $S^\pm$ meet the boundary only at endpoints. A $C^2$ diffeomorphism from $M\setminus R_1^+$ onto $M\setminus R_1^-$ must preserve $\Omega$, have integrable positive parts of the logarithms of the derivative norms in both directions for the area measure, and have second derivative bounded by a power of inverse distance to $R_1^+\cup R_1^-$ times a constant. Put

$$
 R_{j+1}^+=R_j^+\cup F^{-1}(R_j^+),\qquad
 R_{j+1}^-=R_j^-\cup F(R_j^-)
$$

where images use only points in the domain of the indicated map.

Suppose on the interior there are continuous linear coordinates $(u,v)$ on tangent vectors, with area $du\wedge dv$ on each tangent space. The axes are transverse Lagrangian lines. Put $Q=uv$, $C=\{Q\ge0\}$, $C'=\{Q\le0\}$. Assume $C$ is invariant forward, equivalently $C'$ is invariant backward. In forward time let $\sigma$ be the infimum of $\sqrt{Q(DF^n w)/Q(w)}$ over $Q(w)>0$, and let $\sigma^*$ be the infimum of $\sqrt{Q(DF^n w)}$ over unit vectors in that cone interior. In backward time use $F^{-n}$ and $-Q$ on the complementary cone.

A sufficient point $x$ has an iterate $F^\ell x$ reached by a local diffeomorphism, and a neighborhood $U$ of that iterate disjoint from $R_N^-$, where $N>0$ and $\sigma(DF^N)>3$ everywhere on $F^{-N}U$. The integer $\ell$ may be zero. For such a point the theorem gives a neighborhood of $x$ contained modulo area zero in one Bernoulli component, under the following hypotheses.

* **(H1).** Every $R_j^\pm$ is regular.
* **(H2).** At interior points tangents to $R_j^-$ lie in $C$ on $F^{-N}U$, and tangents to $R_j^+$ lie in $C'$ on $U$. In dimension two the characteristic line is the tangent line.
* **(H3).** At arclength-almost every point of $S^-$, for any prescribed bound there is a neighborhood disjoint from $R_n^+$ for some $n>0$ on which the forward $\sigma^*$ for $n$ steps exceeds the bound. For $S^+$ the same holds backward. All cone fields used here are restrictions of the same field, so joint invariance in [1] is automatic.
* **(H4).** For the stable and unstable manifolds of [1, Proposition 2.4 and Definition 2.5] based at points in the full-measure regular set in $U$, the norms of all forward derivatives on tangents to the stable manifolds and backward derivatives on tangents to the unstable manifolds are bounded by a common constant when the image is sufficiently close to $S^+$ and $S^-$, respectively. The estimate is required at points along the manifolds. By [1, Lemma 2.6], after restriction to an invariant full-measure subset, these tangents lie in $C'$ and $C$, respectively, wherever the global field is defined.

A Bernoulli component here is a member of a finite cyclic decomposition of a positive-measure ergodic component on which the corresponding power of the map, with conditional probability, is Bernoulli [1, immediately before Theorem 3.1]. In particular the theorem gives local containment in an ergodic component.

## 2. Phase cells and the derivative

Write $q_i=q(s_i)$, $T_i=T(s_i)$, $N_i$ for the outward normal, and $b_i=\det(T_i,T_{i+1})$. The ray from $q_{i-1}$ along $T_i$ enters the table because $b_{i-1}>0$. At its exit it is transverse, since a supporting line cannot contain interior points. Thus

$$
 q_{i+1}-q_{i-1}=L_i T_i,\qquad L_i>0,\qquad b_i>0.
$$

The reversed ray from $q_{i+1}$ recovers $q_{i-1}$. This applies also at the four joins. Intersection depends continuously on the pair and is locally Lipschitz on $P$ in both directions. Indeed the boundary is $C^1$, intersection in the transverse endpoint is locally $C^1$ as a function of starting point and direction by the implicit function theorem, and the tangent is Lipschitz. All iterates of pairs having a join coordinate form an area-null set.

Denote an open cap by $A$ and an open flat side by $B$, retaining individual piece labels. Discard join coordinates and separate the cells of ordered pairs into a disjoint union of their compactifications.

* The four $AA$ cells are open triangles in the two normal angles $\theta_0,\theta_1$ of the caps, each lifted to its interval of length $\pi$. Indeed the positive oriented angle gap modulo $2\pi$ is between $0$ and $\pi$. Use the closed triangles, with Euclidean metric in these angles.
* In $AB$ or $BA$ there is one cap angle $\theta$ and one signed arclength $s$ on a side, increasing counterclockwise from $-1$ to $1$. In each admissible pairing $b=|\cos\theta|$ and the whole rectangle is allowed. Use the closed region $|p|\le b(\theta)$, $p=b(\theta)s$, over the closed cap interval, with Euclidean metric in $(\theta,p)$. Its two sides meet transversely at each tip since $b$ has simple one-sided zeros. The sign of $\cos\theta$ is fixed on each cap.
* No $BB$ pair belongs to $P$.

This is our compact surface $M$. On each $AA$ triangle $\Omega=b\,ds_0\wedge ds_1$ extends smoothly, with possible zeros only on the boundary. On mixed cells $\Omega$ is $d\theta\wedge dp$ or $dp\wedge d\theta$ according to the order. Write $S^+$ for the closure of interior pairs whose next point is a join, and $S^-$ for the corresponding previous-point set. We verify their regularity below. The ray construction and its inverse give a smooth diffeomorphism off the indicated cuts.

Let $X_j$ denote the variation of $s_j$. Taking the determinant with $T_i$ after differentiating the chord equation gives

$$
 b_i X_{i+1}+b_{i-1}X_{i-1}=\kappa_i L_i X_i,                 \tag{1}
$$

where $\kappa_i=1$ on a cap and $0$ on a side. This gives the Jacobian $b_{i-1}/b_i$, proving area preservation. In particular the measure after deleting the countable union of null sets is the one in the theorem.

Put $q_j=(c_j,0)+N_j$, where $c_j$ is the first coordinate of $q_j$ clipped to $[-1,1]$. This includes joins. Dotting the chord equation with $T_i$ gives

$$
 L_i=b_{i-1}+b_i+(c_{i+1}-c_{i-1})(T_i)_x
       \ \ge\ b_{i-1}+b_i.                                   \tag{2}
$$

Indeed $(T_i)_x=((q_{i+1})_x-(q_{i-1})_x)/L_i$ and clipping is nondecreasing. The inequality is strict if the centers differ.

For the pair $(i-1,i)$ put $b=b_{i-1}$ and use the following tangent coordinates.

$$
\begin{array}{c|cc}
 &u&v\\ \hline
 AA&X_i&b(X_i-X_{i-1})\\
 AB&X_{i-1}&b X_i\\
 BA&X_i&-b X_{i-1}
\end{array}                                                     \tag{3}
$$

Each transformation has determinant $b$ in ordered arclengths. The axes therefore define exactly the quadratic form of Section 1. These coordinates need only be continuous inside each cell.

When $i$ is on a side the chord is horizontal, the two cap heights agree, $b_i=b_{i-1}$, and (1) gives $X_{i+1}=-X_{i-1}$. The derivative in (3) is $-I$. When $i$ is on a cap let $a_j$ be $1$ on caps and $0$ on sides, and put

$$
 k_i=L_i-a_{i-1}b_{i-1}-a_{i+1}b_i,\qquad d_i=a_{i+1}/b_i .
$$

Then (1) and (3) give

$$
 v'=v+k_i u,\qquad u'=u+d_i v'.                                \tag{4}
$$

By (2), $k_i\ge0$ and $d_i\ge0$. A side neighbor or different neighbor centers give $k_i>0$. The exact change of the quadratic form is $u^\prime v^\prime-uv=k_i u^2+d_i(v^\prime)^2$ at a cap and zero at a side. Each step entering $AA$ has $d_i\ge1$. Hence $C$ is forward invariant and $C'$ backward invariant. Modulo simultaneous sign, on $C$ the coordinates are nonnegative and nondecreasing forward. On $C'$ the coordinates $(u,-v)$ are likewise nondecreasing backward modulo sign, by the inverse of (4).

## 3. Singular curves, including their ends

For $S^+$ the middle point $q_i$ must be on a cap, since a horizontal chord from an open cap ends on an open cap. Vary $q_i$ with $q_{i+1}$ fixed at the join. Transverse intersection gives a smooth curve in every open cell. By (1) with $X_{i+1}=0$, the coordinates of its tangent have

$$
 u=X_i,\qquad v=-(L_i-a_{i-1}b_{i-1})X_i .
$$

Thus $Q<0$ on nonzero tangents. For $S^-$ hold $q_{i-1}$ fixed at a join, vary $q_i$ and express the resulting tangent in the output cell. Then

$$
 v'=(L_i-a_{i+1}b_i)X_i,\qquad u'=X_i+(a_{i+1}/b_i)v' .
$$

Here $Q>0$ on nonzero tangents. The inequalities follow from (2) and transversality. Iterating inverse or forward derivatives as appropriate gives the same strict signs on the open branches of all the future or past cuts. The weak inequalities persist at their endpoints in $M^\circ$ by continuity.

We now prove the regularity assertion needed to justify this description and (H1). The cap can be parametrized by the tangent of half the normal angle relative to the cap midpoint. This parameter ranges in $[-1,1]$ and gives rational sine and cosine with a smooth nonsingular change of angle. With this replacement the charts, the ordered chord relation, the inequalities selecting each branch and the mixed-cell change to $p$ are semialgebraic. For a fixed finite itinerary ending with a first future join $q_n$, $n\ge2$, parametrize backward by the angle of $q_{n-1}$, necessarily on a cap. The inverse chord rule determines all earlier points uniquely. The admissible parameter set is open by transversality and the open-cell conditions. It is semialgebraic by the Tarski–Seidenberg projection theorem, hence a finite union of intervals. Every coordinate has a one-sided limit at the ends by boundedness and semialgebraicity. Indeed, if a coordinate had distinct lower and upper limits, a value strictly between them would give two disjoint semialgebraic sets of parameter values on opposite sides of this threshold, both accumulating at the same interval end. This contradicts finiteness of the interval decompositions. There are only finitely many itineraries at each depth.

If all limiting $b_j$ are positive, backward intersection extends analytically using each prescribed line or circle and transversality, even through a join on its chosen piece. The parametrization has nonzero derivative there. Indeed each backward step has nonzero determinant in the continued piece coordinates, and the mixed-cell change has nonzero determinant there.

If a limiting $b_j$ vanishes, all do. In each limiting triple the line is parallel to the middle tangent. If one outer tangent is parallel to it then the line is supporting, so the other outer tangent is parallel as well. This applies also to coincident outer points. Since the last point is a join, every limiting tangent is horizontal.

Here is an explicit analysis of these ends. Write $\delta_j$ for the unsigned angular distance of $N_j$ from its limiting vertical normal, and $\delta_n=0$. Start with $\delta_{n-1}=t>0$. We claim that all earlier points on the interval near this end are on open caps and that

$$
 \delta_{j-1}\ge\delta_j\ge\delta_{j+1}
 \qquad(1\le j\le n-1).
$$

Suppose $q_j$ is on a cap and $q_{j+1}$ is on a cap or is the final join, with $\delta_j\ge\delta_{j+1}$. A line of slope of magnitude $\tan\delta_j$ from $q_{j+1}$ cannot reach the opposite horizontal side in the bounded width of the table for small $t$. To reach the side at the limiting height of $q_{j+1}$ when $\delta_{j+1}>0$, it would have to cover horizontal distance at least $\sin\delta_{j+1}$ with vertical change $1-\cos\delta_{j+1}$. That would require

$$
 \tan\delta_j\le \tan(\delta_{j+1}/2),
$$

which is impossible. From a join a nonhorizontal line cannot meet its own horizontal side again. Thus $q_{j-1}$ is on a cap. For derivatives with respect to the original parameter $t$, $|X_{n-1}|=1$ and $X_n=0$. Inductively (1)–(2) give

$$
 |X_{j-1}|\ge\frac{L_j|X_j|-b_j|X_{j+1}|}{b_{j-1}}\ge |X_j|.
$$

All these nonzero derivatives have constant sign on the interval. Integration from the limiting angle, first on truncated intervals and then by a limit, proves the asserted ordering and closes the induction.

To see regularity in spite of possible square roots, start with the analytic coordinate $t$ above. Inductively use a positive parameter $r$ vanishing at the endpoint for which $\theta_j$ has nonzero derivative at zero and all angles from $j$ onward are analytic. Dotting the chord relation with $N_j$ gives

$$
 \cos(\theta_{j-1}-\theta_j)
 =\cos(\theta_{j+1}-\theta_j)+(c_{j+1}-c_{j-1})\cos\theta_j.       \tag{5}
$$

The centers are constant on the chosen pieces. If they agree, equality of the two oriented gaps in $(0,\pi)$ gives $\theta_{j-1}=2\theta_j-\theta_{j+1}$ up to a constant multiple of $2\pi$. The derivative at zero is nonzero by the preceding derivative inequality, unchanged by reparametrization. If they differ, the right side tends to $1$ or $-1$ and has nonzero first derivative. The cosine of the gap contributes zero derivative and $\cos\theta_j$ has a simple zero. Substituting $r=\rho^2$, the gap is analytic in $\rho$ from the right with nonzero derivative at zero. Indeed its distance from $0$ or $\pi$ is twice the arcsine of the square root of $(1\mp\cos(\theta_{j-1}-\theta_j))/2$, now $\rho$ times a positive analytic unit inside the arcsine. Since $\theta_j$ now has zero derivative, $\theta_{j-1}$ has nonzero derivative. This completes the induction. The first pair is therefore a regular analytic arc up to the endpoint in its $AA$ triangle.

The past cuts have the same regularity by reversing the pair and reflecting the table in the horizontal axis. This operation reverses $F$ and extends smoothly between the corresponding closed cells, also in $p$ since the reflection preserves $b$ after reversal and changes signed side arclength by a sign. The finite families just described, with the cell boundaries, give precisely $R_j^\pm$ at each depth. Indeed interior points encountering their first join at step $m\le j$ are exactly the iterated cuts by the recursion, and limits are included because the domain of a regular $j$-step branch is open. Interior curve branches for a fixed time direction are disjoint and injectively parametrized by uniqueness of first encounter and itinerary. On each individual branch the angle of the penultimate vertex recovers the parameter continuously from the starting pair by taking finitely many regular iterates. Subdivide further if an endpoint meets another branch or the two ends agree. Local injectivity at a limiting parameter follows from the nonzero derivative just proved. Subdividing at endpoints and boundary contacts gives regular sets in the sense of Section 1. In particular the one-step cuts meet $\partial M$ only at ends. This proves (H1) and the tangent argument proves (H2). Moreover

$$
 E=\left(\bigcup_{j\ge1} R_j^+\right)\cap
   \left(\bigcup_{j\ge1} R_j^-\right)\cap M^\circ
$$

is countable. Apart from countably many endpoints every such meeting is transverse by the strict opposite signs of $Q$, and on any two smooth branches the transverse intersections are isolated.

The remaining derivative hypotheses of Section 1 follow from the same semialgebraic charts. In them the first and second derivatives on the open branches are semialgebraic. This follows by differentiation of the line and circle formulas or the limit definition and real quantifier elimination. On the compact region at distance at least $\epsilon$ from all cuts and boundaries, their norms have finite maxima for both maps. These maxima are semialgebraic functions of $\epsilon$ by projection. Each is bounded by $C_0\epsilon^{-m}$ for some finite $m$ near zero. To recall the elementary growth argument, a one-variable semialgebraic graph satisfies a nonzero polynomial equation, since in a finite polynomial sign description each nonempty sign cell in the graph must include a nontrivial equality. Take the product of these polynomials. The polynomial root bound in the dependent variable gives the claimed estimate after bounding the leading coefficient below by a constant times a power of $\epsilon$. The distance here is Euclidean distance in the rational charts to the union of their boundaries and one-step cuts. Returning to the metric charts is bi-Lipschitz on each closed cell, with bounded derivatives through order two in both directions. In particular, Euclidean and intrinsic distances in the metric charts agree within a cell because the triangles and the regions $|p|\le b(\theta)$ are convex, the latter by concavity of $b$ on each cap. The power bound thus holds in the specified metric, after enlarging the exponent if necessary for the chain rule. The area of an $\epsilon$-neighborhood of the finite one-step cuts and boundaries is $O(\epsilon)$ by their finite lengths and bounded area density. Summing over dyadic distance intervals proves both logarithmic integrability requirements.

## 4. Expansion on one-sided regular orbits

**Lemma.** Every infinite forward or backward orbit in the open cells with no cut in that time direction, except a one-dimensional family of four-periodic orbits, has infinitely many $AA$ pairs and infinitely many positive $k_i$ in that direction.

**Proof.** With no $AA$ pair in a tail, caps and sides must alternate. Each time the middle point is on a side the chord is horizontal, so the cap heights are constant, say $h$, and the caps alternate left and right. Write $c=\sqrt{1-h^2}>0$. At a left cap the tangent is $(-h,-c)$ and the chord from one side to the other passes from top to bottom. At a right cap the tangent is $(-h,c)$ and the chord passes from bottom to top. In either case consecutive side positions in this subsequence have horizontal displacement $-2h/c$ in forward time. Boundedness forces $h=0$. Then any one side position with horizontal coordinate in $(-1,1)$ yields a four-cycle with the two cap midpoints and the two side points at this same coordinate. Both directions are regular forever. Uniqueness of the inverse and of the forward map forces the original orbit to be on this cycle as well.

If there were no more positive $k_i$ in a tail, the tail would consist only of caps by (2) and (4), with $c_{i-1}=c_{i+1}$ throughout. By (5) each positive angle gap would be a fixed $\Delta\in(0,\pi)$. Each parity subsequence of normals would remain in one open semicircle under rotation by $2\Delta$ or its inverse. This is impossible. The scalar products with the midpoint direction of the semicircle would all be strictly positive while their partial sums would be bounded by the geometric series formula. They would therefore tend to zero. Every limit point of the sequence of unit vectors would be one of the two endpoints of the semicircle, forcing the rotation to carry one endpoint to an endpoint. The only possible nonidentity rotation is then by $\pi$, which reverses the scalar product. This contradiction proves the lemma. $\square$

Along any regular forward tail outside that four-cycle family, start with a unit vector in the closed forward cone and write its coordinates, modulo sign, as $u,v\ge0$. At a step with $k_i>0$ the new second coordinate is at least $\min(1,k_i)(u+v)$, with $u,v$ here taken at the starting point. This lower bound is uniformly positive over the unit cone at that point. The infinitely many subsequent steps entering $AA$ add at least this amount to the first coordinate each time. Hence $Q$ at the output tends to positive infinity uniformly over these unit vectors. In reverse time the inverse of (4), in nonnegative coordinates $(U,V)=(u,-v)$ modulo sign, first adds $d_i V$ to $U$ and then $k_i$ times the resulting first coordinate to $V$. A positive $k_i$ again yields the same lower bound on the second coordinate, and the infinitely many remaining $d_i\ge1$ make the first coordinate diverge. Thus the backward analogue holds for $-Q$.

In particular every interior point of $S^-\setminus E$ satisfies the forward claim, since it has no forward cut and cannot be on a regular four-cycle. Every interior point of $S^+\setminus E$ satisfies the backward claim. Given a target bound, take a finite iterate exceeding it strictly on the whole unit cone. This persists on a neighborhood by smoothness of the finite branch, continuity of the coordinates and compactness of unit directions. The exceptional set consists only of a countable set and boundary endpoints, which are null in arclength. This proves (H3).

The same argument shows that every point of every $AA$ triangle outside $E$ is sufficient. At least one direction is regular indefinitely. If that direction is forward, take $N$ so large that $\sigma(DF^N)>3$ at the point. This follows from the uniform bound for $\sigma^*$ because $Q$ is bounded on the starting unit circle. Set $\ell=N$ and take $U$ about the image inside the range of this branch. If the direction is backward, first take the backward expansion at the point. To obtain the forward $\sigma$ required at its preimage, note that a product of (4) and simultaneous sign changes has, up to sign, a matrix

$$
 H=\begin{pmatrix}a&b\\c&d\end{pmatrix},\qquad
 a,d\ge1,\quad b,c\ge0,\quad ad-bc=1 .
$$

In complementary coordinates the inverse is, up to sign, $\left(\begin{smallmatrix}d&b\\c&a\end{smallmatrix}\right)$. For any $u,v>0$ test this inverse on $(au,dv)$. Its ratio of output product to input product is exactly

$$
 \frac{(dau+bdv)(cau+adv)}{ad\,uv}
 =\frac{(au+bv)(cu+dv)}{uv}.
$$

This substitution is a bijection on the positive quadrant, so the two least expansions agree. Take $\ell=0$ and $U$ about the point. In both cases the strict threshold persists after shrinking $U$.

For clarity, nonzero Lyapunov exponents on a set of full area also follow directly here. For positive integers $m$ let $G_m$ consist of regular points with $\sigma(DF^m)>2$. Their union has full measure by the forward expansion and the nullity of the four-cycle family. By the pointwise ergodic theorem, almost every point in $G_m$ visits $G_m$ with positive asymptotic frequency. Indeed, the zero-frequency set is invariant modulo null sets and its intersection with $G_m$ has measure zero by integration of the time average there. Greedily selecting visits at least $m$ steps apart retains positive lower density, since each choice removes at most $m$ visits. For a vector initially in the strict forward cone, $Q$ grows by a factor exceeding four on each selected block and never decreases between them. The uniform upper bound on $|Q|$ by a constant times the squared metric norm in Section 5 gives positive exponential growth. The backward argument for $-Q$ is identical. The multiplicative ergodic theorem applies by the logarithmic integrability already proved, giving one positive and one negative exponent almost everywhere. This check does not require assuming ergodicity.

## 5. Control of derivatives on stable and unstable manifolds

The metric on the mixed cells was chosen for this step. Uniformly over all cells,

$$
 |u|+|v|\le K\|w\|
$$

for a tangent vector $w$ and an absolute constant $K$. Indeed on mixed cells $u=\delta\theta$ and $\delta p=\pm v+s b'(\theta)u$ with $|s b'(\theta)|\le1$. Thus on these cells the reverse bound holds as well. On $AA$ the displayed estimate follows from $b\le1$, but simply dividing by $b$ to reverse it would lose uniformity.

Use [1, Lemma 2.6] with the global cone on $M^\circ$ as described in Section 1. For every sufficient neighborhood considered above we can take its invariant full-measure regular set so that tangents at all points of the associated stable and unstable manifolds lie in the indicated global cones. Along the stable manifold the forward orbit of the point under consideration is regular, and along the unstable manifold its backward orbit is regular. This follows also from the construction as unions of regular images of local manifolds in [1, Proposition 2.4 and Definition 2.5]. The tangent vectors at successive iterates remain tangent to the corresponding manifolds, by that construction.

There is also a direct way to check the tangent inclusions here. Every point of a stable manifold has forward iterates converging in distance to the corresponding iterates of the base point by its construction from a local stable manifold. If a stable tangent had $Q>0$, a short compact parametrized subarc would have $Q>0$ throughout and $|u|\ge\eta>0$ on its velocity vectors. Every finite forward iterate is smooth on the subarc because all its points have regular forward histories. Its image is connected and lies in one cell. By (4) and the flat rule, $|u|$ stays at least $\eta$ on the image velocities with the original parameter. But $u$ is the derivative of a single cap angle in each cell, so it has constant sign there along this arc. The angle difference between its endpoints would remain at least $\eta$ times the parameter interval length, contradicting convergence of the two endpoints to one another. Both metrics used above bound that angle difference from above by the distance. An unstable tangent with $Q<0$ is excluded by the identical argument in backward time. The same reasoning works after any finite number of regular steps in the relevant direction.

For a stable tangent followed forward, $|u|$ and $|v|$ are nonincreasing by the inverse-cone formulas of Section 4 applied to successive vectors. For an unstable tangent followed backward the same assertion holds by (4). Consequently the norm is bounded by a uniform multiple of the initial norm whenever the terminal cell is mixed. When the terminal cell is $AA$, the second arclength variation is its $u$, and the first arclength variation is the $u$ of the immediately preceding pair in **forward** time, since the shared point is on a cap. For a positive number of forward steps both are therefore bounded on the stable manifold. For backward steps on the unstable manifold use one additional backward step, which exists on that manifold and has the same coordinate bounds. In the $AA$ metric the norm is the Euclidean norm of these two variations. This gives a single uniform bound in (H4), even without the proximity restriction.

## 6. From local to global ergodicity

All hypotheses of Section 1 now hold. Within each $AA$ triangle, every point outside the countable set $E$ has a neighborhood contained modulo null sets in one ergodic component. Two overlapping such neighborhoods must select the same component, since a nonempty open intersection has positive area. An open triangle minus countably many points is path connected. Given any two remaining points, choose an intermediate point off the countably many lines from either through the excluded points and use the two line segments. The component is thus constant on this complement. A countable subcover of the neighborhoods suffices, so each open triangle lies modulo null sets in a single ergodic component.

Write $R,L$ for the right and left caps. There is an open transition $RR\to RL$. Choose

$$
 q_0=(1+\sin t,-\cos t),\qquad q_1=(1+\sin t,\cos t)
 \qquad (0<t<\pi/4).
$$

The oriented gap is $\pi-2t$. The ray from $q_0$ in direction $(-\cos t,\sin t)$ crosses the vertical line $x=-1$ at height $-\cos t+(2+\sin t)\tan t$, strictly between $-1$ and $1$ for sufficiently small $t>0$. Thus it exits on the open left cap, and transversality makes the transition open. Half-turn symmetry gives $LL\to LR$. Reversal of the pair combined with reflection in the horizontal axis gives $LR\to RR$ and $RL\to LL$. Each transition has positive measure, so invariance forces all four triangles to belong to the same ergodic component. By the lemma in Section 4 almost every pair reaches one of these triangles in forward time. The excluded four-cycles constitute only finitely many curves, and the iterated cuts are null. Hence this ergodic component has full measure.

Finally, the Bernoulli component furnished by the local theorem has positive measure. Its finite cycle under $F$ exhausts the full ergodic component modulo null sets. Write $m$ for the cycle length. Conditional area is nonatomic, so the Bernoulli system for $F^m$ on this component has a one-coordinate event of probability $p\in(0,1)$. Use the partition consisting of that event, its complement within the component and the rest of the space. The entropy of its first $n$ successive observations under $F^m$ is at least the component's measure times $n[-p\log p-(1-p)\log(1-p)]$ by independence on the component. Thus $h_\mu(F^m)>0$, and $h_\mu(F)\ge h_\mu(F^m)/m>0$ by including all intermediate observations. Deleting or restoring the invariant null set of join orbits has no effect on either conclusion. $\square$

## References

[1] G. Del Magno and R. Markarian, [A local ergodic theorem for non-uniformly hyperbolic symplectic maps with singularities](https://arxiv.org/abs/1010.1229v2), in particular Theorem 3.1 and its accompanying definitions. Numbering follows the linked preprint. [Published version](https://doi.org/10.1017/S0143385712000284), Ergodic Theory and Dynamical Systems 33 (2013), 983–1007.

[2] P. Albers and S. Tabachnikov, [Introducing symplectic billiards](https://doi.org/10.1016/j.aim.2018.05.037), Advances in Mathematics 333 (2018), 822–867.

[3] M. Bialy et al., [Open problems on billiards and geometric optics](https://arxiv.org/abs/2110.10750).

[4] B. Albach et al., [Open problems in billiards and quantitative symplectic geometry](https://arxiv.org/abs/2602.12896).

[5] Y. Shmalo, [Exponential complexity of a polygonal symplectic billiard and positive entropy in the stadium](https://doi.org/10.5281/zenodo.25107982), December 2026.
