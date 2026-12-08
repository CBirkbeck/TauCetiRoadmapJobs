# Review of CohomologyComparisons (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `18b4017`, so this round read the pull request's title and description against the folder's change, and re-read the folder's PadicPeriodRings citations against that roadmap as it stands at this head (it changed by 270 lines since). Accepted: no finding; every cited section still states what is cited. There are two small corrections, both to the description (it does not say that this roadmap is revised or by how much, and its migration table sends the constant embedding `K→B_dR⁺` to §7.1 only), and three format notes carried from the previous review, none blocking. One decision of the human reviewers was applied; nothing else is left for a human to decide.

## C01 — The title and description do not say that CohomologyComparisons is revised, nor how much of it changes

A reader of the title ("PadicPeriodRings: layers, numbered sections and period-functor boundaries"), of the trailer "Roadmap: PadicPeriodRings" and of the sentence "updates the affected roadmap and Suggested.lean citations" cannot tell which roadmaps on main the pull request revises; this one is named nowhere, though the pull request changes 54 lines of its README (25 insertions, 29 deletions against `e13c39f`). The change itself is as the description says of consumers in general: the citations of PadicPeriodRings are moved to the new numbers, and eight *Needs* lines (§§0.1, 0.4, 0.5, 1.5, 3.5, 4.2, 4.3, 4.5) are narrowed to the sections each item uses. One sentence is more than a renumbering: §0.5 on main said "construct its unique continuous lift `K→B_dR⁺`", and the head says "use the unique continuous lift `K→B_dR⁺` of PadicPeriodRings §3.1, transported along `C_K→C` when C is larger".

A line that would be right, in a list of the consumer roadmaps revised: "CohomologyComparisons (README, 54 lines): citations of PadicPeriodRings moved to the new section numbers and narrowed in eight *Needs* lines; §0.5 now takes the constant embedding `K→B_dR⁺` from PadicPeriodRings §3.1 instead of constructing it. No heading, statement, source locator or Lean declaration changes."

## C02 — The migration table places the constant embedding `K→B_dR⁺` at §7.1, while the head constructs it in §3.1

The table's row "§4.3 | Fixed fields | §7.1" is the only row covering old §4.3's sentence "Construct the `G_K`-fixed embedding `K→B_dR^+`" (PadicPeriodRings on main, in the paragraph of general-base period identities). At this head the construction and its uniqueness are in §3.1 ("Construct the compatible constant embedding K→B_dR^+ lifting K→C_K … prove its uniqueness"), and §7.1 only proves that "the embedding `K→B_dR^+` of §3.1 is `G_K`-fixed". A consumer translating a citation of the embedding by the table lands on §7.1; this roadmap's §0.5 cites §3.1, which is the right place. The row would be right as "§4.3 | Fixed fields; constant embedding `K→B_dR⁺` | §7.1; the embedding is constructed in §3.1".

## N01 — Four *Needs* lines are followed by a line holding only a full stop, and four headings have lost the blank line before them

Untouched since the previous review. After the *Needs* lines of §§1.5, 3.5, 4.2 and 4.5 (lines 189, 609, 710, 767) there is a line consisting of "."; the blank line is missing before `### 0.2`, `### 0.5`, the `### Examples` of Layer 0 and `### 4.4` (lines 76, 111, 120, 726). In line 113, "when C is larger" has `C` outside code font.

## N02 — Two passages of Layer 0 keep the blanket range that their *Needs* lines no longer use

Untouched since the previous review. Line 47 says "using the `B_cris` of PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4", where `B_cris` and its injection into `B_dR` are §5.1; the Dependencies paragraph of Layer 0 (line 126) keeps §§5.1–5.6, 6.1–6.3, 7.1–7.4 although no item of Layer 0 lists anything beyond §5.1. Both are true as ranges containing the section used.

## N03 — One page locator in §2.24

Untouched since the previous review: Guo–Reinecke Theorem 6.4 begins on p.57; the Sources line of §2.24 (line 534) gives "pp.56–58". For a separate pull request.

## Previous findings

- The previous report (of `18b4017`) had no finding (no R01); its three format notes are accounted for here.
- N01 (stray full stops, missing blank lines) — not repaired: lines 189, 609, 710 and 767 still consist of "."; carried as N01.
- N02 (blanket ranges in Layer 0) — not repaired: line 47 still reads "PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4"; carried as N02.
- N03 (Guo–Reinecke page) — not repaired: line 534 still gives "pp.56–58"; carried as N03.

