# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at 0310cfa)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `d7bbadb`, with the pull request's title and description read against this head. Accepted: there is no finding. The two small corrections of the previous review are repaired: the overview now says what the quasi-Kisin modules are, the overview and 3.3a set the name apart from the quasi-Kisin modules of Moon and of Du–Liu–Moon–Shimizu with locators that I checked in both texts, and the last "value-field module" in the supplier's §5.7 is replaced, so the description's count of 30 is now exact. There are two format notes, neither blocking. Whether to keep a name that the literature uses for another object is left to the human reviewers.

## N01 — The gloss added to the overview writes `W(ℂ_p^♭)` where the overview's prime is `ℓ`

In the overview (`README.md`, line 30) the new sentence uses `ℂ_p`, while every other sentence of the overview speaks of the prime `ℓ` ("at a place above `ℓ`"); `p` is introduced only in the Conventions, and `p = ℓ` is said in Layer 6. Writing `W(ℂ_ℓ^♭)` here, or adding "(with `p = ℓ`)", would keep the overview readable cold.

## N02 — Untouched text: the *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) without a locator

In `README.md`, 4.4 (line 1178) and 6.1 (line 1525). Carried from the previous review; the section or page each draws on would let a reader find it. For a separate pull request.

## Deferred findings

- D01 — resolved: the *Origin* line of CrystallineRepresentationsAndKisinModules §5.7 now reads "here for the quasi-Kisin module of a Kummer chart"; "value-field module" occurs 0 times at this head.

## Previous findings

The previous review had no finding (no R01); its other remarks are accounted for here.

- C01 — repaired: overview, "The name is not used in the sense of Moon and of Du, Liu, Moon and Shimizu, whose quasi-Kisin modules carry a Frobenius endomorphism of finite `E`-height"; 3.3a says the same with Definitions 2.2 and 4.1.
- C02 — repaired (deferred as D01, settled in the supplier's folder): §5.7 *Origin* reads "quasi-Kisin module"; base 30 occurrences of the old name, head 0, as the description now says.
- N01 — not repaired: 4.4 and 6.1 still cite "Bloch and Kato (1990)" with no section or page; untouched text, N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Overview gloss: quasi-Kisin modules are submodules of `W(ℂ_p^♭) ⊗ L` on which every equivariant `A_inf`-linear map to `B_dR` has values in the value field | 3.3a definition of form and of `𝒩(L)`; supplier §5.6 definition of form, `M(L)`, `N(L) = M(L)^𝒦` | form = `A_inf`-linear `𝕎 ⊗ L → B_dR`, equivariant for `Γ′`; `𝒩(L) ⊆ 𝒩_A(L) ⊆ 𝕎 ⊗ L` with `μ(x) ∈ 𝒦₀`; `N(L) ⊆ M(L) ⊆ W(C♭) ⊗ L` with `λ(x) ∈ 𝒦_0` | agrees with both definitions |
| 3.3a: Moon (2019), Definition 2.2: quasi-Kisin modules carry a Frobenius of finite `E`-height | Moon2021 line 111 (arXiv:1808.01580v2, dated 29 Aug 2019, printed p. 4) | f.g. projective module over `R₀[[u]]`, `φ`-semilinear endomorphism, cokernel of linearisation killed by `E(u)` (height 1) | locator, year and content right |
| 3.3a: Du, Liu, Moon, Shimizu (2024), Definition 4.1: the same | DuLiuMoonShimizu2024 line 1571 (arXiv:2203.03444v2, dated 2 Feb 2024, printed p. 32) | f.g. saturated module, `φ`-semilinear endomorphism of `E`-height ≤ `r`, plus a connection | locator, year and content right |
| The repair changes nothing else in this folder | base README with the name replaced, diffed against the head | 4 hunks: overview gloss and sentence; sentence of 3.3a; two References entries; `Suggested.lean` identical | true |
| Description: "in the 30 places where it occurs" | occurrences across line breaks, any case, in the four changed files | base 11 + 14 + 3 + 2 = 30; head 0 | true |
| Description: supplier text is main's "except in 5.6 … and in the two new references"; Lean: "only the module docstring changes" | same revert diff on the supplier README and the family index; Lean diff | supplier: §5.6 (emphasis, one sentence reworded, one added) and two references; index: empty; Lean: 3 docstring lines | true |
| Supplier order | dependency check | `depcheck: 22 roadmaps, 101 edges, 0 problem(s)` | no UPWARD, no CYCLE |

The rows of the previous review for untouched statements stand as in that review, of `d7bbadb`.

- Source locators checked against the text: 2 (Moon, Definition 2.2; Du–Liu–Moon–Shimizu, Definition 4.1), both right. Of the seeded sample no target meets the changed passages (3.3a is not in this round's sample but was read in full where it changed).
- Library declarations opened: none (the diff touches no Lean; `Suggested.lean` declares nothing, so there is no `#check` comparison and no one-tactic probe).
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules §§5.6, 5.7, 5.8 (h) as the changed passages and the description use them.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. The worker's automatic checks all passed.
- Changes of the pull request outside its three ShortGRH locations (this folder, CrystallineRepresentationsAndKisinModules, the family index): none.
- Title and description read against this head: every sentence about this folder holds; no small correction.
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, IdelicReciprocityCountsAndCyclotomicClassGroups; `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here, `𝒩(L)` is owned here (3.3a); nothing else shared.

Source independence: changed passages only: 3 passages (the overview gloss, the overview sentence, the sentence of 3.3a) compared with 2 sources (Moon2021, DuLiuMoonShimizu2024), none shared; largest share [ShortProof], as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the congruence argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Rests on the README's overview and references.

## Not verifiable

- The supplier's sentence, repeated in the description, that for `L = ℤ_p(1)` the image `φ(N(L))` is not contained in `N(L)`: it belongs to CrystallineRepresentationsAndKisinModules §5.6 and was not computed here; this folder does not assert it.
- The description's claim that "value-field module" occurs nowhere in the literature: not searched; it does not bear on this folder.
- Bloch–Kato (1990), cited without a locator in 4.4 and 6.1: not opened.
- The seeded-sample targets (1.4, 1.5, 2.1, 2.2, 2.4, 2.6, 3.3, 3.6, 4.3, 4.4, 4.7, 5.1, 5.3, 5.4, 6.1): untouched text, not re-checked in this incremental re-review.

## Source issues

- none

## For the human reviewers

- Naming: "quasi-Kisin module" is used by Moon (arXiv:1808.01580, Definition 2.2) and Du–Liu–Moon–Shimizu (arXiv:2203.03444, Definition 4.1) for Frobenius modules over `R₀[[u]]`; the README now disclaims that sense (overview, 3.3a). Whether to keep the name is yours.
- Scope: 45 lines of `README.md` carry locators into [ShortProof], an unrefereed Lean repository at a pinned commit; most *Origin* lines read "particular to this proof".
- Not tested: [ShortProof] has the largest share of the locators; the previous review read two of its files, and wording and arrangement were not compared with the rest.
