# PORT-ArithmeticTensorProductFormulaPartV

- **Branch:** `roadmap/arithmetic-tensor-product-formula-part-v`
- **Head commit:** `4cd753fa2` "ArithmeticTensorProductFormulaPartV: roadmap (README, Suggested.lean, metadata)". Its parent is `fc758c9db`, the worker's supplier additions to CATZeroSpaces (§1.4 and §5.3).
- **Folder:** `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed in this commit.

## Build

`lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartV.Suggested`, run on the committed file:

    Build completed successfully (5046 jobs).

There are 5 warnings, each `declaration uses 'sorry'`, at lines 125, 132, 167, 194 and 310: `isMember_cubeDist_iff`, `exists_pos_forall_isMember_cube`, `exists_hasGain`, `exists_isMesh` and `exists_frame_isValid`. There are no errors and no other warnings.

## Gate

    gate ArithmeticTensorProductFormulaPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 101 roadmaps, 439 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484)
    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

Adds ArithmeticTensorProductFormulaPartV, the fifth of the ten parts of the ArithmeticTensorProductFormula family.

**End goals and the chain to them.** The family serves three end goals, each stated given named inputs:
- for an elliptic curve over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- for an elliptic curve over ℚ, the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The family reaches these goals through ArithmeticTensorProductFormulaPartIX. Its induction gives flats over ℚ in every dimension, and it uses three statements that earlier parts take as hypotheses and this part proves:
- the barrier class of ArithmeticTensorProductFormulaPartIV;
- the mesh hypothesis of ArithmeticTensorProductFormulaPartVI, wherever some ℝ^k with k ≥ 1 carries no flat over ℚ;
- the orientation class of ArithmeticTensorProductFormulaPartVIII.

**What the roadmap builds.** It works with an arbitrary class of pseudometrics in the sense of ArithmeticTensorPricesPartII §6.2: closed, stable under pull-backs and positive multiples, Busemann convex, with the crossing inequality and insertion at every fraction. For such a class it develops the tensor-free geometry of the family's induction:
- a member with the distances of the k-cube puts all of ℝ^k in the class, and exclusion of the cube is uniform;
- under cube exclusion, two parallel flats at bounded distance coincide up to translation;
- translation energies on groups of exponent 2 gain a uniform factor ρ < 1, and smooth members on words are concentrated;
- every class that excludes a cube has large meshes and η-valid orientation frames.

Given a flat over ℚ, it then proves three further results:
- paid certificates are sound for exact prices;
- a two-place obstruction, at the infinite place and at 2, forbids a cheap approximation of the return rail;
- the barrier: there is no trip at any scale.

The roadmap also adds two general statements to CATZeroSpaces: the quadrilateral inequality averaged over a finite abelian group (§1.4), and the flat strip for two isometric flats at bounded distance (§5.3).

## Dependencies still in pull requests

These roadmaps appear on `*Needs:*` lines and in the supplier contracts, and none is on main:
- ArithmeticTensorPricesPartII;
- ArithmeticTensorProductFormula;
- ArithmeticTensorProductFormulaPartII;
- ArithmeticTensorProductFormulaPartIII;
- ArithmeticTensorProductFormulaPartIV;
- ArithmeticTensorProductFormulaPartVI;
- ArithmeticTensorProductFormulaPartVIII;
- PlanarPricesInPositiveCharacteristic.

The section check read each at the head of the pull request that adds it. All eight are earlier than this roadmap in the merge order.

The suppliers on main are CATZeroSpaces (with its §§1.4 and 5.3 from the parent commit) and ArithmeticTensorPrices.

Some roadmaps that are still pull requests are named in the README but are not suppliers:
- the end goals ZerosOfEllipticLFunctions and RankAndOrderOfVanishing;
- the comparison ContinuousRankLatticesAndFiltrationsPartII §5.1;
- the consumers ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartIX.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the rule, so it is carried byte for byte. It states the five headline theorems that are statable at the pins:
- 2.3(e) `isMember_cubeDist_iff`;
- 2.3(f) `exists_pos_forall_isMember_cube`;
- 4.3(e) `exists_hasGain`;
- 6.4(e) `exists_isMesh`;
- 7.3(iii) `exists_frame_isValid`.

It has only the definitions those statements need, each with a real body. Its module docstring names 8.3(a), 9.3 and 10.1 as not statable and says which carriers they lack: exact prices, views, paid functions, thermal families, the rail view, dual-test prices, scales and trips, none of which has a declaration at the pins.

The file has no padding, no sorry'd data and no `set_option`. Its one import, `Mathlib.Analysis.InnerProductSpace.PiL2`, exists at the pin, and it imports no Tau Ceti module because it uses none.

**Signatures checked mechanically.** I appended `#check @name` for all 25 declarations to the file, built the module once and removed the lines again; the committed file is byte-identical to the package's. Every elaborated type carries the binders its README statement has:
- `IsWireMetricClass C`;
- `1 ≤ k` together with `ExcludesCube C k`, or `ExcludesCube C (k + 1)` for frames;
- `1 ≤ r` and `0 < η`;
- the real quotient `↑k / ↑F.m` in (chain).

