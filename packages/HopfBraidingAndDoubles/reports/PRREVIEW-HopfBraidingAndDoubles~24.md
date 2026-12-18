# Review of HopfBraidingAndDoubles (pull request #6892 at d1fb8d1)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 137 changed lines since `65685a0`. The new Layer 4 (§§4.1–4.2), its scope and supplier paragraphs, the reference entry and the two added Lean declarations were read in full, every formula and example recomputed, and every library name opened at the pin; the mathematics stated is correct. One finding: the tensor structure on the category of finite-dimensional Lie modules, which §4.1 now owns, is already planned by RepresentationTheory/LieHighestWeight Layer 6 for its representation ring, and neither text names the other. There are six small corrections and one format note, none blocking; one question is left for the human reviewers.

## R01 (P2) — The monoidal structure on the finite-dimensional Lie-module category has two owners: §4.1 here and RepresentationTheory/LieHighestWeight Layer 6

Two implementers would each put a `MonoidalCategory` (and a symmetry) on `TauCeti.FGLieModuleCat k L`, and the second instance collides with the first. §4.1 says "Supply k-linearity and monoidal coherence on the native Lie-category carriers" (line 245), and the scope paragraph adds that Layer 4 "owns the elementary native Lie-category/enveloping-module comparison" (lines 341–342). On `main`, RepresentationTheory/LieHighestWeight Layer 6, in "The representation ring and the character algebra", takes the category of finite-dimensional native Lie modules and says "Apply native `TauCeti.SplitK0` and its monoidal ring structure to this category, with the tensor product over K … and the one-dimensional trivial module as unit"; its supplier contracts say the ring exists "for an essentially small braided monoidal preadditive category" and that "Layer 6 supplies the Lie-module specialization". The pinned Tau Ceti has no monoidal or braided instance on `LieModuleCat` or `FGLieModuleCat` (the four files of `TauCeti/Algebra/Category/LieModuleCat/` contain none), so both roadmaps plan the same instances: the same tensor over the field, the same unit, the same flip. The new scope paragraph hands LieHighestWeight only the "highest-weight/complete-reducibility theorems" and does not mention this.

The smallest change is a sentence in §4.1 and in Scope and ownership that fixes one owner. Either the structure is §4.1's, stated for every Lie algebra over every field, and the text says that the tensor, unit and symmetry LieHighestWeight Layer 6 uses for its representation ring are these, restricted to its hypotheses; or the braided monoidal structure on the native Lie-module categories is added to LieHighestWeight as a new unit at the end of its Layer 6, in that generality, and §4.1 cites it and keeps only the comparison with enveloping modules. Note for the choice: this roadmap consumes QuantumGroups §8.5, and QuantumGroups §8.7 consumes LieHighestWeight Layer 0, so if LieHighestWeight Layer 6 is to use §4.1 the two roadmaps cite each other (in different layers).

## C01 — For abelian `L` the category `ModuleCat (UniversalEnvelopingAlgebra k L)` already carries Mathlib's tensor product over `U(L)`, which is not the tensor of §4.1

§4.1 names `ModuleCat (UniversalEnvelopingAlgebra k L)` as the target of the equivalence and then asks for "the strong monoidal equivalences" without naming the carrier of the monoidal structure. The pinned Tau Ceti makes `U(L)` a `CommRing` when `L` is abelian (`TauCeti.UniversalEnvelopingAlgebra.instCommRing`), and then `MonoidalCategory (ModuleCat (UniversalEnvelopingAlgebra k L))` is found by instance search (I elaborated it): it is the tensor over `U(L)`. In the section's own example `L=kx`, with `x` acting on `k` by 1 and by 2, that tensor is `k[t]/(t−1,t−2)=0`, while the Lie tensor is `k` with `x` acting by 3. The intended carrier is `TauCeti.HopfModuleCat k (UniversalEnvelopingAlgebra k L)`, whose monoidal instance is the one through the coproduct (`TauCeti/Algebra/Category/HopfModuleCat/Monoidal.lean`); naming it for the monoidal statement, as QuantumGroups §8.5 does for the finite category, removes the trap.

