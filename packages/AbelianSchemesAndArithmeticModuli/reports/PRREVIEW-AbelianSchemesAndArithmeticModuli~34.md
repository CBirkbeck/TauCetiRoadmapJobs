# Review of AbelianSchemesAndArithmeticModuli (pull request #6292 at 3f8e358)

**Verdict:** accepted

**Summary.** An incremental re-review of the 77 lines changed since `559db08`: the new section A6.39a (line bundles of Siegel–Jacobi forms `𝒥_{k,m}(A, λ) = π^*λ_H^{⊗k} ⊗ M_λ^{⊗m}`), its Downstream-consumers line and its Scope sentence. The definition, its five laws and its Checks were recomputed and hold (index `m` against the Mumford map `2mλ`, rank `(2m)^g`, degree `2m` on an elliptic curve), and the elliptic case agrees with ModularCurvesPartII §18.1 and with the definition it cites. The folder is accepted, with two small corrections and four format notes (three carried), none blocking; nothing is left for a human to decide.

## C01 — The last Check of A6.39a gives the rank `4m²` of `π_*𝒥_{0,m}` on `E × E′` without the condition `m ≥ 1` (line 3994)

Read for every integer `m`, the sentence fails at `m = 0`, where `𝒥_{0,0} = O_A` and `π_*O_A = O_S` has rank `1`, not `0`, and for `m ≤ −1`, where the third sentence of the second Check gives no nonzero section on any fibre while `4m² > 0`. The second Check, which this one refers to, and the elliptic Check before it both say "for `m ≥ 1`". Writing "and for `m ≥ 1`, `π_*𝒥_{0,m}` has rank `4m² = (2m)²`" settles it.

## C02 — The description does not say that another open pull request carries A6.39a and five more of this folder's sections, and that the two conflict

The pull request "Abelian schemes and p-divisible groups: ten definition sections (part 5 of #6292)" adds A0.4, A1.6a, A6.39a, A6.41, A6.42 and A6.43 to this README with the same text (its README differs from this head only by Layer A7 and the sentences about it), and FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.42–R07.1.44 and R07.2.30. Its head and this one conflict in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, and both add FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43: the second to merge renumbers its addition and its citations unless it takes the other's text by merging main. That pull request states the order (it merges first; this one then merges main and no longer carries those hunks); this one's description, read at this head, names neither it nor the order. One sentence in the description would do: that the parts merge first and this pull request then merges main.

## N01 — The locator for `ω_G` in A4.CR.7.2 covers local freeness and the dual, not "the same for every `n ≥ N`" (line 2122)

Carried; the sentence is unchanged. Illusie §4.2, pp. 14–15, gives local freeness and the dual for a level `n ≥ N`. A clause would close it: `G[p^n] ⊆ G[p^{n+1}]` induces a surjection `ω_{G[p^{n+1}]} → ω_{G[p^n]}` of locally free modules of the same rank, hence an isomorphism.

## N02 — Untouched text: A6.40's needs line omits what its route and second Check use

Carried. The route uses A1.8 for the spreading step and the second Check forms a quotient by A3.3; adding "A1.8, A3.3 (Check only)" to "A3.2, A3.4, A6.25" would fix it.

## N03 — Untouched text: in A6.40, "it is integral" (line 4006) can be read as referring to the cokernel

Carried. Writing "`S` is integral" would fix it.

## N04 — A6.39a gives no locator for the name or for the convention that index `m` means `M_λ^{⊗m}`

The statements are derived from A2.2, A2.6, A6.38 and A6.39, so nothing is unsupported, but a reader cannot see that the index is the literature's. The elliptic case is Bruinier–Howard–Kudla–Rapoport–Yang, Definition 5.1.1 (the diagonal restriction of the Poincaré pullback, to the power `m`, times `π^*ω^k`), which ModularCurvesPartII §18.1 already cites; a pointer to it in the elliptic Check would do.

## Previous findings

