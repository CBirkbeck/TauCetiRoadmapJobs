# Review of CharacterSumsOverFiniteFields (pull request #7206 at 8c84dc3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `f50dae0`. Checked: the dyadic Kloosterman bound added to 7.5, each step of its proof of record, its Check, its signature (elaborated), and the description's sentence about this folder. Accepted, with no finding. The bound holds for every odd `mn` and every `k ≤ 14`, and its constant `2√2` is sharp. The proof is correct for both parities of `k`, and every Check value agrees with the computation. There are three small corrections and no format notes: the bound needs a locator (Dąbrowski–Fisher 1997 states it), the *Needs:* line of 7.5 is missing 7.3, and one remark is on untouched text. Nothing is left for a human to decide.

## C01 — The dyadic bound in 7.5 has no locator, although Dąbrowski–Fisher state it with the same constant

Every other result of 7.5 carries a locator. The dyadic bound (line 1562) rests on the proof of record alone, so a reader cannot check that `2√2` is the literature's constant. The source the section already cites does not give it either. With `χ = 1`, Knightly–Li, Propositions 9.7(4) and 9.8(4) (pp. 123–124 of the arXiv version), give only `4 · 2^{k/2}` for even `k` and `6 · 2^{(k−1)/2}` for odd `k`.

R. Dąbrowski and B. Fisher, *A stationary phase formula for exponential sums over ℤ/p^mℤ and applications to GL(3)-Kloosterman sums*, Acta Arith. 80 (1997), 1–48, prove `|K(ν; 2^m)| ≤ 2√(2^{m+1}) = 2^{(m+3)/2}` for every odd `ν` and every `m ≥ 2` (§3, inequality (3.5) and the sentence after it, p. 35). It comes from their evaluation in Example 1.15, (1.13)–(1.15), pp. 15–16. Their `K(ν; 2^m)` is `S(1, ν; 2^m)`, which is `S(m, n; 2^k)` at `ν = mn`; at `k = 1` the README's bound is trivial (`S = 1`). One possible repair: add "(Dąbrowski–Fisher, inequality (3.5), p. 35, from Example 1.15)" after the statement, with an entry under References. The article is in IMPAN's open archive for Acta Arithmetica.

## C02 — The *Needs:* line of 7.5 omits 7.3, which the dyadic route uses