## C02 — The last Check of §4.2 ties fullness of restriction to injectivity of `f`; the condition that matters is surjectivity

"For noninjective `f`, restriction is not assumed full" (line 310). Restriction along a surjective `f` is full whatever its kernel: along `kx→0` it sends a vector space to itself with `N=0`, and every linear map is an intertwiner. It fails to be full for the injective map `0→kx`: on `k²` with the nilpotent Jordan block the intertwiners are the 2-dimensional commutant, the linear maps all of `M₂(k)`. A Check that tests something: restriction along `0→kx` (the forgetful functor) is faithful and not full, by this example; along a surjection it is full.

## C03 — The two Lean declarations added are aliases that hold by `rfl`, and the equivalence Layer 4 is for is statable at the pins but not stated

`LieRep` and `FiniteLieRep` are `abbrev`s of `TauCeti.LieModuleCat.{u} k L` and `TauCeti.FGLieModuleCat.{u} k L`; no statement uses them, so they ask an implementer for nothing, and the module docstring does not mention Layer 4. The statement they stand for elaborates against the pinned libraries with the file's imports plus `TauCeti.Algebra.Category.HopfModuleCat.Monoidal` (tried, `sorry` the only warning):

    theorem exists_equiv_lieRep_hopfModuleCat (k L : Type u) [Field k] [LieRing L] [LieAlgebra k L] :
        ∃ e : LieRep k L ≌ TauCeti.HopfModuleCat k (UniversalEnvelopingAlgebra k L),
          ∀ M : LieRep k L, Nonempty ((e.functor.obj M : Type u) ≃ₗ[k] M) := by
      sorry

and so does `Nonempty (FiniteLieRep k L ≌ TauCeti.FiniteHopfModuleCat k (UniversalEnvelopingAlgebra k L))`. Either state the comparison (in a form that pins the action through `ι`, as the README asks), or drop the aliases and say in the module docstring that Layer 4's equivalences are constructions not stated here.

## C04 — The comparison with rational `G_a` representations in §4.2 has no owner on `main`

§4.2 says "compare with rational `G_a` representations only after restricting to nilpotent `N`", and its *Needs:* line calls this "an independent consistency check". No roadmap on `main` states that rational representations of `G_a` in characteristic zero are the (locally) nilpotent endomorphisms; TannakianCategories on `main`, to which the scope paragraph assigns rational representations, has no such section. A reader cannot tell whether the comparison is a target. Either say it is a remark and not a target of this roadmap, or state it here with its hypotheses (characteristic zero, comodules over `k[t]`, `N` locally nilpotent, action `exp(tN)`). The fact used, that `N=id` does not integrate because `exp(t)` is not a polynomial, is correct.

## C05 — The supplier paragraph places the polynomial comparison in the wrong file, and a Check asks to prove what the pin has

"`Functoriality.lean` and `Abelian.lean` supply the enveloping-map and commuting-generator polynomial comparisons" (lines 401–402): `Abelian.lean` gives commutativity of `U(L)` and `symmetricAlgebraEquiv`; the isomorphism with `k[t]` for a one-element basis is `TauCeti.UniversalEnvelopingAlgebra.polynomialEquiv` in `TauCeti/Algebra/Lie/UniversalEnveloping/Polynomial.lean`. The Check of §4.1 "Prove `U(L)≅k[t]`" should name that declaration instead. The same paragraph could name what §4.1 relies on for the dual and the symmetry: `UniversalEnvelopingAlgebra.antipode_antipode` and `antipode_bijective` (`Antipode.lean`), and the cocommutativity instance in `Bialgebra.lean`.

## C06 — The description does not say how this change is ordered against the author's other open revision of the same README

The open pull request "Specify finite-group double modular data and rank-bounded finiteness" changes `TauCetiRoadmap/HopfBraidingAndDoubles/README.md` too, and the two heads conflict there. The description should say which is rebased on the other.

## N01 — Locators and labels

