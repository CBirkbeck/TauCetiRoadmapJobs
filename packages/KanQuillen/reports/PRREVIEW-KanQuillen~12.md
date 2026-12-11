# Review of KanQuillen (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** needs changes

**Summary.** The README's mathematics holds on everything checked. All 15 sampled sections match Kerodon, Cisinski and HTT at their locators, and every Check computes as stated. One finding blocks acceptance. The summary lists the two §4.4 results (the connectivity of diagonals and the hypercover theorem) as headline theorems, and `Suggested.lean` leaves them out as "not statable". Both can be stated at the pins: I wrote both statements and they elaborate. There are two small corrections, one of them the earlier wrong file path, which is still there, and one format note, none blocking. The overlap between the two constructions of the Kan–Quillen model structure is left to the human reviewers.

## R01 (P2) — The two §4.4 headlines can be stated at the pins, so the docstring's reasons for leaving them out of `Suggested.lean` do not hold

The summary lists §4.4 among the headline theorems. Without a formal statement, the acceptance test does not cover it, and whoever implements §4.4.3 or §4.4.4 has no pinned signature to work against. The module docstring of `Suggested.lean` (lines 41–45) gives two reasons. For §4.4.3, the n-connective maps of §4.1.2 are defined through `SSet.exInfty`, which neither library has. For §4.4.4, the augmented matching objects are missing, because the pinned `matchingMap` "is for simplicial objects without augmentation". Neither is an obstacle.

- **§4.4.4.** An augmented simplicial object over `X` is a simplicial object of `Over X`. The pinned `CategoryTheory.SimplicialObject.matchingMap` (Tau Ceti, `SimplicialObject/Matching.lean`) works in any category with the needed limits. In `Over X` its degree-1 matching object is `U₀ ×_X U₀`, and `(U _⦋0⦌).hom` is the degree-0 matching map to `M₀ = X`. The following elaborates against the pinned libraries, with no new definition:

```lean
theorem isWeakHomotopyEquivalence_diag_of_matching {X : SSet.{u}} (U : SimplicialObject (Over X))
    (h₀ : Fibration (U _⦋0⦌).hom ∧ Function.Surjective (mapπ₀ (U _⦋0⦌).hom))
    (h : ∀ n : ℕ, Fibration (U.matchingMap n).left ∧
      Function.Surjective (mapπ₀ (U.matchingMap n).left)) :
    IsWeakHomotopyEquivalence ((SimplicialObject.diag (Type u)).map
      (Functor.whiskerLeft U (Over.forgetCocone X).ι)) := by
  sorry
```

  Its target is the diagonal of the constant bisimplicial set at `X`, which is isomorphic to `X`.
- **§4.4.3.** `Ex^∞` is a short definition built only from pinned declarations:
  - the comparison of §2.1.3 is `sdExAdjunction.unit ≫ Functor.whiskerRight TauCeti.SSet.lastVertex ex`;
  - `exInfty` is the `colimit` of `Functor.ofSequence` of the comparison whiskered along the iterates of `ex`.

  Two predicates complete it:
  - n-connective Kan complexes: non-empty, with `π₀` and `π (m + 1)`, `m + 1 < n`, subsingletons;
  - n-connective maps as in §4.1.2: the fibers `SSet.fiber p y` of any factorization of `exInfty.map f` as an anodyne extension followed by a Kan fibration are n-connective. These fibers are Kan complexes by the pinned instance `SSet.fiber.kanComplex`.

  With these five definitions, about 20 lines, the statement `(∀ k ≤ n, IsWeakHomotopyEquivalence (f.app (op ⦋k⦌))) → IsConnectiveMap n ((SimplicialObject.diag (Type u)).map f)` elaborates.

The smallest change has three parts:
- state §4.4.4 as above (composed with the isomorphism to `X` if preferred);
- state §4.4.3 with these definitions, each with a real body;
- name both in the README's "Lean names" bullet, and drop the two bullets from the docstring.

The same definition of `exInfty` also removes the reason the docstring gives for omitting the second clause of §3.2.3.

## C01 — The supplier contracts place `SSet.kanComplex_of_group` in a file that does not exist at the pin

