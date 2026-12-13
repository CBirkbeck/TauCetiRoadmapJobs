# Review of GeometricSatakeAndFusion (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `66d1f26`. The change rewrites 13 *Needs:* lines so that their citations of AdicCoefficientsAndComparisons name section ids (§§L0.1–L0.4, L0.6, L1.1, L3.1, L3.2, L3.5) in place of layer-plus-tag citations. Each id was checked against that README at this head, and each line keeps every item it had, in order. No finding: every cited section exists, holds the target its old tag named, and states what the citing section uses; the dependency check is clean; `Suggested.lean` is unchanged and elaborates; the seeded target that lies in the changed text (§0.3) was read again in FS and SW. Accepted with two small corrections (one on untouched text) and one format note, none blocking; the human reviewers have one licence question carried over from the last review, which this change does not touch.

## C01 — §1.10 uses the comparison functor, but its rewritten *Needs:* line cites only the section that constructs `X◇`

Someone who follows the citation for "the L1/L3 comparison" in the text of §1.10 (line 1134) lands on a section with no comparison functor. The rewritten line (line 1148) cites AdicCoefficientsAndComparisons §L1.1. At this head §L1.1 ("The v-sheaf of a scheme of characteristic `p`") constructs only `X ↦ X◇` with its perfection invariance, even though its tag reads `char-p-scheme-diamond-and-comparison-functor`. The functor `c_X*` itself is §L1.4 ("The comparison functor", tag `comparison-pullback`). Nothing is unowned, because the cited §§L3.1, L3.2 and L3.5 state their theorems about `c_X*` and cite §L1.4 themselves. Adding "AdicCoefficientsAndComparisons §L1.4" to the line at 1148 would make the line name what the text uses.

## C02 — Untouched text: the two GS0 Dependencies paragraphs omit AdicCoefficientsAndComparisons, which §§0.1, 0.3, 0.6 and 0.28 cite

This is in the README, Layer GS0, in the Dependencies paragraphs at lines 426 and 960. Neither the first paragraph (for §§0.1–0.15) nor the second (for §§0.16–0.41) names AdicCoefficientsAndComparisons. Yet §§0.1, 0.3 and 0.6 (lines 132, 182, 251) and §0.28 (line 688) cite its §L1.1, so the layer-level dependency record misses an edge that the section-level lines carry. That was already so on `main`, and the change does not affect it. A separate pull request could append "AdicCoefficientsAndComparisons §L1.1" to both paragraphs.

## N01 — The rewritten lines mix the new section ids with old layer-plus-tag citations of other roadmaps

