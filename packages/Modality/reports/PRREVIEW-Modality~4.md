# Review of Modality (pull request #5800 at c1c496e)

**Verdict:** accepted

**Summary.** Accepted: the 19 lines changed since the previous review prove the affine-space invariance of the Picard group inside §3.0, drop the repeated cocycle check from the linearisation step, and bring the supplier list, the references and the description into line; the new argument was checked against [Br15], [Br18] and [Stacks, 0BDA] and against the suppliers on main, and nothing false or unsupported was found. There is one small correction and one format note, neither blocking. For the human reviewers: [K82], [CB] and [dP91] remain unread, as in the previous reviews.

## C01 — The generic-fibre step of §3.0 is stated for varieties over 𝕜, but the next step applies it over an arbitrary field extension.

In §3.0 the step "Restriction to the generic fibre" (line 171) takes "a normal integral variety Y", which by the Conventions is a variety over the algebraically closed field 𝕜. The step "Picard groups" (line 172) then proves `Pic(R) ≅ Pic(R × 𝔸ⁿ)` "also over every field extension of 𝕜" by "the preceding argument with Y = R", that is with Y = R_K over a field K that need not be algebraically closed and is not a variety in the roadmap's sense. An implementer who states the first step as written cannot apply it there.

The argument itself does not use the ground field: [Br15, Lemma 2.12] is stated for a normal integral scheme and a smooth integral scheme, and the products Z × D stay irreducible because H and affine space are geometrically integral. Adding "over any field containing 𝕜" to the first step (or "for Y a normal integral scheme of finite type over a field K ⊇ 𝕜 and Z the base change of H or an affine space") makes the two steps fit.

## N01 — In the "Products" step of §3.0 (line 173) the locator [Br18, Proposition 5.1.2] has the hypothesis that the first factor is rational; that H is rational is Proposition 5.1.3. Citing "Propositions 5.1.2–5.1.3", as the reference list does, would match the statement made.

## Previous findings

- none: the previous report (of `e18ab74`) had no finding. Its other remarks:
- C01 of that report (affine-space invariance not a statement of the supplier section cited): repaired. §3.0 now reads "Prove here … that projection induces `Pic(R) ≅ Pic(R × 𝔸ⁿ)`", and the supplier list says "The proof for the quotient belongs to §3.0 here"; GroupSchemesOverABase §6.3 left the *Needs:* line. The repair's wording gives C01 above.
- C02 of that report (description silent on the new suppliers): repaired. The description now names AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3, GroupSchemesOverABase §6.2 and EquivariantIntersectionTheory §§1.1, 1.3, and [Br15, Br18].
- N01 of that report (sequence applied and then proved again): repaired. The step now reads "Apply exactness at Pic(Y) in EquivariantIntersectionTheory §1.3 to obtain the linearisation"; the cocycle check and [Br18, Lemmas 4.1.6, 4.2.1] are gone from the text and from the reference list.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.0 a line bundle on Z × Y trivial on the generic fibre comes from Y (Y normal integral) | Z = PGL₂, Y = ℙ¹; Z = 𝔸¹, Y = 𝔸¹; Z = 𝔸¹, Y the cuspidal cubic | Pic = ℤ/2 ⊕ ℤ, generic-fibre kernel = `pr₂^*`ℤ; 0 = 0; `Pic(Y × 𝔸¹) ≠ Pic(Y)`, extra classes die generically | holds for normal Y; cusp shows normality is needed | C01 |
| 3.0 `Pic(R) ≅ Pic(R × 𝔸ⁿ)`, also over extensions | R = PGL₂; R a torus; R trivial | ℤ/2 on both sides; 0 = 0 (Laurent polynomial ring is a UFD); `Pic(𝔸ⁿ_K)` = 0 by [Stacks, 0BDA] | holds | none |
| 3.0 Pic(H) finite, unchanged by field extension | SL₂, GL₂, PGL₂, a Borel of SL₂ | 0, 0, ℤ/2 = P/X*(T) over every K, 0 (𝔾ₘ × 𝔸¹) | holds; [Br15, Lemma 2.3] read | none |
| 3.0 `Pic(H × Y) ≅ Pic(H) ⊕ Pic(Y)` | H = PGL₂, Y = ℙ¹; H = 𝔾ₘ, Y nodal cubic | ℤ/2 ⊕ ℤ; `Pic(𝔾ₘ × Y)` = Pic(Y) ⊕ ℤ, so normality is needed | holds for normal Y as stated | N01 |
| 3.0 linearisation of `L^⊗n` | PGL₂ on ℙ¹, L = O(1) | `a^*L ≅ pr₁^*M ⊗ pr₂^*L`, M the class of order 2; n = 2, `a^*L^⊗2 ≅ pr₂^*L^⊗2`, O(2) is the tangent bundle, linearised | holds; exactness at Pic(Y) is [Br15, Proposition 2.10] | none |

