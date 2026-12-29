# Review of GaussManinAndKatzPCurvature (pull request #9836 at 719b22f)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `7c16df9` (0 changed lines; the commits since then touch AbelianSchemesAndArithmeticModuli, ReductiveGroupsPartII and the fingerprint record only), so this round read the pull request's title and description against this head. Every sentence of the description that concerns this folder holds at `719b22f`; one change is left unstated (the fingerprint of §2.4 moves and is not among the eighteen changes the description accounts for). Accepted with no finding; four small corrections (three carried over unrepaired, one on the description) and two format notes, none blocking. Nothing is left for the human reviewers.

## C01 — The supplier contract "From PCurvature" does not name the three PCurvature sections that the added §2.5 rests on

A reader of the contracts does not learn that §2.5 depends on PCurvature's rank-one results. §2.5's *Needs* line (line 594) cites PCurvature §§0.3, 1.4 and 2.3, and its route uses them for Hochschild's formula, for Jacobson's formula in rank one with conjugation by a unit, and for the horizontal-unit criterion over a local ring. The paragraph under "From PCurvature" (lines 1155–1162) names only §§1.1–1.3, §1.5 and §§2.0–2.2.

The smallest repair is a sentence appended to line 1162 ("… use smoothness."), for example: "Section 2.5 uses §0.3 (Hochschild's formula), §1.4 (Jacobson's formula in rank one and conjugation by a unit) and §2.3 (horizontal units in one variable over a local ring); none of them assumes smoothness."

## C02 — §2.4's fingerprint changes and the pull request's record does not classify it; the change is editorial

Without a classification the content repository's check refuses the change. Only the thematic break `---` moved: it used to close §2.4's text and now closes §2.5's (line 606). §2.4's statements, its *Needs* line and its Check are word for word those of the merge base, so its fingerprint changes (`ae1656722cf9` → `f491d3b70eb8`) while the section asks for nothing new. The pull request's record file, `goals/fingerprint-changes/AbelianSchemesAndArithmeticModuli-aab451e0.toml`, holds eighteen entries, all of AbelianSchemesAndArithmeticModuli. The repair is an entry made with `tauceti-roadmap fingerprints --pr 9836 --kinds FILE`, classifying `GaussManinAndKatzPCurvature.2.4` as `editorial`.

## C03 — Untouched text: README §0.1, *Needs* line (lines 180–181): it leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

For a separate pull request. An implementer of §0.1 who follows the line ("Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21") would build `Ω^q_{X/S}` again, although the pin has, in `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`, `TauCeti.AlgebraicGeometry.differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms` and `differentialFormsBaseChangeIso` for a scheme over `Spec R`. The repair is to append these names to the line, with "(the case `S = Spec R`)".

## C04 — The description's validation paragraph accounts for eighteen fingerprint changes; the pull request makes nineteen

The sentence "these eighteen changes are classified `editorial` in `goals/fingerprint-changes/AbelianSchemesAndArithmeticModuli-aab451e0.toml`" is true of AbelianSchemesAndArithmeticModuli, and the description says nothing of the nineteenth: adding §2.5 after §2.4 of GaussManinAndKatzPCurvature moves §2.4's fingerprint (C02). Once the record has that entry, a sentence after it would say so, for example: "Adding GaussManinAndKatzPCurvature §2.5 moves the closing rule out of §2.4 and so changes that section's fingerprint; the change is classified `editorial` in the same file".

## N01 — In the hypothesis of §2.5 (lines 549–551), `R^p` means two things

It is the set of `p`-tuples in "`(c_0, …, c_(p−1)) ∈ R^p`" and, one line later and in the route, the subring of `p`-th powers. "For exactly one `p`-tuple `(c_0, …, c_(p−1))` of elements of `R`" would remove the clash.

## N02 — §2.5's *Needs* line (line 594) names no library input

The statement uses strictly henselian local rings and projective modules of rank one, and the route uses Kähler differentials; the line would name Mathlib `KaehlerDifferential`, `HenselianLocalRing`, `Module.Projective`, Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, and, as §2.3 does, the Tau Ceti declarations that realise the cited PCurvature sections (`Derivation.pPow_smul`, `Derivation.add_mulLeft_pow_char`, `Derivation.sub_mulLeft_inv_mul_pow_expChar`, `Derivation.exists_unit_horizontal_iff`).

## Previous findings

