# Review of LocalGainOfThetaChains (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalGainOfThetaChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. Accepted, with no finding. The one changed line corrects 4.9a (i): the model parameter `t = −2℘/℘′` at `z = c·ℓ(T)` has linear term `c·T`, not `T`; this was recomputed from the Laurent series of `℘`, checked against the route's own choice of `c` and against every use of `c` in 4.9a and 4.9b, and the fourteen supplier sections that 4.9a cites were resolved on `main`. There is one small correction, in untouched text, and no format note. Nothing new is left for a human to decide beyond the standing facts on scope and licence.

## C01 — Untouched text: 4.17 and 4.17a point to ThetaChainsOnDefiniteUnitaryGroups §2.3 for the top window and its constant `A_w`, which are defined in §2.3b

A reader who follows the pointer in 4.17 (line 1652, "the constant of the top window of ThetaChainsOnDefiniteUnitaryGroups §2.3") or in 4.17a (line 1758) finds the weight data and the words there, and neither `A_w` nor the top window. The window `a ≤ a_τ ≤ a(1 + θ_a)` with `θ_a := 1/(k·x^{A_w/2})` and `A_w ≥ 2` is in §2.3b ("Adapted weight data") of that roadmap, which is also where this README's table of symbols (line 53) places it. Writing "§2.3b" in both places would fix it. The change does not touch or affect this text; it would fit a separate pull request.

## Previous findings

The previous review, of this same head, had no finding. Its one remark, C01 (the top window cited as §2.3), is in untouched text and still applies: it is C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.9a (i) linear term (changed) | Laurent series of `℘`, `℘′` | `−2℘/℘′ = z + (g₂/10)z⁵ + (3g₃/28)z⁷ + …`; at `z = cℓ(T) = cT + cT^{p²}/p + …`: `t = cT + …` | head's `c·T` right; base's `T` only for `c = 1` | none |
| 4.9a route: why `c ≠ 1` | `𝔲^{p²−1} = −1` | `𝔲^{p^{2j}} = 𝔲·(−1)^j` (exponent `(p^{2j}−1)/(p²−1)` is a sum of `j` odd terms), so `ℓ_{−1}(𝔲T) = 𝔲ℓ(T)`; `c = 𝔲`, `𝔲 ≠ 1` | route forces linear term `𝔲T` | none |
| 4.9a (i) "formal group of the model is the law of `ℓ`" | logarithm in `T` | model logarithm is `z(t)`; in `T` it is `z/c = ℓ(T)`, normalised; `t ↦ T` is an isomorphism with derivative `c⁻¹`, not strict | consistent with `c·T` | none |
| 4.9a (i) integrality at small primes | `p = 5`, `p = 7` | `c⁵g₂/10` integral needs `5 ∣ g₂`: supersingular `j = 0` at 5. `3c⁷g₃/28` needs `7 ∣ g₃`: supersingular `j = 1728` at 7 | consistent | none |
| 4.9a (ii) `φ = −log(θ(cℓ(T))/(cT))` | expansion at 0 | `θ(z) = z + O(z³)`, so `θ(cℓ(T))/(cT) = 1 + O(T²)`; `φ(0) = 0`; denominator `cT` is the linear term of (i) | agrees | none |
| 4.9b (sampled; uses `c` of 4.9a) | substitution | `Θ = G(c·Σ_ib_iℓ(t_i))`, the argument of 4.9a (ii) at `t_i`; no use of the linear term of `t` | unaffected | none |
| 4.9a (i) vs LubinTateFormalModulesAndQuasiCanonicalLifts §4.4 | parameter | §4.4: `−x/y`; for `y² = 4x³ − g₂x − g₃` put `y = 2y′`: `−x/y′ = −2℘/℘′` (`BannaiKobayashi2010` lines 976, 1328 likewise) | same parameter | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.9a | LubinTateFormalModulesAndQuasiCanonicalLifts §4.3 | main | yes | (iii): strict isomorphism over `W(𝔽_{p²})` to the law of `ℓ_s`, `s = ±1` |
| 4.9a | LubinTateFormalModulesAndQuasiCanonicalLifts §4.4 | main | yes | unit discriminant, Frobenius `[sp]`: Lubin–Tate for `sp` in `−x/y` |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §2.6 | head | yes | the two fields of the chain |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.1a | head | yes | `Λ_K`, `𝔞₀`, Fock translation |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.1c | head | yes | `θ = σe^{−s₂z²/2}`, `θ₀`; (a) uses the same `t = −2℘/℘′` |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.1d | head | yes | the CM theta family |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.2 | head | yes | the step and its Hermitian form |
| 4.9a | HodgeTateLatticesAndLubinTateLogarithms §3.6 | main = head | yes | (C), (N), (a), (c), (o); `p` odd, law of `ℓ_s` |
| 4.9a | ComplexMultiplicationAndExplicitReciprocity §4.3 | main | yes | inert reduction |
| 4.9a | ComplexMultiplicationAndExplicitReciprocity §5.1 | main | yes | Deuring classification |
| 4.9a | NonordinaryCMSpecialValues §3.4 | main | yes, for `p ∤ h_K` | Frobenius `[−p]`; 4.9a states the restriction itself |
| 4.9a | NonordinaryCMSpecialValues §3.5 | main | yes, for `p ∤ h_K` | strict isomorphism to the Lubin–Tate module for `−p` |
| 4.9a | AbelianSchemesAndArithmeticModuli §A1.5 | main | yes | theorem of the cube |
| 4.9a | ModularCurvesPartII §1.4a | main | yes | sigma function |

