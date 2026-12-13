# Review of GeometricSatakeAndFusion (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `66d1f26`. The folder's text is the one the previous review read; what moved since is its supplier AdicCoefficientsAndComparisons, so the 13 rewritten *Needs:* lines were resolved again against that README at this head (§§L0.1–L0.4, L0.6, L1.1, L3.1, L3.2, L3.5 all exist and state what the citing sections use), the two seeded targets lying in changed sections (§§1.3 and 1.12) were read in FS at their locators, the dependency check is clean and `Suggested.lean` elaborates. No finding. Accepted with two small corrections (one on untouched text) and two format notes (one on untouched text), none blocking; one source error in FS is recorded, and the human reviewers have one licence question carried over.

## C01 — §1.10 uses the comparison functor, but its rewritten *Needs:* line cites only the section that constructs `X◇`

A reader who follows the citation for "the L1/L3 comparison" in the text of §1.10 (line 1134) lands on a section with no comparison functor. The rewritten line (line 1148) cites AdicCoefficientsAndComparisons §L1.1, and at this head §L1.1 ("The v-sheaf of a scheme of characteristic `p`") constructs only `X ↦ X◇` and its perfection invariance, although its tag reads `char-p-scheme-diamond-and-comparison-functor`. The functor `c_X*` is §L1.4 ("The comparison functor"). Nothing is unowned, since the cited §§L3.1, L3.2 and L3.5 state their theorems about `c_X*`. Adding "AdicCoefficientsAndComparisons §L1.4" to the line at 1148 would make it name what the text uses. This was raised in the previous review and the line is unchanged.

## C02 — Untouched text: the two GS0 Dependencies paragraphs omit AdicCoefficientsAndComparisons, which §§0.1, 0.3, 0.6 and 0.28 cite

In the README, Layer GS0, the Dependencies paragraphs at lines 426 and 960 do not name AdicCoefficientsAndComparisons, while §§0.1, 0.3 and 0.6 (lines 132, 182, 251) and §0.28 (line 688) cite its §L1.1. The layer-level record so misses an edge the section-level lines carry. It was so on `main`, and the change does not affect it; a separate pull request could append "AdicCoefficientsAndComparisons §L1.1" to both paragraphs.

## N01 — The rewritten lines mix the new section ids with layer-plus-tag citations of other roadmaps

The same lines still cite DiamondsAndVStacks as "D6, `pre-adic-topological-comparison`" and "D6, `pre-adic-diamondification`", and VStackSheavesAndLisseCategories as "VS1, `hyperbolic-localization`" and the like (§VS1.4 at this head; "VS0, `artin-v-stack-definition`" is §VS0.1). Naming those sections by id would match the form the change adopts.

## N02 — Untouched text: in §1.3 the shriek of `R(q⁻)^!` fell outside its code span

