# Review of BoundedTensorHomotopyCategories (pull request #6828 at f617d64)
**Verdict:** needs changes

**Summary.** Needs changes: one finding (P2), carried from the previous review. The folder still has no `Suggested.lean`, and §1.2 now says that two named statements are in that file; both the splitting theorem and the Hom-vanishing detection elaborate against the pinned libraries. The other three earlier findings are repaired, the new §1.4 (tensor product on `Dᵇ(C)` for a biexact tensor) is correct as stated, and every library name the changed text cites exists at the pins. There are three small corrections and two format notes, none blocking; nothing new is left for a human to decide.

## R01 (P2) — The folder has no `Suggested.lean`, yet §1.2 says the acceptance forms `split` and `homVanishing_nonpositive` are in it; both are statable at the pins.

The roadmap has no acceptance test, and a reader who follows the sentence "The suggested acceptance forms are `split` and `homVanishing_nonpositive` in `Suggested.lean`" (§1.2, line 45) finds no file: the folder holds `README.md` and `metadata.toml` only. The same sentence makes the second statement wait "after finite coproducts on the bounded carrier have been supplied"; they are supplied already: `HasFiniteBiproducts (TauCeti.HomotopyCategory.Bounded C)` is found by instance search at the pin (C01).

Nothing in the libraries stands in the way. After `lake build` of the three Tau Ceti modules concerned, the following elaborates with `sorry` as the only warning:

```lean
import TauCeti.Algebra.Homology.HomotopyCategory.Bounded.Functor
import Mathlib.Algebra.Homology.HomotopyCategory.HomologicalFunctor
open CategoryTheory Limits
universe v u
theorem split (C : Type u) [Category.{v} C] [Abelian C]
    (hC : ∀ S : ShortComplex C, S.ShortExact → Nonempty S.Splitting)
    (K : TauCeti.HomotopyCategory.Bounded C) :
    ∃ (s : Finset ℤ) (A : ℤ → C), ∀ (c : Cofan fun i : s =>
      (TauCeti.HomotopyCategory.Bounded.singleFunctor C i).obj (A i)),
      IsColimit c → Nonempty (K ≅ c.pt) := sorry
theorem homVanishing_nonpositive (C : Type u) [Category.{v} C] [Abelian C]
    (hC : ∀ S : ShortComplex C, S.ShortExact → Nonempty S.Splitting)
    (K : TauCeti.HomotopyCategory.Bounded C) :
    (∀ (A : C) (n : ℤ), n < 0 → ∀ f : K ⟶
        (TauCeti.HomotopyCategory.Bounded.singleFunctor C (-n)).obj A, f = 0) ↔
      ∀ i : ℤ, 0 < i → IsZero ((HomotopyCategory.homologyFunctor C (.up ℤ) i).obj K.obj) := sorry
```

The smallest change: add `TauCetiRoadmap/BoundedTensorHomotopyCategories/Suggested.lean` with these two statements (or better forms of them), under `namespace TauCetiRoadmap.BoundedTensorHomotopyCategories`, with a module docstring that names the rigid symmetric tensor structure of §1.1 and the monoidal structure of §1.4 as data and so not stated as theorems; and shorten the sentence of line 45 to what the file then holds.

## C01 — Three of the "remaining targets" of Layer 0 are instances at the pins, so they ask an implementer for nothing.

§0.1 lists "finite biproducts on this strict carrier" and, as a comparison target, that the inclusion into the replete closure is an equivalence; §0.2 lists "the octahedral `IsTriangulated` instance on the bounded carrier". With `[Preadditive C] [HasZeroObject C] [HasBinaryBiproducts C]`, instance search finds `HasFiniteBiproducts (TauCeti.HomotopyCategory.Bounded C)` (through `Pretriangulated.instHasFiniteBiproducts`) and `IsTriangulated (TauCeti.HomotopyCategory.Bounded C)` (through `ObjectProperty.instIsTriangulatedFullSubcategory`); the equivalence with the replete closure is Mathlib's instance `(ιOfLE P.le_isoClosure).IsEquivalence` in `Mathlib/CategoryTheory/ObjectProperty/Equivalence.lean`. The previous review listed the first two among what it had not found; the probe of this round, with the right imports, settles them. Move the three to the reuse lists of §§0.1–0.2 and of "From Tau Ceti" and "From Mathlib". Full faithfulness of `Bounded.singleFunctor`, the lift of natural transformations and the general degreewise-split triangle were not found and stay targets.

## C02 — The opening summary still says the roadmap "constructs the bounded homotopy category … with its tensor product, shifts, cones and triangulated structure", and does not mention §1.4.

