# Review of CharacterSumsOverFiniteFields (pull request #7206 at 8c84dc3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `f50dae0`. Checked: the dyadic Kloosterman bound added to 7.5, each step of its proof of record, its Check, its signature (elaborated) and the description's sentence about this folder. Accepted, with no finding: the bound holds for every odd `mn` and every `k ≤ 14` by direct computation, the two parity cases of the proof reproduce the sums term by term, and every Check value agrees. There are three small corrections and no format notes: the bound has no locator, the *Needs:* line of 7.5 omits 7.3, and one remark is on untouched text. Nothing is left for a human to decide.

## C01 — The dyadic bound in 7.5 has no locator, and the source the section cites gives a weaker constant

Every other result of 7.5 carries a locator; the dyadic bound (README line 1562) rests on its proof of record alone, so a reader cannot tell whether `2√2` is a constant of the literature. The source 7.5 already cites does not give it: at `χ = 1`, Knightly–Li, Proposition 9.7(4) (p. 124 of arXiv:1202.0189v1) gives `|S| ≤ 4 · 2^{k/2}` for `k = 2α`, and Proposition 9.8(4) (p. 124) gives `8 · 2^α = 4√2 · 2^{k/2}` for `k = 2α + 1` (`knightlyli2013` lines 6978 and 7012).

Add a locator to a refereed statement of the bound with the constant `2√2` after the statement, with its entry under References; or say in one clause that the constant sharpens Knightly–Li's Propositions 9.7(4) and 9.8(4) and is proved here. A candidate source is under the questions below.

## C02 — The *Needs:* line of 7.5 omits 7.3, which the dyadic route uses

The route opens with `S(m, n; 2^k) = S(1, mn; 2^k)` (line 1563). That is 7.3's scaling identity `S_χ(u m, u⁻¹ n; c) = χ(u)⁻¹ S_χ(m, n; c)` at `u = m⁻¹`, together with 7.3's dependence on `m, n` modulo `c` only. The line (line 1602) lists 1.4, 5.5, 5.6, `ZMod` and `legendreSym`, none of which the dyadic route uses, so an implementer of this bound alone is sent to sections it does not need and not to the one it does. Add 7.3 to the line, or give the dyadic bound its own `*Needs:* 7.3, Mathlib's ZMod`.

## C03 — Untouched text: 5.1 and the module docstring of `Suggested.lean` predate the Kloosterman sum of the pinned Tau Ceti

At the pin, `TauCeti/NumberTheory/KloostermanSum/Basic.lean` defines `TauCeti.kloostermanSum χ ψ a b` as the sum over `Rˣ` of `χ(x) ψ(a x + b x⁻¹)` on a finite commutative ring, and proves 5.1's symmetry (`TauCeti.kloostermanSum_inv_comm`), scaling (`TauCeti.kloostermanSum_mul_mul_inv`), value at `(0, 0)` (`TauCeti.kloostermanSum_one_zero_zero`), case `b = 0` (`TauCeti.kloostermanSum_zero_right`) and the identification with the rank-two hyper-Kloosterman sum (`TauCeti.kloostermanSum_one_eq_hyperKloosterman`; the sum is `TauCeti.hyperKloosterman` in `TauCeti/NumberTheory/HyperKloosterman/Basic.lean`). The module docstring of `Suggested.lean` still says that the hyper-Kloosterman carrier is not at the pins.

Item 5.1 would keep its statement and gain an `*In Tau Ceti:*` line naming these declarations, and the docstring's sentence would be corrected; the Layer 5 and Layer 7 statements, the new one included, could then be stated on the library's sum. This is for a separate pull request: this one did not write that text and need not change it.

## Questions for the author

- Is the dyadic bound inequality (3.5) of R. Dąbrowski and B. Fisher, *A stationary phase formula for exponential sums over ℤ/p^mℤ and applications to GL(3)-Kloosterman sums*, Acta Arith. 80 (1997), 1–48? The previous round's report reads it there, as `|K(ν; 2^m)| ≤ 2^{(m+3)/2}` for odd `ν` and `m ≥ 2`. I could not open the article this round (the journal's archive is not a host the sources service reads), so C01 names no locator.

## Previous findings

