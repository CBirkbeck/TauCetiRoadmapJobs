# Design report: TwistedBundlesAndHermitianPencilsPartII

Deliverables: `design/README.md` (1320 lines), `design/plan.json` (10 targets in 4 layers, 13
suppliers, 1 consumer, 4 gap entries, each written as a supplier addition), `sources.toml` (4
sources). Baseline: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52, Tau Ceti
f98bd9c3c208db35fc8f57a4d28b8c152fb83008; content main at 784cd2c.

## Coverage

The README carries every filed section §§7–16 as a numbered section:

| Filed | README |
|---|---|
| §7 | 1.1 |
| §8 | 1.2, with Convention (ii) |
| §9 | 2.1 |
| §10 | 2.2 |
| §11 | 2.3 |
| §12 | 3.1 |
| §13 | 3.2 |
| §14 | 4.1 |
| §15 | 4.2(b) |
| §16 | 4.3 |

Convention (v) records this alias table.

Each section has:
- its statement, in the filed form;
- a Route with the filed status (T1, T2 or applied, and "proved in the collection's Lean development");
- a Locator by OAI26lib file and declaration name;
- a `*Needs:*` line and Checks.

Each layer ends with Examples and Dependencies.

General forms are added beside the filed statements, and the filed form is said to follow from each:

| Added | What it states |
|---|---|
| 1.1(e) | A cover of degree d is the same as a finite locally free morphism of constant rank d. So (d)(iv) holds without "locally of finite presentation". |
| 1.1(f) | The local isomorphism criterion over any base, with points in any extension of κ(s). (d)(v) is its locally noetherian case. |
| 1.2(a) | The flag, line and corner statements over any base S. Part III uses them over a base. |
| 2.2(e) | 2.2(a) over every infinite field. This is the generality of the formal library. |
| 2.2(f) | D_X is connected for every cover with connected X over any field; it is integral when also normal. 2.2(c) follows. |
| 4.1(e) | The parametrisation over every field of characteristic p containing 𝔽_(q²). |
| 4.2(a) | The Chern-class statement for any noetherian integral regular X whose generic point factors, after a universal homeomorphism, through a scheme with H²(−, ℤ/n) = 0. 4.2(b) is its case X = X_S, ψ = F^e, Y = 𝔸²_k. |
| 4.2(c) | The ℓ-adic consequence: line bundles span H²(X_S, ℚ_ℓ(1)). |

Four supplier additions are written out in full under Exact supplier contracts, each as a new section at the end of a supplier layer. The section ids were counted on main, including bold labels and the sections that earlier roadmaps in the merge order plan for the same layer:

| Addition | Supplier layer |
|---|---|
| AlgebraicVectorBundles §4.3 | Layer 4: linear schemes and relative Spec |
| SchemeAndStackFoundations §4.27 | Layer 4: deformations, formal schemes, models and alterations |
| SchemeAndStackFoundations §4.28 | Layer 4: deformations, formal schemes, models and alterations |
| AlgebraicModuliForArithmeticGeometry §1.11 | Layer 1: projective parameter spaces |

The five classical inputs are cited as theorems at their homes, never as hypotheses (Convention (iii)):
- existence of spectral covers;
- connectedness of ample divisors;
- Brauer injectivity at the generic point;
- homotopy invariance;
- finiteness of étale cohomology.

The formal library's class hypotheses and the terms that supply them are named for comparison.

## Adversarial pass

Every statement was tried on at least one instance where it should hold and, where a hypothesis can be dropped, on one where it should fail. All values below were computed here.

