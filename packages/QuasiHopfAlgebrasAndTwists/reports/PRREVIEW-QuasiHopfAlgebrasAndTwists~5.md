# Review of QuasiHopfAlgebrasAndTwists (pull request #4748 at e20a1e1)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 8 lines changed since `21e7e66`; the previous report had no finding, and its one small correction (the adjective "nilpotent" for `Θ` in 3.1) and its one format note (the PDF page of the corrections list) are both repaired as proposed, with no new problem. There is one small correction, to the description (it still calls `21e7e66` the current head), and no format note; the three points for the human reviewers stand (Kassel's book could not be read; the authorship paragraph; the link to an author-hosted corrections list).

## C01 — The description still calls `21e7e66` the current head

The description's fourth paragraph says "current head `21e7e6684a50f7673a6795b7f5987aaa9c1bf720` [CI] passed", while its last paragraph says the head is `e20a1e1` and that "current-head CI is pending"; a reader cannot tell from the first which head the passed run belongs to. "The build passed at `21e7e66`" in the fourth paragraph would agree with the last one. In the same paragraph, "This revision changes only README.md and Suggested.lean" leaves out the folder's third file, `TauCetiRoadmap/QuasiHopfAlgebrasAndTwists/metadata.toml` (one line), which the pull request also adds; and the latest revision itself changes only `README.md`.

## Previous findings

- none: the previous report (of `21e7e66`) had no finding (R). Its small correction and format note:
- C01 (`Θ` is not nilpotent, and is the inverse of Lusztig's) — repaired: "It is distinct from the quasi-R-matrix `Θ` of QuantumGroupsAtRootsOfUnity §2.1 (Lusztig’s, up to inversion)." (3.1, line 179).
- N01 (PDF page of the corrections list) — repaired: "dated November 8, 2026, entry for printed p.114, Example 5.13.6" in 4.1 (line 230) and in References (line 344).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.1 changed sentence on `Θ` against QuantumGroupsAtRootsOfUnity §2.1 at its open head | heading of §2.1; `Θ₀`; relation to Lusztig's | heading "2.1 The quasi-R-matrix `Θ`"; `Θ₀ = 1⊗1`; Conventions: this `Θ` is the inverse of Lusztig's; §5.1: `Θ⁻¹ = (ψ⊗ψ)(Θ)` is Lusztig's | sentence true |
| 3.1 quasi-hexagon at `Φ=1` (the statement the changed sentence introduces) | every `Φ` leg set to 1 | `(id⊗Δ)R = R₁₃R₁₂`; ordinary R-matrix, with `R₀` not required to be `1⊗1`-normalised and no `ψ`: a different object from `Θ` | distinction real |
| 4.1 corrected `α` and its changed locator, against the corrections list | date line; entry label; `C₃` | list dated November 8, 2026; entry "p. 114, Example 5.13.6" replaces `ω(g,g⁻¹,g)` by its inverse; README `α=Σω(g,g⁻¹,g)⁻¹p_g`; `ω(1,2,1)=ζ` gives `α₁=ζ⁻¹` | locator and statement agree with the source |

The rows of the previous review, of `21e7e66`, stand for every untouched statement; the diff changes no statement and no Lean line.

- Source locators checked against the text: 2 in the [EGNO] corrections list (EGNOcorr lines 8 and 270).
- Cross-roadmap citations resolved: 1 (QuantumGroupsAtRootsOfUnity §2.1 at its open head, with its Conventions and §5.1 for the inversion).
- Library declarations: none newly cited; `Suggested.lean` is unchanged since `21e7e66`.
- Automatic checks: all passed; nothing changed outside the folder. Dependency check: `depcheck: 50 roadmaps, 195 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (two, lines 73 and 82).
- Overlap facts: no other open pull request changes this roadmap, no cited id is dropped, none is defined only by an open revision.
- Pull request text read against the head: C01 above; the suppliers, the pins and the follow-up paragraph on the two repairs agree with the head.

Overlap check: read HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction, QuantumGroupsAtRootsOfUnity; nothing shared: ordinary R-matrices are HopfBraidingAndDoubles', the reconstructed-double comparison TensorFibreFunctorsAndReconstruction's, Lusztig's `Θ` QuantumGroupsAtRootsOfUnity's; quasi-bialgebras, twists and `D^ω(G)` are owned here only (as in the previous review; the change touches no ownership).

Source independence: changed passages only; 3 passages compared with 1 source (the [EGNO] corrections list), none shared; largest share EGNO, 13 of 29 locators at the earlier full review, arrangement not compared again (no layer added, removed or reordered). Kassel could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik 2015 §§5.12–5.14; the twisted double of Dijkgraaf–Pasquier–Roche 1990, Majid (arXiv 1997) and Goff–Mason (arXiv 2009); used by finite quasi-Hopf reconstruction (EGNO Theorem 5.13.7). Rests on the README's sources and the texts read.

## Not verifiable

- [Kassel] Chapter XV (§§XV.1–XV.5, Propositions XV.1.2 and XV.2.2, pp. 371–372, and `F = J⁻¹`): no legal copy; the formulas attributed to it were checked by computation only (earlier review); untouched by this change.
- [DPR]: not read; the credit in 4.2 was checked against Majid's abstract and Proposition 3.3 only (earlier review); untouched by this change.

## Source issues

- **Error** in EGNO at Example 5.13.6, printed page 114: the source says the element α has coefficient ω(g,g⁻¹,g) at p_g, with β = 1; it should be ω(g,g⁻¹,g)⁻¹, as the first identity of (5.28) forces; affects a stated result; corrected in print at the authors' corrections list dated November 8, 2026, entry for p. 114.

## For the human reviewers

- Not tested: [Kassel] Chapter XV, second in locators (8 of 29) and the only source of Layer 3, could not be read; wording and arrangement were not compared with it.
- Scope: the README carries an authorship paragraph naming a drafting assistant and a GitHub handle (README lines 25–28); whether roadmap text carries such a paragraph is a project decision.
- Licence: the README links the [EGNO] corrections list on an author's page (README lines 229 and 343); it was read there and is dated as cited. Whether a README links an author-hosted file that changes in place is a project decision.
