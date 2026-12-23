# Review of SchemeAndStackFoundations (pull request #8221 at 2cd9baa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `e335bcb`. The restated `EtaleLocal.baseChange` (the second projection of every `IsPullback` square in `AlgSpace`) is true, is equivalent to the removed wrapper form, and elaborates at the pins; the closure instance §1.8 now asks for is derivable from `isAlgebraicSpace_pullback` and invariance under isomorphism, and with it Mathlib's full-subcategory instances give the pullbacks of `AlgSpace`, as the text says. The previous review of this head had no finding to repair, and this one has none. Accepted with two small corrections (which object property carries the new instance; and, as untouched text, §1.4's record of what the pinned Tau Ceti already has) and one format note, none blocking; nothing is left for a human to decide.

## C01 — §1.8 does not say which object property carries the closure instance, and in Lean the choice decides whether the library's `AlgSpace` gets pullbacks

The new sentence of §1.8 (README lines 3077–3081) asks for "an instance of Mathlib's `ObjectProperty.IsClosedUnderLimitsOfShape` for `WalkingCospan`" on "that subcategory". The roadmap's `Spaces.AlgSpace` is the full subcategory on its own `Spaces.isAlgebraicSpace`, a plain `def`; the pinned Tau Ceti's `TauCeti.AlgebraicGeometry.Spaces.AlgSpace` (`TauCeti/AlgebraicGeometry/AlgebraicSpace/Category.lean`) is the full subcategory on `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace` itself. The two types are equal by `rfl`, but instance search does not unfold the `def`: with the instance assumed on `Spaces.isAlgebraicSpace`, `HasPullbacks` is found for the roadmap's `AlgSpace` and is not found for Tau Ceti's (elaborated at the pins). An implementer who follows the sentence literally can write an instance the library's category never sees. Naming the property settles it, for example "state this, for Tau Ceti's object property `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`, as an instance of …".

## C02 — Untouched text: README §1.4 (lines 2983–2984) says the embedding of schemes, the terminal and initial objects and the equivalence with spaces over `h_S` are specified in the README only, but the pinned Tau Ceti declares them

At the pin, `TauCeti/AlgebraicGeometry/AlgebraicSpace/Category.lean` has `Spaces.AlgSpace`, `AlgSpace.toPresheaf`, `AlgSpace.ofScheme` with its `Full` and `Faithful` instances, `AlgSpace.homFromSchemeEquiv` and `AlgSpace.specZIsTerminal`, and `AlgebraicSpace/Over.lean` has `AlgSpace.overEquiv`. §1.4 is thus a completed item with no `*In Tau Ceti:*` line, and its last sentence is out of date. A separate pull request would add that line after the statement and drop the clause, keeping the statement and its Checks. This pull request does not touch §1.4, and the remark does not block it.

## N01 — "no wrapper is named" (README line 3077) and "no wrapper is defined" (docstring of `EtaleLocal.baseChange`) refer to text that is no longer there

A reader who never saw the removed declarations cannot tell which wrapper is meant. Say it positively ("these are used directly; there is no separate fibre-product construction for `AlgSpace`") or drop the clause.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.8 `EtaleLocal.baseChange`, route | atlas `c : h_W → G`; `V' = V ×_H W`, `U' = U ×_H W = U ×_V V'` | `U' → F ×_H W → F ×_H G`: two base changes of étale surjections; `V' → W → G` étale; `h' = h ×_V V'` has `P` by base change; square commutes | true; only base-change stability used, as README says | none |
| 1.8 `EtaleLocal.baseChange`, canonical square | `X = pullback f g` in `AlgSpace`, closure instance assumed | `EtaleLocal.baseChange P (IsPullback.of_hasPullback f g) hf : EtaleLocal P (pullback.snd f g)` elaborates | removed wrapper form recovered in one term | none |
| 1.8, arbitrary vs canonical square | `e : X ≅ F ×_H G`, `snd = e.hom ≫ pullback.snd` | square `(U, V, a, b, h)` for `pullback.snd` gives `(U, V, a ≫ e.inv, b, h)` for `snd`; atlas by Tau Ceti `EtaleAtlas.comp_iso` | equivalent, as the description says | none |
| 1.8, `g = 𝟙_H` | `X ≅ F`, `snd ≅ f` | conclusion equals hypothesis up to that isomorphism | holds | none |
| 1.8, `F = h_∅` | initial algebraic space | `U = ∅`; need `P(∅ → V ×_H W)`, a base change of `P(∅ → V)` | holds | none |
| 1.8, `b` not surjective | `V → H` étale with image missing part of `H` | `V' = V ×_H W → G` still étale; target chart need not cover in `EtaleLocal` | holds | none |
| 1.8 closure instance | any limit of a cospan of algebraic spaces | isomorphic to `pullback f g`; `isAlgebraicSpace_pullback` plus Tau Ceti `IsAlgebraicSpace.of_iso` | derivable from cited inputs | none |
| 1.8 "Mathlib's instances … give the pullbacks … creates them" | closure instance as a `variable` | `HasPullbacks AlgSpace` and `CreatesLimitsOfShape WalkingCospan isAlgebraicSpace.ι` by `inferInstance` | true | none |
| 1.8, which property carries it | instance on `Spaces.isAlgebraicSpace`; Tau Ceti `Spaces.AlgSpace` | types equal by `rfl`; `HasPullbacks` synthesised for the roadmap's, fails for Tau Ceti's | Lean-only difference | C01 |
| 1.8 first Check | Mathlib `pullback.snd f g` | the one-term derivation of row 2 | true | none |
| one-tactic probe of `EtaleLocal.baseChange` | `simp [EtaleLocal] at *`, `rfl`, `exact hf` | goal `∃ U V a, EtaleAtlas a ∧ … a ≫ snd.hom = …` left open | not padding | none |
| removed `AlgSpace.pullbackObj`, `AlgSpace.pullbackSnd` | pinned Tau Ceti; roadmaps on main; open heads | no declaration of these names at the pin; outside this roadmap's own copies no roadmap names them | no record lost, no citation broken | none |
| 1.4 record (untouched) | Tau Ceti `AlgebraicSpace/Category.lean`, `Over.lean` | `ofScheme` (full, faithful), `specZIsTerminal`, `overEquiv` declared | README sentence out of date | C02 |