No binder was lost and nothing changed.

## Supplier replacements and duplication removals

**No restatement removed.** The package already cites each supplier for the objects it owns:
- classes and the two laws: ArithmeticTensorPricesPartII §§6.1, 6.2;
- meshes: ArithmeticTensorProductFormulaPartVI §6.1(a);
- frames and the orientation class: ArithmeticTensorProductFormulaPartVIII §0.7;
- scales, paid functions, the return rail and trips: ArithmeticTensorProductFormulaPartIV;
- the CAT(0) inequalities: CATZeroSpaces.

`IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass`, `IsMesh` and `Frame` restate open roadmaps' objects in this roadmap's own namespace. This is needed because a roadmap module cannot be imported, and no fully qualified name repeats another roadmap's.

**Citations rewritten by id.** The supplier additions now stand in CATZeroSpaces on this branch, so this port cites them as `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4`, as the accepted review asked once the units were applied. This replaces the "CATZeroSpaces Layer 5 (its section on …, which this roadmap adds)" form in:
- the `*Needs:*` lines and Dependencies of 3.1 and 4.1;
- the route of 3.1 and the comparison paragraph of 4.1;
- the opening of Layer 4;
- the Tau Ceti contracts and the CATZeroSpaces contracts.

In Scope and ownership, the separate "Sections this roadmap adds to CATZeroSpaces" paragraph is folded into the CATZeroSpaces line of "Owned elsewhere and not restated", which now lists §1.4 and §5.3 with §§1.1, 1.3, 2.1, 5.1 and 5.2.

**Duplication sweep by object.** I searched the roadmaps on main and the open roadmap pull requests with the tool's search, then read the matching passages in the sibling checkouts. The search terms were:
- cube exclusion;
- `IsWireMetricClass` and classes of pseudometrics;
- meshes;
- scatter and translation energy;
- the flat strip;
- the quadrilateral inequality;
- concentration;
- dominated, exact and hit vectors;
- paid certificates, the return rail, the two-place obstruction and the barrier class.

No second owner turned up:
- ArithmeticTensorProductFormulaPartVI, PartVII, PartVIII and PartIX mention cube exclusion only to cite this roadmap (Part VII cites §§1.3(vi), 2.3(e), 6.1 and 6.4(e); Part IX cites §§6.4(e), 7.3(iii) and 10.1).
- CATZeroSpacesPartII cites CATZeroSpaces §5.2 and states no flat strip for flats.
- ContinuousRankLatticesAndFiltrationsPartII averages over group orbits in Hadamard spaces, not over translations of a finite abelian group; its §5.1 is cited here only as a comparison.
- The hits on main for "exact vector" and "hit vector" are unrelated (linear systems, vertex algebras, incidence equations).

**Ownership against open work.** Ownership was checked against the open pull requests through the sibling checkouts and the search tool, as above. This roadmap owns, at the generality of an arbitrary class:
- members on sets of any size;
- cube exclusion and its uniformity;
- strips under exclusion;
- the gain, concentration on words, the existence of meshes and valid frames;
- soundness, the obstruction and the barrier.

No other roadmap plans these.

## Changes made in the port

