# Review of GowersInverseTheorem (pull request #3273 at 85655ad)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new defect. The Taylor-coefficient bound of 5.2 now assumes `N ≥ 2s`; the `U^3` case of 8.3 has its own route, located in Green–Tao's `U^3` paper and Leng's Theorem 8, both read at their locators; and the rounding in 3.3 now counts `9^d` residues after replacing each `ε_j` by the reciprocal of an integer. There is one small correction (the description) and one format note, neither blocking. The provenance of the Lean development and the arrangement of Layers 4–8 remain for the human reviewers.

## C01 — The description's list of what is derived here omits the two-variable small-scale case of 7.3

The description says "Derived here, not taken from a source: the transfer arguments of Layer 0, the small-`N` lemma, the explicit converse exponent, and the route sketches in 1.2 and 1.5." This head adds a further derivation of its own: in 7.3 (lines 620–631) the case `N ≤ exp(C L^C)` of LSS, Theorem 6.4 is proved by a bilinear interpolation on `(ℝ/ℤ)²` embedded as a multidegree `(1, s − 1)` nilcharacter, where LSS say only that small `N` is handled by Fourier analysis (LSS line 3219). A reader checking the roadmap against the sources should be told. Add to that sentence: "and the case of small `N` in 7.3 (a two-variable interpolation)".

## N01 — The `s = 2` route of 8.3 uses regular Bohr sets, which its *Needs* line does not list

