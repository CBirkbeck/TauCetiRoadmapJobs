# Review of TightBindingCoherenceConstant (pull request #5259 at 0e303af)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the roadmap says it proves the gap between the two largest eigenvalues of the path `P_N`, but no target connects `chainSpectralGap` to the spectrum of the path, although that statement can be written against Tau Ceti now. Every stated value, inequality and limit was recomputed and is true, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and two format notes, none blocking. Two questions are left for the human reviewers: the scope (the only source for the constant is a 2026 formalisation) and the Apache-2.0 reuse.

## R01 (P2) — No target says that `chainSpectralGap N` is the gap between the two largest eigenvalues of `P_N`, which is what the summary says Layer 2 proves

The summary says the second layer "proves the spectral gap `2 cos(π / (N + 1)) − 2 cos(2π / (N + 1)) > 0` between the two largest eigenvalues of the path `P_N`", and §2.1 (line 44) opens with the same reading. The targets of §2.1 are `0 < chainSpectralGap N` and `chainSpectralGap 4 = 1`, and `chainSpectralGap` is a closed form in `N` alone: the first is `cos(π/(N+1)) > cos(2π/(N+1))`, one application of `Real.cos_lt_cos_of_nonneg_of_le_pi`, and neither mentions `pathGraph`. So the `*Needs:*` line of §2.1 and the contract under "From GraphSpectra" name `SimpleGraph.adjSpectrum_pathGraph` and `SimpleGraph.largestEigenvalue_pathGraph_four`, yet no stated target uses either; a consumer who wants "the gap of the open chain is positive" (as `TightBindingAlphaModel` §4.2 does) gets a trigonometric inequality and must prove the eigenvalue reading itself. Nobody else owns it: `GraphSpectra` states the whole spectrum of the path, and the library has `largestEigenvalue_pathGraph` but no second eigenvalue.

The reading is true for `2 ≤ N` (the multiset `2 cos(π j / (N+1))`, `j = 1, …, N`, is strictly decreasing in `j`) and is statable at the pins. This elaborates against `TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum`:

```lean
theorem chainSpectralGap_eq {N : ℕ} (hN : 2 ≤ N) :
    ∃ l₁ l₂ : ℝ, l₁ ∈ (pathGraph N).adjSpectrum ∧ l₂ ∈ (pathGraph N).adjSpectrum.erase l₁ ∧
      (∀ μ ∈ (pathGraph N).adjSpectrum, μ ≤ l₁) ∧
      (∀ μ ∈ (pathGraph N).adjSpectrum.erase l₁, μ ≤ l₂) ∧ l₁ - l₂ = chainSpectralGap N := by
  sorry
```

The smallest change: add this (in whatever form you prefer) as a target of §2.1 with `*Needs:*` `SimpleGraph.adjSpectrum_pathGraph`, and state it in `Suggested.lean` with the import of that Tau Ceti module. The hypothesis `2 ≤ N` of `chainSpectralGap_pos` then has a purpose; as it stands the inequality also holds at `N = 1` (value `2`, as your Check says).

## C01 — `TightBindingAlphaModel` §5.3 does not state the ratio `⟨J⟩² / (4 Var H · Var X) = 1 / C_N(d)²` that §2.4 attributes to it

§2.4 (line 65) ends "That identification is `TightBindingAlphaModel` §5.3". At that roadmap's open head, §5.3 states `|⟨ψ|J|ψ⟩| = maxCurrent t a d` and `Var H · Var X = C_N(d)² (a t cos θ_d)²` for the maximal-current state, and never names the Mandelstam–Tamm or Cramér–Rao ratio. The ratio follows from the two (with `maxCurrent = 2 |a t| cos θ_d`: `4 a² t² cos² θ / (4 C² a² t² cos² θ) = 1 / C²`), so the sentence would be right as "it follows from the two identities of `TightBindingAlphaModel` §5.3 for the maximal-current state", with `2 ≤ d` beside "nonzero hopping".

