# Review of SelfAffineCarpets (pull request #3909 at f79a131)

**Verdict:** accepted

**Summary.** Accepted: no finding. The head replaces the copied iterated-function-system and box-counting definitions by Tau Ceti's declarations and proves 1.2 from Tau Ceti's coding map; every cited declaration was opened at the pins and says what the README uses, every statement, route, Check and numerical value was recomputed and holds, and all locators into Bishop and Peres were read at the text. There are two format notes, neither blocking, and two licence facts for a human to weigh.

## N01 — The *Needs:* lines of 2.1 and 2.2 leave out what their routes take from the Conventions and from 1.2

The route of 2.2 (line 286) uses that `π` is continuous, which is established in the proof of 1.2 (`Real.continuous_ofDigits`), and the route of 2.1 (line 257) uses the diameter bound `diam π(Q_k(ω)) < n m^(−k)` of the Conventions, which rests on Tau Ceti's two `Real.ofDigits` bounds; the *Needs:* lines (271, 317) list neither. Would add "1.2 (continuity of `π`)" to 2.2 and "the Conventions on approximate squares" to 2.1, as the Dependencies paragraph of Layer 2 already says.

## N02 — Tau Ceti has a form of the mass distribution principle closer to 2.2 than the one for balls

The route of 2.2 (line 281) names `MeasureTheory.Measure.measure_le_mul_hausdorffMeasure` as the library's form "for balls". The same file, `TauCeti/MeasureTheory/Covering/HausdorffDensity.lean`, also has `MeasureTheory.Measure.measure_le_mul_hausdorffMeasure_of_le_mul_ediam_rpow`, the form for arbitrary small sets through a point with `c ≠ 0, ∞`, which is the shape of the *Small sets* step. Would name it beside the other; the route through Mathlib's `le_hausdorffMeasure` is correct as written.

## Verified sound

Previous review (accepted at 2483da2, one format note):

