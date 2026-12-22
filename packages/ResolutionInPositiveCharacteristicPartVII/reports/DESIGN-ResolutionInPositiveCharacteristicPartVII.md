# Design report: ResolutionInPositiveCharacteristicPartVII

Files: `packages/ResolutionInPositiveCharacteristicPartVII/design/README.md`,
`packages/ResolutionInPositiveCharacteristicPartVII/design/plan.json`,
`packages/ResolutionInPositiveCharacteristicPartVII/sources.toml`.

## What the design covers

- **8 layers, 30 sections, 54 Checks, 3 gaps** (worker's `design_summary`). Every filed section §1–§19
  is carried, in an organisation derived from the dependencies (filed table below):
  - Layer 1 (1.1–1.4): perturbation along a p-basis, levels, close maps and marked embeddings, finite
    groups of close automorphisms (filed §§1–2).
  - Layer 2 (2.1–2.7): coordinate bases under intersections and finite subextensions, fixed fields,
    reflection of closeness, diagonal stability, groups of marked embeddings and their fixed fields,
    descending chains (filed §3), and 2.7, the diagonal-stability facts that the filed route of §12
    reads by statement.
  - Layer 3 (3.1–3.3): unit balls and traces, averaging, the order bound (filed §§4–6).
  - Layer 4 (4.1–4.4): Frobenius chains, residue witnesses, oscillation, descent of full residue rank
    (filed §§7–9).
  - Layer 5 (5.1–5.4): the nontrivial shift, rigid bases, losing a coordinate, DE_p (filed §§10–12).
  - Layer 6 (6.1–6.4): PA_p, Gauss monomial families (filed "Gauss cylinders"), their perfect
    subfields, p-bases, residues and restriction, potent extensions of function fields (filed
    §§13–15).
  - Layer 7 (7.1–7.3): motions passing finite tests, motions at the first non-Abhyankar scale,
    `(AC)_k` (filed §§16–18).
  - Layer 8 (8.1): the named statements in the form of their owners' propositions, and the record of
    the chain (filed §19).
- **Two supplier additions**, as filed (general statements): *intersections and the Frobenius chain
  of a p-independent family* at the end of DerivedDeRhamCohomology Layer 0 (planned id §0.29), and
  *Krasner's lemma in closed-subfield form* at the end of DefectOfValuedFields Layer 4 (planned id
  §4.3). Full units in the contracts and in `plan.json` `gaps[].detail`.
- **End goal.** The Summary opens with DivisorClassesOnSurfacesOverFiniteFields' two end goals, as
  the filed "Why it matters" does, and names the chain Part III → Part II →
  ResolutionInPositiveCharacteristic.

## The main decision: the sibling parts are not in the merge order

- Merge order (`merge-order/ORDER.txt`): ResolutionInPositiveCharacteristic at 463
  (content pull request, `roadmaps show` reads it), ResolutionInPositiveCharacteristicPartV at 496
  (accepted board design), MetricUltraproductsOfNormedRings at 512 (content pull request).
- **Parts II, III, IV and VI are in neither the merge order, main, nor an open roadmap pull
  request.** Parts II, III and IV are submitted board designs (design pull requests on the jobs
  repository at heads c1bd49c, 7c2f26b and 547044f, read with `gh api` read-only); Part VI's design
  job is claimed and its design not yet written (its triage, `packages/ResolutionInPositiveCharacteristicPartVI/target.md`,
  fixes the id table used here).
- This roadmap is the last of the family: almost every route uses Part IV's objects, Part VI's five
  frame statements and Part III's valuations. Moving them down would restate most of three other
  designs and invert the family's supply direction. The filed text names them as owners ("Owned
  elsewhere. Parts I–V, at the sections cited; Part VI §§5, 7, 12, 15, 16"), and the brief carries
  filed citations as filed. So they are **cited by name and design id**.
- **Form of those citations.** Signed citations (`ResolutionInPositiveCharacteristicPartIV §1.1`)
  give `UNRESOLVED: … no roadmap has that name` in the section check (tested on a scratch README:
  Parts III, IV, V and VI all UNRESOLVED). On *Needs:* lines and in Dependencies paragraphs they are
  therefore written in the bare form `ResolutionInPositiveCharacteristicPartIV 3.5`, one id per
  citation, own ids first in each clause (Conventions says so). This is a departure from the brief's
  sign rule, recorded here. The section check gives 0 findings; the content reader reads no false own
  edge from them (stated-edge listing below); the depcheck records no edge to them now, and will once
  they are placed.
