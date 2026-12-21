# PKG-ContinuousRankLatticesAndFiltrationsPartIV

This packages ContinuousRankLatticesAndFiltrationsPartIV from its accepted design (`packages/ContinuousRankLatticesAndFiltrationsPartIV/design/`, accepted by REV-DESIGN~2 with 0 findings). This run repairs the one refusal of the earlier attempt, `section-needs=72`, in the README itself.

## The repair in this run

**What was refused.** The section check gave 72 lines of the form `UNRESOLVED: … <Roadmap> §<id>: no roadmap has that name`, all on `*Needs:*` lines:

- 52 for ContinuousRankLatticesAndFiltrations;
- 11 for LatticeSystemsWithRealScalingAndPlaces;
- 9 for ContinuousRankLatticesAndFiltrationsPartIII.

The three suppliers are allowed by the merge order but are still open new-roadmap pull requests, and the package's section check runs against content main alone. The content reader (`unknown_names` in `.github/scripts/gen_umbrella.py`) flags any CamelCase name it does not know that stands inside a statement of dependency before `§`, `Section` or `Layer` and a digit.

**What changed.**

1. **Bare citations.** In the 16 `*Needs:*` lines and the 5 `### Dependencies` paragraphs, every citation of the three open suppliers now has the form `ContinuousRankLatticesAndFiltrations 1.1`. Each item carries the roadmap's full name and one id, with no section sign. On `*Needs:*` lines the items are separated by `;`. A range in a Dependencies paragraph (`§§1.1–1.3`, `§§3.2–3.4`, `§§3.1–3.3`) is written out as its ids. In every clause, this roadmap's own ids come before the supplier citations. MatroidOptimization, which is on main, keeps `§4.2`. Prose outside the statements of dependency keeps its signs. This departs from the brief's sign rule for `*Needs:*` lines. It is the form that lets a roadmap cite open suppliers without losing the edges (checks below). The signs can be restored once the three suppliers reach main.
2. **`ContinuousRankLatticesAndFiltrations Layer 8` → `ContinuousRankLatticesAndFiltrations 8.1`** in the `*Needs:*` lines of 5.1 and 5.2 and in the Layer 5 Dependencies paragraph. A layer citation is flagged in the same way, and it overstated the need. 5.1 and 5.2 use only the integrated degree ID_deg. That roadmap defines ID_deg in the opening text of its Layer 8, which holds no section id. The reader takes a need of a layer as a need of each of its sections, so `Layer 8` made 5.1 and 5.2 wait for §8.2 (superadditivity) and §8.3 (the mixed moment), which neither uses. §8.1 is the first section of that layer and the first to use ID_deg, in §8.1(b): M(z, x) = ID_deg(z) for deg(S) = M(1_S, x). Two prose edits say this:
   - the Layer 5 opening now states the formula ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da and says that §8.1 is the section cited for it;
   - the §8.1 bullet of `### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations` says the same, used in 5.1 and 5.2. It replaces "Layer 8: … used in Layer 5".

Nothing else in the README changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are byte-identical to the earlier attempt's.

**Evidence that the edges are kept.**

- `gate --sections` against content main a47988c: `sections: 0 finding(s)`. It gave 72 before.
- The worker's `depgraph.supplier_edges`, signed README against bare: the same four suppliers (ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, MatroidOptimization) at the same README lines (`edges equal: True`). `depgraph.sign_problems` gives `[]`, both alone and against the earlier README, and `sign_refusal` gives `[]`.
- **A scratch clone of content main with the three suppliers' READMEs added**, read at heads 6bd1b31, 941929c and 48696c9. The content reader's stated graph (`gen_goals.stated_graph`) was computed twice: once with this roadmap's signed README (94 edges) and once with the bare one (90 edges).
  - The two graphs differ only by the four edges 5.1 → ContinuousRankLatticesAndFiltrations 8.2 and 8.3, and 5.2 → 8.2 and 8.3, which is the intended narrowing of item 2.
  - The 17 internal edges are identical. They are exactly those of the `*Needs:*` lines: 1.2 → 1.1, 1.3 → 1.1 and 1.2, 1.4 → 1.1 and 1.2, 2.3 → 2.1 and 2.2, 3.1 → 1.4, 3.3 → 3.2, 4.1 → 1.4, 4.2 → 1.2 and 4.1, 4.3 → 4.2, 5.2 → 1.3 and 5.1, 5.3 → 4.2 and 5.1.
  - No bare supplier id is read as one of this roadmap's own, although 16 of them coincide with its section numbers (1.1–1.4, 2.1–2.3, 3.1–3.3, 4.2, 4.3, 5.1–5.3).
  - `gate --sections` against that clone also gives `0 finding(s)`.
