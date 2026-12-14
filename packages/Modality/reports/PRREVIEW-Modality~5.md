# Review of Modality (pull request #5800 at 95529df)

**Verdict:** accepted

**Summary.** Accepted: the 8 lines changed since the previous review state the generic-fibre step of §3.0 over an arbitrary field extension K of 𝕜, so that the Picard-group step can apply it to `R_K`, cite both of Brion's propositions for the product formula, and say in the supplier list that the SchemeAndStackFoundations results are used over such K. The new wording was checked against [Br15], [Br18] and the supplier sections on main; nothing false or unsupported was found. There are no small corrections and no format notes. For the human reviewers: [K82], [CB] and [dP91] remain unread, as in the previous reviews.

## Previous findings

- none: the previous report (of `c1c496e`) had no finding. Its other remarks:
- C01 of that report (generic-fibre step stated over 𝕜 but applied over extensions): repaired. The step now reads "Let K be any field extension of 𝕜, Y a normal integral scheme of finite type over K and Z either `H_K` or `𝔸ⁿ_K`"; the next step applies it with `Y = R_K`, `Z = 𝔸ⁿ_K`.
- N01 of that report (locator for the product formula lacked the rationality of H): repaired. The step now cites "[Br18, Propositions 5.1.2–5.1.3]", as the reference list does.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.0 over K: a line bundle on `Z ×_K Y` trivial on the generic fibre is pulled back from Y (Y normal integral, Z = `H_K` or `𝔸ⁿ_K`) | K = 𝕜(t), Z = 𝔾ₘ, Y = 𝔸¹; Z = 𝔸¹, Y cuspidal cubic over K | `K[s,s⁻¹,y]` is a UFD: 0 = 0; `Pic(Y × 𝔸¹) ≠ Pic(Y)`, extra classes die generically | holds for normal Y; the cusp shows normality is used | none |
| 3.0 "Z smooth and geometrically integral, so `Z ×_K Y` is normal and each `Z ×_K D` is integral" | Z = `PGL₂` over 𝕜(t); negative control K = ℝ, Z = Spec ℂ, D the point y² + 1 = 0 of 𝔸¹ | `H_K` geometrically integral since H is connected over algebraically closed 𝕜; control: Z × D = two points, not integral | holds; the hypothesis named is the one that does the work | none |
| 3.0 `Pic(R_K) ≅ Pic(R_K ×_K 𝔸ⁿ_K)` for every K | R = PGL₂; R = 𝔾ₘ; R trivial, K = 𝕜(t) | ℤ/2 = ℤ/2; 0 = 0; `Pic(𝔸ⁿ_K)` = 0 by [Stacks, 0BDA] | holds; `R_K` is normal integral of finite type over K, so the first step applies | none |
| 3.0 `Pic(H × Y) ≅ Pic(H) ⊕ Pic(Y)`, Y normal irreducible over 𝕜 | H = PGL₂, Y = ℙ¹; H = 𝔾ₘ, Y nodal cubic | ℤ/2 ⊕ ℤ, generic fibre `PGL₂` over 𝕜(t) has ℤ/2; nodal: Pic(Y) ⊕ ℤ, so normality is needed | holds; uses step one with K = 𝕜 and invariance with K = 𝕜(Y) | none |
| supplier sentence: §§0.6, 3.4 of SchemeAndStackFoundations applied over K | `R_K ×_K 𝔸ⁿ_K`, K = 𝕜(t) | §0.6 asks normal locally Noetherian; §3.4 asks normal integral locally Noetherian; both hold for finite type over a field | the cited sections cover the use | none |

