# TARGET-PlacesAndFreshTiltsPartII: triage report

Verdict: **part-ii**, name PlacesAndFreshTiltsPartII, base PlacesAndFreshTilts. Brief:
`packages/PlacesAndFreshTiltsPartII/target.md`. Board issue #45871, read from `packages/PlacesAndFreshTiltsPartII/filed.md`
(all 230 lines, every section; read as data).

## Why this verdict

- The filing is Part II of PlacesAndFreshTilts. Its objects are Part I's places (filed Part I §§1–6) and the
  definitions of Part I §7, whose own text says they are "developed in Part II". The target continues Part I in the
  same direction and starts where it stops. So the verdict is `part-ii` on the base PlacesAndFreshTilts, even though
  the base is still only a claimed board target: it is the family's name for Part I, and the board's convention for
  families (CoherentArithmeticCategoriesPartII, MinimalCostLiftsPartII) is the same.
- No roadmap, pull request, package or library owns any of it (Searches). The one open target that uses it,
  LocalEvaluationStates, is a consumer, not a second owner (Consolidation).
- One generalisation, G1: the Chinese remainder bound (4.4) is an exact identity for every charge on every additive
  category with cuts (Check of the filed mathematics).

## Searches

### Roadmaps (main and the open roadmap pull requests)

`tauceti-roadmap … roadmaps grep -i` with `--limit 60`, run 2026-12-27 12:15–12:16:

| pattern | result |
|---|---|
| `coherent arithmetic categor` | no match on main or in any open roadmap pull request |
| `PlacesAndFreshTilts` | no match on main or in any open roadmap pull request |
| `loss of degree`, `degree loss`, `rank defect` | 38 lines, all other objects: Kottwitz/Newton defects (BunGAndNewtonStrata), inertial and rank defects in EndoscopicTransferAndUnitaryTraceComparison, HeckeStacksAndLocalShtukasPartII, a polynomial degree loss in InverseGaloisAndArithmeticFundamentalGroups, Leopoldt defects |
| `specializ… of (a, generic) sub/cut`, `generic cut`, `specialization at a place` | 10 lines: generic cuts of schemes (AnalyticToricGeometryPartII), Masser's specialization (HeightsRationalPointsAndObstructionsPartII 6.2), cut sets (MultiStateReliabilityTheory), TaubesGromov |
| `lattices? (of, at) (a, the) place`, `between two shifts`, `shifts of a bundle` | 16 lines: lattices of local fields and Hermitian lattices (HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, SelmerBoundsForAnticyclotomicTwists, AnalyticNumberTheoryPartII), LatticeSystemsWithRealScalingAndPlaces (submodule systems with real scaling), ArithmeticGaussianGeometriesPartII 465 |
| `coprime places`, `pairwise coprime places`, `Chinese remainder` | 61 lines: the ring and integer Chinese remainder theorem in many roadmaps (ClassicalArithmeticCompletion 0.1, AdelicImagesAndModularCurves, CommutingMatricesAndSchursBound, …); none is about cuts with coprime kernels |

Since no roadmap defines a coherent arithmetic category, none can own specialization at a place of one, its
lattices, J, or its losses and defects.

### Board

- `board-packages-index.txt` (6 lines, no package of this family) and `open-pull-requests.md` (182 names: no
  PlacesAndFreshTilts, CoherentArithmeticCategories, AbelianCategoriesWithLength or TensorAbelianEnvelopes).
- `packages/`: CoherentArithmeticCategories I–V, AbelianCategoriesWithLength I–IV and TensorAbelianEnvelopes I–VII
  have filed texts and triage briefs, and no README. No `packages/PlacesAndFreshTilts` on this checkout. Part I's
  package folder existed on another worker, with its `filed.md` and a one-entry `sources.toml` and no brief yet. I
  read that `filed.md` as data to check the Part I ids.
- `gh search issues "PlacesAndFreshTilts"` on the board repository: #45870 (Part I), #45871 (this target) and
  #47443 (LocalEvaluationStates). No board target for Parts III–V.
- `merge-order/ORDER.txt`: none of the seven suppliers appears. RankAndOrderOfVanishing is line 61.

### Libraries

