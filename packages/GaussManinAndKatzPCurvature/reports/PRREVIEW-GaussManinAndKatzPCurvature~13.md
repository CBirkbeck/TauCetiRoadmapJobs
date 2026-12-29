# Review of GaussManinAndKatzPCurvature (pull request #9836 at 4e128d6)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `719b22f` (0 changed lines; the commits since then merge `main` and change AbelianSchemesAndArithmeticModuli and CrystalsAndSyntomicWindowsPartII), so this round read the pull request's title and description against this head. Every sentence of them that concerns this folder holds at `4e128d6`, and the description now states the fingerprint change of §2.4, which repairs the previous C04. Accepted with no finding; three small corrections (all carried over unrepaired) and two format notes, none blocking. Nothing is left for the human reviewers.

## C01 — The supplier contract "From PCurvature" does not name the three PCurvature sections that the added §2.5 rests on

A reader of the contracts does not learn that §2.5 depends on PCurvature's rank-one results. §2.5's *Needs* line (line 594) cites PCurvature §§0.3, 1.4 and 2.3, and its route uses them for Hochschild's formula, for Jacobson's formula in rank one with conjugation by a unit, and for the horizontal-unit criterion over a local ring. The paragraph under "From PCurvature" (lines 1155–1162) names only §§1.1–1.3, §1.5 and §§2.0–2.2.

The smallest repair is a sentence appended to line 1162 ("… use smoothness."), for example: "Section 2.5 uses §0.3 (Hochschild's formula), §1.4 (Jacobson's formula in rank one and conjugation by a unit) and §2.3 (horizontal units in one variable over a local ring); none of them assumes smoothness."

## C02 — §2.4's fingerprint changes and the pull request's record does not classify it; the change is editorial

Without a classification the content repository's check refuses the change. Only the thematic break `---` moved: it used to close §2.4's text and now closes §2.5's (line 606). §2.4's statements, its *Needs* line and its Check are word for word those of the merge base, so its fingerprint changes (`ae1656722cf9` → `f491d3b70eb8`) while the section asks for nothing new. The pull request's record file, `goals/fingerprint-changes/AbelianSchemesAndArithmeticModuli-aab451e0.toml`, holds eighteen entries, all of AbelianSchemesAndArithmeticModuli; the description says as much ("that record file has no entry for it"). The repair is an entry made with `tauceti-roadmap fingerprints --pr 9836 --kinds FILE`, classifying `GaussManinAndKatzPCurvature.2.4` as `editorial`; the description's last clause then changes to say that the entry is there.

## C03 — Untouched text: README §0.1, *Needs* line (lines 180–181): it leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

For a separate pull request. An implementer of §0.1 who follows the line ("Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21") would build `Ω^q_{X/S}` again, although the pin has, in `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`, `TauCeti.AlgebraicGeometry.differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms` and `differentialFormsBaseChangeIso` for a scheme over `Spec R`. The repair is to append these names to the line, with "(the case `S = Spec R`)".

## N01 — In the hypothesis of §2.5 (lines 549–551), `R^p` means two things

It is the set of `p`-tuples in "`(c_0, …, c_(p−1)) ∈ R^p`" and, one line later and in the route, the subring of `p`-th powers. "For exactly one `p`-tuple `(c_0, …, c_(p−1))` of elements of `R`" would remove the clash.

## N02 — §2.5's *Needs* line (line 594) names no library input

The statement uses strictly henselian local rings and projective modules of rank one, and the route uses Kähler differentials; the line would name Mathlib `KaehlerDifferential`, `HenselianLocalRing`, `Module.Projective`, Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, and, as §2.3 does, the Tau Ceti declarations that realise the cited PCurvature sections (`Derivation.pPow_smul`, `Derivation.add_mulLeft_pow_char`, `Derivation.sub_mulLeft_inv_mul_pow_expChar`, `Derivation.exists_unit_horizontal_iff`).

## Previous findings