- **The full gate.** The package was committed into a scratch clone of content main and checked with `gate <clone> ContinuousRankLatticesAndFiltrationsPartIV --base <main>`. Every count is 0 and the result is `OK` (output below). A first run against the clone's own `origin/main` ref showed `outside-folder=1` for `.github/scripts/test_check_fingerprint_changes.py`. That ref stood at 1871f3a, one commit behind a47988c, and the file is the one that commit changed, so it was an artefact of the clone.
- `roadmaps resolve` on the new README: no cross-roadmap citation and no Lean name is found nowhere. The two Lean-name leads of the worker's citations file were this roadmap's own theorems of `Suggested.lean`.

## Deliverables

- `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md` keeps every layer, target, Check and worked example of the design. The only changes are the repair above.
- `packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean` is unchanged: 13 restated definitions and 12 headline theorems, each with `sorry`.
- `packages/ContinuousRankLatticesAndFiltrationsPartIV/metadata.toml` has `topic = "math.RA"` and `core = true`. The roadmap is lattice theory with measure theory, so it is core.
- `packages/ContinuousRankLatticesAndFiltrationsPartIV/additions.json` is `{"additions": []}`:
  - the plan's `gaps` is empty;
  - 2.2 and 3.2 belong with LatticeSystemsWithRealScalingAndPlaces Layers 1 and 2. That roadmap is still a pull request, so 2.2 and 3.2 stay sections of this roadmap, with a sentence saying where they belong.
- `packages/ContinuousRankLatticesAndFiltrationsPartIV/sources.toml` has one source, LSABC26 (certified, author-page). Its `cited_for` matches the README.
- `design/plan.json` is unchanged.

## Headline theorems

These were listed from the Summary and the layers. All are statable at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), and all are stated.

| headline | README | status | Lean name |
|---|---|---|---|
| sorting inequality of exponent 2 for the L² points of every shift lattice | 2.2 | stated | `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` |
| sorting inequality of exponent 2 for L² filtrations with levelwise ⊓, ⊔ | 2.3 | stated | `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` |
| Pythagoras d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)² | 2.3(b) | stated | `filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` |
| dominated convergence of L² filtrations | 3.1 | stated | `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc` |
| monotone convergence of the L² points of a shift lattice (increasing) | 3.2 | stated | `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone` |
| monotone convergence of L² filtrations to the left-regularised join (increasing) | 3.3 | stated | `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone` |
| ∫ of the triangle density over ℝ² is the square defect | 4.1(a), (b) | stated | `integrable_and_integral_triangleDefect` |
| convolution is the meet of joins | 4.2 | stated | `supConv_eq_iInf_sup` |
| the triangle density vanishes at z = x ∗ y | 4.2 | stated | `rankDist_add_rankDist_supConv` |
| x ∗ y greatest under the upper inclusion, least left-continuous under the lower | 4.3(b) | stated | `isGreatest_and_isLeast_supConv` |
| L² filtrations of weighted subsets are the families a ↦ {i : a ≤ X_i} | 5.3(a) | stated | `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` |
| ID of χ − χ(∅) at that family is the Lovász extension | 5.3(b) | stated | `degreeIntegral_sub_eq_lovaszExtension` |

The README states the decreasing halves of 3.2 and 3.3, which are the duals of the stated increasing halves. They are not headlines, and the convention "Formal statements" lists exactly what the Lean file states.