| Statement | Instances tried | Computed values and outcome |
|---|---|---|
| Convention (ii), the plane | Corners of the two sides; zero of z on the line | c_Y = (0 : 0 : 1) has x = y = 0, w = z = 1. Taking (0 : 1 : 0) as c_Y would give y = 1 there, outside the corner fibre {p^*x = p^*y = 0}. z = y + w vanishes on the line only at (0 : 1 : −1), which is neither corner. |
| 1.1(a), covers | X = Spec k ⊔ (Spec k ⊔ Spec k) over Spec k ⊔ Spec k | Finite and flat, with ranks 1 and 2 at the two points, so a cover of no degree: constant rank is a real condition. Degree 0 gives the empty scheme; degree 1 gives an isomorphism. |
| 1.1(b), books | d = 0, 1, 2 | P = 1, T + a_0, T² + a_1T + a_0. Each a_i lies in Γ(L^(d−i)). |
| 1.1(c), spectral covers | Book T² over Spec k | Spec k[T]/(T²): degree 2, one point, not reduced. The universal property holds by the functor of points. |
| 1.1(d)(i)–(ii) | Affine chart: book P over R | Spec R[T]/(P) is free with basis 1, …, T^(d−1). Base change gives R′[T]/(P′). |
| 1.1(d)(iii), scaling | P = T² + a_1T + a_0, s = 0 | P^(0) = T², monic. Scaling a_i by s^i instead would give the non-monic 0·T² + 0·T + a_0. P^(1) = P. |
| 1.1(d)(iv), characteristic polynomial | X = Spec(k × k), u = (α, β) | P_u = T² − (α + β)T + αβ. For α = β it is (T − α)², of degree 2; the minimal polynomial T − α has degree 1 and is not a book of degree 2. |
| 1.1(d)(v), local isomorphism | Y = X = Spec k[T]/(T²), u = T, ν: T ↦ 0 | q and q∘ν are covers of degree 2, and ν^*u takes the single value 0. The hypothesis fails and ν is not an isomorphism, so distinct values are needed. |
| 1.1(e), cover ⇔ finite locally free | Spec(k × k) → Spec k; R = ∏_ℕ 𝔽_2 with I = ⊕_ℕ 𝔽_2 | The first is free of rank 2. The second, Spec R/I → Spec R, is finite and flat (R is absolutely flat) of rank 1 on V(I) and 0 elsewhere, hence not of constant rank, and R/I is not finitely presented. This matches the statement: constant rank is what gives finite presentation. |
| 1.1(f), local isomorphism over any base | V a non-discrete valuation ring; Y = X = Spec V[T]/(T² − T); ν the identity, and ν collapsing both sheets to T = 0 | The identity has values 0 and 1 at the closed point, and the conclusion holds. The collapsing map has values 0, 0: the hypothesis fails and ν is not an isomorphism. No noetherian hypothesis is used (Nakayama on a finite free module). |
| 1.2, definition of a sheet | Quadric cone T² − y² − w²; cone T² − yw (char ≠ 2) | First cone: integral, singular at (1 : 0 : 0 : 0), D a smooth conic, and the book restricts to T² − 1 at both corners. Values ±1, so a spectral sheet that is not smooth. Second cone: the book restricts to T² at both corners, with one root, so no sheet. |
| 1.2(a), over a base | p the squares map ℙ²_S → ℙ²_S, degree 4 | The line fibre D_X = {x² = 0} is a cover of degree 4 of S × ℙ¹ but is not reduced. The flag statement holds; no sheet. |
| 1.2(b), filed statement | k = ℚ, the endpoint quadric of degree 2 | Projective, dim X = 2, D a conic of degree 2 over ℙ¹, corner fibres of rank 2. |
| 2.1(a), one step | Blow-up p : R → ℙ²_k of a point | E·E = −1 and E·p^*M = 0. p^*O(1) ⊗ E^(−1) is the pencil of lines through the point: very ample relative to p (R ⊂ ℙ²_k × ℙ¹), of square 1 − 1 = 0, not very ample. |
| 2.1(b), adjusted degree | S = ℙ²_k, H = O(1), h = 1, d = 65 > h(8h)² = 64 | m = 9, and 81 − 65 = 16 = 4², so r = 4. One step with n = 4 from O(5) gives A = p^*O(9) ⊗ E^(−4), with A·A = 81 − 16 = 65. For h = 1 and every d > 64, with m least such that m² ≥ d: m ≥ 9 and m² − d ≤ 2m − 2. That is a sum of four squares a² + b² + c² + e² (`Nat.sum_four_squares`) with (a + b + c + e)² ≤ 4(m² − d) ≤ 8m − 8 < m². |
| 2.1 pairing normalisation | ℙ²_k | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0 = 1. The formal library's χ(O(2)) − 2χ(O(1)) + χ(O) = 6 − 6 + 1 = 1. Both give O(1)·O(1) = 1. |
| 2.2(a)/(e), projection | ℙ²_k with O(2); ℙ¹ × ℙ¹ with O(1, 1) | Degree 4 = O(2)², the Veronese map followed by a projection. Degree 2 = O(1, 1)²: a double cover branched along a conic, with D a smooth conic and two points in each corner fibre. |
| 2.2(b), separating section | Two points over one corner | The linear conditions u(x) = u(x′) are proper subspaces. The infinite field avoids finitely many of them. |
| 2.2(c)/(f), D connected or integral | X = ℙ²_k ⊔ ℙ²_k, p the identity on each copy; spectral cover of T² − x² | First: D is two disjoint lines, so connectedness of X is needed. Second: X is connected and D is a connected double line that is not reduced, so normality is needed for integrality. |
| 2.2(d), positioning | Y = ℙ²_k, p = 2 | d = 2^(m+1) + 1 with m beyond the threshold. Every integer p ≥ 2 is allowed, and d = p^(m+1) + 1 > m. |
| 2.3, projected sheet | A spectral sheet | The characteristic polynomial of T on R[T]/(P) is P, so ν is the identity. For the quadric ℙ¹ × ℙ¹, the equation t² + ℓt + q gives the book T² + ℓT + q. |
| 3.1(a), gauges | (O, 2) on Spec ℤ; (O(1), x) on ℙ²_k | Good locus Spec ℤ[1/2]: the pullback to Spec 𝔽_2 is (𝔽_2, 0), not trivial, although 2 ≠ 0 in every local ring. For (O(1), x), the good locus is the complement of the line. |
| 3.1(b)–(d), bases, families, attachment | The d = 2 pencil at (1 : −1) | Two corner roots of side Y meet there and δ vanishes, so no sheet is attached (corner values must be injective). |
| 3.1(e), panel flags | Pull back along the good locus | Marks read through o^*t_g. τ_(b,i)^*m_(b,j) = t_g for j = i and 0 otherwise, so the flag is split. |
| 3.2(a), base book | c_Y, c_W for d = 2 | base(a) restricts to ∏(T − a_(Y,i)) at c_Y (w = 1, y = 0) and to ∏(T − a_(W,i)) at c_W. Exchanging y and w would swap the sides. |
| 3.2(b) | The quadric cone | P and base(a^A) both restrict to T² − 1 at each corner. |
| 3.2(c), painting | d = 2, b = Y, i = 0 | The ordered pairs other than (Y; 0, 1) are (Y; 1, 0), (W; 0, 1), (W; 1, 0). m_(Y,0) = (u − a_(Y,1))(a_(Y,1) − a_(Y,0))(a_(W,0) − a_(W,1))(a_(W,1) − a_(W,0)) on z = 1. This is δ at u = a_(Y,0) and 0 at u = a_(Y,1). Degree count: (d − 1) + 2d(d − 1) − (d − 1) factors of N, total N^(2d(d−1)) = N^4. |
| 3.2(d), pencil | Cone A and endpoint Z, d = 2 | Corner roots μ_A·a^A + μ_Z·a^Z. δ = ((2μ_A + 2μ_Z)(−2μ_A − 2μ_Z))((2μ_A + 2iμ_Z)(−2μ_A − 2iμ_Z)), vanishing at (1 : −1) and (1 : i). At (1 : 0) the family restricts to P_A, using P^(0) = T^d. |
| 4.1(a), endpoint book | Total space of O(1) = ℙ³ minus (0 : 0 : 0 : 1) | That point is not on the surface. D = {T^d + y^d − (−w)^d = 0}. |
| 4.1(b), smoothness | d = p in characteristic p; d = 2 in characteristic ≠ 2 | F_p = (T − x + y + w)^p (p odd: (−w)^p = −w^p; p = 2: −w² = w²), a p-fold plane, so d ≠ 0 in k is needed. d = 2 gives the smooth quadric T² = x² − y² + w². The certificate is d·X_i^(d−1) = ±∂F_d/∂X_i. |
| 4.1(c), corner values | d = 2; d = 4 in characteristic 3; d = 3 in characteristic 2 | ±1 at c_Y and ±i at c_W. For d = 4: roots of T⁴ = 1 and T⁴ = −1 over 𝔽̄_3. For d = 3 the cube roots of 1 on both sides (signs vanish in characteristic 2), distinct as 2 ∤ 3. |
| 4.1(d)/(e), parametrisation | General q; q = 2 | (X + cb + b)^(q+1) − (X + cb)^(q+1) = X^q·b + X·b^q + (c^q + c + 1)b^(q+1) = X^q·b + X·b^q. For q = 2, c is a primitive cube root of unity in 𝔽_4. F_(q+1)(x, 1 − w, w, x + a^q) − (v^q + v) = U(a^(q²) − a) = D·U. Solution: if D ≠ 0, v = D·b′ and U = −(D^(q−1)b′^q + b′); if D = 0, v ∈ 𝔽_(q²). c with c^q + c = −1 exists in 𝔽_(q²) as the trace is onto. |
| 4.2(a), general Chern statement | ℙ²_k with Y = 𝔸²_k and ψ = id; X = Spec ℝ, n = 2 | ℙ²_k: H²(ℙ²_k, μ_n) = ℤ/n·c₁(O(1)) and Br[n] = 0, as the projective bundle formula gives. Spec ℝ (negative control): Br(ℝ)[2] = ℤ/2, and no factorisation exists, since ℤ/2 would inject into H²(Y, ℤ/2) = 0. |
| 4.2(b), filed statement | q = 3 (Fermat quartic, characteristic 3); ψ = id instead of F^e | The quartic is a K3, Br[n] = 0. Without the Frobenius twist, η = β∘γ through 𝔸²_k would make X_S rational, but the quartic has a nonzero 2-form, so the twist is needed. |
| 4.2(c), ℓ-adic | q = 3 | Picard number b₂ = 22, the supersingular K3 value. |
| 4.3(a), digit lemma | A = B = ℤ; A = ℤ², B = ℤ, j the first projection | First: m = 1, L_1 = 0, c = 1, and x = ℓ^t·y. Second: L_i = (0, i), c = 1, and v_1 ≡ r⁻¹x_2 mod ℓ^t. Digits bounded by N independent of t fail once ℓ^t > ℓ²N, so the range up to ℓ^t is needed. The induction step is checked: δ_(ii′) + ℓv′_i < ℓ^(t+1). |
| 4.3(b), lattice | t = 0; ℓ = char k | t = 0 is trivial (ℤ/1 = 0). At ℓ = char k there is no root datum of order ℓ^t, t ≥ 1, so the clause is vacuous; hence (d) asks only ℓ ≠ p. |
| 4.3(c) | k = ℂ (negative control) | Pic⁰ of a curve of positive genus has points of infinite order. The torsion hypothesis on degree-0 classes fails, which is why k must be algebraic over a finite field (AlgebraicModuliForArithmeticGeometryPartII §2.12(b)). |
| 4.3(d)–(e), endpoint specification | e = 1, p = 2 and p = 3 | d = p^e + 1 ≡ 1 mod p, invertible. 4.1(b)–(c) give the smooth spectral sheet. ECF §F.3 gives finiteness, and 4.2(b) with n = ℓ^t gives the last hypothesis of (c). |
| AVB §4.3 (addition) | X_(T²); Spec(k × k); T ↦ 0 on k[T]/(T²) | Non-reduced; P_u = (T − α)(T − β); not an isomorphism, with one value. |
| SSF §4.27 (addition) | 𝔸² at the origin with t = (x, y); ℙ² at a point with two lines | {x·T_1 = y·T_0} ⊂ ℙ¹ × 𝔸², with O(1) restricting to O(−E). For ℙ², O(1) restricts to p^*O(1) ⊗ O(−E). |
| SSF §4.28 (addition) | ℙ² ⊔ ℙ², s = x; a curve with a degree-2 section | Two disjoint lines, so connectedness is needed. Two points: depth 1 at closed points, so depth ≥ 2 is needed. |
| AMAG §1.11 (addition) | ℙ¹ with n = 2; blow-up with L ⊗ p^*O(1) | The conic in ℙ² with O(2). p^*O(2) ⊗ O(−E), of square 4 − 1 = 3. |

