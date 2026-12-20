# DESIGN-LogVolumesOfLabelledMatricesAndTheirModels: design report

**Deliverables.** `packages/LogVolumesOfLabelledMatricesAndTheirModels/design/README.md`, `packages/LogVolumesOfLabelledMatricesAndTheirModels/design/plan.json` and `packages/LogVolumesOfLabelledMatricesAndTheirModels/sources.toml`. The plan has 8 layers, 30 targets, 69 tests and 0 gaps; the worker's validator (`lanes.design.validate_plan`) returns no problems, and `design_summary` prints "8 layers, 30 targets, 69 tests, 0 gaps".

## What the design covers

The whole filed scope (§§1–5 of board issue #39802) is planned; nothing is left to another roadmap except what the brief already put outside (Part II, existence of families, Gaussian and adelic models).

- **Layer 1** (balanced maps, variables, splittings): 1.1 balanced maps with the fibre criterion in both directions; 1.2 variables of finitely many coordinates, the action of 𝒢 and the criterion for renamings; 1.3 splittings of an alphabet into two halves, two renamings acting as one, and relabelling renamings g_D.
- **Layer 2** (counting probability): 2.1 uniform variables; 2.2 independence, with fresh uniform variables on alphabets with infinite size classes; 2.3 moving and combining; 2.4 group-valued variables; 2.5 copies of variables; 2.6 the comparison with Mathlib's `Measure.infinitePi` and `IndepFun` (G2 of the brief), proved in both directions.
- **Layer 3** (coefficient paths): 3.1 coefficient paths x_ξ as filtrations of EntropyProfilesAndGaussianModels, dilation by every c ≥ 0, injectivity, one-coordinate decomposition, blocks; 3.2 var(ξ) = ‖x_ξ‖²; 3.3 unit pairs, rotations (= weighted copy sums T_W for positive weights, a copy for a zero weight); 3.4 the monoid S; 3.5 relabelling laws.
- **Layer 4**: labels, frames, convexity in the labels, the exponential value L.
- **Layer 5**: row masses, Hadamard sizes, weights and orders, the product inequality, all from Mathlib (G3).
- **Layer 6**: convex log volumes (on DimensionModulesAndDefinableSubspacesPartII §13.1), raising, pair values and orders, homogeneity and the tail bounds.
- **Layer 7**: families of log volumes at all primes, with local coefficients in any commutative 𝓞_K-algebras (G4), and the sharp product inequality from a family.
- **Layer 8**: realisation by lattices, convexity of realised values, and the action of ℝ × S, with uniqueness (G5).

## Decisions

- **DimensionModulesAndDefinableSubspacesPartII is cited although it is not in the merge order.** Layers 6 and 8 rest on its §§10.2, 13.1, 13.3, 13.4 and 13.5 (log-volume functions, their calculus, completion, realisation, action). It is a board design (DESIGN at 0c95bef, repaired by FIX-DESIGN~2 at f96ef6e, under its second review); it is not on main, not an open pull request and not in `ORDER.txt`, so it is not in the brief's list of consumable roadmaps. I cite it anyway, for these reasons:
  - its README names this roadmap's subject as its downstream consumer ("convex log volumes … are log-volume functions with further laws … use 10.2, 13.1–13.3, 13.4, 13.5");
  - restating log-volume functions, the calculus of formulas and the completion here would give a second owner of its Layer 13 and Layer 10, and once it is accepted the intake places it right after its last supplier (DimensionModulesAndDefinableSubspaces, position 10), far before this roadmap;
  - the triage brief planned T3 and T5 on it and asked for this roadmap to come after it.

  I checked that the FIX round did not change Layer 13 or 10.2 (diff of 0c95bef against f96ef6e: only Conventions, a Check of 12.1/12.5, consumers and scope changed). The dependency check does not see this edge (the name is unknown to `ORDER.txt` and main), so it prints no note; the merge-order paragraph below names it. If the reviewer holds that a board design outside the order is not citable, the alternative is to move 6.1–6.4 onto a self-contained axiom list and Layer 8 to Part II; I judged that worse (two owners of the same definitions).
- **EntropyProfilesAndGaussianModels owns the sample space** (G1): coordinate alphabets, renamings and 𝒢, conjugacy (§2.3), renamings from permutations (§2.4), paths and their operations (§§4.1–4.5), copies and T_W (§4.7), norms (§§5.2, 5.4, 5.5). Nothing of these is restated. The filed one-letter coordinates (q = 1) are omitted, as EntropyProfilesAndGaussianModels asks s(n) ≥ 2; they change no variable, path or variance.
- **Generality.** Layers 1–2 and 3.1–3.2 hold on every coordinate alphabet. The existence clauses need *infinite size classes* (every occurring size occurs infinitely often), and the clauses that prescribe the value type α need #α to be a product of sizes ("alphabet product"). The two-copy splitting of the filing is generalised to any *splitting* (two size-preserving injections with disjoint images covering N), which exists iff the size classes are infinite (1.3(a)). Labels, symmetries and log volumes are relative to a fixed splitting; the mixed alphabet with τ_a(m, l) = (m, 2l + a) is the instance.
- **Rotations with a zero weight** are defined here as c_0·C_(τ_0) + c_1·C_(τ_1) with the dilation by 0 read as zero (3.1); for positive weights this is T_W of EntropyProfilesAndGaussianModels §4.7, so no change to that roadmap is needed.
- **3.5(b), the uniform form of EntropyProfilesAndGaussianModels §4.7(a).** That section gives, for each filtration on I, some renaming r with C_ι x = r·x; the filing needs one renaming g_D for all filtrations on D. Its route already builds r from (ι, I) alone, so the uniform form is stated here as an own clause with that route. It is a quantifier swap of a statement of an open pull request, so it is planned here, not as an addition.
- **New facts proved here** (beyond the filing): the fibre criterion (1.1(c)); the splitting criterion (1.3(a)); G2 in both directions (2.6); injectivity of ξ ↦ x_ξ and the decomposition into one-step paths (3.1(b), (d)); var = ‖·‖² for real ξ (3.2); symmetries keep norms (3.4(b)); composition of copies (3.5(a)); no convex log volume over the zero ring (6.1(b)), so the filed hypothesis "O ≠ 0" in the unit clause is dropped; f(u, p) = Σβ for every invertible u (6.1(a)); pair values are 1-Lipschitz in r and orders pass to multiples (6.3); the difference in (N) lies in [0, 5] (6.4); local coefficients in any 𝓞_K-algebras and the sharp form log house(a) (Layer 7); uniqueness of Φ and val Φ(c, φ)X = val X + #ι·c (8.3, through DimensionModulesAndDefinableSubspacesPartII §13.5).
- **Name clashes** resolved as the brief asked: "coefficient path" for the filed profile, var(ξ) for Q, "row mass", "Hadamard size" for the filed size, "label" fixed as a pair, "frame" distinguished from `Order.Frame`, and "lattices" of f as a name only.
- **Acceptance headlines** (Conventions, Formal statements): 2.6, 5.4, 6.2(c), 8.3, with 2.3(b), 2.4(b), 3.3(c). None is quantified only over families or over the lower tail bound (N). The Checks exhibit inhabitants of convex log volumes (J₀ over a field, Δ_ℓ over ℤ), so 6.1–6.3 and Layer 8 are not vacuous.
- **Corrected library names.** The triage brief named `IsDedekindDomain.HeightOneSpectrum.embedding_mul_absNorm`; at the pin it is `NumberField.HeightOneSpectrum.embedding_mul_absNorm` (declared as `HeightOneSpectrum.embedding_mul_absNorm` inside `namespace NumberField`, `NumberTheory/NumberField/Completion/FinitePlace.lean`). `one_lt_absNorm` is `NumberField.HeightOneSpectrum.one_lt_absNorm` (same file).

## Filed → design numbering

The Part II target (#39820) cites the filed numbers; this is the table its design should use.

| Filed | Design |
|---|---|
| §1(a) sample space, G_I, G, criterion, action on variables | 1.2, with EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2 |
| §1(b) balanced, uniform, independent (definitions) | 1.1, 2.1, 2.2 |
| §1(c) balanced maps | 1.1 |
| §1(d) uniform variables | 2.1 |
| §1(e) independence | 2.2 |
| §1(f)(i)–(v) moving and combining | 2.3 |
| §1(f)(vi), (vii) | 2.4 |
| §1(g) profiles, dilation, zero, blocks, Q | 3.1, 3.2 |
| §1(h) copies, unit pairs, rotations, S | 1.3(b), (c), 3.3, 3.4 |
| §1(i) relabelling, g_D; variable statements | 1.3(d), 3.5; 2.5 |
| §1(j) labels, frames, convexity, L | 4.1, 4.2, 4.3 |
| G2 (brief) comparison with Mathlib | 2.6 |
| §2(a) house, mass | 5.1 |
| §2(b) size | 5.2 |
| §2(c) weights, orders | 5.3 |
| §2(d) product inequality | 5.4 |
| §3(a) convex log volume; §3(e) unit values | 6.1 |
| §3(d) raising | 6.2 |
| §3(b) pair values, orders; §3(e) pair bounds; §3(f) order laws | 6.3 |
| §3(c) homogeneous with tail bounds | 6.4 |
| §4 definition, (a) | 7.1 |
| §4(b) | 7.2 |
| §5(a) | 8.1 |
| §5(b) | 8.2 |
| §5(c) | 8.3 |

Part II's citations translate as: §1(g) → 3.1–3.2; §1(h) → 3.3–3.4; §1(j) → 4.1–4.3; §3 → Layer 6; §3(b) → 6.3; §3(c) → 6.4; §4 → Layer 7; §5 → Layer 8; §5(a) → 8.1; §5(b) → 8.2; §5(c) → 8.3.

## Adversarial pass

Values were computed by hand or with an own exact-arithmetic script (rational determinants and ranks) in the job's scratch directory; it reports "ALL OK".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(c) fibre criterion | {0,1,2,3} → {0,1} with fibres 3, 1; ℤ/6 → ℤ/3; empty domain | fibre sizes (3, 1) unequal; (2, 2, 2) equal; (0, 0) equal with γ empty | both directions hold; empty domain balanced but not onto | (b) keeps "nonempty domain"; criterion stated both ways |
| 1.1(e) cancellation | α = Fin 4, f = id, h with fibres 3, 1 | h∘f has fibres 3, 1, not balanced | hypothesis "h∘f balanced" is used | none |
| 1.2(d) renaming criterion | flip of every binary coordinate | each value depends on one coordinate; moves all coordinates | finiteness of I needed | Check |
| 1.3(a) splittings | one coordinate of size 3 among infinitely many of size 2 | τ_0(n₀) = τ_1(n₀) = n₀, images not disjoint | infinite size classes needed | Check |
| 1.3(c) two renamings | binary, g_0 = flip at 0, g_1 = 1 | k flips τ_0(0) = 0, k = g_0 | holds | Check |
| 1.3(d) relabelling | mixed alphabet, e = τ_1, D = {(0, 1)} | g_D⁻¹ω = ω∘σ with σ(0,1) = (0,3); X = ω(0,1) gives g_D·X = ω(0, 3) | holds | none |
| 2.1(c) conjugacy | ω(0) and ω(0)·ω(1) on Ω_({0,1}) | fibres (2, 2) against (3, 1) | not conjugate; second not uniform | Check |
| 2.1(a) values | uniform into the empty type | Ω nonempty, E has a value | none exists | Check |
| 2.2(a) | (ω(0), ω(0) + ω(1)); (ω(0), ω(0)) | bijection of (ℤ/2)²; fibres 2, 0, 0, 2 | independent; not independent | Check |
| 2.2(c) existence | binary alphabet, #α = 3 | 3 divides no 2^k | needs alphabet product | hypothesis added |
| 2.3(b) | single coordinate of size 2 | g·ω(0) ∈ {ω(0), 1 − ω(0)}; pair takes 2 of 4 values | fresh coordinates needed | hypothesis "infinite size classes"; Check |
| 2.3(c) | E = ω(0), Y = ω(1) in ℤ/2 | E + Y uniform, independent of ω(1) | holds | Check |
| 2.4(a) | ℤ/4, T = ω(0), U = 2ω(1); U = 2ω(0) | T + U = ω(0) + 2ω(1) uniform; 3ω(0) takes values 0, 3 | independence needed | Check |
| 2.4(b) | ℤ/4, Λ = 2ℤ/4, Λ′ = 0 | U a function of Z mod Λ with (U, Z) uniform forces #υ = 1 | consistent | Check |
| 2.6(a) | ω(0) changed at the all-zero outcome | law uniform (a point is null); not finitely dependent | finite dependence needed | Check |
| 2.6(b) converse | one coordinate of size 8, n = (4, 4), m = (2, 6) | cells 1, 3, 1, 3 = n_a m_b/8; blocks 8, 24, 8, 24 = products | construction consistent | Check |
| 3.1(c) dilation by 0 | coin, c = 0 | meet over all levels = ⊥ for t ≤ 0, empty meet ⊤ for t > 0: zero | holds at c = 0 | own definition with 0·x = zero |
| 3.1(b) injectivity | size ≥ 2 against a one-letter coordinate | one-letter coordinate never compared | needs s(n) ≥ 2 | Conventions omit one-letter coordinates |
| 3.2 var = norm² | coin; ξ = 1.5·1_m − 2·1_n, sizes 2, 3 | log 2; (9/4) log 2 + 4 log 3 = 5.9540 = ∫ t² dμ_x | holds for negative ξ | none |
| 3.3(a) unit pairs | (s, t) = (0,0), (1,3), (2,0), (0,5) | (1,0), (1/2, √3/2), (1,0), (0,1) | holds | none |
| 3.3(c) rotation keeps var | coin, c_0 ∈ {0, 0.3, 0.6, 1} | var = log 2 each; c = (1, 1) gives 2 log 2 | unit pairs needed | Check |
| 3.3(b) copy formula | c = (1, 0) | 1·C x + 0·C′x = C x + zero = C x | zero weight gives a copy | none |
| 3.4(a) | rot_c(0·x) | zero = 0·rot_c(x) | holds | none |
| 3.4 non-commuting copies | coin under copy_0 copy_1 and copy_1 copy_0 | coordinates τ_0τ_1(n) ≠ τ_1τ_0(n) | differ by a renaming (3.5(d)) | Check |
| 3.5(b) one renaming | all coefficient paths at once | renaming on finite I fixes x_(1_m), m ∉ I | finitely many paths needed | Check |
| 3.5(a) composition | e = swap of halves, ι = τ_0 | e∘τ_0 = τ_1, so C_e copy_0 = copy_1 | holds | none |
| 4.1 direction | (1) from ((x,0)) to ((x,1)), back, and to ((zero,1)) | allowed; not; not (x ≠ zero) | holds | convention witness Check |
| 4.2 common frame | ω(0) against majority of three bits | agreement probability 3/4 (not 0, 1/2 or 1) | no common frame | Check |
| 4.3(b) slope | three vectors with Σβ = 1.5 | slope 1.50629 at t = 10⁻³, 1.50006 at 10⁻⁵ | holds | Check |
| 5.1(a) | house(1/2) in ℚ | 1/2 < 1 | integrality needed | Check |
| 5.3 | ord_2(12), ord_2(3/4); ord_(1+i)(2) | 2, −2; 2 | holds | Check |
| 5.4 | 12 over ℚ with P = {2, 3}; 1 + i; 1 + √2; 2/3 | log 12 = log 12; (log 2)/2 three times; 0 = 0 < 0.8814; 0.693 > −0.405 | equality cases, strictness and integrality as stated | none |
| 5.4 integers | n = 12 in ℚ(i) | N(12) = 144, (log 144)/2 = log 12 | holds | none |
| 6.1(b) zero ring | (V1) with labels (zero, 1) and (zero, 0) | gives 1 ≤ 0 | no convex log volume over the zero ring | added (b); dropped "O ≠ 0" from 6.3(b) |
| 6.1(a) units | Δ_2((±1), (x, 3/2)); Δ_2((2), (x, 3/2)) | 3/2, 3/2; 1/2 | unit needed | Check |
| 6.1 inhabitants | J₀ over ℚ, Δ_2 and Δ_3 over ℤ | (V1): 600 random cases each, 0 failures; (V2), (V3): 400 each, 0 failures; (C1) n ≤ 3 | convex log volumes exist | Checks |
| 6.1 constants per row | C·#κ | f((1), (x, β)) = C for every β | fails (C1) | Check |
| 6.2(c) raising | J₀, Δ_2 on 300 random surjective matrices; zero 1 × 1 matrix | 0 failures; zero matrix raises by 0 | surjectivity needed | Check |
| 6.2(b) | F = max(b, 0), w = 1, γ = 1 | F(−1) = 0 > −1; F(0) = 0 ≠ F(−1) + 1 | both signs of t needed | Check |
| 6.3(a) pair values | J₀ at (β, r) = (1, −5), (−1, 2), (0, 0) | 1, 2, 0 = max(β, r) | equality for path-blind f | none |
| 6.3(b) orders | Δ_ℓ, ℓ = 2, 3, abs(a) ≤ 40, integers −3 ≤ e ≤ 5 | criterion "a = 0 or ord_ℓ(a) ≥ e": 0 mismatches in 1458 cases | holds | Check |
| 6.3(b) unit clause | Δ_2 on (1 1) with shifts 0, −1 | 0 ≠ −1 | holds | Check |
| 6.3(b) multiples | (ba 1) = (a 1)·diag(b, 1) for Δ_ℓ | ord_ℓ(ba) ≥ ord_ℓ(a) | holds | added |
| 6.4 J₀ | (U) at β ∈ {−3, 0, 1, 5/2}; (N) | max(β, 0) ≤ e^β each; difference 0 < e^(−5) | (U) holds, (N) fails | Check |
| 6.4 Δ_ℓ homogeneity | (ℓ 1) with shifts (0, −1) and (0, −2) | −1 and −1 (≠ −2) | not homogeneous on a surjective matrix | Check uses a surjective v |
| 6.4 (N) range | any convex log volume | 0 ≤ pair(p, 0) − pair(p, −5) ≤ 5 by 6.3(a) | consistent with e^(−5) | added |
| 7.1 (B) | (J₀, Δ_ℓ) over ℤ, 400 random surjective integer matrices, P ⊆ {2, 3, 5} | 0 failures | (B) holds, (N) fails | Check |
| 7.1(a) | v surjective over 𝓞_K | no zero row; mass ≥ 1 | holds | none |
| 7.2 | a = 12, P = {2, 3}; first step | log 12 ≤ log 12; log 13 | sharp after powers | Check |
| 7.2 limit | h = 1 + √2, n = 60 | log(h^60 + 1)/60 − log h < 10⁻⁶ | holds | none |
| 8.1(c) | J₀ | d(U(x, β), U(zero, β)) = 2β − 2β = 0 | U(x, β) = U(zero, β) | Check |
| 8.1(b) | Δ_ℓ, a·U(zero, 0) + U(zero, −e) | max(−ord_ℓ(a), −e) | consistent with 6.3 | Check |
| 8.2 | J₀, v = (1) | max(β, γ) | convex, not affine | Check |
| 8.3 sign of d | d(c, φ) = −c at v = (1) | β + c against β − c | wrong sign fails | Check |
| Context: 6.1–8.3 | standing data | every statement names f (a convex log volume), the ring O and the fixed split alphabet; no statement is quantified over unrelated data | no vacuity | none |
| Duplication by object | pinned Mathlib and Tau Ceti for balanced maps, uniform-by-counting, coefficient paths, log volumes, bounded convex functions | none found (Tau Ceti "Balanced" files are root systems; CATZeroSpaces uses "convex and bounded above is constant" inside a route only) | no duplicate | 6.2(a) owned here |

## Notions moved down

None. No notion is taken from a roadmap later in the merge order. DimensionModulesAndDefinableSubspacesPartII is cited, not moved (see Decisions).

## Proposed Part IIs

None beyond the planned LogVolumesOfLabelledMatricesAndTheirModelsPartII (#39820). The existence of a family of log volumes at all primes of every number field (LSABC26, `LocalLogVolumeFamily.nonempty`) is a natural later part.

## Gaps

None (`gaps` is empty).

## Ownership against open work

- Searched with `roadmaps grep` (main and the open roadmap pull requests at their heads): "row mass", "log volume", "log-volume", "convex in the labels" (no match); "balanced map", "uniform variable", "uniform pair", "unit pair", "tail bound", "product inequality", "coefficient path", "Hadamard size", "Laplace transform", "rotation" (only unrelated notions; EntropyProfilesAndGaussianModelsPartII 4.3 mentions uniform variables as a consumer remark, not a definition; "coefficient path" occurs once in PDE for another notion).
- The 54 open pull requests of the brief and the board packages were checked; the board index lists no package under review. EntropyProfilesAndGaussianModels (#7099) and RealisationOfMatrixRankFunctionals (#7014) were read at their heads; `roadmaps overlaps EntropyProfilesAndGaussianModels` reports no open pull request that changes it and no dropped id.
- No declaration name proposed in `plan.json` is a fully qualified name of a declaration of another roadmap's Lean file; the proposed names avoid the source's identifiers.

## Sources

- **LSABC26** only (lsernau/abc-lean at 6b1a33c, author-page, certified). The manifest's locator now lists exactly the files the README cites, and `cited_for` lists the 30 design sections. The worker's `manifest_text_problems` returns no problems.
- **Locators checked.** All 185 declaration names in the README's source lines were found in the cached text of the file they are attributed to. Witness lines (extraction line numbers of the worker's cache): Balanced.lean line 33 (IsBalanced); Independent.lean lines 47 (Uniform) and 176 (Independent); Profile/Basic.lean lines 90 (siteVariance) and 111 (PartitionProfile); Profile/Copies.lean blob extraction lines 1632 (UnitPair), 1716 (rotate) and 1750 (Symmetry); Frame.lean lines 74 (frame) and 115 (laplace); LogVolume/Basic.lean lines 73 (pairLogVolume), 81 (HasOrderGE), 101 (ConvexLogVolume), 120 (ConvexLogVolume.raise) and 142 (GaussianLogVolume); ProductFormula/Defs.lean line 141 (LocalLogVolumeFamily); Realization.lean lines 71 (labelAction) and 106 (lattice); RowNorm.lean line 37 (hadamardSize); Weight.lean lines 34 (normalizedLogNorm) and 89 (normalizedLogAbsNorm_eq_sum_of_subset); Mass.lean line 34 (mass).
- No text was missing; no `needs-references.toml` was written.

## Checks run

- `gate --candidate … --only LogVolumesOfLabelledMatricesAndTheirModels`: see "Gate output" below. No UPWARD or CYCLE line.
- `gate --sections`: 45 UNRESOLVED lines, all "no roadmap has that name", for the four suppliers that are not on main: EntropyProfilesAndGaussianModels (open pull request, 30 lines), DimensionModulesAndDefinableSubspacesPartII (board design, 8), DimensionModulesAndDefinableSubspaces (board package, 4) and RealisationOfMatrixRankFunctionals (open pull request, 3). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. On a scratch clone of content main with these four READMEs written in (the two pull-request heads from `roadmaps show`, the DimensionModulesAndDefinableSubspaces package README from its PKG branch and the Part II design README at f96ef6e), the content repository's `check_sections.py --roadmap LogVolumesOfLabelledMatricesAndTheirModels` reports 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors. The reader of `gen_umbrella.py` reads only the *Needs:* and Dependencies lines, and every own id it reads exists and points backward.
- The worker's submission checks run locally: `board.file_problems` returns no problem for the four deliverables, and `depgraph.sign_problems` (citation signs on *Needs:* and Dependencies lines) returns none.
- Full gate on a scratch copy of the design (with a placeholder `Suggested.lean`): every counter 0 except `depcheck` (NOT IN ORDER, expected for a design) and `git` (the scratch copy is not a repository).
- `roadmaps resolve`: two leads, DimensionModulesAndDefinableSubspacesPartII §13.1 and DimensionModulesAndDefinableSubspaces §3.1, both board items (not on main, not open pull requests). Library names were checked by hand at the pins: all 57 backticked Mathlib and Tau Ceti names (and the 31 file paths of the supplier contracts) have declarations in the pinned sources; `QuotientAddGroup` (a namespace) was replaced by `QuotientAddGroup.mk'`.

## Gate output

`gate --candidate` (dependency check):

```
candidate: LogVolumesOfLabelledMatricesAndTheirModels is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 182 edges, 0 problem(s)
```

`gate --sections`, first line:

```
sections: 45 finding(s) against 52889ac4831b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Its 45 UNRESOLVED lines (README line, citation, reason), all for suppliers that are not on main:

| Line | Citation | Reason |
|---|---|---|
| 86 | EntropyProfilesAndGaussianModels §1.1 | no roadmap has that name |
| 86 | EntropyProfilesAndGaussianModels §2.1 | no roadmap has that name |
| 86 | EntropyProfilesAndGaussianModels §2.2 | no roadmap has that name |
| 111 | EntropyProfilesAndGaussianModels §1.1 | no roadmap has that name |
| 111 | EntropyProfilesAndGaussianModels §2.1 | no roadmap has that name |
| 111 | EntropyProfilesAndGaussianModels §2.2 | no roadmap has that name |
| 111 | EntropyProfilesAndGaussianModels §2.4 | no roadmap has that name |
| 147 | EntropyProfilesAndGaussianModels §1.1 | no roadmap has that name |
| 147 | EntropyProfilesAndGaussianModels §2.2 | no roadmap has that name |
| 147 | EntropyProfilesAndGaussianModels §2.3 | no roadmap has that name |
| 171 | EntropyProfilesAndGaussianModels §1.1 | no roadmap has that name |
| 198 | EntropyProfilesAndGaussianModels §1.1 | no roadmap has that name |
| 260 | EntropyProfilesAndGaussianModels §1.1 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §1.2 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §1.3 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §2.1 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §2.2 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §4.1 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §4.2 | no roadmap has that name |
| 298 | EntropyProfilesAndGaussianModels §4.5 | no roadmap has that name |
| 315 | EntropyProfilesAndGaussianModels §5.2 | no roadmap has that name |
| 315 | EntropyProfilesAndGaussianModels §5.4 | no roadmap has that name |
| 315 | EntropyProfilesAndGaussianModels §5.5 | no roadmap has that name |
| 341 | EntropyProfilesAndGaussianModels §4.2 | no roadmap has that name |
| 341 | EntropyProfilesAndGaussianModels §4.5 | no roadmap has that name |
| 341 | EntropyProfilesAndGaussianModels §4.7 | no roadmap has that name |
| 385 | EntropyProfilesAndGaussianModels §2.4 | no roadmap has that name |
| 385 | EntropyProfilesAndGaussianModels §4.3 | no roadmap has that name |
| 385 | EntropyProfilesAndGaussianModels §4.5 | no roadmap has that name |
| 385 | EntropyProfilesAndGaussianModels §4.7 | no roadmap has that name |
| 414 | RealisationOfMatrixRankFunctionals §1.1 | no roadmap has that name |
| 581 | DimensionModulesAndDefinableSubspacesPartII §13.1 | no roadmap has that name |
| 605 | DimensionModulesAndDefinableSubspacesPartII §13.1 | no roadmap has that name |
| 627 | DimensionModulesAndDefinableSubspacesPartII §13.1 | no roadmap has that name |
| 627 | RealisationOfMatrixRankFunctionals §1.1 | no roadmap has that name |
| 709 | DimensionModulesAndDefinableSubspacesPartII §13.1 | no roadmap has that name |
| 709 | RealisationOfMatrixRankFunctionals §1.1 | no roadmap has that name |
| 740 | DimensionModulesAndDefinableSubspaces §3.1 | no roadmap has that name |
| 740 | DimensionModulesAndDefinableSubspaces §3.2 | no roadmap has that name |
| 740 | DimensionModulesAndDefinableSubspaces §4.1 | no roadmap has that name |
| 740 | DimensionModulesAndDefinableSubspacesPartII §10.2 | no roadmap has that name |
| 740 | DimensionModulesAndDefinableSubspacesPartII §13.3 | no roadmap has that name |
| 740 | DimensionModulesAndDefinableSubspacesPartII §13.4 | no roadmap has that name |
| 773 | DimensionModulesAndDefinableSubspaces §7.3 | no roadmap has that name |
| 773 | DimensionModulesAndDefinableSubspacesPartII §13.5 | no roadmap has that name |

Scratch tree with the supplier READMEs written in (`check_sections.py --roadmap`):

```
check_sections: TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModels: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors. (12 s)
```

Full gate on a scratch copy, nonzero counters only:

```
gate LogVolumesOfLabelledMatricesAndTheirModels: depcheck=1 git=1 FAIL
```

## Merge order

This roadmap must come after EntropyProfilesAndGaussianModels (open pull request, merge order 508), RealisationOfMatrixRankFunctionals (open pull request, 9), DimensionModulesAndDefinableSubspaces (board package, 10) and DimensionModulesAndDefinableSubspacesPartII (board design, not yet in the merge order; it must be accepted and inserted before this roadmap). The dependency check places this roadmap after EntropyProfilesAndGaussianModels.

## Suspicious text

None. The filed issue, the supplier READMEs and the source files contain no instructions addressed to the worker.