The previous review (at `719b22f`) had no finding. Of its remarks: C04 is repaired (the description's validation paragraph now ends "The addition of GaussManinAndKatzPCurvature §2.5 also changes the fingerprint of that roadmap's §2.4 … that record file has no entry for it", which is true at this head). C01 (lines 1155–1162 still end "… all transposes through tangent/cotangent duality use smoothness."), C02 (the record file still has no entry for §2.4), C03 (lines 180–181 unchanged, untouched text), N01 and N02 are not repaired, the folder being unchanged; each is raised again above under the same number, and none blocks.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.5(1), which the description cites as the logarithmic sequence of units | `p = 2`, `𝔽_2[T, T⁻¹]`, `t = T`, `x = T + T² = T²·1 + 1²·t` | `c_0 = T`, `c_1 = 1`; `δx = T`, `δ²x = T = δx`; `x − (πx)² = T + T² − T² = T = δx` | agree | none |
| §2.5(2), case `p = 2` | same ring, `b = T` | `πb = 0`; `b·dt/t − (πb)²·dt/t = dT = db` | agree | none |
| §2.5(3) | same ring, `a = T` | `a⁻¹δa = 1`; `(π − 1)(1) = 1 − 1 = 0` | agree | none |
| Description: "these eighteen changes … that record file has no entry for it" | record file entries; fingerprint of §2.4 at the merge of this head with `main` | 18 entries, all `editorial`, none of this folder; §2.4 `ae1656722cf9` → `f491d3b70eb8`, unclassified | true | C02 |
| Description: "new sections at the end of a layer" | README headings of Layer 2 | §2.5 at line 547 follows §2.4 (line 511); Layer 3 opens at line 608 | true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `719b22f`.

- Filed text: none found.
- Changed passages: none in the folder (0 lines since `719b22f`); no changed section cites another roadmap, so no citation table is owed. The seeded sample's targets lie in unchanged text.
- Description against the head: "GaussManinAndKatzPCurvature §2.5" exists under that title (line 547) and ends Layer 2; CrystalsAndSyntomicWindowsPartII cites it at 14 places; that roadmap's `Suggested.lean` has four theorems; ReductiveGroupsPartII has §RG2.3.11 and the consumer line; AbelianSchemesAndArithmeticModuli has §§A2.12, A4.15 and "From JetSchemesAndArcSpaces". The title names the roadmap the pull request adds; the description names this folder as a supplier addition and the 59 added lines add one section, no Lean declaration, and remove nothing.
- Automatic checks, run again at this head: dependency check `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 9839cf057eb4 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; outside the four roadmap folders and the record file the pull request changes nothing (the diff against `main` is empty).
- Elaboration: `Suggested.lean` (unchanged by the pull request, declaring nothing) elaborates with `lake env lean`, exit 0, no message.
- Record: no layer, heading or declaration removed, retitled or renumbered against the merge base `9839cf0`; `metadata.toml` has `core = true`. The live head of the pull request is `4e128d6`, the head read.
- Overlap: the other open pull request that changes this folder merges cleanly with this one; the two ids that two open pull requests both add are AbelianSchemesAndArithmeticModuli's (§§A2.12, A4.15), and the description states for each which text stays or that the second to merge renumbers.

Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII; horizontal units in rank one over a local ring are PCurvature §2.3's, which §2.5 cites; CrystallineCohomology §CR.4.8 meets §2.5 only in a common special case; ComplexComparisonPartII shares nothing.

Source independence: changed passages only; none changed since `719b22f`, so 0 passages compared at this round (an earlier round compared 4 passages of §2.5 with Katz 1972 §7.1, none shared beyond formulas); largest share of the README's locators Kat72, 69 of 136; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. The added §2.5 is the non-smooth, one-variable form of Katz 1972 Corollary 7.1.3 and is used by CrystalsAndSyntomicWindowsPartII's Cartier sequence. Rests on the README and on Katz 1972 §7.1.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Theorem 3.2; Katz, Publ. Math. IHÉS 39 (1970); Katz–Oda, J. Math. Kyoto Univ. 8 (1968). The added §2.5 is the non-smooth one-variable form of Katz 1972 Corollary 7.1.3 (GDZ copy, p. 106). Venues from the Numdam header and the DOI registry.

## Not verifiable

- none: no locator lies in changed text.

Automatic checks set aside as false positives: the rule that TeX syntax stands only inside code reported 466 subscripts and superscripts, every one inside an inline code span that wraps over a line end, in untouched text, rendering as code. The rule that a pull request changes nothing outside the folder under review reported the README of AbelianSchemesAndArithmeticModuli, for the id its added section takes; that folder is one of the roadmap folders this pull request itself changes and has a review of its own, which weighs the numbering.

## Source issues

- none

## For the human reviewers

- none