The equivalence of tensor categories between `U(𝔤)`-modules and Lie representations is [EGNO] Example 5.5.1, and rigidity of the finite-dimensional category with the dual action `−ρ(a)*` is [EGNO] Example 2.10.13; §4.1 and the References cite only Example 2.3.5 and Humphreys §17 (given without edition or publisher). The two "Checks:" lines of Layer 4 are plain text where the house form is `**Checks.**`.

## Previous findings

The previous report read another pull request's head of this folder (the finite-group double sections). Its R01, C01, C02, N01 and N02 concern text that this head does not contain: not applicable here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.1 equivalence of `LieModuleCat k L` with `U(L)`-modules, finite restriction | carriers and dictionaries at the pin; scratch statement | `asModule`, `lieModuleHomEquiv`, `lieModuleEquivEquivLinearEquiv`, `lieSubmoduleOrderIsoAsModule` exist; both equivalence statements elaborate | holds; statable | C03 |
| 4.1 tensor, unit, Hopf formulas | `L=kx`: (k,1)⊗(k,2); Jordan J⊗J | Lie tensor: x acts by 3; `(J⊗1+1⊗J)² = 2J⊗J`, cube 0; pin: `comul_ι`, `counit_ι`, `antipode_ι` | holds | none |
| 4.1 carrier of the monoidal equivalence | abelian `L=kx`, modules (k,1), (k,2) | `ModuleCat` tensor over `k[t]`: 0; Hopf tensor: k with x ↦ 3; instance found by search | wrong instance available | C01 |
| 4.1 duals, involutive antipode | N=λ on k; evaluation | dual −λ; `x·(φ⊗v) = −λφ⊗v + φ⊗λv ↦ 0`; `antipode_antipode`, `antipode_bijective` at pin | holds | C05 |
| 4.1 rigid, simple unit, not finite/fusion | L=0; L=kx over ℚ | L=0: `Vec_fd`, fusion, consistent with "this alone does not"; L=kx: Hom((ℚ,λ),(ℚ,μ))=0 for λ≠μ, infinitely many simples | holds | none |
| 4.1 Check: Jordan block nonsplit | J on k² | invariant lines: only `ker J`; no invariant complement; quotient trivial | holds | none |
| 4.1 monoidal structure on `FGLieModuleCat` | owners | here §4.1; LieHighestWeight Layer 6 representation ring; pin has neither instance | two owners | R01 |
| 4.2 restriction along `f`, monoidal, exact, faithful | `x↦cx`, c=0, f=id | `N↦cN`; `c(N⊗1+1⊗M) = cN⊗1+1⊗cM`; `−(cN)ᵀ = c(−Nᵀ)`; c=0 trivial; pin `map_ι`, `map_id`, `map_comp`, `map_representation_of_map_lie` | holds | none |
| 4.2 Check on fullness | `kx→0`; `0→kx` with J | surjective, noninjective: full; injective, nonsurjective: commutant dim 2 against 4 | Check names the wrong condition | C02 |
| 4.2 `G_a` boundary | N=id, N=J, characteristic 0 | `exp(tJ)=1+tJ` polynomial; `exp(t·id)=Σtⁿ/n!` not polynomial | fact holds; comparison unowned | C04 |
| `LieRep`, `FiniteLieRep` | `rfl` against the library carriers | both close by `rfl`; types `Type (u+1)`, binders `[Field k] [LieRing L] [LieAlgebra k L]` kept | aliases | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | HopfologicalAlgebra §2.1 | yes, on main | yes | all-module tensor, unit and coherence "need only a bialgebra", so `U(L)` is covered although that roadmap's core assumes finite dimension; pin instance `TauCeti.HopfModuleCat.instMonoidalCategory` is for any bialgebra |
| 4.1 | QuantumGroups §8.5 | yes, on main | yes | `FiniteHopfModuleCat k H` for any Hopf algebra, finiteness over `k`; rigid structure given bijective antipode |
| 4.2 | (none outside the roadmap; §4.1) | — | — | — |