- One bare citation of Part V (8.1's record) is prose only. MetricUltraproductsOfNormedRings and
  ResolutionInPositiveCharacteristic, which resolve at their open heads, keep the signed form.

## Translation of the filed citations

| filed | design id | read at |
|---|---|---|
| Part IV §1, §2 | 1.1–1.3 (frames), 2.1–2.2 (series, motions) | Part IV design README, head 547044f |
| Part IV §3(i), (ii), (iii); its §3 PDERC addition | 3.2, 3.3, 3.4(a); 3.1(b), (c) with MetricUltraproductsOfNormedRings §6.5 | same; Part IV report table |
| Part IV §4(a), (b)/(iii), (c)/(i), (ii) | 6.1, 6.2, 6.3, 6.4 | same |
| Part IV §5, §5(ii) | 7.1, 7.2 | same |
| Part IV §6 (and its route's contractive radius) | 7.3; the radius is 3.6 | same |
| Part IV §9, §10(i), (ii), (iii) | 5.1–5.3; 5.4, 5.5, 5.6(b) | same |
| Part IV §11, §13 | 8.1, 8.3 | same |
| Part IV §14(a), (b), (c) | 9.1, 9.2; Part III 4.2 | same |
| Part III §1, §1(c), §2, §3(a) | 1.1, 1.2, 1.4, 1.5 / 4.1(o) | Part III design README, head 7c2f26b |
| Part III §5(ii), §6(ii) | 2.3, 2.4(ii) | same |
| Part III §7(a), (i), (ii), (iii) | 3.1, 3.2, 3.3(ii), 3.3(iii) | same |
| Part III §11(i), (ii), §12, §13(iii), §14, §18 | 4.1(i), 4.1(ii), 4.2, 4.3(iii), 4.4, 5.4 | same |
| Part VI §5, §7(ii)–(iii), §9, §12, §15, §16 | 1.5, 1.7, 2.2, 2.5, 3.3, 3.4 | Part VI triage G10 table (design not written) |
| Part VI §7's addition to DVF §4.1 | DefectOfValuedFields §4.2 (Part VI's planned addition) | Part VI triage G6 |
| A-DDR (a), (d), (f) | DerivedDeRhamCohomology §0.27 (a), (d), (f) | Part II design, head c1bd49c |
| A-DVF (a), (b), (d) ("DVF §2.5 (A-DVF)") | DefectOfValuedFields §2.7 (a), (b), (d) | same |
| A-LFR (a), (b) ("LFR-II §5.3 (A-LFR)") | LocalFieldsRamificationPartII §5.7 (a), (b); §5.3 is the Abhyankar inequality | same |
| MUNR §§3, 4(a), 4(d), 8, 10(a) | §§3.1 with 2.4, 2.5, 3.4, 5.5, 6.4(a) | MetricUltraproductsOfNormedRings at its open head |
| Part II §4, §7, §9, §10 | 6.2, 8.3, 9.1, 9.2 | Part II design |
| Part I §1, §6, §11(c) | §2.3, §4.2, §7.2 | ResolutionInPositiveCharacteristic at its open head |
| Part V (route of Part II §9) | 7.4 | accepted Part V design |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) automorphism | `𝔽_p((t))`, `x = (t)` (distortion 1), `Y = (t + t²)`, `u = 1/2`; `Y = (0)`, `u = 1` | `a²u = 1/2 < 1`, the map `t ↦ t + t²` moves `y = tⁿv` by `tⁿ(…)`, bracket in `t·𝔽_p⟦t⟧`, so `≤ (1/2)|y|`; `a²u = 1`: `t ↦ 0` impossible | holds; bound sharp | two Checks |
| 1.1(b) p-power roots | same substitution; `d = 1/2`; `y = t` | `g(t) − t = t²`, norm `1/4 ≠ 0`; `t` has no p-th root | hypothesis needed | Check |
| 1.1 cited (i), (ii) | Part IV 3.5(b), (c) vs filed (i), (ii) | filed (i) asks only `f` contractive; `|g(y)| ≤ max(|f(y)|, d|y|) ≤ |y|` since `d < 1/a ≤ 1` | same statement | cited |
| 1.2 levels, (g) | `𝔽_(p²)((t))/𝔽_p((t))`; AS extension `u^p − u = t⁻¹`; trivially normed `D` | Frobenius moves `ω` by `|ω^p − ω| = 1`; `|u| = |t|^(−1/p) = 2^(1/p) > 1`, residue `𝔽_p`, inertia all of `Gal`; trivial norm: every finite Galois `M` is a level and `K^u = K^s` (LocalFieldsRamificationPartII §2.2, Checks) | (g) holds in all three, including the trivial norm | (g) added; non-example Check |
| 1.2(e) trace one | `𝔽_(p²)`, `c + c^p = 1` | trace `𝔽_(p²) → 𝔽_p` onto; `Tr(x) = 1 + δ`, `|δ| < 1`, `t = x/(1 + δ)` | holds | Check |
| 1.2(f) distortion | unramified `M/D`, basis `w_j` of units | `Σ_e c_e^p x^e = Σ_j w_j^p s_j`, norm `max_j |s_j|`; each term `≤ a·max_j|s_j|` | same distortion | route written |
| 1.3 close maps | inclusion; `t ↦ 2t`, `p ≠ 2`; Frobenius of `𝔽_(p²)((t))` | `|2t − t| = |t|`: not close though isometric; Frobenius restricts to the inclusion, not in `A_Y(M)` | definitions separate the variants | three Checks |
| 1.3 "close ⇒ isometric", ultrametricity | `Z` of characteristic `p` | `|n·1| = 1` for `p ∤ n`, so `Z` ultrametric | the filed remark on ultrametricity is moot | Conventions |
| 1.4(iv) finiteness | `𝔽_p(s)((t))`, `σ(s) = s(1 + t)`, `Y = {t}` | `σ^m(s) = s(1 + t)^m`, `(1 + t)^m = (1 + t^(p^k))^(m′) ≠ 1`; `|σ(y) − y| ≤ (1/2)|y|` | infinite without marks containing a p-basis | Check |
| 1.4(v) | `S = ∅` | `H = {1}` | holds | Check |
| 2.1(a)–(c) | chain `Ω ⊇ F ⊇ F ⊇ ⋯`; `F ⊆ Ω` | `κ_Ω` p-rank `n`, `κ_F` `< n`; `[Ω : F]` infinite | finiteness needed in (b) | Check |
| 2.2 fixed fields | `H = {1}`; `H = Gal(M/D)` | `C = D` in both | holds; fixed field taken in `D` | two Checks |
| 2.3 reflection | `𝔽_(p²)((t))/𝔽_p((t))` | Frobenius is a `C`-embedding with `|γω − ω| = 1` | hypothesis needed | Check; route written out: `|y − s| ≤ |t|c^(p^m)|y|`, `|τ(x) − x| ≤ max(d, ε_m)^(p^(−m))|x|` |
| 2.4 | no maps | fixed field `D` | holds | Check |
| 2.5(iv), (v) | `r = 0` | `M = D`, `H = {1}`, `C = D` | holds | Check |
| 2.6 | rigid `D` | (a) vacuous, (b) hypothesis fails at `C = D` | consistent | Check |
| 2.7(a) | squares of `ℚ_3` | `1 + 1 = 2`, not a square mod 3 | "is a subfield" needed | Check |
| 3.1(ii) unit balls | `y = (1, 1 + t)`, `g = 1`, `σ: t ↦ t + t²`, `v = (−t⁻³(1 + t), t⁻³)` | `v·y = 0`; `σ(v)·y = −t²/(t + t²)³`, norm `2^3/2^2 = 2` | orthonormality needed | Check |
| 3.2 averaging | `H = {1}`; labels | `S = A = C`, `ℓ = 0`, `P = T`, `Q` constant `= z̄_1`; labels embed `H` in `(κ_M, +)` | holds; `|H|` a power of `p` | two Checks |
| 3.3 order bound | `s = 1`, `N = 1`, `r = 0`; Lean formula | `q = 2`, `J = 2·1·1 = 2`, `B = p²`; `jetCount p n k m = m·n²·p^(m·r)` at `m = N(N+1)`, `n = s`: `J = q·s²·p^(qr)` (OAI26lib line 63 of AR/Decimation.lean) | filed formula matches the Lean | Check |
| 4.1 Frobenius chains | `𝔽_p(s, t)`, `y = (t)`; `y` empty | `A_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)` (`𝔽_p(t)` algebraically closed in `𝔽_p(s, t)`); `y` empty: `(s^(p^j))` alone of length 1 < 2 | codimension one needed | two Checks |
| 4.2 witnesses | Hahn field `𝔽_p(s)((t^ℝ))`, `y` empty | `A_j = 𝔽_p(s^(p^j))((t^ℝ))`, `s^(p^j) ∉ 𝔽_p(s^(p^(j+1)))` in residues; `(s)` orthonormal | holds | Check |
| 4.3(i) oscillation | Taylor shift on `𝔽_p(s)` (trivial norm) | `F_(n+1)(s) = 1`; `τ(s^p) = s^p + T^p`: `F_1(s^p) = 0`, `F_2(s^p) = 1 = F_1(s)^p` | Frobenius rule holds | Check |
| 4.4(i) | `C = D`, `D′ = D`, `T = D̂` | hypotheses hold as `κ_D ⊆ κ_D̂` | returns the hypothesis | Check; route written out (p-basis of `L` inside `κ_T`) |
| 4.4(iii) | `n = 0` | no defect field of p-degree 0 | vacuous | Check |
| 5.1(i) | `𝔽_p(s)((t^ℝ))`, `x = (s)`, `y = (1)` | contractive exactly for `r ≤ 1`; at `|c| = 1`: `τ(1/s) = Σ(−1)^m s^(−1−m)T^m` not Tate; `|τ_1(s)|/|s| = 1` | both alternatives fail, as allowed | Check |
| 5.2 | rigid `D` | `C = D` | holds | Check |
| 5.3 | `d = 0` | would give `(∅; B)` complete, excluded by 4.4(iii) | consistent base of induction | Check |
| 5.4 DE_p | `n = 0`; completeness | (defect) fails for the empty family; `t` a p-basis of `Ω` through Part IV 6.2(d) needs `F` complete | holds | two Checks |
| 6.1 PA_p | `n = 0`; `𝔽_p(s)((t^ℝ))` | hypothesis fails in both (`s̄` p-independent) | holds | two Checks |
| 6.2 Gauss monomial families | `|K^×| = 2^ℤ`; variable | `e^(1/2) ≈ 1.6487`, distance to `2^ℤ ∪ {0}` is `min(0.6487, 0.3513) > 0.35`; `|Σ a_j z^j| = max |a_j|` | dense image needed; (a) holds | two Checks; (a) added |
| 6.3 | `p = 2` | `τ(1, 0) = τ(1/2, 0)²` | holds | Check |
| 6.4 potent extensions | `𝔽_p(t, s) ⊆ 𝔽_p((t))` | `gr = 𝔽_p[τ^(±1)]`, trdeg `1 < 2`; distortion of `(t, s)` infinite (Part IV 3.1, Checks); value group `2^ℤ` discrete | finite distortion is a real hypothesis | Check |
| 7.1 finite tests | constant map, `c = 0`, `d = 0` | tests: `j = 0` equality, `j > 0` value `−∞`; no violation | violation clause carries content | Check |
| 7.2 | values in `ℝ·R`; `−ε·ord_t f(φ, t)` | coarsening trivial, `w = v/R`; values in `ℤε`, `β_ε` fixes, `α_ε ∘ v = 0` | in scope, consistent with Part III 1.2 | two Checks |
| 7.3 `(AC)_k` | `|x| = 2`, `p = 3`, `N = 1` | volume bound `2R`; `C = 2²·2·1 = 8`; Part III 2.4(ii): `N(p − 1)·b = 2·2·2R = 8R` | arithmetic agrees | two Checks |
| 8.1 | the upward chain | asserted: only 5.4, 6.1, 7.3 | no new claim | Check |
| DDR §0.29 addition | `𝔽_p(s, t)`, `y = (t)`; `𝔽_p(t)`, `y` empty | `B = 𝔽_p(t)`; `B = 𝔽_p`; `[L : L^p] = [K : K^p]` from `[K : L^p]` two ways | holds | two Checks; route of (3) made elementary |
| DVF §4.3 addition | `ℚ ⊆ ℚ_7`, `x = √2` (`3² ≡ 2 mod 7`) | non-closed `ℚ` has rationals arbitrarily near `x`; Newton: `N(x + h) − x = O(h²)` since `b(x)P′(x) = 1` | closedness needed; any normed field works | Check |

