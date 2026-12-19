# DESIGN-ContinuousRankLatticesAndFiltrationsPartIII

Design of ContinuousRankLatticesAndFiltrationsPartIII, the third part of ContinuousRankLatticesAndFiltrations (the base). The triaged target was filed as MetricLatticesAndFiltrationsWithFiniteSecondMoment (filed §§1–6); its brief is `packages/MetricLatticesAndFiltrationsWithFiniteSecondMoment/target.md`.

Deliverables:

- `packages/ContinuousRankLatticesAndFiltrationsPartIII/design/README.md`;
- `packages/ContinuousRankLatticesAndFiltrationsPartIII/design/plan.json`;
- `packages/ContinuousRankLatticesAndFiltrationsPartIII/sources.toml`;
- this report.

Validator: `design.validate_plan` returns no problems. `design_summary`: design of ContinuousRankLatticesAndFiltrationsPartIII: 7 layers, 18 targets, 58 tests, 0 gaps.

## What the design covers

Seven layers, eighteen sections, every one with a complete route from Mathlib, Tau Ceti, ContinuousRankLatticesAndFiltrations §§1.1 and 1.3, and earlier sections. No section is outlined, and there is no gap.

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Sorting lattices | 1.1, 1.2 | sorting inequality of real exponent p ≥ 1; contraction, topological lattice, closed order; completeness from monotone Cauchy sequences |
| 2 Isotone valuations | 2.1, 2.2, 2.3 | rules of rel; the rank pseudometric (formulas, triangle relations, sorting at exponent 1, Lipschitz bounds, comparable families, monotone maps, order duals); subadditivity when val(⊥) = 0 |
| 3 Positive valuations and metric lattices | 3.1, 3.2, 3.3 | rd metric ⇔ val strictly increasing; modularity; the separation quotient of an isotone valuation as a metric lattice, with its universal property |
| 4 Complete metric lattices | 4.1, 4.2, 4.3 | real-valued lattice ⇔ complete metric; monotone nets and Mathlib's convergence classes; val of joins of families |
| 5 Closed sets | 5.1, 5.2, 5.3 | closed sets in complete lattices with convergence classes; minimal and maximal elements; nonempty closed sublattices of a continuous rank lattice |
| 6 Val-preserving maps | 6.1, 6.2 | val-preserving maps; existence and uniqueness of the extension from a dense sublattice |
| 7 Outer parts | 7.1, 7.2 | outer parts of interval families, the union law; the bound by Lebesgue outer measure |

Supplier: ContinuousRankLatticesAndFiltrations only, §§1.1 and 1.3 on the *Needs:* lines, and §1.4(b) in Checks. Mathlib and Tau Ceti declarations are named in the supplier contracts with their files. All were read at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c).

### Departures from the triaged brief

- **ContinuousRankLatticesAndFiltrationsPartII is not a supplier.**
  - The brief imported filed §5(a) (val-preserving maps are 1-Lipschitz) from its §8.2(a). The filed route is §3(j) with equality, which is 2.2(h) here. So 6.1(b) follows from this roadmap's own 2.2(h).
  - Part II §8.2 needs Part II §7.2 (the cone theorem) and base §§3.1–12.1. A *Needs:* edge to it would schedule 6.1 behind the whole CAT(0) strand, for a one-line consequence of 2.2(h).
  - Part II §8.2(a) states the finer bound rel′(f u, f v) ≤ rel(u, v). The README names it in Scope and ownership as a related statement; it is not restated. The rank-distance bound of 6.1(b) is not a statement of Part II, which states the relative-rank form and the map on filtrations.
  - With the base as the only supplier, the gate places this roadmap right after the base.
