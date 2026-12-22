# Review of GlobalGaloisDeformationsPartII (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted. Since the last review (79dc593) the README and `Suggested.lean` of this roadmap are unchanged: the 37 changed lines are in its generated `PROGRESS.md` and `STATUS.md`, brought in from `main`, and what they say about §0.7 is mathematically right. The change this pull request makes here, citing AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 instead of the whole of §AL.3, still resolves to a section that states what Layer 9 uses. There are no findings; one small correction and two format notes carry over, all on text this pull request did not write, and none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: Exact supplier contracts (`TauCetiRoadmap/GlobalGaloisDeformationsPartII/README.md`, lines 1437–1617) keep 26 "What … must provide" contracts

These were on `main` before this pull request, which introduces none; it only sharpens the section number inside one of them (line 1607). Each names a prerequisite that no supplier section states yet. For that one, §AL.3.10.13 constructs the correspondence but does not mention a finite coefficient field, a chosen stable lattice or its residual representation, which §9.1 needs. They are listed once, for a pull request of their own. The repair, contract by contract, is to state it in the named supplier as a new section at the end of the layer the contract names and cite that section, or, where the statement is special to this roadmap (the lattice witness of §9.1 is a candidate), to state it here.

## N01 — Untouched text: Scope and ownership, second bullet (README line 1396), "results below" points upward

"The Sha and relative-annihilation results below" refers to §§2.2–2.3 and §5.4, which stand before this section; "above" would be right.

## N02 — Untouched text: References (README lines 1637–1654) have no entry for Skinner–Wiles

Lines 1402, 1587 and 1595 cite Skinner–Wiles (1999), but the reference list has no entry for the paper. One line would serve all three.

## Previous findings

The previous report had no finding (no R01). Its remarks:

- C01 — not repaired: the 26 inherited contracts stand; written again as C01.
- N01 — not repaired: line 1396 still says "below"; written again as N01.
- N02 — not repaired: no Skinner–Wiles entry in the references; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.7 dichotomy, as `STATUS.md` and `PROGRESS.md` now report it for any ℤ_p-extension K′/K (FKP22 §3, p.11) | V=𝔽₃, F=ℚ, K=ℚ(μ₃), D=1; class cutting out ℚ(μ₉); then trivial class | [K_z∩K∞:K]=3, the first layer ℚ(μ₉); trivial class gives 1; degree 9 would need a cyclic quotient of order 9, exponent 3 forbids it | true; the source states the same alternative | none |
| `PROGRESS.md`: when pⁿ kills the coefficients, a common subextension is a layer | n=0; n=1; n=2, p=3 | n=0: V=0, K_z=K, layer 0; n=1: layers 0, 1; n=2: degrees 1, 3, 9, the subgroups of ℤ/9 | true | none |
| `PROGRESS.md`: a subextension is in the n-th layer iff pⁿ kills its Galois group | M=K; M=layer m; M=K′ | group 1, killed by p⁰; ℤ/pᵐ killed by pⁿ iff m≤n; ℤ_p killed by no pⁿ, and K′ is in no layer | true in both directions | none |
| `STATUS.md`: no nonzero trivial quotient forces K_z∩K·A=K | p=3, action by −1; action by 1 | (σ−1)v=−2v=v, spans 𝔽₃: degree 1; trivial action: span 0, criterion silent, degree 3 occurs | agrees with the Checks of §0.7 | none |

The rows for the untouched statements stand as in the previous review, of 79dc593.

No section of the README changed since the last review. The citations of the sections this pull request changes against `main`:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes: both directions, finite-order central character and determinant | text identical at 79dc593, the merge base, main and this head |
| §9.1 | ArithmeticGaloisRepresentations §§1.1–1.2, 1.6–1.11 | yes | yes | as read in the previous review; not changed by this pull request |
| §9.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| §9.2 | LocalGaloisDeformationRings §2.30 | yes | yes | as read in the previous review |
| §9.2 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | as read in the previous review |
| §9.2 | FunctionFieldArithmetic §5.8 | yes | yes | as read in the previous review |
| §9.4 | ArithmeticGaloisRepresentations §§7.2–7.7 | yes | yes | as read in the previous review |
| §9.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| §9.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2097 | yes | as above |
| Scope and ownership, line 1403 | ModularityAndLanglandsExtensions §§2.28, 2.48, 4.2 | yes: lines 927, 1172, 2060 | yes | this pull request edits that folder; these three sections are unchanged since 79dc593 |
| Scope and ownership, line 1403 | AutomorphicSpectralTheory §7.1 | yes: line 3681 | yes | unchanged since 79dc593 |
| Scope and ownership, line 1402 | ClassicalSerreModularity §I.1 | yes: line 302 | yes | unchanged since 79dc593 |

- Source locators checked against the text: 2 (FKP22 §3 on the cyclotomic tower, pp.10–11; Lemma 2.1, p.10). Of the seeded sample only §0.7 falls in what changed; the other fourteen lie in untouched text and were not read again.
- The README as a record: 11 layers at the merge base, none removed, retitled or added; `PROGRESS.md` and `STATUS.md` equal those on main.
- Library: the four new theorem names the generated files link are for Tau Ceti at 9c8134d, the revision they state; they are not at the repository's pin (f98bd9c), and neither the README nor `Suggested.lean` uses them.
- Dependency check: `depcheck: 74 roadmaps, 279 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates; the only messages are `declaration uses sorry` at 128:8 and 147:8.
- Automatic checks: all passed in the worker's run. Outside the roadmap folders the pull request changes only its fingerprint-change record; the head merges cleanly with main.
- The title and description agree with this folder's change against main (8 lines, citations and supplier contract only).
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GL2ModularityLifting and PotentialModularityAndCompatibleSystems for the previous review; nothing this roadmap states has changed since, no other open pull request changes this folder, and the function-field GLₙ correspondence has one owner, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13; nothing shared.

Source independence: changed passages only: the §0.7 passages of the two generated files compared with 1 source (FKP22 §3, p.11), none shared; largest share as counted earlier, FKP22, 95 of 181 locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the lifting and automorphy theorems of Fakhruddin–Khare–Patrikis (2022), built on their relative deformation theory (2021); Layer 9, which the change touches, is their §8, combining the lifting theorem with L. Lafforgue's correspondence for GLₙ over function fields. Rests on FKP22 as read and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source, only a sharper supplier citation; the headline targets are FKP22 (Invent. Math. 228, 2022, per the README's reference; arXiv v5 read) and FKP19 (Duke Math. J. 170, 2021, per the README's reference; arXiv v5 read).

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not checked.
- The four new Tau Ceti theorems named in the generated files are later than the pin, so their Lean statements were not opened; the mathematics reported was checked by hand.
- The journal venues of FKP22 and FKP19 were taken from the README's reference entries; the arXiv texts do not state them.

## Source issues

- none

## For the human reviewers

- none
