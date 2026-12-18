# Review of InductionRestriction (pull request #6911 at 740557f)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 56 changed lines since `22795f0`. The one added section, §0.2, was read in full against the pinned Mathlib and Tau Ceti, against its source and against the rest of Layer 0. Its mathematics is correct, but it plans as new work, with Mathlib needs only, several constructions the pinned Tau Ceti already has (monoidal restriction of actions with identity structure maps, the composite and identity laws of restriction, transport of duals along a monoidal functor), and its source `[EGNO]` is in no reference list: two findings. There are three small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §0.2 plans constructions the pinned Tau Ceti already has, and says it needs Mathlib only

An implementer who follows §0.2 builds again what the library has, and the sentences "No other layer is needed" (line 209) and, in the description, "needs only native Mathlib sources" tell them nothing is there. At the pin:

- The finite-dimensional paragraph. `FDRep k G` is `Action (FGModuleCat k) G`, so restriction `FDRep k G ⥤ FDRep k H` is `Action.res (FGModuleCat k) f`, and Tau Ceti's `Action.resMonoidal` (`TauCeti/CategoryTheory/Action/Monoidal.lean`) is its strong monoidal structure for every monoidal `V` and every monoid homomorphism, with `Action.res_ε_hom`, `Action.res_μ_hom`, `Action.res_η_hom`, `Action.res_δ_hom` saying that unit and tensorator are identities. `TauCeti.repRingRes` already uses it. Mathlib's `RepresentationTheory/Tannaka.lean` has the instance `(forget₂ (FDRep k G) (FGModuleCat k)).Monoidal`.
- "For `q:K→H`, identify `f*` followed by `q*` with `(f∘q)*`, and identify restriction along the identity with the identity functor." These are `MonoidHom.resFunctor_comp` and `MonoidHom.resFunctor_id` (equalities, in `TauCeti/RepresentationTheory/Rep/ChangeOfGroup.lean`), `MonoidHom.actionRes_comp` and `MonoidHom.actionRes_id` for `Action`, and `TauCeti.Rep.resFunctorCompIso`, which Layer 0's own Transitivity paragraph (line 121) already states and names.
- Equivariance of the pure-tensor map: `Rep.isIntertwiningMap_tensor_res` in the same file.
- "Construct the dual comparison … including evaluation and coevaluation": `CategoryTheory.Functor.mapExactPairing`, `mapHasLeftDual`, `mapHasRightDual` and `mapRightDualIso` (`TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`) do this for every monoidal functor.

What I did not find at either pin, and what therefore remains a target: a `Monoidal` or `Braided` instance on `Rep.resFunctor f` itself or on `forget₂ (Rep k G) (ModuleCat k)`, braidedness of `Action.res`, monoidality of `RepToAction`, and the statement that the comparisons above are monoidal. The smallest repair keeps the section and its statement, names the declarations above in the *Needs* line (Tau Ceti as well as Mathlib), cites Layer 0's Transitivity for the composite and identity laws in place of "No other layer is needed", and says in each paragraph which part is consumed and which is to be built.

## R02 (P2) — The source of §0.2, `[EGNO]`, is identified nowhere in the README

"Source: [EGNO] Examples 2.3.4 and 2.5.1" (line 211) is the only occurrence of the key: the References list has no entry for it, and the roadmap uses no bracketed keys elsewhere, so a reader cannot tell which work the examples are in. I read the locators in Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories* (AMS, 2015): Example 2.3.4 is the monoidal category of representations of a group over a field, Example 2.5.1 says that the forgetful functor, restriction to a subgroup and pullback along a homomorphism are monoidal. They support the section; the commutative-ring generality and the symmetric structure are the section's own and follow from the pure-tensor formulas it gives. Add the work to `## References` with these two locators, in the form of the other entries, and cite it in the text as the other sections do, by authors and locator.

## C01 — The coherence axiom of a monoidal functor is not a pentagon

"satisfy the monoidal pentagon, unit and symmetry diagrams" (line 174): the pentagon is the axiom on the associator of a monoidal category. What the tensorator must satisfy is the associativity (hexagon) square relating it to the two associators, together with the two unit squares and compatibility with the braidings. Write "the associativity, unit and braiding compatibilities of a monoidal functor".

