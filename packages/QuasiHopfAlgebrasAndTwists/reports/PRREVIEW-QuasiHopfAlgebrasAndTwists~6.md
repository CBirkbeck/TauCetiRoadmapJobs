# Review of QuasiHopfAlgebrasAndTwists (pull request #4748 at e20a1e1)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The folder is unchanged since the previous review of this same head, so this round read the pull request's title and description against the head: every sentence that could be checked agrees with it, and the one small correction of the previous report (the description called `21e7e66` the current head and left out `metadata.toml`) is repaired. The three points for the human reviewers stand (Kassel's book could not be read; the authorship paragraph; the link to an author-hosted corrections list).

## Previous findings

- none: the previous report (of `e20a1e1`) had no finding (R). Its one small correction:
- C01 (the description called `21e7e66` the current head, and omitted `metadata.toml`) — repaired: "The PR adds README.md, Suggested.lean and metadata.toml; the latest follow-up changes only README.md"; "historical head `21e7e66…` CI passed"; "current-head CI passed".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Description: "The cancellation check pins factor order only" (`twistedAssociator_eq_one_iff`, README 2.2) | `Φ=1`; `J=1`; `H=k^{C₂}`, `J=Σσ(g,h)p_g⊗p_h` | `Φᴶ=(1⊗J)⁻¹(id⊗Δ)(J)⁻¹(Δ⊗id)(J)(J⊗1)`; `J=1`: `1=1`; diagonal `J`: coefficient `σ(h,l)⁻¹σ(g,hl)⁻¹σ(gh,l)σ(g,h)`, equal to 1 iff `σ` is a 2-cocycle | iff true in both directions; order as README 2.2 |
| Description: "Suggested.lean states … normalized-twist target" (`normalized_twist`, README 2.1) | `J=1`; `H=0` | `J=1`: `Δ'=Δ`, `Φ'=1·1·Φ·1·1=Φ`, so `q'=q`; `H=0`: no algebra map `0→k`, so `QuasiData` is empty | statement consistent; Lean formula equals the README's `Φᴶ` |
| Description's supplier sentence against the README's supplier contracts | each named roadmap and section | FiniteTensorAndExactModuleCategories §0.1 (open, #4742); HopfBraidingAndDoubles (open, #4747); NonsymmetricTannakaReconstruction §4.2 (open, #3786); InductionRestriction Layer 7, PivotalSpherical §8.1, PresentationsOfMonoidalCategories on main | the list equals the README's six contract subsections |
| Description's pins and file list | toolchain, manifest, commits of the branch | Lean `v4.36.0-rc2`; Tau Ceti `2fd255d…`; Mathlib `1b1ccf4…`; three files added; last commit touches `README.md` only; SHA-256 of `Suggested.lean` is `c9a4ed9d…9830` | all as the description states |

The rows of the previous reviews stand for every statement of the folder, as in the previous review, of `e20a1e1`: the folder changed by 0 lines.

- Source locators checked against the text: none this round (no passage changed).
- Library declarations opened: none newly cited; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved at main or the open heads: 11 (FiniteTensorAndExactModuleCategories §0.1; HopfBraidingAndDoubles §§1.1, 1.2, 3.1, 3.2; NonsymmetricTannakaReconstruction §4.2; TensorFibreFunctorsAndReconstruction §2.3; QuantumGroupsAtRootsOfUnity §2.1; InductionRestriction Layer 7; PivotalSpherical §8.1; PresentationsOfMonoidalCategories present on main).
- Automatic checks: all passed; nothing changed outside the folder. Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (two, lines 73 and 82).
- Overlap facts: no other open pull request changes this roadmap, no cited id is dropped, none is defined only by an open revision.
- Pull request text read against the head: title and every paragraph of the description; no sentence contradicted, no change left unstated (it says the pull request adds the three files).

Overlap check: read HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction, QuantumGroupsAtRootsOfUnity; nothing shared: ordinary R-matrices are HopfBraidingAndDoubles', the reconstructed-double comparison TensorFibreFunctorsAndReconstruction's (§2.3), Lusztig's `Θ` QuantumGroupsAtRootsOfUnity's (§2.1); quasi-bialgebras, twists and `D^ω(G)` are owned here only.

Source independence: changed passages only; 0 passages compared (the folder did not change); largest share EGNO, 13 of 29 locators at the earlier full review; arrangement not compared again (no layer added, removed or reordered). Kassel could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik 2015 §§5.12–5.14; the twisted double of Dijkgraaf–Pasquier–Roche 1990, Majid (arXiv 1997) and Goff–Mason (arXiv 2009); used by finite quasi-Hopf reconstruction (EGNO Theorem 5.13.7). Rests on the README's sources and the texts read.

## Not verifiable

- [Kassel] Chapter XV (§§XV.1–XV.5, Propositions XV.1.2 and XV.2.2, pp. 371–372, and `F = J⁻¹`): no legal copy; the formulas attributed to it were checked by computation only (earlier review); untouched.
- [DPR]: not read; the credit in 4.2 was checked against Majid's abstract and Proposition 3.3 only (earlier review); untouched.
- The description's statements that the hosted build passed at `601e7b3`, `21e7e66` and `e20a1e1`: the hosted runs were not opened; the local elaboration at `e20a1e1` passes.

## Source issues

- **Error** in EGNO at Example 5.13.6, printed page 114: the source says the element α has coefficient ω(g,g⁻¹,g) at p_g, with β = 1; it should be ω(g,g⁻¹,g)⁻¹, as the first identity of (5.28) forces; affects a stated result; corrected in print at the authors' corrections list dated November 8, 2026, entry for p. 114.

## For the human reviewers

- Not tested: [Kassel] Chapter XV, second in locators (8 of 29) and the only source of Layer 3, could not be read; wording and arrangement were not compared with it.
- Scope: the README carries an authorship paragraph naming a drafting assistant and a GitHub handle (README lines 25–28); whether roadmap text carries such a paragraph is a project decision.
- Licence: the README links the [EGNO] corrections list on an author's page (README lines 229 and 343); it was read there and is dated as cited. Whether a README links an author-hosted file that changes in place is a project decision.