The route follows Green–Tao to their Theorem 2.7 (i), which is stated for a regular Bohr set, and their Lemma 9.4, whose proof passes to regular Bohr sets at each narrowing. AlmostPeriodicityAndBohrSets 6.1 owns regularity (Bourgain's theorem and its standard consequences); the *Needs* line of 8.3 (lines 696–697) and the contract "From TauCetiRoadmap.AlmostPeriodicityAndBohrSets" list 3.4, 5.4–5.5 and 7.1–7.2 only. Adding 6.1 to both would point an implementer at the owner.

## Previous findings

- R01 — repaired: 5.2 reads "and `N ≥ 2s`, a polynomial sequence `ε` with `d(1, ε(n)) ≤ M` … `≤ M^{C d^C} N^{−i}`", gives the counterexample `t · binom(n, i)`, and the spacing is `⌊N/(2i)⌋ ≥ 1`.
- R02 — repaired: 8.2 begins "Let `s ≥ 3`"; 8.3 gives `s = 2` its own route through Green–Tao's `U^3` paper (Propositions 5.4, 9.3, Lemma 9.4, Theorems 2.7 (i), 10.9, 12.8) with Sanders' lemma, located in Leng, Theorem 8.
- R03 — repaired: the route of 3.3 replaces `ε_j` by `ε'_j = 1/⌈1/ε_j⌉`, so that `ℤ ⊆ ε'_j ℤ`, and counts "at most `9^d` values" modulo `ℤ^d`.
- C01 — repaired: 1.5 reads "equivalent up to nilsequences of degree `k − 1`" and "of degree `|s| − 1`", with LSS's phrase explained.
- N01 — repaired: the number of terms in 1.2 is `R`.
- N02 — repaired: `e(d n² [e n])` is located in LSS, §4.3.
- Question on 7.3 (small `N`) — answered: the two-variable interpolation is written out; recomputed below.
- Question on 3.1 (the frequency `0`) — answered: `0` is removed from `S` first, and Green–Tao's Corollary 10.5 gives the linear independence (read at its locator).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 5.2 with `N ≥ 2s` | `i ≤ s`, `m = ⌊N/(2i)⌋`; `ε = t·binom(n, i)`, `N ≤ i` | `m ≥ 1`, `m ≥ N/(4i)`, sample points `≤ i·m ≤ N/2 < N`; counterexample: values `0` on `[N]`, `Taylor_i = t` | holds; counterexample excluded | none |
| 5.2, consumers' range | `M ≥ 2`, `d ≥ 1` (Convention 3) | `(MD/ρ)^{C d^C} ≥ 2^C ≥ 2s` once `C ≥ log₂(2s)` | holds | none |
| 3.3 route | `ε_j < 1/2`; `d = 1`, `ε = 0.07` | `⌈1/ε⌉ ≥ 3`, `ε' ≥ ε/(1+ε) ≥ ε/2`; rounding error `4·ε'/2`, plus `2ε'`: within `4ε'` of `ℤ`; residues `kε'`, `|k| ≤ 4`: `9`; `ε' = 1/15`, 9 classes vs 15 before | holds | none |
| 3.3, `ε_j ≥ 1/2` | any `x` | `‖x‖_{ℝ/ℤ} ≤ 1/2 ≤ ε_j`: no condition; conclusion `≤ Cε_j` trivial | holds | none |
| 3.1, frequency `0` | `S ∋ 0`, `S' = S ∖ {0}` | `‖0·n/N'‖ = 0`: `B(S, ρ) = B(S', ρ)`; `x^{−2x}` decreasing: `|S'|^{−2|S'|} ≥ |S|^{−2|S|}`; GT Corollary 10.5: `B(S, d^{−2d}ρ) ⊆ P ⊆ B(S, ρ)`, independent phase vectors | holds | none |
| 7.3, small `N` | `h ∈ H`, 1-bounded `f` | `𝔼|Δ_h f| ≥ c(cδ²)^{2^s} = cδ^{2^{s+1}}`; `|F| ≤ 1`, slope `≤ 2/(1/(2N)) = 4N`; first coordinate `|Δ_h f|²/2`, mean `≥ (𝔼|Δ_h f|)²/2 ≥ cδ^{2^{s+2}}`; `G_{(1, s−1)}` trivial | holds | C01 |
| 7.3, symmetry of `H` | `h ↦ −h` | `Δ_{−h} f(n) = conj Δ_h f(n − h)`; supports `Q_h + h ⊆ [N]`: same cube sums, equal norms | holds | none |
| 8.2 | LSS line 3247; GTZ §7 | LSS: "`s ≥ 3` precisely here", degree `s − 3`; README: "Let `s ≥ 3`" | matches | none |
| 8.3, `s = 2` | Leng Theorem 8; GT Theorem 12.8; `N = 1` | Leng: complexity `exp(O(log^C(1/δ)))`, dimension `O(log^C(1/δ))`; prime in `[4, 8]`: `5, 7`, odd; shift `h` and range `(−N/2, N/2)` give two intervals | matches | N01 |
| 8.3, `s = 2`, Bogolyubov steps | density `α = exp(−C L^C)` in AlmostPeriodicityAndBohrSets 5.5 | rank `≤ C log(e/α)⁴ = C L^{4C}`, width `≥ exp(−C L^C)`; `2A − 2A ⊆ B(S, 4ρ₂)`, intersect with `B₂` | holds | none |
| 8.3 and 8.4 (Lean, unchanged) | `s = 1, 2, ≥ 3` | each `s` now has a located route: Fourier; Green–Tao with Sanders; 7.3 with 8.1–8.2 | holds | none |
| 1.5 | LSS Lemmas C.4, C.5 | error degree `k − 1`, `|s| − 1` on both sides | matches | none |

The rows of the previous review, of `ab46108`, stand for every statement not listed here.

- Source locators read at the text this round: 11 in Green–Tao's `U^3` paper (arXiv v4: Theorem 2.7, Proposition 5.4, Lemmas 6.3, 8.8, 9.4, Propositions 9.3, 10.8, Corollary 10.5, Theorems 10.9, 12.8, Lemma 12.9), 1 in Leng arXiv:2212.09635v3 (Theorem 8), 6 in LSS (lines 1557, 1646, 3218, 3247, 3720, §4.3).
- Cross-roadmap citations resolved: AlmostPeriodicityAndBohrSets 3.4, 5.4, 5.5, 6.1, 7.1, 7.2 at its open head.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/GowersInverseTheorem/Suggested.lean` at the pins: passes, nine `sorry` warnings, all theorems. The file is unchanged since `ab46108`, so the comparison of elaborated types and the one-tactic probe of the previous review stand.
- No change outside the roadmap folder; the change since `ab46108` is to `README.md` only (93 insertions, 38 deletions).
- Overlap check: read NilmanifoldsAndNilsequences, GowersUniformityNorms, NilsequenceEquidistribution; nothing shared. The new `s = 2` route consumes AlmostPeriodicityAndBohrSets 5.5 and states no Bohr-set result of its own.

Source independence: changed passages only; 7 passages compared with 3 sources (LSS, Green–Tao's `U^3` paper, Leng), none shared beyond formulas and theorem names; largest share LSS, 55 of 74 locators in the previous count, to which this change adds 11 of Green–Tao; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: 8.3 is the inverse theorem of Leng, Sah and Sawhney (2024), quantifying Green, Tao and Ziegler (2012); it is the input to Leng–Sah–Sawhney's bound for sets without `k`-term progressions (LSS, Theorem 1.3) and to counts of linear patterns in primes. Rests on the README's Downstream consumers and LSS §1.

## Not verifiable

- Green–Tao's `U^3` paper was read as arXiv:math/0503014v4; its numbering was not compared with the printed Proc. Edinb. Math. Soc. version that the references cite.
- Green–Tao–Ziegler, `U^4` paper, and Green–Tao, *Linear equations in primes*, §11: cited only as the sources cite them; not opened.
- Sanders 2012: input to a supplier, not to a statement here; not opened.
- openai/math at `adc7f124` (Provenance): not read, so the Lean declarations were not compared with it.

Automatic checks set aside as false positives: the report that a code-font name of the README is not declared in the Lean file, for the Freiman-invariance theorem of GowersUniformityNorms, which the README lists among that supplier's names and which shares a prefix with a definition restated here.

## Source issues

- **Gap** in LSS at Lemma 8.2, p. 35: the source says boundedness of a polynomial sequence on `[N]` bounds its `i`-th Taylor coefficient by a multiple of `N^{−i}` for every `N`; it should assume `N` at least a multiple of the degree, since the proof samples at spacing `⌊N/(2j)⌋`; affects a stated result.
- **Gap** in LSS at the proof of Lemma A.1, p. 76: the source says the rounded sums, which are near integers, take at most `11^d` values because few lattice points lie near the origin; it should first replace each `ε_j` by the reciprocal of an integer; affects the proof.
- **Misprint** in LSS at the proof of Lemma A.6, p. 76: the source says the sandwich of a Bohr set between progressions is Proposition 10.5 of Green–Tao's `U^3` paper; it should be Corollary 10.5 (numbering of arXiv v4); affects nothing.

## For the human reviewers

- **Licence.** The Provenance section of the README says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not read, so `Suggested.lean` was not compared with it.
- **Scope.** Layers 4–8 run parallel to LSS §§6–12 (two pairs of sections merged); the order is the one the proof's dependencies force. LSS is an arXiv preprint (v3, 2024); GTZ is Ann. of Math. 2012.
- **Not tested.** Green–Tao's `U^3` paper, on which 3.1 and the `s = 2` case of 8.3 rest, was read in its arXiv version (v4, 2023), not in the journal's numbering.