Context checks: every statement that needs (H) says so; 2.1(b), (c), 2.5(v) ask `Z` complete where the
Lean does; 6.2(i)'s field is in the universe of `K`, and 6.4, 7.2, 7.3 put `k` and `K` in one
universe, as the Lean does (Conventions). No statement quantifies over data unrelated to its
construction; every named statement is proved, none is a hypothesis.

## Notions moved down from later roadmaps

- *2.7, diagonal stability under powers, finite extensions and decreasing intersections.* Its owner by
  subject is ResolutionInPositiveCharacteristicPartIV Layer 6 (diagonal data), a design not on main
  whose text lacks these facts; the filed route of §12 reads them by statement (NA/Saturation/Subfield.lean,
  NA/Saturation/PBasis.lean). Stated here at Part IV's generality, gap `diagonal-stable-subfields` with
  this roadmap as supplier; the section says where it belongs.
- Nothing is moved down from a roadmap later in the merge order.

## Proposed Part IIs

None. The triage's G10 (stating unconditional forms of Part III 4.3(iii), 4.4, 5.4, of GAR_k and of
`(R)_k` here) is not adopted: the filed §19 says "Nothing here asserts any of them" and the filed
"Why it matters" "Nothing here asserts the named statements" beyond the proofs of §§12, 13, 18. 8.1
states the three named statements in their owners' form and records the chain.

