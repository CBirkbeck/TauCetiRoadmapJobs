# DESIGN-ArithmeticTensorPrices

Design of ArithmeticTensorPrices: 12 layers, 41 targets, 98 tests and 0 gaps (`design_summary`).

Files:

- `packages/ArithmeticTensorPrices/design/README.md`
- `packages/ArithmeticTensorPrices/design/plan.json`
- `packages/ArithmeticTensorPrices/sources.toml` (`cited_for` moved to design numbering; no new entries, no fetches)

`needs-references.toml` was not written: no text is missing.

## Coverage

Every filed section is covered. The filed→design correspondence is recorded in plan.json, in the `what` field of the ArithmeticTensorPricesPartII consumer, as SpectralPointsOfPlacedTensors did.

| Filed | Design |
|---|---|
| §1 (a) transference | 1.2, with dual groups of subgroups in 1.1 |
| §1 (b), (c) sup-norm and ellipsoid forms | 1.3 |
| §1 (d) Gaussian form | 1.4 |
| §2 (a), (b) rank under two errors | 3.3, with determinant facts in 3.2 |
| §2 (c) flattenings of products of labels | 3.4 |
| §2 (d), (e) sharpness | 3.5 |
| §3 (a) weights, arch, h₂ | 2.1 |
| §3 (b) independence of the field | 2.2 |
| §3 (c) small scalars | 2.3 |
| §3 (d) strong approximation | GlobalFields 3.3 and GlobalNumberFields Layer 6, used in 2.5 |
| §3 (e) common denominators | 2.4 |
| §4 mesh separation | 1.5 |
| §5 adelic covering | 2.5 |
| §6 tables (a), (c); trimming (b) | 6.1; 6.2 |
| §7 ⪯₂ (a); modular prices (b), (c) | 4.1; 4.2 |
| §8 crossing rule: definitions; (a), (b); (c), (d) | 5.1; 5.2; 5.3 |
| §9 block discounts: definition and (a); (b); (c) | 7.1; 7.2; 7.3 |
| §10 flexible (a), local (b), geometric (c) prices | 8.3, 8.4, 8.5, with soft maxima in 8.1 and block families in 8.2 |
| §11 laws (a); (b)–(d); (e) | 9.1; 9.2; 9.3 |
| §12 elementary divisors (a); forced values (b), (c) | 10.1; 10.2 |
| §13 predicates; (a), (b); (c) | 11.1; 11.2; 11.3 |
| §14 samples and (a); (b) | 12.1; 12.2 |
| §15 places without a close sample | 12.3 |

The filing's citations of SpectralPointsOfPlacedTensors are translated to that design's numbering: §1 → 1.1–1.5, §4 → 4.1–4.4, §5 → 5.1–5.3, §7 → 6.1–6.4, (U7) → 8.1, §12 → 9.1–9.2. The numbering was read from the round-3 repair of that design, the newest version on the board.

## Triage corrections applied

1. **Strand 4 in general form.** Layers 11–12 are stated for a flexible or local price of the trivial absolute value on any set of sites X at any width function W. Samples are local prices for u on the same (X, W). The proved cases are 11.2 (one site; matrices at two sites with bound (1/2)·log₂ r, including W({a, b}) = 0) and 11.3 (diagonal tensors on S with W(S) = W({a, b}), which in ℝ² means S ⊆ [a, b]). 12.2 holds for diagonal tensors on any S at any width. Geometric prices (8.5) remain the special case. 8.4 adds the cut prices g·log₂ flatRank_A at the cut width W_A as existing instances, so the proved cases of Layers 11–12 are not vacuous.
2. **T11(e) in general form.** This is 9.3(b). The pseudometric is not a separate datum: 9.2(d) proves that d_W(a, b) = W({a, b}) is a pseudometric whenever a local price at width W exists. The prices on finite S then form a price system on (X, d_W) with shared-bit price W. 9.3(c) is the geometric case, and 9.3(d) is the consequence "a geometric price over K excludes cheap resolutions of the crossing over K" through SpectralPointsOfPlacedTensors 9.2.
3. **T12(a).** 10.1 cites Tau Ceti `ValuationSubring.exists_eq_mul_diagonal_mul` for square matrices. The following are proved here:
   - rectangular matrices, by padding plus completion;
   - the ordering;
   - v(d₁) as the largest entry and v(d₁⋯d_r) as the largest r × r minor;
   - the perturbation clause, with a Check showing that the inequality must be strict.
