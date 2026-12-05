# Review of DoubleCategoriesOfRelations (pull request #3575 at 61b302b)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 99 lines changed since `56b137e`, and no finding remains. The three findings of the previous review are repaired: the adjunction of 4.3 is now between functors of the right types, 1.6 cites CartesianDoubleCategories 4.3 for companions as comonoid homomorphisms instead of proving it again, and the power-object form of 4.3 is stated in `Suggested.lean`. There is one small correction, to the pull request's description, which does not block; three facts are left for the human reviewers.

## C01 — The description still describes the Lean file of the previous head

The description says "`Suggested.lean` compiles against the repository pin with 17 `sorry`" and lists "the power-object form of 4.3" among the headline theorems the module docstring gives as not stated. At this head the file has 18 `sorry` warnings, declares `HasPowerObjects` and states `hasPowers_iff_hasPowerObjects`, and the docstring no longer lists that item. The text that would be right: "with 18 `sorry`", and the list "(1.1, the equivalence of 1.2, 3.1–3.2, 3.4–3.5, Layer 5)" with the power-object form of 4.3 added to the statements the file makes. The README is now 1197 lines, not 1182, and 1.6 newly cites CartesianDoubleCategories 4.3 (the "What is in it" list mentions only 2.1 and 2.4 as cited).

## Previous findings

- R01 — repaired: "`R ↦ χ_{∈_a ⊙ R} : P a ⟶ P b` for `R : a ⇸ b` is a functor from the category of objects and loose arrows modulo isomorphism to `D₀`, right adjoint to the functor `f ↦ f_!`" (4.3).
- R02 — repaired: "CartesianDoubleCategories 4.3 proves that in every cartesian equipment `f_!` is a comonoid homomorphism … This section uses that theorem and does not prove it again" (1.6); 4.3 is in the *Needs* line, the Layer 1 dependencies, the scope paragraph and the contract.
- R03 — repaired: `HasPowerObjects` and `hasPowers_iff_hasPowerObjects` are in `Suggested.lean` with `[HasPullbacks D]`; the docstring's not-stated list no longer has the item.
- C01 — repaired: the module docstring says the three data "are chosen with `Nonempty.some`" and that "every statement here is made up to `LooseIso` or `LooseLE`".
- C02 — repaired: "[CW, §1, Theorem 1.6, Definition 2.1]" in 1.1, "[CW, §3]" in 2.1, and the reference entry adds "other locators are by section".
- N01 — repaired: "`HasDivision` is stated for every pseudo double category" (4.1); "`HasPowers` is stated for every equipment" (4.3).
- N02 — repaired: "*Needs:* 1.5, 2.1, 2.2; Equipments 3.1, 3.4" (2.3).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.3 adjunction `J ⊣ P`, `J : D₀ ⥤ L`, `P : L ⥤ D₀` | types; `RelDbl` | `D₀(x, P a) ≅ L(x, a)`; `P(R) : P a ⟶ P b`; `χ_{∈⊙R} S = {y | ∃ x ∈ S, R x y}` as the Check says | holds | none |
| 4.3 covariant and contravariant functors | `f : a ⟶ b` | `P(f_!) = χ_{∈_a ⊙ f_!} : P a ⟶ P b`; `f^* : b ⇸ a`, `P(f^*) = χ_{∈_b ⊙ f^*} : P b ⟶ P a` | holds | none |
| `HasPowerObjects` (README 4.3 and Lean) | `Type u` with `P = Set a`; wrong model `P = a`, `mem` the diagonal | pullback of `∈` along `χ × 𝟙` is `{(x,y) | y ∈ χ x}`, unique `χ x = {y | R x y}`; diagonal gives graphs only, `⊤` on `x × 2` is none | determines the object | none |
| `hasPowers_iff_hasPowerObjects` | comprehension gives `D(x,a)/≅ ≃ Sub(x × a)`; restriction against pullback (2.3) | `R ≅ χ_! ⊙ ∈_a` iff `(χ × 𝟙)^*` of the subobject of `∈_a` equals that of `R`; agrees with [La22, Theorem 11.5, proof] | holds | none |
| 1.6 comonoid homomorphism cells | types; CartesianDoubleCategories 4.3 at its open head | `f_! ⊙ (Δ_b)_!` and `(Δ_a)_! ⊙ (f_! × f_!)` both `a ⇸ b × b`; `f_! ⊙ (!_b)_!`, `(!_a)_! ⊙ I` both `a ⇸ 1`; same two cells as the supplier's definition | holds | none |
| 1.6 map iff comonoid homomorphism | BicategoriesOfRelations 3.1; `RelDbl` | total iff `t_X ≤ r ≫ t_Y`, single-valued iff `Δ ≫ (r ⊗ r) ≤ r ≫ Δ`; in `RelDbl` graphs of functions on both sides | holds | none |
| 4.1, 4.3 generality | elaborated types | `HasDivision : (D) [Category D] [PseudoDoubleCategory D] → Prop`; `HasPowers` adds `[IsEquipment D]`; README now says the same | agree | none |
| 2.3 *Needs* | proof of unit-purity | uses `g_! ≤ f_!` of 1.5; 1.5 listed; 1.5 does not need 2.3 for its statement | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `56b137e`.