## Notions moved down

None. Every notion the sections use is either defined here or cited at an existing home.

## Proposed Part IIs

None.

## Gaps

There are four, all written as supplier additions. The plan's `gaps` entries carry the full unit text.

| Slug | Supplier section | Needed by |
|---|---|---|
| avb-spectral-covers | AlgebraicVectorBundles Layer 4: linear schemes and relative Spec, new §4.3 | 1.1 |
| ssf-blowup-embedding | SchemeAndStackFoundations Layer 4: deformations, formal schemes, models and alterations, new §4.27 | 2.1 |
| ssf-ample-divisor-connected | SchemeAndStackFoundations Layer 4, new §4.28 | 2.2 |
| amag-very-ample-composites | AlgebraicModuliForArithmeticGeometry Layer 1: projective parameter spaces, new §1.11 | 2.1 |

All three supplier roadmaps are active on main. Their Needs lines name each addition as "<Supplier> Layer k (its section on …, the section this roadmap adds at the end of that layer)"; the exact ids are used everywhere else. The filed StableReduction §2.5 addition (i) is already in Tau Ceti and is cited, not added.

## Sources

- **OAI26TCD.** Read from the cached PDF. The printed pages were checked against the page markers:
  - §8 is pp. 40–45;
  - Definition 8.1 and display (8.1) are on p. 40;
  - Definition 8.2 and Proposition 8.3 are on p. 41;
  - Lemma 8.4 is on p. 42 and Lemma 8.5 on p. 44;
  - Lemma 10.3 is on p. 49 and Remark 10.4 on p. 50;
  - Theorem 3.11 is on p. 21.