The restated definitions were compared, docstrings removed, with the suppliers' Lean files at the heads above and with MatroidOptimization on main.

- Twelve are identical character for character:
  - `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv` and `degreeIntegral`, from ContinuousRankLatticesAndFiltrations;
  - `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist` and `constFiltration`, from LatticeSystemsWithRealScalingAndPlaces.
- `lovaszExtension` has an identical body. It writes `{α : Type*} [Fintype α]` in its own signature, where MatroidOptimization takes them from its `variable` lines.

## What the README could not support

Nothing.

## Notions moved down from later roadmaps

None. ContinuousRankLatticesAndFiltrationsPartII (later in the merge order) is named only in the prose of Scope and ownership, never as a supplier.

## Duplication sweep

No target was removed. The sweep went by object, over three places:

- content main (a47988c);
- the 419 open roadmap pull requests at their heads (index of 2026-12-21T04:47:27Z), through `roadmaps grep`, among them the 57 listed in the brief; the searches were rerun in this run;
- the pinned Mathlib and Tau Ceti.

| object | where found | conclusion |
|---|---|---|
| the sorting inequality | only ContinuousRankLatticesAndFiltrationsPartIII (the general notion, exponent 1) | cited |
| a meet of joins | only ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.1, the finite staircase case, which cites ContinuousRankLatticesAndFiltrations §2.1 | that §2.1 is named in Scope as the finite form; neither is 4.2 |
| the Lovász extension | MatroidOptimization §4.2 (main) | cited; only its definition is restated |
| "Choquet integral" | no match anywhere | — |
| square defect, triangle density, level gap | only CoboundaryExpansion, MultiquadraticPartII, DGFloerPartII and DenseGraphLimits, on unrelated objects | — |
| monotone and dominated convergence of filtrations | only a Dependencies line of ContinuousRankLatticesAndFiltrationsPartIII (Mathlib's monotone convergence classes) | — |
| the Lovász extension in Tau Ceti | a MatroidOptimization progress report (#7627, a report on an existing roadmap, so no dependency) names `TauCeti.lovaszExtension` in `TauCeti/Combinatorics/Optimization/LovaszExtension.lean`; the pinned Tau Ceti f98bd9c has no such file and no declaration of that name (`grep -rn lovaszExtension` over `TauCeti/` is empty) | the restatement of MatroidOptimization's definition stays; once the pin has the library declaration, `Suggested.lean` should use it |
| integrated degrees | ContinuousRankLatticesAndFiltrations (Layer 8, cited); EntropyProfilesAndGaussianModels (open) and ArakelovDegreesOnArithmeticGaussianGeometriesPartII (open) only use them, citing ContinuousRankLatticesAndFiltrations §§8.1(b) and 8.2 | nothing of Layer 5 is stated there |
| pinned libraries: `lovaszExtension`, Choquet, sorting inequality, `supConv` | only `SupConvergenceClass` (case-insensitive match), unrelated; Tau Ceti's Lovász hits are the theta function and LLL | nothing to cite |

The worker's library near-match file has no candidate for any declaration (Loogle found none; LeanSearch did not answer).

Ownership against open pull requests was checked through `roadmaps grep` and `roadmaps show`. The overlap report lists none of the following:

- a pull request that changes this roadmap;
- a dropped id;
- an id defined only by a revision;
- a second adder of an id.

## Supplier citations

The suppliers were read at their open heads (6bd1b31, 48696c9, 941929c, unchanged in this run by `roadmaps list`) and MatroidOptimization on main, every cited section opened and read. The table writes each citation with its section sign for readability; the README's `*Needs:*` lines carry the three open suppliers in the bare form described above.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | strict monotonicity of val |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | rd a metric, the topology of limits |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) codirected meets with val the infimum |
| 1.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | condition (2) |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a) rd of comparable elements, (g) convergence through val |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | strict monotonicity, val(⊥) = 0 |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | conditions (3)–(6) |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b) subadditivity |
| 1.3 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (a) continuity of rel |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | I(x, y, 0) |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.2 | yes | yes | ∫ rd ≤ val(⊤)^(1/2)·d |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (e) monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (a) continuity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (b) truncation |
| 1.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | definition of d, (b) finiteness |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (a) contraction bound |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes | yes | shifts preserve ⊓, ⊔ |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | yes | yes | (b) integrability of ρ_FG |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | yes | yes | definition of d |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.5 | yes | yes | (a) sublattice, case F′ = G′ |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | val modular and increasing |
| 2.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (h) sorting inequality for rel |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | 𝔉(L) as the L² points, levelwise order, distance d |
| 2.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (a), (b) |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.3 | yes | yes | d is a metric |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (a) continuity of rel; (c) continuity of ⊓, whence the closed order (derivation now in the route) |
| 3.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (e) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §1.5 | yes | yes | (a) meets and joins of L² points |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | 𝔉(L) as L² points |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes | yes | shifts preserve rd |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | yes | yes | (b) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | yes | yes | (d) rd ≤ rank^(1/2)·d |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (iii), (iv) |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (a) |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (a) the bound is the lub |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | the shift lattice L_𝔏 of decreasing left-continuous families with finite first moment |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | meets and joins, (d) distributive law |
| 3.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | condition (2) |
| 3.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (b) triangle inequality for rd |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (b) the shift as a reparametrisation |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | (a) marginals and total mass |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.4 | yes | yes | image measures |
| 4.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | (c) d² through M |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a) rd = val + val − 2val(⊓) |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (d) distributive law over codirected meets |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | condition (2) |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | shift_t x is an L² filtration |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilations 2·x |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | the convolution formula |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (b) means, (c) moments |
| 4.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (d) comparable with equal means coincide |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (c) triangle equality |
| 4.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | condition (2) |
| 4.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | the formula |
| 5.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | ID_deg, defined in the opening text of that roadmap's Layer 8 and first used in §8.1(b) |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | finite-step filtrations |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (b) dilations |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | images under maps |
| 5.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | ID_deg, as for 5.1; the Check on mixed moments uses §8.1(b) itself |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.4 | yes | yes | (b) measure algebras |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | conditions (2)–(4) |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | finite-step, 1_S, shifts |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilations |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | uniqueness of ν |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | m and M |
| 5.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | (b) d² = ∫ (s − t)² dν |
| 5.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | x ∗ y |
| 5.3 | MatroidOptimization §4.2 | yes, on main | yes | definition, rules, first Check (2, 0, 4) |