The route opens with `S(m, n; 2^k) = S(1, mn; 2^k)` (line 1563). That is 7.3's scaling identity `S_χ(u m, u⁻¹ n; c) = χ(u)⁻¹ S_χ(m, n; c)` at `u = m`. The route uses nothing the line lists (1.4, 5.5, 5.6, `legendreSym`), so an implementer of this bound alone is sent to sections it does not need. Add 7.3 to the line (line 1602), or give the dyadic bound its own `*Needs:* 7.3, Mathlib's ZMod.`

## C03 — Untouched text: 5.1 and Layer 5 of `Suggested.lean` predate the Kloosterman sum in the pinned Tau Ceti

At the pin, `TauCeti/NumberTheory/KloostermanSum/Basic.lean` defines `TauCeti.kloostermanSum`, the sum over `Rˣ` of `χ(x) ψ(a x + b x⁻¹)` on any finite commutative ring. The same file proves these 5.1 identities:

- the symmetry `TauCeti.kloostermanSum_inv_comm`;
- the scaling `TauCeti.kloostermanSum_mul_mul_inv`;
- the value at `(0, 0)`, `TauCeti.kloostermanSum_one_zero_zero`;
- the case `b = 0`, `TauCeti.kloostermanSum_zero_right`;
- the identification with the rank-two hyper-Kloosterman sum, `TauCeti.kloostermanSum_one_eq_hyperKloosterman`. The sum itself is `TauCeti.hyperKloosterman` in `TauCeti/NumberTheory/HyperKloosterman/Basic.lean`, defined as in `CongruenceSpectralGap` §4.2a.

So the module docstring's claim that the hyper-Kloosterman carrier is not at the pins is out of date. Item 5.1 would keep its statement and add an `*In Tau Ceti:*` line naming these declarations. The Layer 5 and Layer 7 statements, the new dyadic bound included, could be stated on `TauCeti.kloostermanSum` instead of the file's own `kloostermanSum`. That would let consumers use them directly: WindingQuotientsAndUniformTorsionBounds §4.4 cites Tau Ceti's sum beside this roadmap's dyadic bound. This belongs to a separate pull request, and this one need not change it.

## Previous findings

- The previous report read the head of another pull request that changes this folder. It had no finding and no small correction. Its one format note concerned §3.1a, which two other pull requests add; this pull request does not touch §3.1a. Nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result | Change |
|---|---|---|---|---|
| 7.5 dyadic bound `\|S(m,n;2^k)\| ≤ 2^{(k+3)/2}`, `mn` odd | `k = 1…14`, every odd `a = mn` mod `2^k` | max `\|S\|/2^{k/2}`: 0.7071, 1, 1.4142, 1.4142, 2.6131, 2.7741, 2.8148, 2.8250, 2.8276, 2.8282, 2.82837, 2.82841, 2.82842, 2.82843 / `2√2 = 2.828427` | holds, constant sharp | none |
| same, hypothesis `mn` odd | `m = n = 0`, `k = 6` | `S(0,0;64) = φ(64) = 32` / bound `2^{4.5} = 22.63` | hypothesis needed | none |
| same, hypothesis `1 ≤ k` | `k = 0`, `ZMod 1` | `S = 1` (one unit, `ψ` trivial) / `2√2 = 2.83` | holds without it; harmless | not raised |
| proof, `k` odd: `2^{h−1}(m + nū²) ≡ 2^h (mod 2^{h+1})` | `mu² ≡ n (mod 2^h)`, `h ≥ 3` | `nū² ≡ m (mod 4)`, so `m + nū² ≡ 2 (mod 4)` / `2^{h−1} · 2 = 2^h` | holds; exactly one of `u`, `u + 2^{h−1}` counts | none |
| proof, `k` odd: `v`-sum | `e(v²nū/2) = (−1)^v`, `k − h = h + 1` | `Σ_v e(v(A + 2^h)/2^{h+1})` = `2^{h+1}` iff `A ≡ 2^h` / text same | holds; `\|S\| ≤ 2^{h+2} = 2^{(k+3)/2}` | none |
| proof, `k` even: `v`-sum | split `v = 2w, 2w+1`, `k − h = h + 2` | `(1 ± i^{nū}) · 2^{h+1}`, `\|1 ± i\| = √2` / `2^{h+3/2}`; two classes mod `2^h` | holds; `2^{h+5/2} = 2^{(k+3)/2}` | none |
| proof, `3h ≥ k` | `h = k/2 − 1` (even), `(k−1)/2` (odd) | `k ≥ 6` resp. `k ≥ 3` / text assumes `k ≥ 6` | holds; `ū(1+2^hv)^{-1}` truncates at `2^{2h}` | none |
| Check values | `S(1,3;8)`, `S(1,1;16)`, `S(1,13;32)`, `S(1,769;2048)` | README −4, 5.6569, −14.7821, −127.9976 / computed −4.0000, 5.6569, −14.7821, −127.9976 | agree | none |
| Check: odd-prime constant fails first at `k = 5` | `k = 3, 4, 5` | max ratio 1.4142, 1.4142, 2.6131 / constant 2 | first failure `k = 5` | none |
| Check: maxima at `k = 8, 14` | all odd `mn` | README 2.8250, 2.82843 / computed 2.825020, 2.828426 | agree | none |
| Lean `norm_kloostermanSum_zmod_twoPow_le` | `k = 3`; binders | `2·√2·√8 = 8` / README `2^{3} = 8`; `1 ≤ k`, `Odd (m*n)` as README | same generality | none |
| Dąbrowski–Fisher (3.5) at `p = 2` | `K(ν;2^m) = S(1,ν;2^m)` | `2√(2^{m+1}) = 2^{(m+3)/2}` for `m ≥ 2` / README `2^{(k+3)/2}`, `k ≥ 1` | same bound | C01 |
| 7.6 (affected): factor `(k+1)2^{k/2}` at `p = 2`, `k ≥ 2` | `k = 2` | `2√2 = 2.83 ≤ 3` / `k = 1` handled by 5.5–5.6 | consistent | none |
| Description: "Parent's constants `8` and `8√2`" | consumer §4.4 | `c₂ = 2√2`, `C′ = 4c₂ = 8√2` / description `8√2` | agrees | none |

No changed section cites another roadmap, so there is no table of supplier citations.

Downstream use: WindingQuotientsAndUniformTorsionBounds §4.4's term `|S(a′, −b′; 2^{n−i})| ≤ 2√2 · 2^{(n−i)/2}`, `a′b′` odd, `n − i ≥ 2`. It has 4 clauses: the modulus `2^{n−i}` → Mathlib `ZMod`; the sum → 5.1's `kloostermanSum` (equal to `TauCeti.kloostermanSum` by unfolding, C03); `a′b′` odd → `hmn` (by lifting `a′, b′` to `ℤ`); the bound → 7.5.

- **Source locators:** Dąbrowski–Fisher, Example 1.15 ((1.13)–(1.15), pp. 15–16) and (3.5), p. 35; Knightly–Li, Propositions 9.7–9.8 and the `p = 2` part of the proof of Theorem 9.3 (arXiv:1202.0189v1, pp. 123–127). Seeded sample: none of the 15 targets lies in the changed or affected text.
- **Library declarations opened at the pin** (Tau Ceti `f98bd9c3`): `TauCeti.kloostermanSum`, `kloostermanSum_def`, `kloostermanSum_mul_mul_inv`, `kloostermanSum_inv_comm`, `kloostermanSum_one_zero_zero` and `kloostermanSum_one_eq_hyperKloosterman` (`TauCeti/NumberTheory/KloostermanSum/Basic.lean`); `TauCeti.hyperKloosterman` (`TauCeti/NumberTheory/HyperKloosterman/Basic.lean`). Tau Ceti has no Kloosterman bound modulo `2^k` or `p^k` (its characteristic-two bound is over `𝔽_{2^n}`), and Mathlib has no Kloosterman sum.
- **Cross-roadmap citations:** the change adds none. MaassForms and WindingQuotientsAndUniformTorsionBounds §4.4 cite this roadmap for Kloosterman sums modulo `c` and for §7.5, consistently with the head.
- **Dependency check:** `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Elaboration of `Suggested.lean`:** exit 0, 36 warnings, all `declaration uses sorry`. The elaborated type of the new theorem matches the README's statement. A one-tactic probe (`simp`, `rfl`, `positivity`, `norm_num`) does not close it.
- **Automatic checks:** all passed. The one note (a bare `import Mathlib`) is not a remark.
- **Outside the folder:** the pull request changes only WindingQuotientsAndUniformTorsionBounds, its own folder.
- **The pull request's text:** the description's sentence on this folder (§7.5 gains the dyadic bound, with a stationary-phase proof, a numeric Check and a signature, and it gives the §4.4 estimate with constants `8` and `8√2`) agrees with the head. The title names the new roadmap, and the description states the revision of this folder.

