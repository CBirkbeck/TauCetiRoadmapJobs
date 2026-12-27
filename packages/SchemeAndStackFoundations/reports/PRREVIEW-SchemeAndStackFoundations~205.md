# Review of SchemeAndStackFoundations (pull request #6898 at 3b35981)
**Verdict:** accepted

**Summary.** An incremental re-review at the same head: the folder has 0 changed lines since `3b35981`, so this round reads the pull request's title and description, which were rewritten after the previous review, against the change (two new sections, §1.33 on good moduli spaces and §5.14 on Segre classes, 102 inserted lines, nothing removed). The description now states the placement of §1.33 and the second §5.14 of #8113 correctly. There is no finding; one small correction to the description remains (its sentence on the order of the conflicting pull requests), and no format note. Nothing is left for the human reviewers.

## C01 — The description says no order is fixed against #7182, and leaves the order against #8113 open, while its own merge-order paragraph fixes both

The paragraph on #7182 says "the two heads conflict in that README, and no order is fixed between them. Whichever of the two merges second renumbers its section", and the paragraph on #8113 likewise says "Whichever of the two merges second renumbers its section". The shared-folders paragraph further down the same description lists, for `SchemeAndStackFoundations`, this pull request before #7182 and before #8113, and says that within a folder the pull requests merge in the order shown; only #7673, #7685, #7690 and #4629 are named there as having no fixed order. A reader of the two paragraphs cannot tell whether the citations of SchemeAndStackFoundations §1.33 and §5.14 in DonaldsonThomasTheoryDictionary may still be renumbered. Text that would be right, in both paragraphs: "This pull request merges first in that folder's order, so #7182 (respectively #8113) is rebased onto it and renumbers its section to the next free id; the citations of §1.33 (respectively §5.14) on this side stand."

## Previous findings

The previous review (of this same head) had no finding. Its two small corrections, both to the description:

- C01 (earlier) — partly repaired: the description now reads "§1.33, good moduli spaces, in Layer 1 directly after §1.32 and before the §1.34 that main carries"; the sentence "no order is fixed between them" stands (C01 above).
- C02 (earlier) — repaired: the description now has a paragraph naming #8113, its §5.14 "on dilatations of a section by a section of a line bundle on the base", and the citations in DonaldsonThomasTheoryDictionary §0.2 and its supplier contracts.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.14 *Chow.segreClass* (cited by the description as the input of the local Euler obstruction) | origin `P` of the cusp `V(y² − x³) ⊂ 𝔸²`; `κ`-point of a smooth surface | `gr = κ[x, y]/(y²)`, `ℙ(C ⊕ 1)` a double line, cycle `2[L]`; `i = 1` term `2[pt]`, others `0`: `s = 2[pt]`. Smooth: `ℙ²`, `q_*(h² ∩ [ℙ²]) = [P]` | multiplicity 2 at the cusp, `[P]` at a regular point; definition and *segreClass_regular* agree | none |
| §1.33 *IsGoodModuliSpace.affineQuotient* (cited by the description through DonaldsonThomasTheoryDictionary 4.2) | `𝔾_m` on `𝔸²`, weights `1, 1`; trivial group on `Spec A` | `A^G = k`, `[𝔸²/𝔾_m] → Spec k`: unit `k → k` iso; `G = 1`: `φ = id` of `Spec A`, pushforward exact, unit identity | holds in both; the identity is a good moduli space, as it must be | none |

The rows of the previous review for the other statements of §1.33 and §5.14 stand as in the previous review, of `3b35981`.

- The description against the head, 9 statements checked: §1.33 stands at README line 4596 between §1.32 (4561) and §1.34 (4650); §5.14 at line 10155 is the last unit of Layer 5; the folder's change is 102 insertions in two hunks, no deletion, no Lean declaration; the README names DonaldsonThomasTheoryDictionary nowhere ("no entry in its own lists"); DonaldsonThomasTheoryDictionary cites §1.33 in 4.2, 5.4, 7.1, 8.2 and its supplier contracts, and §5.14 in 0.2 and its supplier contracts; the head of #7182 has `### 1.33 Tensor products of quasi-coherent modules on stacks` before §1.34; the head of #8113 has `### 5.14 Dilatations of a section by a section of a line bundle on the base` after §5.13; both conflict with this head in this README. The title names the roadmap the pull request adds; the supplier additions are stated in the description.
- Seeded sample: the 15 targets lie in text unchanged since `3b35981` and not the pull request's own; none falls in a changed passage, so none was owed this round.
- Record: 0 headings, layers or Lean declarations removed or renumbered against the merge base `1852cce`; no file outside the pull request's four folders and its fingerprint record changes; no unit of this folder changes fingerprint.
- Automatic checks: all passed. Dependency check: `depcheck: 180 roadmaps, 1100 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`: no error; 66 warnings, each "declaration uses `sorry`".
- Two adders of one id: §1.33 (this pull request and #7182) and §5.14 (this pull request and #8113); the second to merge renumbers its addition and its citations.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared

Source independence: changed passages only; no passage changed since `3b35981`, so none compared this round (the previous review compared 6 passages with 2 sources, none shared; largest share among the pull request's passages Alper 2013, 7 of 10 locators); arrangement not compared (no layer added, removed or reordered); Fulton 1998 could not be read.

Research link: §1.33 is the theory of good moduli spaces (Alper 2013), the frame for moduli of semistable objects that DonaldsonThomasTheoryDictionary 4.2 uses. §5.14 is the Segre class of Fulton 1998, §4.1, the input of the local Euler obstruction behind the Behrend function. Rests on the README and the consumer's README.

Scope: mainstream mathematics — the added sections state results of Alper, Annales de l'Institut Fourier 63 (2013), venue read from the article's running head, and of Fulton, Intersection Theory, Springer 1998, as the README's references give it; neither is the pull request author's work.

## Filed text

Filed text: none found.

## Not verifiable

- Fulton 1998, §4.1 (cones and Segre classes in §5.14): no legal copy is readable here; the definition and the formulas were verified by computation instead.

## Source issues

- none

## For the human reviewers

- none