After this change Layer 0 and most of §1.1 reuse the library, and the new work is the finite-support tensor, the restriction to the bounded carrier, rigidity, splitting, detection and the tensor product on `Dᵇ(C)`. A sentence such as "This roadmap equips Tau Ceti's bounded homotopy category of an additive monoidal category with its tensor, braided and rigid structures, and descends the tensor product to the bounded derived category of an abelian category with biexact tensor" would describe the head.

## C03 — The description says "Bounded and quantum scoped checks have zero findings" and that the Lean candidate waits "until exact TauCeti artifacts permit actual type checking"; neither holds at this head.

The folder lacks its `Suggested.lean` (R01), which is an open finding. The Tau Ceti modules needed build from the pin with `lake build TauCeti.Algebra.Homology.HomotopyCategory.Bounded.Functor` (and `…DerivedCategory.Bounded.Localization`), after which the statements of R01 elaborate. Say instead that this folder's Lean file is added in this pull request, or that it is still absent.

## N01 — §1.4 has no source line.

It is the one section without a locator; a reference for the tensor product on the bounded derived category of an abelian category with biexact tensor would complete it.

## N02 — "Split" is used in §1.2 without a definition.

"sends every bounded complex to a split one" (line 45): say once that split means isomorphic in `Kᵇ` to a finite direct sum of single-degree objects, the sense of Comes–Ostrik §4.1.

## Previous findings