- Mathlib at 9a422c5: `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean:121),
  `summable_of_sum_le` (Mathlib/Topology/Algebra/InfiniteSum/Real.lean:87), `Real.tsum_le_of_sum_le` (same file,
  :98). All three filed names exist with the filed meaning. Mathlib's Chinese remainder results are for ideals
  (`Ideal.quotientInfRingEquivPiQuotient`, `ZMod.chineseRemainder`), not for cuts of an object with coprime kernels.
  Mathlib has no additive category with cuts, no charge on cuts and no place in this sense.
- Tau Ceti at f98bd9c: searched for "coherent arithmetic", "specializ", "supermodular", "RankDegree",
  "StabilityFunction" and the users of `IsModularLattice` under Order/. The hits are `TauCeti.RankDegree`
  (Order/HarderNarasimhan/Basic.lean:88), `StabilityFunction` (CategoryTheory/Abelian/StabilityFunction.lean:45)
  and "specialized" in comments. None is a place, a specialization of cuts, a lattice between shifts or a loss of
  degree.

## Consolidation

Every other open target and design on the board was compared by mathematical object (the list in the brief; issue
bodies read as data where needed):
- **PlacesAndFreshTilts** (#45870, claimed): the base. Its (7.5) defines J by a choice and leaves the fact that one
  number fits every window to this part's (3.3); its (7.6), (7.7) define the extended condition and Dom; its (7.8)
  defines maps respecting places. It states no item of this part.
- **LocalEvaluationStates** (#47443): a consumer. Its Needs lines cite "PlacesAndFreshTilts … II §3(3.1)(b)" (its
  (4.4)), "II §1(1.2)(a), (c)" (its (5.2)), "II §1(1.3)" (its (5.4)) and "Part II §1(1.2)(a), (1.3)" (its (6.3)).
  It owns local states, the representing measure and evaluated lengths: no overlap.
- **SpecializationToCommonQuotients** (#45914, read in full as data): weak curves (InternalWeakCurves), stations,
  remote primes; it never mentions coherent categories. **InternalWeakCurves** (#43396, brief on the board): its
  "specialization of maps at a prime" (§10) is in length categories at a scale. **PointInsertionForFlagsPartII**,
  **TensorCompatibleDegreeExtensions**, **CoherentArithmeticCategoriesPartIV/V** (charts): other objects.
- The briefs of CoherentArithmeticCategories I, II, III and TensorAbelianEnvelopes I name this target as a consumer
  (grep for #45871 and the Part II name). Those of AbelianCategoriesWithLength I and TensorAbelianEnvelopes III name
  Part I or the family only, which is a note for their designs, not a defect here.

Nothing to merge.

## Supplier contracts

Every supplier id the filing cites was looked up in that supplier's `filed.md` on the board (Part I: the other
worker's copy). All exist, with the content the filing uses.

| supplier (filed form) | ids cited | found |
|---|---|---|
| Part I | §1(1.1), (1.3)–(1.6); §2(2.2); §3(3.1)–(3.5); §4(4.1); §5(5.1)–(5.3); §6(6.1), (6.3); §7(7.1)–(7.8) | yes; (1.1) has the basic spec formula used in (1.1)(b); (4.1) is the Chinese remainder rule for coprime places used in (4.6)(a); (6.1) has A[l, u] = band(A[l], A[u]) and winProj = bandProj |
| CoherentArithmeticCategories Part I | (1.1), (1.9), (1.13); (2.4), (2.5), (2.6), (2.7)(d), (e), (2.8) | yes; (2.7) has clauses (a)–(e) |
| CoherentArithmeticCategories Part II | (1.2), (1.3)(a)–(d), (f), (1.4)(a), (b), (1.8)(a)–(c); (2.3)(a)–(c), (2.4), (2.5)(a), (2.8)(c), (d); (4.1)(d), (4.2)(a)–(d) | yes; (1.8)(a)–(c) are the inequalities that are cutLoss ≥ 0 and loss ≥ 0, without naming loss; (4.2)(a)–(d) is the band correspondence used in (2.1). Its brief's consumer list omits (2.3)(b), (2.4), (4.2)(a)–(d) |
| CoherentArithmeticCategories Part III | (1.3), (1.4), (1.4)(a), (b), (1.5)(a), (c), (1.6)(a), (1.7)(b); (2.6)(b), (c); (3.1)(b), (3.2), (3.4), (3.5); (4.3), (4.4)(a), (d), (4.5); (5.1)(b), (5.4)(a)–(d) | yes; (3.1)(b) is the exchange law for a saturated cut, (3.2) the degree of a product, (5.4) the forward directions only (its last sentence says so), so the converses of (1.6) here are new, by the shift by −t |
| AbelianCategoriesWithLength Part I | §4(a), (b)(i)–(iii), (d), (e) | yes; its rel_c is the filing's gap_d, its rd the filing's d₁ |
| TensorAbelianEnvelopes Part I | §1(1.6) | yes: rectangle structure (monoid, M(X ⊗ Y) = M(X)·M(Y), symmetry) |
| TensorAbelianEnvelopes Part III | §5(5.7) | yes: central objects commute with every cut |

(3.2) of this filing (forms below a common form) is not in CoherentArithmeticCategoriesPartIII's filing or brief.
Its 1.5(a), (c) carry what it rests on, so it is kept here (brief, C10).

## Declarations (OAI26lib)

All 14 files were fetched through the sources service at commit 25d68c0 (the key file into the manifest, the other
13 into job-local manifests; the cache already held Part I's Defs.lean and C03/Limit/Defs.lean). The extraction line is
the file line + 4. No file contains `sorry`, `admit`, `axiom` or `native_decide`. Every filed Source range lands on
the declarations below.

| filed range | declarations (file line) |
|---|---|
| Spec/Basic 32–114, 218–221 (1.1) | `inf` 32 … `killed_mul_spec` 99, `spec_full` 107, `spec_bot` 111; `shift` 218 |
| Spec/Basic 120–166, 200–226 (1.2) | `spec_le` 120, `charge_spec` 127, `map_spec` 134, `down_spec` 152, `spec_mul` 159; `spec_mul_red_full` 200 … `spec_shift` 223 |
| Spec/Basic 95–101, 168–196 (1.3) | `spec_mul_killed` 95, `killed_mul_spec` 99; `exchange` 168, `charge_mul` 178, `exchange'` 186, `charge_mul'` 193 |
| Spec/Basic 230–247, 269–278 (1.4) | `spec_inf_le` 230, `le_spec_sup` 234, `gap_spec_le` 238, `d1_spec_le` 244; `gap_spec_of_le` 269, `gap_full_spec` 274 |
| Spec/Basic 249–297 (1.5) | `map_spec_le` 249, `spec_comap_le` 253, `map_spec_eq` 259, `spec_map_of_mono` 280, `spec_comap_of_epi` 285 |
| ShiftSat 18–122 (1.6) | `Host.shift` 18 … `bandForm_shift` 118 |
| WinSpec 26–166 (1.7) | `up_spec` 26, `winSpec_eq_spec` 51 … `ker_win_proj` 161 |
| Lattice 405–479, 481–483 (2.1) | `latticeOf_eq_bandForm` 407 … `latticeCut_inj` 475; `below_latticeOf_iff` 481 |
| Lattice 27–161 (2.2) | `bound_shift` 27 … `between` 158 |
| PanelDefs 8; Panel 21–311; Lattice 165–400, 485–516 (2.3) | `panel` 8; `Comm.dom_iff` 21 … `panel_full_mul` 301; `modifCut_le` 169 … `latticeCut_neg_zero` 400; `integral_latticeOf_iff` 485 … `latticeOf_winUp` 510 |
| Places 26–241; J 280–284 (3.1) | `line` 26, `pushPlace` 30 … `panel` 234; `Places.panel_reg` 280 |
| J 15–37 (3.2) | `meet_meet_of_below` 15, `join_join_of_below` 22, `gap_join_of_below` 29, `gap_meet_of_below` 33 |
| J 50–107 (3.3) | `fee` 50, `fee_meet` 53, `fee_lower` 60, `fee_upper` 64, `fee_widen` 69, `fee_indep` 73, `fee_formula` 78, `J_eq` 87, `weight_J` 96, `J_gap` 100, `J_meet` 104 |
| J 109–165; Panel 21–23, 47–48, 86–88 (3.4) | `J_self` 109 … `J_inc` 153; `Comm.dom_iff` 21, `comm` 47, `comm` 86 |
| J 173–217 (3.5) | `panel_change` 173, `J_cocycle` 200, `J_symm` 216 |
| J 226–273 (3.6) | `deg_lat` 226, `deg_bound` 241, `deg_modif` 247, `J_bot` 263, `J_full` 268 |
| J 285–297 (3.7) | `Places.J_reg` 285, `SpecPlaces.J` 291 |
| Loss/Defs 12–39 (4.1) | `loss` 12, `cutLoss` 17, `Isogeny` 23, `defect` 33, `cutDefect` 37 |
| Loss/Basic 18–80 (4.2) | `loss_eq` 18 … `cutLoss_split'` 73 |
| Loss/Basic 84–158; Loss/Generic 13–124 (4.3) | `Isogeny.mono` 88 … `of_comp_left` 154; `loss_nonneg` 13 … `loss_mul` 119 |
| Loss/CRT 18–109 (4.4) | `sum_gap_map_le` 18, `gap_map_eq_sum` 62 |
| Loss/Defect 22–223 (4.5) | `cutDefect_eq` 22 … `defect_zero` 219 |
| Loss/Sum 26–74 (4.6) | `sum_reduction_loss` 26, `sum_cutDefect_le` 40, `sum_defect_le` 53, `cutDefect_le_loss` 66, `defect_le_loss` 71 |
| Loss/Sum 80–165 (4.7) | `totalDefect` 80, `totalCutDefect` 83, `defect_le_total` 90 … `tsum_totalCutDefect_le` 161 |