The "From Tau Ceti" list (line 789) names `SimplicialSet/KanComplex/SimplicialGroup.lean`. At the pinned Tau Ceti that path is a directory; the theorem is declared in `TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`. A reader who opens the named file finds nothing. Write `SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`. The previous review raised this and the line is unchanged.

## C02 — The *Needs:* line of §4.4.2 omits the accessibility that its route uses

§4.4.2's route rests on every bisimplicial set being Reedy cofibrant, through Part ReedyCategories §4.2.3. That section applies only to "a presheaf category with an accessible model structure whose cofibrations are the monomorphisms". The Kan–Quillen structure is accessible by §1.2.2 (combinatorial) together with Part ModelCategories §4.1.1 (combinatorial implies accessible), but the *Needs:* line of §4.4.2 (line 525) lists only §1.2.1 among this roadmap's sections. Add §1.2.2 and Part ModelCategories §4.1.1.

## N01 — Kerodon is cited by number only

Kerodon's statement numbers change as the text grows; its four-character tags do not (Def. 3.1.7.12 is tag 00UA, Cor. 3.6.4.3 is 03X7). The numbers cited match the current text, but a tag after each Kerodon locator, or a dated version in the References, would keep the locators valid.

## Previous findings

The previous review, of the same folder at `129ccff` (identical to this head), had no finding and one small correction:

- C01 (the file path of `SSet.kanComplex_of_group`): not repaired. Line 789 is unchanged; it is C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1.2 (Cisinski Lemma 3.1.3) | n = 0 | `∂Δ[0]⊗Δ[1] ∪ Δ[0]⊗{1} = {1} ⊆ Δ[1] = Λ[1,1]`, k = 1 > 0 | agrees with source: {1} ↔ 0 < k ≤ n |
| Conventions Check, `∂Δ[1] ⊆ Δ[1]` | horns n ≥ 2; `Λ[1,0]` | n ≥ 2: horn connected, holds all vertices, lift constant; `Λ[1,0]`: no lift | Check true |
| Conventions, weak homotopy equivalence | `∂Δ[1] ⟶ Δ[0]`, `Z = Δ[0] ⊔ Δ[0]` | π₀Fun(Δ[0],Z) has 2 elements, π₀Fun(∂Δ[1],Z) has 4 | not bijective; Check true; Kerodon Def. 3.1.7.12 matches |
| π₁ product convention | nerve of `SingleObj G`; Tau Ceti `mul_mk_eq_iff` | d₂=f, d₀=g, d₁=g*f, so [f]·[g]=[g*f]; Tau Ceti faces n,n+1,n+2 = q,pq,p | anti-isomorphism; README matches Tau Ceti, opposite to Kerodon Warning 3.2.2.14 |
| §1.2.1, `exists_modelCategoryKanQuillen` | explicit-instance `#check` | right-hand `fibrations` is Mathlib's scoped instance, `J.rlp` | Kan fibrations as stated; Cisinski Thm 3.1.8, Def. 3.1.9 match |
| §1.2.2 left properness (Lean) | `IsPushout f i j g` | `f ≫ j = i ≫ g`; g is the pushout of f along mono i | correct direction; `infer_instance` fails |
| §1.4.1–§1.4.3 (Cisinski 3.1.13, 3.1.14, 3.1.16) | Check `X_k = Δ[1]` | diagonal `Δ[1]`; wrong formula `[n] ↦ X_{n,0}` gives 2 points | hypotheses match source; Check true |
| §2.1 last vertex, ρ | `sd Δ[1]` = {0}<{01}>{1} | last vertex 0,1,1 gives `0→1←1`; 0,1,0 is monotone, not in image | Checks true; Cisinski 3.1.18–3.1.21 match |
| §2.2 `Ex^∞` (Cisinski 3.1.22–3.1.27; Kerodon 3.3.6.7, 3.3.6.9) | `∂Δ[2]` | non-degenerate edges 01, 12, 02, so loops degenerate; π₁ of Kan replacement ℤ | Check true |
| §2.3.1 right properness | v={0}⊆Δ[1], p={1}⊆Δ[1] | p fails `Λ[1,1]` lifting; pullback `∅ ⟶ Δ[0]` | Check true; Lean pulls v back along p, as Cisinski Cor. 3.1.28 |
| §2.3.2, `rlp_monomorphisms_eq`, `anodyneExtensions_eq` | pinned lemmas; `simp`, `exact?` | pin needs `[KanComplex Y]` target; simp no progress | not duplicates, not padding; Cisinski Thm 3.1.29 matches |
| §3.1 (Kerodon 3.2.3.8–9, 3.2.2.17–19, 3.2.5.5, 3.2.6.1) | action under two products | Kerodon left action a(δγ) = γ then δ, so right action for README product | §3.1.5 consistent |
| §3.2.3 Whitehead (Kerodon Thm 3.2.7.1, Cisinski 3.8.14) | point into two points | π_n iso at basepoint; π₀Fun counts 2 vs 4 | π₀ clause needed; Lean has it; `simp` fails |
| §3.3.2 (Kerodon Prop. 3.2.8.3) | Mathlib class definition | shape J filtered in `Type u`, colimits in arrow category | matches; `infer_instance` fails |
| §3.4.1 (Kerodon 3.4.2.16, 3.4.2.17) | `∂Δ[1]⊆Δ[1]`; `X=∅`, `S≠∅` | edge pullback `∂Δ[1]`; Z=∅: π₀Fun(∅,∅)=1, π₀Fun(Δ[0],∅)=0 | Check true; ∅ not weakly contractible |
| §3.5.1–§3.5.3 | `N(Δ↓K)_m`; `J(j,−)·K`; `{a}→{a,b}` | `⊔_{chains} K_{n_m}` colimit-preserving; replacement `N(j↓J)×K`; commas point, ∅ | routes valid; Check true |
| §4.1.2 (Kerodon Cor. 3.5.1.28) | `X = Z = pt` | f:pt→Y (n−1)-conn ⇔ Y n-conn ⇔ g n-conn | README clause = Kerodon (3) at n−1; true |
| §4.4.3 (HTT Lemma 6.5.3.10) | sharpness Check | diagonal `∂Δ[n+1]⊆Δ[n+1]`, fiber Sⁿ: n-, not (n+1)-connective | Check true; route via §4.1.2 valid |
| §4.4.4 (HTT 6.5.3.11, Rem. 6.5.4.7) | Čech nerve of trivial fibration | M₁ = U×_X U = U₁, higher matching maps isomorphisms | Check true; surjectivity route valid |
| §4.4 in Lean (R01) | elaboration against the pins | §4.4.4 via `SimplicialObject (Over X)`, no new definition; §4.4.3 with 5 definitions | both elaborate; docstring wrong |
| §4.4.2 Needs (C02) | Reedy §4.2.3 hypothesis | needs an accessible structure; Needs lists §1.2.1 only | §1.2.2 missing |
| §5.1 (Kerodon 3.5.7.1, 3.5.7.3–4, 3.5.7.9, 3.5.7.30) | N(S₃); Δ[0]⊔N(ℤ) | π₁=S₃, π≥2=0; one component trivial, other π₁=ℤ | Checks true |
| §5.2 (May §8, Goerss–Jardine §VI.2, not read) | `X(n)_q = X_q` for q ≤ n | tower constant in each degree, so limit X; lim¹ of eventually constant tower 0 | statements true |
| §5.3 | Γ(A[1]) vs N(SingleObj A); Map*(BG,BH) | Γ_q = A^q, d_j adds a_j+a_{j+1}; π₁ = ker(C_H(φ)→H) = 0 | §5.3.1, §5.3.7 true |
| §6.1.1 (Kerodon Cor. 3.6.4.3) | `∂Δ[1]→Δ[0]`, `Δ[1]→Δ[0]` | 2 components; homotopy equivalence | Checks true; Lean `simp` fails |
| supplier contract line 789 (C01) | pinned Tau Ceti tree | path is a directory; theorem in `SimplicialGroup/Basic.lean` | wrong path |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1.1 | CylinderModelStructures §1.1.4 | yes, this pull request | yes: `J × −` exact cylinder for presheaves | J = Δ[1] |
| §1.1.3 | CylinderModelStructures §1.2.3 | yes | yes: smallest right anodyne class | |
| §1.2.1 | CylinderModelStructures §2.2.1, §2.2.2 | yes | yes: model structure, fibrant objects, uniqueness | |
| §1.2.2 | CylinderModelStructures §2.2.2 | yes | yes: combinatorial, all cofibrant, left proper | |
| §1.2.2 | ModelCategories §3.3.1, §3.3.2, §4.1.1 | yes, main | yes: left proper; cofibrant ⇒ left proper; combinatorial | |
| §1.2.3 | CylinderModelStructures §2.2.3 | yes | yes: homotopy category of fibrant objects | |
| §1.3.1 | CylinderModelStructures §2.2.4 | yes | yes: left Quillen criterion | |
| §1.4.2 | ModelCategories §3.2.6, §3.3.5 | yes, main | yes: sequential colimits; gluing lemma | |
| §1.4.3 | CylinderModelStructures §1.1.4, §1.2.3, §1.4.1, §1.4.3, §2.2.1, §2.2.4 | yes | yes: Eilenberg–Zilber, cells, structure, left Quillen | |
| §2.1.1 | CylinderModelStructures §2.2.4, §3.2.3; ModelCategories §2.1.1 | yes | yes | |
| §2.2.3 | ModelCategories §3.2.6 | yes, main | yes | |
| §2.3.1 | ModelCategories §3.3.1, §3.3.4 | yes, main | yes: pullback along a fibration between fibrant objects | |
| §2.3.2 | CylinderModelStructures §2.1.3, §3.1.1, §3.2.2–§3.2.4, §3.3.2 | yes | yes: final maps, slices, deformation retracts | |
| §3.4.1 | ModelCategories §3.2.6, §3.3.5 | yes, main | yes | |
| §3.5.1 | CylinderModelStructures §1.4.4; ModelCategories §3.2.6, §3.3.5 | yes | yes: induction over presheaves | |
| §3.5.2 (statement) | StableHomotopyKTheory §2.31 | yes, main | yes: realized form, compared only | not a need |
| §3.5.3 | ModelCategories §3.1.4, §3.2.6, §3.3.5, §6.1.3, §6.2.2 | yes, main | yes: projective structure, homotopy colimit | |
| §4.3.1 | ModelCategories §3.2.2–§3.2.4 | yes, main | yes | |
| §4.4.1 | ReedyCategories §3.2.1, §4.1.5 | yes, this pull request | yes: latching objects, skeleta | |
| §4.4.2 | ReedyCategories §4.1.3, §4.1.5, §4.2.3 | yes | yes, under accessibility | C02 |
| §6.1.1 | ModelCategories §2.3.2 | yes, main | yes: same cofibrations and fibrant objects | |
| §6.1.1 | GeneralizedCohomology §G2.1 | yes, main | yes: `kanQuillen_modelCategory` | |
| Scope | StableHomotopyKTheory §2.26 | yes, main | yes: homotopy colimit by realization | |