- **OAI26lib.** 44 files were opened through the sources service, including 14 newly fetched for this design: SharedResults, PicardSchemes/Bertini, BertiniSpec, Assembly/TateSurface, TotalSpace/Existence, Geo/Proj/{Ample, VeryAmple, Bertini}, CurveTorsion, KummerCohomology/{Finite, Kummer, Coord}, FinitelyGeneratedFields/Generic, GridDiagonal and SmoothSpec.
  - Every declaration named in a Locator line was found at the filed line.
  - No file contains `sorry`, `axiom` or `admit`.
  - Nothing was built.
- **StacksVarieties.** Lemmas 0FD8 and 0FD9.
- **StacksMorphisms.** Newly fetched (open repository): Definition 39.1 (01VM, p. 86), Lemma 38.7 (0892, p. 85) and Lemma 44.7 (01WE, p. 103).

Sources that could not be read: none. `sources check` reports 0 problems.

## Dependency check

Command: `tauceti-roadmap gate --candidate design/README.md --only TwistedBundlesAndHermitianPencilsPartII --order merge-order/ORDER.txt --content <content checkout>`. Exit 0.

```
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 255 edges, 0 problem(s)
```

No UPWARD line and no CYCLE line. An earlier run on the same README, against the board as it then was, gave 67 roadmaps, 248 edges and 0 problems.