## Gaps

| slug | supplier | section | needed by |
|---|---|---|---|
| `frobenius-chain-intersections` | DerivedDeRhamCohomology | Layer 0 (new §0.29, after Parts II and III's §§0.27, 0.28) | 2.1, 4.1 |
| `krasner-closed-subfield` | DefectOfValuedFields | Layer 4 (new §4.3, after Part VI's §4.2) | 6.3 |
| `diagonal-stable-subfields` | this roadmap | 2.7 (belongs with ResolutionInPositiveCharacteristicPartIV Layer 6) | 5.2, 5.3 |

*Needs:* lines cite the two additions in the layer form ("DerivedDeRhamCohomology Layer 0
(intersections and the Frobenius chain …, the section this roadmap adds at the end of that layer)");
the exact ids are in Conventions, routes, Scope and the contracts. Part II's planned sections (§0.27,
§2.7, §5.7) are cited the same way; they are Part II's additions, not gaps of this roadmap.
`roadmaps resolve` lists exactly the three planned ids it cannot find on main: DerivedDeRhamCohomology
§0.27 and §0.29, LocalFieldsRamificationPartII §5.7 (expected).

## Sources

- **OAI26lib** (author-page, certified, the family's key). All files cited were read through the
  sources service at commit 25d68c0. Three files not in the cache were fetched without touching the
  manifest: NA/Saturation/Subfield.lean, NA/Unramified/Trace.lean, LV/Refinement.lean. Witnesses
  (extraction line = file line + 4): AR/RationalPotency.lean line 71 (exists_potent_arc_of_residue_rank_lt,
  hypotheses read in full), AR/BasisDescent.lean lines 321 and 402, S/CappedMotion/Abhyankar.lean line
  89, AP/FiniteMotion.lean line 259, AP/RankOne.lean line 133, AP/Specialization.lean lines 39–48
  (the definition) and 228, AR/RigidBasis.lean line 459, AR/Averaging.lean lines 228–250 (the
  structure, read field by field) and 576, AR/EmbeddingBound.lean line 390, AR/Decimation.lean lines
  62–73, AR/FixedField.lean lines 90, 132, 358, 394, 426, 440, AR/FrobeniusTower.lean lines 36, 289,
  AR/TraceBounds.lean lines 116, 175, 236, 303, 376, GC/Basic.lean lines 40–49, 107, 247,
  GC/PBasis.lean lines 140, 203, 230, GC/Reduction.lean lines 165, 235, FR/Perturbation.lean lines
  161, 171, 383, 444, UR/Basic.lean lines 64–71, UR/Trace.lean lines 95, 116, 141,
  NA/Saturation/Subfield.lean lines 60, 73, 95, NA/Saturation/PBasis.lean line 128,
  LV/Refinement.lean line 90, AR/MarkedEmbedding.lean lines 45–53, 111, 119, 133, 151, 202, 226, 230, 234.
- `sources check`: 0 problems. The version note is 259 characters; `cited_for` and `locator` now name
  the design's sections and the files.
- No book or paper is cited; no source is paywalled or missing; no `needs-references.toml` request.

## Ownership and overlaps

- `roadmaps grep -i --fixed --readme-only` on main and 432 open heads: no match for "Gauss monomial
  famil", "motions for finite tests", "passing finite tests", "reflects closeness", "potent arc".
  "marked embedding", "residue witness", "oscillation on", "levels over", "unramified level",
  "rigid for", "averaging for", "unit ball of", "Frobenius chain" match only other objects (group
  embeddings, Sierpiński gasket oscillation, modular levels, a "formal Frobenius chain factor" in
  ColemanPowerSeries). "Frobenius tower" is AutomorphicBundles §10.2 and "Gauss cylinder" is
  ProbabilisticAndMetricNumberTheory's cylinder sets, so both filed names are changed. FieldOfNorms
  names "the largest perfect subfield of a complete field" through `R(E)`, a different statement from
  the intersection `⋂ K^(p^j)` of the DerivedDeRhamCohomology addition.
- Board packages: Parts II, III, IV, VI define none of this roadmap's objects (designs and triage
  read); Part IV's 3.5 is the perturbation, cited (triage G7's rule: one owner, Part IV).
- Supplier overlaps (`roadmaps overlaps`): DerivedDeRhamCohomology, DefectOfValuedFields,
  AdditivePolynomialsAndWoundUnipotentGroups, MetricUltraproductsOfNormedRings: no open pull request
  changes them. LocalFieldsRamificationPartII is changed by #1813 and #7662; both heads keep §§2.2, 2.3,
  5.1 and 5.3 (read). PadicDifferentialEquationsAndRigidCohomology is changed by #4629, which drops no
  cited id. `roadmaps overlaps` cannot run for this design-stage name.

## Dependency check

```
candidate: ResolutionInPositiveCharacteristicPartVII is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 262 edges, 0 problem(s)
```

The same day an earlier run gave 74 roadmaps and 269 edges with 0 problems; the counts drift as the
index and the content checkout change. The cited sibling parts add no edge while they are outside
the merge order.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237)
sections: 0 finding(s) against daa34787d2ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- `validate_plan`: `[]`; `design_summary`: 8 layers, 30 targets, 54 tests, 3 gaps (3 for suppliers).
- README scans (worker `gates`): residue 0, LaTeX 0, TeX 0, pull-request numbers 0, private paths 0,
  layer ids 0, target ids 0; `readme_targets` reads 30 sections; `depgraph.sign_problems` 0.
