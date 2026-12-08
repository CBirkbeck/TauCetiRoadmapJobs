# Review of AccessibleLimits (pull request #4658 at 7423af9)
Folder: `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 51 lines changed since `3dc8034`, and no finding remains. The one finding of the previous review is repaired (both Lean statements of the preimage theorem of §6.2.1 now carry the cardinal `κ` and the closure hypothesis in their own signatures), and so are its four small corrections and its format note; the widened left-adjoint half of §7.1.2 (locally small target) is true and its route proves it. There are no small corrections and no format notes. The relation to the earlier ModelCategoryTheory pull request, and the sources that could not be read, are again left to the human reviewers.

## Previous findings

- R01 — repaired: both theorems now read `(κ : Cardinal.{w}) [Fact κ.IsRegular] [P.IsClosedUnderCardinalFilteredColimits κ]` in their signatures; `#check` at the pins shows the three binders before each conclusion.
- C01 — repaired: the docstring of `Functor.isIsofibration_ι` says it "holds by unfolding `Functor.IsIsofibration`; it is stated as a sanity check on that definition".
- C02 — repaired: §7.1.2, the Summary and `isLeftAdjoint_iff_preservesColimitsOfSize` now take "a locally presentable category to a locally small category" (`[LocallySmall.{w} D]`); the Check on the power set functor agrees.
- C03 — repaired: "Downstream consumers" lists §6.2.2 for Part ModelCategories and ends "The roadmap EnrichedCategories uses §5.2.2."
- C04 — repaired: §1.1.2 now cites "Implicit in Pos, the deduction of Cor. 9.2 from Thm 9.1, p. 28."
- N01 — repaired: the Example of Layer 7 derives ℵ₁-accessibility from §5.2.2, completeness from §5.1.3, cocompleteness from §7.1.3.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.2.1 Lean, `isAccessibleCategory_inverseImage` | `#check` at the pins; `infer_instance` probe | binders end `(κ : Cardinal) [Fact κ.IsRegular] [P.IsClosedUnderCardinalFilteredColimits κ]`; probe fails to synthesize | agrees with README §6.2.1 | none |
| 6.2.1 Lean, `exists_isClosedUnderCardinalFilteredColimits_inverseImage` | `#check`; `infer_instance` on closure under the same `κ`; `F = 𝟭` | same three binders present; probe fails; with `F = 𝟭` hypothesis gives conclusion at `μ = κ`, no longer a hypothesis turned conclusion | agrees with README | none |
| 7.1.2 left-adjoint half, README and Lean | `D` terminal; `F = 𝟭`; power set `Set ⥤ Setᵒᵖ`; `infer_instance` each direction | terminal: right adjoint picks terminal object of `C`, exists by §7.1.1; `Hom(F c, d)` small makes diagram of pairs small; `F c ⟶ d` factors through `F c_d ⟶ d` componentwise; forward direction not synthesized, reverse is | true; hypothesis used exactly | none |
| 7.1.2 route against Mathlib | `isRightAdjoint_of_preservesLimits_of_solutionSetCondition` | needs `HasLimitsOfSize.{w,w}`, `PreservesLimitsOfSize.{w,w}`, `SolutionSetCondition.{w}`, `LocallySmall.{w}` on the source `Cᵒᵖ`; target unconstrained | route owned | none |
| 7.1 Check, power set | `Hom_{Setᵒᵖ}(P X, Y)` | `= Hom(Y, P X) = Rel(X, Y) = Hom(X, P Y)`: left adjoint to `Pᵒᵖ`; `Setᵒᵖ` locally small, not locally presentable | true | none |
| Layer 7 Example | free-category monad on graphs, `(κ, λ) = (ℵ₁, ℵ₀)` | finitary, so preserves ω-chains; free category on a countable graph countable; graphs complete, §5.1.3 creates limits on the algebra side; ℵ₁-accessible + cocomplete = locally ℵ₁-presentable | true | none |
| `Functor.isIsofibration_ι` docstring | `#check` | `∀ (P : ObjectProperty A) [P.IsClosedUnderIsomorphisms], IsIsofibration P.ι`; marked as a sanity check | as previous C01 asked | none |
| 1.1.2 locator | ordinal λ, λ regular | subset of size < λ bounded, so λ-directed; locator now says "implicit in the deduction" | true; locator honest | none |

The rows for the untouched statements stand as in the previous review, of `3dc8034`.