- Source locators checked against the text: [La22, Definition 11.4, Theorem 11.5] (La22 lines 1407–1423) and the description of power objects before them (La22 lines 1395–1399), for the changed text of 4.3; [La22, Corollary 3.5, Remark 3.6] (La22 lines 557, 590) for 1.6. The sampled targets fall in the changed passages at 1.1 (the [CW] locator only), 1.6 and 4.3.
- Cross-roadmap citations resolved at the open heads: CartesianDoubleCategories 4.3 (definition by invertibility of the two canonical globular cells; theorem that every companion in a cartesian equipment is a comonoid homomorphism), Equipments 2.3 (`f_! ⊣ f^*`), BicategoriesOfRelations 0.3 and 3.1 (maps as strict comonoid homomorphisms). All have the cited content.
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else; one `import Mathlib`; no `set_option`; no sorry'd data (`HasPowerObjects` has a real body).
- `#check @name` on a scratch copy for `HasPowerObjects`, `hasPowers_iff_hasPowerObjects`, `HasPowers`, `HasDivision`: the theorem carries `[HasFiniteProducts D] [IsDoubleCategoryOfRelations D] [HasSubobjectComprehension D] [HasPullbacks D]`; nothing lost.
- One-tactic probe on `hasPowers_iff_hasPowerObjects` (`rfl`, `simp [HasPowerObjects]`, `constructor <;> infer_instance`, `trivial`): none closes it.
- Duplication: no power objects in the pinned Mathlib or Tau Ceti (as the previous review found); `HasPowerObjects` is declared by no other roadmap read.

Overlap check: read DoubleCategoricalQuantification, CartesianDoubleCategories, Equipments, BicategoriesOfRelations, LogicFibrations, MatesDoubleCategories (the last two as in the previous review); companions as comonoid homomorphisms are owned by CartesianDoubleCategories 4.3 and now cited; tabulators, inclusions against monomorphisms and pullbacks from tabulators by CartesianDoubleCategories 2.1, 2.4, 3.2 and cited; relations in a regular category by BicategoriesOfRelations 4.1 and cited; division, powers and double ologs are owned here.

Source independence: changed passages only; 4 passages (1.6, the two paragraphs of 4.3, the docstring of `HasPowerObjects`) compared with 1 source (La22), none shared beyond the definition the mathematics forces; largest share La22, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared again. CW, GP99 and FS could not be read.

Research link: The headline is Lambert's characterization of `Rel(E)` (2022), refined by Hoshino–Nasu (2025); Layer 1 supplies the modular laws and Frobenius reciprocity that Lambert (2026, preprint) uses for regular fibrations of loose arrows; Layer 5 is the double ologs of Lambert–Patterson (2025). Rests on the README and the four texts read.

## Not verifiable

- [CW] Carboni–Walters: recorded as uncertified (paywalled); the item numbers kept are those [La22] and [La26] give, the other two locators are now by section.
- [GP99] Grandis–Paré §5 and [FS] Freyd–Scedrov: not read; untouched by this change.
- [Pa], the source CartesianDoubleCategories 4.3 gives for comonoid homomorphisms, was not read here: 1.6 cites the supplier's section, not the source.

Automatic checks set aside as false positives: the three reports that `companion`, `conjoint` and `prodLoose` choose their datum (the choice is real, the module docstring now states it and why no statement depends on it, as the previous review offered); the note that 44 declarations look to have lost a section binder (the four elaborated types opened carry every binder their statement uses).

## Source issues

- none

## For the human reviewers

- **Licence/scope.** [La26] (arXiv:2608.00913v2) is an unpublished preprint; it is the only source for 1.4 and a source of 1.2 and 1.3 (README, the *Reference* lines of 1.2–1.4).
- **Not tested.** [CW], cited eight times as the origin of the calculus of Layer 1, could not be read; its item numbers are those [La22] and [La26] give, and two locators are by section only.
- **Scope.** The roadmap, its three suppliers and its consumer are open pull requests by one author; `Suggested.lean` here and in two suppliers each carry their own copy of the pseudo double category classes, in separate namespaces.
