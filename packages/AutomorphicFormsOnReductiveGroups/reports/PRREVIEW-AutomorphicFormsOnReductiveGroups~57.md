# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at a9a8991)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 46 changed lines since `86a2d65`, which repair the one small correction of the previous report: §2.1 keeps its statement and now names the pinned Tau Ceti theorem that proves it, and `Suggested.lean` no longer restates it. There is no finding. Two small corrections (a sentence of the module docstring and of the README that still calls "a gap" what the same text says the pin has; one sentence missing from the description) and three carried format notes, none blocking. The two points for the human reviewers stand.

## C01 — The module docstring and §2.1 still call the orbit-span predicate, its submodule and the Banach density theorem a contract CompactGroups has yet to meet, next to the sentence saying the pin has them

A reader of `Suggested.lean` is told two things in consecutive sentences: "The pin also has the orbit-span predicate `Representation.IsGFinite`, its submodule `Representation.gFiniteSubmodule` and the Banach case `ContRepresentation.dense_gFiniteSubmodule`" (lines 12–14), and that these same three "are a CompactGroups Layer 5 gap" (lines 15–17). The first is right: the three are declared at the pin in `TauCeti.RepresentationTheory.GFinite` and `TauCeti.RepresentationTheory.Compact.GFiniteDensity`. The README has the same leftover: the table of §2.1 (line 286) and the closing contract paragraph (line 1611) name the Banach theorem `gFiniteSubmodule_dense`, which is declared nowhere; the pin's name is `ContRepresentation.dense_gFiniteSubmodule`. The contract is on `main` already and this pull request did not introduce it, so it does not block.

The smallest change: delete the last sentence of that docstring paragraph ("The topology-free orbit-span predicate … are not restated here"), and in the README replace the name `gFiniteSubmodule_dense` by the pin's and let the contract paragraph say that the pinned Tau Ceti declarations above meet it (the prefix of §2.1, lines 279–286, then cites them as it now cites the locally convex theorem).

## C02 — The description does not say that §2.1 keeps its statement and names the Tau Ceti declaration, nor which theorem left `Suggested.lean`

For this roadmap the description, as far as it was read (it is long, and its end was not available), has the sentence "AutomorphicFormsOnReductiveGroups' `Suggested.lean` states no theorem." A reader does not learn from it that a theorem was removed, which one, or that the README changed with it, although the same paragraph says exactly this for HodgeClassesForJacquetLanglands, BorelRegulators and ExcursionOperatorsAndSpectralActionPartII. At this head the file drops `compactFinite_dense_locallyConvex`, and §2.1 gains the line naming `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`.

Text that would be right: "In AutomorphicFormsOnReductiveGroups, §2.1 keeps its statement of the locally convex density of compact-finite vectors and names `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`, which proves it; `Suggested.lean` drops its restatement `compactFinite_dense_locallyConvex` and states no theorem." If a later part of the description already says this, nothing is needed.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Carried. Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field. A clause "applied to `Res_{F/ℚ}G`" after the locator (line 915) would say which group the estimate is quoted for.

## N02 — The reductive enveloping centres remain a declared contract on LieHighestWeight

Carried, and on `main` already: §2.2 (lines 23, 329, 1613) still writes the reductive centre and Harish-Chandra isomorphisms as something LieHighestWeight is to provide. The repair offered is the same as for a new one: state it in LieHighestWeight as a new section at the end of Layer 9 and cite it, or cite the section or pinned declaration that now states it. (The other contract inherited from `main` is C01.)

## N03 — The Tau Ceti paragraph of the supplier contracts still says "coefficient fields Layer 8G"

Carried (line 1601). The Dependencies of Layer 5 cite ModularForms §8.2 for the same section; writing "§8.2" here too would make the two agree.

## Previous findings

The previous report had no finding (R); its small correction and three format notes are accounted for.

- C01 — repaired, with a leftover: "*In Tau Ceti:* `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`, the locally convex density theorem, stated for real or complex scalars, any compact group and continuous orbit maps" (§2.1, line 295); the sorried restatement is gone; the leftover is C01 above.
- N01 — not repaired: "(Arthur, §13, Proposition 13.2(b), p.71); this is the general bound" at line 915; written again as N01.
- N02 — partly repaired: the locally convex theorem is cited at the pin; both inherited contracts stay declared; written again as C01 and N02.
- N03 — not repaired: "coefficient fields Layer 8G" at line 1601; written again as N03.

## Verified sound

The diff changes one statement's record (§2.1) and removes its Lean restatement.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 locally convex density, README hypotheses against the pinned `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` | hypotheses side by side; `K` trivial; `E = 0`; rotations on `C(S¹)`; non-Hausdorff `K` | README: `ℂ`, compact Hausdorff `K`, joint continuity. Pin: `RCLike 𝕜`, compact `K` (no `T2Space K`), each orbit map continuous; `E` complete, `T2`, `LocallyConvexSpace ℝ E`. Joint ⇒ orbit by `k ↦ (k,v)`. `K = 1`: orbit `{v}`, span dim ≤ 1, set = `E`. `E = 0`: `{0}` dense. | README statement is the pin's with stronger hypotheses; the *In Tau Ceti* line describes the pin truly | none |
| §2.7 density of compact-finite vectors in the smooth topology (text now cites "§2.1's locally convex density theorem") | `K = SO(2)` on `C(S¹)` | smooth vectors `C^∞(S¹)`, Fréchet, action continuous in each `P_k`; compact-finite = trigonometric polynomials, dense in `C^∞`; Fourier coefficients of a smooth function decay faster than any power | consistent with §2.1 as cited | none |