- **More of filed §3 holds for isotone valuations.** The distance formulas, the triangle relations (f), (g), the sorting inequality (h), the Lipschitz bounds (i), comparable families (d) and monotone maps (j) use only (V1) and (V2), and are stated in 2.2 for isotone valuations with rd a pseudometric. Only the metric, rel = 0 ⇔ ≤, rigidity and modularity need strict increase (3.1, 3.2). This is G1 and G3 carried through.
- **Filed §4(e)–(f) at the generality of an isotone valuation with val(⊥) = 0** (2.3). The routes use nothing else.
- **G6 carried further (7.2).** (M) is needed only for u′ ≤ u < v ≤ v′, and (S) only for u < v. The bound is stated in [0, ∞] for every U ⊆ ℝ, with 0·∞ = 0. For c = 0 the outer part is ⊥; for λ(U) = ∞ and c > 0 the bound is trivial. So no finiteness hypothesis is needed.
- **T6(c) generalised (5.3).** Every nonempty closed sublattice contains the joins and meets of its nonempty subsets (by 4.2 and 5.1). So it has a least element s₀, and with val − val(s₀) it is a continuous rank lattice. The filed case (⊥, ⊤ ∈ S) and the base's intervals (base §1.3(e)) are special cases.
- **T1 with a real exponent.** The source and the filing take p ∈ ℕ. `Real.add_rpow_le_rpow_add` gives (a) for real p ≥ 1, and p = 1, 2 are the uses.
- **Added API.**
  - 3.3(d), the universal property of the separation quotient.
  - 7.1(b), P_e({x}) = ⨅_ε ⨆_(δ<ε) e(x − δ, x + δ).
  - 6.1(a), f(⊤) = ⊤ ⇔ val′(⊤) = val(⊤).
  - 6.2, the automatic reverse inequality and uniqueness (G5).
- **The 𝔽₂³ counts** (1,224 of 4,096 triples, 8,641 of 65,536 quadruples) stay out of the README, which forbids large computations. Hand-sized instances of (f) and (g) in K² replace them, with their non-examples. The counts were recomputed for this report (below).

### Filed numbering → design sections

The later filed parts (filed §§7–18) cite filed §§1–6. "Base" below is ContinuousRankLatticesAndFiltrations.

| Filed item | Design |
| --- | --- |
| §1: definition, (a), (b), (c) | 1.1 |
| §1(d) | 1.2 |
| §2: lattice with dimension, (V1), (V2), modular gap | Conventions (isotone valuation); 2.1, remark on Tau Ceti `TauCeti.IsSubmodular` |
| §2(a)–(h) | 2.1(a)–(h) |
| §2(i) | 2.1(f), second sentence |
| §3: metric lattice, (V3) | Conventions; 3.1 |
| §3(a) | 3.1, the equivalence |
| §3(b) | 2.2(a), last formula; 3.1(a), (b) |
| §3(c) | 3.2 (base §1.1 for real-valued lattices) |
| §3(d) | 2.2(g) |
| §3(e) | 2.2(a) |
| §3(f), (g) | 2.2(c), (d) |
| §3(h) | 2.2(e) (base §1.2(c) for real-valued lattices) |
| §3(i) | 2.2(f) (base §1.2(b) for real-valued lattices) |
| §3(j) | 2.2(h) |
| §3(k) | 2.2(i), 3.1(c) |
| §4: complete metric lattice | Conventions; 4.1 (= continuous rank lattice) |
| §4(a) | 4.2(a) |
| §4(b) | 4.2(b) |
| §4(c), (d) | imported: base §1.3(d); the net route is 4.2(a) |
| §4(e) | 2.3(a) and 3.1(a) (base §1.1 remark) |
| §4(f) | 2.3(b), (c) |
| §4(g) | imported: base §1.3(e); 5.3 with S = [⊥, S] |
| §5: dimension-preserving map | 6.1 |
| §5(a) | 6.1(b) (Part II §8.2(a) states the relative-rank form) |
| §5(b) | 5.1 |
| §5(c) | 5.2 |
| §5(d) | 5.3(b), (c) |
| §5(e) | 6.2 |
| §6: the part | 7.1; the filed P_e(U) is P_e(U ∩ [0, 1]) here |
| §6(a) | 4.3(a) |
| §6(b) | 7.1(a), (c), (d) |
| §6(c) | 7.2 with c = val(⊤), ℓ_k = 2^(−k), U ∩ [0, 1] |
| Instances (i)–(iii) | base §1.4 (Checks); VonNeumannAlgebras V5.LatticeFinite (remark) |
| Not stated (filed "Not in this part") | the order-embedding lemma; the two metric lemmas enter through Mathlib |