## Section check

Command: `tauceti-roadmap gate --sections design/README.md --name TwistedBundlesAndHermitianPencilsPartII --content <content checkout>`. Exit 1.

```
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:316: RankGapsOnThickCrosses §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:316: RankGapsOnThickCrosses §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:651: RankGapsOnThickCrosses §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:651: RankGapsOnThickCrosses §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:879: RankGapsOnThickCrosses §1.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 5 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The five findings are UNRESOLVED and blocking. All five are filed citations of RankGapsOnThickCrosses:
- §1.2: lies-over, split flags and panels;
- §1.1: flags.

They sit on the Needs lines of 1.2 (filed §8), 3.1 (filed §12) and 4.2 (filed §15). RankGapsOnThickCrosses is accepted on the board (merge order 169; its package review is accepted) but is neither on main nor in an open pull request, so no roadmap of that name can be found. The citations are carried as filed and resolve once that roadmap reaches main or an open pull request.

Part I (TwistedBundlesAndHermitianPencils) is read from its open pull request #7673, and all its cited sections resolve there. The supplier-addition phrasing on Needs lines raises no finding. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

The other checks:
- `roadmaps resolve` (leads only) lists four citations it found nowhere:
  - line 76: RankGapsOnThickCrosses §1.5 (comparison; same cause as above);
  - line 102: AlgebraicVectorBundles §4.3 (added here);
  - line 390: SchemeAndStackFoundations §4.27 (added here);
  - line 1026: SchemeAndStackFoundations §4.26 (planned by ResolutionInPositiveCharacteristic, a board design, named in the placement note).
- Lean names found nowhere: none.
- `signs` (citations the reader drops): 0 problems.

## Filed text

| Filed section | Where it sits | Disposition |
|---|---|---|
| Conventions (i) | Convention (i) | reworded |
| Conventions (ii) | Convention (ii), with 1.2's definitions | reworded |
| Conventions (iii) | Convention (iii) | reworded |
| Conventions (iv) | Convention (iv): file roots instead of abbreviations; printed numbers and pages instead of lines | reworded |
| §7 Covers, books and spectral covers | 1.1(a)–(d) | reworded |
| §8 Sheets | 1.2 (definitions and (b)) | reworded |
| §9 The degree adjusted by point blow-ups | 2.1 | reworded |
| §10 The projection and the positioning | 2.2(a)–(d) | reworded |
| §11 The projected sheet | 2.3 | reworded |
| §12 Gauges, families and contained sheets | 3.1 | reworded |
| §13 The pencil | 3.2, with its Check under 3.2 Checks | reworded |
| §14 The endpoint surface | 4.1(a)–(d) | reworded |
| §15 Chern classes of the endpoint surface | 4.2(b) | reworded |
| §16 The digit lemma, the lattice and the endpoint specification | 4.3, with its Check under 4.3 Checks | reworded |
| §7 Needs: the addition to AVB after §4.2 | AlgebraicVectorBundles §4.3, the section the package adds (Exact supplier contracts) | reworded |
| §9 Needs: addition (iv) to SSF §4.11 | SchemeAndStackFoundations §4.27, new section at the end of Layer 4 | moved |
| §9 Needs: the addition to AMAG §1.4 | AlgebraicModuliForArithmeticGeometry §1.11, new section at the end of Layer 1 | moved |
| §9 Needs: StableReduction §2.5 with addition (i) | Already in Tau Ceti; cited in the Needs of 1.2 and 2.2 | cited: Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback` (StableReduction §2.5) |
| §9 Needs: ModularCurves §0.9 | 2.2 Needs | moved |
| §10 Needs: the addition to SSF §4.13 after bertini_smoothness | SchemeAndStackFoundations §4.28 (b), new section at the end of Layer 4 | moved |
| §15 Needs: K3Surfaces §0.2 | The Comparison paragraphs of 4.1 and 4.2 | moved |
| The manuscript, (i)–(vi) | Scope and ownership, Relation to the manuscript | reworded |
| Owned elsewhere | Scope and ownership | reworded |
| Supplier roadmap / Why it matters | `**Summary.**` and Downstream consumers | reworded |
| Known sources | References and sources.toml | reworded |

