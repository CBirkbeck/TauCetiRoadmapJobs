# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at d9ef877)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 47 lines changed since `0c42869`: the previous review had no finding, and its four small corrections and three format notes are repaired, one of them only in part. The new text of 0.2 on equivariant module functors is sound and has a single owner, and the changed *Needs:* lines of 1.2 and 3.1 resolve, except that one Mathlib name in 3.1 carries the wrong namespace. There are two small corrections and no format note, none blocking; one point is left for the human reviewers.

## C01 — The class cited in the *Needs:* line of 3.1 is `CategoryTheory.Limits.HasFiniteBiproducts`

In 3.1 (line 190) the new *Needs:* line names Mathlib `CategoryTheory.HasFiniteBiproducts`. No declaration has that name at the pin: `#check @CategoryTheory.HasFiniteBiproducts` reports an unknown identifier, while `CategoryTheory.Limits.HasFiniteBiproducts` (`Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean`) elaborates. An implementer who searches for the name as written finds nothing. Write `CategoryTheory.Limits.HasFiniteBiproducts`. The other name of the line, `CategoryTheory.BraidedCategory`, is right.

## C02 — The Mathlib contract still promises "existing … graded-category carriers", which 3.1 now says are not presumed

The new sentence of 3.1 (lines 192–194) says that the `G`-graded category and the crossed-braiding carrier are constructed here and that no existing graded finite-sum interface is presumed. The contract "From Mathlib and Tau Ceti" (line 301) still says to reuse "existing centre/graded-category carriers", so a reader cannot tell whether a graded-category carrier is reused or built. The centre is reused (the Conventions name `HalfBraiding`); for the grading, either name the library declaration that is meant, or drop "graded-category" from line 301.

## Previous findings

- C01 — repaired: "Use braidings, Müger centralizers and nondegeneracy in Layer 3; no categorical global dimension is substituted for FP dimension." now stands under the BraidedFusionAndModularData and PivotalSpherical contract, with a blank line before the next heading.
- C02 — repaired: 0.2 now says "Construct equivariant structures on module functors between the resulting module categories", with transformations, composition, identity and compatibility with extension/restriction of scalars.
- C03 — repaired: the pointed example ends "This example distinguishes the scalar from its inverse."; the composability sentence is gone.
- C04 — repaired: the description says "stabilizer, translation and central-structure orientation examples" and "Suggested.lean states no mathematical target; its docstring names the headline interfaces and missing carriers".
- N01 — repaired: the subscripted formulas at lines 36, 42, 165, 178, 179, 186 and 203 are in code spans.
- N02 — repaired: the docstring is titled "target signatures", names `CategoryTheory.Functor.Monoidal` and `CategoryTheory.NatTrans.IsMonoidal`, and the process sentence is deleted.
- N03 — partly repaired: 1.2 needs "CohomologyOfGroups Layer 6 scalar cochains/extension factor sets"; 3.1 names two Mathlib declarations, one under a namespace it does not have (C01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.2: equivariant structures on module functors | `G = 1`; `C = Vec`, `A = k`, trivial action | `G = 1`: unit condition forces the identity, plain module functors; Vec: `φ_gh = φ_g φ_h` on `F(k)`, giving Rep(G) = `Fun(Vec,Vec)^G` | consistent with 1.1's trivial-action example | none |
| 0.2: "the supplier's underlying module-functor structures" | FiniteTensorAndExactModuleCategories §1.1 at its open head | §1.1 constructs additive linear module functors and module natural transformations; no roadmap, open or on main, states equivariant ones | provider exists; single owner here | none |
| 1.2 *Needs:* CohomologyOfGroups Layer 6 | Layer 6 on main and its Conventions | "Layer 6: group extensions"; 6.1 normalized cochains; factor set `(x,y) ↦ s(x)s(y)s(xy)⁻¹` and its class in the Conventions and 6.6 | resolves | none |
| 3.1 *Needs:* the two Mathlib names | `#check` at the pin | `CategoryTheory.BraidedCategory` elaborates; `CategoryTheory.HasFiniteBiproducts` unknown; `CategoryTheory.Limits.HasFiniteBiproducts : (C) → [Category C] → [HasZeroMorphisms C] → Prop` | one name misplaced | C01 |
| Worked example: pointed `γ` | `B = ℤ/2`, braiding scalar `c(1,1) = i` | `γ` acts by `i`, `ρ γ⁻¹` uses `i⁻¹ = −i ≠ i` | true; scalar and inverse differ | none |
| Conventions, 2.2, 3.1, 3.2 formulas now in code spans | text before and after | `η_{g,h}`, `T_{gh}`, `u_{gh}`, `C_{ghg⁻¹}`, `c_{X,Y}`, `c_{M,N}`: same symbols, same equations | unchanged mathematics | none |

The rows for untouched statements stand as in the previous review, of `0c42869`.

- Source locators checked against the text: none added or changed by the diff; the new sentences of 0.2 were set beside [DGNO] §4.2.4 (DGNO line 1872) and its definition of module functors (DGNO line 1560), no shared wording.
- Library declarations opened at the pin: `CategoryTheory.Limits.HasFiniteBiproducts` (`Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean`), `CategoryTheory.BraidedCategory` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`).
- Cross-roadmap citations resolved: CohomologyOfGroups Layer 6 (main); FiniteTensorAndExactModuleCategories §§1.1–1.2 (open head). Citations of this roadmap by FusionExtensionsAndBrauerPicard (Layer 3, §1.3) and ConcreteFusionCategories still resolve: no section was renumbered.
- Dependency check: `depcheck: 50 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`); nothing to `#check` and nothing to probe for padding.
- Headlines: unchanged; each lacks the tensor category `C^G` or `D_G` at the pins, as the module docstring says. No change outside the folder.
- Pull request text: read against the head; the supplier list, the sentence on 0.2 and the sentence on `Suggested.lean` agree with it.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, FiniteTensorAndExactModuleCategories (all at their open heads) and PivotalSpherical (main); module functors and module natural transformations: FiniteTensorAndExactModuleCategories §1.1 (cited); equivariant module functors: this roadmap, stated nowhere else; the other owners stand as in the previous review.

Source independence: changed passages only; 3 passages compared with 2 sources (DGNO, EGNO), none shared; largest share EGNO, 21 of 32 locators; the diff adds, removes and reorders no layer, so the contents comparison of the earlier review stands (independent).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 is the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3; [DGNO] Theorem 4.44, Proposition 4.56), consumed by the extension theory planned in FusionExtensionsAndBrauerPicard. Rests on [EGNO] §8.24 and [DGNO] §4, both read.

## Not verifiable

- Agreement of the numbering of the author's final version of [EGNO] with the printed book: the copy read is marked as the author's final version; the corrections list cites the same numbers and pages for the two entries compared.

## Source issues

- **Misprint** in EGNO at Definition 8.24.1, diagram (8.105), p. 254: the source says the tensorator on the bottom arrow has index `T_g(Y), X`; it should be index `T_h(Y), X`; affects nothing; corrected in print at the authors' corrections list, entry for p. 254.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 23–26) says the draft was developed with "sol 6.1"; this head removes its sentence disclaiming independent expert review.
