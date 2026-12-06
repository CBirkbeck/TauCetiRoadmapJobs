# Review of SelfAffineCarpets (pull request #3909 at 7ebf345)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the roadmap says that the number `b` is the box-counting dimension of the carpet and builds its second headline on that, but no target, supplier or pinned declaration proves it; the only provider named is a Lean library outside the pins. Every stated theorem, route, Check and numerical value was recomputed and holds, including the Hoeffding replacement of the law of the iterated logarithm in 4.1 and the exact telescoping chain of 3.3. There are two small corrections and one format note, none blocking, and two facts for a human to weigh (name coincidences with a public formalisation, and the draft status of the main source).

## R01 (P2) — The box-counting dimension of a carpet is asserted and never proved: its only provider is a library outside the pins

The Summary says that carpets "are the standard examples of sets whose Hausdorff and box-counting dimensions differ" and that "the number `b` is the box-counting dimension of `K`" (lines 7–11); 3.4 is titled for the box-counting exponent and repeats the claim in its bullet (line 398), with the reason that it "is not a target here" because lean-fractal-geometry proves Fraser's formula. That library is neither pinned Mathlib or Tau Ceti nor a roadmap, so nothing an implementer of this roadmap can import gives `upperBoxDim K = b`. When the roadmap is finished, 3.3 and 3.4 compare `dimH K` with a real number defined by a formula, and the statement the section exists for (Bishop and Peres, Exercise 4.2: the Hausdorff and Minkowski dimensions agree exactly for uniform fibres) still cannot be derived. FractalGeometry 2.1, already a supplier, defines `upperBoxDim` and `lowerBoxDim` by covering numbers but states nothing about self-affine sets (its scope lists them as outside). The locator given for the claim, McMullen 1984, is a text the References say was not read.

The statement is short to add, since the Conventions already contain its proof: there are `#D^ℓ(k) · R^(k−ℓ(k))` approximate squares of generation `k`, each image lies in a rectangle of diameter less than `n · m^(−k)` and contains a point of `K`, and by 1.3 a set of diameter less than `m^(−k)` meets at most four of them; so the covering numbers at scale `m^(−k)` are within constant factors of that count, and `log(#D^ℓ R^(k−ℓ)) / (k log m) → α log #D / log m + (1 − α) log R / log m = b`. It holds for every nonempty pattern and `2 ≤ m ≤ n` (for `m = n` it gives `log #D / log m`). The smallest change: add a target, after 1.3 or as 3.5, "for every carpet `K`, `lowerBoxDim K = upperBoxDim K = ofReal b`" in the sense of FractalGeometry 2.1, with the locators Bishop and Peres, Theorem 4.1.1 (every row occupied, `n > m`), Exercise 4.1 and Lemma 4.5.1 (the general formula), and FractalGeometry 2.1 on its *Needs:* line; state it in `Suggested.lean` with the two definitions copied from FractalGeometry 2.1 as `IFS` is copied (a scratch statement with `upperBoxDim` copied elaborates against the file as it is); and keep lean-fractal-geometry as prior formal work in the Scope, not as the reason the result is absent. 3.4 then gives the equality of the two dimensions as a corollary, which is what its title promises.

## C01 — The telescoping step of 3.3 is presented as an imported lemma, although the roadmap proves the case it uses

In 3.3 (lines 353–357) the claim is said to be "the Kenyon–Peres lemma", proved in google-deepmind/formal-papers, and "used here as that cited lemma, not as a result of this roadmap"; the *Needs:* line (381) lists it as an input. That library is not a supplier, so an implementer cannot take the lemma from it; what they can use is the chain written out in the same bullet, which I checked and which is complete for `f = S ≥ 0` (from `ℓ(k_(i+1)) = kᵢ ≤ α k_(i+1)` one gets `S_k(i+1)/k_(i+1) < S_kᵢ/kᵢ − ε/α`, and `S ≥ 0` is contradicted after finitely many steps). Say that the step is proved here by that chain, and keep the formal-papers lemma as a credit for the general statement; on the *Needs:* line, replace the lemma by the facts the chain uses (`ℓ` takes every value, `ℓ(k) ≤ αk`, both in the Conventions).