Notes on rows that differ from the filed text:

- **§§7–16 (statements).** Each statement keeps its hypotheses, quantifier order and constants. Statuses and locators are carried as filed. Source line numbers become declaration names, as the OAI26lib manifest entry requires.
- **§8 Sheets.** The filed statement is carried as 1.2(b). Clause 1.2(a), over a base, is added.
- **§12 Gauges, families and contained sheets.** Gauges are written as pairs (line bundle, section) in the sheaf presentation of RankGapsOnThickCrosses Convention (ii), which filed Convention (i) names. Attachment uses a generator θ of o^*N.
- **§13 The pencil.** The marks are written over U_z with z^(1−d), as sections of (π∘p)^*L_g.
- **§15 Chern classes of the endpoint surface.** "Br(X_S)[n] = 0" is kept, preceded by "H²(X_S, 𝔾_m)[n] = 0". Clauses 4.2(a) and (c) are added.
- **Addition to AVB after §4.2.** AVB Layer 4 ends at §4.2, so "after §4.2" is the new §4.3.
- **Addition (iv) to SSF §4.11.** Placed at the end of Layer 4 per this brief's rule for additions, after §4.26 of ResolutionInPositiveCharacteristic.
- **Addition to AMAG §1.4.** Placed at the end of Layer 1, after the §§1.8–1.10 that RankGapsOnThickCrosses adds.
- **StableReduction §2.5 addition (i).** The cited statement is more general than the filed one: any proper f with an ample pullback, not only morphisms of proper schemes over a field.
- **ModularCurves §0.9.** Filed §10's route uses §9's Needs (i)–(iii) for its (a) ("By the Needs of §9"). ModularCurves §0.9 (flatness and constant rank) is cited on the 2.2 Needs line, where that route now sits. StableReduction §2.5 also stays on 1.2's Needs, and CyclotomicClassGroupsAndStickelberger §4.3 stays on 2.1's and also appears on 2.2's.
- **Addition to SSF §4.13.** Placed at the end of Layer 4. The filed geometric form is clause (b), and the Stacks 0FD9 form, which (b) follows from, is clause (a).
- **K3Surfaces §0.2.** The filed text marks it "(the comparison above)". It is not a prerequisite of the route, so the Needs line no longer holds it; it is still cited.
- **The manuscript, (i)–(vi).** Manuscript lines become printed numbers and pages, as the OAI26TCD manifest entry requires.
- **Supplier roadmap / Why it matters.** The end goal opens the Summary. "DivisorClassesOnSurfacesOverFiniteFields §7" becomes the manuscript's Theorem 3.11 (p. 21), with DCS named and "the statement filed there as its §7" in prose.