- Source locators checked against the text: [EGNO] Example 2.3.5, printed p. 27 (EGNO lines 1742–1750): supports the all and finite-dimensional monoidal categories, the tensor formula and the unit; also read Example 2.10.13 (EGNO lines 2567–2572) and Example 5.5.1, printed p. 99 (EGNO lines 5175–5179). The seeded sample of Layers 0–3 lies in untouched text the change does not affect; 4.1 and 4.2 are the rows above.
- Library declarations opened at the pin: `TauCeti.LieModuleCat`, `TauCeti.FGLieModuleCat` (`Algebra/Category/LieModuleCat/Basic.lean`); `asModule`, `isScalarTower_asModule`, `asLieRingModule`, `asLieModule`, `lieModuleHomEquiv`, `lieModuleEquivEquivLinearEquiv`, `lieSubmoduleOrderIsoAsModule`, `isSimpleModule_lieSubmoduleOrderIso_iff` (`Module.lean`); `instHopfAlgebra`; `tensorAction_eq_representation`; `representation_dual`; `map`, `map_ι`, `map_id`, `map_comp`; `instCommRing`, `symmetricAlgebraEquiv`; `polynomialEquiv`; `instIsCocomm`; `antipode_antipode`, `antipode_bijective`; `TauCeti.HopfModuleCat`, `TauCeti.FiniteHopfModuleCat` and their monoidal instances.
- Cross-roadmap citations resolved: two on *Needs:* lines (table above); the scope paragraph's RepresentationTheory/AdoIwasawa, RepresentationTheory/LieHighestWeight and TannakianCategories are on main.
- Record against the merge base: no layer or item removed, retitled or renumbered; Layer 4 added with a new id; the one deleted line is a rewrapped sentence of the summary; nothing changed outside the folder.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else. `#check` of the two new declarations and the two theorems: signatures as written, no binder lost.
- The pull request's text against the head: nine old numbered sections kept (0.1, 0.2, 1.1–1.3, 2.1, 2.2, 3.1, 3.2), two aliases added, no supplier added on a *Needs:* line beyond those on main; consistent except C06.
- Downstream use: the equivalence of §4.1, 4 clauses: Lie-module category → `TauCeti.LieModuleCat` (pin); enveloping modules → `TauCeti.HopfModuleCat k (U k L)` (pin; C01); identity on vectors and action through `ι` → §4.1 with `asModule`; monoidal structure on the Lie side → §4.1 and LieHighestWeight Layer 6 (R01).

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction, RepresentationTheory/LieHighestWeight, TannakianCategories and the open BGGCategoryO; the monoidal structure on finite-dimensional Lie modules is shared with LieHighestWeight Layer 6 (R01); BGGCategoryO uses `TauCeti.LieModuleCat` and plans an abelian structure on category O only; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source ([EGNO] Examples 2.3.5, 2.10.13, 5.5.1), none shared beyond the formulas the mathematics forces; Humphreys §17 could not be read; largest share [EGNO]; Layer 4 draws on EGNO §§2.3, 2.10 and 5.5 after Layers 1–3 on its Chapters 7–8: independent.

Research link: Layer 4 is the cocommutative case `U(𝔤)` of the Hopf-algebra representation categories of Etingof–Gelaki–Nikshych–Ostrik (2015), Examples 2.3.5 and 5.5.1, the classical limit of the quantum-group categories the roadmap's consumers treat; rests on [EGNO] as read.

Scope: mainstream mathematics — the added Layer 4 is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), Examples 2.3.5, 2.10.13, 5.5.1, read in the authors' final version, title page verified; no manuscript of the pull request's author is cited; the carriers exist at the pin.

## Not verifiable

- J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §17: no legal copy read; the statements it is cited for were checked against [EGNO] Example 5.5.1 and the pinned declarations instead.
- The finite-field computations the description reports (component counts over F₅) are not in the head and were not reproduced.

## Source issues

- none

## For the human reviewers

- Layer 4 is consumed by no other layer of this roadmap and concerns Lie-module categories, which LieHighestWeight Layer 6 also uses (R01); which of the two roadmaps should hold the tensor structure on Lie-module categories is yours to decide.
