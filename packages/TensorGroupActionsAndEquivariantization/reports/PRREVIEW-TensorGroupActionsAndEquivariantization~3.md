# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at 0c42869)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduced no false statement. The nondegeneracy statements of 3.2 now rest on supplier sections that are stated over an algebraically closed field of characteristic zero, 1.1 takes the category of equivariant objects from SheafTheoreticSmithTheory §7.3, and `Suggested.lean` exists, elaborates silently and names the missing carriers; the added locators and the four new orientation examples were checked and hold. There are four small corrections and three format notes, none blocking, and one point for the human reviewers.

## C01 — The sentence on global dimension now stands under the contract with ConcreteFusionCategories, where it has no referent

In "Exact supplier contracts" (lines 279–284) the new heading `### From ConcreteFusionCategories` was inserted in the middle of the former paragraph, with no blank line before it, so the contract now reads "Sections 2.1–2.2 supply the pointed/pre-metric classification for the quotient example; no categorical global dimension is substituted for FP dimension." The second clause is about the dimension theory of PivotalSpherical and belongs to the contract above it; a reader of the new contract cannot tell what it restricts. Move the clause back under "From BraidedFusionAndModularData and PivotalSpherical" and put a blank line before the new heading.

The contract also makes ConcreteFusionCategories a supplier (the description lists it among the pull requests that must merge first) for one worked example and no layer. That is consistent, since ConcreteFusionCategories §2.2 at its open head owns the quotient and consumes nothing from this roadmap; if the wait is not intended, the example could instead name that section as an illustration.

## C02 — "Equivariant module functors are owned here" names a target that no section states

The contract with FiniteTensorAndExactModuleCategories (line 255) now says so, which settles who owns them, but 0.2 lists transport of algebras, modules and internal Homs, the induced action on right `A`-modules, forgetful comparisons and extension/restriction of scalars, and no module functors. Either add a clause to 0.2 (equivariant structures on module functors and their composition), or drop the sentence.

## C03 — In the pointed example, "not even composable" is a statement about a general category, not about the example

The fourth new worked example (lines 219–221) says that with `γ` oriented `X⊗A→A⊗X` the composite `ρ γ_X` is not composable. As a matter of types that is right in a general `C`: `γ_X` ends in `A ⊗ X` and `ρ` starts at `X ⊗ A`. But in a skeletal pointed braided category on an abelian group the objects `δ_x ⊗ δ_a` and `δ_a ⊗ δ_x` are the same object, so there the composite is typeable and the example does not show the failure; what the example does separate is the scalar from its inverse, as its second sentence says. Attach the composability remark to a general `C`, or delete the last sentence.

## C04 — Two phrases of the description have nothing behind them at this head

"explicit stabilizer/coaction/translation witnesses": the README has the stabilizer, trivial-action, translation and pointed-braiding examples and no coaction anywhere; "stabilizer, translation and central-structure orientation examples" would be accurate. "Suggested.lean contains specifications or documents missing carriers; admitted targets are not proven results": the file has no declaration, so "Suggested.lean states no target; its docstring names the headline theorems and the carriers each lacks" is what the head shows.

## N01 — TeX-style subscripts stand outside code spans

`η_{g,h}`, `T_{gh}`, `u_{gh}`, `C_{ghg⁻¹}`, `c_{X,Y}`, `c_{M,N}` at lines 37, 43, 159, 172, 173, 180 and 193 are written with `_{…}` in running text; put each formula in a code span, as the changed line 38 already does.

## N02 — The module docstring of `Suggested.lean` carries a process sentence and unqualified names

"OD elaboration status is recorded separately in the submission ledger" refers to something a reader of the repository cannot find; delete it. The title would read "TensorGroupActionsAndEquivariantization: target signatures", and `Functor.Monoidal`, `NatTrans.IsMonoidal` would carry the `CategoryTheory.` namespace as the README does.

## N03 — Two *Needs:* lines still name no section

In 3.1, "graded finite-sum APIs and braided monoidal categories" names no supplier or library declaration; in 1.2, "CohomologyOfGroups scalar cochains" has no layer (Layer 6, group extensions and factor sets, is what is used).

