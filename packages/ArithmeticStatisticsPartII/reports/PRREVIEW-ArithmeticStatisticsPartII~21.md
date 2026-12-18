# Review of ArithmeticStatisticsPartII (pull request #7157 at b01a100)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 24 lines changed since `ef6514f`. The one finding of the previous review is repaired: §1.14 now states that for d = 5 the determinant-one stabilizer is a double cover of the theta group with kernel `μ₂`, with a Check and a note on the source, and the statement agrees with GenusOneCurvesAndJacobians §3.6 at this head. Four of the five small corrections and the format note are repaired; one small correction in untouched text is carried and does not block. Nothing is left for a human to decide.

## C01 — Untouched text: the "Downstream consumers" paragraph cites a roadmap that does not exist

Carried from the previous review (its C05). The sentence "QuadraticFormsOverABase §§1.1–1.3 treats the half-discriminant …" (`README.md`, line 2126) names a roadmap that is neither on main nor in any open pull request, so the pointer leads nowhere. This pull request does not touch the sentence; in a separate change, name the roadmap that owns the half-discriminant, or drop the sentence.

## Previous findings

- R01 — repaired: "for d ≤ 4 the `θ` group `Θ_{Jac(C),d}`, and for d = 5 a double cover of it, whose kernel `μ₂` consists of the pairs `(I₅, ±I₅)`"; the proof line and a new Check say the same.
- C01 — repaired: "in degree two the models `(0, g)` of its convention 3" and "the subgroup `r = 0` of `𝒢_2`, which contains the stabilizer of each model `(0, g)` because `2 ≠ 0`".
- C02 — repaired: "([8], Section 1, printed p. 2; [8], proof of Lemma 3, printed p. 3, for the resultant.)".
- C03 — repaired: "the factor 4 in `P^2 + 4Q`, produced by `[2, -P/2, I_2]`, is what makes the argument uniform at 2".
- C04 — repaired: the contract reads "From EllipticCurves Layers 1, 4, 4.5b and 5–8"; the Dependencies read "Layers 1, 4, 4.5b, 6 and 7"; the descent *Needs:* line names Layer 4.5b.
- C05 — not repaired: the sentence citing QuadraticFormsOverABase §§1.1–1.3 stands (C01 above).
- N01 — repaired: `BinaryQuartic.sexticCovariant` is named in the covariants item of §1.5, `BinaryQuartic.coveringX` and `BinaryQuartic.coveringY` in §1.17.

## Verified sound

**Adversarial table** (statements the change touches).

| Statement | Instances and computed values | Result |
|---|---|---|
| §1.14, d = 5 kernel | `(t⁻²I, tI)` at t = −1 is (mixing, congruence) = `(I₅, −I₅)`; `ab² = 1·(−1)² = 1`; action on `5 ⊗ ∧²(5)`: `1·(−1)² = 1`; variables scalar `t⁻² = 1` | Holds; equals `[−I₅, I₅]` of GenusOneCurvesAndJacobians §3.6 |
| §1.14 new Check, determinant | `det(I₅)·det(−I₅)² = 1·(−1)² = 1`, against §1.1's `(det A)² det B` with `A = −I₅`, `B = I₅`: `(−1)¹⁰ = 1` | Holds |
| §1.14, d ≤ 4 injectivity | `Z_2 = [t⁻², 0, tI₂]`, `Z_3 = [t⁻³, tI₃]`, `Z_4 = [t⁻²I₂, tI₄]`: variables scaled by t, trivial only at t = 1; `Z_5 = [tI₅, t⁻²I₅]`: by `t⁻²`, trivial at t = ±1 | Holds |
| §1.14, double cover is not the theta group | pairing c of `S_Φ` in `Z_5`: `c⁻² = e₅`; isomorphism of central extensions would force `c^{±1} = c⁻²`, so `c³ = 1` or `c = 1`, c trivial, but `e₅` is nondegenerate | Holds |
| §1.14, d = 2 subgroup | `y ← μ⁻¹y + r` gives `P' = μ(P + 2r)`; `(0, g)` fixed ⇒ `2μr = 0` ⇒ `r = 0`; `(γ, λ) ↦ [λ(det γ)⁻¹, 0, γ]` has image exactly `r = 0` | Holds |
| §1.5 resultant locator | [8] proof of Lemma 3: `Δ_CF³/3⁹` with `Δ_CF = 27Δ`: `27³/3⁹ = 1`, so `Δ³`; `x⁴ − y⁴`: `Δ = −256`, `(−256)³ = −2²⁴` | Holds |
| §1.7 commentary sentence | `[2, −P/2, I₂]`: `P' = 2(P − P) = 0`, `Q' = 4(Q + P²/4) = P² + 4Q`; determinant 2 | Holds |
| Descent *Needs:*, Layer 4.5b | `(c₄, c₆)(E_{A,B}) = (u_0⁴c₄(E_0), u_0⁶c₆(E_0))` needs a global minimal `E_0` over ℚ; `Cl(ℤ) = 1` | Supplied |

