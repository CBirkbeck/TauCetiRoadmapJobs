# Review of CongruenceModulesOfThetaLifts (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `f0da4ff`: accepted, with no finding. The change is in the supplier contract for FiniteReductiveGroups: labels and series idempotents are now cited as §§5.2, 5.7 instead of §5.7, which follows that roadmap at this head, where the definition of the label of a character stands in §5.2 and the idempotents and the uniqueness of the label in §5.7. Two format notes remain from the previous review, neither blocking, and two questions for the author stay open. The same three points are left for the human reviewers.

## N01 — Two arXiv preprints from 2026 are called "nearest published results"

The Origins of 7.8a (line 1289) and 7.16 (line 1805) use that phrase for Čoupek–Gazaki–Marmora and Bhatt–Gee–Kisin, which the References list as arXiv preprints. "Nearest results in the literature" would be accurate.

## N02 — "and on main" in the Dependencies of Layer 7 (line 2040) is process wording

"And outside this family" says the same and does not go out of date.

## Questions for the author

- 7.10c says that the formal proof's base-level sum carries the factor `d^{Z,P_0}_j`, equal to `D_0` by a separate statement, while the route of 7.11 writes the formal proof's bound with `D_0`. The two agree in value (7.8a). Which of the two is in the formal proof's statement behind 7.11? The repository of the formal proof could not be read.
- The Origin of 7.9 cites Dieulefait–Wiese, Proposition 6.1, with the journal reference; the number is 6.1 in arXiv:0905.1288v1. Is it the same in the published version? The published text is paywalled.

## Previous findings

- The previous review (of `f0da4ff`) raised no finding and no small correction. Its format notes:
- N01 — not repaired: "nearest published results" still stands for the two preprints, at lines 1289 and 1805; written again as N01.
- N02 — not repaired: "and on main" still stands, at line 2040; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Supplier contract for FiniteReductiveGroups (changed, line 2142): labels are §5.2, idempotents §5.7 | FiniteReductiveGroups README at this head: "has label" defined at line 1840 (in §5.2, heading at 1771); `z_m` at lines 2068–2069 (in §5.7, heading at 2049) | Definition of the label: in §5.2, no longer in §5.7 (moved since `f0da4ff`). `z_m z_{m′} = 0`, `Σ_m z_m = 1`, one label per character: §5.7 | holds | none |
| Same line, "a squarefree label carries one character, which is generic" | §5.7 statement, line 2070; `GL₂(𝔽_q)`, label `(X−a)(X−b)`, `a ≠ b` | §5.7: series of a squarefree label has exactly one character, generic. `GL₂`: the irreducible principal series, degree `q+1 = ψ₂(q)/(q−1)²`, one character, generic | holds | none |
| Same line, negative control: a label that is not squarefree | `GL₂(𝔽_q)`, label `(X−1)²` | series `{1, St}`: two characters, only `St` generic (§5.7 Check, line 2090); so "squarefree" is needed and is stated | holds | none |
| 7.1 (3), 7.4 (7), which cite §5.7 for the series idempotent only (lines 304–305, 394–395) | the cited object against §5.7 at this head | series idempotent `z_m` is still defined in §5.7; neither sentence cites §5.7 for the definition of a label | holds | none |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §5.2 | yes, README line 1771 | yes: cuspidal characters, and the definition of the label of a character (line 1840) | the definition moved here from §5.7 since `f0da4ff` |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §5.7 | yes, line 2049 | yes: uniqueness of the label, the idempotents `z_m` and their laws, one generic character for a squarefree label | |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §5.5 | yes, line 1926 | yes: Green's parametrisation | citation unchanged |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §5.11 | yes, line 2273 | yes: Shintani descent for `GL_n` | citation unchanged; its (e) now refers to §5.2 for the label |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §§6.1–6.4 | yes, lines 2469, 2529, 2557, 2615 | yes: depth-zero representations, parametrisation, labels | citation unchanged |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups §6.5 | yes, line 2644 | yes: the local type statement, with `z_f` of §5.7 | citation unchanged |
| Exact supplier contracts, From FiniteReductiveGroups | FiniteReductiveGroups, Conventions | yes, line 140 | yes: labels and the tame labelled form | citation unchanged |

- Source locators checked against the text: none in the changed passage (it cites supplier sections and no source); no target of the seeded sample is changed. 7.1 and 7.4 of the sample are named in the line's "Used in" clause; their own citations of §5.7 (lines 305, 321, 353, 395, 497) are of the series idempotent and still resolve, and 7.9 (line 755) already cites §§5.2, 5.5, 5.7.
- Cross-roadmap citations resolved at this head: the seven of the table above; the change of FiniteReductiveGroups since `f0da4ff` (38 lines of its README, one docstring line) moves the definition of the label from §5.7 to §5.2 and leaves the idempotents in §5.7.
- Record: no heading, layer or section is removed, renumbered or retitled by the change; `Suggested.lean` is unchanged since `f0da4ff`.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 37 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, no output. The file declares nothing (a single `import Mathlib` and the module docstring naming the headlines as not statable), so there is no `#check` comparison and no one-tactic probe to run.
- The pull request's text: the description does not speak of this contract line, and a section number corrected in a supplier list needs no mention; nothing in the title or description is contradicted by this head. Outside `TauCetiRoadmap/` the pull request changes nothing against its merge base; the files changed there since `f0da4ff` come from a merge of main.
- Overlap check: read ThetaChainsAndFrobeniusPrimeSums, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality and LengthBoundsInPadicFamilies (their scope as cited here); the change shares no new object with them. Owners as before: congruence modules, PadicFamilies §1.7a and LengthBoundsInPadicFamilies §1.7a; labels and series idempotents of `GL_n(𝔽_q)`, FiniteReductiveGroups §§5.2, 5.7, cited and not restated. No open pull request drops an id this README cites. The open pull request that divides the large layers into sections also changes this folder; its conflicts with this one lie in ten other READMEs, not here, and the description of this pull request names it.
- Source independence: changed passages only; 1 passage (the contract line, one section number added) compared with 0 sources, since it cites supplier sections and no source text; largest share [FormalProof], 130 of 141 locators, not readable; contents not compared, since no layer is added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups, after Hida (1981, 1986), Ribet (1976), Bloch–Kato (1990), Bellaïche–Chenevier (2009) and Emerton–Gee–Herzig (2013), as steps of Alpöge's announced proof of GRH for Dirichlet L-functions (2026). Rests on the README's summary and References.

## Not verifiable

- As in the previous review: [FormalProof] could not be read (its host is in no licence class of the sources service), and the published works cited without a readable text (Yamana 2014, Bloch–Kato 1990, Iovita–Marmora 2015) were not opened; none is in the changed passage.

## Source issues

- none

## For the human reviewers

- Scope: 11 of the 20 sections are labelled "particular to this proof"; their only references are [FormalProof] (a Lean repository) and [Announcement] (Alpöge, 20 November 2026), neither refereed (README, References).
- Licence: the [FormalProof] repository on GitHub could not be classified by the sources service, and its licence was not read.
- Not tested: [FormalProof] holds nearly all the locators and was not opened; the wording and arrangement checks and the Method labels were not compared against it.