The rows for untouched statements stand as in the previous review, of `e18ab74`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0 | ReductiveGroups Layer 1, §§4.2–4.3 | yes | yes | rational modules, torus weights |
| 3.0 | ReductiveGroups §3.3, Layer 5 | yes | yes | quotients; unipotent radical |
| 3.0 | ReductiveGroups §6A.1 | yes | yes | vector layers, regular sections |
| 3.0 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes | yes | split group an affine space, torsors over affine schemes trivial |
| 3.0 | GroupSchemesOverABase §6.2 | yes | yes | `0 → X*(G) → X*(T) → Pic(G/B⁻) → Pic(G) → 0` for split reductive G |
| 3.0 | EquivariantIntersectionTheory §§1.1, 1.3 | yes | yes | sequence ending `Pic(X) → Pic(G × X)/pr₂^*Pic(X)` for connected G, reduced X |
| 3.0 | SchemeAndStackFoundations §§0.6, 3.4 | yes | yes | extension across codimension two; divisor classes |

- Source locators checked against the text: 6. [Br15] Lemma 2.3 (line 144), Proposition 2.10 (253), Lemma 2.12 (288), Theorem 2.14 (311); [Br18] Propositions 5.1.2–5.1.3 (1485, 1508); [Stacks] 0BDA (Divisors, Lemma 29.4). All support the text; 5.1.2 needs 5.1.3 (N01). Of the seeded sample only §3.0 falls in the changed text.
- Cross-roadmap citations of the changed section resolved on main: 5 roadmaps, 14 sections or layers, all present. GroupSchemesOverABase §6.3 read: it uses affine-space invariance in its route, as the supplier sentence now says.
- Duplication: affine-space invariance of Pic searched in all roadmaps on main and at the open heads; only a Check of MotivesAndAlgebraicCycles mentions it, no target states it.
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Automatic checks: all pass at this head. Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else; the file is unchanged since `e18ab74`.
- Pull request text read against the head: the paragraph on §3.0 matches the *Needs:* line and the supplier list; "The latest commit changes only the Modality README" is right.

Overlap check: read QuiverRepresentations, BiserialAlgebras, SpeciesAndHereditaryArtinianRings, SchemeAndStackFoundations, ZigzagPreprojective, and for the changed text EquivariantIntersectionTheory, GroupSchemesOverABase and MotivesAndAlgebraicCycles; the linearisation sequence is EquivariantIntersectionTheory's (§1.3, cited), the Picard group of a split reductive group GroupSchemesOverABase's (§6.2, cited); nothing else shared.

Source independence: changed passages only; 5 passages compared with 3 sources ([Br15], [Br18], [Stacks]), none shared beyond formulas; largest share [P21], 12 of about 110 locators (109 at the previous head; the change drops one and adds three), read in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the layers state Vinberg (1986), Akhiezer (1988), Knop (1995) and Popov (2018, 2021) on modality and complexity, Kac (1980, 1982) and Crawley-Boevey (2001) on quiver parameter counts, Geiß (1995) and Crawley-Boevey–Schröer (2002) on module varieties, Soibelman (2016) on very good quotient stacks; rests on the sources read.

## Not verifiable

- [Br15], [Br18]: read in the arXiv version and the author's copy the README links; their numbering was not compared with the journal and the Handbook.
- [Su], [K82], [CB], [dP91] and the sources outside the changed text: as in the previous review; the change does not touch their locators.
- Ownership against open pull requests was checked by searching all open heads for the objects, not by reading each roadmap.

Automatic checks set aside as false positives: the lead that the cited declaration of SieveMethodsAndPrimePatterns occurs nowhere in the pinned libraries (it is that roadmap's own proposed name); the leads that 43 declarations lost a section binder (the binders are present as instance arguments), both as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** [K82] (8 locators) and [CB] (9) could not be read, so wording and arrangement were not compared with either. [P21], which has the largest share (12 of about 110), was read.
- **Licence.** The section "Reading alongside Crawley-Boevey" of the README links three sets of unpublished lecture notes on the author's own university page, as reading only, not as locators for targets.
- **Licence.** [Br18] is linked and was read as the copy on its author's university page (`lin_rev.pdf`); the published chapter (Handbook of Group Actions IV) was not seen.