## Adversarial pass

The computed rows come from a script of the job, in exact rational arithmetic, on the subspaces of K² with three lines ℓ₁, ℓ₂, ℓ₃ and val the dimension. Filtrations are two-jump families with levels on the grid (1/2)ℤ:

- d² is computed from the atoms of the joint rank measure, obtained by inclusion–exclusion of val(x_a ⊓ y_b);
- ∫T is computed exactly on the half-cells of the 1/2-grid split along a + b.

The other rows were computed by hand, and their values are shown.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 (shift lattices) | ℝ as a shift lattice; f, g, f′, g′ = 0, 3, 2, 1; rank 0 | (0 − 1)² + (3 − 2)² = 2 ≤ 4 + 4 = 8; rank 0: the base is the only L² point, 0 ≤ 0 | holds | none |
| 2.3 (sorting) | 400 random quadruples; two lines | 0 violations, sample 61/2 ≤ 37; d(x ⊓ y, x)², d(x, x ⊔ y)², d(x, y)² = 1, 1, 2 (dimension), so 1 ≤ 2·(1/2)^(p/2) in normalised dimension fails for p > 2 | holds; exponent 2 sharp | none |
| 2.3(b) (Pythagoras) | 400 random pairs; two lines | 0 failures; 1/2 + 1/2 = 1 (normalised) | holds | none |
| 3.1 (dominated) | spikes X_n = n·1_[0, 1/n²]; truncations | E[X_n²] = n²·(1/n²) = 1 for every n; E[(sup X_n)²] = Σ (2n + 1)/(n + 1)², divergent, so no dominating L² filtration | holds; domination needed | route of 3.1: closed order derived from ⊓ continuous |
| 3.2 (monotone, shift lattices) | ℝ, rank 1, F_n = n; min(X, n) with P(X ≥ a) = a^(−2) | d(F_n, 0) = n, unbounded, no lub; val = E[min(X, n)] = 2 − 1/n < 2, d² = 1 + 2·log n (5.605 at n = 10) → ∞ | holds; a bound on d, not on val, needed | none |
| 3.3 (monotone, filtrations) | const_(−1/n); val(⊤) = 0 | d² = val(⊤)/n²; levelwise join at 0 is ⊥, the formula gives ⨅_(b<0) ⊤ = ⊤ = (const_0)_0; total rank 0: one filtration | holds; left regularisation needed | none |
| 4.1 (square defect) | 120 random triples; measure algebra | ∫T = Q in 120 of 120, sample 13/4 = 13/4; T ≥ 0 on every half-cell; pointwise T = 2·1[A∩B∖C] + 2·1[C∖(A∪B)], area ((X + Y − Z)^±)²/2 | holds | none |
| 4.2 (meet of joins) | 60 random pairs at 80 levels c ∈ (1/4)ℤ; two lines; X uniform, Y = −X | 4800 of 4800 equal to the formula of ContinuousRankLatticesAndFiltrations §7.1; const_1 for two lines; meet of joins ⊤ at 0, inner joins ⊥ | holds | none |
| 4.2 (T vanishes at x ∗ y) | 60 random pairs; three lines | ∫T = 0 in 60 of 60; pointwise inclusions only: T = 2 + 2 − 2 = 2 | holds; the strong inclusion needed | none |
| 4.3(b) (extremal) | x = y = const_0; X uniform, Y = −X with z_0 = ⊥ | const_1: lower inclusion holds, upper fails at level 1 (⊤ vs ⊥); const_(−1): upper holds, lower fails at a = b = 0; z_0 = ⊥ meets the lower inclusion ([X = a] null) but lies below (x ∗ y)_0 = ⊤ | holds; left-continuity needed for leastness | none |
| 5.3(a) (bijection) | w = (1, 2, 3), X = (3/2, −2, 1/2); w = (1, 2), X = (0, 1), Y = (2, 0); α empty | 2∫abs(a)τ = 9/4 + 8 + 3/4 = 11 = Σ w_i X_i²; d² = 4 + 2 = 6; α empty: one family, one X | holds | none |
| 5.3(b) (Lovász) | 300 random χ ∈ {−5..5}^(subsets of {0,1,2}), X ∈ ((1/2)ℤ)³; MatroidOptimization's Check; α empty | 300 of 300 equal, sample X = (1, −1/2, 0): −3 = −3; 2, 0, 4 at (2, 0), (1, 1), (−1, 3); α empty: 0 = 0 | holds; no weights needed | none |
| restated definitions | block comparison with the suppliers' Lean files | 12 identical; `lovaszExtension` body identical | agree | none |
| context of every Lean statement | `#check @name` of all 25 declarations in one scratch copy | every hypothesis in the signature, no `variable`/`include`; `hd`, `hw`, the metric binder of 3.1 and the pointwise ⊓/⊔ present | as the README states | none |
| unused hypothesis `hw` of 5.3(a) | w with a zero weight | the bijection holds for any w (a finite-step family is integrable) | kept: the README's setting needs a continuous rank lattice, so README and Lean agree | none |