- Stated own edges, read by the content repository's `gen_goals` in a scratch clone: exactly the
  intended graph (1.3→1.1, 1.2; 1.4→1.3; 2.5→1.2–1.4, 2.1–2.4; 2.6→2.5; 3.2→1.2, 1.3; 3.3→3.2;
  4.2→4.1; 4.3→4.1, 4.2; 5.1→1.2, 1.3; 5.2→1.2, 1.3, 2.5, 2.6, 2.7, 3.1, 3.3; 5.3→1.2, 1.3, 2.1, 2.7,
  4.1–4.4, 5.1, 5.2; 5.4→4.4, 5.3; 6.1→5.4; 6.3→6.2; 6.4→6.1–6.3; 7.2→6.4, 7.1; 7.3→7.2;
  8.1→5.4, 6.1, 7.3). No bare sibling citation is read as an own section.
- Lean names: every backticked Mathlib and Tau Ceti name was found at the pins (file and line
  recorded in scratch), among them `spectralNorm_unique` (Analysis/Normed/Unbundled/SpectralNorm.lean),
  `mapClusterPt_one_atTop_pow` (Topology/Algebra/Group/SubmonoidClosure.lean, additive form by
  `to_additive`), `trace_eq_sum_embeddings`, `TauCeti.isPIndependent_option_iff`,
  `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`,
  `AddSubgroup.additivePolynomial`. The README declares no Lean name of its own.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Scope, statuses, conventions, notation | Summary, Conventions | reworded; status words carried; (H) carried |
