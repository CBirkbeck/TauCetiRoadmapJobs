# Review of JacobianChallenge (pull request #9799 at aefa74b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `2d7194c`. The change adds one section, F.4 (pullback `Jac(u) : Jac Y → Jac X` as a contravariant functor on curves, and the identity and tower laws of D.8's base-change isomorphism), with one line in the scope paragraph and one reference. I checked its statements, the typing and truth of both coherence equations, its route, its Checks, every name on its *Needs:* line at the pins, the cited Lean file and the fingerprint record; the mathematics is correct and there is no finding. There are six small corrections and two format notes, none blocking; the main ones are two Tau Ceti names that the pinned library does not have and a degree step whose provider is not named. One fact about the cited Lean file is left for the human reviewers.

## C01 — Two Tau Ceti declarations on F.4's *Needs:* line do not exist at the pinned Tau Ceti

An implementer who works at the pin and looks for `relativePicardDegreeZeroRepresentedPullback` or `jacobianBaseChangeIso` (README, F.4, lines 1212–1213) finds nothing. The pinned Tau Ceti (`f98bd9c`) has `PicardFunctor/PicZero/` with `Basic`, `BaseChange`, `FieldPoint`, `Rigidified`, `Fppf` and `Fppf/BaseChange` only: no `Fppf/Pullback.lean`, no `Jacobian.lean`, and neither name occurs anywhere in the package. Both are in a later Tau Ceti (the generated `TauCetiRoadmap/ModularCurvesPartII/PROGRESS.md` and `TauCetiRoadmap/JacobianChallenge/PROGRESS.md` link them). Nothing stated depends on them: the route constructs the pullback from D.1 and D.5, and `b_{k,K}` is D.8's own isomorphism for `jacobianScheme`, not Tau Ceti's for its `jacobian`.

The smallest change is to take the two names off the *Needs:* line until the pin has them, or to say in a sentence outside the *Needs:* paragraph that a later Tau Ceti realises the pullback and the comparison under these names.

## C02 — The degree step of F.4 has a provider at the pin that the section does not name, and A.3 does not state it

F.4 says "a nonconstant map multiplies the degree by its degree as a finite map of curves" (line 1194) and cites A.3 for degrees. A.3 states additivity, principal divisors and invariance under field extension, but no formula for a pullback along a finite map, so a reader cannot tell where this step comes from. The pinned Tau Ceti proves it: `LineBundleClass.eulerDegree_pullback_of_isDominant` in `TauCeti/AlgebraicGeometry/Curves/Degree/Pullback.lean` gives `deg (g^* L) = [K(C') : K(C)] · deg L` for a finite dominant morphism from an integral scheme onto an integral proper curve, which covers each fibre `X_κ(t) → Y_κ(t)`. Adding that name to the *Needs:* line closes the step.

## C03 — The reference for F.4 names no authors, and F.4 carries no locator into the literature the roadmap cites

The new entry of the References (lines 1581–1582) is a link titled "Jacobian Challenge" with three declaration names. The repository's own README lists Axel Delaval, Jie Xu and Shitan Xu as authors; the entry would say so, as every other entry names its authors. The section itself has no locator: the base-change half rests on what D.8 already cites (Kleiman, Exercise 4.4, p. 27, which I read: formation of the Picard scheme commutes with changing the base), and a pointer to it at "Write `b_{k,K}(X)`" would tie F.4 to a published statement.

## C04 — The description calls the linked Lean file "the original Jacobian Challenge", which the README attributes elsewhere

The description says "The [original Jacobian Challenge](…frenzymath/Jacobian-Challenge…) asks for these laws." The README says the original challenge is Kevin Buzzard's, posed on the Lean Zulip (Acknowledgements, line 1590), in a formulation due to Christian Merten (Summary, line 7); the linked repository names neither and lists other authors. Text that would be right: "The Lean statement of the challenge at frenzymath/Jacobian-Challenge (`Challenge.lean`) asks for these laws."

## C05 — This head and the open pull request that adds DivisorClassesOnSurfacesOverFiniteFields (#8015) conflict in the References, with no order stated

