# Triage report: TARGET-LiftedTorsionGridInterpolationPartII (board issue #46057)

Verdict: **part-ii**, name LiftedTorsionGridInterpolationPartII, base LiftedTorsionGridInterpolation.
Brief: `packages/LiftedTorsionGridInterpolationPartII/target.md`.

## What was read

- The whole filed text (`packages/LiftedTorsionGridInterpolationPartII/filed.md`): sixteen sections, Layer 1
  §§1–5, Layer 2 §§6–12, Layer 3 §§13–15, §16 the manuscript.
- The filed text of Part I (#46056), which another worker is triaging in parallel (its board folder held
  `filed.md` and `sources.toml` and no brief when I read it), for the sections this part cites: §1 (values),
  §2 (filtrations, soft filtrations, Fr, packs, hardening), §8 (the order O), §§9–10, 12–16 (sheets, the clean
  class, sparse integration, centre and crystal filtrations, quads and tiles, stones, effects). Every Part I
  notion this part uses is defined there under the name this part uses.
- The filed text of Part III (#46830), as data: it cites this part at §§1, 8 (spans), 9(a), 12(a)–(c),
  13(a)–(b), 14(d), 15(e) and §16, and constructs Frobenius data (this part's §13(a)) from
  EllipticCurveEnvironmentsPartVI §2 given the class of place data.
- Supplier texts on the board's main: EllipticCurveEnvironments `README.md` (package; content PR #9292),
  EllipticCurveEnvironmentsPartII and PartIII `design/README.md`, EllipticCurveEnvironmentsPartVI `target.md`
  and `filed.md`.

## Consolidation (step 0)

Compared by object with every open target and design listed in the brief of this job.

- Board issue search (open issues, phrase in body): "Frobenius data" → this family's three parts plus #45670
  (AbelianDualityOnToriPartII, Frobenius of group schemes), #47125 (FrobeniusShearsOnGridsPartIV), #46270,
  #46177, #37799, all other objects; "river", "wrap of degree", "Newton lifting", "approximate logarithm",
  "multiplicative integration", "bubbly", "correction factor" → only #46056, #46057, #46830 (and #46660 for
  "approximate logarithm", a different notion of flags); "Crystal/" → CrystalsAndSyntomicWindows designs
  (crystalline cohomology, unrelated) and FrobeniusShearsOnGrids II–IV plus this family.
- FrobeniusShearsOnGrids II–IV restate other files of the same folder (Crystal/Litmus, Seal, Breeze, Whirl,
  Maneuver, Mesh, Sole, Occlusion, Duet, Wire and others), on the internal master grid; Part IV §2's Frobenius
  "of a focused place on the internal master grid" builds on LiftedTorsionGridInterpolationPartIII §6 and Part
  I §8, not on this part. Its `ice` (Crystal/Whirl) is a homonym of this part's ice_i (brief C3).
- EllipticCurveEnvironmentsPartVI owns halos, buoys, interpolation on standard discs and the characteristic
  relation of a Frobenius element (its 2.2(e)); this part applies those and takes Frobenius data as
  hypotheses. Its brief lists this part as a consumer. No overlap of theory.

No merge.

## Ownership (step 1)

- `roadmaps grep --fixed -i` over main and every open head, eleven phrases: "RankCircuits/Crystal",
  "LiftedTorsionGridInterpolation", "approximately additive", "Rain.lean", "Bubbles.lean", "Winter.lean" →
  no match (two substring hits for "Rain.lean": `AR/Refrain.lean` and a `Grain.lean`, other files); "Crystal/" → only
  KLR/Kac–Moody crystals and crystalline cohomology; "Meander" → Lévy meanders, Hilbert precursor; "Newton
  lift" → MassFormula Layer 1 (Newton iteration for a root of a one-variable polynomial over a Henselian DVR,
  with an estimate; no budgets, no curve) and a Caraiani–Newton citation; "Frobenius data" (189 lines) and
  "test prime" (55 lines) → other objects (prismatic, p-adic Langlands, Serre modularity, subspace theorem).