4. **T7(c) is a theorem.** 4.2 states that log₂ of the flattening rank across A is a modular price (ATG Lemma 5.2, last clause). The necessity of the height bound stays a Check of 4.1.
5. **Random-sample Checks replaced.** No Check counts random instances. Each is a computed instance: the filed worked examples, plus the instances in the table below.
6. **Numbering table.** See Coverage.

## Changes to filed statements and routes

- **1.4.** The hypothesis is weakened from Σ_i p_i·y_i = 0 to "Re Σ_i p_i·y_i lies within 1/8 of ℤ", the form the route uses. The filed form is a special case, stated as such.
- **1.5.** The hypothesis Y ∈ ℤ^I was unused and is dropped. The statement adds that f = g when T = ℂ^I.
- **3.2 (b).** This is stated in general form: abs(det A) ≤ ‖A‖^k·‖E‖^(N−k) for A = Z + E with rank Z ≤ k. The filed unit-determinant clause follows from it.
- **11.2.** The route avoids the law-of-large-numbers count, singular values of Kronecker products, and the Kronecker results of QuasiMonteCarloSparseGridsAndTractability 4.4. It does this by taking an r × r minor B, using det(B^⊗n) = det(B)^(n·r^(n−1)) (`Matrix.det_kronecker`), applying Eckart–Young (`Matrix.isLeast_rankApproximation_l2`) to the product of singular values, averaging over the infinite places, and using the ultrametric row bound (`Matrix.abv_det_le_prod_of_le`) at finite places. The two "small foundations without an owner" listed by triage are therefore not needed.
- **11.2 (strong form).** The height inequality for matrices is stated with right side (1/2)·log₂ r, not 0. Decompositions exist for only finitely many n.
- **11.3.** The diagonal case uses the all-ones contraction for the height inequality. For the obstruction it uses an averaged random-sign contraction, whose constant is [K : ℚ]^(1/2).
- **1.2.** No classical source states the quantitative form for arbitrary subgroups, so it is proved here by an induction with three cases. The constants 1/8 and n², which come from unrefereed material, are verified by that route: the induction closes because n³ + (n + 1)² ≤ (n + 1)³, with difference 2n² + n.

## Adversarial pass

Each row records the attack made on the statement and the computed witness that pins it; "holds" means the statement survived as written in the README.