## C02 — The source line of §1.1 cites a lemma about the operator-defined ratio and omits the lemma that gives the closed form

`uncertaintyRatio_eq_one_iff` (physlib, `MaxCurrentState/UncertaintyRatio.lean`) is about `√(Var H · Var X) / |a t cos θ|` of a chain with `t ≠ 0`, `2 ≤ N`; it says nothing of the closed form this roadmap defines. The link is `uncertaintyRatio_sq_eq` in `MaxCurrentState/Variances.lean` (same hypotheses), whose right-hand side is exactly `coherenceConstantSq`; that file is cited nowhere in the README. Add it to the source lines of §1.1 and to the references. The value `(99 − 42√5) / 5` at `d = 4` is in none of the cited files; it is correct (`cos²(π/5) = (3 + √5)/8`, `sin²(π/5) = (5 − √5)/8`), so say that it is computed from `Real.cos_pi_div_five`.

## C03 — The description says `C_N(d)²` tends to `√(π² / 3 − 2)`

In the description's first sentence the list in parentheses is about `C_N(d)²`, and ends "tending to `√(π² / 3 − 2)`". The square tends to `π² / 3 − 2 ≈ 1.2899`; it is `C_N(d)` that tends to the square root (§1.3). Write "with `C_N(d)` tending to `√(π² / 3 − 2)`".

## N01 — The physlib citations name files of a moving branch

The five physlib files are cited by path with no commit or tag. They exist on the default branch today (commit `7e0bd142f6`, 2026-12-10); a path under `PhyslibAlpha/` can move. Give the commit once in the references.

## N02 — The subscript in `C_N(d)` is never explained

