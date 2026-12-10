# Review of LatticeTransferMatrixZ2Gauge (pull request #5261 at 888735d)

**Verdict:** accepted

**Summary.** Accepted: every stated result was recomputed and holds, including the uniform area law of 2.4, whose polymer and tree bounds were derived in full with the hypotheses as stated. There are no findings; five small corrections (an ambiguous sentence on the law of the plaquette variables, a stale section number, the needless restriction of Layer 1 to `Fin n` and `ℝ`, six small computations stated as headline theorems, and the undefined open-box complex) and two format notes, none blocking. Neither cited paper could be read, and the scope question (no target carries a source locator; the one named consumer is a framework its own roadmap calls new) is left to the human reviewers.

## C01 — "Independent and uniform" in 2.1 is true for the counting measure on configurations and false for the Gibbs measure the section is about

The first sentence of 2.1 (line 38) says that under surjectivity "the plaquette variables are independent and uniform". The next sentence takes an expectation `⟨·⟩_β`, so a reader takes the law to be the Gibbs one, and under it the variables are independent but not uniform: each has `P(u_p = 0) = e^β / (2 cosh β)`, which is `1/2` only at `β = 0` (that bias is exactly what gives `tanh β` per plaquette). What is uniform is the image of the counting measure on `σ` under the surjective linear map `σ ↦ plaqVar inc σ`. Say so: "under the counting measure on configurations the plaquette variables are independent and uniform, so under the Gibbs weight they are independent with mean sign `tanh β`".

## C02 — 2.2 points at a section "10.1" that does not exist

In 2.2 (line 46), "Under the surjectivity of 10.1" refers to a numbering this README does not have; the hypothesis is that of §2.1. Write "of §2.1".

## C03 — Layer 1 is stated for `Fin n` and `ℝ` although the library objects it uses are defined for any finite index type and any `RCLike` field

`connected_bounds` and `connected_le_exp` take `T : Matrix (Fin n) (Fin n) ℝ`. The declarations they are built from, `Matrix.IsHermitian.eigenvalues` and `Matrix.IsHermitian.eigenvectorBasis` (`Mathlib/Analysis/Matrix/Spectrum.lean`), are stated for `[Fintype n] [DecidableEq n] [RCLike 𝕜]`, and the argument (expand `x` in the eigenbasis) uses nothing more. A consumer with a Hermitian complex transfer matrix, or one indexed by configurations rather than `Fin n`, would have to reprove both. The general form elaborates at the pin with `{n 𝕜 : Type*} [Fintype n] [DecidableEq n] [RCLike 𝕜]`, `x : n → 𝕜` and `RCLike.re (star x ⬝ᵥ ((T ^ k) *ᵥ x))` in place of `x ⬝ᵥ ((T ^ k) *ᵥ x)`. State 1.1 and 1.2 in that generality; the real `Fin n` case is then an instance.

## C04 — Six declarations of `Suggested.lean` are small computations that ask an implementer for nothing

`z2Transfer_mulVec_plus`, `z2Transfer_mulVec_minus`, `z2Transfer_correlation`, `log_cosh_div_sinh_eq_stringTension`, `z2Transfer_posSemidef` and `stringTension_pos` each compute a value of an explicit `2 × 2` matrix or of `-log (tanh β)`: the first closes by `ext i; fin_cases i <;> simp [...] <;> ring` at the pin, and the others are of the same size (`tanh β ∈ (0, 1)` for `β > 0`; eigenvalues `2 cosh β > 0` and `2 sinh β ≥ 0`). They are not what the finished roadmap is tested against; the area law, the high-temperature expansion, the uniform bound and the decay bounds are. Would you mark them in their docstrings as sanity checks of `z2Transfer` and `stringTension`, or keep them in the README as the Checks of 2.3 and state in Lean only the comparison they stand for (that `z2Transfer β` with `β > 0` satisfies the hypotheses of `connected_le_exp` with `l1 = 2 sinh β` and leading eigenvalue `2 cosh β`, which is what the sentence "This is the situation of Layer 1" promises and no statement makes)?

## C05 — The open-box targets of 2.4 are stated on a complex the README never defines

2.4 (lines 66–70) asks for three results "on the open box `[0, A] × [0, B] × [0, C]`" and about "the flat `R × T` rectangle", but neither `P`, `L` and `inc` for the box nor the rectangle is defined: whether the cells are all unit squares and edges with integer vertices in the box or only the interior ones, and where the rectangle lies (which coordinate plane, and that `R ≤ A`, `T ≤ B`). Under each reading I tried both bullets hold (a plaquette has 4 links and each link lies in at most 4 plaquettes, so at most `4 · 3 = 12` neighbours; the projection to the plane of the rectangle sends any chain with that boundary onto the unique planar one, which has `R T` plaquettes), so no stated result is at risk, but an implementer has to choose. Add one sentence in 2.4 defining the plaquettes, links and incidence of the box and the plaquette set of the rectangle, and say what "open" excludes.