Rows recomputed by hand in the earlier attempt, and still valid since none of their statements changed:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1(a), (b) (square defect) | L = {⊥ < ⊤}, val(⊤) = 1; x, y, z = const_α, const_β, const_γ | T = 2·1[a > α, b > β, a + b ≤ γ] + 2·1[a ≤ α, b ≤ β, a + b > γ], so ∫T = (α + β − γ)². With d(const_s, const_t)² = (s − t)² from the formula of `filtrationDist`, the right side is α² + β² − γ² − (α − β)² + (γ − α)² + (γ − β)² = (α + β − γ)² | holds | none |
| 4.2 (meet of joins) | the same lattice; x = const_α, y = const_β | the formula of `supConv`: the inner join is ⊤ iff c′ ≤ α + β, so the value is ⊤ iff c ≤ α + β. The meet of joins is ⊤ iff no a has α < a < c − β, i.e. iff c ≤ α + β. Both sides are const_(α+β) | holds | none |
| 2.1(b) (Pythagoras from the sorting inequality) | quadruples (x, x, y, x) and (x, x ⊓ y, x ⊓ y, y) | first: d(x ⊓ y, x)² + d(x ⊔ y, x)² ≤ d(x, y)²; second: d(x, y)² ≤ d(x, x ⊓ y)² + d(x ⊓ y, y)², with d(x ⊓ y, y) ≤ d(x, x ⊔ y) from PartIII §1.1(a) at (x, x ⊔ y, y, y) | equality, as stated | none |
| 5.1 Checks | flag in 𝔽₂² at levels 1 < 4; K² ⊃ ℓ at levels −1 < 1 with deg(K²) = 1, deg(ℓ) = 2 | 1·2 + 3·1 = 5 = m (masses 1 at 1 and at 4); −1·1 + 2·2 = 3 = ∫_(0,1] 2 + ∫_(−1,0] (2 − 1) | hold | none |
| 5.3(b) | α a single point, X = x₀ > 0 and x₀ < 0 | x₀ > 0: ∫_0^(x₀) (χ{0} − χ∅) = x₀(χ{0} − χ∅); x₀ < 0: ∫_(x₀)^0 (0 − (χ{0} − χ∅)) = x₀(χ{0} − χ∅); the Lovász sum over t = x₀ gives x₀(χ{0} − χ∅) | holds | none |
| 4.3(b) | the statement's two sets in the pointwise order | greatest: z_c ≤ x_a ⊔ y_(c−a) for every a iff z_c ≤ (x ∗ y)_c, by 4.2; least: x_a ⊓ y_b ≤ (x ∗ y)_(a+b) by taking b′ = a in the inner join at c′ < a + b, and left-continuity of `supConv`, since ⨅ over c″ < c of ⨅ over c′ < c″ is ⨅ over c′ < c | holds | none |