`N` is the number of vertices of the path in Layer 2, while the argument of `C_N` is `d`; the `N` of `C_N(d)` is a label, not a parameter. One clause in the Conventions would say so. The source calls the quantity the uncertainty ratio `C`; "coherence constant", "mass constant", "geometric gap" and "unified lattice gap" are this roadmap's names and are each defined by a formula, which suffices.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Convention: junk values of `coherenceConstantSq` | `d = 0`, `d = 1` | `d=0`: `θ=π`, `2·(−1)/(1·1)·(0−1) = 2`; `d=1`: `d−1 = 0` and `cos(π/2)=0`, value `0` | as the README says | none |
| 1.1 `coherenceConstantSq_two`, `_three` | `d = 2, 3` | `d=2`: `(8/3)·(3/8) = 1`; `d=3`: `2·(1/2) = 1` | true | none |
| 1.1 `coherenceConstantSq_four_eq` | `d = 4` | `48/(5(3+√5)) · (29−9√5)/16 = (99−42√5)/5 = 1.0170290`; numeric closed form `1.0170290` | true | C02 (source) |
| 1.1 `coherenceConstantSq_eq_one_iff` | `d = 0,1` (excluded), `2…3000` | `d=0`: 2, `d=1`: 0, neither equals 1; `d=2,3`: 1; `d≥4`: all `≥ 1.01703` | true both directions | none |
| 1.1 Check `d = 5` | `θ = π/6` | `(16/9)·(7/12) = 28/27 = 1.037037` | true | none |
| 1.2 `geometricGap_four_pos` | `d = 4` | `√1.0170290 − 1 = 0.00848 > 0` | true | none |
| 1.2 `coherenceConstantSq_strictMonoOn` | `d = 2…3000`; `d=2→3` | `1, 1, 1.01703, 1.03704, 1.05622, 1.07359, …` increasing from `d=3`; `C²(2)=C²(3)` so the set cannot start at 2 | true; source proves `n = d+1 ≥ 5`, step `3→4` by values | none |
| 1.2 `one_lt_coherenceConstantSq_lt` | `d = 4…200000` | min `1.01703 > 1`; max `1.2898552 < π²/3−2 = 1.2898681` | true | none |
| 1.3 `tendsto_coherenceConstant` | `d → ∞` | `2(d−1)/(d+1) → 2`, `((d+1)²+2)/6·sin²θ − 1 → π²/6 − 1`; product `π²/3 − 2`; `C²(2·10⁵) = 1.2898552` | true | none |
| 1.3 `deltaInf_pos`; "no `d` attains the limit" | all `d` incl. 0–3 | `√1.2898681 − 1 = 0.13572`; values `2, 0, 1, 1` at `d = 0…3`, none equals `1.2899` | true | none |
| 2.1 `chainSpectralGap_pos` | `N = 0,1,2,3,4,5` | `−4, 2, 2, 1.41421, 1, 0.73205`; positive iff `N ≥ 1` | true for `2 ≤ N`; no path in the statement | R01 |
| 2.1 `chainSpectralGap_four` | `N = 4` | `2cos(π/5) = φ = 1.61803`, `2cos(2π/5) = φ−1`; difference 1 | true | none |
| 2.2 `massConstantSq_*` | `d = 2,3,4`, `d ≥ 4` | `0, 0, (94−42√5)/5 = 0.017029`; limit `π²/3−3 = 0.28987` | true | none |
| 2.3 `latticeUnifiedGap_pos`, `_four_four` | `(N,d) = (4,4)`, `(2,4)`, `(0,4)` | `min(1, 0.01703) = 0.01703`; `min(2, 0.01703)`; `N=0`: `min(−4, ·) < 0`, excluded by `2 ≤ N` | true | none |
| 2.4 `mandelstamTammRatio_*` | `d = 2,3,4`; `d = 1` | `1, 1, 0.98326 < 1`; `d=1`: `1/0 = 0` | true | none |
| 2.4 `one_sub_mandelstamTammRatio` | `d = 1` (hypothesis fails), `d = 4` | `d=1`: left `1 − 0 = 1`, right `(−1)/0 = 0`: hypothesis needed; `d=4`: both `0.016744` | true; closes by unfolding and `field_simp`, marked as a sanity check by the author | none |
| 2.4 the ratio reading | maximal-current state per `TightBindingAlphaModel` §5.3 | `(2 a t cos θ)² / (4 C² (a t cos θ)²) = 1/C²` | true; pointer imprecise | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GraphSpectra (Tau Ceti `SimpleGraph.adjSpectrum_pathGraph`) | yes, `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` | yes: spectrum `2cos(π(j+1)/(n+1))`, `j < n` | no target of 2.1 uses it (R01) |
| 2.1 | GraphSpectra (Tau Ceti `SimpleGraph.largestEigenvalue_pathGraph_four`) | yes, same file | yes: equals `Real.goldenRatio` | used only for the prose reading |
| 2.4, Scope | TightBindingAlphaModel §5.3, Layer 5 (consumer pointer, open head) | yes | the two identities, not the ratio | C01 |
| Scope | OpenTightBindingChain (consumer pointer, open head) | yes | owns the chain operators; none of this roadmap's objects | — |