## C02 — The description reports computations that are not in the text

"Tiny exact controls check the S3→C2 sign homomorphism in 36 products, with nine intertwiners before and after surjective restriction but 81 after forgetting": the head has no `S₃ → C₂` example and none of these counts; §0.2's Checks are the identity and composite laws, a non-full inclusion without an instance, and the characteristic-two `C₂` example. Either put the `S₃ → C₂` instance into the Checks with its field and its numbers, or drop the sentence from the description. The description's second control (over `𝔽₂`: no invariant complement, two complements after restricting to the trivial subgroup) agrees with the text and is correct.

## C03 — Untouched text: Layer 2 and §6.1 name three declarations the pinned Tau Ceti does not have

`TauCeti.Rep.finrank_ind` and `TauCeti.Rep.indSubtypeEquivPi` (line 302) and `TauCeti.ClassFunction.linearIndependent_character_fdRep` (line 1005) are declared nowhere at the pin: the only `finrank_ind` is about isocrystals, and the pin has `TauCeti.Rep.coindSubtypeEquivPi`. This text is on `main` and is for a separate pull request.

## N01 — §0.2 is not in the form of the layer's other units

Its source and Checks are run-in labels ("Source: …. Checks: …") where §0.1 gives the locator in parentheses at the claim; "native" stands six times for "Mathlib's"; imperative fragments ("Package it", "Retain", "Consume") replace "Define … Prove that …"; `Functor.mapAction` is `CategoryTheory.Functor.mapAction`. The first Check (identity and composite homomorphisms give the stated comparisons) restates the statement; one that could fail: for `1 → C₂` over a field of characteristic not 2, `Hom(triv, sign)` is zero before restriction and one-dimensional after.

## N02 — Untouched text: `cliffordObstruction_eq_native` gives two warnings besides `sorry`

`Suggested.lean` lines 313–316: a `letI` in the signature and in the proof (the style linter asks for `let`), and an unused binder `c`. For a separate pull request.

## Previous findings

