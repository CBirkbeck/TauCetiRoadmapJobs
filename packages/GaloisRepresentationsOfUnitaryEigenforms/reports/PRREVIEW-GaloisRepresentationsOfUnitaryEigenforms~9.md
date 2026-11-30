# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `11d52a8` (0 lines), so the round reads the pull request's title and description against this head. The one small correction of the previous review is repaired: the description now has a bullet naming the five supplier roadmaps this roadmap gains, and each of its statements about this roadmap was checked against the README and holds. No finding; one small correction (the bullet's list of newly cited sections of existing suppliers leaves out three sections) and no format note. Two points on the route's main source are left for the human reviewers, as before.

## C01 — The description's list of newly cited sections of existing suppliers leaves out three

The bullet on this roadmap under "What changes" says "Its new text also cites sections of existing suppliers that it did not cite before" and lists EndoscopicTransferAndUnitaryTraceComparison (§§4.9, 6.24, 10.26, 10.30), PotentialAutomorphyInfrastructurePartII (§§3.5, 3.6), PadicHodgeTheory (§5.3) and ArithmeticGaloisRepresentations (§§2.1, 2.4). A reader takes the list as complete, and it is not. Comparing the section citations of the README at the merge base (`30bd232`) with this head, three more are new: BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 (the merge base cites §§10.33c, 14.1, 14.2, 16.1 only; the head cites §15.1 in 7.3, 8.2, 8.4, on the *Needs:* line of 10.5, line 1985, and in the list of results taken from other roadmaps, line 2134), and PotentialAutomorphyInfrastructurePartII §3.4 and §4.1 (the merge base cites §§3.2, 3.3 only; the head cites §3.4 in 9.1, lines 1600 and 1605, §4.1 in 9.1, line 1576, and both in the list of results, lines 2149–2150). §15.1 is the one that matters most to a reader: the statement of the Summary about places above `ℓ` rests on it.

Extending the two entries would settle it: "PotentialAutomorphyInfrastructurePartII (§§3.4, 3.5, 3.6, 4.1)" and, added to the list, "BaseChangeAndGaloisRepresentationsForUnitaryGroups (§15.1)". All three sections exist on main under those numbers.

## Previous findings

The previous report (at `11d52a8`) had no findings (no R01); its one small correction is accounted for here.

- C01 of the previous report — repaired: the description now reads "GaloisRepresentationsOfUnitaryEigenforms gains five suppliers, all on main and named only by its Layer 10, its Summary, the paragraphs *In standard terms* of 1.1, 6.4, 7.3 and 8.2, …", with sections and *Needs:* lines.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Description: "gains five suppliers, all on main" | occurrences in the README, merge base → head, of each of the five names | AutomorphicGaloisRepresentationsPartII 0 → 19; SmoothRepresentationsOfLocalGroups 0 → 7; AutomorphicSpectralTheory 0 → 10; AutomorphicLFunctionsAndLocalFactors 0 → 5; SelmerIwasawaCohomology 0 → 4; all five folders on main | true; no sixth roadmap goes 0 → cited as a need |
| Description: where the five are named | section of each line that names one | overview 1, 1.1 1, 6.4 1, 7.3 1, 8.2 1, 9.2 1, Layer 10 intro 1, 10.2 3, 10.4 11, 10.5 13, 10.7 2, results list 5 | matches the description's list of places |
| Description: the *Needs:* lines | 10.2, 10.3, 10.4, 10.5, 10.7 read | AG2.x on 10.2, 10.4, 10.5; §§4.14a, 7.0b and §AL.R.4 on 10.4, 10.5; §§SR.2.2, SR.3.3 on 10.5; §2.9 on 10.7; Crystalline §§7.2–7.4 on 10.3 | each as the description says |
| Description: newly cited sections of existing suppliers | set difference of section citations, head minus merge base | listed and new: Endoscopic §§4.9, 6.24, 10.26, 10.30; PAI-II §§3.5, 3.6; PadicHodgeTheory §5.3; ArithmeticGaloisRepresentations §§2.1, 2.4. New and not listed: BaseChange §15.1; PAI-II §§3.4, 4.1 | incomplete: C01 |
| Description: the summary of Layer 10 (10.1–10.8) | the eight headings and the statements of 10.1, 10.2, 10.7, 10.8 | 8 headings added, 0 removed; each sentence of the summary names the subject of the heading it cites | true |
| Description: counts for the family | diff against the merge base, 22 folders | 122 added `### k.n` headings; 243 added lines beginning `**In standard terms.**`; 22 folders changed; 5 `Suggested.lean` files changed | "122", "243", "22", "five" all true |
| 10.1 (c), cited by the changed description ("compared with semisimplicity") | trivial representation of rank `p` over `𝔽_p`; rank 1 | `A = k`, `tr(1·1) = p = 0`: form degenerate, module semisimple; rank 1: `tr(1) = 1 ≠ 0` | "compared", not "is": true as worded |

The rows for the untouched statements stand as in the previous review, of `11d52a8`.

- Changed passages in the folder: 0 lines; `git diff 11d52a8 c985849` on the folder is empty. No statement, heading or Lean declaration changes.
- Title and description against this head: read in full (the description has six sections and no generated summary block). Every sentence about this roadmap was checked: the Layer 10 summary, the supplier bullet, the citations of its §§10.1–10.4, 10.7 and §1.3 by sibling roadmaps, and the sentence on its `Suggested.lean` docstring (lines 37–42 of that file). One omission: C01.
- Files changed outside the folder since `11d52a8`: 8, all in sibling folders of the family (7 READMEs, 1 `Suggested.lean` docstring); no heading changes; the four added lines that name this roadmap cite its §1.3 and §10.3, which this head defines. CrystallineRepresentationsAndKisinModules §§7.2, 7.3, 7.4, which 10.3 needs, are still under those numbers (README lines 1645, 1725, 1772).
- Cross-roadmap citations resolved on main for C01: PotentialAutomorphyInfrastructurePartII §3.4 (line 522) and §4.1 (line 763); BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 (line 847); SelmerIwasawaCohomology §2.9 (line 456).
- Record: the merge-base README has 9 layers; the head keeps the 9 ids and titles and adds Layer 10.
- Automatic checks: all passed for this folder; nothing changes outside the family's 22 folders. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output. The file has one `import Mathlib`, a docstring and a namespace and declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run.

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous review; the folder did not change, so nothing new is shared. Shared objects as before: Galois representations of definite unitary groups through `GL_n`, owned by BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 and cited here; the comparison of 9.2's modules of cocycles with Selmer groups, owned here (10.7); Taylor–Wiles data, owned by PotentialAutomorphyInfrastructurePartII §4.1 and cited in 9.1. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. The folder has no changed passage, so 0 passages were compared with 0 sources. Largest share of locators: [ShortProof], some 45 section references, not read. No layer is added, removed or reordered since `11d52a8`, so the arrangement was not compared again.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- [ShortProof] (a public repository at a fixed commit) was not read; nothing changed in the folder cites it.
- The seeded sample (1.2, 2.3, 3.1, 5.2, 5.6, 5.7, 6.1, 7.4, 8.2, 8.3, 9.1, 10.1, 10.2, 10.5, 10.7) lies wholly in untouched text and was not checked again, beyond the statements of 10.1, 10.2 and 10.7 read against the description.
- The description's statements about the 21 sibling roadmaps were not checked beyond the family-wide counts in the table; each sibling has its own review.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was not read, so wording and arrangement were not compared with it.