The previous review (at `7c16df9`) had no finding. Its remarks are not repaired, because the folder is unchanged since that head: C01 (lines 1155–1162 still end "… all transposes through tangent/cotangent duality use smoothness."), C02 (the record file added since then has no entry for §2.4), C03 (lines 180–181 unchanged, untouched text), N01 and N02. Each is raised again above under the same number; none blocks.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.5(1), which the description cites as the logarithmic sequence of units | `𝔽_3[T, T⁻¹]`, `t = T`, `x = T + T⁵ = 1³·t + T³·t²` | `δx = T + 2T⁵`, `δ²x = T + 4T⁵ = x`; `πx = c_0 = 0`, so `x − (πx)³ = x` | agree | none |
| §2.5(3) | same ring, `a = T` and `a = T³` | `a⁻¹δa = 1`, `π(1) = 1`; `δ(T³) = 3T³ = 0`, a cube in the kernel | agree | none |
| Description: "new sections at the end of a layer" | README headings of Layer 2 | §2.5 at line 547 follows §2.4 (line 511); Layer 3 opens at line 608 | true | none |
| Description: "these eighteen changes" | record file entries; fingerprints at the merge base and the head | 18 entries, all `editorial`, none for this folder; §2.4 `ae1656722cf9` → `f491d3b70eb8` | one change unstated | C02, C04 |

The rows of the previous review for untouched statements stand as in the previous review, of `7c16df9`.

- Filed text: none found.
- Changed passages: none in the folder (0 lines since `7c16df9`); no changed section cites another roadmap, so no citation table is owed. The seeded sample's targets lie in unchanged text.
- Description against the head: "GaussManinAndKatzPCurvature §2.5" exists under that title (line 547) and ends Layer 2; CrystalsAndSyntomicWindowsPartII cites it at 14 places, its clauses (1), (3), (4), (5) exist; that roadmap's `Suggested.lean` has four theorems, as the description says; ReductiveGroupsPartII gains §RG2.3.11 and one consumer line; AbelianSchemesAndArithmeticModuli gains §§A2.12, A4.15 and a "From JetSchemesAndArcSpaces" contract. The title names the roadmap the pull request adds; the description names this folder as a supplier addition.
- Automatic checks: dependency check `depcheck: 168 roadmaps, 1154 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; outside the four roadmap folders and the record file the pull request changes nothing.
- Elaboration: `Suggested.lean` (unchanged by the pull request, declaring nothing) elaborates with `lake env lean`, exit 0, no message.
- Record: no layer, heading or declaration removed, retitled or renumbered against the merge base; `metadata.toml` has `core = true`. The live head of the pull request is `719b22f`, the head read.
- Overlap: the other open pull request that changes this folder merges cleanly with this one; the two ids that two open pull requests both add are AbelianSchemesAndArithmeticModuli's (§§A2.12, A4.15), and the description states for each which text stays or that the second to merge renumbers.

Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII; horizontal units in rank one over a local ring are PCurvature §2.3's, which §2.5 cites; CrystallineCohomology §CR.4.8 meets §2.5 only in a common special case; ComplexComparisonPartII shares nothing.

Source independence: changed passages only; none changed since `7c16df9`, so 0 passages compared at this round (the previous round compared 4 passages of §2.5 with Katz 1972 §7.1, none shared beyond formulas); largest share of the README's locators Kat72, 69 of 136; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. The added §2.5 is the non-smooth, one-variable form of Katz 1972 Corollary 7.1.3 and is used by CrystalsAndSyntomicWindowsPartII's Cartier sequence. Rests on the README and on Katz 1972 §7.1.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Theorem 3.2; Katz, Publ. Math. IHÉS 39 (1970); Katz–Oda, J. Math. Kyoto Univ. 8 (1968). The added §2.5 is the non-smooth one-variable form of Katz 1972 Corollary 7.1.3 (GDZ copy, p. 106). Venues from the Numdam header and the DOI registry.

## Not verifiable

- none: no locator lies in changed text.

Automatic checks set aside as false positives: the rule that TeX syntax stands only inside code reported 466 subscripts and superscripts, every one inside an inline code span that wraps over a line end, in untouched text, rendering as code. The rule that a pull request changes nothing outside the folder under review reported the README of AbelianSchemesAndArithmeticModuli, for the id its added section takes; that folder is one of the roadmap folders this pull request itself changes and has a review of its own, which weighs the numbering.

## Source issues

- none

## For the human reviewers

- none