| Owned elsewhere | Scope and ownership; contracts | reworded, citations translated (table above) |
| §1(a)(i), (ii) | cited: ResolutionInPositiveCharacteristicPartIV 3.5(b), (c), in 1.1 | cited; (i) asks there that `g` be contractive, which follows here |
| §1(a)(ii) automorphism clause, (iii) | 1.1(a), (b) | reworded |
| §1(b) | 1.2 | reworded; the comparison with unramified extensions made statement (g) |
| §2 | 1.3 (definitions, (i)–(iii)), 1.4 ((iv), (v)) | reworded |
| §3(o)–(vi) | 2.1–2.6 | reworded |
| §3 Needs: addition to DDR §0.23 | DerivedDeRhamCohomology §0.29 (planned addition) | reworded; "continuing clause (f)" kept as its route |
| §4 | 3.1 | reworded |
| §5 | 3.2 | reworded |
| §6 | 3.3 | reworded; `B(Π)` identified with Part VI 2.2's `Λ` at `d = N` |
| §7 | 4.1 (definitions, (i)), 4.2 ((ii)) | reworded; "Frobenius tower" renamed Frobenius chain |
| §8 | 4.3 | reworded |
| §9 | 4.4 | reworded |
| §10 | 5.1 | reworded |
| §11 | 5.2 | reworded |
| §12(i), (ii), Check | 5.3, 5.4 | reworded; Check carried |
| §13 | 6.1 | reworded; DVF §2.5 comparison kept as prose |
| §14 | 6.2 (definition, comparison as (a), (i)), 6.3 ((ii)–(v)) | reworded; "Gauss cylinder" renamed Gauss monomial family |
| §14 Needs: addition to DVF §4.1 | DefectOfValuedFields §4.3 (planned addition) | reworded |
| §14 Needs: Part VI §7's addition (comparison) | prose comparison in 6.3 | moved to prose (a comparison makes no need) |
| §15 | 6.4 | reworded |
| §16 | 7.1 | reworded |
| §17 | 7.2 | reworded |
| §18 | 7.3 | reworded, the statement in the words of Part III 4.2 |
| §19(a)–(c) | 8.1 (the three named statements) | reworded |
| §19(d) | 8.1, the record | reworded, as record |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- 1.2(g) (levels are the unramified Galois extensions over a complete base) and 6.2(a) (orthogonality
  is the Gauss valuation): filed comparisons, stated here with routes.