Both append an entry directly after the Kleiman entry of `TauCetiRoadmap/JacobianChallenge/README.md`; a three-way merge of the two heads on the merge base leaves one conflict there (this entry against that pull request's entry for Proposition 13.2 of the Tate-conjecture preprint) and none elsewhere in the file. The resolution keeps both entries. The description would say that whichever merges second rebases on the other.

## C06 — Untouched text: README, C.3 (line 518), C.7 (line 698) and the SchemeAndStackFoundations contract (line 1546) present a proposed name as an existing declaration

These passages say the theorem on formal functions is exported as `Scheme.Modules.Cohomology.formalFunctionsIso`. The pinned Tau Ceti has no such name, and SchemeAndStackFoundations calls it a proposed name. This is for a separate pull request; this one need not touch it.

## N01 — Layer F's Dependencies and the supplier contracts were not brought up to F.4

`### Dependencies` of Layer F still reads "Layers B, D, E" (line 1233) while F.4 needs A.1 and A.3, and neither it nor `### From Mathlib` lists `Functor.mapGrpNatIso`, `Functor.mapGrpIdIso` and `Functor.mapGrpCompIso` (all three are in `Mathlib/CategoryTheory/Monoidal/Grp.lean` at the pin).

## N02 — A suggested statement: naturality of `b_{k,K}` in the curve

The third Check ("Taking either leg of the tower to be the identity gives the single-extension comparison") uses `b_{k,L}(X_k) ∘ (J(i_X⁻¹))_L = J((i_X⁻¹)_L) ∘ b_{k,L}(X)`, that is, naturality of `b` along an isomorphism of curves. It follows from D.8's uniqueness, but F.4 states only the identity and tower laws. The section would be easier to use with the square `Jac(u_K) ∘ b_{k,K}(Y) = b_{k,K}(X) ∘ (Jac u)_K` stated for every `u : X → Y`.

## Earlier findings

The previous review of this folder read another pull request (#8015, the one that adds E.8) at another head. Its R01, C01–C05 and N01 concern E.8 and that pull request's list lines, none of which this head contains: they do not apply. Its C06, on untouched text, is not repaired and is C06 above.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| F.4, `Jac(u)` for constant `u` | `u : X → Y` through a point `y` | `H⁰(X, 𝒪) = k` forces `κ(y) = k`; `u_T` factors through `T → Y_T`; `u_T^* L` comes from `T`, class 0 | zero homomorphism; second Check true | none |
| F.4, `Jac(u)` nonconstant | `E → ℙ¹` of degree 2; `[n] : E → E`; Frobenius `E → E^(p)` | `Jac ℙ¹ = 0 → Jac E` zero; `deg [n]^*L = n²·0 = 0`; `deg F^*L = p·0 = 0`, inseparable case included | degree zero kept on every fibre | C02 (name the provider) |
| F.4, `J(e)` | `e : X ≅ Y` | `J(e) = Jac(e⁻¹) : Jac X → Jac Y`, pullback by `e⁻¹`; inverse `Jac(e)`, pullback by `e` | first Check agrees with the definition | none |
| F.4, identity law | types of each factor | `i_{Jac X} : (Jac X)_k → Jac X`; `J(i_X⁻¹) : Jac X → Jac(X_k)`; composite `(Jac X)_k → Jac(X_k)` = source and target of `b_{k,k}(X)` | well typed; both sides act on a class by pullback along `X_k ×_k T ≅ X ×_k T` | none |
| F.4, tower law | types of each factor | left: `(Jac X)_L → Jac(X_L) → Jac((X_K)_L)`; right: `(Jac X)_L → ((Jac X)_K)_L → (Jac X_K)_L → Jac((X_K)_L)` | well typed; equal by D.8's uniqueness, both compatible with the representations | none |
| F.4, tower with `K = k` | substitute the identity law | reduces to `b_{k,L}(X_k) ∘ (J(i_X⁻¹))_L = J((i_X⁻¹)_L) ∘ b_{k,L}(X)` | true; uses naturality of `b` in the curve | N02 |
| F.4, functor target | `Grp (Over (Spec k))` | `Grp`, `Functor.mapGrpIdIso`, `mapGrpCompIso`, `mapGrpNatIso` present in `Mathlib/CategoryTheory/Monoidal/Grp.lean` | carriers exist | none |
| D.8 field base change (seeded; cited by F.4) | Kleiman, Exercise 4.4 | exercise states `Pic_{X_S'/S'} = Pic_{X/S} ×_S S'` (kleiman2005 line 1286); Answer 4.4 at line 3131 | locator holds; D.8 text unchanged | none |
| C.2 (seeded) | merge base against head | 0 lines of C.2 changed; F.4 does not cite it | outside the change | none |

- F.4's *Needs:* line cites no other roadmap, so there is no table of supplier citations; its own-roadmap sections A.1, A.3, D.1, D.5 and D.8 exist under those ids.
- Library declarations opened at the pin: 6 (`mapGrpIdIso`, `mapGrpCompIso`, `mapGrpNatIso`, `Grp` in `Mathlib/CategoryTheory/Monoidal/Grp.lean`; `LineBundleClass.eulerDegree_pullback_of_isDominant` and `eulerDegree_pullback_of_finrank_eq` in `TauCeti/AlgebraicGeometry/Curves/Degree/Pullback.lean`); 2 searched for and absent (C01).
- Source locators checked against the text: 1 (Kleiman, Exercise 4.4); the linked `Challenge.lean` read at the cited commit: `Jacobian.functor`, `Jacobian.baseChangeIso_id` and `Jacobian.baseChangeIso_comp` are there and say what F.4 says (a contravariant functor to group objects over `Spec k`; identity coherence; cocycle coherence for a tower).
- Record at the merge base: 6 layers, none removed or retitled; 1 old line changed (the scope sentence of Layer F, extended); 1 heading added.
- Fingerprint record: `JacobianChallenge.F` is `strengthened`, which is right: F.4 adds requirements to the layer.
- Dependency check: `depcheck: 163 roadmaps, 1083 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2d7194c9426d`. No file outside the folder changes besides the pull request's own fingerprint record.
- `lake env lean` on `TauCetiRoadmap/JacobianChallenge/Suggested.lean`: exit 0, 14 warnings, all "declaration uses `sorry`"; the file is unchanged by the pull request. F.4 is not among the Summary's headline theorems, and its statements need the constructed functor and D.8's isomorphism as data, so nothing is owed in Lean. `metadata.toml`: `math.AG`, `core = true`.
- Filed text: none found.

Overlap check: read JacobianChallengePartII, SchemeAndStackFoundations and AlgebraicCurves (main), and ModularCurvesPartII §13.1 (main, found by object). ModularCurvesPartII §13.1 defines `f^*` only for finite flat maps of relative modular curves over a base, and JacobianChallengePartII §1.3 states base change of the relative Jacobian without the identity or tower law; the functor over a field for all morphisms has this roadmap as its only owner. Nothing shared.

Source independence: changed passages only; 5 passages compared with 2 sources (the linked `Challenge.lean`, read through a description of its declarations and docstrings rather than line by line; Kleiman, Exercise 4.4 and Answer 4.4); none shared. F.4 is prose where the Lean file is signatures. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap constructs the Jacobian with its Albanese property (Milne, *Jacobian Varieties*, 1986; Kleiman, *The Picard scheme*, 2005). F.4 adds its functoriality under pullback and the coherence of base change (Kleiman, Exercise 4.4), which ModularCurvesPartII §13.1 uses in relative form. Rests on the README Summary and the Kleiman text.

Scope: mainstream mathematics — F.4 is functoriality of `Pic⁰` under pullback and base change: Kleiman, *The Picard scheme* (2005), Exercise 4.4, read in its arXiv text; its venue and Milne's *Jacobian Varieties* (Springer, 1986) are as the README gives them, not verified. The identity and tower laws follow from D.8's uniqueness.

## Not verifiable

- The Zulip thread the README names as the original challenge was not read, so whether the linked Lean file reproduces it (C04) is checked only against the README and the repository's own description.
- Seeded "Cohomology and base change" (C.2), "Properness and geometric integrality" and "Jacobian" (D.8): untouched by the change and not cited for anything the change alters; not read again.
- Milne, *Jacobian Varieties*: settled as uncertified; no locator of it is added by this change.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: the only source F.4 cites is `Challenge.lean` of github.com/frenzymath/Jacobian-Challenge, an unpublished Lean file (Apache-2.0 by its README) whose listed authors include Axel Delaval; F.4 takes its three statements in prose and adds no Lean.