The rows for the untouched statements stand as in the previous review, of `ef6514f`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 covariants | GenusOneCurvesAndJacobians §1.7 | yes (this pull request) | yes: `g₆`, covariance, syzygy, `Res(g, g₆) = Δ³` | |
| §1.14 | GenusOneCurvesAndJacobians §1.1 | yes | yes: `𝒢_n`, `Z_n` with `[tI₅, t⁻²I₅]`, determinant-one part | |
| §1.14 | GenusOneCurvesAndJacobians §3.6 | yes | yes: `Stab_Φ/Z_n ≅ Aut(C, H)`, `S_Φ/Z_n ≅ E[n]`, isomorphism onto the theta group for n ≤ 4, kernel `μ₂` for n = 5, characteristic not 2, 3, 5 | now agrees for n = 5 |
| §1.14 | ArithmeticStatisticsPartI §0.22 | yes, main | yes: symmetric pencils | unchanged |
| §1.7 local integral | EllipticCurves Layer 4 | yes, main | yes: minimal equations over a DVR | now in the contracts |
| Descent | EllipticCurves Layer 4.5b | yes, main | yes: global minimal model over a number field; over ℚ existence | new on the *Needs:* line |
| Descent | EllipticCurves Layer 7 | yes, main | yes: `Sel_n` | unchanged |
| Descent | GenusOneCurvesAndJacobians §§3.1, 3.6, 4.3, 4.5, 7.3 | yes | yes; §7.3 gives discriminant `Δ_min(E)` for n ≤ 5 | unchanged |
| Dependencies | EllipticCurves Layers 1, 4, 4.5b, 6, 7 | yes, main | yes | |
| 1.17 | GenusOneCurvesAndJacobians §2.6 | yes (this pull request) | yes: for `char K ≠ 2, 3`, `Δ(g) ≠ 0`, `C_g ≅ E_{I,J}` over K iff g is K-soluble; convention 7 defines K-soluble as `C_Φ(K) ≠ ∅` | 1.17 asks `char K ≠ 3` for the isomorphism, as §2.6 does |
| 1.17 | GenusOneCurvesAndJacobians §3.1 | yes (this pull request) | yes: equivariance `π_Φ ∘ γ_g = β_{det g} ∘ π_{Φ'}`; image of `C_Φ(K)` a single coset of `nE_Φ(K)`; char not 2, 3 | `det = 1` gives `β₁ = id`, as the proof uses |
| 1.17 | GenusOneCurvesAndJacobians §3.4 | yes (this pull request) | yes: `π_g` of convention 9 is a K-morphism `C_g → E_{I,J}`; Check: `g₄(1,0) = 4ξ/3`, `g₆(1,0) = −8η/27`, so `π_g(1 : 0 : −1) = (ξ, η)` | recomputed: `27·(−8η/27)/(8·(−1)³) = η`; `π = O` on `z = 0` by convention 9 |
| 1.17 | GenusOneCurvesAndJacobians §3.5 | yes (this pull request) | yes: g K-soluble, `Δ(g) ≠ 0`, `char K ≠ 2, 3`: `π_g(C_g(K))` is one coset `P₀ + 2E_{I,J}(K)` | same hypotheses as 1.17 |

- Source locators checked against the text: [8] proof of Lemma 3, printed p. 3 (author's preprint, line 109, under the marker of page 3), for the resultant.
- Cross-roadmap citations resolved: 13 rows above, against GenusOneCurvesAndJacobians at this head and EllipticCurves and ArithmeticStatisticsPartI on main.
- Lean: `Suggested.lean` is unchanged since `ef6514f`; `sexticCovariant`, `coveringX`, `coveringY` are declared with the arguments the README now names. Elaboration with `lake env lean` gives ten `sorry` warnings and nothing else.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form only. Dependency check: `depcheck: 45 roadmaps, 159 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Record kept: the change removes no heading, layer or item; no file changes outside this folder and GenusOneCurvesAndJacobians, which is the pull request's own.
- Pull request text: title and description agree with this head; the description's sentence on §3.6 (theta group for n ≤ 4, double cover with kernel `μ₂` for n = 5) now matches both folders.
- Overlaps: as before, #4629 conflicts textually in this README and the merge-order paragraph states that the second to merge rebases; no cited id is dropped.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI; GenusOneCurvesAndJacobians owns the stabilizer schemes and covariants and this part cites it; ArithmeticStatisticsPartI owns the binary quartic carrier; nothing else shared.

Source independence: changed passages only; 4 passages compared with 2 sources ([8] read, [12] by the previous review's reading), none shared; largest share [2], 39 of 184 bracketed locators; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6 and 1.17 are the Cremona–Fisher (2009) dictionary between 2-coverings, binary quartics and the explicit 2-descent map ([8], Theorem 13 and Remark (3)), which Bhargava–Shankar (2015; ref-1, Theorem 3.2) use to parametrise 2-Selmer elements and bound the average rank. Rests on the README's statement of purpose and on [8] and ref-1 as read.

Scope: mainstream mathematics — number theory; the added §1.17 headline is Cremona–Fisher, J. Symbolic Comput. 44 (2009) 673–682 (Theorem 13, Remark (3)), venue checked on Crossref (DOI 10.1016/j.jsc.2008.09.004) and text read on an author's page; the roadmap's headlines rest on Bhargava–Shankar, Annals 181 (2015); no cited author is the pull request's author.

## Not verifiable

- [12] (Bhargava–Ho) was not read again this round: the clause added to the locator of §1.14 about its Theorem 4.14 agrees with the previous review's reading of arXiv v1, and its mathematics (`(1, −1)` acts trivially on `V ⊗ ∧²W`) was recomputed.
- The heads of #4629 and #5417 were not read; only the recorded conflict was used.

## Source issues

- **Error** in [12] (Bhargava–Ho, Coregular spaces and genus one curves, arXiv:1306.4424v1) at Theorem 4.14, p. 31: the source says the stabilizer in `GL(V) × GL(W)` of a nondegenerate element is an extension of `Aut(Jac(C))` by the degree-5 Heisenberg group; it should be by a double cover of that group, since `(1, −1)` acts trivially on `V ⊗ ∧²W`; affects a stated result.

## For the human reviewers

- none
