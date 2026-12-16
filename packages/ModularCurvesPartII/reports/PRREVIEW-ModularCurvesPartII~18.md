# Review of ModularCurvesPartII (pull request #6292 at 3f8e358)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 10 lines changed since `08ac3b5` found no finding. The layer guide now says what Layer 18 proves, and the new identification of the Jacobi bundles of §18.1 with the Siegel–Jacobi bundles of AbelianSchemesAndArithmeticModuli §A6.39a agrees with that section, with §A2.2 and §A6.38, and with the ownership paragraph and supplier contract that now name them. There are two small corrections and two format notes, none blocking (three of the four are on untouched text and stand from the previous review); nothing is left for a human to decide.

## C01 — AbelianSchemesAndArithmeticModuli §A6.39a, which §18.1 now cites, is added under the same id by another open pull request

§18.1, its *Needs:* line, the Layer 18 ownership paragraph and the A6 supplier contract cite §A6.39a, a section this pull request adds to AbelianSchemesAndArithmeticModuli. The open pull request #6719 adds a section with the same id and title ("A6.39a Line bundles of Siegel–Jacobi forms") to the same roadmap. The second to merge renumbers its addition and its citations; if this one is second, the four citations of §A6.39a in this README follow the new id.

## C02 — Untouched text: README line 1261 cites "AlgebraicModularFormsAndSerreWeights R15.2", which that roadmap on `main` does not have

Stands from the previous review. The q-expansion principle there is "### 2.1 The q-expansion principle"; citing "AlgebraicModularFormsAndSerreWeights §2.1" would repair it.

## N01 — Untouched text: §17.11 writes four proposed interface names in code font (lines 4562–4565) that `Suggested.lean` does not declare

`heckeOnPoints_divisor`, `heckeOnPoints_abelJacobi`, `heckeOnPoints_newformQuotient` and `heckeOnPoints_trace`; written in prose they would read as proposals.

## N02 — Untouched text: the second Check of §17.11 uses §17.2, which its *Needs:* line (line 4572) does not list

Adding "§17.2 (Check only)" would record it.

## Previous findings

The previous review, of `08ac3b5`, had no finding (no R-numbered remark). Its other remarks:

- previous C01 (layer guide) — repaired: "Layer 18 puts the twelfth power of Jacobi's theta function on the universal elliptic curve over ℤ … products of the values of its 24th power at the nonzero points of cyclic subgroups" (§18.3: `B_r` excludes `b=0`).
- previous C02 — not repaired (untouched text): stands as C02.
- previous N01, N02 — not repaired (untouched text): stand as N01, N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §18.1(2), new sentence: `𝒥_{k,m}` is §A6.39a's bundle for `(E,λ_E^can)` | graph bundle; Hodge line; fibre degree; zero section | `(id,λ)^*P=(id,[−1])^*(id×j_E)^*P=(id,[−1])^*𝒫=𝒥_{0,1}`; `det ω_E=ω`; degree `2m` both sides; `e^*=ω^{⊗k}` both sides | holds |
| Same, wrong variant `λ=j_E` (no `[−1]`) | diagonal restriction | `𝒫|_Δ` has fibre degree −2 (ModularCurves §2.4's `L₀|_Δ=π^*ω^∨(−2[0])` up to base twists), against +2 required; excluded by `λ_E^can=j_E∘[−1]` | excluded |
| §A6.39a formula against §18.1 | `π^*λ_H^{⊗k}⊗M_λ^{⊗m}` | equals `𝒥_{0,1}^{⊗m}⊗π^*ω^{⊗k}` for `g=1`; §A6.39a's own elliptic Check states the same, rank of `π_*𝒥_{0,m}` `2m` | agree |
| Guide sentence (line 15) | §18.2 Check 2; §18.3 `B_r` | `Θ^k` satisfies the T-law only for `12∣k`; `B_r={b≠0, rb=0}`, product over `t=1..r−1` | true |
| Ownership paragraph (line 4684) | §A6.39a at this head | bundles defined there for any principally polarized `(A,λ)`; Layer 18 keeps the transformation-law description and `𝒥_{k,m}≅𝒪_E(2m[0])⊗π^*ω^{⊗(k+2m)}` (§18.1(3),(5)) | one owner |

The rows for the untouched statements stand as in the previous review, of `08ac3b5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §18.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes, at this head (on main) | yes | elliptic comparison: ModularCurves §2.4's Picard dual, `λ_E^can=j_E∘[−1]`, Poincaré pullback through `id×[−1]` |
| §18.1 | AbelianSchemesAndArithmeticModuli §A5.3 | yes | yes | Appell–Humbert; unchanged use |
| §18.1 | AbelianSchemesAndArithmeticModuli §A6.38 | yes | yes | `λ_H=det ω_A`; Check: rank-one invariant-differential line for an elliptic family |
| §18.1 | AbelianSchemesAndArithmeticModuli §A6.39a | yes, added by this pull request | yes | `𝒥_{k,m}(A,λ)=π^*λ_H^{⊗k}⊗M_λ^{⊗m}`; elliptic Check gives `((id,[−1])^*𝒫)^{⊗m}⊗π^*ω_E^{⊗k}` |
| §18.1 | ModularCurves §§1.3, 1.5, 2.2, 2.4 | yes, on main | yes | headings present; §2.4 states `λ_E^can=j_E∘[−1]`; uses unchanged |

- Source locators checked: none added or changed by the diff; no seeded-sample target lies in the changed passages.
- Supplier sections opened at this head: AbelianSchemesAndArithmeticModuli §§A2.2, A2.6, A5.3, A6.38, A6.39, A6.39a; ModularCurves §§1.3, 1.5, 2.2, 2.4 on main. The supplier's consumer entry names ModularCurvesPartII §18.1 for this use.
- Cross-roadmap citations resolved: 5 rows above (8 section citations).
- Record: against the merge base no layer, heading or item is removed or retitled; Layer 18 is added; `Suggested.lean` is unchanged. No change lies outside the pull request's own roadmap folders.
- Dependency check: `depcheck: 38 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else. Automatic checks: all passed; the note on the bare `import Mathlib` is form and is not raised.
- Pull request text: the title and description name ModularCurvesPartII §§18.1–18.3 and AbelianSchemesAndArithmeticModuli §A6.39a; nothing in them is contradicted by this head.
- Overlaps: the other open pull request changing this folder (a meta change marking core roadmaps) merges cleanly; no cited id is dropped; the shared new id is C01.

Overlap check: read AlgebraicModularFormsAndSerreWeights, EisensteinIdealAndRationalTorsion, HilbertModularVarietiesAndShimuraCurves, ModularForms, EllipticCurveModularity (as in the previous review; the change does not bear on them) and AbelianSchemesAndArithmeticModuli; the line bundles of Jacobi forms are owned by AbelianSchemesAndArithmeticModuli §A6.39a, and Layer 18 owns only their description on the universal elliptic curve.

Source independence: changed passages only. 4 changed passages compared with 1 source (BHKRY §5.1): none shared; the diff adds no locator. Largest share BHKRY, 6 of Layer 18's 6 locators; the diff adds, removes or reorders no layer, so the contents were not compared again: independent, as in the previous review.

Research link: Layer 18 supplies the integral section `Θ^{24}`, the discriminant section and the functions `F_r` that Bruinier, Howard, Kudla, Rapoport and Yang (2020) use for the leading Fourier–Jacobi coefficients and vertical divisors of unitary Borcherds products (BHKRY §5.1, Proposition 5.4.1); rests on the README's Layer 18 introduction and Downstream consumers, and on BHKRY §5.

## Not verifiable

- none

## Source issues

- **Misprint** in BHKRY at proof of Proposition 5.1.2, p. 71: the source says the classical function is `g_τ(z)` times the exponential of `−π H_τ(z,z)`, with `H_τ` the Hermitian form; it should be the exponential of `−π z²/Im τ`, which is holomorphic and turns the Appell–Humbert law into (5.1.3); affects the proof.

## For the human reviewers

- none