- The previous report (of `559db08`) had no finding and no small correction; its verdict was accepted.
- Its N01, N02, N03 — not repaired, in untouched text; written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A6.39a definition and Mumford map of `M_λ^{⊗m}` | `λ = φ_L` locally; `g = 0`; `g = 1`, `L = O(0)` | `(id, φ_L)^*P = [2]^*L ⊗ L^{-2}`, class `2[L]`; `φ_{M^m} = 2mλ`, degree `(2m)^{2g}`; `g = 0`: all `O_S`; `g = 1`: degree `2m` | holds; agrees with A2.6 (`φ_M = 2λ`) | none |
| (1) zero section and inversion | `e^*`, `[−1]^*` | `e^*M_λ ≅ O_S` by rigidification; `(−1, −λ)^*P = (id, λ)^*(−1 × −1)^*P ≅ M_λ`; `π ∘ [−1] = π` | holds | none |
| (3) isomorphisms; `f = [−1]` | `f^∨ μ f = λ`; `f = [−1]`, `k` odd, `g = 1` | `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` gives `f^*M_μ ≅ M_λ`; `det([−1]^*) = (−1)^g`, factor `(−1)^{gk} = −1`; rigidified isomorphisms unique since `π_*O_A = O_S` | holds; agrees with A6.39 second Check | none |
| (4) `ℤ²`-graded algebra | `k = m = 0`; `g = 0` | `𝒥_{0,0} = O_A`, degree-zero part `H⁰(S, O_S)`; `g = 0`: `H⁰(S, O_S)[t^{±1}, u^{±1}]` | holds; no sign, symmetry of `N ⊗ N` is the identity | none |
| (5) products | `E × E′` | `P_{A×B} = P_A ⊠ P_B`, `M_{λ×μ} = M_λ ⊠ M_μ`, `λ_H = ω_E ⊗ ω_{E′}`; bidegree `(2m, 2m)` | holds | none |
| Check 2: rank `(2m)^g`; `m^g` for a representative; no sections for `m ≤ −1` | `g = 1`, `m = 1, 2`; `g = 2`, `m = 1`; `m = −1`, `g = 1` | `χ = √deg(2mλ) = (2m)^g`: `2, 4`; `4`; with `φ_L = λ`: `m^g`; `deg N^{−1} = −2 < 0`, `(N^{g−1}·D) = −(N^g) < 0` against A2.7 | true | none |
| Check 3: elliptic curves | `𝒫 = O(Δ − 0×E − E×0)`, pullback by `x ↦ (x, −x)` | `λ_E^can = j_E ∘ [−1]` (Conventions, line 118); degree `#E[2] − 1 − 1 = 4 − 2 = 2`; `𝒥_{0,m}` degree `2m`, `h⁰ = 2m` for `m ≥ 1` | true; equals BHKRY Definition 5.1.1 (`J_{0,1} ≅ Q²`) and ModularCurvesPartII §18.1 item 2 | none |
| Check 4: `E × E′` | `m = 1`; `m = 0`; `m = −1` | `m = 1`: `2·2 = 4 = 4m²`; `m = 0`: rank `1` against `0`; `m = −1`: rank `0` against `4` | true for `m ≥ 1` only | C01 |
| Downstream-consumers line (line 4737) | ModularCurvesPartII §18.1 item 2 and its needs line | §18.1 says its `𝒥_{k,m}` are those of §A6.39a for `(E, λ_E^can)`, and needs §§A2.2, A5.3, A6.38, A6.39a | true | none |
| Scope sentence (line 4831) | against A6.39a | "weight and index laws" are item 4 | true | none |

The rows for the untouched statements stand as in the previous review, of `559db08`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.39a (elliptic Check) | ModularCurves §2.4 | yes (main, line 1677) | yes: the normalized Poincaré bundle on `E ×_S E` and `j_E(a) = O([a] − [0])` | the needs line cites it through A2.2, whose elliptic comparison names it |

- Source locators checked against the text: 1, for the comparison only (BHKRY, Definition 5.1.1 and the isomorphisms before it, printed pp. 69–70: `BHKRY` text lines 3098–3119); the changed passage itself carries no source locator (N04).
- Internal sections opened for A6.39a: A2.2 (duality of products, elliptic comparison, `f^∨`), A2.3, A2.4 (`deg φ_L = χ(L)²`, base change of `π_*L`), A2.5, A2.6 (symmetry, `φ_M = 2λ`, étale-local representatives, base change), A2.7, A6.38, A6.39(1) and (3); each states what A6.39a takes from it.
- Cross-roadmap citations resolved: ModularCurves §2.4 on main; ModularCurvesPartII §18.1, its Scope paragraph and its A6 contract line at this head, which agree with A6.39a.
- Files changed outside the folder since `559db08`: six READMEs, all in folders the pull request owns; only ModularCurvesPartII mentions this roadmap, and its three changed passages are true of A6.39a, A2.2 and A6.38.
- Title and description: read against the head from the pull request itself (head `3f8e358`): 63 sections in 17 table rows counted, 15 in this folder's row, A6.39a among them; no sentence contradicted; C02 is the one thing left unstated.
- Dependency check: `depcheck: 37 roadmaps, 147 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form. Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`; the diff changes no Lean line, and A6.39a's names are proposed names in prose.
- Change against the base: 0 headings removed, 18 added; the 7 layers of the base kept, Layer A7 added; 0 Lean declarations added, removed or restated.

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, ArakelovGeometryAndAbelianHeights; nothing shared. The line bundles of Siegel–Jacobi forms have one owner, here: ModularCurvesPartII §18.1 takes its elliptic case from A6.39a and owns only the description by transformation laws; no other roadmap, on main or open, states them. The open pull request that is part 5 of this one adds the same text (C02); the pin bump and the core-roadmaps marking merge cleanly with this head; no cited id is dropped by an open pull request.

Source independence: changed passages only; 3 passages compared with 1 source (BHKRY §5.1), none shared; the changed passage has no source locator of its own; the diff adds, removes or reorders no layer, so the arrangement stands as compared in the previous reviews (independent).

Research link: Layer A7 states Deligne's 1-motives and their Hodge realization (Deligne 1974, §10) and the abelian variety of a positive polarized 1-motive, which PELModuliPartII §10.2 uses for the boundary charts of unitary Shimura varieties after Bruinier–Howard–Kudla–Rapoport–Yang, and ShimuraCompactifications for Mumford's construction after Faltings–Chai 1990. Rests on the README's downstream consumers and those sections.

## Not verifiable

- Faltings–Chai I, Definition 2.3 and Remark 2.4, p. 8; Messing, Lecture Notes in Math. 264, Chapter V, Theorem 1.6; Berthelot–Breen–Messing, Lecture Notes in Math. 930, 3.3.6 and 3.3.10: paywalled volumes, as in the previous reviews.
- The seeded-sample targets lie in text the change does not touch (Layers A2, A4 and A6 outside A6.39a) and were not re-read in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