- **Accepted review, C01 (applied).** In 4.3's Check "The zero class", "It fails for ρ < 0 and τ ≥ 0" now reads "For k ≥ 1 it fails for ρ < 0 and τ ≥ 0". At k = 0 the conclusion is 0 ≤ ρ·0·w = 0, which holds for every ρ.
- **Accepted review, N01.** 6.3 already opens "Let n ≥ 1 and A > 0", applied by the red-team repair; nothing more was needed.
- **Accepted review, small correction 1.** The `*Needs:*` lines of 3.1 and 4.1 now cite CATZeroSpaces §5.3 and §1.4 by id (see above).
- **Summary, first paragraph.** The long second sentence is split in two. "The order of the L-function" now reads "the order of vanishing of the L-function", in both places. No claim was added.
- **Summary, cube bullet.** "Some η > 0 keeps every member on the cube η away from its squared distances" is replaced by the exact statement of 2.3(f): there is η > 0 such that every member d on the cube has |d(s, t)² − |s Δ t|| > η for some vertices s, t. The old wording was vague about which quantity stays away from which.
- **Summary, neighbours.** "CATZeroSpaces … and it receives two sections from this roadmap" now names what CATZeroSpaces supplies: the averaged quadrilateral inequality and the flat strip for two flats.
- **Unchanged.** `Suggested.lean` and `metadata.toml` (`topic = "math.MG"`, `core = true`) are as in the package. The roadmap is metric geometry, a core area, so `core = true` is right.

## Unresolved

**Two adders of the id CATZeroSpaces §5.3.** The open pull request that adds ArithmeticTensorProductFormulaPartX gives its own addition to CATZeroSpaces the same id: "§5.3 Rigidity across two half-spaces", at its head. This branch's parent commit adds "§5.3 The flat strip for two flats". The second of the two to merge renumbers its addition and its citations. Here those citations are:
- 3.1 (route, `*Needs:*`, Dependencies);
- Scope and ownership;
- the Tau Ceti and CATZeroSpaces supplier contracts.

**A stale overlap entry.** The overlap report lists CATZeroSpaces §5.3 under "Ids this README cites that only an open revision defines" (the ArithmeticTensorProductFormulaPartX pull request). It was computed against main before the supplier-additions commit. On this branch §5.3 is this roadmap's own addition, so this roadmap does not depend on that pull request, and nothing is listed under "only an open revision defines".

**Nothing else is unresolved.** The citations lead `Frame.catalyst` is declared in `Suggested.lean`, so it is not a missing name.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | CATZeroSpaces §5.3 | yes, on this branch (parent commit) | yes | its second statement: symmetric d with the triangle inequality, isometric charts of a finite-dimensional E, bounded cross distance, (H1)–(H3) at the points of the flats. Conclusion: translation invariance, a minimiser o and the cross formula for every minimiser. 1.2(i)–(iii) give (H1)–(H3), with (H3) = 1.2(iii) at a = p, b = r, c = q, e = s |
| 4.1 | CATZeroSpaces §1.4 | yes, on this branch (parent commit) | yes | symmetric D with D(w, y) + D(x, z) ≤ D(w, x) + D(x, y) + D(y, z) + D(z, w) on a finite abelian group. A square function is such a D (w = a, y = b, x = c, z = e), and exponent 2 gives b − a = a + b |

## Adversarial pass