## Verified sound

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| 0.5 "use the unique continuous lift `K→B_dR⁺` of PadicPeriodRings §3.1" | `K=ℚ_p`; `K=K₀(π)` Eisenstein; `C=C_K` and `C` larger | §3.1 at head: Cohen inclusion on `K₀`, Hensel on `K/K₀`, uniqueness, no section of `θ` on `C`; ring assertions for every `C`. Eisenstein root simple over residue field `C`: one lift | same object as on main's old §4.3; description's table points elsewhere | C02 |
| 3.5 dimension criterion, *Needs* §§6.1–6.3, 7.1–7.3 | `V=ℚ_p(1)`; `V=η` finite-order ramified character | §7.3 at head: `IsCrystalline` by bijectivity of `α_cris`, equivalent to dimension equality for finite-dimensional continuous `V`. `ℚ_p(1)`: `D_cris=K₀·t⁻¹e`, dim 1=1. `η`: `D_cris=0`, 0≠1 | criterion present with the hypotheses 3.5 uses | none |
| 4.5 `N_Bst(log[π♭])=−1/e`, *Needs* §§5.1, 5.5–5.6 | `e=1`; `e=2` | §5.5 at head: `N_p(u)=−1`, `N=eN_p`, branch parameter `c∈K`, `u↦ℓ_p+c`. `p=π^e·unit`: `log[π♭]=u/e+`crystalline term, `N_p=−1/e`; `e=2`: `exp(−2ℓ·E₁₂/2)=1−ℓE₁₂` | consistent with the supplier as changed | none |
| 0.4 `φ(t)=pt`, `Fil^r=t^rB_dR⁺`, *Needs* §§3.1–3.3, 5.1 | weight of `ℚ_p(1)` | §3.3: `g(t)=χ(g)t`, `Filⁱ=tⁱB_dR⁺`, `gr¹=C(1)`; §5.1: `φ(t)=pt`, `log[ε]↦t` | present, sign `+1` on both sides | none |

The rows of the previous review, of `18b4017`, stand for the untouched statements.

- Folder change since `18b4017`: 0 lines; `Suggested.lean` unchanged (states nothing, as its docstring explains). Against the merge base `e13c39f`: 54 lines of the README, no heading, layer or Lean declaration removed, added or retitled.
- Citations resolved: the 22 lines of the README naming PadicPeriodRings were re-read against that roadmap's headings at this head (42 sections, §§0.1–7.4, none renumbered since `18b4017`) and §§3.1, 3.3, 4.3, 5.1, 5.5, 6.1, 7.1–7.3 were read in full; the hunks changed since `18b4017` in AInfCohomology, DerivedDeRhamCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory and PadicHodgeTheory change no heading this roadmap cites.
- Description against the head: merge base `e13c39f` as stated; "eight layers with 42 numbered sections" counted (6+9+8+3+3+6+3+4); table rows old §1.5→§§3.1–3.3, old §3→§§4.1–4.3, old §§4.1–4.3→§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 agree with every replacement in this folder's diff; "References are narrowed where the consumed input is clear" agrees with the eight narrowed lines.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage (there is none). Source locators read against the text this round: 0.
- Dependency check: `depcheck: 45 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output.
- Other open pull requests: the eight that share files with this one conflict in other folders (PadicPeriodRings and other consumers), none in this folder; the description states the order (four merge first, the others keep the migrated references).

Overlap check: read AInfCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. The constant embedding `K→B_dR⁺` has one owner, PadicPeriodRings §3.1, and §0.5 cites it.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage since `18b4017`); largest share of locators bms, as in the previous reviews; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 are the comparison theorems of Bhatt–Morrow–Scholze (2018), Česnavičius–Koshikawa (2019) and Colmez–Nizioł; Layer 2 and §6.3 those of Guo–Reinecke; §§6.11–6.15 the comparisons Pan uses for completed cohomology. Rests on the README's references and its statement of purpose.

## Not verifiable

- The Bhatt–Morrow–Scholze locators of §1.5 (Theorem 12.1, p.96; Theorem 14.3(iii), p.120) were not read in the earlier rounds and were not re-read here: the passage is unchanged.
- The description's statements about other folders, its audit of open pull requests and its validation counts (977 roadmaps, 2,326 citations) were not checked: they are outside this folder's review.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on PadicPeriodRings' new layer and section numbers was applied: this folder's citations were checked by subject against the new sections, and no remark is raised on the renumbering.