## N01 — The Conventions do not give the formulas for `wilsonExpect` and `z2Sign`

`wilsonExpect inc β S` is described as "the expectation of the Wilson loop of `∂S`" without its formula `(∑ σ, z2Weight inc β σ · (−1)^(∑ l, ∂S l · σ l)) / z2Partition inc β`, and `z2Sign`, which the scope paragraph lists as owned, is not mentioned in the Conventions. A reader has to open the Lean file to learn what the Wilson loop observable is.

## N02 — Notation in the route of 2.4, and no source for it

In the tree bound `∑_{γ rooted at T} t ^ |γ| ≤ (1 + a) ^ |T|` (line 64) "rooted at" is not defined, `T` is also the transfer matrix and a side of the rectangle, and the weight for which the bound holds under the stated hypothesis is `t'` (it then holds for `t = tanh β ≤ t'`). Would you write "the sum of `t' ^ |γ|` over the sets `γ` each of whose connected components (for `PlaqAdj`) contains a plaquette of a given set `R` is at most `(1 + a) ^ |R|`"? 2.4 is also the one section whose argument is not a one-line computation, and it carries no reference; a locator into a text on polymer expansions for the tree bound would help an implementer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `connected_bounds` | eigenbasis expansion; `k = 0`; `n = 1` with `l1 < 0` | both sides: connected `= ∑_{j≠i0} μ_j^k c_j²`, in `[0, l1^k ∑_{j≠i0} c_j²]`; `k=0`: `0 ≤ x·x − c² ≤ x·x − c²`; `n=1`: `0 ≤ 0 ≤ l1^k·0` | holds | C03 |
| 1.2 `connected_le_exp` | general; `k = 0` | LHS `≤ (l1/μ)^k (x·x − c²)`; RHS `exp(−k log(μ/l1)) x·x = (l1/μ)^k x·x`; `k=0`: `x·x − c² ≤ x·x` | holds | C03 |
| 2.1 `wilsonExpect_eq_tanh_pow` | one plaquette, one link; `β = 0`; `S = ∅`; `P` empty | `(e^β − e^−β)/(e^β + e^−β) = tanh β`; `β=0, S≠∅`: `0 = 0^|S|`; `S=∅`: `1 = 1` | holds for all real `β` | C01 |
| 2.1 `wilsonExpect_eq_exp`, `stringTension_pos` | `β > 0` | `tanh β ∈ (0,1)`, so `−log tanh β > 0`; `exp(−σ_β |S|) = tanh(β)^|S|` | holds | C04 |
| 2.1 Checks | `2 × 1` rectangle; cube | rectangle: rows independent, `tanh β`, `tanh² β`; cube: `∑ u_p = ∑_l 2σ_l = 0`, `∂S = 0`, `⟨W⟩ = 1`, `tanh⁶ β < 1` | both true | none |
| 2.2 `wilsonExpect_eq_highTempSum` | general; cube, `S` all faces; cube, one face | `e^{βs} = cosh β (1 + s tanh β)`; numerator and `Z` both `2^|L| cosh^|P| β ·` sum; denominator `≥ 1`; cube: `(1+t⁶)/(1+t⁶) = 1`; one face `(t + t⁵)/(1 + t⁶)` | holds, no zero denominator | C02 |
| 2.2 "only `γ = ∅` is closed" | surjectivity of `plaqVar` | `γ ↦ ∂γ` is the transpose of `plaqVar`; surjective ⇔ transpose injective; then numerator `t^|S|`, denominator `1` | true | none |
| 2.3 eigenvectors, correlation | `n = 0, 1`; `β = 0` | `T(1,1) = (e^β+e^−β)(1,1)`; `T(1,−1) = (e^β−e^−β)(1,−1)`; ratio `2(2 sinh β)^n / 2(2 cosh β)^n = tanh^n β`; `n=0`: `1 = 1` | holds | C04 |
| 2.3 log-ratio, positivity | `β > 0`; `β < 0` control | `log(cosh β/sinh β) = −log tanh β`; eigenvalues `2 cosh β > 0`, `2 sinh β ≥ 0` iff `β ≥ 0` | holds; `β ≥ 0` needed for positivity | C04 |
| 2.4 `wilsonExpect_le_of_minArea` | full derivation; one plaquette one link (`Δ=0`); `S = ∅`; `β = 0`; `a < 0` control | `N/D ≤ ∑_{γ' seeded} t^|γ'| ≤ (t/t')^m ∏_{seeds}(1+F)`, `F ≤ t'(1+a)^Δ ≤ a`; one plaquette: `t ≤ (t/t')(1+a)` as `t' ≤ a`; `S=∅`: `1 ≤ 1`; `a=−3, Δ=1, t'=2` makes RHS negative, so `0 ≤ a` is used | holds | N02 |
| 2.4 open-box bullets | cubic lattice | 4 links per plaquette, 3 other plaquettes per link: `12`; projected chain is the unique planar one with `R T` plaquettes | hold under each reading | C05 |
| Summary, "decays like `exp(−k log(μ/λ₁))`" | against 1.2 | same bound | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no section cites another roadmap as a supplier | — | — | the overview names TightBindingAlphaModel as a consumer; its open head cites this roadmap's §2.1 and §2.3 in its §4 and redeclares `stringTension` in its own namespace |