Brief targets → design: T1 → 1.1–1.2; T2 → 2.1–2.2 and 3.3; T3 → 2.2, 3.1, 3.2; T4 → 4.1; T5 → 4.2, 2.3, 4.3; T6 → 5.1–5.3; T7 → 6.1–6.2; T8 → 7.1–7.2. G1–G7 are all kept; G7 is the order-dual Check of 4.1.

## Adversarial pass

Values computed by hand and by `scratch/checks/design_checks.py`, an exact finite check over the named lattices. "Base" is ContinuousRankLatticesAndFiltrations.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention: rel direction | [0, 1], (0.7, 0.3) and (0.3, 0.7) | rel = 0.4 and 0 | agrees with base §1.1 (rel = 0 on ≤) | Check in 2.1 |
| 1.1 exponent | subsets of {1, 2}, counting; x = y = ∅, x′ = {1}, y′ = {2} | left 2^p, right 2: p = 1: 2 = 2; p = 2: 4 > 2; p = 3: 8 > 2 | exponent 1 sharp | Check |
| 1.1 p ≥ 1 | Boolean {⊥, a, b, ⊤}, distances 1 except d(b, ⊤) = ε | p = 0: 2 ≤ 2 always; (a): d(⊥, a) = 1 > ε | p ≥ 1 needed | Check |
| 1.1(c) metric | pentagon with values 0, 1, 1, 1, 2 | rd(a, c) = 0; sorting at p = 1 holds at all 625 quadruples; (c, a) in the closure of ≤, c ≰ a | metric needed | Check |
| 1.1 generality | real p; `Real.add_rpow_le_rpow_add` needs 1 ≤ p | p = 1.5: s^p + t^p ≤ (s + t)^p | holds on [1, ∞) | real exponent |
| 1.2 | ⊥, ⊤ and atoms a_n with d(a_n, a_m) = abs(1/n − 1/m) | chains ≤ 3 elements; (a_n) Cauchy, no limit; sorting at n = 2, m = 3: left 2, right 1/6 | sorting needed | Check |
| 1.2 route constants | d(u_n, u_(n+1)) < 2^(−n−1) | Σ_k 2^(−n−k−1) = 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n) | consistent | none |
| 2.1 (V1), (V2) | pentagon 0, 1, 1, 1, 2 | (a, b): 2 + 0 = 1 + 1; (c, b): 2 + 0 = 1 + 1; all pairs pass | isotone, not modular | Check |
| 2.1 rel = 0 vs ≤ | pentagon | rel(c, a) = 1 − 1 = 0, c ≰ a | needs strictness (3.1(b)) | Check |
| 2.1(a) | 𝔽₂², u = ℓ₃, a = ℓ₁, b = ℓ₂ | 0 ≤ 1 | strict; equality in distributive lattices | Check |
| 2.1(f) | rel(ℓ₃, ℓ₁ ⊓ ℓ₂); u = K² | 1 < 2; 2 = 2 | consistent | Check |
| 2.1(f) empty meet | s = ∅ | rel(a, ⊤) = val(a) − val(a) = 0 ≤ 0 | needs ⊤ | ⊤ hypothesis kept |
| 2.2(c) | 𝔽₂²: (ℓ₁, ℓ₂, 0); (ℓ₁, ℓ₂, ℓ₃) | hypothesis true: 1 + 1 = 2 = rd(ℓ₁, ℓ₂); hypothesis false: 2 + 2 = 4 ≠ 2 | hypothesis needed; identity checked symbolically from (V1) alone | Check |
| 2.2(d) | a = c = K², b = ℓ₂, a′ = 0; a = K², b = ℓ₂, c = ℓ₁, a′ = ℓ₁ | defect 0 → 2; with a ⊓ b ≰ c: 2 → 0 | hypothesis a ⊓ b ≤ c needed | Check |
| 2.2(e) | 𝔽₂², 𝔽₂³ (all quadruples); pentagon | true on all | consistent | none |
| 2.2(g) | constant ℓ₂ vs a = ℓ₁ | val 1 = 1, rd 2 | comparability needed | Check |
| 2.2(i) | [0, 1], k = 1, pair (0.3, 0.7) | dual relative rank 0.4 = rel(0.7, 0.3) | consistent | Check |
| 2.2 vs Tau Ceti | `TauCeti.FiniteMeasuredSets` | μ(s ∪ t) − μ(s ∩ t) = μ(s △ t) = `dist_def` | agrees | Check |
| 2.3 val(⊥) = 0 | chain 0 < 1, val(0) = −1 | (b) at a = b = 0: −1 > −2 | needed | Check |
| 2.3(b), (c) | three lines of 𝔽₂²; a = c = ℓ₁, b = ℓ₂ | 2 < 3; 1 ≤ 0 + 1 | consistent | Check |
| 3.1 iff | chain 0 < 1 with val(0) = 1, val(1) = 0 | rd(0, 1) = −1 | decreasing val excluded | Check |
| 3.1 chains | 0 < 1 < 2 < 3 with 0, 1/2, 2, 3 | rd(1, 3) = 5/2 | consistent | Check |
| 3.1(c) | dual with k − val | rd unchanged, strict increase reversed twice | consistent | none |
| 3.2 | pentagon | (a ⊔ b) ⊓ c = c, a ⊔ (b ⊓ c) = a | non-modular, no positive valuation | Check |
| 3.2 | subgroups of ℤ | modular; positive valuation of base §1.1, Checks | consistent | Check |
| 3.3(a)–(c) | pentagon | classes {0}, {a, c}, {b}, {1}; quotient Boolean with values 0, 1, 1, 2 | consistent | Check |
| 3.3 wrong model | 𝔽₂²/K², quotient by equal val | ℓ₁ ⊓ ℓ₁ = ℓ₁ but ℓ₁ ⊓ ℓ₂ = 0: no congruence | rd-quotient differs | Check |
| 3.3(b) | `TauCeti.FiniteMeasuredSets` | rel(s, t) = μ(s ∖ t) | [s] ≤ [t] ⇔ μ(s ∖ t) = 0 | Check |
| 3.3 degenerate | constant val = k | rd = 0; quotient a point, v̄ = k | consistent | Check |
| 3.3(d) | monotone φ, w∘φ = val | 2.2(h) with equality gives rd_M(φ a, φ b) ≤ rd(a, b); factor monotone by 3.1(a) | consistent | added |
| 4.1 | ℚ ∩ [0, 1] | not complete; (iii) fails at 1/√2 | consistent | Check |
| 4.1 | subgroups of ℤ | rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; lim val = Σ_(p odd) 2^(−p) ≈ 0.164683 > 0 = val(0) | not complete; (iv) fails | Check |
| 4.1 / G7 | [0, 1] dual | with 1 − x: value of new ⊥ (= 1) is 0; with −x: −1 ≠ 0 | val(⊤) − val is the normalisation | Check |
| 4.1 finite | 𝔽₂³ | Cauchy ⇒ eventually constant | continuous rank lattice | Check |
| 4.2 | {x ∈ ℚ : x² < 1/2}; ℕ with val n | no LUB, no limit; complete (distances ≥ 1), no limit | completeness and bounded val needed | Checks |
| 4.2 | measure algebra, [0, t], t < 1/2 | distance to [0, 1/2] is 1/2 − t | consistent | Check |
| 4.2(b) vacuity | s empty or not directed | filter of tails trivial | Mathlib's condition void there | stated |
| 4.3 | singletons of [0, 1]; three lines; empty family | join ⊥ (C = 0); 2 < 3; ⊥ with 0 ≤ C | consistent | Checks |
| 5.1 | (1/3, 2/3] in [0, 1]; {ℓ₁, ℓ₂} in K² | meet 1/3 ∉ C; meet 0 ∉ C | closedness, codirectedness needed | Checks |
| 5.1 vs Mathlib | complete linear orders | `IsClosed.sInf_mem` (linear orders only) | 5.1 not a duplicate | remark |
| 5.2 | (1/3, 2/3]; measure algebra, val ≥ 1/2 | no minimal element; minimal = val 1/2 below [A] | consistent | Checks |
| 5.3 generality | S = {ℓ₁} | val − val(ℓ₁) = 0 at s₀; val(s₀) = 1 ≠ 0 | normalisation needed | generalised; Check |
| 5.3 | ℚ ∩ [0, 1]; classes [0, q] | not complete; closure [0, t], t ∈ [0, 1] | consistent | Checks |
| 6.1 | 𝔽₂², lines ↦ ℓ₁ | monotone, val-preserving; ℓ₂ ⊔ ℓ₃ ↦ 𝔽₂² ≠ ℓ₁; ℓ₂ ⊓ ℓ₃ ↦ 0 ≠ ℓ₁ | not a lattice map | Check |
| 6.1(a) | two-element chains, totals (3, 3), (3, 2), (2, 3) | identity; none; none | val′(⊤) = val(⊤) forced | Check |
| 6.1 f(⊤) = ⊤ | [0, 1] → [0, 2] | f(⊤) = 1 ≠ 2 | excluded by definition | Check |
| 6.2 | S = [0, 1) → [0, 2] | extension sends 1 ↦ 1 ≠ 2 | total-rank hypothesis needed | Check |
| 6.2 | S = {0, K²} | identity and lines ↦ ℓ₁ both extend | density needed | Check |
| 6.2 reverse inequality | a ∈ S | val(a) = val′(g a) ≤ val′(⊤); density and continuity | automatic | stated |
| 7.1(b) | admissible for {x} ⇔ ∃ε, c_ε ≤ b | meet of ⋃_ε {b ≥ c_ε} is ⨅_ε c_ε | consistent | added |
| 7.1 | Lebesgue example | P_e(U) = class of a G_δ hull of U ∩ [0, 1]; P_e(ℚ) = ⊥ not admissible; P_e({x}) = ⊥, P_e([0, 1]) = ⊤ | consistent | Checks |
| 7.2 degenerate | c = 0; λ(U) = ∞ | e = ⊥ on short intervals ⇒ P_e(U) = ⊥, bound 0 = 0·λ(U); c > 0: c·∞ = ∞ | holds for every U | [0, ∞] reading |
| 7.2 sharpness | Lebesgue example, U = [0, 1/2]; U = [2, 3] | 1/2 = 1·1/2; 0 ≤ 1 | c = 1 sharp | Check |
| 7.2 (M) needed | e(u, v) = class of [s(t), s(t) + t] ∩ [0, 1], t = v − u, s(t) = frac(1/t) | val ≤ t, so (S) with c = 1; c_ε = ⊤ for all ε; P_e({x}) = ⊤, 1 > 0 | (M) needed | Check |
| 7.2 ℓ_k → 0 needed | e ≡ ⊤, ℓ_k = 1 | 1 ≤ 1·1; P_e({x}) = ⊤, 1 > 0 | needed | Check |
| 7.2 route | c = 1/2, M = 1, ℓ = 0.1 | 2r ∈ (0.05, 0.1), nonempty; with M = c the interval is empty | M > c essential | none |
| 7.2 vs source | source hypotheses `short`, `mono`, ℓ = λ restricted to [0, 1] | `short` ⇒ (S) with c = val(⊤), ℓ_k = 2^(−k); λ(U ∩ [0, 1]) via `Measure.restrict_apply'` | special case | none |
| Filed counts (report only) | 𝔽₂³, filed §3(f), (g), (h) | 1,224 of 4,096 triples, 8,641 of 65,536 quadruples; (f), (g), (h) hold on all | correct | not in README |