- The previous report, of this same head, had no finding. Its three small corrections (the missing locator, the *Needs:* line, the untouched 5.1) stand in the text unchanged and are C01–C03 above; none blocks.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result | Change |
|---|---|---|---|---|
| 7.5 dyadic bound `\|S(m,n;2^k)\| ≤ 2^{(k+3)/2}`, `mn` odd | `k = 1…11` all odd `a = mn`; `k = 13, 14` all `a ≡ 1 (mod 8)` | max `\|S\|/2^{k/2}`: 0.70711, 1, 1.41421, 1.41421, 2.61313, 2.77408, 2.81481, 2.82502, 2.82758, 2.82821, 2.82837; 2.828424, 2.828426 / `2√2 = 2.828427` | holds; constant sharp | none |
| same, hypothesis `mn` odd | `m = n = 0`, `k = 6` | `S(0,0;64) = 32` / bound `22.63` | hypothesis needed | none |
| same, `k = 1, 2` | `S(1,1;2)`, `S(1,1;4)` | `1`, `−2` / bounds `4`, `5.657` | holds | none |
| proof: `S(m,n;2^k) = S(1,mn;2^k)` | `(3,7;8)` vs `(1,21;8)` | `0` / `0`; scaling of 7.3 at `u = m⁻¹` | holds | C02 |
| proof: phase expansion modulo `2^k`, `3h ≥ k` | `(1,13;128)`, `(3,5;256)`, `(1,769;2048)`, `(7,9;64)`, `(1,1;512)`, `(5,3;1024)`, `(1,17;128)`, `(1,1;64)`, `(1,9;256)` | `Σ_u Σ_v` of the expanded phase: `0, 0, −127.9976, 0, 44.1306, 0, −3.1365, 12.5711, 36.3490` / direct `S`: the same nine values | holds, also at `k = 6`, `h = 2` | none |
| proof, `k` odd: `v`-sum `2^{h+1}` on two classes | `k = 11` (`h = 5`), `k = 9` (`h = 4`), `k = 7` (`h = 3`) | nonzero `v`-sums at `u = 15, 17` of modulus `64`; `u = 7, 9` of `32`; `u = 3, 5` of `16` / `2^{h+1} = 64, 32, 16`, two `u` | holds; `\|S\| ≤ 2^{h+2} = 2^{(k+3)/2}` | none |
| proof, `k` odd: `2^{h−1}(m + nū²) ≡ 2^h (mod 2^{h+1})` | `mu² ≡ n (mod 2^h)`, `h ≥ 3` | `nū² ≡ m (mod 8)`, so `m + nū² ≡ 2m ≡ 2 (mod 4)` / `2^{h−1} · 2 = 2^h` | holds | none |
| proof, `k` even: `v`-sum `2^{h+3/2}` on two classes | `k = 8` (`h = 3`), `k = 6` (`h = 2`) | nonzero at `u = 3, 5` of modulus `22.6274`; `u = 1, 3` of `11.3137` / `2^{4.5} = 22.6274`, `2^{3.5} = 11.3137` | holds; `2^{h+5/2} = 2^{(k+3)/2}` | none |
| proof: `k ≤ 5` finite | `k = 1…5` | max ratio `≤ 2.61313` / `2.82843` | holds | none |
| Check values | `S(1,3;8)`, `S(1,1;16)`, `S(1,13;32)`, `S(1,769;2048)` | README `−4, 5.6569, −14.7821, −127.9976` / computed `−4.0000, 5.6569, −14.7821, −127.9976`; bounds `8, 11.3137, 16, 128` | agree | none |
| Check: constant `2` fails first at `k = 5`; maxima at `k = 8, 14` | all odd `mn` | README `2.8250`, `2.82843` / computed `2.82502`, `2.828426`; `k ≤ 4` max `1.41421` | agree | none |
| Lean `norm_kloostermanSum_zmod_twoPow_le` | `k = 3`; binders | `2·√2·√8 = 8` / README `2^3 = 8`; `1 ≤ k`, `Odd (m * n)` as README | same generality | none |
| Knightly–Li 9.7(4), 9.8(4) at `χ = 1`, `p = 2` | `k = 4, 5` | `4·4 = 16`, `2^{min(3,2)}·4 = 16` / README bound `11.31`, `16`; `\|S\|` max `5.66`, `14.78` | source weaker for even `k` | C01 |
| 7.6 (affected): `(k+1) 2^{k/2}` at `p = 2`, `mn` odd, `k ≥ 2` | `k = 2` | `2√2 = 2.83` / `k + 1 = 3` | consistent | none |
| Description: "Parent's constants `8` and `8√2`" | consumer §4.4 | `4 · 2 = 8`, `4 · 2√2 = 8√2` / description the same | agrees | none |

