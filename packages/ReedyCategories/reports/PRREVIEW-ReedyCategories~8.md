# Review of ReedyCategories (pull request #5440 at 928ca29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ReedyCategories/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 31 lines changed since `c25c312`, and no finding remains. The one finding of the previous review (§3.3.3, the cell at an object of degree `n`) is repaired, and the new Check beside it computes correctly; the two small corrections and the format note are repaired as well. There are no small corrections and no format notes. One fact about the main source is left for the human reviewers, as before.

## Previous findings

- R01 — repaired: §3.3.3 now reads "is the coproduct of an identity with the relative latching map of `f` at `x`, hence a pushout of it, when it equals `n`", with a Check on the simplex category at `[1]`.
- C01 — repaired: §2.1.2 states "`(W ∗_B V) ∗_A X ≅ W ∗_B (V ∗_A X)`, natural in `W`, `V` and `X`", the case of a set `U`, and the Leibniz form, with locators; its *Needs:* line adds §2.3.1.
- C02 — repaired: the *Needs:* line of §4.1.5 ends "Tau Ceti `Functor.LeftExtension.weightedPresheafIso`", and the Dependencies of Layer 4 name Tau Ceti.
- N01 — repaired: in the description the sentence opening the ReedyCategories list is a paragraph of its own.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1.2, Fubini | types of both sides; `B = 1`, `W = U`; use in §3.3.1 | `W ∗_B V : Aᵒᵖ ⥤ Type`, `V ∗_A X : B ⥤ M`, both sides in `M`; `B = 1`: `(U × V) ∗_A X ≅ U · (V ∗_A X)`; `B = G(n)` gives the cell of Cor. 4.21 | true; Riehl p. 19 states the `B = 1` case and uses the `G(n)` case | none |
| §2.1.2, Leibniz form | three arrows `w`, `v`, `f` | both bifunctors cocontinuous in each variable, so Prop. 2.4 (i) applies; arrows in `Set^{Bᵒᵖ}`, `Set^{Aᵒᵖ × B}`, `M^A` | true | none |
| §2.1.2 *Needs:* §2.3.1 | cycle test | §2.3.1 needs Part WeakFactorizationSystems §1.2.1 only; no cycle | sound | none |
| §3.3.3, `deg x < n` | any map `a ⟶ x`, `deg a = n` | its degree is at most `deg x < n`: `∂A^n(x) = A^n(x)`, cell an identity | true | none |
| §3.3.3, `deg x = n` | general; `Δ`, `x = [1]`, `n = 1` | complement of `∂A^n(x)` is the isomorphisms onto `x`, tensor over `G(n)` gives `ℓ̂_x f`; `Δ`: `2 ↪ 3`, cell `id_{Y[1] ⊔ Y[1]} ⊔ ℓ̂_{[1]} f` | true (Riehl Rem. 8.1) | none |
| Check of §3.3.3 | `f = id_Y`, `|Y[1]| = k ≥ 1` finite | `ℓ̂_{[1]} f = id_{Y[1]}`, source `k`; cell source `2k + k = 3k ≠ k` | true; tells the old clause from the new | none |
| §4.1.5 *Needs:* | Tau Ceti declaration at the pin | `CategoryTheory.Functor.LeftExtension.weightedPresheafIso` in `Elements/WeightedPresheaf.lean`: pointwise left Kan extension ≅ `coyoneda ⋙ whiskeringLeft F ⋙ colimitWithWeight P` | exists, states what is used | none |

The rows for the untouched statements stand as in the previous review, of `c25c312`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1.5 | ModelCategories §2.1.1 | yes, main | yes | left and right Quillen functors, Quillen adjunctions |

§2.1.2 and §3.3.3 cite no other roadmap.

- Source locators checked against the text: 3 (Riehl Prop. 2.4 (i), printed p. 5, Riehl line 214; proof of Cor. 4.21, printed p. 19, Riehl line 847; Rem. 8.1, printed pp. 31–32, Riehl line 1410). The bullet for `deg x = n` and the splitting of the cell are in Rem. 8.1; (8.4) and p. 33 were checked in the previous review.
- Library declarations opened at the pin: 1 (Tau Ceti `weightedPresheafIso`, file above); its name in `### From Tau Ceti` agrees.
- Cross-roadmap citations resolved: 1 (table above).
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else. The diff changes no Lean statement.
- Dependency check output: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`.
- Automatic checks: all passed, with one note on the bare `import Mathlib`. Nothing outside the pull request's own folders changes.
- The pull request's description against this head: its bullets on §2.1.2, §3.3.3, §2.3.3, `weightedPresheafIso` in §4.1.5 and the imports agree with the head.

Overlap check: read ModelCategories, WeakFactorizationSystems and the family index on main; Straightening, PresentableInfinityCategories, LimitsAndKanExtensions and CartesianFibrations (#2270) and the folders #5417 touches, open, as in the previous review; the change adds no object. Shared objects and owners are unchanged: Reedy model structures, owner this roadmap; set-weighted colimits as bifunctors, owner this roadmap, built on Tau Ceti's; Fubini of §2.1.2 is stated in no other roadmap read.

Source independence: changed passages only; 3 passages (§2.1.2, §3.3.3, the Check of §3.3.3) compared with 1 source (Riehl), none shared beyond the forced formula `(U × V) ∗_A X ≅ U · (V ∗_A X)`. Largest share Riehl, about 95 of 126 locator numbers. The diff adds, removes and reorders no layer, so the arrangement was not compared again: independent, as in the previous review.

Research link: Layer 6 is the generalized Reedy model structure of Berger–Moerdijk 2011 (Thm 1.6), applied there to Γ-spaces and dendroidal objects (Exs 1.8 (b), 2.8). Layers 3 and 5 are Riehl's 2017 cell presentations, after Riehl–Verity 2014. Layer 4 is HTT Prop. A.2.9.19. Rests on the README's references and the four texts read.

## Not verifiable

- Tau Ceti's `weightedPresheafIso` was read in source at the pin, not elaborated on its own.
- The general form of §2.1.2, over an arbitrary small `B`, is not a numbered statement of Riehl: the source gives the case of a set and uses the case `B = G(n)` in the last display of the proof of Cor. 4.21. It was checked by typing both sides, not against a source.

## Source issues

- none

## For the human reviewers

- Scope: the source with the largest share of locators (Riehl, *Inductive presentations of generalized Reedy categories*, about 95 of 126) is an unpublished preprint dated 15 February 2017, on the author's page. The main theorems are also in Berger–Moerdijk (Math. Z. 269, 2011) and HTT App. A.2.9, both cited.