Context, generality and vacuity:

- Every statement names its standing hypotheses in its sentence.
  - Layers 5–7 assume the complete-lattice structure of base §1.3(d).
  - 4.2 assumes no ⊥ or ⊤.
  - 5.1 and 5.2 assume only a complete lattice with a convergence class.
- No statement quantifies over data unrelated to the construction. Each headline mentions this roadmap's objects: isotone or positive valuations, rd, val-preserving maps, outer parts.

Duplication by object, at the pins:

- Mathlib has no lattice valuation, metric lattice or sorting inequality. Its `IsClosed.sInf_mem` and `IsLUB.mem_closure` are for linear orders only.
- Tau Ceti has no valuation of a lattice. A grep for "metric lattice", "isotone/positive valuation", "SupConvergenceClass" and "InfConvergenceClass" finds nothing relevant; "valuation" hits are valuations of fields and integral lattices.
- Base §§1.1–1.3 state the real-valued special cases. Each section here names them, and Scope and ownership lists them.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None from this design. The filed later parts (§§7–18, on filtrations with finite second moment) must be triaged against base Layers 3–8 and ContinuousRankLatticesAndFiltrationsPartII. The triage brief found that the source's Rescale and IntegerJumps files have no clear owner there.

## Gaps

None. The plan's `gaps` list is empty.