- N01 (the locator of 1.4 left out `n > m`): repaired. "Bishop and Peres, Theorem 4.1.1, state it for `n > m` and when every row contains a cell" (1.4, lines 180–182); bishop-peres-2015 lines 5401–5402.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, `carpetIFS` on `TauCeti.IFS` | McMullen pattern `n=3, m=2`; `4×2` pattern; empty `D` | `α=0.630930`, `Z=2.548563`, `γ=1.349684`, `b=1.369070`; `Z=1+√3`, `γ=1.449984`, `b=3/2`; empty: `not_isAttractor_of_isEmpty` | agree with README and source (lines 5446–5451) | none |
| 1.2 `eq_range_digitMap` (proved in the file) | one cell; all cells; coding equation | `(a/(n−1), b/(m−1))`; `[0,1]²`; `(Σ a_(ν+1) n^(−ν−1)+a₀)/n = Σ aᵥ n^(−ν−1)` | elaborates without `sorry`; `IsCodingMap.range_eq` needs only the attractor | none |
| 1.3 `exists_preimage_subset_approxSquare` | `n=3, m=2, k=2`, `U={1/3}×[1/4,1/2]`; `k=0`; empty `D` | diameter exactly `1/4`: columns `{0,1}` × prefixes `(0,0),(0,1),(1,0)` = 6 > 4; strict: indices pairwise within 1, ≤ 2×2 | strict inequality needed, bound 4 holds | none |
| 1.4 `boxDim_carpet` (headline) | McMullen; one row; one column; full grid; one cell; `m=n` | `1.369070`; `log 2/log 3`; `1`; `2`; `0`; `log #D/log m`; `2m^(−k−2) ≤ m^(−k)/2`; `(R/#D)m^(kb) ≤ S_k ≤ m^(kb)` | both counts and the three Tau Ceti lemmas fit (`C ≠ ∞`, `d : ℝ≥0`) | none |
| 2.1 `hausdorffMeasure_image_le` | uniform on 6 cells, `s=2`; zero measure; `s=0` | mass `6^(−ℓ)2^(−(k−ℓ)) ≥ 2^(−2k)` as `3^ℓ ≤ 2^k`; bound `9` against `1`; `A=∅`; `s=0`: `1 ≤ ν(M)` | holds | N01 |
| 2.2 `measure_le_hausdorffMeasure_image` | `c=0`; `t=0` with `s=0`, `s>0`; point mass; square at `(1/3,1/2)` | `ν(A)=0`; `λ(U) ≤ 4c`, `λ(U)=0`; hypothesis fails; 2 columns × 2 row prefixes = 4 | holds for outer measure, `0·∞=0` harmless | N01, N02 |
| 3.1 `tendsto_log_measure_approxSquare` | uniform `p`, McMullen; point mass; `m=n` | limit `−0.928066`, ratio `1.338916 < 1.349684`; `0`; `−H(p)` | agrees; reduces to source (4.2.6) for `p` constant on rows | none |
| 3.2 `entropy_le_log_mcMullenSum` | McMullen; one row of two cells; `m=n`; one cell | `p*=(0.303811, 0.392378, 0.303811)`, sum `1`, value `0.935530 = log Z`; `αH(p) ≤ α log 2`, equality at `1/2`; `H(p) ≤ log #D`; `0=0` | holds, equality at `p*` only | none |
| 3.3 `dimH_carpet` (headline) | McMullen; `4×2`; Sierpiński; one row; one cell | `1.349684`; `1.449984`; `1.892789`; `log t/log n`; `0`; exact mass `−k log Z + αS_k − S_ℓ`; chain `S_k(i+1)/k_(i+1) < S_kᵢ/kᵢ − ε/α` | route rederived, no error term | none |
| 3.4 `dimH_eq_upperBoxDim_iff` (headline) | all row-count vectors, `2 ≤ m < n ≤ 6`; `r=(2,2)`; `r=(2,1)`; `m=n=3`, `r=(2,0,1)` | `γ=b` exactly for uniform, `γ<b` otherwise (0 exceptions); `1.630930` both; `1.349684 < 1.369070`; `γ=b=1` non-uniform | iff holds for `m<n`; `m<n` needed | none |
| 4.1 `exists_tendsto_mul_measure_approxSquare` | McMullen, `δ=1/2`, `k=10⁴,10⁵,10⁶` | `Δ=0.0151048`, `Δ'=−0.0258219`, `αΔ+(1−α)Δ'=−1e−16`; `T_k−k log Z=0.584, 3.733, 26.81` vs `0.005k/log²k=0.589, 3.772, 26.20` | `(s+3)/(αs+3) ≥ α^(−1/2)` iff `s ≥ 3α^(−1/2)`; Hoeffding exponent `−2j^(1/2)/M²` | none |
| 4.2 `hausdorffMeasure_carpet_eq_top` (headline) | every `c>0` in 2.2; cover `Eᵢ=K`; `m=n=3`, `r=(2,0,1)` | `0<λ(A) ≤ 4c m^γ μH[γ](Eᵢ)` for all `c` forces `∞`; control: `3·(1/3)=1`, `0<μH[1](K) ≤ diam K` | holds; source's "not σ-finite" is the cover clause | none |
| Conventions: `ℓ(k)` | `n=3, m=2`, `k=1..4`; `n=4, m=2` | `0,1,1,2`; `⌊k/2⌋`; 36 squares of width `1/9`, height `1/16` at `k=4` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | FractalGeometry 1.5 | yes, on main | yes: the invariant measure of a general system is the coding-map image of the product measure | said to be not needed below |
| 1.4 Check, 3.3 Check | FractalGeometry 5.3 | yes, on main | yes: `dimH K = log #D / log m` for digit vectors in base `m` | stated on `Fin n → ℝ`; a comparison of values |
| 4.2 Check | FractalGeometry 4.4 | yes, on main | yes: `0 < μH[s] K` under the open set condition in a finite-dimensional normed space | covers `ℝ × ℝ` with the maximum distance |
| Scope | FractalGeometry Layers 4, 5 and its list of excluded subjects | yes, on main | yes: "self-affine sets" is in its "Outside this roadmap" list | none |