Rows for untouched statements stand as in the previous review, of `86a2d65`.

Citations of other roadmaps in the two changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | CompactGroups Layer 5 | yes, "the Peter-Weyl theorem" | Peter–Weyl yes; the orbit-span predicate and Banach density are the contract inherited from `main` | met by the pinned Tau Ceti (C01) |
| §2.1 | CompactGroups §§0.1, 0.2, 2.2, 6.1, 6.4 | yes: Haar probability measure, Averaging, Complete reducibility, Characters, Isotypic projectors | yes | titles match the uses named |
| §2.1 | ArithmeticLocallySymmetricSpaces ALS.F.5 | yes | yes | relative cochains and compatible modules; unchanged since the previous review |
| §2.1 | LieGroups Layers 0 and 2 | yes | yes | exponential map; closed-subgroup theorem |
| §2.7 | LieGroups Layers 0, 1 and 2 | yes | yes | exponential map, `Ad`, closed-subgroup theorem |
| §2.7 | LieHighestWeight §3.1 | yes, "PBW, its Rees algebra and the linear Poisson bracket" | yes | PBW basis |
| §2.7 | AdelicAlgebraicGroups §3.5 | yes, "Algebraic heights" | yes | the height `H` |
| §2.7 | ArithmeticLocallySymmetricSpaces ALS.F.1 | yes, "Real points of linear algebraic groups and their maximal compact subgroups" | yes | linear real reductive groups |

- Change since `86a2d65` in the folder: `README.md` (10 lines replaced, one *In Tau Ceti* line added, one sentence about `Suggested.lean` removed) and `Suggested.lean` (the one theorem removed, the docstring rewritten). No layer, section, target or source added or removed; no name `compactFinite_dense_locallyConvex` remains in the README, and no other roadmap in the repository cites it.
- Folder change against `main`: 15 headings added, 0 removed, 0 layers removed or retitled; one Lean declaration removed (the restatement of the item the pin proves, which stays in §2.1 with its statement).
- Library declarations opened at the pin: 4 (`ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` in `TauCeti.RepresentationTheory.Compact.LocallyConvex.GFiniteDensity`; `ContRepresentation.dense_gFiniteSubmodule`; `Representation.IsGFinite`; `Representation.gFiniteSubmodule`).
- Description against the head: 51 README files and fifteen Lean files changed (counted: 51 and 15, nothing outside `TauCetiRoadmap/`); 107 + 32 = 139 and 139 + 47 = 186, as the title says; "states no theorem" true; the citations of §§6.5–6.6, 6.9 and 7.8 from PadicFamiliesPartII and LevelOneAutomorphicFormsForClassicalGroups found at this head; one sentence missing (C02).
- Source locators checked against the text: 0 new (the changed passages cite Bernstein–Krötz and Beuzart-Plessis–Chaudouard–Zydor exactly as before). Seeded sample: none of the fifteen targets lies in a changed passage.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives no error and no warning; the file has no declaration, so there is no signature to compare and no one-tactic probe to run.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here. Two open pull requests (the transfer of RiemannHypothesisForDirichletLFunctions' published theory to the general roadmaps, and the division of large layers into sections) have heads that conflict with this README; ids this pull request adds to suppliers that another adds too (AutomorphicLFunctionsAndLocalFactors AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 3 passages compared (the §2.1 record line, the docstring paragraph, the table row) with 1 text, the pinned Tau Ceti module's own docstring, none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

Scope: mainstream mathematics — automorphic forms and real reductive groups; the change since `86a2d65` adds no target. Bernstein–Krötz, Israel J. Math. 199 (2014); Salamanca-Riba–Vogan, Ann. of Math. 148 (1998), read on the paper's header; Gan–Savin, Forum Math. Pi 11 (2023), and BLGGT, Ann. of Math. 179 (2014), as the README gives them. No cited author is the pull request's author.

## Not verifiable

- The end of the description, beyond the part available to this review, was not read; C02 is conditional on it.
- The description's counts of contracts (186 closed, 139 turned into citations, 47 stated by consumers) and of consumer roadmaps were not recounted contract by contract; only their arithmetic and the file counts were.
- The description's sentences about other roadmaps' folders were not compared with those folders beyond their citations of this roadmap; each has its own review.
- Whether the pinned Tau Ceti also meets the LieHighestWeight contract of N02 was not settled (the pin has modules on reductive central characters; they were not compared with the contract).
- Kostant (1978), Vogan (1978) and Salamanca-Riba (1999): cited by locator only, as in previous reviews.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap through NoncompactQuantumSymmetry, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheory; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