## Ownership and overlap

- `roadmaps grep -i` over main and the heads of the 414 open roadmap pull requests, which include the 53 of `scratch/open-pull-requests.md`:
  - "isotone valuation", "sorting inequality", "SupConvergenceClass", "InfConvergenceClass", "latticeClosure", "dense sublattice", "valuation on a lattice", "modular valuation" and "Birkhoff.*Lattice Theory" have no match.
  - "metric lattice" matches only "isometric lattice", "geometric lattice" and "symmetric lattice".
  - "positive valuation" matches only valuations of fields.
  - "closed sublattice" matches only ContinuousRankLatticesAndFiltrationsPartII §§9.3, 10.2 (inside routes) and EntropyProfilesAndGaussianModelsPartII (lattice words).
  - "Besicovitch" matches DimensionOfMeasuresAndDigitSets, GeometricMeasureTheory and GeometricCurrents, which use other objects.
  - "extension from a dense" matches AlgebraicCurves, AnalyticToricGeometryPartII and GromovHausdorffProkhorov, which use other objects.
- The four closest open roadmaps (`roadmaps overlaps ContinuousRankLatticesAndFiltrations`) are ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals. Their READMEs at their heads contain none of: closed or dense sublattices, sorting, isotone or positive valuations, metric lattices, convergence classes, minimal elements, outer parts, val-preserving maps. The one "separation quotient" hit (RealisationOfMatrixRankFunctionals) concerns measured systems.
- `roadmaps overlaps ContinuousRankLatticesAndFiltrations`:
  - no open pull request changes the base;
  - no id the base cites is dropped;
  - no id is defined only by an open revision.

  The cited base ids §1.1, §1.3 and §1.4 are those of the head of its pull request (6bd1b31). They are identical, in Layer 1, to the accepted board package.