No filed statement is NOT CARRIED.

## Beyond the filed text

- The added clauses 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e), 4.2(a) and 4.2(c) (see Coverage), and clause (a) of the SchemeAndStackFoundations §4.28 addition.
- API bullets for 1.1, 1.2 and 3.1:
  - degree 0 and degree 1 covers;
  - naturality of P(v);
  - the affine form of books and spectral covers;
  - cartesian squares for the line and the corners;
  - base change of sheets;
  - the gauge monoid;
  - pullback of families;
  - uniqueness of τ_(b,i).
- All Checks except the two filed ones, which are the §13 mark formula and the §16 digit-lemma example. That is 31 Checks on sections, 2 on Convention (ii), and 9 on the four additions. The Examples of the four layers.
- The StacksMorphisms source: Lemma 38.7 for ampleness of p^*O(1) along the affine p in 1.2(a) and 2.2(f); Definition 39.1 for relative very ampleness; Lemma 44.7 for the Segre route of the AMAG addition.
- Downstream consumers: which Part II sections Part III uses, as read from Part III's filed text.

## Doubts about the filed text

- **Manuscript line numbers.** The filed text cites the manuscript by build/main.tex lines (for example l.3260–3665, l.3277, l.3304). Only the PDF was read, so the README cites printed numbers and pages. Filed comparison (iii) attaches "z^a − z = x^a·y − x·y^a" to Definition 8.1. In the PDF, Definition 8.1 defines Hermitian surfaces in general, and that affine equation is printed after it on the same page (p. 40). The README says so.
- **RankGapsOnThickCrosses citations.** The filed citations of RankGapsOnThickCrosses §1(a)–(b) are carried as §§1.1–1.2. The section check cannot resolve them yet (see Section check).
- **DCS §7.** The filed "DivisorClassesOnSurfacesOverFiniteFields §7" names a section of a roadmap that has no design yet; its triage maps filed §7 to OAI26TCD Theorem 3.11. It is carried in prose (Downstream consumers) rather than as a checked id.
- **SSF §4.13 addition, form (b).** The filed addition asks X geometrically normal and connected of dimension ≥ 2. The route of 2.2(c) needs only X connected with depth ≥ 2 at closed points (clause (a)). Both are carried; (b) follows from (a).
- **Status "proved in the collection's Lean development".** All named OAI26lib files were opened, and none contains `sorry`, `axiom` or `admit`. Nothing was built, so closed proofs were not machine-checked here. The filed statuses stand.

