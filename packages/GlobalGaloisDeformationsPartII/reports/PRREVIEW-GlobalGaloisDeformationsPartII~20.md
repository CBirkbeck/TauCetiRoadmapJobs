# Review of GlobalGaloisDeformationsPartII (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted. Since the last review (b41d2ab) nothing in this folder changed; the pull request's change here is still the eight lines that cite AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 instead of the whole of §AL.3, and that section exists and states what Layer 9 uses. The title and description, read against this head, describe that change correctly. There are no findings; one small correction and two format notes carry over, all on text this pull request did not write, and none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: Exact supplier contracts (`TauCetiRoadmap/GlobalGaloisDeformationsPartII/README.md`, lines 1437–1617) keep 26 "What … must provide" contracts

These were on `main` before this pull request, which introduces none; it only sharpens the section number inside one of them (line 1607). Each names a prerequisite that no supplier section states yet. For that one, §AL.3.10.13 constructs the correspondence but does not mention a finite coefficient field, a chosen stable lattice or its residual representation, which §9.1 needs. They are listed once, for a pull request of their own. The repair, contract by contract, is to state it in the named supplier as a new section at the end of the layer the contract names and cite that section, or, where the statement is special to this roadmap (the lattice witness of §9.1 is a candidate), to state it here.

## N01 — Untouched text: Scope and ownership, second bullet (README line 1396), "results below" points upward

"The Sha and relative-annihilation results below" refers to §§2.2–2.3 and §5.4, which stand before this section; "above" would be right.

## N02 — Untouched text: References (README lines 1637–1654) have no entry for Skinner–Wiles

Lines 1402, 1587 and 1595 cite Skinner–Wiles, but the reference list has no entry for the paper. One line would serve all three.

## Previous findings

The previous report had no finding (no R01). Its remarks:

- C01 — not repaired: the 26 inherited contracts stand (26 occurrences of "must provide"); written again as C01.
- N01 — not repaired: line 1396 still says "below"; written again as N01.
- N02 — not repaired: no Skinner–Wiles entry in the references; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.1's supplier, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13: both directions between cuspidal GLₙ representations with finite-order central character and irreducible finitely ramified representations with finite-order determinant | n=1; n=1 with the twist by ‖·‖ˢ, s not torsion; level D=0 | n=1: finite-order idele class characters ↔ finite-order Galois characters, by reciprocity; the ‖·‖ˢ twist has infinite-order central character and infinite-order determinant, excluded on both sides alike; D=0 gives an everywhere-lisse sheaf | consistent; the supplier's own Check gives the same rank-one value | none |

The diff since b41d2ab changes no statement; the rows for the untouched statements stand as in the previous review, of b41d2ab.

No section of the README changed since the last review. The citations of the sections this pull request changes against `main`, resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes: both directions, finite-order central character and determinant | that folder is unchanged since b41d2ab |
| §9.1 | ArithmeticGaloisRepresentations §§1.1–1.2, 1.6–1.11 | yes | yes | as read in the earlier review; not changed by this pull request |
| §9.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| §9.2 | LocalGaloisDeformationRings §2.30 | yes | yes | as read in the earlier review |
| §9.2 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | as read in the earlier review |
| §9.2 | FunctionFieldArithmetic §5.8 | yes | yes | as read in the earlier review |
| §9.4 | ArithmeticGaloisRepresentations §§7.2–7.7 | yes | yes | as read in the earlier review |
| §9.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| §9.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| Scope and ownership, line 1403 | ModularityAndLanglandsExtensions §§2.28, 2.48, 4.2 | yes: lines 927, 1172, 2065 | yes | that folder changed since b41d2ab near lines 1403 and 1506 only; these three sections are untouched (§4.2 moved down five lines) |

- Source locators checked against the text: 0 in this round; the folder is unchanged, so no sampled target falls in a changed passage, and the sample stands as checked earlier.
- Library declarations opened: none; neither file of the folder changed.
- Cross-roadmap citations resolved at this head: the 8 changed lines, all to §AL.3.10.13 (heading at line 2097 of that README), and the three ModularityAndLanglandsExtensions sections above.
- The README as a record: 11 layers at the merge base, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 158 roadmaps, 837 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates; the only messages are `declaration uses sorry` at 128:8 and 147:8.
- Automatic checks: all passed in the worker's run. Outside the roadmap folders the pull request changes only its fingerprint-change record; the head merges cleanly with main. The one other open pull request that changes this folder merges cleanly with this one.
- Title and description against this head: the first bullet of the description (prerequisite citations narrowed to the sections used) covers this folder's change of 8 lines; no sentence is contradicted by the folder, and the change removes no section, declaration or supplier. Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GL2ModularityLifting and PotentialModularityAndCompatibleSystems for the earlier review; nothing this roadmap states has changed since, and the function-field GLₙ correspondence has one owner, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13; nothing shared.

Source independence: changed passages only: none changed since b41d2ab, so 0 passages compared; largest share as counted earlier, FKP22, 95 of 181 locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the lifting and automorphy theorems of Fakhruddin–Khare–Patrikis (2022), built on their relative deformation theory (2021); Layer 9, which the change touches, is their §8, combining the lifting theorem with L. Lafforgue's correspondence for GLₙ over function fields. Rests on FKP22 as read and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source, only a sharper supplier citation; the headline targets are FKP22 (Invent. Math. 228, 2022, per the README's reference; arXiv v5 read) and FKP19 (Duke Math. J. 170, 2021, per the README's reference; arXiv v5 read).

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not checked.
- The journal venues of FKP22 and FKP19 were taken from the README's reference entries; the arXiv texts do not state them.

## Source issues

- none

## For the human reviewers

- none