- No declaration name of a roadmap is reused. The plan proposes names off the source's declaration names, for example a predicate for the sorting inequality instead of the source's class name, and an interval outer part instead of the source's `outerPart`.

## Sources

- **LSABC26** (lsernau/abc-lean at 6b1a33c). Basic.lean, Closure.lean and OuterMeasure.lean were read from the cache of the triage's scratch fetches of this work (no refusal), as were RealFiltration/Basic.lean and RealFiltration/Metric.lean for the downstream note. Extraction line = file line + 4. Witnesses:
  - Basic.lean:
    - IsSortingLattice, extraction line 74; dist_inf_le and dist_sup_le, 85 and 91; instances 96 and 101; completeSpace_of_monotone_or_antitone, 110;
    - ValuedLattice, 156; MetricLattice, 169; CompleteMetricLattice, 177; val_inf_supermodular, 196; relVal, 206; relVal_finset_inf_le_sum, 264;
    - dist_of_le, 275; eq_of_le_of_val_le, 279; IsModularLattice instance, 283; relVal_nonpos_iff, 294; tendsto_iff_tendsto_val, 301; dist_eq_val_add_sub, 311; dist_add_dist_eq, 315; dist_add_dist_sub_le, 326; relVal_eq_dist, 333; dist_eq_relVal_add_relVal, 336; exponent-1 instance, 342; lipschitzWith_val, 348; lipschitzWith_inf, 352; dist_apply_le_of_val_sub_le, 359; order dual, 368;
    - exists_tendsto_of_antitone and exists_tendsto_of_monotone, 385 and 397; convergence-class instances, 404 and 414; val_nonneg … relVal_le_relVal_sup_add_val, 445–470; MetricLatticeHom, 497; lipschitzWith, 506; DenseRange.exists_continuous_extension, 48.
  - Closure.lean: IsClosed.sInf_mem_of_directedOn, 37; exists_minimal_of_isClosed, 48; ofClosure, 58; exists_extension_of_dense, 76.
  - OuterMeasure.lean: val_iSup_le, 32; outerPart, 43; outerPart_mono, 46; le_outerPart_sup, 51; outerPart_union, 61; val_outerPart_le, 77, whose `short` hypothesis is at line 78.
  - RealFiltration/Basic.lean, module docstring, lines 24–25: filtrations with the mean form a valued lattice and the mean is strictly increasing. RealFiltration/Metric.lean, exponent-2 sorting instance, line 371.