The same lines still cite DiamondsAndVStacks as "D6, `pre-adic-topological-comparison`" and "D6, `pre-adic-diamondification`" (§§D6.8 and D6.6), and VStackSheavesAndLisseCategories as "VS1, `hyperbolic-localization`" and similar (§VS1.4). Naming those sections by id would match the form the change adopts. This is form only.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Rewritten *Needs:* lines (13) against the merge base | Item lists parsed line by line; old tags mapped to the ids that carry them | 13 of 13 lines: same items, same order; tags → L0.1–L0.4, L0.6, L1.1, L3.1, L3.2, L3.5 | No item lost or added | — |
| ACC §L1.1 `X◇`, cited by §§0.1, 0.3, 0.6, 0.28, 1.10 | `X=Spec 𝔽_p[t]` and its perfection, affinoid perfectoid `S` | `X◇(S)=𝒪(S)`; `X_perf◇(S)`: compatible `p`-power roots in `𝒪(S)`, `=𝒪(S)` as Frobenius is bijective | `X_perf◇≅X◇` holds; no `c_X*` in §L1.1 | C01 |
| ACC §L1.4 `c_X*` (reached through L3) | `X=Spec k̄`, geometric point | Stalk of `c_X*A` at `Spd C→X◇` = stalk of `A` at `Spec C→X`; `c*Λ=Λ` | Supplies the functor §1.10 uses | C01 |
| ACC §L3.5, cited by §§1.10, 1.12, 2.6, 2.12 | `f`: two points → one; open immersion `j` | `c*Rf_!Λ=Λ²=R(f◇)_!c*Λ`; `c*j_!=j◇_!c*` (extension by zero) | Direction `c_X*Rf_!→R(f◇)_!c_Y*` is the one §2.6 needs | — |
| ACC §L3.2, cited by §§1.10, 1.11, 2.12 | `X=Spec k̄`; `Λ=ℤ/ℓ` | Both sides `D(Λ)`; `c*` the identity, unit `A→Rc_*c*A` iso | Fully faithful | — |
| ACC §L3.1, cited by §§1.10, 1.11, 2.12 | Point; pullback along `f:Y→X` | `c*(Λ⊗Λ)=Λ=c*Λ⊗c*Λ`; `(f◇)*c_X*≅c_Y*f*` | Monoidal and pullback-compatible | — |
| ACC §§L0.1–L0.4, cited by §§1.3, 1.6 | `Λ=ℤ_ℓ`, `I=(ℓ)`, geometric point | `ℤ/ℓ` derived complete: in; discrete `ℚ_ℓ`: completion 0, out; `I=0` gives the discrete case §1.6 starts from | Matches "prime-to-p, then adic by limit" | — |
| ACC §L0.6, cited by §§2.2, 4.7 | Rank-one lattice; `ℤ/ℓ` | `End=ℤ_ℓ⊗ℚ_ℓ=ℚ_ℓ`; `ℤ/ℓ⊗ℚ_ℓ=0`, torsion object becomes 0 | §4.7's "Hom ⊗ Q̄_ℓ" is this, base-changed | — |
| §0.3 definition (seeded) | FS Def. VI.1.8 (p. 193), Prop. VI.1.9 (p. 194); trivial `G` | FS: torsor on `B⁺` with `B`-trivialization, small v-sheaf, étale iso with `LG/L⁺G`. `G=1`: one point both sides | Supported as written | — |
| §0.3 Check 1, `G_m` discrete | SW Prop. 21.1.3 (pp. 191–192); generic fibre | Special: étale scheme for `π₁(G_m)_I=ℤ`. Generic: `B_dR^×/B_dR^{+×}=ℤ` by `ξ`-valuation | True | — |
| §0.3 Check 2, `GL₂`, `(1,0)` | Over `Spd C`; over `W(k̄)` | Colength-one `ξΛ₀⊂Λ⊂Λ₀` ↔ lines in `C²`: `ℙ¹`; with `p`: lines in `k̄²`, perfected `ℙ¹` | True | — |
| §0.3 Check 3, trivial automorphisms | Unit modification | `φ|_B=id`, `B⁺→B` injective, so `φ=id`; in Hck the automorphisms `(h,h)`, `h∈L⁺G` | True | — |
| §0.3 locator ranges | FS VI.2.2–VI.2.3 (p. 197), VI.2.6 (p. 200); section opens p. 196 | "pp. 196–200" covers them; FS PDF page = printed page; SW PDF = printed + 10 | Correct | — |
| Headline: normalized integral Satake equivalence | Unchanged; module docstring | Docstring names it not statable (Hecke v-stacks, Satake categories absent); file declares nothing | As on `main` | — |
| Headlines: Zhu's rational Witt equivalence; trace comparison | Unchanged; module docstring | Both named not statable, with the missing carriers | As on `main` | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§0.1, 0.3, 0.6, 0.28, 1.10 | AdicCoefficientsAndComparisons §L1.1 | yes, at this head | yes: `X◇`, `X_perf◇≅X◇` | for §1.10 also §L1.4 (C01) |
| §§1.3, 1.6 | AdicCoefficientsAndComparisons §§L0.1–L0.4 | yes | yes: adic category, limit, `⊗̂`, six operations | — |
| §§2.2, 4.7 | AdicCoefficientsAndComparisons §L0.6 | yes | yes: rational lattice category, Hom ⊗ ℚ_ℓ | — |
| §§1.10, 1.12, 2.6, 2.12 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: `c_X*Rf_!≅R(f◇)_!c_Y*`, perfections allowed | — |
| §§1.10, 1.11, 2.12 | AdicCoefficientsAndComparisons §L3.2 | yes | yes: full faithfulness of `c_X*` | — |
| §§1.10, 1.11, 2.12 | AdicCoefficientsAndComparisons §L3.1 | yes | yes: monoidality, pullback commutation | — |
| §§0.1, 0.3, 0.6 | DiamondsAndVStacks D6, `pre-adic-topological-comparison` | §D6.8 | yes: `|X◇|→|X|` | N01 |
| §§0.6, 0.28 | DiamondsAndVStacks D6, `pre-adic-diamondification` | §D6.6 | yes | N01 |
| §0.1 | RelativeFarguesFontaine §§3.5, 3.7–3.8, 7.6 | yes, at this head | yes: Cartier products, descent, `B⁺_D`, torsor descent | — |
| §0.3 | RelativeFarguesFontaine §§7.0–7.6 | yes | yes: modifications and gluing of torsors | — |
| §0.1 | ReductiveGroupsPartII RG2.3 | yes, `main` | yes: integral models | — |
| §§0.6, 1.3 | ReductiveGroupsPartII RG2.4 | yes | yes: RG2.4.4 Cartan and Iwasawa | — |
| §§0.6, 2.2 | DiamondSixOperations §S2.4 | yes | yes: properties of `Rf_!` | — |
| §1.6 | DiamondSixOperations §S5.5 | yes | yes: smooth analytic maps | — |
| §1.3 | VStackSheavesAndLisseCategories VS0 (`artin-v-stack-definition`), VS1 (`hyperbolic-localization`, `braden-theorem`, `hyperbolic-base-change-duality-and-ula`) | VS0.1; VS1.4, at this head | yes: Artin v-stacks; hyperbolic localization, Braden, base change, duality, ULA | N01 |
| §1.6 | VStackSheavesAndLisseCategories VS1 | yes | yes (layer: congruence filtrations, continuity) | — |
| §§1.11, 1.12, 2.2 | EtaleDualityAndPerverseSheaves §§2.1–2.4, §2.2 | yes, at this head | yes: hearts, recollement, torsion coefficients | — |
| §1.10 | EtaleDualityAndPerverseSheaves §2.2 | yes, at this head | yes: t-exact functors (BBD 1.3.17), recollement with `ker j* = ess.im i_*` (BBD 1.4.3) | citation unchanged within the changed line; its étale instance is for schemes over a field, so the fibres over Spd `O_C` use the abstract recollement |
| §1.12 | EtaleDualityAndPerverseSheaves §2.7 | yes | yes: smooth pullback, perverse t-exactness | — |
| §2.6 | EtaleDualityAndPerverseSheaves §2.12 | yes | yes: proper semismall pushforward | — |
| §1.11 | EnhancedDerivedSheaves §E0.4, §§E5:presentability.1–.2 | yes, at this head | yes: stability, compact generation, presentability | — |
| §0.28 | SchemeAndStackFoundations §§0.9, 0.24–0.26, 1.5–1.6, 1.13–1.17 | yes, `main` | yes: perfection, pfp, quotients, torsors | — |
| §4.7 | MotivesAndAlgebraicCycles §§6.1–6.2 | yes, `main` | yes: neutral fibre reconstruction | — |

