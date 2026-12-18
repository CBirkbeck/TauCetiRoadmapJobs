# Review of ComplexComparisonPartII (pull request #6706 at 27aa4b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `45d8174`, and this round read the pull request's title and description against the head. Every sentence of them about this roadmap holds at this head (the 31 sections, the changed `*Needs:*` line of §C3.2d.3, the semicolon of §C7.12, the new supplier and its place in the merge order). The earlier finding on two owners of C5.4a–C5.4j and Layer C7 is settled by this pull request's change to SingularHermitianMetricsAndL2Methods. Accepted: no finding, one small correction and one format note, neither blocking; one point is left for the human reviewers.

## C01 — The description names one of the two ComplexHessianEquations sections this roadmap now uses

The description says "ComplexComparisonPartII §C5.4e cites ComplexHessianEquations §7.1". That is true, but ComplexHessianEquations is a supplier this change adds, and the head uses two of its sections: §C5.4b cites §5.4 (the `L¹` bound normalised by the supremum) as its `C²` case, and the Layer C5 Dependencies and the supplier contract list "§§5.4 and 7.1". A reader who checks the new supplier edge from the description alone looks at one section. The sentence would be complete as "ComplexComparisonPartII §§C5.4b and C5.4e cite ComplexHessianEquations §§5.4 and 7.1".

## N01 — §C7.12 is also added by #3027, with a different `*Needs:*` line

#3027 at its head adds the same §C7.12 with a comma where this head has a semicolon before "§C-1.5" in the `*Needs:*` line (line 5613). The second of the two to merge takes the other's text. The description already fixes the order (this part first; #3027 then merges `main` and no longer carries the file), so nothing needs to change here.

## Deferred findings

- D01 — resolved: at this head SingularHermitianMetricsAndL2Methods' Scope and ownership names, section by section, §§C5.4a–C5.4j and Layer C7 as owners of the general theorems.

## Previous findings

- R01 — repaired (D01, by the change outside this folder): SingularHermitianMetricsAndL2Methods now says "that section states the theorem in general and owns the general theorem: the part of the section here that it covers is a corollary of it".
- N01 — not repaired, and needs no repair: written again above as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `strongOpenness` (C7.12), the statement the description's repair of the `*Needs:*` line concerns | direction `⇐` with `φ ≤ M` near `x`; `φ ≡ −∞` near `x` | `e^{−φ} = e^{εφ}e^{−(1+ε)φ} ≤ e^{εM}e^{−(1+ε)φ}`; `φ ≡ −∞`: both integrals finite iff `F = 0` a.e. | holds | none |
| C3.2d.3 `*Needs:*`, Mathlib's valuative criterion | the declaration at the pin; the diagonal's base change as a quasi-compact immersion | `UniversallyClosed = ValuativeCriterion.Existence ⊓ QuasiCompact` (Mathlib/AlgebraicGeometry/ValuativeCriterion.lean); no Noetherian hypothesis, valuation rings not only DVRs | as the README and the description say | none |
| count of sections in the description | headings added against `2eed295` | `1 (C-1.5) + 1 (C0.1a) + 10 (C5.4a–j) + 19 (C7.1–C7.18, C7.15a) = 31`; with the other folders `31+3+3+2+2+2+1+1 = 45` in 8 roadmaps | matches title and description | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `45d8174`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C5.4e | ComplexHessianEquations §7.1 | yes (`main`) | yes | the local estimate; named in the description |
| C5.4b | ComplexHessianEquations §5.4 | yes (`main`) | yes | `L¹` bounds normalised by the supremum; not named in the description (C01) |
| C3.2d.3 | SchemeAndStackFoundations §§1.8, 1.9 | yes (`main`) | yes | as in the previous review; §1.20 no longer cited, as the description says |

No section of the folder changed since `45d8174`; the rows above are the citations the description names.

