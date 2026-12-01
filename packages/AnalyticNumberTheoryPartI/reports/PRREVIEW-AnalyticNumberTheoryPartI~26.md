# Review of AnalyticNumberTheoryPartI (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The new sentence and *Needs:* entry of §0.34c were checked against Tau Ceti at the pin, against SuccessiveMinima §0.1 and against Green's argument [110]; so were the untouched passages they bear on and the seeded target §0.34. `Matrix.det_gram_le_prod_norm_sq` exists at the pin with no hypotheses beyond the setting, and it is exactly the bound that fact 2 applies to the Gram matrix `G`. Accepted with no finding. There is one small correction (the Layer 0 proof-route note still lists the Hadamard inequality that §0.34c uses as a target here) and two format notes, one of them on untouched text. One licence fact is left for the human reviewers.

## C01 — The Layer 0 proof-route note, and the sentence before the new one, still list as a target here the Hadamard inequality that §0.34c now takes from Tau Ceti

After the change, an implementer of §0.34c cannot tell whether a Hadamard inequality remains to be proved for the route. Fact 2 (line 789) applies Hadamard's inequality only to `G`. The new sentence (line 792) says that for a Gram matrix, as `G` is, the inequality is already in Tau Ceti. But the sentence just before it still lists "Hadamard's inequality for positive semidefinite real matrices" among the targets here. The proof-route note (line 812) still says that the determinant method's "Hadamard inequality, resultant multiplicity bound and multiplicity estimate are targets".

The smallest fix keeps the target, since the record keeps it, and adds a clause. In line 812, "whose resultant multiplicity bound and multiplicity estimate are targets, its Hadamard step being Tau Ceti's Gram form". In §0.34c, either "the route uses only the Gram form", or, if the positive semidefinite form is meant to stay for its own sake, a note that it follows from the Gram form, since a positive semidefinite matrix is the Gram matrix of the columns of its square root (the route EigenvalueAndSingularValueInequalities §6.1 takes). The description leaves this open on purpose, and neither wording removes a target.

## N01 — The new Tau Ceti input of §0.34c is listed neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is now on the *Needs:* line of §0.34c (line 792). But the supplier contracts do not list it, and Layer 0's Dependencies (line 822) still name only "Mathlib Gram matrices, resultants, Schwartz–Zippel and the Jacobi symbol for §0.34". One clause in each would complete the record.

## N02 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski by name, and the References have no entry for the book

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27", and the References (from line 3510) have no entry for the book on this head. An open revision of this roadmap adds the entry as [117]. This is for a separate pull request.

## Previous findings

The previous review, of the other open revision of this folder at `7633b39`, had no finding and no small correction.

- Its N01 (Iwaniec–Kowalski cited by name, lines 150 and 481) is not repaired and lies in untouched text: N02 above.
- Its N02 concerned §2.42a, which that revision adds and this head does not have, so it does not apply here.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | New sentence: Tau Ceti `Matrix.det_gram_le_prod_norm_sq` gives fact 2's `det G≤∏G_ii` | §0.34c's `G` with `N=J=2`: `d=−3`, `R=2,S=1`; `d=5`, `R=2,S=1`; `d=−3`, `R=S=2` | `det G` 176, 240, 53248 against `∏G_ii` 192, 256, 208896; all positive integers | holds |
| B | Same declaration, signature at the pin (`Hadamard.lean` line 115) | `𝕜=ℝ`; empty family; dependent pair `(1,1),(1,1)` | binders `RCLike 𝕜`, inner product space, `Fintype ι`, `DecidableEq ι`, no independence; `1≤1`; `0≤4` | matches SuccessiveMinima 0.1.2 |
| C | `G` is a Mathlib `gram` of real vectors (line 786) | `d<0`: `α↦√2(Re σα, Im σα)`; `d>0`: `α↦(σ₁α,σ₂α)` | dot products `2Re(σα·conj σβ)=Tr(αβ̄)` and `σ₁(αβ)+σ₂(αβ)=Tr(αβ)`; `G_ii=‖w_i‖²` | consistent |
| D | Neighbouring claim: Mathlib has no Hadamard inequality at the pin | search of pinned Mathlib | only Hadamard products (`Matrix.PosSemidef.hadamard`, `Analysis/Matrix/Order.lean` 214) and the three-lines theorem | true |
| E | Neighbouring claim: `Matrix.det_le` loses a factor 2 | max-entry bound for `G` | `n!·x^n` gives `2RS(R+S)log(2N√q)`; Hadamard gives `RS(R+S−2)log(2N√q)`; constant tends to `4/3>1` | true |
| F | §0.34c: `(1+1/C)(2/3+1/(2C))≤3/4` for large `C` | `C=3, 12, 15, 30` | 10/9; 221/288≈0.767; 336/450≈0.747; 1271/1800≈0.706 | holds from `C=15` |
| G | [110] as described in line 792 | `green2026` lines 25–34, 43, 137–153 | `C` even, `q` large, constant `1/2+O(1/C)`; `R=X`, `S=J=⌊X/C⌋`, `N=2X^(1/2)`; bound (4.1) is the Gram form | matches |
| H | §0.34, `landau_siegel_exclusion`, against [109] Theorem 1 and Lemma 2 | `openai2026lspdf` lines 23–25, 98–104, 131, 443–475 | absolute `c>0`, `β∈(0,1)`, `q≥3`; `ℓ+δ(log X)²/ℓ=ℓ+(1−β)(log X)²`; `2/e` factor; §6 argues by contradiction | matches; effectivity from the roadmap's own threshold step |
| I | §0.34 combination (line 776) | `X=q^C`, `ℓ=log q`, `C≥8(1+A)`, `δ<1/(16AC)` | `Cℓ−B≤ℓ+Aℓ(1+C²δ)+(3/4)Cℓ+K_C`, so `(C/4−1−A−AC²δ)ℓ≤B+K_C`; left side `≥Cℓ/16` | consistent |