The previous report on this folder (of another pull request's head) had no finding. Its two remarks on untouched text stand at this head: the absent declaration names (C03 here) and the six `TauCeti.Representation.…` names of §5.2 whose declarations are in the namespace `Representation`.

What was checked, in brief. The automatic checks passed except for two leads on `Suggested.lean`, which this pull request does not change (N02). The dependency check reports no upward citation and no cycle. `Suggested.lean` elaborates with 13 `sorry` warnings and the two warnings of N02. §0.2 stands at the end of Layer 0 under the next free id, changes no old line, adds no list line, no record line and no Lean declaration (its targets are instances, so nothing is statable as a theorem), and no file outside the folder changes. No other roadmap, on `main` or open, states restriction as a tensor functor or cites §0.2.

## Verified sound

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 tensorator `v⊗w ↦ v⊗w` is equivariant | `f = sign : S₃ → C₂`, `X = Y = sign`, `h` a transposition | `ρ_X(f h)⊗ρ_Y(f h) = (−1)(−1) = 1`; `ρ_{X⊗Y}(f h) = 1` | equal | none |
| §0.2 unit map is the identity | trivial representation of `G` on `k`, any `f` | `ρ(f h) = id` for all `h`: the restriction is the trivial representation of `H` | equal on the nose | none |
| §0.2 composite and identity laws | `Rep.resFunctor (φ.comp ψ)` against the composite | `MonoidHom.resFunctor_comp`, `MonoidHom.resFunctor_id` hold by `rfl` at the pin | true; already in Tau Ceti | R01 |
| §0.2 fullness for surjective `f` only | `sign : S₃ → C₂` and `1 → C₂`, characteristic ≠ 2 | surjective: `Hom(triv, sign)` 0 and 0; inclusion: 0 before, 1 after | full; not full | N01 (offer) |
| §0.2 dual comparison | `ρ*(g) = ρ(g⁻¹)ᵀ` | `(f*X)*(h) = ρ(f(h)⁻¹)ᵀ = ρ(f(h⁻¹))ᵀ = f*(X*)(h)` | equal; no finiteness used | R01 (cite `mapExactPairing`) |
| §0.2 Check, characteristic 2 | `C₂` on `𝔽₂²`, `ρ(s) = I+N` | `(I+N)² = I+2N+N² = I`; fixed vectors `ker N`, dimension 1; 3 lines, 1 invariant, 0 invariant complements; 2 complements over the trivial group | true | none |
| §0.2 hypotheses of the consumed instances | `Rep.resFunctor` in `Rep/Res.lean` | faithful: semiring; linear: commutative semiring; limits, colimits, `res_map_exact`: ring, commutative ring; `full_res`: surjective | covered by "commutative ring" | none |
| Monoidal restriction on `FDRep` | `Action.resMonoidal`, `V = FGModuleCat k` | instance for every monoidal `V`, monoids `G`, `H`; `res_μ_hom = 𝟙 (X.V ⊗ Y.V)` | at the pin | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | no other roadmap | n/a | n/a | its *Needs* names Mathlib only; R01 asks for the Tau Ceti names |

- Source locators checked against the text: 2 (EGNO Examples 2.3.4 and 2.5.1; `EGNO` lines 1728–1735 and 2010–2018 of the cached authors' version).
- Library declarations opened at the pins: Mathlib `Rep.resMap`, `Rep.resFunctor`, `Rep.full_res`, `Rep.res_map_exact` and the faithful, linear, limit and colimit instances (`RepresentationTheory/Rep/Res.lean`); `Rep.RepToAction`, `Rep.forgetNatIsoActionForget`, the monoidal and braided instances of `Rep` (`Rep/Basic.lean`); `Action.forget` monoidal and braided, `Functor.mapAction` monoidal (`CategoryTheory/Action/Monoidal.lean`); the `FDRep` forgetful instance (`Tannaka.lean`). Tau Ceti: the declarations R01 names.
- Cross-roadmap citations resolved: none in the changed section; a search of `main` and the open heads for restriction as a monoidal or tensor functor, and for citations of §0.2, found no other owner and no consumer.
- Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, FiniteGroupInvariants; nothing shared (none states a monoidal structure on restriction). #6769 and #6847 merge cleanly with this head; #3027 conflicts only in other folders.
- Dependency check output: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`.
- Elaboration: no error; 13 `sorry` warnings and the two warnings of N02. No statement of `Suggested.lean` changed, so no one-tactic probe and no signature comparison was needed.
- Headlines: §0.2 adds none; its targets are functor structures (data), which `Suggested.lean` rightly does not state with `sorry`.

Source independence: changed passages only; 4 passages (the three paragraphs and the Checks of §0.2) compared with 1 source, EGNO Examples 2.3.4 and 2.5.1, none shared; largest shares of the README's locators Serre GTM 42 and Isaacs 1976, about 10 of 28 each; arrangement not compared, no layer added, removed or reordered.

Research link: §0.2 is the monoidal structure of restriction and fibre functors on `Rep(G)` (Etingof–Gelaki–Nikshych–Ostrik 2015, Examples 2.3.4 and 2.5.1), the input of Tannakian reconstruction and of representation-ring maps; the layers above are Mackey and Clifford theory and Brauer induction (Serre 1977, Isaacs 1976). Rests on the README's references and the source read.

Scope: mainstream mathematics — finite-group representation theory; the added section is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (American Mathematical Society, 2015; publisher read from the copy's own footer). Serre (Springer GTM 42, 1977), Isaacs (Academic Press 1976), Curtis–Reiner (Wiley 1981) as the README gives them, not opened this round.

## Not verifiable

- The printed page numbers of EGNO Examples 2.3.4 and 2.5.1 were not read; the README cites them by example number only, which was checked.
- The description's "all 19 old numbered statements" was not counted; the diff shows no deletion.

Automatic checks set aside as false positives: six Lean names the citation resolver found nowhere are declared in this roadmap's `Suggested.lean` (five of §7.1, one of Layer 2.1), and a seventh is the roadmap's own namespace. The resolver's two other leads are real and are C03.

## Source issues

- none

## For the human reviewers

- none