## Previous findings

- R01 — repaired: 3.2 now needs "BraidedFusionAndModularData §§0.1–0.2, 1.2 over algebraically closed characteristic-zero k"; that roadmap's open head states Layer 0 and the pivot-free part of 1.2 at exactly that generality.
- R02 — repaired: 1.1 opens "Consume the equivariant-object and morphism category of SheafTheoreticSmithTheory §7.3, comparing its action coherence to 0.1", with a `### From SheafTheoreticSmithTheory` contract.
- R03 — repaired: `Suggested.lean` exists (15 lines, no declaration), elaborates with no message, and its docstring names the headlines of 1.1, 2.2 and 3.2 and the carriers they lack.
- C01 — repaired: every section carries locators; the nonsemisimple dimension formula cites [EGNO] Exercise 6.1.10(ii), which states it for finite tensor categories.
- C02 — partly repaired: "Equivariant module functors are owned here", but no section states them (C02 above).
- C03 — repaired: `### From ConcreteFusionCategories` names §§2.1–2.2 for the quotient example; the insertion displaced a clause (C01 above).
- C04 — repaired: "Reuse `CategoryTheory.Functor.Monoidal`, `CategoryTheory.NatTrans.IsMonoidal`".
- C05 — repaired: the description lists the seven suppliers of the head and says the folder holds README, Suggested.lean and metadata; two phrases remain loose (C04 above).
- N01 — repaired: four worked examples compute the scalar character, the cocycle order, the translation side and the orientation of `γ`.
- N02 — partly repaired: 0.2, 1.1, 1.3, 2.1 and 3.2 name sections; 3.1 and the CohomologyOfGroups item of 1.2 do not (N03 above).
- N03 — repaired: the References give the corrections list's address and say the correction to Definition 8.24.1 is the one applied.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `γ_X = (β X).inv` | Mathlib `HalfBraiding` on central `A` | `β U : A ⊗ U ≅ U ⊗ A`; `(β X).inv : X ⊗ A → A ⊗ X`, the type of `γ_X` | true at the pin | none |
| Example: stabilizer extension on `Hom(Y,X)` | `v ↦ λv`; product `(g,v)(h,w)` | `λ v T_g(f) u_g⁻¹ = λ·(…)`; on `Hom(X,Y)`: `u_g T_g(f) (λv)⁻¹ = λ⁻¹·(…)`; `(g,v)∘(h,w)` acts as `(gh, v T_g(w) η⁻¹)` | true; left action | none |
| Example: trivial action on Vec | `η = id`, `T_g = Id` | `u_g u_h = u_gh`; reversed `η` would give `u_h u_g = u_gh`, an anti-representation | true; non-abelian `G` separates | none |
| Example: right translations | `r_g(f)(x) = f(xg)` | `r_g r_h f(x) = f(xgh) = r_gh f(x)`; pullback along `r⁻¹`: `m·(r_g r_h)⁻¹(a) = m·r_gh⁻¹(a)`; along `r`: `m·r_h r_g(a) = m·r_hg(a)` | true; `r` gives the opposite action | none |
| Example: pointed `γ` | degrees `x, a`; types of `ρ γ_X⁻¹`, `ρ γ_X` | `γ⁻¹: A⊗X → X⊗A`, then `ρ`; `γ_X` ends in `A⊗X`, `ρ` starts at `X⊗A`; equal objects in a skeletal abelian model | scalar claim true; composability claim general only | C03 |
| 1.1 `FPdim(C^G) = |G| FPdim(C)`, finite `C` | [EGNO] Exercise 6.1.10(ii); supplier §0.5 | exercise states it for finite tensor `C`; §0.5 gives `R_C` and `FPdim(I(X)) = FPdim(C)/FPdim(D)·FPdim(X)`; `U I(1)` has dimension `|G|` | supported; route owned | none |
| 2.1 `D_G`, `⊗_A` | [EGNO] Thm 8.23.3, Def. 8.23.4; TensorMoritaAndCentres §§0.1–0.2 | 8.23.4 names the category of 8.23.3; §0.1 is tensor over an algebra, §2.1 (not cited) the product of module categories | locators and distinction right | none |
| 3.2 nondegeneracy criterion over `k` | `D = Rep(G)`, `G ≠ 1`; `D = Z(Vec_G)`; supplier scope | degenerate, grading on Vec not faithful; nondegenerate, faithful, neutral part Vec; supplier §§0.1, 1.2 over `k` of characteristic zero | true; [DGNO] Prop. 4.56(i)–(ii); provider exists | none |
| References: correction to Definition 8.24.1 | corrections list, entry for p. 254 | bottom arrow of (8.105) has index `T_h(Y), X`, not `T_g(Y), X` | as the README says | none |