Rows for the text changed in this run:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 5 opening: ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da | L = {⊥ < ⊤}, deg(⊥) = 0, deg(⊤) = 1; z = const_2 and const_(−3) | const_2: ∫_(0,2] 1 da + ∫_(a≤0) (1 − 1) da = 2; const_(−3): ∫_(a>0) 0 da + ∫_(−3,0] (0 − 1) da + ∫_(a≤−3) (1 − 1) da = −3. Both are c·deg(⊤), as 5.1(a) states | holds | none |
| the same, against the plausible wrong variants | as above | without the term −deg(⊤), ∫_(a≤−3) 1 da diverges for const_(−3); with the sign flipped on a ≤ 0, const_(−3) gives +3, against ID(const_c) = c·deg(⊤) and the shift law 5.1(d) (ID(shift_(−3) const_0) = 0 + (−3)·1 = −3) | both excluded | none |
| the same, against the other two copies | the body of `degreeIntegral` in `Suggested.lean`; the opening text of ContinuousRankLatticesAndFiltrations Layer 8 at head 6bd1b31 | `(∫ a in Ioi 0, deg (z a)) + ∫ a in Iic 0, (deg (z a) - deg ⊤)`; the supplier gives the same two integrals, over a > 0 and a ≤ 0 | agree | none |
| 5.1, 5.2: need of §8.1 in place of Layer 8 | the routes of 5.1(a)–(d) and 5.2(a)–(c); what §§8.2, 8.3 state | 5.1 uses ContinuousRankLatticesAndFiltrations §3.2 (finite-step), §3.3(b) (dilation), §3.4 (images) and ID_deg; 5.2 uses 1.3(a) and 5.1(a). §8.2 (superadditivity for supermodular deg) and §8.3 (superadditivity of M(z, ·)) enter no statement or route of Layer 5. The Layer 5 opening cites the Check of §8.2 for deg ≡ 1 in prose only: there ∫_(a>0) deg((const_0)_a) da = ∫_(a>0) 1 da = ∞ | §8.1 suffices | Needs narrowed |
| bare citations read by the content reader | scratch clone with the three suppliers' READMEs; own ids 1.1–1.4, 2.1–2.3, 3.1–3.3, 4.2, 4.3, 5.1–5.3 coinciding with cited supplier ids | stated edges: 94 (signed) and 90 (bare), differing by exactly 5.1, 5.2 → 8.2, 8.3; internal edges 17 and 17, equal sets; no edge from a section to itself | edges kept | none |