## C02 — Billingsley's lemma in Bishop and Peres is for `b`-adic intervals, not dyadic ones

The route of 2.1 (line 182) cites "Bishop and Peres, Lemma 1.4.1 for dyadic intervals". Lemma 1.4.1 (pp. 16–17 of the draft) is stated for the half-open `b`-adic intervals of `[0, 1]`, for an integer `b ≥ 2`. Write "for `b`-adic intervals of the line".

## N01 — Process narrative in the Scope and the References

"cut from this roadmap for that reason" (line 603), "No formalisation … was found" and "were found there" (lines 577, 614), "the version read" and "not read for this roadmap" (lines 679, 683) describe how the text was written. A timeless wording states the fact: which statements the two libraries contain at the cited commits, and that McMullen 1984 and Peres 1994 are cited through Bishop and Peres.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions (`mcMullenSum`, `boxDimValue`, `carpetIFS`) | McMullen pattern `n=3, m=2`; `4×2` pattern; empty `D` | `α=0.630930`, `Z=2.548563`, `γ=1.349684`, `b=1.369070`; `Z=1+√3`, `γ=1.449984`, `b=3/2`; empty `D`: no attractor | agree with README and source p. 121 | none |
| 1.1 copied `IFS`, `IsAttractor` | diff against FractalGeometry `Suggested.lean` | structure, coercion and predicate identical token for token; other namespace, no name clash | verbatim | none |
| 1.2 `eq_range_digitMap` | one cell; all cells; coding equation | fixed point `(a/(n−1), b/(m−1))` = constant digit sum; `[0,1]²`; `(Σ a_(ν+1) n^(−ν−1) + a₀)/n = Σ aᵥ n^(−ν−1)` | holds; FractalGeometry 1.4 hypotheses met | none |
| 1.3 `exists_preimage_subset_approxSquare` | `n=3, m=2, k=2`, `U={1/3}×[1/4,1/2]`; empty `U`; `k=0` | diameter exactly `1/4`: columns `{0,1}` × row prefixes `(0,0),(0,1),(1,0)` = 6 squares; strict case: indices differ by ≤ 1, so ≤ 2×2 | bound 4 holds under strict inequality only | none |
| 2.1 `hausdorffMeasure_image_le` | uniform on 6 cells, `s=2`; zero measure; `s=0` | mass `3^(−ℓ)2^(−k) ≥ 2^(−2k)`; bound `9` vs `μH[2]([0,1]²)=1` (`hausdorffMeasure_prod_real`); `A=∅` | holds; maximal squares disjoint | C02 (locator wording) |
| 2.2 `measure_le_hausdorffMeasure_image` | `c=0`; `t=0` with `s=0` and `s>0`; point mass; `(1/3,1/2)` | `c=0`: `ν(A)=0` by null squares; `m^(−ks) ≤ m^s t^s` for `m^(−k−1) ≤ t`; four squares meet | holds for outer measure, any `ν` | none |
| 3.1 `tendsto_log_measure_approxSquare` | uniform `p` on McMullen pattern; point mass; `p` constant on rows | limit `−0.928066`, ratio `1.338916`; `0`; reduces to source (4.2.6): `Σ p log p + (1−α) Σ p log r` | agree | none |
| 3.2 `entropy_le_log_mcMullenSum` | McMullen pattern; `m=n`; one cell | `p*=(0.303811, 0.392378, 0.303811)`, value `0.935530 = log Z` vs `0.928066` uniform; `H(p) ≤ log #D`; `0=0` | holds, equality only at `p*` | none |
| 3.3 `dimH_carpet` (headline) | McMullen; `4×2`; Sierpiński `m=n=3`; one row; one cell | `1.349684`; `1.449984`; `log 8/log 3=1.892789` = FractalGeometry 5.3; `log t/log n`; `0` = point | exact mass `−k log Z + αS_k − S_ℓ` rederived; chain rederived | C01 |
| 3.4 `dimH_eq_boxDimValue_iff` (headline) | `r=(2,2)`; `r=(2,1)`; `m=n=3`, `r=(2,1)` | `γ=b=1.630930`; `1.349684<1.369070`; `γ=b=1` non-uniform | iff holds for `m<n`; `m<n` needed | R01 (box dimension unowned) |
| 4.1 `exists_tendsto_mul_measure_approxSquare` | McMullen pattern, `δ=1/2`, `k=10⁴,10⁵,10⁶` | `Δ=0.0151048`, `Δ'=−0.0258219`, `αΔ+(1−α)Δ'=−1e−16`; `T_k−k log Z=0.584, 3.733, 26.81` vs `0.005k/log²k=0.589, 3.77, 26.2` | gain `≍ k/log²k` beats `3k^(3/4)`; Hoeffding exponent `−2j^(1/2)/M²` | none |
| 4.2 `hausdorffMeasure_carpet_eq_top` (headline) | every `c>0` in 2.2; `m=n=3` control | `0<λ(A) ≤ 4c m^γ μH[γ](Eᵢ)` for all `c` forces `∞`; control: `3·(1/3)¹=1`, open set condition, `0<μH[1](K)<∞` | holds; first clause is the cover `Eᵢ=K` | none |
| Conventions: `ℓ(k)`, count of squares | `n=3,m=2`: `k=1..4`; `n=4,m=2` | `ℓ=0,1,1,2`; `3²·2²=36`; `ℓ(k)=⌊k/2⌋` | agree | none |
| Box dimension `= b` (R01) | count `#D^ℓ R^(k−ℓ)` at scale `m^(−k)` | limit `α log#D/log m + (1−α) log R/log m = b`; McMullen `1.369070` = source p. 121 | true, unproved here | R01 |