- Main checkout grep of all READMEs: "RankCircuits/Crystal", "LiftedTorsion", "approximately additive" → 0.
- `roadmaps overlaps EllipticCurveEnvironments` (the family's base on an open PR): no roadmap close in results
  or headings.
- Libraries: Tau Ceti has the ring form of lifting the exponent (`TauCeti.exists_pow_sub_one_eq_mul_unit`,
  `TauCeti.associated_pow_sub_one`), Hensel lifting of nonsingular points on Weierstrass curves
  (`WeierstrassCurve.Affine.exists_nonsingular_residue_eq`) and the adjoint law of the Weil pairing for
  isogenies over separably closed fields (`TauCeti.Isogeny.weilPairing_eq_weilPairing_dual`). None states this
  part's objects; all three are comparisons, as the filing says.

Not a duplicate.

## Part II (step 2)

The part instantiates Part I's sheet at a test prime, proves Part I's two classes for it, and builds the local
and Frobenius tools on Part I's filtrations: it continues Part I in the same direction and starts where Part I
stops. Part I is not on main or in a PR; precedents for a Part II of a board-only base are
AnalyticRankFromPrimeSumsPartII and SimultaneousGaussianFramesPartII.

## Generality (step 3)

The Lean states everything at a test datum (`Rain J`). The filed statements stay final targets; three general
forms are added (brief G1–G3):

- G1: Newton lifting (1.5) at every place over a good prime of a theta model and any s with 0 < v(s) < 1. The
  filed route uses only v(2) = v(4a³ + 27b²) = 1 and EllipticCurveEnvironmentsPartII 2.7(c)–(d); "good" is
  EllipticCurveEnvironments 4.11 (p ≥ 5, p ∤ 4a³ + 27b²). At a bad prime Δ⁻¹ ∉ B_0 and the step is not
  integral.
- G2: v(x^n − 1) = v(n)·v(x − 1) for a non-archimedean absolute value with 0 < v(p) < 1 and
  v(x − 1)^(p−1) < v(p), from `TauCeti.exists_pow_sub_one_eq_mul_unit` on the valuation ring. Sharp at
  x = a primitive p-th root of unity. Searched Mathlib and Tau Ceti for an equality of norms or absolute values
  of x^n − 1 (patterns `pow_sub_one` with norm/valuation, `multiplicity_pow_sub_pow`): only upper bounds
  (`TauCeti.norm_pow_sub_one_le_norm_sub_one`, Tau Ceti Analysis/Normed/Ring/Ultra.lean), cyclotomic norms
  (Mathlib NumberTheory/Cyclotomic/PrimitiveRoots.lean) and the natural-number and prime-element forms.
- G3: the adjunction of 3.13(d) holds for any bicharacter on an abelian group with an additive bijection π
  satisfying π² = τπ − q and χ(πx, πy) = χ(x, y)^q; the filed route is exactly this argument. Instance at
  every level n | N: q is prime to N (EllipticCurveEnvironments 4.13(d)) and χ_n takes values in K for
  G_n ⊆ full (4.13(b), (d)). Mathlib `LinearMap.IsAdjointPair` states the conclusion.

## Suppliers (step 5)

Every filed citation of a supplier was checked against the supplier's own text, and the id map is in brief C2:

- EllipticCurveEnvironments README (ids 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14; minor = filed §): χ_n at 1.3(c);
  slope m at 3.8(d); chord slopes at 3.9(a); the action of automorphisms at 3.10(c)–(d); bad primes at 4.12;
  jobs, test primes, main/full, b_J of order d⁸ with n·b_J ∉ main for 1 ≤ |n| ≤ d³ at 4.13(c)–(d).
- EllipticCurveEnvironmentsPartII design: 2.7(a) (ρ_w and its laws), 2.7(b) (|x|, |y| ≤ 1 where ρ = 1;
  ultrametric law), 2.7(c) (slope bound, coordinate distances, √|Δ|·ρ(P − Q) ≤ max distance), 2.7(d) (x
  surjective, |Δ|_w = 1 at good p); 4.14(a)–(d) (N_w, standard places and s_w = 1, δ = ρ at standard places,
  |ψ_z(u)| = δ·exp N); 4.15(b) (weights, W = 1 at torsion); 1.2(e) (the section f ∈ S(2, a + b)); 3.11(d).
- EllipticCurveEnvironmentsPartIII design: 1.1(e) (ρ = 1 on nonzero G_n when |n| = 1), 1.1(f) (ρ(nP) =
  |n|ρ(P) when ρ⁴ < 1/p), 1.2(c) (the grid maximum principle), 1.2(e) (flat sections that fill), 1.3(c) (the
  Schwarz bound for elliptic functions on a disc), 2.6 (coins; |ζ(P)| ≤ coin⁶ on G_N).
- EllipticCurveEnvironmentsPartVI filed text and brief (ids 1.1, 2.2, 3.3): 1.1(d)(iii) buoys (ρ = δ = 1 at
  test primes), 3.3(g) halos (beam form, halo(x, b, 0) = 1), 3.3(h)(ii), (vi), 3.3(i) (interpolation on a
  standard disc with |c_i| ≤ A/r^i and error A(ρ/r)^n), "Notation". It does not cite this part (no cycle).
- Content main: EllipticCurves §1.10 (formal group), §1.12 (Frobenius in End), §4.2 (reduction filtration),
  Layer 2 (Weil pairing); PrimitivePrimeDivisors §1.4 (exact valuations). All for comparison.
- Merge order: EllipticCurveEnvironments 93, PartII 173, LocalDifferentsThroughEmbeddings 638, PartIII 639;
  Part I, PartVI and this part have no line.

The filing asks no supplier for an addition.

## Sources (step 6)

- OAI26BSD (manuscript PDF at commit 25d68c0, author-page, certified). Checked: §4.10 heading on p. 272
  (OAI26BSD line 13490), §4.10.1 on pp. 272–273 (line 13497; the bilinear pairing Θ(x + y)/(Θ(x)Θ(y)) by the
  theorem of the cube, line 13500; the law P(αx, y) = P(x, α∨y), line 13510, p. 273), Definition 4.112
  (line 13515, p. 273), Theorem 4.113 (line 13554, p. 274), §4.10.2 (line 13585, p. 274), §4.10.3 and
  Definition 4.115 (lines 13689, 13693, p. 276), Definition 4.116 (line 13709, p. 277), Theorem 4.121
  (line 14178, p. 286). Printed page = page position (running heads at lines 13456, 13505). The filed §16
  describes these correctly. One further difference for the closing section (brief C8): §4.10.1 fixes the
  auxiliary point with order prime to the level and divisible by two primes (line 13511), while the job's
  pin has order d⁸.
- OAI26lib: the fifteen files and EC/Phase.lean, fetched through the service (author-page). Declarations
  listed with a script; file line = extraction label − 4. Every filed locator matches, for example
  Rain.lean `Rain` :13, instances :125 and :137, `pin` :151; Basin.lean `bezout` :37, `step` :78, `basin`
  :131; Meander.lean `Span` :23, `Path` :31, `River` :41, `spring` :57, `reduced` :195; Frost.lean
  `Frost.effect` :98; Bubbles.lean `foam_collect` :177; Winter.lean `Winter` :21, `dual` :150; Ice.lean
  `effect` :73; Rime.lean `bridge` :141, `join` :168. No `sorry`, `axiom`, `admit` or `native_decide` in the
  fifteen files. Their imports are covered: Crystal/Algebra, Burst, Current, Effect, Primitive, SumMist are Part
  I's files; EC/Torus, Bichar, Monomial (EllipticCurveEnvironments), EC/Zeta, Ratio, Good
  (EllipticCurveEnvironmentsPartII), EC/Sampling, Coin (PartIII), EC/HaloJob, Guard, DiskInterpolation
  (PartVI).
- Statements read in the Lean: `Winter` has six fields (σ, tr, hasse, frost, char, kummer) as filed in §13(a);
  `Path`/`River` match §8(a); `reduced` matches §8(f) (crystal filtration of the pin at depth U², budget U^50);
  `foam_collect` matches §10(e) (depths n + 1 + 8, budget n((n + 1)D + 6)); `bridge` and `join` match §15(d)–(e)
  (y ∈ E.level J.d, depth 24n + n, budgets d′ + U^100 and (i, jq + l + U^110)).
- `packages/LiftedTorsionGridInterpolationPartII/sources.toml`: OAI26BSD and OAI26lib, with authors, title,
  year and version notes added by hand; `sources check`: 0 problems. No needs-references file: nothing is
  missing.

## Spot checks of the filed mathematics

- 1.5(a): expanded Δ·[c_x(3x² + α) + c_e(x³ + αx + β)] term by term; it equals 4α³ + 27β² = Δ. The update
  err(x′, y′) = err²·(c_e + (3x − c_x·err)c_x² − c_y²) follows from the identity.
- 2.6(a): with m(x − u) = y − w and m(y + w) = x² + xu + u² + α, f(x − u) + g(y + w) reduces to
  c_x(3x² + α) − 2y·c_y, which is 1 on the curve.
- 1.5(d): i = ⌊log₂ n⌋ gives 2n < 2^(i+2) ≤ 16·2^i and 8^i ≤ n³.
- 1.4(c): the zoom step has value ε^(16i−16)ρ(P)² < ε^(16i) for wet P; the zoom's defect has value
  < ε^(16i+16), stronger than the filed depth 16i + 8.
- Budgets with U ≥ 100: 2.8(b) U^15 ≤ U^16; 2.8(c) (4U⁴ + 5)U^16 ≤ U^22, 2U^22 + 2U^16 ≤ U^24, U^27 ≤ U^30;
  2.8(d) U²(U^30 + 6) ≤ U^36; 2.8(f) the four sums ≤ U^40, U^45, U^50, U^50; 2.9(c) ≤ U^60; 2.11(c)
  U²(2U² + 8) ≤ U^10; 3.14(c) (1 + 2√U)² ≤ 9U so 54U² + 3 ≤ U^20; 3.14(d) ≤ U^100; 3.15(d), (e) as filed.
- 3.13(c): u = σ(c)/c^q is bubbly, v(u^d − 1) = v(u − 1) since v(d) = 1, and u^d = 1, so u = 1.
- 3.15(b): τ² + 1 ≤ 4q and q ≥ 11 give |τ| < 2√q < q − 1, so 2 < N = q + 1 − τ < 2q, and q | N forces N = q.
- 2.10(a) through the library: c = (x − 1)^(q−1)/q has value < ε^(8q−24) ≤ 1, and q(x − 1)c = (x − 1)^q.

No error found.

## Suspicious text

None. The filed text, the sibling filings and the fetched files contain no instruction addressed to the
triage.

## Tooling notes

- `roadmaps grep` runs exceed two minutes each; run in the background, one phrase per call.
- The sources cache holds tens of thousands of files; a plain grep over it times out. Fetch through the service
  (it prints the text path) instead.