The rows of earlier reviews for statements this change does not touch stand.

- Change: one README line replaced (a sentence and one *Needs:* entry added in §0.34c). `Suggested.lean` is unchanged. No heading or Lean declaration is removed or added, and the 4 layers keep their ids and titles.
- Source locators checked against the text: 7 (`green2026` Theorem 1.1, (2.1) and (4.1); `openai2026lspdf` Theorem 1, Lemma 2, line 131 and §6). Of the seeded sample only §0.34 lies in changed or affected text; the other fourteen targets lie in untouched text.
- Library declarations opened: Tau Ceti `Matrix.det_gram_le_prod_norm_sq` and `Matrix.re_det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` 115 and 139, pin `2fd255d`); Mathlib `Matrix.det_le` (`Mathlib/LinearAlgebra/Matrix/AbsoluteValue.lean` 43) and `Matrix.PosSemidef.hadamard` (`Mathlib/Analysis/Matrix/Order.lean` 214), pin `1b1ccf4`.
- Cross-roadmap citations resolved: SuccessiveMinima §0.1 target 0.1.2, `hermitian_gram_hadamard`, on `main` (its README line 210): the Gram form, with no independence hypothesis. SuccessiveMinima does not cite this roadmap, so there is no cycle.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 62 warnings, all `declaration uses sorry`. Signatures were not rechecked, since the file is unchanged.
- Pull request text: the B3 row and the B3 paragraph of "Left for a human decision" describe this folder's change as the head shows it. The order against the other open revision of this folder (this pull request first) is stated. Every file changed outside this folder lies in a folder the description names as its own.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, ExplicitNumberFields, AnalyticNumberTheoryPartIII, ZeroFreeRegionsAndPrimesInShortWindows and SieveMethodsAndPrimePatterns for the changed object, Hadamard's inequality for Gram determinants; none states it. Its owner is SuccessiveMinima §0.1 (0.1.2), realised in Tau Ceti. EigenvalueAndSingularValueInequalities §6.1, RandomMatrices and LatticePackingsAndPerfectForms consume the same statement. No roadmap on `main` or in an open pull request states a second Hadamard-inequality target. Nothing shared.

Source independence: changed passages only; 1 passage (the added sentence and *Needs:* entry) compared with 2 sources (`green2026` §4, `openai2026lspdf` line 371), sharing only the name "Hadamard's inequality"; largest share `bennettsiksek2020` ([47]), 20 of 237 bracketed locators; contents not compared, since no layer is added, removed or reordered.

Research link: §0.34 is the uniform exclusion of Landau–Siegel zeros of the OpenAI preprint of 1 October 2026 [109], and §0.34c is the Gram-determinant variant of Green (2026) [110], whose archimedean step is the Hadamard inequality now cited. Downstream, SieveMethodsAndPrimePatterns and the explicit prime-counting roadmaps consume it. This rests on the README and on `openai2026lspdf` and `green2026`.

## Not verifiable

- Nothing in the changed text. Tao's exposition [111] and Davenport [112], cited by untouched parts of §0.34, were not reopened.

## Source issues

- none

## For the human reviewers

- Licence: `green2026` ([110], cited by the changed paragraph of §0.34c) is recorded in `packages/AnalyticNumberTheoryPartI/sources.toml` as an author's page. Its address, however, is the preprint host `hexagonmath.org` (2610.00311v2), which names no author and which this review could not classify.