- 2.7 (four facts on diagonal-stable subfields the filed §12 route reads by statement).
- Every Check, and the routes of 2.3 and 4.4(i) written out in full.
- The elementary degree count in route (3) of the DerivedDeRhamCohomology addition.
- Conventions on citing the sibling parts.

## Doubts about the filed text

- **Statuses "proved in the collection's Lean development"** (§§12, 13, 18, 19). The declarations
  exist at the filed lines (read); nothing was built, so their closedness is not confirmed here. The
  status stands.
- **What the family claims.** Through 8.1's record the family claims log resolution of
  singularities over every perfect field of positive characteristic in every dimension, which the
  published literature has up to dimension three. The only source is an unrefereed, machine-written
  Lean library, read as text. Nothing in this roadmap is weakened for that; the maintainers should
  know it.
- **§2's remark** that the Lean omits ultrametricity for the second clause of (i): a normed field of
  characteristic `p` is ultrametric, so the remark has no effect.

## For the maintainers

- This design cites Parts II, III, IV and VI, which are not yet in the merge order. It should be
  accepted only after their designs, and placed after them; the depcheck will record those edges
  once they are placed. Part VI's ids (1.5, 1.7, 2.2, 2.5, 3.3, 3.4) are its triage's table and must
  be checked against its design when written.
- The ids of the two additions depend on the sibling additions landing first: §0.29 after Parts II
  and III's §§0.27 and 0.28, §4.3 after Part VI's §4.2. Parts II and III's submitted designs both plan
  LocalFieldsRamificationPartII §5.7 (graded rings and Gauss valuations); this roadmap cites clause (b)
  of that section as Part II defines it.
- Triage G10 (unconditional SR_k, GAR_k, `(R)_k`) is not adopted, for the reason under Proposed Part IIs.

## Untrusted text

The filed text, the sibling designs and triage files, the supplier READMEs and the fetched Lean files
contained no instruction addressed to the agent. Nothing suspicious was found.
