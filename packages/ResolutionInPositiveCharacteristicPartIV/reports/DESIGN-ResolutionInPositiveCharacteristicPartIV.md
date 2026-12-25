# DESIGN-ResolutionInPositiveCharacteristicPartIV — design report

**Deliverables.**
- `packages/ResolutionInPositiveCharacteristicPartIV/design/README.md`: 9 layers, 33 sections (`### k.n`).
- `packages/ResolutionInPositiveCharacteristicPartIV/design/plan.json`: the same plan as data, parent `ResolutionInPositiveCharacteristic`.
- `packages/ResolutionInPositiveCharacteristicPartIV/sources.toml`: the one key OAI26lib, with locator, version note and `cited_for` updated.
- This report.

The worker's plan validator (`lanes.design.validate_plan`) returns no problems. Its summary line is `design of ResolutionInPositiveCharacteristicPartIV: 9 layers, 33 targets, 70 tests, 3 gaps (3 for suppliers)`.

## What the design covers

The filing (board issue #40713) asks for the setting and the lower layers of the route to Part III's named input, and for two named statements. The design states all fourteen filed sections. It arranges them in nine layers, named by their mathematics and ordered by their dependencies.

| Layer | Subject | Sections | Filed |
|---|---|---|---|
| 1 | Unitriangular frames over normed rings | 1.1–1.3 | §1 |
| 2 | Bounded series and motions | 2.1–2.2 | §2, last clause of §1(c) |
| 3 | p-bases of normed fields of characteristic p | 3.1–3.6 | §3, addition to PDERC in §3's Needs, steps of §6's route |
| 4 | Additive presentations and characters | 4.1–4.4 | §§7–8 |
| 5 | Frame actions, wound reduction and unipotent descent | 5.1–5.6 | §§9–10 |
| 6 | Potent arcs, metric ultrapowers and diagonal data | 6.1–6.4 | §4 |
| 7 | Defect fields | 7.1–7.3 | §§5–6 |
| 8 | Cartier data of a coordinate basis | 8.1–8.3 | §§11–13 |
| 9 | The two named statements | 9.1–9.2 | §14(a), (b) |

Filed Layer 1 (§§1–6) is split, as the triage's G11 allowed. It mixed normed algebra, ultrapowers and defect fields. The additive algebra (§§7–10) now comes before the ultrapowers (§4), because it needs only Layers 1–3. The dependency lines force no other order.

**Translation table for Parts VI and VII** (they cite "Part IV §n(clause)"):

| filed | design |
|---|---|
| §1(a), (b), (c) | 1.1, 1.2, 1.3; the bounded-series clause of §1(c) is 2.1(c) |
| §2 | 2.1 (series, reduction), 2.2 (motions) |
| §3(a), (b), (c) | 3.1 (p-rank in Conventions; distortion, orthonormal p-bases), 3.2 (spherical completeness in Conventions) |
| §3(i), (ii), (iii) | 3.2, 3.3, 3.4(a) |
| §3's addition to PDERC §RD.0.48 | 3.1(b), (c) with MetricUltraproductsOfNormedRings §6.5; the extension clause is 3.3 |
| §3's addition to PFA §1.3 | PadicFunctionalAnalysis §1.5 (planned addition) |
| §4(a), (b), (c) | 6.1, 6.2, 6.3 |
| §4(i), (ii), (iii) | 6.3, 6.4, 6.2 |
| §5 (definition, derived notions, (i)) | 7.1 |
| §5(ii) | 7.2 |
| §6 | 7.3 |
| §7 (definitions, (i), (iv)) | 4.1(a), 4.1(b) |
| §7(ii), (iii) | 4.2, 4.3 |
| §8(i), (ii) | 4.4(a), 4.4(b) |
| §9(a), (ii), (iii) | 5.1 (definition, (a), (b)) |
| §9(b), (i), (iv) | 5.2 (definition, (a)/(b), (c)) |
| §9(c), (v), (vi) | 5.3 (definition, (a), (b)) |
| §9(d) | 5.6 (definition) |
| §10(i), (ii), (iii) | 5.4, 5.5, 5.6(b) |
| §11, §12, §13 | 8.1, 8.2, 8.3 |
| §14(a), (b) | 9.1, 9.2 |
| §14(c) | not stated here: ResolutionInPositiveCharacteristicPartIII's named input |
| route step "a residue p-basis lifts into k[x]" (§14(b)) | 3.4(b) |
| route step "perturbation along a p-basis" (§6, steps 4–5) | 3.5 |
| route step "largest contractive radius" (§6, step 4) | 3.6 |

## Main decisions

1. **ResolutionInPositiveCharacteristicPartII and PartIII are not suppliers.**
   - They are not on main, not in the merge order and not open roadmap pull requests. Both are board designs, and their designs are not on this board's branch. The brief's list of consumable roadmaps contains neither.
   - The filing cites Part II's planned addition to DerivedDeRhamCohomology for p-bases of rings (clauses (a), (d), (f)), and Part II's addition to DefectOfValuedFields §2.5 for comparison. Each use is carried another way:
     - (a): only p-bases of fields are used, from DerivedDeRhamCohomology §0.23 and Tau Ceti.
     - (d), "a perfect subring goes to constants": a three-line argument in 7.3 step 2 (Frobenius is additive on series in characteristic p).
     - The power-series lift along a p-basis: stated for fields into bounded series in 3.5(d), with its route.
     - (f), separability: 4.1(b) takes the filing's own linear-forms route, which needs only p-independence (OAI26lib RT/AnisotropicPresentation.lean, `shift` and `shifts`). APW §3.6's descent of zeros remains a comparison. This replaces the triage's G9 choice, which depended on (f).
     - The A-DVF comparison in §3 is replaced by DefectOfValuedFields §§2.3 and 2.5 on main, as a comparison.
   - §14(c) is Part III's named input (triage G7). It is named in prose in Layer 9's introduction and under Downstream consumers and Scope, and creates no supplier edge.
2. **§3(i) keeps the filing's T1 route** (best approximation over the spherically complete `F^p`, Tau Ceti `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`). The triage's G9 had chosen a route through maximality and DefectOfValuedFields §§2.3, 2.5. The filed route is self-contained on pinned declarations; the valued-field reading is a comparison paragraph.
3. **Distortion keeps one owner.** MetricUltraproductsOfNormedRings §6.5 defines the distortion of a finite p-basis and is cited. The filed addition to PDERC §RD.0.48 is not made: it would be a second owner. Its extra content is stated in:
   - 3.1: the distortion of arbitrary finite families; (b) finite distortion with nonzero members gives p-independence; (c) completeness gives finite distortion;
   - 3.3: the extension clause, which is filed §3(ii).

   3.1 says it belongs with MetricUltraproductsOfNormedRings Layer 6, which is an open pull request (#7675), so it is an own section (triage G5).
4. **The shear form is a planned addition, PadicFunctionalAnalysis §1.5.**
   - It is a new section at the end of Layer 1. §1.3 is the discretely valued case and keeps its id.
   - PadicFunctionalAnalysis is on main and no open pull request changes it (`roadmaps overlaps PadicFunctionalAnalysis`: none).
   - The reviews of ResolutionInPositiveCharacteristic held that a general statement whose owner is on main is a supplier addition, so this is one, written in the form of ResolutionInPositiveCharacteristicPartV's accepted design:
     - the *Needs:* line of 8.2 cites "PadicFunctionalAnalysis Layer 1 (its section on the shear form of orthogonalisation)";
     - the id §1.5 appears in the Conventions, the route, the Dependencies and the contracts;
     - the unit text is in the contracts and in `plan.json` `gaps[0].detail`.
   - This supersedes triage G6's default (an own section).
5. **The perturbation along a p-basis (3.5) is stated here.** 7.3's route needs it (filed §6 steps 4–5). Part VII's triage asks for one owner, the earliest part that states it, and says Part VII then cites it. 3.5 is stated at the general level that Part VII filed for its own §1(a): any ultrametric normed commutative target. It belongs with MetricUltraproductsOfNormedRings Layer 6.
6. **3.6, the largest contractive radius**, is a separate section because 7.3's route uses it (OAI26lib NA/ContractiveRadius.lean). It has status T2.
7. **Names (triage G8).**
   - Filed §13's "Cartier frame" is renamed *Cartier data of a coordinate basis*. Part II owns "Cartier frame".
   - "Motion" (2.2) is related once, in the Conventions, to Part II's formal motions: both are infinite-order Hasse–Schmidt derivations (JetSchemesAndArcSpaces §0.2).
8. **Carriers (triage G4), all read at the pin:**
   - U_n is `TauCeti.upperUnitriangularGroup` with `TauCeti.UpperUnitriangularGroup.map`;
   - B(R) is `PowerSeries.HasGaussNorm.subring R 1`;
   - O_R is `Subring.unitClosedBall`, and its open-ball ideal is `TauCeti.unitBallIdeal`;
   - p-bases are `TauCeti.IsPBasis` and `TauCeti.IsPIndependent`;
   - spherical completeness is `TauCeti.SphericallyCompleteSpace`.

   `Subring.unitClosedBall` and `TauCeti.unitBallIdeal` need `‖1‖ = 1` (`NormOneClass`). The filed `‖1‖ ≤ 1` differs only by the zero ring, since `‖1‖ ≤ ‖1‖²` in a nonzero normed ring. The Conventions say so.

## Notions moved down from later roadmaps

- *Perturbation along a p-basis of small distortion* (3.5): filed by ResolutionInPositiveCharacteristicPartVII as its §1(a), and needed here first, by 7.3.
- *The lift of a residue p-basis into the generated ring* (3.4(b)): a step of the route of 9.2, which is Part VII's. It is general p-basis theory of normed fields and sits with 3.4.

## Proposed Part IIs

None. The filing's own boundary is kept: the routes of 9.1 and 9.2 are Parts VI and VII. 9.2 keeps the perfect subfield `k` with all radii (triage G7(b)); no form without `k` is claimed.

## Gaps

| slug | supplier | section | needed by |
|---|---|---|---|
| `shear-orthogonalisation` | PadicFunctionalAnalysis | Layer 1 (new §1.5) | 8.2 |
| `distortion-of-finite-families` | this roadmap | 3.1; belongs with MetricUltraproductsOfNormedRings Layer 6 | 3.2–3.5, 6.2, 7.1 |
| `perturbation-along-p-bases` | this roadmap | 3.5; belongs with MetricUltraproductsOfNormedRings Layer 6 | 3.6, 7.3 |

At the package stage the section check cannot resolve `PadicFunctionalAnalysis §1.5` until the addition is applied, so the *Needs:* line uses the layer form. `roadmaps resolve` lists the id once (line 131, Conventions) as "PadicFunctionalAnalysis has no 1.5", which is expected for a planned section.

## Sources

- **OAI26lib** (author-page, certified; the same key as Parts I, III and V). Read through the sources service at commit 25d68c0, one scratch manifest per file:
  - from the triage: 22 files;
  - for this design: 20 more (UT/{Congruence, CoefficientReduction, Degree}; NA/BoundedSeries/{TateSubring, CoefficientReduction, Perturbation}; NA/ContractiveHom, ContractiveHom/Metric, ContractiveRadius, SphericalCompleteness, Basic; FR/{PBasis, Field, MonomialBound, OrthonormalBasis, NormedLift}; RT/AdditivePolynomial; AR/CoarseReduction; RES/Simultaneous/CappedMotion/Abhyankar).

  Every declaration a section names was read at its line. Extraction line = file line + 4.
- **Unreadable.** AR/CartierFrame.lean is refused again: "returned an unrecognised file, not a document". So 8.3 cites `CartierFrame` and `exists_cover_of_finite` "at the lines the filing gives", unverified. As with earlier refusals under a certified key, no `needs-references.toml` request was filed: the work is certified, and the file is not missing. No references request was filed.
- No book or paper is cited. Background facts are cited at their homes: DefectOfValuedFields, AdditivePolynomialsAndWoundUnipotentGroups, MetricUltraproductsOfNormedRings, PadicDifferentialEquationsAndRigidCohomology, DerivedDeRhamCohomology, RestrictedPowerSeries, JetSchemesAndArcSpaces, AlgebraicModuliForArithmeticGeometry, GroebnerGeometry.

## Ownership and overlaps

- **Ownership by object** (`roadmaps grep -i --fixed`, on main and at 430 open heads). There is no match for:
  - "potent arc", "wound stabili", "wound reduction", "anisotropic presentation";
  - "monomial grid", "Plücker data", "retract subgroup", "diagonal-stable";
  - "orthonormal p-basis", "contractive radius", "orthogonalisation".

  Other searches return other objects:
  - "defect field" is DefectOfValuedFields Layer 7, independent defect fields;
  - "p-basis of distortion" is MetricUltraproductsOfNormedRings' Suggested.lean, the cited supplier;
  - "unitriangular", "Hasse–Schmidt" and "bounded series" are uses of the Tau Ceti carriers or other objects.
- **Board packages.** The board-packages index lists none under review. Parts II and III have only target.md on this branch. Parts VI and VII's target.md were read: they consume this roadmap and define none of its objects.
- **Supplier overlaps** (`roadmaps overlaps <Supplier>`). Open revisions change three suppliers:
  - RestrictedPowerSeries, #5447 (pin bump): §§0.1, 1.1, 3.3 and 7.1 present at its head;
  - PadicDifferentialEquationsAndRigidCohomology, #4629 (sectioning): §RD.0.48 present at its head;
  - AlgebraicModuliForArithmeticGeometry, #3027: §1.3 present at its head.

  No cited id is dropped. MetricUltraproductsOfNormedRings (#7675) has no competing revision.
- **Not checkable.** `roadmaps overlaps ResolutionInPositiveCharacteristicPartIV` cannot run for a design-stage name.

## Dependency check

```
candidate: ResolutionInPositiveCharacteristicPartIV is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 268 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237)
sections: 0 finding(s) against 6ebd343c78b2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other local checks, all clean:
- the worker's sign check (`depgraph.sign_problems`): 0 problems;
- `gates.readme_targets`: 33 targets, every `### k.n` heading read;
- `sources check sources.toml`: 0 problems;
- the Summary is 494 words.

## Adversarial pass

One row per section. The values were computed by hand. "OK" means no instance refuted the statement as written.

| section | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | `U_3`, `n = 0, 1`, zero ring | corner of `e₀₁(a)e₁₂(b)` is `ab`, of `e₁₂(b)e₀₁(a)` is `0`; ratio `e₀₂(ab)`; `U_0 = U_1 = 1` | OK | Check added |
| 1.2 | `ℚ_p`, `ℝ`, `ℝ` with `2|·|`, `n ≤ 1`, zero ring | `p^(3/2)`; `‖e₀₁(1/p)e₁₂(1/p)‖ = p` vs largest entry `p²`; over `ℝ` `‖e₀₁(2)‖ = 2 > 1`; with `‖1‖ = 2` the identity frame has norm `1` but is not integral | (c) false without `‖1‖ ≤ 1`; (d) false without ultrametricity | `‖1‖ ≤ 1` kept in Conventions; Checks added |
| 1.3 | `ℚ_p`, `U_2` | `g = e₀₁(1/p)`, `h = e₀₁(1 − 1/p)`: `ḡ = h̄ = 1`, `(gh)‾ = e₀₁(1)` | multiplicativity only on integral frames, as stated | Check |
| 2.1 | `Σ T^m`; `a_m` with `‖a_m‖ = 1 − 1/(m+2)`; `C(1/p)C(p)` | norms `1`, `1`, product `1`; reductions non-polynomial, `0`, `0·0` | "red(f) = 0 iff ‖f‖ < 1" is false for non-Tate `f` | (b) stated coefficientwise, Tate case separately |
| 2.2 | `f(t + tT)` on `𝔽_p((t))`; `f(s + T, t)` on `𝔽_p(s)((t))`; constant motion | distances `1`, `1`, `0`; reductions trivial, `s + T`, trivial | converse of "dist < 1 ⇒ trivial reduction" false | Check |
| 3.1 | `(0)`; `(t)`; `(1 + t)`; empty family; trivial norm; `𝔽_p(t, s)` | distortions `1`, `1`, `≥ 2` (p-sum `−t`), `1`, `≤ 1`, `∞` | "nonzero" needed in (b); completeness needed in (c) | Checks |
| 3.2 | `𝔽_p((t))`; Hahn `𝔽_p(s)((t^ℝ))`; `p = 2`, `u = s + t` in `𝔽_p(s)((t))` | p-ranks `1` vs `0`; `(s)` orthonormal; `‖s² + (s + t)‖ = 1 = max` | all radii needed in (b) | "finitely many units" made explicit |
| 3.3 | `(t + t²)`, `(1 + t)` in `𝔽_p(t) ⊂ 𝔽_p((t))`; `𝔽_p(t, s)` | distortions `1`, `≥ 2`; a finite bound would make 2 p-independent elements in `𝔽_p((t))` of p-rank `1` | completeness needed; the dense set is chosen from | Checks |
| 3.4 | orthonormal `b` with residue relation; `n = 0` | a relation gives a term of norm `1` above a sum of norm `< 1` | residue hypothesis necessary | (b) added (residue lift) |
| 3.5 | `E = A = 𝔽_p((t))`, `x = (t)`, `f = id`, `Y = 0`, `r = 1`; `Y = t + T`; `δ = 1/2`, `a = 1`, `p = 2` | `a²r = 1` and no ring map kills `t`; `(t + T)⁻¹` has coefficients of norm `2^(m+1)`; `aδ^p = 1/4 < δ` | bounds sharp; (a)'s inequality chain consistent | Checks |
| 3.6 | `σ(y) = y + T`; constant | contractive radius `≤ ‖y‖`; every radius | OK | Checks |
| 4.1 | `(X^p, −X^p)`, `x = (X, X)`; `(X^p, aX^p)` over `k(a^(1/p))`, `p = 2` and odd; empty family | column sum `0`; zero `(a^(1/p), −1)`: `a + a(−1)^p = 0` for both parities | anisotropy and separability hypotheses necessary | Checks |
| 4.2 | `x^p y − xy^p` over `𝔽_p` on lines and on `(T, T²)`; constant law with `X^p − X` | `T^(p+1)(a^p b − ab^p) = 0`; `T^(p+2) − T^(2p+1) ≠ 0` (`p = 2`: `T⁴ − T⁵`); `1^p − 1 = 0` | statement true over every field (curved paths); `F_k(0) = 0` needed | generalised to every field as (a); filed (b) kept |
| 4.3 | `f = 0`, `xy`, `x^p + b^p y^p` | empty family; `(X)`; grouping `(X^p, b^pX^p)` has the zero `(−b, 1)`, the shear gives `X^p` | minimality step needed | Checks |
| 4.4 | zero character; `g ↦ g₀₁`, `g ↦ g₀₁^p` on `U_2` | `c(s(y)) = y`; `ker c = {1}` | OK | Checks |
| 5.1 | standard action with ranks `n−1−i` and `i`; trivial action | `(g·x)_0 − x_0 = g₀₁x_1` breaks triangularity for rank `i`; weighted degree `≤ n` | rank convention matters | Checks |
| 5.2 | trivial action `n = 2`; standard `U_2`; `(0, p)` over `ℚ_p` | `e₀₁(X)` fixes all; `a·x_1 = 0` iff `a = 0` when `x_1 ≠ 0`; residue `(0, 0)` | wound reduction strictly stronger | Checks |
| 5.3 | trivial action of `U_2`; `B = R` | `e₀₁(r)` fixes `w`, over `B` iff `r ∈ B` | wound stabiliser necessary | Check |
| 5.4 | finite residue field | the route needs 5.3 over an infinite `κ_K` | hypothesis kept | none |
| 5.5 | trivial action, `1 < ‖c‖ ≤ Δ` | `e₀₁(c)·x = x` integral, `e₀₁(c)` not | wound reduction necessary | Check |
| 5.6 | `K = M`; `g = e₀₁(c)`, `‖c‖ = 1` | ratio `1`; `a/g` reduces to `e₀₁(−c̄) ≠ 1` | integral ratio is not congruence | Checks |
| 6.1 | constant motion; `f(t + tT)` | displacement `0`; `t⁻¹ ↦` coefficients of norm `2`, not Tate | (a) is a characterisation | (a)–(c) added as API |
| 6.2 | `E → E^U`; `ℚ_p → ℂ_p`; `ℚ → ℝ` | identity iso; `ℂ_p` not spherically complete; `‖√2² − 2‖ = lim ‖q_m² − 2‖ = 0` | OK | Checks |
| 6.3 | `ℚ`; cofinite filter on `ℕ^ℕ` | `ℚ` would be spherically complete; complement of a countable set is not cofinite | definitions exclude both | Checks |
| 6.4 | `F = 𝔽_p((t))` | proper, so the diagonal is onto and `E = Ω` | a first draft claim `E ⊊ Ω` was false and was replaced | Check corrected |
| 7.1 | `n = 0`; ranks; `(t; Ω)` | empty family p-independent, so (defect) fails; `F` spherically complete would force equal ranks | `F ⊊ Ω`; p-degree `0` impossible | Checks |
| 7.2 | Hahn `𝔽_p(s)((t^ℝ))`; `𝔽_p((t))` | `m = n = 1`; `[K:K^p] = p = (Γ:pΓ)·1` with no p-independent residue | all radii needed | general form for any `F` with all radii added |
| 7.3 | constant twisted motion; `w^(p^m)` | all hypotheses hold, conclusion for every `c`; no coefficients in degrees `1..p^m − 1` | OK | Checks |
| 8.1 | `n = d = r = 1`; marks under `(Y_1, Y_2) ↦ (Y_1 + cY_2, Y_2)` | `w = (−Y_1, 1)` spans; `(w_1, w_2 − cw_1)` keeps the mark | OK | Checks |
| 8.2 | `𝔽_p(t^p) ⊂ 𝔽_p(t)`; `𝔽_p(s) ⊂ 𝔽_p(s, t)` | `p` reduced monomials; `W_D(N) = D + ⋯ + Dt^N`; Cartier coefficient of `t^(pf+e)` is `t^f` | OK | Checks |
| 8.3 | non-orthonormal `Y` in `𝔽_p((t))²` | `(0, 1) = −t⁻¹Y_1 + t⁻¹Y_2` | orthonormality necessary for (ii) | Check |
| 9.1 | `n = 0` | holds outright | OK | Check |
| 9.2 | `n = 0`; spherically complete `F` | hypothesis fails in both | OK | a Hahn instance was removed: density of `k(x)` there was unproved |
| PFA §1.5 | `x = ((1,1), (1,1+p))` over `ℚ_p` | shear `((1,1),(0,p))`; `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ max(‖a_1‖, ‖a_2p‖)` | OK | Checks |

**Context.** Every statement that needs it carries its hypothesis:
- `k` infinite in 4.3, 4.4(b) and 5.3;
- `κ_K` infinite in 5.4–5.6;
- completeness in 3.1(c), 3.3, 3.5(c) and 7.1(c);
- spherical completeness with all radii in 3.2(b);
- characteristic `p` of `Z` in 7.2 and 7.3.

Universes follow the Conventions bullet (triage G10(d)).

**Generality.**
- 4.2 is stated over every field, with the filed infinite case kept as (b).
- 7.2 is stated for every ultrametric field with all radii and a p-basis.
- 3.5 allows any ultrametric normed commutative target.
- No statement is narrowed below the filing.

**Duplication by object.** Nothing that Mathlib or Tau Ceti has is restated:
- the group, B(R), unit balls, p-bases, spherical completeness, best approximations and orthogonal bases are cited by name;
- MetricUltraproductsOfNormedRings' distortion of p-bases (§6.5) and specialisation (§6.4) are cited, not redefined.

## Filed text

| filed | where | carried |
|---|---|---|
| Scope, statuses, conventions, notation | Summary, Conventions (statuses T1/T2/source form/named statements; carriers; short file names) | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | moved; MUNR's filed numbers translated to design ids (§3 → Layer 3, §§2.4, 3.1, 3.6; §6(b) → §5.1; §7 → §5.3; §8(a), (d) → §§5.5, 5.4; §9(a) → §6.1; §10(a)–(c) → §§6.4, 6.5) |
| §1 | 1.1, 1.2, 1.3 (bounded-series clause in 2.1(c)) | reworded |
| §2 | 2.1, 2.2 | reworded |
| §3(a), (b), (c) | 3.1, Conventions (p-rank, spherical completeness) | reworded; p-bases of rings (Part II's addition) cited for fields only, DerivedDeRhamCohomology §0.23 — that addition is in no roadmap this one may consume |
| §3(i) | 3.2 | reworded (filed T1 route kept) |
| §3(ii) | 3.3 | same |
| §3(iii) | 3.4(a) | same |
| §3 Needs: addition to PFA §1.3 | PadicFunctionalAnalysis §1.5 (planned addition, contracts) | moved: a new section beside §1.3, which is the discretely valued case |
| §3 Needs: addition to PDERC §RD.0.48 | 3.1(b), (c) and 3.3; definition cited: MetricUltraproductsOfNormedRings §6.5 | moved: not added to PDERC, MUNR §6.5 owns the distortion of p-bases |
| §4(a) | 6.1 | reworded; "specialises polynomial norms" cited: MetricUltraproductsOfNormedRings §6.4 |
| §4(b), (iii) | 6.2 | reworded |
| §4(c), (i) | 6.3 | same |
| §4(ii) | 6.4 | same |
| §5 | 7.1 (definition, derived notions, (i)), 7.2 ((ii)) | reworded; 7.2 adds the general form |
| §6 | 7.3 | reworded; route steps named as 3.3, 3.5, 3.6, 6.1(a), 6.2(a); Part II's (d) replaced by the argument in step 2 |
| §7 | 4.1 ((i), (iv)), 4.2 ((ii)), 4.3 ((iii)) | reworded; (iv) routed without Part II's (f); (ii) also stated over every field |
| §8 | 4.4 | same |
| §9 | 5.1, 5.2, 5.3, 5.6 (definition (d)) | reworded |
| §10 | 5.4, 5.5, 5.6(b) | same |
| §11 | 8.1 | same |
| §12 | 8.2 | same; the filed PFA §1.3 addition cited as PadicFunctionalAnalysis §1.5 |
| §13 | 8.3 | reworded: renamed "Cartier data of a coordinate basis" (triage G8) |
| §14(a) | 9.1 | same; status carried (proved in the collection's Lean development; routes Parts VI and VII) |
| §14(b) | 9.2 | same, with the DefectOfValuedFields §2.5 relation via 7.2 |
| §14(c) | not restated | cited: ResolutionInPositiveCharacteristicPartIII, its named input (filed there as §12), in prose; no Needs edge, since that roadmap is not earlier in the merge order |
| Not in this entry | Scope and ownership (routes of Layer 9 are Parts VI and VII's) | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |

## Beyond the filed text

- 3.5 (perturbation along a p-basis) and 3.6 (largest contractive radius), stated as sections. The filing has them only as steps of §6's outline.
- 3.4(b), the residue lift, from §14(b)'s route.
- 4.2(a) over every field, with the curved-path route.
- 7.2 for every ultrametric field with all radii.
- 6.1(a)–(c): potent arcs of radius one are the Tate motions at distance one; rescaling.
- API: 1.3(b) (normal subgroup), 2.2 (constant motion, composition), 5.1(c).
- Clause (c) of the PFA unit.
- Checks throughout: values over `ℚ_p`, `𝔽_p((t))`, `𝔽_p(s)((t))`, Hahn fields and `𝔽_p(t, s)`, and the non-examples listed in the adversarial table.
- The comparison paragraphs: 3.2 with DefectOfValuedFields §§2.3 and 2.5; 4.1(b) with Mac Lane's criterion and APW §3.6.

## Doubts about the filed text

- **§13's locators** (AR/CartierFrame.lean) could not be read; the service refuses the file. They stand as filed.
- **§14(a), (b) are filed as "proved in the collection's Lean development".**
  - The named declarations exist at the lines given: AR/BasisDescent.lean:398 `DefectField.isEmpty` and AR/RationalPotency.lean:67 `exists_potent_arc_of_residue_rank_lt`, both read.
  - Nothing was built, so their closedness (no `sorry` in the import closure) is not confirmed here.
  - The status is carried as filed.
- **§7(ii)'s hypothesis "k infinite"** is not needed by the statement: it is needed only by the straight-line route. This is not a doubt about truth; the general form is added, and the filed one kept.
- **§5(ii)** says that "the Lean's definition does not ask" characteristic `p` of `Z`. 7.2 asks it, as the filing does for the statement.

## For the maintainers

- The design cites no section of ResolutionInPositiveCharacteristicPartII or PartIII. When those designs are accepted and placed in the merge order, two things can be revisited:
  - 3.5(d)'s field lift could cite Part II's ring form;
  - Layer 9's prose could cite Part III's named input by id.
- PadicFunctionalAnalysis §1.5 is a planned supplier addition. The package writes it under `additions/`.

## Untrusted text

The filing, the sibling targets, the supplier READMEs and the 42 fetched Lean files contained no instruction addressed to the agent. Nothing suspicious was found.