- Seeded sample: of its fifteen targets only 4.9b lies in text the change affects (row above); 4.9, 4.9e, 4.9f, 4.12, 4.14a–4.14h, 4.15a–4.15e′, 4.16, 4.16c are untouched and use neither `c` nor (i).
- Source locators checked against the text: 1 (`BannaiKobayashi2010` lines 976 and 1328, the parameter `t = −2x/y = z + …`). The changed clause cites no source.
- Cross-roadmap citations resolved: the 14 of the `*Needs:*` line of 4.9a (table above), on `main` at `b7f7393`; the family's own suppliers read at this head, where ThetaChainsOnDefiniteUnitaryGroups differs from `main` only in a gloss in its 3.3.
- Record against the merge base: one line changed; no heading, layer, Check or example removed or renumbered.
- Files changed outside the folder: 14, all in the folders the pull request revises as its own; none elsewhere. The other open pull request that revises this roadmap has the identical corrected line at its head, so the two agree in this folder.
- Dependency check: `depcheck: 39 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `lake env lean` on `Suggested.lean` exits 0 with no message. The file is unchanged and declares nothing (its docstring names the four headlines and what each lacks), so there is no `#check @` comparison and no one-tactic probe to run. Automatic checks: all pass.
- Hidden characters: none in the README.

Downstream use: not required in a review of a change; the headlines rest on 4.9a only through (ii), which is unchanged.

Overlap check: read ThetaChainsAndFrobeniusPrimeSums, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality; nothing shared. The change adds no object.

The pull request's text: its bullet on this roadmap ("the model parameter at `z = c·ℓ(T)` has linear term `c·T`, not `T`") is the diff; "No section is added, renumbered or relabelled" and "the corrected text cites only sections that are on `main`" hold for this folder.

Source independence: changed passages only; 1 passage (4.9a (i)) compared with 1 source (`BannaiKobayashi2010` §2), sharing only the formula `t = −2x/y`; largest share [FormalProof], cited by declaration name and file path throughout, whose text was not read; the change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the gain at inert primes of the chains of theta lifts in the formal proof of the Riemann hypothesis for Dirichlet L-functions cited as [FormalProof]; 4.9a rests on the supersingular CM model (Deuring, Lubin–Tate, Honda) and is the inert counterpart of Bannai–Kobayashi (2010) at ordinary primes. Basis: the README's 4.9a and References; Bannai–Kobayashi read.

## Not verifiable

- [FormalProof] was not opened: the changed clause cites no declaration of it.

Automatic checks set aside as false positives: the search for Lean names lists the declaration names of the formal proof as found nowhere, but they are locators into [FormalProof] and not claims about this roadmap's Lean file; the listing of signatures read the word "sets" in the module docstring as a declaration, while the file declares nothing and elaborates cleanly.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [FormalProof], a Lean development with no refereed paper; most statements of the README are labelled *NEW* and cite it by declaration name.
- Licence: the README cites file paths and declaration names of [FormalProof] and none of its text; whether citing it in this way is in order is a human's call.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read; wording and arrangement were not compared with it (the change adds no passage citing it).
