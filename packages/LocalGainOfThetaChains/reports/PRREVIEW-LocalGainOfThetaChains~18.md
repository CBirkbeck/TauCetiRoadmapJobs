# Review of LocalGainOfThetaChains (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalGainOfThetaChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. Accepted, with no finding. The one changed line corrects 4.9a (i): the model parameter `t = −2℘/℘′` at `z = c·ℓ(T)` has linear term `c·T`, not `T`. This was checked by expanding `t` in `z`, against the route's choice of `c`, and against every use of `c` in 4.9a, 4.9b and 4.9d, and the supplier sections cited by 4.9a resolve on `main`. There is one small correction, in untouched text, and no format note. Nothing new is left for a human to decide beyond the standing facts on scope and licence.

## C01 — Untouched text: 4.17 points to ThetaChainsOnDefiniteUnitaryGroups §2.3 for the constant `A_w` of the top window, but it is defined in §2.3b

A reader who follows the pointer in 4.17 (line 1652, "the constant of the top window of ThetaChainsOnDefiniteUnitaryGroups §2.3") finds weight data and words there, not `A_w`. The top window `a ≤ a_τ ≤ a(1 + θ_a)` with `θ_a := 1/(k·x^{A_w/2})` and `A_w ≥ 2` is in §2.3b ("Adapted weight data") of that roadmap, which is also where this README's own table of symbols (line 53) places it. Changing "§2.3" to "§2.3b" there would fix it. This text is untouched by the change; the previous review raised it as a format note, and it would fit a separate pull request.

## Previous findings

The previous review had no finding. Of its remarks:

- Its C02 (in 4.9a (i) the series has linear term `c·T`, not `T`) is **repaired**: the head reads "is an integral series in `T` with linear term `c·T`".
- Its C01 (the Origin label of 4.9b without a locator), N01 (the parentheses of the `*Sources:*` lines) and N02 (4.16 restating the served data with fewer conditions than 4.9e (c)) were about text that this head does not contain. `main` and this head have no Origin or `*Sources:*` labels, and here 4.16 lists more conditions than 4.9e (c), not fewer. They do not apply.
- Its N03 (the top window cited as §2.3) still applies to untouched text, now in 4.17. It is C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.9a (i) linear term (changed) | Laurent series; `p ≥ 5` | `t = −2℘/℘′ = z + (g₂/10)z⁵ + (3g₃/28)z⁷ + …`; at `z = cℓ(T)`: `t = cT + (c⁵g₂/10)T⁵ + …` | head agrees; base's `T` only if `c = 1` | none |
| 4.9a (i) integrality at the smallest primes | `p = 5`, `K = ℚ(√−7)`; `p = 7` | `c⁵g₂/10` needs `5 ∣ g₂`: `j = −3375 ≡ 0 (5)` gives it. `3c⁷g₃/28` needs `7 ∣ g₃`: supersingular `j ≡ 1728 (7)` gives it | consistent with (i) | none |
| 4.9a route: `ℓ_{−1}(𝔲T) = 𝔲ℓ(T)`, so `c` is a unit | `𝔲^{p²−1} = −1` | `𝔲^{p^{2j}} = 𝔲(−1)^j` gives `ℓ_{−1}(𝔲T) = 𝔲ℓ(T)`; so `c = 𝔲`, linear term `𝔲T`, and `c ≠ 1` | route needs `c·T`; base text false for route's `c` | none |
| 4.9a (ii) normalisation `φ = −log(θ(cℓ(T))/(cT))` | expansion at `0` | `θ(cℓ(T))/(cT) = 1 − (s₂c²/2)T² + …`, so `φ(0) = 0`; denominator `cT` matches (i) | agrees | none |
| Uses of (i) elsewhere | 4.9b, 4.9d, 4.10; other roadmaps | 4.9b uses `G(c·Σ_ib_iℓ(t_i))`; 4.9d, 4.10 use (ii) only; no family README cites the linear term | no statement affected | none |
| 4.9a (i) vs supplier LubinTate §4.4 | parameter | §4.4 uses `−x/y`; for `y² = 4x³ − g₂x − g₃`, `y = 2y′` gives `−x/y′ = −2℘/℘′ = t` (`BannaiKobayashi2010` line 1328 likewise) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.9a | LubinTateFormalModulesAndQuasiCanonicalLifts §4.3 | main, heading "4.3 The unramified Honda–Lubin–Tate comparison" | yes | (iii): strict isomorphism to the law of `ℓ_s`, `s = ±1`, over `W(𝔽_{p²})`; the twist by `𝔲` passes to `ℓ` |
| 4.9a | LubinTateFormalModulesAndQuasiCanonicalLifts §4.4 | main, "4.4 The supersingular elliptic comparison" | yes | unit-discriminant supersingular curve gives a Lubin–Tate group for `sp` in `−x/y` |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §2.6 | head = main | yes | the field `𝕃`; this PR's change to that roadmap is in 3.3 |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.1a | head = main | yes | `Λ_K` with `Δ(Λ_K) = 1`, `𝔞₀`, Fock translation |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.1c | head = main | yes | `θ = σe^{−s₂z²/2}`, `θ₀`; (a) has `φ = −log(θ/t)` with the same `t` |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.1d | head = main | yes | `Θ^{CM}_{L,L′}`; (f) fourth powers |
| 4.9a | ThetaChainsOnDefiniteUnitaryGroups §3.2 | head = main | yes | Hermitian form `tr(x^†y)` of the step |
| 4.9a | HodgeTateLatticesAndLubinTateLogarithms §3.6 | main | yes | (C), (N), (a) unitary invariance; `p` odd, law of `ℓ_s` |
| 4.9a | ComplexMultiplicationAndExplicitReciprocity §4.3 | main | yes | good-reduction specialisation with inert-prime hypotheses |
| 4.9a | ComplexMultiplicationAndExplicitReciprocity §5.1 | main | yes | Deuring: supersingular reduction iff `p` not split |
| 4.9a | NonordinaryCMSpecialValues §3.4 | main | yes, for `p ∤ h_K` | inert Frobenius `[−p]`; 4.9a itself notes the restriction `p ∤ h_K` |
| 4.9a | NonordinaryCMSpecialValues §3.5 | main | yes, for `p ∤ h_K` | strict isomorphism to the Lubin–Tate module for `−p` |
| 4.9a | AbelianSchemesAndArithmeticModuli §A1.5 | main | yes | theorem of the cube for a rigidified line bundle |
| 4.9a | ModularCurvesPartII §1.4a | main | yes | lattice sigma function, `σ′(0) = 1` |