- Folder change since `45d8174`: 0 lines. Against `main`: 1622 lines, 33 headings added (31 sections, the Layer C7 heading, its Dependencies), none removed; 9 Lean declarations added, none removed; all 8 layers of `2eed295` kept with their titles.
- Description checked against the head, sentence by sentence, for this roadmap: the list of subjects of C5.4a–C5.4j and C7.1–C7.18 with C7.15a against the 31 headings; the §C3.2d.3 `*Needs:*` line (line 1787 of the README: Mathlib's criterion in place of SchemeAndStackFoundations §1.20, §§1.8 and 1.9 kept); the semicolon of §C7.12 (line 5613); "19 files" and "seven `Suggested.lean` files" against the diffstat; each of the 31 sections carries a source locator.
- Merge order: ComplexHessianEquations is listed directly before ComplexComparisonPartII, and is on `main`; the README on `main` does not name ComplexHessianEquations, so it is a supplier this change adds, and the description names it. No supplier is dropped.
- D01: SingularHermitianMetricsAndL2Methods' README at this head (its overview, Scope and ownership for Layers 0–4 and 6–8, and its contract "From TauCetiRoadmap.ComplexComparisonPartII") pairs its sections with §§C5.4a–C5.4j and §§C7.1–C7.18; its `Suggested.lean` states no theorem. This README does not cite that roadmap, so there is no cycle.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` (Mathlib/AlgebraicGeometry/ValuativeCriterion.lean).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates at the pins with `declaration uses sorry` on its 10 theorems as the only warnings.
- Changes outside the listed folders of this pull request: none.
- Open pull requests changing this folder: #3027 (conflicts in this README; order stated in the description, N01) and #5417 (merges cleanly). No id this README cites is dropped by an open pull request, and this change drops none.

Overlap check: read SingularHermitianMetricsAndL2Methods (as this pull request has it), ComplexKahlerGeometry and EtaleCohomologyFoundations. The objects of C5.4a–C5.4j and C7.1–C7.18 are shared with SingularHermitianMetricsAndL2Methods: owner ComplexComparisonPartII, which that roadmap now cites section by section, keeping as its own what its sections state beyond them. ComplexKahlerGeometry: cited, nothing restated. EtaleCohomologyFoundations: nothing shared with the changed passages.

Source independence: changed passages only; the folder has no changed passage since `45d8174`, so no passage was compared again and no layer was added, removed or reordered. The previous review's result stands: 9 passages compared with 4 sources (demailly-agbook, demailly-analytic-methods, guan-zhou-strong-openness, blocki-kolodziej-regularization), none shared; contents compared with Demailly's *Analytic Methods*: independent.

Research link: Layer C7 states the `L²` theory behind multiplier ideals: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's 2013 optimal constant, Nadel 1990, Siu 1974, Demailly 1992 and Guan–Zhou's strong openness theorem. SingularHermitianMetricsAndL2Methods builds on this roadmap. This rests on the README's references and on the cited texts read.

Scope: mainstream mathematics — several complex variables: Hörmander (Acta Math. 113, 1965), Skoda (Ann. Sci. ENS 5, 1972), Ohsawa–Takegoshi (Math. Z. 195, 1987), Guan–Zhou (Ann. of Math. 182, 2015), as the README gives them; Błocki–Kołodziej (Proc. AMS 135, 2007) verified from the article's own first page; no cited author is the pull request's author.

## Not verifiable

- The venues of the journal articles other than Błocki–Kołodziej 2007 were taken from the README's references: their published texts are not among the texts held for this roadmap (Guan–Zhou was read as arXiv:1311.3781v1, Demailly's two books as the author's public versions).
- The locators listed as not verifiable in the previous review remain so; no text was added to those held.

## Source issues

- none

## For the human reviewers

- The description says of all 45 sections that each "states a theorem from a published source … that predates the formal proof (announced 20 November 2026) from which this family of roadmaps was written". For this folder each of the 31 sections carries such a locator; the formal proof itself was not looked at.
- Locators in about twenty cited works not held for this roadmap were not checked against their texts (listed under Not verifiable in the review of `45d8174`).
