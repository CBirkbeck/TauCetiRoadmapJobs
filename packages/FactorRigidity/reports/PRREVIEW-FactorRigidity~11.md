# Review of FactorRigidity (pull request #6682 at b4361cc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `83f1db7`, and of the title and description as they now stand. The three repairs (the 3.4 locator, condition (b) in 8.1, the *In Tau Ceti* line of 4.1 with the Haagerup theorem restated on `TauCeti.HasHaagerupProperty`) are correct and introduce no problem; the every-rank theorem is true for the library's definition and is not closed by the countable-rank theorem alone. Accepted with two small corrections (one in the description, one carried on untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description lists the merge conflicts with `main` for FactorRigidity and ReductiveGroups, but not the one in EigenvalueAndSingularValueInequalities

A reader who resolves the conflicts the description names will still be stopped by one it does not name. A trial merge of `main` (`e8b01b4`) into this head conflicts in four files: `TauCetiRoadmap/FactorRigidity/README.md` (three places) and `TauCetiRoadmap/FactorRigidity/Suggested.lean` (two places), all at the three corrections, as the description says; `TauCetiRoadmap/ReductiveGroups/README.md`, as it says; and `TauCetiRoadmap/EigenvalueAndSingularValueInequalities/Suggested.lean` (one place, about lines 44–53 of the merged file), which it does not mention. For FactorRigidity the description is right: taking this branch's side at each conflict gives `main`'s folder with exactly the 37 changed lines of the three corrections (15 insertions, 22 deletions against `main`).

The text that would be right adds one sentence: "Merging `main` also conflicts at one place in the `Suggested.lean` of EigenvalueAndSingularValueInequalities", with the side to take.

## C02 — Untouched text: 3.1, 3.2, the Tau Ceti contract row and `Suggested.lean` do not record that the pinned Tau Ceti proves both relative property (T) theorems

Carried from the previous review (its C05); this head does not change it. The Tau Ceti row of the supplier contracts (README line 1027) lists only `IsUnitary`, and `Suggested.lean` (lines 85 and 93) states with `sorry` two theorems the pin proves: in `TauCeti.GroupTheory.PropertyT.SpecialLinear`, `TauCeti.relativePropertyT_inl_slTwo` is Kazhdan–Margulis and `Subgroup.relativePropertyT_inl_of_not_amenable` is Burger's theorem for `G ≤ SL₂(ℤ)`; the same file has `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`, the last Check of 4.1. The repair is the one 4.1 now has for Haagerup: *In Tau Ceti:* lines in 3.1 and 3.2 (and the non-example on the line of 4.1) and a Tau Ceti row naming the modules; the two proved theorems then leave `Suggested.lean` or are restated on the library's `Subgroup.RelativePropertyT`, the README keeping their statements.

## N01 — In 4.1 the name `HasHaagerupProperty G` (line 406) is now the library's, not a declaration of `Suggested.lean`

Since the local definition was removed, write it as `TauCeti.HasHaagerupProperty G`, or in prose, so that it reads as the declaration the *In Tau Ceti:* line names.

## N02 — Untouched text: 1.1 has no Check of its normalisation

Carried. One that would pin it: on `L²(M)` with `ξ = 1̂`, `R_ξ` is the identity and `φ_ξ = id_M`.

## Previous findings

The previous review (of `83f1db7`) had no finding (no R-numbered point). Its small corrections and format note, accounted for:

- C01 (description out of date about the dynamics-definitions pull request) — repaired: the description now says that pull request "has since merged, and `main` has every hunk this branch carried from it", and names the three corrections `main` lacks; what remains is C01 above.
- C02 (4.1 names no Tau Ceti declaration) — repaired: 4.1 has "*In Tau Ceti:* `TauCeti.HasHaagerupProperty` …, `TauCeti.hasHaagerupProperty_freeGroup` (countable rank), `TauCeti.HasHaagerupProperty.of_forall_finset_subset`"; `Suggested.lean` states the theorem on `TauCeti.HasHaagerupProperty`.
- C03 (condition (b) of (1.4.3)) — repaired: "among them that the linear span of `Mα_1(M)` is weakly dense in `M̃`".
- C04 (Corollary 15.1.4 in 3.4) — repaired: "containment of the trivial representation there (Definition 15.1.1)".
- C05 (relative property (T) theorems proved at the pin) — not repaired: C02 above.
- N01 (no Check in 1.1) — not repaired: N02 above.

## Verified sound

**Supplier citations of the changed sections:**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | VonNeumannAlgebras Layers 8, 12 | `main`: Layer 8 with `V8.BernoulliArbitraryDiscrete`; Layer 12 ultraproducts and central sequences | yes | the name is a label of that README, not a Lean name |
| 3.4 | OperatorAlgebraDynamics §D2 | `main`: D2, with the converse P₂ criterion | yes | |
| 3.4 | AmenableGroups Layer 5 | `main`: §§5.1–5.5, Følner sets and Følner's theorem | yes | |
| 4.1 | none (Mathlib `FreeGroup`, `Filter.cofinite`; §3.1) | pin | yes | |
| 8.1 | VonNeumannAlgebras Layer 2 | `main`: self-adjoint logarithm of a unitary, spectrum in `[−π, π]` | yes | |