| Section | Attack | Computed witness | Outcome |
|---|---|---|---|
| 1.1 | non-discrete and non-spanning Γ; wrong variant "Γ* discrete" | Γ = ℤ + √2ℤ gives Γ* = 0; Γ = ℤ × 0 gives Γ* = ℤ × ℝ; for Γ = ℤ(1,1) + ℤ(1,−1), w = (1/2,1/2) is primitive with ⟨w,(1,1)⟩ = 1 | holds; the primitive-vector clause is restricted to lattices |
| 1.2 | constants 1/8 and n²; threshold necessity | Γ = ℤ, x = 1/2, H = 1/2: 1/2 ≤ 2; Γ = ℤⁿ, x = (1/2,…): hypothesis forces H < 1 and √n/2 ≤ n²; threshold 1/2 would need a point of ℤ within 1/4 of 1/2 | holds; no discreteness assumed; limit H → ∞ gives the density criterion |
| 1.3 | sup-box vs ball; ellipsoid reduction | ι = {1,2}, x = (1/2,0): H < 1 and 1/2 ≤ 4/H; A = id recovers 1.2 | holds |
| 1.4 | constant C ≥ 4·(#ι)² (real dimension 2·#ι); imaginary parts | κ = ∅, y = 1/2, ε = 1/4, C = 4: test p = 1 fails, and dist(1/2, ℤ[i]) = 1/2 > 1/4; p = i reads −Im y | holds with the weaker hypothesis |
| 1.5 | unused hypothesis; T = ℂ^I | I = {1,2}, D = 17, Q = 3, H = 8, B = 1: mesh dual 17ℤ × (1/3)ℤ, y = (0,1/3), f = g = (0,1), abs(f_i) ≤ 24 = QH | holds; Y ∈ ℤ^I dropped |
| 2.1 | normalisation of n_v; integrality of arch | ℚ(i): 1 + i has terms −1/2 and +1/2; h₂(1,1) = h₂(2,2) = 1/2; arch(1/2) = −1 | holds; adapter n_v·log₂ abs_v = log₂ normAbs v |
| 2.2 | weights above a place | x = 5 in ℚ(i): two places of weight 1/2 give −log₂ 5 = −2.322; x = 2 gives −1 | holds |
| 2.3 | closed vs strict box; value-group hypothesis; constant against Mathlib's Minkowski bound | ℚ, R_2 = −3, R_∞ = 3: only a = ±8, on the boundary; R_2 = −5/2, R_∞ = 5/2: 8 divides a and abs(a) ≤ 5.657 leave no a ≠ 0 | holds; both hypotheses needed |
| 2.4 | ideal norm vs height | ℚ, (1/2,1/3): 𝔟 = 6ℤ and log₂ 6 = 1 + 1.585; ℚ(i), 1/(1+i): N(𝔟) = 2 and 2·1·(1/2) = 1 | holds |
| 2.5 | threshold log₂(r·abs(d_K)^(1/r)) | ℚ: threshold 0, intervals of half-length m cover classes mod m; ℚ(i): threshold 2, while the true covering radius of ℤ[i] is 2^(−1/2) | holds, not sharp |
| 3.1 | P-close vs near | 1.5·2^(−P) is not P-close to 0; 2^P + 2^(−P) is | holds |
| 3.2 | divisibility exponent; general (b) | p = 2, b = q = 1: det = 1 ∈ 2^(1·1−1·1)ℤ; A = ((1,2),(2,1)): det −3, singular values 3, 1, and 3 ≤ 3·1; B = I_r gives equality in (c) | holds |
| 3.3 | constants of (a), (b) | worked example: ε₁ = 1/2, bound (2 − 0.7213)/2 = 0.639, so R ≥ 1, attained; E = 0, b = 0 gives N | holds |
| 3.4 | flattening of products of labels | E_12(2) ⊗ E_23(2): ranks 2, 4, 2, flattening I₄ across {2} | holds |
| 3.5 | sharpness and the role of b | p = 2, m = 2, N = 8, q = 40: bound 3.99999999999999 vs rank 4; rank-one (b): b = c(N−1), bound below 1 | holds |
| 4.1 | height bound necessary | rank-one restriction of ⟨1⟩ approximating I_N has height of order cn·N^n | holds |
| 4.2 | determinant argument; modularity of log₂ flatRank | c > max(v₂(det B), log₂ r) makes det M a nonzero integer; I_N ⪯₂ ⟨1⟩ fails for N ≥ 2 | holds |
| 5.1 | clause D = 1 | exact resolution: 2^w terms, load w, tables in {0, ±1}: C = 1 | holds |
| 5.2 | unbounded heights | (w, A) = (1,1): m = 1, R = 3, tables ≤ 8, e = −3, height 3; w = 2: flattening rank ≤ 16 = that of X₂ | holds |
| 5.3 | C = 3C₀ + A; term count | floor(w/(2D)) + 2·floor(w/(4D)) ≤ floor(w/D); exact resolutions with c_l = 1 unchanged | holds |
| 6.1 | closure under products | square of the one-row table (1, −1/2): entries 1, −1/2, −1/2, 1/4, a = 2, total 1/4 | holds |
| 6.2 | the slack b | three rows of 2^(−P−1): b = 0 drops all, leaving 1.5·2^(−P) not P-close to 0; b = log₂ 3 keeps all | holds; b needed |
| 7.1 | alphabet before k | per-k rank-one letters of upper price 0 would give discounts for all δ ≤ cost | holds; alphabet fixed |
| 7.2 | precision p > log₂ N | one binary wire: N = 2, p ≥ 2, δ = 1/2, η = 1/4 excluded; p = 0: the empty sum is 0-close | holds |
| 7.3 | criterion vs 7.1 | trivial table satisfies it iff δ ≤ 0 | holds |
| 8.1 | wrong variant without dividing by w | soft₂(2,0) = 3.170 vs 4.644 | holds |
| 8.2 | shared indices | e₀ ⊗ e₀ and e₀ ⊗ e₁ share index 0 at a; their sum is simple | holds |
| 8.3 | archimedean absolute value | usual absolute value: contracting (1,1) with all-ones raises log₂ max from 0 to 1 | holds; nonarchimedean needed |
| 8.4 | entry size local only at width 0; cut prices | Δ_S(q) has entry size 0, so W(S)·log₂ q = 0; cut price local for trivial v only, since F(cT) = F(T) | holds; instances exist |
| 8.5 | V₁ is a width; homogeneity | V₁(point) = 0; wire value ‖a − b‖·log₂ q scales by a | holds; existence open (stated) |
| 9.1 | simple tensors | abs_3: (3,1) ⊗ (1/9) has value log₂ 9 = 3.170 | holds |
| 9.2 | d_W a pseudometric | cut price across {a} on {a,b,c}: d_W(a,b) = d_W(a,c) = g, d_W(b,c) = 0 | holds |
| 9.3 | price system without a separate metric | cut price attains (a) on two sites; label on {a,b,c} has value g·log₂ q; (d): √2 = 1.414 > 1, V₁(unit square) = 2 | holds |
| 10.1 | rectangular form; strictness | (3,6) = (1)(3,0)((1,2),(0,1)), v(d₁) = 1/3; diag(1,3), Z = diag(1,0): ε = 1/2 gives one divisor, ε = 1/3 gives two with v ≥ ε | holds; strict inequality needed |
| 10.2 | forced values | abs_3^0.7, diag(1,3), W = 1: log₂(1 + 3^(−0.7)) = 0.549 | holds |
| 11.1 | vacuity; s = ∅ | s = ∅ asks arch(T) ≥ 0, true for integral T | holds |
| 11.2 | no positive saving rate | ((5,2),(2,1)): singular values 5.828, 0.172 < 2^(−2); saving log₂(2^n/(2^n − 1)) → 0; I_r attains (1/2)·log₂ r | holds |
| 11.3 | condition W(S) = W({a,b}) | collinear S: V₁ = 1; adding (1/2,1/2): 1.207 | holds |
| 12.1 | raw cost is not a sample | abs_3^0.7, W = 1: raw cost of diag(1,3) is 1, local value 0.549 | holds |
| 12.2 | every choice of samples | diag(1,3), t = 1, s = {3}: −0.585 + 1.661 = 1.076 ≥ 0.5; I_r attains | holds |
| 12.3 | count of far places | ℚ, T = 30, t = ε = 1: far places 3, 5 (−1.585, −2.322), p = 2 gives −1; 2 < 4.907 | holds |

Two kinds of check also ran on every statement:

- **Imported lemmas.** The statement of each cited Mathlib and Tau Ceti declaration was read at the pinned commits. The supplier-roadmap names were read in the suppliers' Suggested.lean files (below).
- **Self-consistency.** The plan.json statements were compared with the README text section by section. Three wording differences were found and fixed: 1.4, 2.1, and one 9.3 Check.

## Suppliers

| Roadmap | Sections | Status |
|---|---|---|
| SpectralPointsOfPlacedTensors | 1.1, 1.2, 1.3, 1.4, 4.1, 4.2, 5.1, 6.1, 6.2, 6.4, 8.1, 9.1, 9.2 | a design under review on the board, not on main and not in the merge order; it must precede this roadmap |
| AsymptoticSpectra | 3.1, 3.2 | active on main |
| GlobalNumberFields | Layer 0, Layer 6 | completed; the declarations used are Tau Ceti pins, also listed under "From Tau Ceti" |
| GlobalFields | 3.3 | active on main |
| SubspaceTheorem | 0.1, 0.2 | active on main |
| DiophantineApproximationAndTranscendence | 2.5 | active on main |
| GeometryOfNumbersAndQuadraticArithmetic | 4.4.2, 4.4.14 | active on main, in the merge order |

The dependency check does not flag SpectralPointsOfPlacedTensors, because that roadmap is neither on main nor in the order file. The intake must place it before ArithmeticTensorPrices.

Suppliers listed by triage and not used by the design:

- **SuccessiveMinima 0.1.** 1.2 uses only Blichfeldt and Minkowski from Mathlib and `ZLattice.covolume_dual`.
- **GeometryOfNumbersAndQuadraticArithmetic 0.3.** 2.5 needs only 4.4.2 and 4.4.14.
- **EigenvalueAndSingularValueInequalities 2.3.** The pinned Tau Ceti singular-value determinant formula and Eckart–Young suffice.
- **QuasiMonteCarloSparseGridsAndTractability 4.4.** No Kronecker singular values are used.
- **The law-of-large-numbers material.** It is no longer used.
- **AsymptoticSpectra 1.1.** No Strassen duality is used.
- **SubspaceTheorem 0.4.** It is recorded as a possible consumer instead.

## Notions moved down

None.

- No statement planned here is owned by an active roadmap on main.
- Nothing is requested from a supplier.
- The rectangular form of elementary divisors (10.1) and the transference for subgroups (1.2) are planned here. They are candidates for later absorption into Tau Ceti but are not owed by anyone.

## Proposed Part IIs

ArithmeticTensorPricesPartII is already filed as an open target, so no new Part II is proposed. The README's Scope section lists what it takes:

- wires from grids of triangle labels;
- the multiplicity obstruction;
- transitivity and duality of ⪯₂;
- the crossing rule against modular prices on four sites;
- block discounts beyond two points;
- tree decompositions;
- convexity and translation invariance of geometric prices;
- implications among the Layer 11–12 predicates;
- residue prices, field change, dual-test prices, and point counts of adelic balls.

The existence claims of ACT (Theorem A.1 as a whole, Lemma A.6) and the conditional theorems of ATG Sections 6–16 are owned by no roadmap and are not planned.

## Gaps

None (`gaps: []`).

## Ownership checks

`roadmaps grep` ran on main and the open roadmap pull requests for these patterns: flexible, local and geometric price; soft max or soft_w; block discount or block family; two-error or two errors; adelic ball; transference with subgroup; P-close; placed tensor.

- **No owner found.** Flexible, local or geometric price, adelic ball and placed tensor have no match anywhere.
- **Unrelated uses of the same words:**
  - StructuredBlockOperators and ReinforcementLearningConvergence use softmax on vectors.
  - BoundedConicHulls, BanachSpaceTheory, HabiroRings and ExoticMonoidalStructuresAndAbstractAutomorphicity use "block family" for other things.
  - "Two errors" appears in unrelated proofs.
  - "P-close" matches only "P-closed fields" in AdicCoefficientsAndComparisonsPartII.
- **Disclaimers.** The README's Scope section disclaims each nearby word:
  - GeometryOfNumbersAndQuadraticArithmetic 4.4, Banaszczyk for lattices;
  - DiophantineApproximationAndTranscendence 0.4, qualitative Kronecker;
  - the Tau Ceti dual;
  - softmax;
  - SpectralPointsOfPlacedTensors' numeric "width".

## Sources

No source is unreadable or missing, and no fetch was made.

- **Read in full:** ATG, ACT and OAI26lib (Price/Defs.lean) are certified author-page copies.
- **Uncertified, cited by locator only:** Ban93, Weil1974 and Cassels1967 are paywalled. All three are background, and no statement rests on them.
- **New locator:** ATG's proof of Theorem 2.1 (p. 6), cited in 3.2 for the minor argument.

`sources.toml` `cited_for` lists are now in design numbering. The version notes that named filed sections were rewritten.

## Mechanical checks

The plan validator (`lanes.design.validate_plan`) and summary:

```text
validate_plan: no problems
design of ArithmeticTensorPrices: 12 layers, 41 targets, 98 tests, 0 gaps
```

The README scans used by the design lane (residue, latex, prnum, private-paths, layer-ids, target-ids) report no hits. The manifest validator reports no problems.

Full gate on a scratch copy of the design README, with a placeholder `Suggested.lean` and `metadata.toml`:

```text
gate ArithmeticTensorPrices: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: ArithmeticTensorPrices (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures are artefacts of the scratch copy: the roadmap is not yet in the merge order, and the copy is not a git checkout.

`roadmaps resolve` on the README:

```text
Checked against main (8cfa2e6) and 349 open roadmap pull requests at their heads (index of 2026-12-16T18:24:35Z).
Cross-roadmap citations found nowhere: None.
Lean names found nowhere: None.
```

The resolver does not check library names, so every backticked name in the README and every `mathlib:` and `tauceti:` prerequisite in plan.json (54 names) was checked by hand against the pinned Mathlib (9a422c5b) and Tau Ceti (f98bd9c3). All were found, and so were all cited file paths. Six names are declared by supplier roadmaps rather than in the pins, and were found in the suppliers' Suggested.lean files:

- `latticeCoveringRadius` and `covering_dual_transference` (GeometryOfNumbersAndQuadraticArithmetic);
- `exists_ne_zero_forall_normAbs_le` and `exists_forall_norm_sub_lt_and_mem_integerSubring` (GlobalFields);
- `flatRank` and `flatRank_mem_asymptoticSpectrum` (AsymptoticSpectra).

Dependency check (the command of the brief):

```text
candidate: ArithmeticTensorPrices is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 143 edges, 0 problem(s)
```

No UPWARD and no CYCLE for this roadmap.