Downstream use: `latticeTotalGap` of TightBindingAlphaModel (its §4, the one named consumer), 2 clauses: `stringTension β` → `stringTension` (Conventions, 2.1); "log-ratio of the two eigenvalues of the transfer matrix" → 2.3 (`log_cosh_div_sinh_eq_stringTension`).

Downstream use: uniform area law for the rectangular loop in the box (2.4), 5 clauses: Wilson expectation → `wilsonExpect`; degree bound → 2.4 first bullet; minimal area → 2.4 second bullet; abstract bound → `wilsonExpect_le_of_minArea`; the box complex and the rectangle → no definition (C05; all readings tried agree).
- Source locators checked against the text: 0 (the README gives none; both cited papers unreadable); every sampled target (1.1, 1.2, 2.1, 2.2, 2.3, 2.4) verified by derivation instead.
- Library declarations opened at the pin: `Matrix.IsHermitian.eigenvalues`, `eigenvectorBasis`, `spectral_theorem` (`Mathlib/Analysis/Matrix/Spectrum.lean`, stated for `Fintype n`, `RCLike 𝕜`); pinned Tau Ceti and Mathlib searched for the Layer 1 bounds, the string tension and the Wilson expectation: no match.
- Cross-roadmap citations resolved: 1 (the consumer sentence, at the open head of TightBindingAlphaModel); dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`.
- Automatic checks: all passed; `Suggested.lean` elaborates with `sorry` as the only warning (12 warnings, one per theorem); no `set_option`, no sorried data.
- Elaborated types of all 23 declarations compared with the README: the six flagged binders are unused `DecidableEq`/`Fintype` instances on definitions, no hypothesis is lost; nothing changed.
- One-tactic probe: `simp` alone closes none of the six declarations of C04; the first closes with `fin_cases` and `ring` added. A scratch statement of 1.1 over `Fintype n`, `RCLike 𝕜` elaborates (C03).

Overlap check: read TightBindingAlphaModel (the only roadmap in the three lists); it shares `stringTension`, owned here and cited there with a local redeclaration in its own namespace. Roadmaps on main searched by object (transfer matrix, lattice gauge, cluster expansion): nothing shared.

Source independence: 0 passages compared with 0 sources (neither cited text could be read); the README has 0 source locators, so no source has a largest share; contents not compared. Wegner1971 and OsterwalderSeiler1978 unread.

Research link: the strong-coupling area law for lattice gauge fields (Osterwalder–Seiler 1978) and the Z₂ gauge model (Wegner 1971), of which 2.1–2.4 are the finite Z₂ case; rests on the README's own description of its sources, not on a text read.

## Not verifiable

- Wegner (1971), DOI 10.1063/1.1665530: the publisher's page refused the request; no legal copy found. Cited for the model only, without a locator.
- Osterwalder–Seiler (1978), DOI 10.1016/0003-4916(78)90039-8: paywalled publisher. Cited for the model only, without a locator.
- The description's sentence that a Tau Ceti pull request implements Layer 1: the pinned Tau Ceti contains no such declarations, and the pull request was not read.
- Ownership against open pull requests was checked through the search of all open heads, not only the listed checkouts.

## Source issues

- none

## For the human reviewers

- **Scope.** No target carries a source locator; the README says both papers are "cited for the model only" (`TauCetiRoadmap/LatticeTransferMatrixZ2Gauge/README.md` line 32). The statements are short finite computations, all rederived in this review.
- **Scope.** The only named consumer, TightBindingAlphaModel (an open pull request), describes its combined framework as "new definitions and results proposed by this roadmap" (its README, line 6).
- **Scope.** The roadmap treats the gauge group Z₂ only and real matrices indexed by `Fin n`; whether a general finite or compact gauge group belongs here is a scope decision.
- **Not tested.** Neither Wegner1971 nor OsterwalderSeiler1978 could be read, so wording and arrangement were not compared with any source.