**Adversarial table:**

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Lean `hasHaagerupProperty_freeGroup` on `TauCeti.HasHaagerupProperty` | `ι = ∅`; `ι` uncountable, `F` finite | trivial group, `φ = 1`; `F ⊆` image of `FreeGroup S`, `S` finite, countable-rank theorem plus `of_forall_finset_subset` | true; elaborates to `∀ ι, TauCeti.HasHaagerupProperty (FreeGroup ι)` |
| same, as a target | `simp`, `rfl`, `infer_instance`, `exact TauCeti.hasHaagerupProperty_freeGroup ι`, `exact?` | none closes it; the `exact` fails on `Countable ι` | not padding: asks for the directed-union step |
| 4.1 prose positive definiteness against the library's kernel `PosSemidef` | `ℤ/2`: `φ = (1, −1)`; `(1, 2)`; `(1, i)` | sum `\|c₀ − c₁\|² ≥ 0`, kernel PSD; `c = (1, −1)` gives `−2`, not PSD; `c = (1, 1)` gives `2 + 2i`, not `≥ 0`, not Hermitian | the two agree; Hermitian part implied over `ℂ` |
| 3.4: locator Definition 15.1.1 for gap ⇔ no weak containment of the trivial representation | trivial representation on `ℂ` | complement of invariants is `0`, inequality vacuous; on `ℂ` itself the definition fails | consistent with "there"; previous review read the definition as stating the equivalence |
| 8.1: condition (b) as weak density of the span of `Mα_1(M)` | 10.2, `α₁(u_i) = v_iu_i` | generation holds, `v₁²` orthogonal to the span | wording now the stronger condition, as in (1.4.3)(b) per the previous review's reading |
| description against `main` | trial merge with `e8b01b4` | FactorRigidity: 5 conflict hunks at the three corrections; branch side gives `main` + 37 lines; one unnamed conflict elsewhere | C01 |

The rows for the untouched statements stand as in the previous review, of `83f1db7`.

- Source locators checked against the text: none re-read this round; the two changed locators (Anantharaman–Popa Definition 15.1.1; Popa, Strong rigidity I, (1.4.3)(b)) now say what the previous review read in those texts. No seeded-sample target other than 4.1 and 8.1 falls in a changed passage.
- Library declarations opened at the pin: `TauCeti.HasHaagerupProperty` (`TauCeti/GroupTheory/HaagerupProperty/Basic.lean`), `TauCeti.hasHaagerupProperty_freeGroup` with `[Countable ι]` (`…/FreeGroup.lean`), `TauCeti.HasHaagerupProperty.of_forall_finset_subset` (`…/DirectedUnion.lean`), Mathlib `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`: Hermitian and nonnegative on finitely supported vectors), and the three declarations of `TauCeti/GroupTheory/PropertyT/SpecialLinear.lean` named in C02.
- Cross-roadmap citations resolved: 4 rows above, on `main`; no cited id is dropped by an open pull request; the one other open pull request that changes this folder merges cleanly with this one.
- Duplication audit: merge base and head have the same 10 layers and headings; no item removed; two local Lean definitions replaced by the library's.
- Overlap check: read Subfactors, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; correspondences and the factor basic construction owned by Subfactors, group algebras, crossed products and measured relations by VonNeumannAlgebras (both cited here), relative amenability by FactorRigidity (cited by AmenableTracesOnCStarAlgebras).
- Dependency check: `depcheck: 40 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line; nothing changes outside the pull request's four roadmap folders.
- Automatic checks: all passed. Elaboration: three `declaration uses 'sorry'` warnings (lines 85, 93, 106) and nothing else; no `set_option`, no sorry'd data.
- Pull request text: title and FactorRigidity bullet agree with the head (three corrections beyond `main`, two Lean definitions replaced, no heading or layer changed); the omission is C01.

Source independence: changed passages only. 4 changed passages (the 3.4 locator, the 4.1 opening and its *In Tau Ceti:* line, the 8.1 sentence, the `Suggested.lean` docstring) compared with the previous review's reading of 2 sources (anantharaman-popa-ii1, popa-strong-rigidity-i), none shared beyond a formula; largest share anantharaman-popa-ii1, about 47 of 64 locators; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 7 and 9 are Popa's trivial fundamental group of `L(ℤ²⋊F_n)` and his Bernoulli strong rigidity theorem (Popa, Strong rigidity I and II, 2006), built on Gaboriau's cost (2000); Layer 10 is the deformation proof of solidity of `L(F_n)` in Anantharaman–Popa, Chapter 19. Rests on the README's references and the texts read.

## Not verifiable

- The source texts were not opened again this round (no text of them is recorded for this roadmap here); the two changed locators rest on the previous review's reading of them.

## Source issues

- none

## For the human reviewers

- none
