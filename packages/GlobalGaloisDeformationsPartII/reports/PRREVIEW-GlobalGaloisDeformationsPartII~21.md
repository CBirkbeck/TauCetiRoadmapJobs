# Review of GlobalGaloisDeformationsPartII (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted. The folder is unchanged since the last review, which read this same head; the pull request's change here remains the eight lines that cite AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 instead of the whole of §AL.3, and that section exists under the quoted title and states what Layer 9 uses. This round read the title and description against the head: no sentence is contradicted by this folder and no change to it is left unstated. There are no findings; one small correction and two format notes carry over, all on text this pull request did not write, and none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: Exact supplier contracts (`TauCetiRoadmap/GlobalGaloisDeformationsPartII/README.md`, lines 1437–1617) keep 26 "What … must provide" contracts

These were on `main` before this pull request, which introduces none; it only sharpens the section number inside one of them (line 1607). Each names a prerequisite that no supplier section states yet. For that one, §AL.3.10.13 constructs the correspondence in both directions but mentions no finite coefficient field, no chosen stable lattice and no residual representation, which §9.1 needs. They are listed once, for a pull request of their own. The repair, contract by contract, is to state it in the named supplier as a new section at the end of the layer the contract names and cite that section, or, where the statement is special to this roadmap (the lattice witness of §9.1 is a candidate), to state it here.

## N01 — Untouched text: Scope and ownership (README line 1396), "results below" points upward

"The Sha and relative-annihilation results below" refers to §§2.2–2.3 and §5.4, which stand before this section; "above" would be right.

## N02 — Untouched text: References (end of the README) have no entry for Skinner–Wiles

Lines 1402, 1587 and 1595 cite Skinner–Wiles, but the reference list has no entry for the paper. One line would serve all three.

## Previous findings

The previous report had no finding (no R01). Its remarks:

- C01 — not repaired: the 26 inherited contracts stand (26 occurrences of "must provide"); written again as C01.
- N01 — not repaired: line 1396 still says "below"; written again as N01.
- N02 — not repaired: no Skinner–Wiles entry under References; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.1's supplier, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13: both directions between cuspidal GLₙ representations with finite-order central character and irreducible finitely ramified representations with finite-order determinant | n=1; the twist by ‖·‖ˢ with q⁻ˢ not a root of unity; level D=0 | n=1: finite-order idele class characters ↔ finite-order Galois characters; the twist takes value q⁻ˢ on a degree-one Frobenius, infinite order on both sides, excluded alike; D=0 gives an everywhere-lisse sheaf | consistent with the supplier's rank-one Check | none |
| §9.1 Check (line 1253), finite order of the determinant of a witness | Teichmüller value in 𝔽₉×; 1+3 in ℤ₃× | \|𝔽₉×\|=8, so the order divides 8; 4ᵐ≡1+3m mod 9 for m=1,2 gives 4, 7, and 4ᵐ≠1 for every m≥1 (1+3ℤ₃ is torsion-free) | true | none |

The diff since 26b4db1 is empty and changes no statement; the rows for the untouched statements stand as in the previous review, of 26b4db1.

No section of the README changed since the last review. The citations of the sections this pull request changes against `main`, resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: heading at line 2097, "Leveled shtukas and ramified rank induction" | yes: automorphic-to-Galois and the reverse, finite-order central character and determinant | the lattice witness is the inherited contract of C01 |
| §9.1 | ArithmeticGaloisRepresentations §§1.1–1.2, 1.6–1.11 | yes | yes | as read in the earlier review; not changed by this pull request |
| §9.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| §9.2 | LocalGaloisDeformationRings §2.30 | yes | yes | as read in the earlier review |
| §9.2 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | as read in the earlier review |
| §9.2 | FunctionFieldArithmetic §5.8 | yes | yes | as read in the earlier review |
| §9.4 | ArithmeticGaloisRepresentations §§7.2–7.7 | yes | yes | as read in the earlier review |
| §9.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| §9.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |

- Source locators checked against the text: 0 in this round; the folder is unchanged, so no sampled target falls in a changed passage, and the sample stands as checked earlier.
- Library declarations opened: none; neither file of the folder changed.
- Cross-roadmap citations resolved at this head: the 8 changed lines (README lines 1256, 1268, 1297, 1309, 1317, 1403, 1605, 1607), all to §AL.3.10.13; no citation of a bare §AL.3 remains in the README.
- The README as a record: 11 layers at the merge base, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 164 roadmaps, 939 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates; the only messages are `declaration uses sorry` at 128:8 and 147:8.
- Automatic checks: all passed in the worker's run. Outside the roadmap folders the pull request changes only its fingerprint-change record; the head merges cleanly with main. The one other open pull request that changes this folder merges cleanly with this one. `metadata.toml` has `core = true`.
- Title and description against this head: the title and the first bullet of the description (prerequisite citations of AL.0–AL.5 narrowed to the sections used) cover this folder's change of 8 lines; no sentence is contradicted by the folder, and the change removes no section, declaration or supplier and adds none. Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GL2ModularityLifting and PotentialModularityAndCompatibleSystems for the earlier review; nothing this roadmap states has changed since, and the function-field GLₙ correspondence has one owner, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13; nothing shared.

Source independence: changed passages only: none changed since 26b4db1, so 0 passages compared; largest share as counted earlier, FKP22, 95 of 181 locators; no layer is added, removed or reordered, so the arrangement was not compared.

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