- Downstream use: existence of the Kan–Quillen structure (§1.2.1 with §2.3.2, used by MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization), 5 clauses: model category → Mathlib `ModelCategory`; weak equivalences → Tau Ceti `SSet.IsWeakHomotopyEquivalence`; cofibrations → Mathlib `monomorphisms`; fibrations → Mathlib scoped `J.rlp`; construction → CylinderModelStructures §2.2.1 with §1.1.3.
- Downstream use: properness (§1.2.2, §2.3.1), 5 clauses: squares → Mathlib `IsPushout`, `IsPullback`; mono → Mathlib `Mono`; Kan fibration → Mathlib scoped `Fibration`; weak equivalence → Tau Ceti class; route → ModelCategories §3.3.2, §3.3.4 and §2.2.1–§2.2.3.
- Downstream use: §6.1.1, 3 clauses: `SSet.IsWeakHomotopyEquivalence` → Tau Ceti; realization weak equivalences → Tau Ceti `SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences`; route → ModelCategories §2.3.2, GeneralizedCohomology §G2.1, Tau Ceti `weakEquivalence_of_isWeakHomotopyEquivalence`.
- Source locators checked against the text: about 41 Kerodon locators (kerodon.net), 25 Cisinski (author's PDF), 4 HTT and 1 Higher Algebra (author's PDFs). All agree in number, hypotheses and statement.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): the 33 Tau Ceti names of the supplier contracts in their files (one wrong path, C01) and the Mathlib names. These include `SSet.fiber.kanComplex`, `matchingMap`, `IsHypercover`, `SSet.sdExAdjunction` and `MorphismProperty.IsStableUnderFilteredColimits`. None of the ten declarations is proved at the pin.
- Cross-roadmap citations resolved: ModelCategories (main, 14 ids; its changes since `129ccff` touch no cited statement), CylinderModelStructures (16), ReedyCategories (4), GeneralizedCohomology §G2.1, StableHomotopyKTheory §2.26 and §2.31.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. The only note, about the bare `import Mathlib`, is form and not raised.
- Elaboration: nine `sorry` warnings (lines 65, 74, 80, 86, 93, 100, 107, 116, 126) and nothing else. There is no `set_option` and no sorried data. The elaborated types of all ten declarations agree with their README statements, and none lost a binder.
- One-tactic probe on the nine theorems (`simp`, `infer_instance`, `exact?`): none closes, and `exact?` finds only the file's own declarations.
- Pull request text read against this head: nothing contradicted for this folder. It is added new, identical to the head last reviewed.