Overlap check: read HypergeometricMotives, QuadraticCharactersAndReduction, PaleyGraphsAndCharacterSums and KloostermanMomentsAndPotentialAutomorphy (scope), and MaassForms and PositivityOfDirichletSeriesWithKernels (their Kloosterman lines). Nothing is shared: MaassForms leaves Kloosterman sums modulo `c` to this roadmap, and no roadmap, open or on main, states a bound modulo `2^k`. The open pull requests that change this folder (#3027, #5417, #5447) merge cleanly with this one in it.

Source independence: changed passages only. Five passages were compared (the statement, the two parity cases of the proof of record, the dyadic Check, the Lean docstring) against 2 sources: Dąbrowski–Fisher, Example 1.15 and §3, and Knightly–Li, Propositions 9.7–9.8. No wording is shared; the README's substitution `d = u(1 + 2^h v)` with `3h ≥ k` follows neither source's route. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layer 7's prime-power bounds are the local factors of the Weil bound for composite moduli (Weil 1948; Iwaniec–Kowalski Corollary 11.12) and of Knightly–Li's (2013) twisted bounds. The new dyadic bound gives the constant `8√2` in Parent's (1999) lemma on inverses in intervals, which WindingQuotientsAndUniformTorsionBounds §4.4 uses. This rests on the README's References, the consumer's README and Dąbrowski–Fisher (3.5), which I read.

Scope: mainstream mathematics — the new target, the dyadic bound, is inequality (3.5) of Dąbrowski–Fisher, Acta Arithmetica 80 (1997); the venue was read in the article's header on IMPAN's archive. The headline bounds rest on Weil, PNAS 34 (1948), and Knightly–Li, Mem. AMS 224 (2013), as the README gives them. No cited author is the pull request's author.

## Not verifiable

- Iwaniec–Kowalski, Ch. 12 §12.3, (12.39), the locator next to the change: the book is published by the AMS behind a paywall and was not opened. The change does not rely on it.
- Parent 1999, Lemme 5.3, which the consumer cites for the constants `8` and `8√2`: not cached. It belongs to the review of the other folder.

## Source issues

- **Error** in Dąbrowski–Fisher (Acta Arith. 80, 1997) at Example 1.15, (1.14) and the remark after (1.15), p. 16: the source says (1.14) holds for `m = 4` when `a ≡ 3 (mod 4)` and nonzero `|K|` is `2^{m−1}` for `m ≤ 4`; it should be `a ≡ 1 (mod 4)` at `m = 4` (`K(1; ℤ/16) = 4√2`, `K(7; ℤ/16) = 0`), with `|K| = 2^{5/2}` there; affects nothing.
- **Misprint** in Dąbrowski–Fisher (Acta Arith. 80, 1997) at Example 1.15, (1.15), p. 16: the source says the cosine's argument is divided by `2^{m−1}`; it should be `2^m` (`K(9; ℤ/128) = 32 cos(5π/32) = 28.22`, not `32 cos(5π/16) = 17.78`); affects nothing.
- **Error** in Knightly–Li (arXiv:1202.0189v1) at Proposition 9.7(4), p. 124: the source says `|S_χ(a, b; 2^{2α})| ≤ 2 min(α − 1, 2) 2^α` when the conductor exponent is at most `2α − 2`; at `α = 1` this gives `0`, but `S(1, 1; 4) = −2`, so it should assume `α ≥ 2`; affects nothing (the proof of Theorem 9.3 treats `α = 1` apart, p. 127).

## For the human reviewers

- none