In the README, §1.3, line 1007, the second formula for the constant term reads `R(p⁻)_*R(q⁻)` followed by a bare "!", so the exceptional pullback of FS Corollary VI.3.5 displays as an ordinary pullback and an exclamation mark. Writing `R(p⁻)_*R(q⁻)^!` inside the span would fix it; it is so on `main`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Rewritten *Needs:* lines (13) against the merge base | Diff read line by line; old tags mapped to the headings that carry them at this head | 13 of 13: same items, same order; tags → L0.1–L0.4, L0.6, L1.1, L3.1, L3.2, L3.5 | No item lost or added | — |
| ACC §L1.1 `X◇`, cited by §§0.1, 0.3, 0.6, 0.28, 1.10 | `X=Spec 𝔽_p[t]`, its perfection, affinoid perfectoid `S` | `X◇(S)=𝒪(S)`; perfection: compatible `p`-power roots in `𝒪(S)` `=𝒪(S)`, Frobenius bijective | `X_perf◇≅X◇`; no `c_X*` in §L1.1 | C01 |
| ACC §L1.4 `c_X*` (reached through L3) | `X=Spec k̄` | Stalk of `c_X*A` at `Spd C→X◇` = stalk of `A` at `Spec C→X`; `c*Λ=Λ` | The functor §1.10 uses | C01 |
| ACC §L3.5, cited by §§1.10, 1.12, 2.6, 2.12 | `f`: two points → point; open immersion `j`; `S_λ∩Gr_μ` perfected affine of finite type | `c*Rf_!Λ=Λ²=R(f◇)_!c*Λ`; `c*j_!=j◇_!c*`; perfections admitted by the statement | Covers `RΓ_c(S_λ∩Gr_μ)` of FS VI.7.4 | — |
| ACC §L3.2, cited by §§1.10, 1.11, 2.12 | `X=Spec k̄`, `Λ=ℤ/ℓ` | Both sides `D(Λ)`; unit `A→Rc_*c*A` iso | Fully faithful | — |
| ACC §L3.1, cited by §§1.10, 1.11, 2.12 | Point; `f:Y→X` | `c*(Λ⊗Λ)=Λ=c*Λ⊗c*Λ`; `(f◇)*c_X*≅c_Y*f*` | Monoidal, pullback-compatible | — |
| ACC §§L0.1–L0.4, cited by §§1.3, 1.6 | `Λ=ℤ_ℓ`, `I=(ℓ)`; `I=0` | `ℤ/ℓ` derived complete: in; discrete `ℚ_ℓ`: completion 0, out; `I=0` the torsion case | "prime-to-p first, adic by limit" matches | — |
| ACC §L0.6, cited by §§2.2, 4.7 | Rank-one lattice; `ℤ/ℓ` | `End=ℤ_ℓ⊗ℚ_ℓ=ℚ_ℓ`; `ℤ/ℓ⊗ℚ_ℓ=0` | Hom ⊗ ℚ_ℓ as §4.7 uses | — |
| §1.3 constant term (seeded) | FS Prop. VI.3.1 (p. 202), Cor. VI.3.5 (p. 205); `G=T` | FS: `R(p⁻)_*R(q⁻)^!→R(p⁺)_!(q⁺)*` iso on bounded monodromic; `G=T`: all four maps identities, `CT=id` | Supported; hypotheses (split, bounded, monodromic) present | N02 |
| §1.3 Check 3, coincident `G_m` legs `(1,0)` | Point of `Div²` with one untilt of multiplicity 2 | Lattice `ξ¹·ξ⁰=ξ¹`: local label 1 = `Σμ_i`; weighting by multiplicity gives 2 | README true; FS's parenthesis on p. 202 is not | Source issue |
| §1.3 Check 2, `PGL₂` minuscule | `Gr_μ=ℙ¹`, `S_λ∩ℙ¹` = point or `𝔸¹` | `RΓ_c(pt)[1]`: degree −1 = `⟨2ρ,λ⟩`; `RΓ_c(𝔸¹)[1]`: degree 1 = `⟨2ρ,λ⟩`; rank one each after shift | True | — |
| §1.12 statement (seeded) | FS Prop. VI.7.2 (p. 216), Lemma VI.7.3 (pp. 216–217), Prop. VI.7.4 (pp. 217–219) | FS: pullback to Gr fully faithful on Perv; `RHom(A,B)∈D^{≥0}`; `CT_B[deg]` t-exact, conservative; pullback in `S` t-exact | Supported as written; `G` split for `CT_B`, as README's standing hypothesis | — |
| §1.12 route, "FS 7.3" | `f`: `𝔸¹→pt` with zero section; `A=Λ` | `H⁰(Rf_*Λ)=Λ=H⁰(Λ)`; needs `A∈D^{≥0}` (README's "connective range") | Agrees with Lemma VI.7.3 | — |
| Headlines: integral Satake equivalence, Zhu's rational Witt equivalence, trace comparison | Unchanged; module docstring | Docstring names each not statable with the missing carriers; file declares nothing | As on `main` | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§0.1, 0.3, 0.6, 0.28, 1.10 | AdicCoefficientsAndComparisons §L1.1 | yes, at this head | yes: `X◇`, `X_perf◇≅X◇` | for §1.10 also §L1.4 (C01) |
| §§1.3, 1.6 | AdicCoefficientsAndComparisons §§L0.1–L0.4 | yes | yes: adic category, limit, `⊗̂`, six operations | — |
| §§2.2, 4.7 | AdicCoefficientsAndComparisons §L0.6 | yes | yes: rational lattice category | — |
| §§1.10, 1.12, 2.6, 2.12 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: `c_X*Rf_!≅R(f◇)_!c_Y*`, perfections allowed | its *Needs:* gained §L2.11 since the last review; statement unchanged |
| §§1.10, 1.11, 2.12 | AdicCoefficientsAndComparisons §L3.2 | yes | yes: full faithfulness of `c_X*` | — |
| §§1.10, 1.11, 2.12 | AdicCoefficientsAndComparisons §L3.1 | yes | yes: monoidality, pullback commutation | — |
| §§0.1, 0.3, 0.6 | DiamondsAndVStacks D6, `pre-adic-topological-comparison` | yes, `main` (labelled unit) | yes: `|X◇|→|X|` | N01 |
| §§0.6, 0.28 | DiamondsAndVStacks D6, `pre-adic-diamondification` | yes, `main` (labelled unit) | yes | N01 |
| §0.1 | RelativeFarguesFontaine §§3.5, 3.7–3.8, 7.6 | yes, at this head | yes: Cartier products, descent, `B⁺_D`, torsor descent | — |
| §0.3 | RelativeFarguesFontaine §§7.0–7.6 | yes | yes: modifications and gluing of torsors | — |
| §0.1 | ReductiveGroupsPartII RG2.3 | yes, `main` | yes: integral models | — |
| §§0.6, 1.3 | ReductiveGroupsPartII RG2.4 | yes | yes: RG2.4.4 Cartan and Iwasawa | — |
| §§0.6, 2.2 | DiamondSixOperations §S2.4 | yes | yes: properties of `Rf_!` | — |
| §1.6 | DiamondSixOperations §S5.5 | yes | yes: smooth analytic maps | — |
| §1.3 | VStackSheavesAndLisseCategories VS0 (`artin-v-stack-definition`), VS1 (`hyperbolic-localization`, `braden-theorem`, `hyperbolic-base-change-duality-and-ula`) | §VS0.1; §VS1.4, at this head | yes: Artin v-stacks; hyperbolic localization, Braden, base change, duality, ULA | N01 |
| §1.6 | VStackSheavesAndLisseCategories VS1 | yes | yes (layer citation) | — |
| §§1.11, 1.12, 2.2 | EtaleDualityAndPerverseSheaves §§2.1–2.4, §2.2 | yes, at this head | yes: hearts, recollement, torsion coefficients | — |
| §1.10 | EtaleDualityAndPerverseSheaves §2.2 | yes | yes: t-exactness and recollement | — |
| §1.12 | EtaleDualityAndPerverseSheaves §2.7 | yes | yes: smooth pullback, perverse t-exactness | — |
| §2.6 | EtaleDualityAndPerverseSheaves §2.12 | yes | yes: proper semismall pushforward | — |
| §1.11 | EnhancedDerivedSheaves §E0.4, §§E5:presentability.1–E5:presentability.2 | yes, at this head | yes: stability, presentability | — |
| §0.28 | SchemeAndStackFoundations §§0.9, 0.24–0.26, 1.5–1.6, 1.13–1.17 | yes, `main` | yes: perfection, pfp, quotients, torsors | — |
| §4.7 | MotivesAndAlgebraicCycles §§6.1–6.2 | yes, `main` | yes: neutral fibre reconstruction | — |

- Previous review (accepted, no finding): its C01 is not repaired (the line at 1148 is unchanged; raised again as C01), its C02 lies in untouched text (C02 again), its N01 stands (N01). The folder has no change since the head it read; among the suppliers only AdicCoefficientsAndComparisons changed, in its L2 sections and in *Needs:* lines, and none of the cited statements moved.
- The record: no heading removed or added since the merge base, no layer id changes subject, only the 13 *Needs:* lines differ. No id of this roadmap is dropped, and no id cited here is defined only by another open revision; the one other open pull request on this folder merges cleanly.
- Source locators read: 6 (FS Proposition VI.3.1, Lemma VI.3.3, Corollary VI.3.5, Proposition VI.7.2, Lemma VI.7.3, Proposition VI.7.4; printed pages 202–205 and 216–219, inside the cited ranges). The other thirteen seeded targets lie neither in the changed text nor in text it affects.
- Cross-roadmap citations resolved: every item of the 13 changed lines, at this head for the folders the pull request changes and on `main` for the rest. Library names in those lines (`Module.Projective`, `Module.Finite`, `CategoryTheory.Triangulated.TStructure`) are Mathlib's, unchanged.
- Dependency check: `depcheck: 29 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. The pull request's 87 changed files are READMEs of folders it owns; nothing else is changed.
- Elaboration of `TauCetiRoadmap/GeometricSatakeAndFusion/Suggested.lean`: exit 0, no message; the file is unchanged and declares nothing, so the `#check` inventory and the one-tactic probe have no candidates.
- Downstream use: not run (a review of the change); the change alters no statement and no interface. The pull request's text: no sentence about this folder is contradicted; the general sentence on *Needs:* citations covers the 13 lines, and "87 READMEs" agrees with the diff.

Overlap check: read HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentration, SheafTheoreticSmithTheory; nothing shared. The first three consume this roadmap's sections by name; SheafTheoreticSmithTheory cites §0.29 and owns its own loop geometry. The change moves no ownership.

Source independence: changed passages only. The 13 changed passages are lists of roadmap citations and carry no source wording; the prose of §§1.3 and 1.12 was set beside FS VI.3.1–VI.3.5 and VI.7.2–VI.7.4 (2 passages, 1 source): none shared beyond standard terms. Largest share FS, 78 of 147 locators. The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence over the Fargues–Fontaine curve (FS, 2021, Ch. VI) and Zhu's Witt-vector Satake equivalence (Zhu, 2014), with Bhatt–Scholze projectivity (BS, 2015) in GS0; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README summary and FS Ch. VI.

## Not verifiable

- none

## Source issues

- **Error** in FS at the paragraph before Proposition VI.3.1, p. 202: the source says the function (VI.3.1) at a geometric point is the sum of the local labels weighted by the multiplicity of each untilt; it should be the unweighted sum of the local labels, which already equals the sum of the `μ_i`; affects nothing.

## For the human reviewers

- Licence (carried over, untouched by this change): the README's link for GL (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`; that host has not been confirmed as an author's page. An earlier review read the same text as arXiv:2204.05526v1.