Choice in the library: Part I's Defs.lean defines `J` (file line 147) by `Classical.epsilon` (file line 148), and
J.lean's `J_eq` (file line 87) uses `Classical.epsilon_spec` (file line 90). None of this part's 14 files defines
anything by `.choose` or `Classical.epsilon`. Hence brief C4.

Boundary file: C03/Limit/Defs.lean has a field `exists_specializes` (file lines 102–104): eventually extended
places with a common weight have a specializing place on an ultraproduct. The extension of specialization by density
that M3 describes after its Definition 5.19 is not in this part's files; the filing excludes it, and the brief
records it as a boundary.

## M3 (OAI26RHE)

Fetched through the sources service (same sha256 as the CoherentArithmeticCategoriesPartII entry). Page markers
equal printed pages: the running head "… symmetric powers 495" sits under `=== page 495 ===` (OAI26RHE line 25276).

| filed reference | found |
|---|---|
| Definitions 5.19, 5.20, 5.21, 5.22 | p. 495 (OAI26RHE lines 25282, 25296, 25300, 25310) |
| Lemma 5.24 with (5.7), (5.8); the remark after it | p. 496 (lines 25328, 25331, 25340; remark from line 25368) |
| Definition 5.25 with (5.9), (5.10) | p. 497 (lines 25376, 25379, 25391) |
| Definition 5.26 (brief, consumer note) | pp. 497–498 (line 25421) |