The rows for untouched statements stand as in the previous review, of `648f933`.

- Source locators checked against the text: 11 added or changed ones ([EGNO] Definitions 2.7.1–2.7.2, 4.15.1, Exercise 6.1.10(ii), Proposition 8.23.1, Definition 8.23.4, Remark 8.23.5, Proposition 8.23.8; [DGNO] §4.2.1, Theorem 4.18(iii), §4.2.4, §4.4.4, Proposition 4.56(i)–(ii)) and the corrections-list entry (EGNO corrections line 698).
- Library declarations opened at the pin: `CategoryTheory.HalfBraiding` (`Mathlib/CategoryTheory/Monoidal/Center.lean`), `CategoryTheory.Functor.Monoidal` (`Mathlib/CategoryTheory/Monoidal/Functor.lean`), `CategoryTheory.NatTrans.IsMonoidal` (`Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean`).
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories §§0.1–0.3, 0.5, 1.1–1.2, 3.1; TensorMoritaAndCentres §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.2; BraidedFusionAndModularData §§0.1–0.2, 1.2; ConcreteFusionCategories §§2.1–2.2 (all at their open heads); SheafTheoreticSmithTheory §7.3, InductionRestriction Layer 7, CohomologyOfGroups (main). All exist and say what they are cited for.
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line. ConcreteFusionCategories at its head consumes nothing from this roadmap (it only assigns general equivariantization to it in its scope), so the new contract creates no cycle.
- Automatic checks: one about form failed (TeX-style subscripts, N01); the targeted build passed. Elaboration of `Suggested.lean`: no message at all (no declaration, no `sorry`); there is nothing to `#check` and nothing to probe for padding.
- Headlines: `D ≃ (D_G)^G`, `FPdim(C^G) = |G| FPdim(C)` and the nondegeneracy criterion each need the tensor category `C^G` or `D_G`, which neither pin has; the docstring says so. No changes outside the folder.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (as in the previous review), BraidedFusionAndModularData, TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories and SheafTheoreticSmithTheory §7.3; the category of equivariant objects: SheafTheoreticSmithTheory §7.3 (now cited); the pre-metric quotient: ConcreteFusionCategories §2.2 (now cited); centralizers and nondegeneracy: BraidedFusionAndModularData §§0.1, 1.2; general finite FP dimension: FiniteTensorAndExactModuleCategories §0.5; coherent tensor actions, crossed products, de-equivariantization and braided `G`-crossed categories: this roadmap.

Source independence: changed passages only; 7 passages compared with 3 sources (EGNO, its corrections list, DGNO), none shared; largest share EGNO, 21 of 32 locators; the diff adds, removes and reorders no layer, so the contents comparison of the previous review stands (independent).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 is the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3; [DGNO] Theorem 4.44, Proposition 4.56), consumed by the extension theory planned in FusionExtensionsAndBrauerPicard. Rests on [EGNO] §8.24 and [DGNO] §4, both read.

## Not verifiable

- Agreement of the numbering of the author's final version of [EGNO] with the printed book: the copy read is marked as the author's final version; the corrections list cites the same numbers and pages for the two entries compared.

## Source issues

- **Misprint** in EGNO at Definition 8.24.1, diagram (8.105), p. 254: the source says the tensorator on the bottom arrow has index `T_g(Y), X`; it should be index `T_h(Y), X`; affects nothing; corrected in print at the authors' corrections list, entry for p. 254.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph says drafting and repairs were AI-assisted and claims no independent expert review.