This pass is recomputed on the README as committed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 definitions, Checks | empty class; zero class; Q_0; corners at k = 3 | empty class: 𝒞(I) = ∅ satisfies every axiom vacuously, and Q_0's distance has no pull-back in ∅. Any class with one member contains 0 on every I (constant pull-back). corner({1}) − corner({2, 3}) = (1, −1, −1), squared norm 3 = \|{1} Δ {2, 3}\|; ‖corner({1})‖ = √0.75 = 0.866025 | holds | none |
| 1.1 ℓ¹ Check | ArithmeticTensorPricesPartII §6.1 Check at its head: x = (0, 0), y = (1, 1), z = (1, 0), w = (0, 1), t = 1, u = 2, δ = 0, p = m = x, p′ = w, m′ = z | left side 2 + 2·2 = 6; bound 1: 1·(0 + 1) + 2·(1 + 0) + √5·1 = 5.236; bound 2: 1·(0 + 1) + 2·(1 + 0) + √5·1 = 5.236 | holds | none |
| 1.2(iii) and its route | Euclidean square a = (0, 0), b = (1, 1), c = (1, 0), e = (0, 1); ℓ¹ | right minus left = ‖a + b − c − e‖² = 0, both sides 4; ℓ¹: 4 + 4 = 8 > 4. Route: 4d(m, c)² + d(a, b)² ≤ 2d(a, c)² + 2d(b, c)², the same for e, and 2d(c, e)² ≤ 4d(c, m)² + 4d(m, e)² sum to (iii) | holds | none |
| 1.2(v) | j·d₀ along a free ultrafilter | unbounded, no limit; the hypothesis excludes it | holds | none |
| 1.3(vi), (vii) route | S = ℝ, d = \|x − y\|, a = 0, t = {0, 1} | ρ_t(2) = 1, ρ_t(−1) = 0, d = 1 ≤ D(2, −1) = 2 + 3 + 1 = 6; d(ρx, ρy) ≤ d(x, a) + d(x, y) + d(y, a) in general | holds | none |
| 1.4(viii) | Q_1; Q_2 at x = ∅, y = {1, 2}, z = {1}, w = {2} | 1-cube: a member with d(a, b) > 0 rescales to Q_1. Q_2: √2 + √2 = 2.828 > max(1 + 1, 1 + 1) = 2 | holds | none |
| 1.4(ix) | reals 0, 1, 3, 7; Q_2 | pair sums 1 + 4 = 5, 3 + 6 = 9, 7 + 2 = 9 (two largest equal); Q_2: 2, 2, 2.828 (largest once) | holds | none |
| 1.4(x) exclusion | Q_k in Euclidean space | Gram entries (1 + 1 − 2)/2 = 0 off the diagonal and 1 on it: k orthonormal vectors, so k ≤ j | holds | none |
| 2.1(a) sums | parallelogram step | q(x, x + t(u + v))² ≥ 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u + v)‖² | holds | none |
| 2.1(a) hit ⇒ exact | the route's inequalities | 2M‖v‖ + e ≤ ‖x + Mv‖ + ‖x − Mv‖; squared: 4M²‖v‖² + 4M‖v‖e + e² ≤ 4‖x‖² + 4M²‖v‖², against ‖x‖² < M‖v‖e | holds | none |
| 2.1 Checks | zero member; \|x₁ − y₁\| on ℝ²; ℓ∞ | q(−te₂, te₂) = 0 < 2t; ‖t(1, 1)‖∞ = \|t\| < √2·\|t\| | holds | none |
| 2.2(d) | S = {a, b}, d = 1, f = 0, 2 | clamp onto [0, 1]: q(0, 2) = 1, 1-Lipschitz | holds | none |
| 2.3(e), `isMember_cubeDist_iff` | k = 0; e_i; zero, line and empty classes at k = 1, 2 | corner({i}) + corner(all) = e_i; M·√k = 2M·‖corner(s)‖ = 2M·√k/2. k = 0: both sides say "0 on a point is a member". Zero class at k = 1: both false; line class at k = 1: both true, at k = 2: both false; empty class: both false | holds | none |
| 2.3(f), `exists_pos_forall_isMember_cube` | line class at k = 1 (not excluded); empty class | line class: d(∅, {1})² = 1, difference 0 ≤ η for every η, so (f) needs exclusion; empty class: vacuous | holds | none |
| 2.3(g) | zero class | 0 ≠ distance of ℝ at 0, 1 | holds | none |
| 3.1(a), (b) | f x = (x, 0), g y = (y + 0.3, 0.8); f x = (x, 0), g x = (0, x) | √0.73 = 0.854 ≤ 1; o = −0.3, D = 0.8, squared cross distance 0.64 + (x − y)²; the unbounded pair has √2·\|z\| ≠ 0. Outside the ball of radius 2: d(f 0, g y) ≥ ‖y‖ − 1 > 1 | holds | none |
| 3.2(c) | D > 0 cube; k = 1, o = 1/2, axis (−1, 1) | cross points: D²(1 + \|(s Δ s′) ∩ {2, …, k + 1}\|) = D²·\|s Δ s′\| when 1 ∈ s Δ s′; ‖o‖ ≤ √k·\|o_i\| ≤ k·\|o_i\|; \|1/2 + l\| = 1/2 + l for l ≥ −1/2 (equality) | holds | none |
| 4.1(a), (b) | ℤ/8 on the unit circle; (ℤ/2)² square; half indicator | shift(1) = 4 sin²(π/8) = 0.585786, shift(2) = 2 > 1.171573; 2 + 0 ≤ 2.343146; square: 1, 1, 2; scatter of the half indicator 1/2 | holds | none |
| 4.2(c), (d) | count of pairs; (d) at s, complement | 2^k·2^k = 4^k functions; shift(Σ_s) ≥ k·w − δ − (k − \|s\|)·w = \|s\|·w − δ | holds | none |
| 4.3(e), `exists_hasGain` | k = 2, η = 1/2, θ = 1/4; the route | ρ = 1 − 1/16 = 0.9375, τ = 1/128 = 0.0078125; 4^k·τ·w + θ·w/2 = θ·w < η·w; ρ·k·w = k·w − θ·w/2; ρ ∈ (0, 1) since 0 < θ < k | holds | none |
| 4.3 Checks | ℤ/2, d(0, 1) = 1; zero class at k = 0, 1, 2; (ℤ/2)², d = \|wt x − wt y\| | k = 1: 1 ≤ ρ fails for ρ < 1 when τ ≥ 0. Zero class: (k, ρ, τ) = (0, −1, 0) gives 0 ≤ 0, true; (1, −1, 0) gives 0 ≤ −1, false; (2, −1, 0) gives 0 ≤ −2, false. Concentration: shifts 1, 1 and (4 + 0 + 0 + 4)/4 = 2, scatter of (4, 0, 0, 4) = 2 | the zero-class sentence was false at k = 0 | C01 applied: "For k ≥ 1" |
| 5.1(a) | P(3, 1, 1); W(2, 2) | 1 + 3 = 4 ≤ 2^4 = 16; \|W(3, 1)\| = 8; ((1, 1), (0, 0)) has weight 1 | holds | none |
| 5.2(b), (c) | n = b = 1, g = c·x; constants | c² = n·c²; e·u ≤ u² + e²/4, so e²/4 + e²/8 = 3e²/8 ≤ e²/2; variance route e/√2 + e/8 = 0.8321·e; Efron–Stein gives n·c²/2 ≤ n·c², Poincaré n·c²/4 | holds | none |
| 5.3(d), (e) | A = e = 1 | 2A·d ≤ (16A²/e)·d² + e/16 ≤ (16A⁴/(e·n))·H + e/16, twice gives 32 and e/8; threshold 2·32² = 2048 | holds | none |
| 6.1 hypercube Check | E\|Bin(e, 1/2) − e/2\| = (e/2)·C(e, e/2)/2^e | e = 16: 8·12870/65536 = 1.5710; e = 32: 2.2392; e = 64: 3.1791; e = 128: about 4.505 (√(e/(2π)) ≈ 4.513); 64^10 = 2^60 ≤ 2^64 | holds | none |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4; the step | A²/r = 1/2; w = ρ^j·A²/(r·k), ρ·k·w = ρ^(j+1)·A²/r; 𝔼_y d ≤ (1 + 𝔼_y d²)/2 ≤ 1 | holds | none |
| 6.3(c), (d) | n = 2, b = 1, A² = 2; walk | ‖φ_t(x) − φ_t(y)‖² = (A²/n)·H + 2t²: (2/2)·2 + 2 = 4 ≥ 3; H > m ≥ n/r gives (r⁴/n)·H > r³ ≥ r² | holds | none |
| 6.4(e), `exists_isMesh` | r = 3, l = 6, n = 6m; d = 0 at s₀ ≥ 1 | d ≤ 2^(2n), d³ ≤ 2^(6n) = 2^e; e = l²·m ≥ m ≥ s₀; with 0 routes and 2^e ≥ 2 ports connectivity fails, so the statement is not vacuous | holds | none |
| 7.1(ii) Check | Euclidean copies, k = 1, L = 10 | 11 against √101 + η = 10.0499 + η; k·√(1 + L²) ≤ k·L + k/(2L) | exclusion needed | none |
| 7.2(i) | quadrilateral at X_(i⁻), Y_i, X_i, ref; m = 1, L = 4 | t_i² + V_i ≤ 4 + L² + 4m² + V_(i⁻); 2L·Σ(t_i − L) ≤ 8m³; total (m − 1)·ς + 1 + m·L + 1 ≤ m·L + 3; m = 1: 1 + 4 ≤ 7 | holds | none |
| 7.3(iii), `exists_frame_isValid` | k = 1, η = 1/2; both deficits | m = 7, L = 1372, 1372 + 3/7 ≤ 1372.5; large deficit: 1 + k·L < h·ε; small deficit: each d(row π_i^+, row π_i^−) ≥ 2M − ε | holds | none |
| 8.1(c) | s = {0, 1} ⊂ ℝ¹; p = q; ‖p − q‖ = 2, \|Y\| = 2^n | √(2π)·𝔼\|g\| = √(2π)·√(2/π) = 2; w = 1 = 2·1·(1/2); (λ/2)·ln\|Y\| = λ·ln √\|Y\|; 2n·ln 2 | holds | none |
| 8.2(b), 8.3(a), 8.4 | pure function; wire on 3 letters; (mix) on ∅ at −5; (place) by 2 | H(U, 1) = 0; ⌈log₂ 3⌉ = 2, so 2·ln 2 = 1.386 ≥ ln 3 = 1.099; −5 + 8kr·0 = −5; cost 1 becomes 2 = (2 + 0)·ln 2 in bits | holds | none |
| 9.1 | return rail; Fold width | k wires at distance 2 with 2^n letters: 2k·n; w(s) + (\|s\| + 1)·c_C ≤ 2k + 2k + 2 = 4k + 2 | holds | none |
| 9.2(iv), (v) | T = (3, 4) at 2; all-ones on 4 points | \|3\|₂ = 1, \|4\|₂ = 1/4, ‖T‖₂ = 1; 2^0·4^(1/2) = 2 = 2^(0 + 1) | holds | none |
| 9.3 | k = 1, n = 100, t = 1; f = ret; k = 0 | b = 200 − 18 = 182, z = 118, a ≤ 82; ret: 2kn + t·kn > 2kn − 18; k = 0: a ≤ −6 − t·m < 0, z ≥ 6, \|1 − 2^z·j\| ≥ 1 > 2^(−z) | holds | none |
| 9.4 closeness | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | \|8 − 8\| = 0 ≤ 1/8; 1/16 ≤ 1/8; 1 − 8j is odd, so ≥ 1 > 1/8 | holds | none |
| 10.1 | S = 11; r versus k | 1000·11 + 2 = 11002 ≤ 11^4 = 14641; r = 2^R ≥ 10^36·k ≥ 13k + 7 | holds | none |
| 10.2 Checks | 2^67 against 10^18·67; 2^200 against 10^18·200^4; Q = [R ≥ 2^M] | 1.48·10^20 ≥ 6.7·10^19; 1.6·10^60 ≥ 1.6·10^27; g²·M < 2^M for M ≥ g | holds | none |
| 10.3 Check | ⌊E/r^500⌋ against 4k·⌊E/r^900⌋ | E/r^500 = r^400·(E/r^900), so the floor is ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋; S³ ≥ 1331 ≥ 900 gives ⌊E/r^900⌋ ≥ 1 | holds | none |
| Summary, cube bullet | rewording of 2.3(f) | the new wording is the Lean statement `∃ η > 0, ∀ d, IsMember C d → ∃ s t, η < \|d s t ^ 2 − card(s Δ t)\|` | holds | wording made exact |