- Seeded sample: of its targets only 4.9a lies in the changed passage (rows above). The other targets are untouched and are not affected by the change.
- Source locators checked against the text: 1 (`BannaiKobayashi2010` §2, lines 1324–1336: the parameter `t = −2x/y` and Corollary 2.16 at split, so ordinary, `p ≥ 5`). This confirms the convention of (i) and the untouched attribution "Bannai–Kobayashi for one curve at ordinary primes". The changed clause cites no source.
- Cross-roadmap citations resolved: the 14 items of the `*Needs:*` line of 4.9a (table above). The five roadmaps on `main` are identical at this head and at `main`'s tip `c37ec46`. The family has not changed on `main` since `2eed295`.
- Record against the merge base: one line changed, no heading, layer, Check or example removed or renumbered.
- Files changed outside the folder: 14, all in the folders this pull request revises as its own (eleven roadmaps of the family and DiamondsAndVStacks). The change to ThetaChainsOnDefiniteUnitaryGroups is the gloss in 3.3, and this roadmap uses only 3.3 (iii) and (iv), so nothing here is affected. The open pull request that also revises this roadmap has the identical line (line 217 at its head), so the two do not conflict in this folder.
- Dependency check: `depcheck: 38 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `lake env lean` on `Suggested.lean` exits 0 with no message. The file is unchanged and declares nothing, so there is no `#check @` comparison or one-tactic probe to run; its docstring names the four headlines and what each lacks. Automatic checks: all pass, with one note about the bare `import Mathlib` (never a finding).
- Hidden characters: the added line contains only `·`, `–` and `ℓ` outside ASCII.

Downstream use: not required in a review of a change. The change touches no headline: headlines (1)–(4) rest on 4.9a only through (ii), which is unchanged.

Overlap check: read ThetaChainsAndFrobeniusPrimeSums, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality; nothing shared. The change adds no object.

The pull request's text: the bullet on this roadmap ("the model parameter at `z = c·ℓ(T)` has linear term `c·T`, not `T`") matches the diff. The statements that no section is added, renumbered or relabelled and that the corrected text cites only sections on `main` (LubinTateFormalModulesAndQuasiCanonicalLifts §§4.3, 4.4) both hold for this folder.

Source independence: changed passages only; 1 passage (4.9a (i)) compared with 1 source (`BannaiKobayashi2010` §2), sharing only the formula `t = −2x/y`. Largest share [FormalProof]: 74 key citations and 94 file paths, against a handful of other locators. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the gain at inert primes of the chains of theta lifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026). 4.9a rests on the supersingular CM model (Deuring; Lubin–Tate 1965; Honda 1970), and its integrality is the inert analogue of Bannai–Kobayashi (2010) at ordinary primes. Basis: the README's 4.9a and References; Bannai–Kobayashi read.

## Not verifiable

- [FormalProof] was not reopened for this change: the changed clause cites no declaration of it.

Automatic checks set aside as false positives: the citation finder lists the formal proof's declaration names as Lean names found nowhere, but they are locators into [FormalProof]. The signature listing read the word "sets" in the module docstring as a declaration; the file declares nothing and elaborates cleanly.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap rests on [FormalProof], a Lean development announced on 20 November 2026 with no refereed paper. Of this README's labels, 40 are *NEW* and 6 are *KNOWN*.
- Licence: the README cites file paths and declaration names of [FormalProof] and no text of it. The family index (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`, line 16) says the proof belongs to its author and was published without a licence.