Overlap check: read InfinityCategoryFoundations, CartesianFibrations, LimitsAndKanExtensions (open), and ModelCategories, StableHomotopyKTheory, GeneralizedCohomology (main). The open roadmaps cite this roadmap's sections and own none of its objects. Shared objects:
- The Kan–Quillen model structure. GeneralizedCohomology §G2.1 on main owns it for the realization weak equivalences, §1.2.1 here for `SSet.IsWeakHomotopyEquivalence`, and §6.1.1 identifies the two. The open revision of GeneralizedCohomology adds §G2.12, properness for G2.1's structure.
- Quillen's Theorem A. StableHomotopyKTheory §2.31 owns the realized form; §3.5.2 here is the simplicial form.

Source independence: 12 passages compared with 3 sources, none shared beyond formulas and statements of about a dozen words. The passages are the Conventions definition, the proof routes of §2.3.2, §3.4.1 and §4.4.4, §1.4.3, §3.4.1, §4.1.2, §5.1.3, the π₁ convention, and two `Suggested.lean` docstrings. The largest share is Kerodon, about 33 of about 75 locators in the body. Contents compared with Kerodon Ch. 3 and Cisinski §3.1: independent. The order of §1.1–§2.3 is forced by the *Needs:* lines of §2.1.1, §2.1.3 and §2.3.1. Layers 3–6 combine Kerodon §§3.2–3.6 with Quillen, HTT and May, and do not follow Kerodon's order.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967), by Cisinski's combinatorial route (2019, §3.1) through Kan's `Ex^∞`. §3.5.2 is Quillen's Theorem A (1973), from higher algebraic K-theory. §4.4.3–§4.4.4 are the space-level cases of Lurie, HTT (2009) Lemmas 6.5.3.10–6.5.3.11, used in HA Lemma 1.3.3.10. This rests on the README's References and the texts read.

## Not verifiable

- May, §8 and §23 (§5.1.2, §5.2.1, §5.3.3, §5.3.4, §5.3.6, §5.3.7): no legal copy. The sources service failed (arXiv search rate-limited) and the publisher is paywalled.
- Goerss–Jardine, §VI.2 (§5.1.2, §5.2.1, §5.2.2): the DOI belongs to a paywalled publisher.
- Hirschhorn, §18.9 (§3.5.1, §3.5.3): no legal copy found.
- Bousfield–Kan, XII.5.2 (§3.5.3) and Quillen, Theorem A (§3.5.2): Lecture Notes volumes behind a paywall.

## Source issues

- **Misprint** in Kerodon at Warning 3.2.2.14 (tag 00VX): the parenthetical on higher homotopy groups reads "his issue"; it should be "this issue"; affects nothing.
- **Misprint** in Kerodon at Example 3.2.2.18 (tag 04GF): the last sentence begins with a stray "Applying" before "For each n > 0"; it should start at "For each n > 0"; affects nothing.

## For the human reviewers

- **Scope.** GeneralizedCohomology §G2.1 (main) and §1.2.1 here each construct the Kan–Quillen model structure, by realization and combinatorially; §6.1.1 identifies them. Pull request #5314 adds GeneralizedCohomology §G2.12, properness, which §1.2.2 and §2.3.1 state here.
- **Licence.** Cisinski was read from the author's page, whose cover sheet allows personal use only. Kerodon was read from kerodon.net, the author's site. Nothing from either is reproduced.
