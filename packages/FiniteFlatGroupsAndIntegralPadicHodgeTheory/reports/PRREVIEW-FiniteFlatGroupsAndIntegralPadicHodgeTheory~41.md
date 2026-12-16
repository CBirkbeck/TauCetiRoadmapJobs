# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6292 at fe986f2)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head `996d153` that the previous review accepted, so this round reads the pull request's title and description against the folder's change and against this head. Every sentence they make about this roadmap holds: the four new sections, the one changed existing section (§R07.2.23), the two open points on generality and sources, and the counts of the title. Accepted, with no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the previous report, of `996d153`, had no finding, small correction or format note to carry.

## Verified sound

The title and description against this head (the description was read in full, not only its first part):

| sentence of the title or description | what the head shows | result |
|---|---|---|
| "62 sections in seventeen roadmaps"; "38 … in twelve roadmaps"; "the other 24, in eight roadmaps" | table rows: 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62 in 17 rows; compactification route 9+1+2+3+2+3+3+1 = 24 in 8 roadmaps; definitions 5+1+5+6+2+1+4+5+5+2+1+1 = 38 in 12 | agree |
| table row: R07.1.42, R07.1.43, R07.1.44, R07.2.30 with their titles | the four headings added against the merge base `c50442c`, at the ends of Layers R07.1 and R07.2; none removed | agree |
| "§R07.2.23 reads its quasi-polarised BT₁ as the level-1 case of §R07.1.43 and needs it" | the statement adds "the principal quasi-polarisations of level `1` of §R07.1.43"; the *Needs:* line adds §R07.1.43 | agree |
| "Everything else is new text" (for this folder) | every other changed line adds text on the new sections: two layer openers, two Dependencies paragraphs, Scope, supplier contracts, References; no supplier roadmap is new (every roadmap on a new *Needs:* line is named at the merge base) | agree |
| "A4.12 points to its §R07.1.43 …; its §R07.1.44 takes ω_G from A4.CR.7.2 and defines the Lie module as its dual" | AbelianSchemesAndArithmeticModuli A4.12: "§R07.1.43 extends these notions to quasi-isogenies with multipliers"; §R07.1.44 *Needs:* names §A4.CR.7.2 for `ω_G` | agree |
| "PELModuliPartII §0.1 states that its relative dual is a duality in the sense of … §R07.1.43, which the contract … now names" | §0.1: "so it is a duality in the sense of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43"; its contract subsection names §R07.1.43 | agree |
| "§R07.1.41, which uses only the module case" | §R07.1.41's stated input is finite projective modules as compatible systems modulo `p^n` (Stacks 0D4B); no passage from levelwise groups to a group over the complete ring is stated | agree |
| "§R07.2.30 … over every scheme of characteristic p, adding the condition t_S ∈ Fil⁰ … (Hamacher, Remark 2.9)" | §R07.2.30: "Let `S` be a scheme of characteristic `p`", Hodge-filtration bullet; Hamacher2016AlmostProduct lines 280–284: formally smooth base, `Fil⁰` a consequence | agree |
| "§R07.1.42 defines quasi-isogenies over every scheme, where Kim's Definition 2.3.1 takes schemes on which p is locally nilpotent" | §R07.1.42: "Let `S` be a scheme"; Kim2013RZHodge lines 397–402: schemes over `Spf ℤ_p` | agree |
| "The new sections are numbered at the ends of their layers" | R07.1.44 is followed by Layer R07.1's Dependencies, R07.2.30 by Layer R07.2's | agree |
| merge-order block: this folder "also changed by #5417" | the two heads merge cleanly | agree |

Adversarial table (the diff changes no statement; rows for statements the description cites):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| R07.2.23 as the level-1 case of R07.1.43 (`λ^D ∘ κ = −λ`) | `G = μ_p × ℤ/p`, `e((ζ,a),(ζ′,a′)) = ζ^{a′}·ζ′^{−a}` | `e(x,x) = ζ^a·ζ^{−a} = 1`; `e(y,x) = ζ′^a·ζ^{−a′} = e(x,y)^{−1}`: skew and alternating, a principal level-1 quasi-polarisation of height 2 | holds | none |
| R07.1.42 height, the description's "over every scheme" | `ρ = p^{−1}` on `G` of height `h`; `S = Spec ℤ_p` (not `p`-nilpotent) | `p·ρ = id`, `ht(ρ) = 0 − 1·h = −h`; `[p]` has kernel `G_1` of rank `p^h` over any `S`, no nilpotence used | holds | none |
| R07.2.30 `Fil⁰` imposed, against Hamacher Remark 2.9 | `t = id ∈ D ⊗ D^∨`, `n_j = 1` | `Φ(σ^*t) = F ∘ V = p = p^{1}·t`; `id` preserves `ω_G`, so lies in `Fil⁰(End D_S)` | holds | none |

The rows of the previous review for the untouched statements stand as in that review, of `996d153`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.2.23 (the one changed existing section) | §R07.1.43; AbelianSchemesAndArithmeticModuli §§A4.5a, A4.CR.7.2 | yes (this head) | yes: level-one principal quasi-polarisations; `TruncatedBT`; Grothendieck–Messing | unchanged since `996d153` |

- Change since `996d153`: 0 lines in the folder. Outside it, the sections this roadmap cites changed only in form: two corrections of the title of Illusie's paper near AbelianSchemesAndArithmeticModuli §A4.CR.7.2 and code font on one formula of PELModuliPartII §0.1.
- Source locators checked against the text: 2 (Hamacher2016AlmostProduct lines 280–284, Definition 2.8 and Remark 2.9; Kim2013RZHodge lines 397–402, Definition 2.3.1).
- Cross-roadmap citations resolved: 14 section headings (AbelianSchemesAndArithmeticModuli A1.3, A2.5, A3.1, A3.5, A3.7, A4.5a, A4.12, A4.CR.7.2, A6.26, A6.27, A6.43; CrystallineCohomology CR.1.2; PELModuli M1.1; PELModuliPartII §0.1), all present at this head or on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on the unchanged `Suggested.lean` gives seven `sorry` warnings and nothing else.
- Seeded sample: all 15 targets lie in text unchanged since the accepted head; not re-checked in an incremental round. Downstream use: not run (incremental).
- Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology, LocalGaloisDeformationRings; nothing shared with the sections this pull request adds. `ω_G` is owned by AbelianSchemesAndArithmeticModuli §A4.CR.7.2 and cited; the relative dual by PELModuliPartII §0.1.

Source independence: changed passages only; no passage changed since `996d153`, so none compared this round (the previous review compared 5 passages with 2 sources, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §§R07.1.42–R07.1.43 and R07.2.30 state the quasi-isogenies, quasi-polarisations and crystalline Tate tensors used for Rapoport–Zink spaces of Hodge type (Kim, Definition 2.3.1; Hamacher 2017, Definitions 2.8 and 2.10); the roadmap's headline theorems are Raynaud's uniqueness theorem and Kisin's 2006 classification. Rests on the README's Summary and the two texts read.

## Not verifiable

- The description's account of how the sections were checked (second readers, which roadmaps were read again) describes work outside the repository; it cannot be checked against the head.
- The description's tree-wide counts (598 existing sections in 129 roadmaps, 49,877 sections) were not recomputed; they are not about this folder alone.
- Rapoport–Zink, *Period spaces for p-divisible groups* (1996): not in an open repository, as the description itself says.

Automatic checks set aside as false positives: my own run of the checks, made without the list of the pull request's other roadmap folders, counted their 38 files as changes outside this folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