- Source locators checked against the text: 18 of 18 into Bishop and Peres (Theorems 4.2.1, 4.3.2, 4.4.1, 4.4.2, 4.4.3, Lemmas 1.4.1, 4.5.1, equation (4.2.6), the remark after (4.4.5), Exercises 4.2, 4.3, 4.4, 4.8, Section 4.5, pp. 119–134); bishop-peres-2015 lines 722–729 and 5339–6061. One wording slip (C02).
- Library declarations opened at the pin: 34 Mathlib names by `#check` in a scratch file (all exist, with the hypotheses the README states); `TauCeti.Probability.strong_law_ae_infinitePi` read in `TauCeti/Probability/StrongLaw.lean`. No carpet, attractor or approximate-square declaration in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: FractalGeometry 1.1, 1.3, 1.4, 1.5, 2.1, 3.1, 4.2, 4.4, 5.3 on main, each with the declaration named (9 of 9).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed at this head, including the targeted build. `#check` signatures: 23 declarations compared with the README, none lost a binder; generality equal (`2 ≤ m ≤ n`, `m < n` in 3.4, 4.1, 4.2).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`) on a scratch copy: 0 of 10 theorems close (9 fail outright, 3.1 times out); no padding. The scratch statement of R01 (`upperBoxDim` copied from FractalGeometry 2.1, 11 lines) elaborates with `sorry` as its only warning.
- Downstream use: McMullen's formula (3.3), 5 clauses: `2 ≤ m ≤ n` → binders; pattern → `Finset (Fin n × Fin m)`; carpet → 1.1 with FractalGeometry 1.1; `dimH` → Mathlib; `Z` → 1.1.
- Downstream use: Hausdorff and box-counting dimensions agree exactly for uniform fibres (Summary; Bishop and Peres, Exercise 4.2), 5 clauses: carpet → 1.1; `dimH` → 3.3; uniform fibres → 1.1; `m < n` → binder; box-counting dimension of `K` equals `b` → no provider (R01). Downstream use: infinite measure (4.2), 5 clauses: carpet → 1.1; non-uniform → 1.1; `γ` → 3.3; `μH` → Mathlib; countable cover → statement.

Overlap check: read FractalGeometry, GraphDirectedSystemsAndSchiefsTheorem, DimensionOfMeasuresAndDigitSets, DimensionOfBrownianPaths, ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket; nothing shared (FractalGeometry and GraphDirectedSystemsAndSchiefsTheorem list self-affine sets as outside; DimensionOfMeasuresAndDigitSets owns Billingsley's lemma on the line only and lists the form in `ℝᵈ` as outside).

Source independence: 18 locators and 6 further passages (Conventions on approximate squares, routes of 1.3, 2.2, 3.2, 4.1, the docstring of `approxSquare`) compared with 1 source, none shared; largest share bishop-peres-2015, 18 of 22 locators; contents compared with its Chapter 4 (4.1 construction and Minkowski dimension, 4.2 Hausdorff dimension, 4.3 dichotomy, 4.4 infinite measure, 4.5 notes): independent (Layer 2 has no counterpart section, 4.1's theorem and 4.3 are not layers, and the order 1 → 2 → 3 → 4 is forced by the *Needs:* lines of 2.2, 3.3 and 4.2).

Research link: Layers 3 and 4 are McMullen's 1984 dimension formula and Peres's 1994 theorem on infinite Hausdorff measure, as proved in Bishop and Peres, Chapter 4; that text's Section 4.5 names Lalley–Gatzouras (1992), Kenyon–Peres (1996) and Barański (2007) as the generalisations built on them. Rests on the README's references and on the source read.

## Not verifiable

- McMullen 1984 and Peres 1994: not read; the README cites them through Bishop and Peres and gives no locator into them.
- The outside Lean libraries: the declarations of `BedfordMcMullen.lean` (formal-papers) and `fraserROSC_holds` (lean-fractal-geometry) were confirmed at the cited commits through a fetched rendering of the two files; the other files named in the Scope (`DiagonalSelfAffine.lean`, `FengHu.lean`, the slice and Assouad files, `mackay_dimension`, `carpet_dimA`, `gatzourasLalley_boxDimension`, the Rapaport and Ledrappier–Young statements) were not opened.
- The attribution of the limsup lemma of 3.3 to Kenyon and Peres: no text read.

## Source issues

- **Gap** in bishop-peres-2015 at the proof of Theorem 4.2.1, p. 124: the source says the sum of (4.2.9) along the integer parts of the powers of `1/α` differs from a telescoping series by a convergent series, without proof; it should be justified, for instance by choosing `k_(i+1)` with `⌊α k_(i+1)⌋ = kᵢ` exactly; affects the proof.
- **Misprint** in bishop-peres-2015 at Theorem 4.2.1 and the example after it, p. 121: the source sums over rows `1` to `m` and gives the McMullen set `r(1) = 1`, `r(2) = 2`; it should be rows `0` to `m − 1` with `r(0) = 2`, `r(1) = 1`, as on pp. 119 and 123; affects nothing.
- **Misprint** in bishop-peres-2015 at Section 4.5, p. 131: the source refers to "Proposition 4.3.3 below" for the Rogers–Taylor bound; it should be Theorem 4.3.3, which precedes it on p. 126; affects nothing.

## For the human reviewers

- Licence: `carpetMap` and `approxSquare` share their names with declarations of google-deepmind/formal-papers, `PaperLib/Dynamics/IteratedFunctionSystem/BedfordMcMullen.lean` (Apache-2.0, credited in the README); statements differ (coordinate order; the roadmap's `approxSquare` is symbolic, shaped like that file's `approxSquareSymbol`).
- Licence: the main source is the 1 December 2015 draft of Bishop and Peres on the first author's page, not the published book (Cambridge University Press, 2017); the README's theorem and page numbers are the draft's.