The rows for untouched statements stand as in the previous review, of `c1c496e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0 | ReductiveGroups Layer 1, §§4.2–4.3 | yes | yes | headings present on main; unchanged use |
| 3.0 | ReductiveGroups §3.3, Layer 5 | yes | yes | quotients; unipotent radical |
| 3.0 | ReductiveGroups §6A.1 | yes | yes | vector layers, regular sections |
| 3.0 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes | yes | split group an affine space; torsors over affine schemes trivial |
| 3.0 | GroupSchemesOverABase §6.2 | yes | yes | Picard groups over a field, split reductive case |
| 3.0 | EquivariantIntersectionTheory §§1.1, 1.3 | yes | yes | linearisation sequence |
| 3.0 | SchemeAndStackFoundations §§0.6, 3.4 | yes | yes | read again: extension across codimension two on normal locally Noetherian schemes; `picardToClassGroup` injective on normal integral locally Noetherian schemes; excision on integral locally Noetherian schemes; no ground-field hypothesis |

- Source locators checked against the text: 4. [Br15] Lemma 2.12 (Br15 line 288: normal integral scheme and smooth integral scheme, exact sequence through the generic fibre), Lemma 2.3 (line 144: finite, unchanged by every field extension); [Br18] Proposition 5.1.2 (Br18 line 1485: needs the first factor rational) and Proposition 5.1.3 (line 1508: a connected linear group is rational with finite Picard group). All support the text. Of the seeded sample nothing falls in the changed passages other than §3.0's own locators.
- Cross-roadmap citations of the changed section resolved on main (`10b6e83`): 5 roadmaps, 14 sections or layers, all present.
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier. Nothing outside the folder changes.
- Automatic checks: all pass at this head. Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else; the file is unchanged since `c1c496e`.
- Pull request text read against the head: the paragraph on §3.0 still matches the section and its *Needs:* line; "The latest commit changes only the Modality README" is right for this head; the change adds no supplier and removes nothing the description names.
- Layers: none added, removed or reordered; no statement of `Suggested.lean` is touched.

Overlap check: read QuiverRepresentations, BiserialAlgebras, SpeciesAndHereditaryArtinianRings, SchemeAndStackFoundations, ZigzagPreprojective, and for the changed text EquivariantIntersectionTheory and GroupSchemesOverABase; the linearisation sequence is EquivariantIntersectionTheory's (§1.3, cited), the Picard group of a split reductive group GroupSchemesOverABase's (§6.2, cited), the divisor-class comparison SchemeAndStackFoundations' (§3.4, cited); nothing else shared.

Source independence: changed passages only; 4 passages compared with 2 sources ([Br15], [Br18]), none shared beyond formulas; largest share [P21], 12 of about 110 locators, read in an earlier review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the layers state Vinberg (1986), Akhiezer (1988), Knop (1995) and Popov (2018, 2021) on modality and complexity, Kac (1980, 1982) and Crawley-Boevey (2001) on quiver parameter counts, Geiß (1995) and Crawley-Boevey–Schröer (2002) on module varieties, Soibelman (2016) on very good quotient stacks; rests on the sources read.

## Not verifiable

- [Br15], [Br18]: read in the arXiv version and the author's copy the README links; their numbering was not compared with the journal and the Handbook.
- [Su], [K82], [CB], [dP91] and the sources outside the changed text: as in the previous review; the change does not touch their locators.
- Ownership against open pull requests: the change introduces no new object, so no new search was made; the previous review's search stands.

Automatic checks set aside as false positives: the lead that the cited declaration of SieveMethodsAndPrimePatterns occurs nowhere in the pinned libraries (it is that roadmap's own proposed name); the leads that 43 declarations lost a section binder (the binders are present as instance arguments), both as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** [K82] (8 locators) and [CB] (9) could not be read, so wording and arrangement were not compared with either. [P21], which has the largest share (12 of about 110), was read.
- **Licence.** The section "Reading alongside Crawley-Boevey" of the README links three sets of unpublished lecture notes on the author's own university page, as reading only, not as locators for targets.
- **Licence.** [Br18] is linked and was read as the copy on its author's university page (`lin_rev.pdf`); the published chapter (Handbook of Group Actions IV) was not seen.