- Downstream use: "for `d ≥ 4`, `1 < C_N(d)² < π²/3 − 2`, with equality `C_N(d)² = 1` exactly at `d = 2, 3`", 3 clauses: the closed form → Conventions/`coherenceConstantSq`; `2 ≤ d`/`4 ≤ d` → explicit binders; bound → §1.2.
- Downstream use: "the gap between the two largest eigenvalues of `P_N` is positive for `N ≥ 2`", 3 clauses: spectrum of `P_N` → Tau Ceti `adjSpectrum_pathGraph`; positivity of the closed form → §2.1; closed form = λ₁ − λ₂ → no provider (R01; the statement written in R01 elaborates at the pins).
- Source locators checked against the text: 9 physlib declarations in 5 files (`uncertaintyRatio_eq_one_iff`, `one_lt_uncertaintyRatio`, `uncertaintyRatioSqForm_strictMonoOn` on `Ici 5`, `uncertaintyRatio_lt_sqrt_pi_sq_div_three_sub_two`, `tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two`, `mandelstamTammRatio_maxCurrentState`, `mandelstam_tamm`, `cramer_rao`), plus `uncertaintyRatio_sq_eq` (closed form identical to the README's).
- Library declarations opened at the pin: 8 Mathlib (`Real.cos_pi_div_three`, `_four`, `_five`, `Real.pi_gt_d2`, `Real.pi_gt_three`, `Real.sin_gt_sub_cube`, `Real.continuous_sinc`, `Real.cos_lt_cos_of_nonneg_of_le_pi`), 3 Tau Ceti (`adjSpectrum_pathGraph`, `largestEigenvalue_pathGraph`, `largestEigenvalue_pathGraph_four`). No object of this roadmap exists in the pinned Tau Ceti or Mathlib.
- Elaboration: `Suggested.lean` elaborates, 22 `sorry` warnings and nothing else; no `set_option`, no sorried data, no section variables (all binders explicit, signatures agree with the README).
- One-tactic probe on a copy: only `one_sub_mandelstamTammRatio` closes; 11 further theorems are immediate from other targets and already carry "sanity check of the definitions" in their docstrings.
- Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Overlap check: read TightBindingAlphaModel, OpenTightBindingChain, StaggeredMassBipartiteLattices; `theta`, `coherenceConstantSq`, `chainSpectralGap` and the mass constant are owned here, and TightBindingAlphaModel says so and repeats them in its own namespace only to elaborate; nothing else shared.
- Source independence: 7 passages compared with 1 source (physlib, 6 files), none shared beyond the closed formula itself; largest share physlib, 4 of 5 source lines; contents compared with the physlib directory (`Variances`, `UncertaintyRatio`, `LongChainLimit`, `LongChainMonotonicity`, `MandelstamTamm`): independent (the README puts monotonicity before the limit and Layer 2 §§2.1–2.3 has no counterpart). Brouwer–Haemers could not be read.
- Research link: none found in refereed literature. The constant is the uncertainty ratio of the maximal-current state of the open tight-binding chain as formalised in physlib (Nava-Hernandez, 2026); the path spectrum is Brouwer–Haemers (2012) §1.4.4. Rests on the README's sources and the physlib files read.

## Not verifiable

- Brouwer–Haemers, *Spectra of Graphs*, §1.4.4, p. 9: the DOI is paywalled and no legal copy was obtained; the fact cited (the spectrum of the path) is the Tau Ceti theorem `SimpleGraph.adjSpectrum_pathGraph`, which was opened, and `GraphSpectra` on main cites the same book for §§1.1–1.4, pp. 1–13.
- The description's sentence that two Tau Ceti pull requests implement Layers 1–2: the pinned Tau Ceti has none of these declarations, and unmerged work was not read.

Automatic checks set aside as false positives: the README's backticked `mandelstamTammRatio_maxCurrentState` was read as a declaration this roadmap claims, because it begins with the roadmap's own `mandelstamTammRatio`; it is a physlib lemma, cited as a source in §2.4 and the references, and it exists there.

## Source issues

- none

## For the human reviewers

- **Scope.** The only sources for the constant are six files of physlib's `PhyslibAlpha/` by one author (2026); no refereed text stating the results on `C_N(d)` was found. Its named consumer is the open roadmap `TightBindingAlphaModel`, by the same author.
- **Licence.** `Suggested.lean` follows physlib (Apache-2.0) lemma for lemma with other names; `coherenceConstantSq` has the same right-hand side as `uncertaintyRatio_sq_eq` (`MaxCurrentState/Variances.lean`), and `mandelstamTammRatio` shares its name with `Current/MandelstamTamm.lean`.
- **Not tested.** Brouwer–Haemers §1.4.4 was not read (paywalled); it carries one of the five source lines, so the wording and arrangement checks ran against physlib only.