- Source locators checked against the text: all 22 into Bishop and Peres (Theorems 4.1.1, 4.2.1, 4.3.2, 4.4.1, 4.4.2, 4.4.3, Lemmas 1.4.1, 4.5.1, Theorem 4.5.2, equation (4.2.6), the remarks after (4.4.5) and after the proof of 4.4.2, Section 4.5, Exercises 4.1, 4.2, 4.3, 4.4, 4.8, pp. 119–134); bishop-peres-2015 lines 722–729, 5338–5346, 5401–5412, 5436–5445, 5526–5553, 5596–5612, 5626–5639, 5750–5800, 5834–5849, 5934–5954, 5987–5997, 6016–6062. Printed page = page marker − 6.
- Library declarations opened at the pin: Tau Ceti `IFS`, `IFS.IsAttractor`, `IFS.isAttractor_iff`, `IFS.existsUnique_isAttractor`, `IFS.IsCodingMap`, `IFS.isCodingMap_iff`, `IFS.IsCodingMap.range_eq`, `upperBoxDim`, `lowerBoxDim`, the three comparison lemmas of 1.4, `IFS.IsAttractor.hausdorffMeasure_le`, `Real.sum_ofDigitsTerm_le_ofDigits`, `Real.ofDigits_le_sum_ofDigitsTerm_add`, `TauCeti.Probability.strong_law_ae_infinitePi`, `MeasureTheory.Measure.measure_le_mul_hausdorffMeasure` (15, read in their files); 30 Mathlib names by `#check`, among them `Real.ofDigits`, `Metric.coveringNumber` (centres in `A`, `edist ≤ ε`), `hasSubgaussianMGF_of_mem_Icc` (parameter `(‖b−a‖₊/2)²`), `Measure.le_hausdorffMeasure`. No carpet, McMullen or open-set-condition declaration in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: FractalGeometry 1.5, 4.4, 5.3 and its scope list on main (4 of 4). The outside file `PaperLib/Dynamics/IteratedFunctionSystem/BedfordMcMullen.lean` at the cited commit was opened: the nine declarations the Scope and the description attribute to it are declared there, with no `sorry`.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 10 `sorry` warnings and nothing else. Elaborated signatures compared with the README for all 22 declarations: none lost a binder, generality equal (`m ≤ n`; `m < n` in 3.4, 4.1, 4.2).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a scratch copy: 0 of 10 targets close; no padding.
- Downstream use: McMullen's formula (3.3), 5 clauses: `2 ≤ m ≤ n` → binders; pattern → `Finset (Fin n × Fin m)`; carpet → 1.1 on `TauCeti.IFS.IsAttractor`; `dimH` → Mathlib; `Z` → 1.1 `mcMullenSum`.
- Downstream use: the two dimensions agree exactly for uniform fibres (3.4), 5 clauses: carpet → 1.1; `dimH` → 3.3; box-counting dimension → 1.4 on `TauCeti.upperBoxDim`; uniform fibres → 1.1; `m < n` → binder. Downstream use: infinite measure (4.2), 5 clauses: carpet → 1.1; non-uniform → 1.1; `γ` → 3.3; `μH` → Mathlib; countable cover → statement. All three are in `Suggested.lean` and elaborate.

Overlap check: read FractalGeometry, GraphDirectedSystemsAndSchiefsTheorem, DimensionOfMeasuresAndDigitSets; nothing shared (FractalGeometry lists self-affine sets as outside; DimensionOfMeasuresAndDigitSets owns Billingsley's lemma on the line and lists the form in `ℝᵈ` as outside; no other roadmap, open or on main, names carpets or approximate squares).

Source independence: 22 locators and 7 further passages (the Summary's motivation, the definition of uniform fibres, the routes of 2.2, 3.3, 4.1 and 4.2, the docstring of `approxSquare`) compared with 1 source, none shared beyond formulas; largest share bishop-peres-2015, all 22 locators; contents compared with its Chapter 4 (4.1 to 4.6): independent (Layer 2 has no counterpart section, Layer 1 holds the approximate squares the source introduces in 4.2, 4.3 and 4.5 are not layers, and the order is forced by the *Needs:* lines of 3.3, 3.4 and 4.2).

Research link: Layers 3 and 4 are McMullen's 1984 dimension formula and Peres's 1994 theorem on infinite Hausdorff measure, as proved in Bishop and Peres, Chapter 4, whose Section 4.5 names Lalley–Gatzouras 1992, Kenyon–Peres 1996 and Barański 2007 as the generalisations built on them. Rests on the README's references and on the source read.

## Not verifiable

- McMullen 1984 and Peres 1994: not read; the README cites them through Bishop and Peres and gives no locator into them.
- sascha2718/lean-fractal-geometry: only `Fraser.lean` was opened (it declares `FractalGeometry.RectangularIFS.fraserROSC_holds`); the other files and declarations the Scope names in that library, and the four further files of google-deepmind/formal-papers, were not opened.
- The attribution of the limsup lemma of 3.3 to Kenyon and Peres rests on the outside file's own heading; no paper was read.

## Source issues

- **Gap** in bishop-peres-2015 at the proof of Theorem 4.2.1, p. 124: the source says the sum of (4.2.9) along the integer parts of the powers of `1/α` differs from a telescoping series by a convergent series, without proof; it should be justified, for instance by choosing `k_(i+1)` with `⌊α k_(i+1)⌋ = kᵢ` exactly; affects the proof.

## For the human reviewers

- Licence: `carpetMap` and `approxSquare` share their names, and `approxSquare` its two-clause shape, with `carpetMap` and `approxSquareSymbol` of google-deepmind/formal-papers, `PaperLib/Dynamics/IteratedFunctionSystem/BedfordMcMullen.lean` (Apache-2.0, credited in the README Scope); carriers and binder names differ.
- Licence: the main source is the 1 December 2015 draft of Bishop and Peres on the first author's page, not the published book (Cambridge University Press, 2017); the README's theorem and page numbers are the draft's.