- Source locators: the one changed locator (§1.1.2, Pos Cor. 9.2 from Thm 9.1, p. 28) matches what the previous review read at Pos line 1213; no source was reopened this round. The seeded sample falls in the changed passages at §1.1 (that locator), §6.2 (the Lean statements) and §7.1 (the left-adjoint half, AR Thm 1.66, not readable).
- Library declarations opened at the pin: Mathlib `isRightAdjoint_of_preservesLimits_of_solutionSetCondition` (`CategoryTheory/Adjunction/AdjointFunctorTheorems.lean`), `LocallySmall` with its instance for the opposite category (`CategoryTheory/EssentiallySmall.lean`).
- Cross-roadmap citations resolved: 28 citations of this roadmap at the heads of the stacked pull requests (WeakFactorizationSystems, ModelCategories, CylinderModelStructures, EnrichedCategories, MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization) all point at sections that exist here; the "Downstream consumers" paragraph now covers each. EnrichedCategories is a roadmap outside the family, as the new sentence says. Weakening the target hypothesis of §7.1.2 breaks no consumer.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder since `3dc8034`; against main, only the family index (`TauCetiRoadmap/ModelCategoryTheory/README.md`, `Suggested.lean`, `metadata.toml`), which is the pull request's own.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 19 `sorry` warnings, nothing else. `#check @name` compared with the README for the four statements the diff touches and for the right-adjoint statement: every hypothesis the README states is a binder.
- One-tactic probe on the changed statements: `infer_instance` fails on both preimage theorems and on "preserves colimits implies left adjoint"; the converse direction is a library instance, as for any iff of this kind.
- The pull request's title and description read against this head: nothing contradicted; the change since `3dc8034` removes or renumbers nothing they describe.

Overlap check: read WeakFactorizationSystems (#4659), ModelCategories (#4660) and the ModelCategories of the earlier family (#2269), as in the previous review; preimages and intersections of accessible subcategories are stated both here (§6.2) and in #2269 ModelCategories §5.4 (presentable ambient category only): owner AccessibleLimits; nothing else shared, and the change adds no object.

Source independence: changed passages only: 6 passages (the §1.1.2 locator sentence, the statement and route of §7.1.2, the Check of §7.1, the Example of Layer 7, two docstrings) compared with 1 source (Pos, at the place the previous review recorded), none shared; largest share Pos, 20 of 31 locators; the diff adds, removes or reorders no layer, so the arrangement stands as compared before: independent. Adámek–Rosický and Makkai–Paré could not be read.

Research link: The ranked limit theorems are Positselski (2023), refining the Makkai–Paré limit theorem (1989); §3.2, Layer 5 and §7.1 are the inputs of Garner–Kędziorek–Riehl (2020) on lifting accessible model structures; §6.2 is the classical form of Lurie's HTT A.2.6. Rests on the README's references and the texts read.

## Not verifiable

- Adámek–Rosický, Cor. 1.28, Thm 1.66, Cor. 2.47, Rem. 2.50, Thm 2.78: no legal copy; the five locators were not checked against the text. In particular Thm 1.66 is now cited for a left-adjoint statement with a locally small target, which the README's own route proves whatever the theorem's stated generality.
- Makkai–Paré, Thm 5.1.6: no legal copy.
- Ownership against the board's packages: the index of packages under review was empty.

## Source issues

- **Misprint** in Pos at proof of Prop. 1.2, p. 6: the source says the hypothesis concerns morphisms from κ-presentable objects into K, and that the morphism v factorizes; it should be morphisms into E, and the morphism w; affects nothing.
- **Misprint** in Pos at proof of Cor. 5.1, p. 18: the source says the inserter category is κ-presentable; it should be κ-accessible; affects nothing.
- **Misprint** in Pos at Rem. 5.2, p. 18: the source says the functors F and G preserve the colimits and presentable objects; it should be the functors P and Q of the remark; affects nothing.

## For the human reviewers

- **Scope / ownership.** Pull request #2269 (another author) also adds `TauCetiRoadmap/ModelCategoryTheory/README.md` and states preimages and intersections of accessible subcategories (its ModelCategories §5.4). This description says the series "will eventually supersede #2269"; which lands is yours to decide.
- **Not tested.** Adámek–Rosický (5 of 31 locators) and Makkai–Paré (1) could not be read; wording and locators were not compared with them.
- **Licence.** HTT was read from its author's page (version of 9 April 2017), as the README cites it.