No changed section cites another roadmap, so there is no table of supplier citations.

Downstream use: WindingQuotientsAndUniformTorsionBounds §4.4's term `|S(a′, −b′; 2^{n−i})| ≤ 2√2 · 2^{(n−i)/2}`, `a′b′` odd, `n − i ≥ 2`, 4 clauses: the modulus → Mathlib `ZMod`; the sum → 5.1 and 7.3; `a′b′` odd → the hypothesis `hmn`; the bound → 7.5.

- **Source locators:** Knightly–Li, Propositions 9.7 and 9.8 (arXiv:1202.0189v1, pp. 123–124), read. Seeded sample: none of the 15 targets lies in the changed or affected text.
- **Library declarations opened at the pin:** `TauCeti.kloostermanSum` and the five lemmas named in C03 (`TauCeti/NumberTheory/KloostermanSum/Basic.lean`); `TauCeti.hyperKloosterman` (`TauCeti/NumberTheory/HyperKloosterman/Basic.lean`). No bound modulo `2^k` among them; Mathlib has no Kloosterman sum.
- **Cross-roadmap citations:** the change adds none; the consumer's citations of §§5.5, 7.3 and 7.5 agree with the head. A search of the open roadmaps and of main finds the dyadic bound stated here only.
- **Dependency check:** `depcheck: 49 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration of `Suggested.lean`:** exit 0; 36 warnings, all `declaration uses sorry`. The elaborated type of the new theorem equals the README's statement; it loses no binder (it uses no section variable). Padding: decided by reading, the statement is a bound on a sum that no library lemma gives.
- **Automatic checks:** all passed; the note on a bare `import Mathlib` is no remark.
- **Outside the folder:** the pull request changes only WindingQuotientsAndUniformTorsionBounds, its own folder.
- **The pull request's text:** the description says this folder gains, in §7.5, the dyadic bound with a stationary-phase proof, a numeric Check and a signature; the head shows exactly that.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, HypergeometricMotives, QuadraticCharactersAndReduction, PaleyGraphsAndCharacterSums (by search for the object); nothing shared. The open pull request that also changes this folder (the pin bump) merges cleanly with this one; the other one conflicts in other folders only.

Source independence: changed passages only; 5 passages (the statement, the two parity cases of the proof, the dyadic Check, the Lean docstring) compared with 1 source, Knightly–Li Propositions 9.7–9.8 and their proofs: none shared; the substitution `d = u(1 + 2^h v)` with `3h ≥ k` is not that source's route. Arrangement not compared (no layer added, removed or reordered). Dąbrowski–Fisher 1997 could not be read this round.

Research link: Layer 7's prime-power bounds are the local factors of Weil's bound for composite moduli (Weil 1948) and of Knightly–Li's (2013) twisted bounds; the dyadic bound supplies the `p = 2` constant in the estimate for inverses in intervals of WindingQuotientsAndUniformTorsionBounds §4.4 (Parent 1999). Rests on the README's References and the consumer's README.

Scope: mainstream mathematics — the new target is a bound for Kloosterman sums modulo `2^k`, stated with larger constants in Knightly–Li, Mem. AMS 224 (2013), Propositions 9.7(4) and 9.8(4) (read in the arXiv version), and, by the previous round's reading, with this constant in Dąbrowski–Fisher, Acta Arith. 80 (1997), (3.5). No cited author is the pull request's author.

## Not verifiable

- Dąbrowski–Fisher, Acta Arith. 80 (1997), Example 1.15 and (3.5): the journal's archive is on a host the sources service does not read; not opened this round.
- Iwaniec–Kowalski, Ch. 12 §12.3, (12.39), the locator next to the change: paywalled, not opened. The change does not rely on it.
- Parent 1999, Lemme 5.3, which the consumer cites for the constants: not cached; it belongs to the review of the other folder.

## Source issues

- none

## For the human reviewers

- none