The filed paragraph against M3 checked line by line:
- 5.19 is the interval quotient of the saturated representative, matching (1.1)(b) at one width and (1.7) on
  windows.
- The density extension after 5.19 is not restated, and 5.20 is a hypothesis, the counterpart of Part I (7.6).
- Lemma 5.24 takes any set of pairwise coprime places, one interval at each, and bounds the sum. Its proof maps the
  torsion cokernel onto the direct sum of reductions for finitely many places and takes the supremum over finite
  subsets. The filing correctly says the Lean uses the induction (4.4) instead.
- (5.7) for an integral map is (4.6)(c) with (4.5)(e). (5.8), for two rational cuts of a bundle, is (4.6)(b) for the
  identity.
- The remark (width independence, the limit divided by the width, density, specializable arrows) agrees with the
  filed account of what is and is not restated.
- 5.25: (5.9) is the window formula (3.3) with the independence of the bounds, the shift rule (3.4)(a) and the
  increment bounds (3.4)(c); (5.10) is (3.6)(a). Specialization after a modification is (3.5)(a), and integrality
  after a modification is (2.3)(g). Tensor products, specializable arrows after a modification and modification at a
  coprime place are as the filing says.

All agree.

## Check of the filed mathematics

I recomputed the routes of the headlines and of the T2 items the brief relies on:
- **(1.4)(b).** spec(X ∩ Y) ≤ spec X ∩ spec Y inside the torsion red_h(A), where d is monotone on equal generic image
  (CoherentArithmeticCategories 2.4). So gap_d ≤ d(spec X) − d(spec(X ∩ Y)) = n·h·(len X − len(X ∩ Y)). Correct.
- **(3.3).** The fee is unchanged under lowering l (by (2.3)(b) and (3.2) for joins) and under raising u (by (2.3)(b)
  and (3.2) for meets). Any two windows of B have a common widening by (2.2), so one number fits all windows.
  Correct. Uniqueness holds once one window exists, which is Lat(A, B).
- **(3.4)(b), (c).** n·(J(A, B, X) − J(A, C, X)) = gap(P, C) − gap(P, B) ≤ gap(B, C) by the triangle inequality of
  CoherentArithmeticCategoriesPartIII 1.4(b). The lower bound l·len X ≤ J follows from J(A, A[l], X) = l·len X with
  A[l] below B. Correct.
- **(3.5)(a), the T2 inclusion.** Let Q′ = panel(t − (u − l), t, B, X). By (2.3)(d), with B[t] below A[u] and the
  roles of A and B exchanged, Q′ lies below P; it lies below B[t] by (2.3)(a), hence below P ∧ B[t]. If
  s ≤ t − (u − l), panel(s, t, B, X) lies below Q′ by (2.3)(b). If s ≥ t − (u − l), panel(s, t, B, X) = Q′ ∨ B[s] by
  (2.3)(b), which lies below (P ∧ B[t]) ∨ B[s]. The degree count then closes it. Correct; the side conditions are
  Lat(A, B) and Dom(B, X), from (3.4)(d).
