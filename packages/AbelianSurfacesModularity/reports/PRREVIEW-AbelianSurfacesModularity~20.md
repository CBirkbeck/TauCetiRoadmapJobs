# Review of AbelianSurfacesModularity (pull request #5059 at 54df0c2)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `55cb48f`, together with a first reading of the pull request's title and description as they now stand. The one changed sentence, the supplier contract for ShimuraVarieties §8.24, now states the fixed pairing values ζ and ζ′ and the field ℚ(ζ, ζ′), and agrees with §8.24 at this head; the title and description agree with this folder's change (one declared contract becomes a citation of the new §8.24, no heading or Lean declaration changes). No finding; two small corrections on untouched text, neither blocking, no format note, and nothing left for a human to decide.

## C01 — Untouched text: the README cites sources by line numbers of a private text extraction

A reader holding the published or arXiv text cannot use these numbers. For example §0.1 (line 55) cites "BCGP25 Definition 1.8.25 and Remark 1.8.26, §1.8.24, p. 16, line 750", and the opening sentence of the References explains the line locators as those of numbered extractions. Each such locator already carries its theorem or section number and usually its printed page, so the "line N" and "lines N–M" parts and that sentence can be dropped, in this pull request or a separate one. This pull request does not touch these passages; the point is carried from the previous review.

## C02 — Eleven supplier contracts remain declared as "must provide" paragraphs, as on `main`

The supplier contracts still carry eleven declared contracts that no supplier section states (three addressed to AbelianSchemesAndArithmeticModuli, two to GSp4NonregularModularityLifting, and one each to FaltingsFinitenessAndIsogenyTheorems, NeronModelsAndSemistableAbelianVarieties, PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLifting, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicLFunctionsAndLocalFactors; lines 1081–1182). All are on `main` already and this pull request neither adds nor changes one; it closes the twelfth. Each is settled the way the ShimuraVarieties one was: state the statement in the supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap where it is special to it.

## Previous findings

- The previous report (of `55cb48f`) had no finding (no R-numbered point) to repair.
- Its small correction on the §8.24 contract sentence is repaired: the sentence now reads "with fixed Weil-pairing value a primitive ℓ-th root of unity ζ′, for a prime ℓ not dividing N, gives over ℚ(ζ, ζ′) a geometrically connected cover with group Sp_(2g)(𝔽_ℓ)".
- Its small correction on line locators is not repaired (untouched text): written again as C01.

## Verified sound

| Statement | Instances tried | Values computed (README / supplier) | Result | Change |
|---|---|---|---|---|
| Contract sentence for ShimuraVarieties §8.24 (changed) | g=2,N=3,ℓ=2; g=1,N=3,ℓ=2; g=2,N=4,ℓ=3; ℓ∣N | ζ′=−1, ℚ(ζ,ζ′)=ℚ(ζ₃), degree 720=\|Sp₄(𝔽₂)\|; 6=\|SL₂(𝔽₂)\|; ℚ(i,ζ₃), 51840, connected only with ζ′ fixed (else 2 components); ℓ∣N excluded on both sides | sentence equals §8.24's second assertion | none |
| "connected fixed-pairing chart … with pairing value ζ" vs §8.24 first assertion | N=3; N=4 | φ(3)=2, φ(4)=2 pairing fibres = number of components of M_N⊗ℂ; each fibre Y_N^ζ one component | holds | none |
| §4.8 *Needs:* ShimuraVarieties §§1.2, 5.0, 8.24 (cites the changed sentence's section) | g=2, N=3, ℓ=2 | 2∤3; cover group S₆≅Sp₄(𝔽₂), 720/120=6; §8.24 formation commutes with field extension | §8.24 gives what §4.8 uses | none |

The rows for the untouched statements stand as in the previous review, of `55cb48f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From TauCetiRoadmap.ShimuraVarieties | ShimuraVarieties §8.24 | yes, at this head (added by this pull request; ShimuraVarieties is on `main`) | yes: P_ℓ^{ζ′} is an Sp_(2g)(𝔽_ℓ)-torsor over Y_N^ζ⊗ℚ(ζ,ζ′), geometrically connected, compatible with universal family and level change | since `55cb48f`, §8.24 takes smoothness of Sp_(2g) over ℤ from Tau Ceti `TauCeti.Symplectic.instSmoothCoordinateHopfAlgebra` (present at the pin, `TauCeti/Algebra/AlgebraicGroup/Symplectic/Smooth.lean`) and adds §8.12 to its needs; its statement is unchanged |
| §4.8 | ShimuraVarieties §§1.2, 5.0, 8.24 | yes (headings 1.2, 5.0, 8.24 at this head) | yes | unchanged since `55cb48f` |

- Pull request text against the head: 23 README files changed and no Lean file (as stated); gap tokens removed per consumer sum to 26 over 14 consumer READMEs (this roadmap 12 → 11); 24 new units over 9 suppliers by the table; ShimuraVarieties §8.24 listed; "Every cited roadmap is on `main`" holds for this folder's one new citation; the batch #4867 is on `main`. For this folder: 0 headings and 0 Lean declarations removed or added, 10 layers at the merge base and at the head. Nothing to correct.
- Record: the only text this pull request removes from the folder is the declared contract on prime-to-level Siegel monodromy, replaced by the citation; no layer, item or id removed or retitled.
- Seeded sample: none of the sampled targets lies in the changed sentence or cites it; §4.8, the one section that uses §8.24, was checked against its sources in the previous review and is unchanged.
- Other open pull requests (#4628, #4629, #4856) conflict with this one only in other folders; the description states the order for those.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII; nothing shared. Prime-to-level monodromy of Siegel charts has one owner, ShimuraVarieties §8.24.
- Dependency check: `depcheck: 34 roadmaps, 185 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. ShimuraVarieties is line 114 of the merge order, this roadmap line 437.
- Automatic checks: all pass. `lake env lean` on Suggested.lean: exit 0, no message (the file states no declaration: every headline is named in its docstring as not statable; no `sorry`, no `set_option`, nothing for a `#check @name` comparison or a one-tactic probe).

Source independence: changed passages only: 1 changed passage, which restates a supplier section and cites no source, so nothing to compare; largest share BCGP25, 172 of 201 source citations as counted in the previous review (a roadmap of that article's theorems); arrangement not compared, as no layer is added, removed or reordered.

Research link: the headline targets are the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni 2025; §4.8 is the odd-theta moduli of Boxer–Calegari–Gee–Pilloni 2021, §10.2, used in the 2–3 switch. Rests on the README Summary and on BCGP25 §9.2 and BCGP21 §10.2 as read in the previous review.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