§1.8 cites no other roadmap (its *Needs:* line is §1.3, §1.6 and Mathlib declarations), so there is no supplier citation to tabulate.

- Source locators: Stacks Lemma 65.7.3 (02X2), Lemma 67.22.1 (03MJ) and Remark 67.22.4 (0AMM) read at their tags on the Stacks project site: 02X2 gives the fibre product as an algebraic space and as the fibre product in that category (full subcategory of presheaves); 03MJ matches `EtaleLocal` and the last-clause hypotheses the README quotes; 0AMM is base-change stability. The seeded sample (15 targets) lies outside the changed and affected text.
- Library declarations opened at the pins: Mathlib `ObjectProperty.IsClosedUnderLimitsOfShape` (CategoryTheory/ObjectProperty/LimitsOfShape.lean), `hasLimitsOfShape_of_closedUnderLimits`, `createsLimitsOfShapeFullSubcategoryInclusion` (CategoryTheory/Limits/FullSubcategory.lean); Tau Ceti `IsAlgebraicSpace.of_iso`, `EtaleAtlas.comp_iso` (AlgebraicSpace/Basic.lean), `Spaces.AlgSpace` and its API (AlgebraicSpace/Category.lean), `AlgSpace.overEquiv` (AlgebraicSpace/Over.lean).
- Record: README at `e335bcb` against the head: no layer, section, Check or heading removed or retitled; §1.8 keeps its id and subject. Affected text (§§1.9–1.11, 1.13, 1.14 and later sections needing §1.8) uses only fibre products and `EtaleLocal`, both still provided; no remaining mention of the removed names in the folder.
- Automatic checks: all passed. Dependency check: `depcheck: 96 roadmaps, 433 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e335bcb5a91d (CYCLE, UNRESOLVED and HELD block)`. Citation-sign check: 0 problems. No supplier gap. Nothing changed outside the folder but its own fingerprint record.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives only `declaration uses sorry` warnings. `#check @EtaleLocal.baseChange`: `P`, the three classes, `{F G H X}`, `{f g fst snd}`, `IsPullback fst snd f g → EtaleLocal P f → EtaleLocal P snd`; README and Lean agree, no binder lost.
- Fingerprints: §1.8 recorded `strengthened`, read so by the check; right, since the section now also asks for the closure instance. Nothing recorded `editorial`.
- Downstream use: `EtaleLocal.baseChange` as §1.9a uses it, 6 clauses: local on source → Mathlib `IsLocalAtSource`; local on target → Mathlib `IsLocalAtTarget`; base-change stable → Mathlib `IsStableUnderBaseChange`; objects → §1.4 `Spaces.AlgSpace`; pullback square → Mathlib `IsPullback` (existence by §1.8's closure instance); `EtaleLocal` → §1.8.
- Pull request text: title and description agree with the head (two Lean definitions removed, one theorem restated, one section strengthened, no supplier change). Filed text: none found.

Overlap check: read StackPointsAndResidualGerbes, PurityForFlatCohomology, FunctorOfPoints (main) and EtaleCohomologyFoundations (open head); nothing shared: fibre products of algebraic spaces and `EtaleLocal` are owned here only, and the open pull requests that change this folder merge cleanly and leave §1.8 as main has it.

Source independence: changed passages only; 5 passages (the base-change sentence, the fibre-product and closure paragraph, the first Check, the *Lean:* line, the theorem's docstring) compared with 1 source (Stacks, Lemma 65.7.3 and §67.22), none shared beyond standard terms; largest share of the changed locators Stacks, 2 of 2; arrangement not compared (no layer added, removed or reordered).

Research link: §1.8 supplies fibre products and étale-local properties of algebraic spaces, on which Layer 1's Artin bootstrap and Keel–Mori targets and the moduli roadmaps citing §1.8 rest (Keel–Mori 1997 via Conrad 2005, as the README's References give them); rests on the README and Stacks Lemma 65.7.3.

Scope: mainstream mathematics — the change corrects §1.8 and adds no target or source; §1.8 states Stacks Lemma 65.7.3 and §67.22, read at the tags; the roadmap's headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996), as the README cites it; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statement that the Tau Ceti library declined the wrappers (a library commit not at the pin) was not opened; the roadmap's text does not depend on it.

## Source issues

- none

## For the human reviewers

- none