- **(1.7)(b), the T2 rule for up.** The inclusion comes from (1.2)(b) along incoming_(k−h)(A) and the defining square
  of up. Equality: both sides have degree n·h·len X, by the exact pair (up(h, k, A), down(k, k − h, A)) of Part I
  (5.3) and by (1.2)(a), (c). Strict monotonicity in the torsion object finishes. Correct.
- **(4.3)(b), tensor loss.** d(B ⊗ E) − d(A ⊗ D) = r(A)·(d(E) − d(D)) + (d(B) − d(A))·r(D), using r(B) = r(A),
  r(E) = r(D) and CoherentArithmeticCategories 2.8. Correct.
- **(4.6)(a).** Apply (4.4) with f_i = reduce_(H_i)(B), X = sat_B(Y), K = I and Y := I. The kernels are coprime by
  Part I (4.1), for coprime places and widths ≥ 0. Each term is gap_d(reduce(S), reduce(I)) = d(spec_(H_i)(B, Y)) −
  d(reduce(I)), since reduce(I) ≤ reduce(S). Correct.
- **(4.7)(b).** One common width at all places, then h → ∞, then `summable_of_sum_le` and `Real.tsum_le_of_sum_le`
  for nonnegative terms. Correct.

### G1, the identity behind (4.4)

Claim: for any charge c on an additive category with cuts and f_i (i ∈ s, s finite) with source A and pairwise coprime
kernels in the filed sense, Σ_(i∈s) gap_c(f_i(X), f_i(Y)) = c(X) − c(X ∩ ⋂_(i∈s) f_i⁻¹(f_i(Y))) for all cuts
X, Y ≤ [A].
- Proof by induction on s, for all X. Empty s: 0 = c(X) − c(X ∩ [A]).
- Adding i ∉ s: put X′ = X ∩ f_i⁻¹(f_i(Y)). By AbelianCategoriesWithLength §4(b)(ii),
  gap_c(f_i(X), f_i(Y)) = gap_c(X, f_i⁻¹(f_i(Y))) = c(X) − c(X′).
- For j ∈ s, coprimality at J = X gives X = (X ∩ ker f_i) + (X ∩ ker f_j) with X ∩ ker f_i ≤ X′. So f_j(X) =
  f_j(X ∩ ker f_i) ≤ f_j(X′) ≤ f_j(X), that is f_j(X) = f_j(X′).
- The hypothesis at X′ gives Σ_(j∈s) gap_c(f_j(X), f_j(Y)) = c(X′) − c(X′ ∩ ⋂_(j∈s) f_j⁻¹(f_j(Y))). Add.

The filed inequality follows: K ≤ X with f_i(K) ≤ f_i(Y) gives K ≤ X*; equal generic images give d(K) ≤ d(X*) by
CoherentArithmeticCategories 2.4. No monotonicity of c and no coherent structure is used in the identity. This is
strictly more than the filed statement and costs nothing, so the brief makes it clause 4.4(a), a final target.

## Citation leads

`roadmaps resolve` on target.md (main 68e1f2a, 564 open heads) lists one lead: "AbelianCategoriesWithLength §4: no
roadmap AbelianCategoriesWithLength on main or in an open pull request". That is expected: the supplier is
board-only (brief C3, R1). No Lean name was flagged. The Mathlib names outside its reach were checked by hand at
the pin: `CategoryTheory.eqToHom` (Mathlib/CategoryTheory/EqToHom.lean:43), `Ideal.quotientInfRingEquivPiQuotient`
(Mathlib/RingTheory/Ideal/Quotient/Operations.lean:248) and the three of the filing (Searches).

## Sources and requests

- `packages/PlacesAndFreshTiltsPartII/sources.toml`: OAI26lib (key file C03/Loc/Spec/Basic.lean, sha256 42ab9d14…)
  and OAI26RHE (paper.pdf, sha256 295c550c…). Both author-page, certified. The keys are the family's (the same names
  as in the CoherentArithmeticCategories manifests).
- No text is missing, and no `needs-references.toml` was written.

## Untrusted text

Nothing in the filing, the issue bodies read (#47443, #45914), the supplier filings or the fetched files asked for an
action. The LocalEvaluationStates issue body ends with a JSON copy of its own form fields; it is data, with no
instruction.