- R01 — repaired: "Use the existing strict carrier `TauCeti.HomotopyCategory.Bounded C` … A replete closure is a separate comparison target, not a replacement carrier." Three residual targets are instances (C01).
- R02 — repaired: "Reuse Mathlib `HomologicalComplex.monoidalCategory` … New bounded targets are: establish `HasTensor K L` from finite biproducts alone …"; the Mathlib contract now says "The total tensor and its signs already exist."
- R03 — repaired: "Apply the existing `TauCeti.not_isZero_tensorObj` … do not restate it as a new theorem."
- R04 — not repaired: the folder has no `Suggested.lean`; §1.2 now reads "The suggested acceptance forms are `split` and `homVanishing_nonpositive` in `Suggested.lean`". Raised again as R01.
- The seven earlier small corrections (Ostrik §2.4; a source line per section; `Y` in degree zero; the hypotheses for the simple unit; the functor through a semisimple category; the summary's suppliers; the title) are all applied.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, strict carrier | unbounded contractible complex | `HomotopyCategory.bounded` is `(CochainComplex.bounded C).strictMap quotient`: not in it; in its `isoClosure` | as the Check of 0.1 says | none |
| 0.1 remaining targets | instance search on `Bounded C` | `HasFiniteBiproducts`: found; `singleFunctor C 0` `Full`/`Faithful`: not found; `isoClosure` equivalence: Mathlib instance | two already exist | C01 |
| 0.2 remaining targets | `IsTriangulated (Bounded C)` | found, `ObjectProperty.instIsTriangulatedFullSubcategory` | already exists | C01 |
| 1.1 reuse list | each cited name | `HomologicalComplex.monoidalCategory`, `HasTensor`, `mapBifunctorMapHomotopy₁/₂`, `map₂HomotopyCategory(LeftUnitor, Associator)`, `koszulBraidedCategory`, `koszulSymmetricCategory`, hexagons: all present | true | none |
| 1.2 functor through a semisimple category | `F = G∘H`, `H` into semisimple `S` | `Kᵇ(S)` all split; additive `G` keeps `⊕Aᵢ[nᵢ]` | true | N02 |
| 1.2 Hom-vanishing in Lean | split `K = ⊕Hⁱ[−i]`, `A` in degree `−n` | `Hom(K, A[n]) = Hom(H⁻ⁿ(K), A)`; zero for all `A`, `n<0` ⇔ `Hⁱ = 0`, `i>0`; scratch statement elaborates | statable | R01 |
| 1.2 splitting in Lean | scratch statement | elaborates, `sorry` only warning | statable | R01 |
| 1.3 nonvanishing citation | `#check @TauCeti.not_isZero_tensorObj` | `[Preadditive] [HasKernels] [MonoidalPreadditive] [RightRigidCategory] [Simple 𝟙]`, `¬IsZero X → ¬IsZero Y → ¬IsZero (X ⊗ Y)` | as the README says | none |
| 1.3 cohomology formula | `K = 𝟙[0]`, `Y` in degree 0 vs degree 1 | degree 0: `Hⁱ(K⊗Y) = Hⁱ(K)⊗Y`; the degree-1 counterexample is now excluded | true | none |
| 1.4 tensor preserves quasi-isomorphisms | `K = X[0]`; `K` of length 2; `C` semisimple | `X⊗−` exact ⇒ acyclic to acyclic; length induction through the cone of the stupid truncation; cone of `K⊗f` is `K⊗cone(f)` | true for bounded `K` | none |
| 1.4 carriers | `#check` | `Qh : TauCeti.HomotopyCategory.Bounded C ⥤ DerivedCategory.Bounded C`; `DerivedCategory.Bounded` is Mathlib's (`DerivedCategory/TStructure.lean`); `Qh` a localization at `Bounded.quasiIso` | as stated | none |
| 1.4 "not an existing instance" | grep `MonoidalCategory (DerivedCategory`, `…Bounded` at both pins | none; Tau Ceti's K-flat tensor (`Monoidal/KFlat/`) is a functor per K-flat complex and assumes `HasTensor` for all complexes | true | none |

The rows of the previous review for untouched statements (shift convention, signs of the differential and of the braiding, detection in degrees ≥ 0) stand as in the previous review, of `8a1a990`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary (changed paragraph) | DeligneInterpolationCategories | yes, an open new roadmap | named as a source of examples, not a supplier | no edge |
| Exact supplier contracts (unchanged) | EtaleDualityAndPerverseSheaves §2.1 | yes, on main ("2.1 The abstract heart and its cohomology") | yes | for consumers only, as the README says |

- Source locators checked against the text: 5 (Comes–Ostrik §4.1, Proposition 4.1 and its proof, Corollary 4.3(b), Proposition 4.4, and its citation of Ostrik's Proposition 2.7 in §4.3.3; ComesOstrik13 lines 647–661, 665–669, 682–690, 699–711, 738–741). EGNO and Deligne–Milne were read in the previous round, not again.
- Library declarations opened at the pins: 24 (Tau Ceti `HomotopyCategory/Bounded/{Basic,Functor,MappingCone,Double,Generation}.lean`, `HomotopyCategory/Bifunctor.lean`, `Monoidal/Braiding.lean`, `Monoidal/KFlat/DerivedTensor.lean`, `CategoryTheory/Monoidal/Rigid/Simple.lean`, `DerivedCategory/Bounded/Localization.lean`; Mathlib `Algebra/Homology/Monoidal.lean`, `BifunctorHomotopy.lean`, `DerivedCategory/TStructure.lean`, `CategoryTheory/ObjectProperty/Equivalence.lean`, `CategoryTheory/Localization/Monoidal/`).
- Cross-roadmap citations resolved: 2 (table above). Consumers in this pull request: QuantumGroupsAtRootsOfUnity §§10.8–10.9 cite §§0.1–0.2 and 1.1–1.4 here; DeligneAbelianEnvelopesAndTensorIdeals §§3.1–3.4 cite §§0.1–0.2 and 1.1–1.3. All cited ids exist at this head.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed, the folder lacks `Suggested.lean`; it is real (R01). There is no module for the targeted build. Changes outside the three folders of the pull request: none.
- Elaboration: two scratch probes with `lake env lean` after `lake build` of three Tau Ceti modules; results in the table.
- Overlap check: read RealizationAndSimpleMindedCollections, OcneanuRigidity, UniversalAbelianTensorFactorizations (by search); shared object: the tensor product on `DerivedCategory.Bounded A` for biexact `A`. This roadmap's §1.4 owns the triangulated-level structure; RealizationAndSimpleMindedCollections §6.5 owns the ∞-categorical enhancement and compares its homotopy category with the tensor product of complexes, so there is one owner for each. `Kᵇ(C)` itself: owner the pinned Tau Ceti.

Source independence: changed passages only; 6 passages compared with 1 source (Comes–Ostrik §§4.1–4.3), none shared; largest share Comes–Ostrik, 6 of 9 locators; no layer added, removed or reordered, so the arrangement was not compared again. Kashiwara–Schapira could not be read.

Research link: The roadmap supplies the homological input of Comes–Ostrik (2014; arXiv:1304.3491), who build Deligne's abelian envelope of Rep(S_d) as the heart of a t-structure on Kᵇ(Rep(S_d)), and of Ostrik (arXiv:math/0509530), who extends functors from tilting modules through Kᵇ; rests on the README's references and both texts as read.

Scope: mainstream mathematics — Comes–Ostrik, Algebra & Number Theory 8 (2014) 473–496 (journal reference and DOI on the arXiv record) states the bounded tensor homotopy category, splitting and detection; Kashiwara–Schapira, Springer Grundlehren (as its bibliography gives it). No cited author is the pull request's author. The lowest rung is the pinned Tau Ceti's `Kᵇ(C)`.

## Not verifiable

- Kashiwara–Schapira, *Categories and Sheaves*, §11: paywalled; the locator is a whole chapter and was not checked.
- The journal of Ostrik's paper (arXiv:math/0509530): its arXiv record lists no journal reference; it carries no headline target here.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kashiwara–Schapira, *Categories and Sheaves* (cited as "§11" in the references) is paywalled; wording and arrangement were not compared with it. The source with the largest share, Comes–Ostrik, was read.