- **Loc10** (arXiv 1005.5155v1), from the cached text: Definition 3, lines 129–134; Lemma 4, lines 140–146 (distributive lattices; "valuation metric lattice" at lines 147–150).
- The manifest's `roadmap` field is changed from the filed name to ContinuousRankLatticesAndFiltrationsPartIII, as in the other Part packages. `cited_for` now lists design section ids, and the LSABC26 locator names the files cited. `sources check`: 0 problems; `manifest_text_problems`: none.
- Not cited: Birkhoff's *Lattice Theory* (no legal copy, not needed), Halmos, and AAC26 (not needed). No text is missing; `needs-references.toml` is not written.

## Notes for the package

- Carriers follow the base. Isotone and positive valuations are predicates on val; a metric lattice is a positive valuation, a `MetricSpace` instance and a hypothesis that dist = rd. The base's real-valued and continuous rank lattice predicates, rd and rel are restated with identical bodies.
- Layers 5–7 take `[CompleteLattice L]` with the given order, as the base's filtration strand does.
- 5.3 for a general S needs a bounded order on the subtype, built from 5.3(a). The case ⊥, ⊤ ∈ S uses Mathlib's `Subtype.boundedOrder`.
- 7.2 is stated as `ENNReal.ofReal (val (P_e U)) ≤ ENNReal.ofReal c * volume U`.
- Avoid the source's declaration names. Avoid `Part` for the outer part.

## Dependency checks

Direction check (`gate --candidate … --only ContinuousRankLatticesAndFiltrationsPartIII`):

```
candidate: ContinuousRankLatticesAndFiltrationsPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
depcheck: 51 roadmaps, 175 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section needs (`gate --sections … --name ContinuousRankLatticesAndFiltrationsPartIII`):

```
sections: 0 finding(s) against 3e7ef4e918c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It did not check Mathlib or Tau Ceti names on this host. Every backticked Mathlib and Tau Ceti name and every file path in the README was therefore checked by hand against the pinned sources, and all exist.

## Suspicious text

None found in the brief's inputs, the base READMEs or the source files.