- The record: comparing the merge base with this head, no heading is removed or added, no layer id changes subject, and the only changed lines are the 13 *Needs:* lines above. The overlap report shows no id of this roadmap dropped, and no id cited here that only another open revision defines. The one other open pull request on this folder merges cleanly with this one.
- Previous review (accepted, no finding): its C01 is repaired (§0.41 now reads "whose normality hypothesis holds by PR, Theorem 8.4, p. 37"); its C02 is repaired (§0.40 now covers Witt and equal-characteristic affine flags, with no restriction to `E/ℚ_p`). Both were repaired on `main`, outside this change.
- Source locators read: 6 (FS Definition VI.1.8, Proposition VI.1.9, Definition VI.2.2, Proposition VI.2.3, Definition VI.2.6; SW Proposition 21.1.3). The other fourteen seeded targets lie neither in the changed text nor in text it affects.
- Cross-roadmap citations resolved: 32 distinct items in the 13 changed lines (besides 3 Mathlib names), all found. AdicCoefficientsAndComparisons, RelativeFarguesFontaine, VStackSheavesAndLisseCategories, EtaleDualityAndPerverseSheaves and EnhancedDerivedSheaves were read at this head, the rest on `main`. Library declarations opened at the pin: `Module.Projective` (`Mathlib/Algebra/Module/Projective.lean`), `Module.Finite` (`Mathlib/RingTheory/Finiteness/Defs.lean`), `CategoryTheory.Triangulated.TStructure` (`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`).
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks, run again by hand: every counter 0 except the one for files outside the folder (set aside below). Every changed file lies in one of the 87 folders the pull request owns.
- Elaboration of `TauCetiRoadmap/GeometricSatakeAndFusion/Suggested.lean`: exit 0, no message. The file is unchanged and declares nothing, so the `#check` inventory and the one-tactic probe have no candidates.
- Downstream use: not run (a review of the change); the change alters no statement and no interface.

Overlap check: read HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentration, SheafTheoreticSmithTheory; nothing shared. The first three consume this roadmap's GS0–GS4 sections by name, and SheafTheoreticSmithTheory cites §0.29 and owns its own split-field loop geometry. The change moves no ownership.

Source independence: changed passages only. The 13 changed passages are lists of roadmap citations and carry no source wording. §0.3's prose was compared with FS VI.1.8–VI.1.9 and SW 21.1.3: no shared wording beyond standard terms ("small v-sheaf"). Largest share FS, 78 of 147 locators. The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence over the Fargues–Fontaine curve (FS, 2021, Ch. VI) and Zhu's Witt-vector Satake equivalence (Zhu, 2014), with the Bhatt–Scholze projectivity theorem (BS, 2015) in GS0. IgusaVarietiesAndTorsionConcentration consumes them for its geometric Hecke action. This rests on the README summary and FS Ch. VI.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, run by hand, flags the README files of 86 other roadmap folders. This pull request revises each of those folders itself, and each has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence (carried over, untouched by this change): the README's link for GL (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`. That host has not been confirmed as an author's page; the previous review of this roadmap read the same text as arXiv:2204.05526v1.