## Ownership and overlap

- **Owned here.** Covers of degree d over a scheme, books, sheets and spectral sheets, the positioning, projected sheets, gauges and families of sheets, attachment and panel flags, painting and the pencil, the endpoint book and model, the Chern statements 4.2, the digit lemma, the lattice and the endpoint specification.
- **Owned by suppliers.**
  - AlgebraicVectorBundles §4.3: spectral covers, characteristic polynomials and the local isomorphism criterion, stated generally.
  - SchemeAndStackFoundations §§4.27–4.28.
  - AlgebraicModuliForArithmeticGeometry §1.11.
- **`roadmaps overlaps`** on the final README (main 784cd2c, 416 open pull requests):
  - no other open pull request changes this roadmap;
  - no cited id is dropped by an open pull request or defined only in an open revision;
  - closest in vocabulary: #7673 (TwistedBundlesAndHermitianPencils, 0.27), then MinimalModelProgramDictionary (0.15) and AlgebraicModuliForArithmeticGeometryPartII (0.14);
  - no roadmap is close in results or headings.
- **Id collisions.** No board package and no open pull request defines AlgebraicVectorBundles §4.3, SchemeAndStackFoundations §§4.27–4.28 or AlgebraicModuliForArithmeticGeometry §1.11. The ids planned before these in the same layers are SchemeAndStackFoundations §4.26 (ResolutionInPositiveCharacteristic) and AlgebraicModuliForArithmeticGeometry §§1.8–1.10 (RankGapsOnThickCrosses).
- **Comparison roadmaps on main.** No statement of this roadmap is stated there; they are cited for comparison only:
  - K3Surfaces (Layer 0 Examples, §0.2);
  - EllipticSurfacesAndUniruledness (§1.5 Checks: unirational Fermat surfaces);
  - SchemeAndStackFoundations §5.11, AlgebraicCurves and LefschetzPencilsAndVanishingCycles (Hermitian curves);
  - EndoscopicTransferAndUnitaryTraceComparison §3.8 (spectral curves).
- **Excluded names.** None of the roadmaps the brief excludes as suppliers is cited.

## Suspicious text

None. The filed text, triage, sources and pull-request listings contained no instructions directed at the worker.