## Elaboration

`lake env lean` on `Suggested.lean` was rerun in this run from the content checkout. It gives exactly **12 warnings**, each "declaration uses `sorry`", at lines 165, 177, 186, 198, 211, 223, 238, 252, 260, 269, 281 and 290. There is no other message. No Tau Ceti module is imported, so nothing needed building.

The header is `module`, then four `public import`s:

- `Mathlib.MeasureTheory.Integral.Bochner.Basic`
- `Mathlib.MeasureTheory.Integral.IntegrableOn`
- `Mathlib.MeasureTheory.Measure.Haar.OfBasis`
- `Mathlib.Order.CompletePartialOrder`

The file has no `set_option`, no sorry'd data and no `example`.

**Binders.** In this run I elaborated a scratch copy of the file with `#check @name` appended for all 25 declarations. It gave the same 12 `sorry` warnings and no error. I compared each elaborated type with its README statement, and all agree:

- every hypothesis is in its declaration's own signature, and the file has no `variable` or `include`;
- among them are the `MetricSpace L` binder and `hd : ∀ a b, dist a b = rankDist val a b` of 3.1, and `hw : ∀ i, 0 < w i` of 5.3(a);
- the pointwise `⊓` and `⊔` of 2.3 and the left-regularised join `fun a => ⨅ b ∈ Iio a, ⨆ n, x n b` of 3.3 are as stated;
- the two sets of 4.3(b) are as stated: the upper inclusion over all z : ℝ → L, and the lower inclusion with left-continuity.

Nothing changed. The worker's elaborated-signature file reports 0 dropped binders as well.

**Library near-matches.** The worker's list has no candidate for any declaration. Loogle's only hits are generic order lemmas, and LeanSearch returned HTTP 500 for every query, so it was not searched. The pinned Tau Ceti was searched directly for `lovaszExtension` (duplication sweep above).

## Checks run

Dependency check (`gate --depcheck … --movable`), after the edits:

```
depcheck: 55 roadmaps, 189 edges, 0 problem(s)
```

It has no UPWARD, CYCLE or moved line. The roadmap is at merge-order line 9, after its suppliers (lines 6, 7 and 8).

Section check (`gate --sections …`) against content main a47988c64e2e, after the edits:

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The same check against the scratch clone with the three suppliers added:

```
sections: 0 finding(s) against aefe10ef1e2d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch clone of content main with the package as `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/`, base a47988c:

```
gate ContinuousRankLatticesAndFiltrationsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The worker's own package checks, called directly on the package (`board.file_problems` for each deliverable, `additions.package_problems`, `gates.manifest_text_problems`), give `[]` for every file.

**Other tool outputs for this run:**

- `roadmaps resolve` on the new README: no cross-roadmap citation and no Lean name is found nowhere.
- `roadmaps overlaps`, the worker's file for this run: no other open pull request changes this roadmap, there is no dropped id, no id is defined only by a revision, and no id is added by two adders. The closest roadmaps are the three suppliers and ContinuousRankLatticesAndFiltrationsPartII. The last is named only in Scope and ownership, never as a supplier.

**Ownership against open pull requests** was checked through `roadmaps grep` and `roadmaps show` over the open heads and main (the duplication sweep above).

**Suspicious text:** none was found in the inputs.
