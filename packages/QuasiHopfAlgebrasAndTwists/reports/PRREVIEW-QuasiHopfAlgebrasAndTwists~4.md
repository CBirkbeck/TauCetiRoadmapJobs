# Review of QuasiHopfAlgebrasAndTwists (pull request #4748 at 21e7e66)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 59 lines changed since `601e7b3`; the previous report had no finding, and all three of its small corrections and all four of its format notes are repaired. The corrections list for [EGNO] that could not be located last time is now linked and was read: it is dated November 8, 2026 and its entry for p. 114 gives the inverted `α` of 4.1. There is one small correction (the adjective "nilpotent" for `Θ` in 3.1) and one format note, neither blocking; two points remain for the human reviewers (Kassel's book could not be read; the authorship paragraph).

## C01 — `Θ` is not nilpotent, and the `Θ` of QuantumGroupsAtRootsOfUnity §2.1 is the inverse of Lusztig's

The new sentence of 3.1 (line 179) reads "It is distinct from Lusztig’s nilpotent `Θ` in QuantumGroupsAtRootsOfUnity §2.1". The distinction it draws is right, but a reader who follows the pointer finds an element with `Θ₀ = 1⊗1` that has an inverse (that roadmap's §5.1: `Θ·(ψ⊗ψ)(Θ) = 1`), so it is not nilpotent; only `Θ − 1⊗1` acts locally nilpotently on finite-dimensional modules. That roadmap's Conventions also say its `Θ` "is the inverse of Lusztig's quasi-R-matrix".

"It is distinct from the quasi-R-matrix `Θ` of QuantumGroupsAtRootsOfUnity §2.1 (Lusztig's, up to inversion)" would be accurate.

## N01 — "PDF p.6" (4.1, line 230, and References, line 344) is a position in a file that its authors revise in place; the list's own entry label, "p. 114, Example 5.13.6", already locates the correction and does not drift.

## Previous findings

- none: the previous report (of `601e7b3`) had no finding (R). Its small corrections and format notes:
- C01 (the iff of 2.2 is cancellation of units) — repaired: "The native `twistedAssociator_eq_one_iff` pins this factor order by cancellation of units; it uses no quasi-bialgebra axioms", and the Lean docstring says the same.
- C02 (FiniteTensorAndExactModuleCategories missing from the contracts) — repaired: "Section 0.1 supplies finite algebra models and projective covers over an algebraically closed field. Section 1.2 here uses it only after extension to the algebraic closure"; the description's supplier sentence names it.
- C03 (quasi-R-matrix clashes with Lusztig's term) — repaired, with the slip of C01 above: "Here quasi-R-matrix means the universal R-matrix of a quasitriangular quasi-bialgebra."
- N01 — repaired: 3.1 "*Needs:* 0.2, tensor-leg maps and HopfBraidingAndDoubles §§1.1–1.2"; 4.1 "normalized group cochains and PivotalSpherical §8.1, including cohomologous-cocycle comparisons".
- N02 — repaired: the authorship paragraph ends at "mathematical sources."; 4.2 names "TensorFibreFunctorsAndReconstruction §2.3"; the Lean docstring no longer mentions elaboration evidence.
- N03 — repaired: 0.1, 2.1 and 2.2 name the six declarations; the module docstring names both headline equivalences and the carriers each lacks.
- N04 — repaired: "The original twisted-double model is due to [DPR]" (4.2).
- Question on the [EGNO] corrections — answered: the list is linked, dated November 8, 2026, with the entry for p. 114.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2 iff; Lean `twistedAssociator_eq_one_iff` (docstring changed, statement not) | `Φ=1`, `a=1⊗J`, `b=(id⊗Δ)J`, `c=(Δ⊗id)J`, `d=J⊗1`; `H=k`, `J=λ` | `a⁻¹b⁻¹cd=1 ⇔ ba=cd`; Lean right side is `b·a = c·d`; `H=k`: `λ⁻²λ²=1`, `λ²=λ²`. No `IsQuasiBialgebra` hypothesis in the signature | README = Lean; new sentence true |
| 3.1 at `Φ=1` against HopfBraidingAndDoubles §1.1 | set every `Φ` leg to 1 | `(id⊗Δ)R=R₁₃R₁₂`, `(Δ⊗id)R=R₁₃R₂₃`, `c=τ∘R`; supplier Conventions: same three identities, same braiding | new `*Needs:*` citation fits |
| 3.1 regular-module recovery against HopfBraidingAndDoubles §1.2 | all modules; finite modules | supplier: recover `R` at `1⊗1` on all modules; `Rep_fd` only for finite-dimensional `H`; README 3.1 states the same restriction | agrees |
| 3.1 new sentence on `Θ` | `Θ₀`; invertibility | `Θ₀=1⊗1`, `Θ·(ψ⊗ψ)(Θ)=1`: a unit, not nilpotent; supplier's `Θ` is the inverse of Lusztig's | C01 |
| 4.1 corrected `α` against the corrections list | entry for p. 114; first identity of (5.28) at `g` | list: replace `ω(g,g⁻¹,g)` by its inverse; README `α=Σω(g,g⁻¹,g)⁻¹p_g`; `C₃` example: `ω(1,2,1)=ζ`, `α₁=ζ⁻¹` | README = corrected source |
| 4.1 `*Needs:*` PivotalSpherical §8.1 | section text on main | `VecTwisted R G ω` for normalized `ω`; "Cohomologous cocycles give R-linearly monoidally equivalent categories" | citation fits |
| Contract from FiniteTensorAndExactModuleCategories §0.1 | its Conventions and §0.1 at its open head | `k` algebraically closed; §0.1 builds `End(P)` model and projective covers | contract accurate |
| 4.2 credit to [DPR]; [Majid] v2 | Majid v2 abstract and Proposition 3.3 | abstract names the Dijkgraaf–Pasquier–Roche algebra as recovered; §2, Propositions 3.2, 3.3 at the same places as last read | supported |

The rows of the previous review, of `601e7b3`, stand for every untouched statement.

- Source locators checked against the text: 1 in the [EGNO] corrections list (EGNOcorr lines 8 and 270), 3 in Majid v2 (Majid lines 106, 208, 231; credit at line 18).
- Cross-roadmap citations resolved: 5 (HopfBraidingAndDoubles §§1.1, 1.2 at its open head; PivotalSpherical §8.1 on main; QuantumGroupsAtRootsOfUnity §2.1 at its open head; FiniteTensorAndExactModuleCategories §0.1 at its open head; TensorFibreFunctorsAndReconstruction §2.3 at its open head, which cites §§3.1 and 4.2 here by number, unaffected by the new Layer 3 title).
- Library declarations: none newly cited; the Lean statements are unchanged (only the module docstring and one declaration docstring changed).
- Automatic checks: all passed; nothing changed outside the folder. Dependency check: `depcheck: 50 roadmaps, 195 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (two, lines 73 and 82). Elaborated types of the six declarations compared with the README: no binder lost.
- Pull request text read against the head: title and description agree with it (suppliers, the two changed files, the pins `v4.36.0-rc2`, `2fd255d`, `1b1ccf4` match the manifest); no correction.
- No layer added, removed or reordered: only the title of Layer 3 changed, the roadmap is not on main, and no roadmap links to the old heading.

Overlap check: read HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction, QuantumGroupsAtRootsOfUnity, FiniteTensorAndExactModuleCategories, PivotalSpherical; nothing shared: ordinary R-matrices and their regular-module recovery are HopfBraidingAndDoubles', `Vec_G^ω` PivotalSpherical's, Lusztig's `Θ` QuantumGroupsAtRootsOfUnity's, the reconstructed-double comparison TensorFibreFunctorsAndReconstruction's; quasi-bialgebras, twists and `D^ω(G)` are owned here only.

Source independence: changed passages only; 6 passages compared with 2 sources (the [EGNO] corrections list, Majid v2), none shared; largest share EGNO, 13 of 29 locators at the previous review, arrangement not compared again (no layer added, removed or reordered). Kassel could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik 2015 §§5.12–5.14; the twisted double of Dijkgraaf–Pasquier–Roche 1990, Majid (arXiv 1997) and Goff–Mason (arXiv 2009); used by finite quasi-Hopf reconstruction (EGNO Theorem 5.13.7). Rests on the README's sources and the texts read.

## Not verifiable

- [Kassel] Chapter XV (§§XV.1–XV.5, Propositions XV.1.2 and XV.2.2, pp. 371–372, and `F = J⁻¹`): no legal copy; the formulas attributed to it were checked by computation only (previous review).
- [DPR]: not read; the credit in 4.2 was checked against Majid's abstract and Proposition 3.3 only.

## Source issues

- **Error** in EGNO at Example 5.13.6, printed page 114: the source says the element α has coefficient ω(g,g⁻¹,g) at p_g, with β = 1; it should be ω(g,g⁻¹,g)⁻¹, as the first identity of (5.28) forces; affects a stated result; corrected in print at the authors' corrections list dated November 8, 2026, entry for p. 114.
- **Misprint** in Majid at the proof of Proposition 3.3, printed page 8: the source says the category is that of Proposition 4.1, which does not exist; it should be Proposition 3.2; affects nothing.
- **Misprint** in Majid at equation (1), printed page 2: the source says the counit axiom twice in the form with the counit on the right; it should give one with the counit on the left; affects nothing.

## For the human reviewers

- Not tested: [Kassel] Chapter XV, second in locators (8 of 29) and the only source of Layer 3, could not be read; wording and arrangement were not compared with it.
- Scope: the README carries an authorship paragraph naming a drafting assistant and a GitHub handle (README lines 25–28); whether roadmap text carries such a paragraph is a project decision.
- Licence: the README links the [EGNO] corrections list on an author's page (README lines 229 and 343); it was read there and is dated as cited. Whether a README links an author-hosted file that changes in place is a project decision.