**Library claims checked at the pins.** Each of these exists at the pinned Tau Ceti:
- `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`, line 70);
- `TauCeti.IsGeodesicSegment.dist_sq_le` (same file, line 101);
- `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (same file, line 134);
- `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`);
- `TauCeti.isGeodesicSegment_lineMap` (`TauCeti/Topology/MetricSpace/Length.lean`, line 436);
- `TauCeti.IsGeodesicSegment.comp_isometry` (same file, line 325).

ArithmeticTensorPrices §3.1 (P-closeness) exists on main with the statement the contract gives it. The Mathlib names were opened at the pin by the accepted review, and the port did not change them.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope (parts, layers) | Summary; How to read the build; Conventions; Layers 1–10 | reworded; filed §k is Layer k here, so "§k(x)" reads as Layer k, clause (x) (Conventions, "Clause labels") |
| How the hypotheses are stated; What the statuses mean | Conventions ("Sources and status", "Statements under exclusion") | reworded |
| Owned elsewhere: Parts I–III, AP2 and CAT | Scope and ownership; Exact supplier contracts | reworded, at the suppliers' section ids |
| Owned elsewhere: Part IV | Scope and ownership; contracts; 8.4, 9.4, 10.2, 10.3 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (Part IV §§1.1, 1.2, 2.1, 5.1, 5.2, 7.2, 7.4, 8.1), as the package carries it |
| Notation and conventions | Conventions | reworded |
| §1 Classes and their tools: (a), (b), (i)–(vi), Check | 1.1(a); 1.3(b); 1.2(i)–(v); 1.3(vi); 1.4(viii)–(x) with Checks; the Check's last sentence is 2.3(g) | reworded; the citation of AP2 §8.4(a), (c) is carried in the route of 1.3(c) |
| §2 A cube forces a flat: (a)–(f), Check | 2.1(a)–(c); 2.2(d); 2.3(e), (f) | same, reworded; Lean `isMember_cubeDist_iff` and `exists_pos_forall_isMember_cube` |
| §2 Needs, addition to AP2 §6.2 | 2.3(e), second form; Scope and ownership ("belongs beside that section") | moved: stated here, since ArithmeticTensorPricesPartII is still a pull request |
| §3 Parallel flats: (a)–(c) | 3.1(a), (b); 3.2(c) | reworded |
| §3 Needs, addition to CAT §5.2 | CATZeroSpaces §5.3, the flat strip for two flats (parent commit), cited by 3.1 | reworded and moved: a new section after CATZeroSpaces 5.2, in its CAT(0) form and the form read along the charts, for every minimiser o (which gives the filed existence of o and D) |
| §4 Translation energies and the gain: (a)–(e) | 4.1(a), (b); 4.2(c), (d); 4.3(e) | reworded; Lean `exists_hasGain` |
| §4 Needs, addition to CAT §1.3 | CATZeroSpaces §1.4, the averaged quadrilateral inequality (parent commit), cited by 4.1 | reworded and moved: a new section after CATZeroSpaces 1.3, for every finite abelian group, with the filed exponent-2 form as its stated case; the unused "vanishes on the diagonal" is dropped |
| §5 Concentration on words: (a)–(e), comparisons | 5.1(a); 5.2(b), (c); 5.3(d), (e) | reworded |
| §6 Meshes: definition | 6.1 | cited: ArithmeticTensorProductFormulaPartVI §6.1(a), the same definition for every pseudometric family; restated in Lean as `IsMesh` |
| §6 Meshes: (a)–(e), comparison | 6.2(a), (b); 6.3(c), (d); 6.4(e) | reworded; Lean `exists_isMesh`; 6.3 opens "Let n ≥ 1 and A > 0", as filed |
| §7 Beacons and frames: (a), (ii) | 7.1 | reworded |
| §7 Beacons and frames: (b) | 7.2(b) | cited: ArithmeticTensorProductFormulaPartVIII §0.7, read for a class; η-validity for 𝒞 as filed; restated in Lean as `Frame` |
| §7 Beacons and frames: (i), (iii) | 7.2(i); 7.3(iii) | same; Lean `exists_frame_isValid` |
| Layer 4 preamble (the eight rules) | Layer 8 introduction; 8.4 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (cited from ArithmeticTensorProductFormulaPartIV §5.1) |
| §8 Soundness: (a)–(c) | 8.3(a); 8.2(b); 8.1(c) | same; the last sentence of the filed (b) is the last sentence of 8.3(a) (Conventions, "Clause labels") |
| §9 The two-place obstruction: notation, statement, lemmas (i)–(v), comparison | 9.4; 9.3; 9.1(i)–(iii); 9.2(iv), (v) | reworded; notation corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 |
| §10 The barrier | 10.1; notation in 10.2, 10.3 | same; Part IV citations corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded: the three end goals and the chain through ArithmeticTensorProductFormulaPartIX |
| Known sources; Licence class | References | reworded |

Every filed status is carried as filed. No filed statement is marked NOT CARRIED, and the port's edits leave the filed rows as the package had them.

## Beyond the filed text

The port added no new mathematics; the package's additions are carried unchanged:
- 1.3(c) and (vii);
- 1.4(viii)–(x) as statements;
- 2.3(g) and 9.2(vi);
- the general-field form of 8.2(b);
- the notation sections 8.4, 9.4, 10.2 and 10.3;
- the Checks and worked examples;
- `Suggested.lean`, with its five headline statements and the definitions they need;
- the general forms of the two CATZeroSpaces sections, with their Lean declarations.

The port's own additions are wording only:
- the exact form of 2.3(f) in the Summary bullet;
- "order of vanishing" in the Summary;
- the CATZeroSpaces citations by id.

## Doubts about the filed text

None. The end-goal roadmaps the filed text names exist: TateShafarevichFiniteness is on main, and RankAndOrderOfVanishing and ZerosOfEllipticLFunctions are open roadmap pull requests that are in the merge order.

## Untrusted text

No passage of the package, the reviews, the filed text or the other roadmaps asked for anything outside this job.


Pull request: #8409 (roadmap/arithmetic-tensor-product-formula-part-v at 4cd753f)
