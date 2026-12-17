# Review of BoundedTensorHomotopyCategories (pull request #6828 at 8a1a990)

**Verdict:** needs changes

**Summary.** Needs changes: four findings, all P2. Layer 0, the tensor product and braiding of §1.1, and the nonvanishing of tensor products in §1.3 are planned as new work although the pinned Tau Ceti and Mathlib already contain them (Layer 0 with a different carrier from the one the library and other roadmaps use), and the folder has no `Suggested.lean` although the splitting theorem of §1.2 is statable at the pins. The mathematics that was computed (signs, shift convention, Hom-vanishing detection, the nonvanishing argument) is correct. There are seven small corrections and no format notes; nothing is left for a human to decide beyond the routine note below.

## R01 (P2) — Layer 0 plans the bounded homotopy category as new work, with a replete carrier, although the pinned Tau Ceti already has `Kᵇ(C)` with a strict carrier.

An implementer following §§0.1–0.2 would build a second bounded homotopy category beside the library's, and the two are different types: the README takes "the replete full subcategory of objects admitting bounded representatives" (Conventions, line 11), whereas the library's property remembers the representative strictly. The Check of §0.1 (line 21) exhibits the difference: an unbounded contractible complex is an object of the README's category and not of the library's. Roadmaps that already use the object (RealizationAndSimpleMindedCollections, GrothendieckEulerForms) use the library's.

At the pin, `TauCeti/Algebra/Homology/HomotopyCategory/Bounded/` has: `CochainComplex.bounded`, `TauCeti.HomotopyCategory.bounded` and `TauCeti.HomotopyCategory.Bounded` (`Basic.lean`), with `Bounded.quotient` full, essentially surjective and a localization at the homotopy equivalences, closure under shifts and triangles, the pretriangulated structure, `Bounded.singleFunctors`, and the cone bounds `CochainComplex.bounded_mappingCone`, `CochainComplex.isStrictlyLE_mappingCone`; `CategoryTheory.Functor.mapHomotopyCategoryBounded` with its additive, shift-commuting and triangulated instances, `mapHomotopyCategoryBoundedCompIso`, `mapHomotopyCategoryBoundedSingleFunctorIso` and `CategoryTheory.Equivalence.mapHomotopyCategoryBounded` (`Functor.lean`); `Bounded.mem_distTriang_iff` (`MappingCone.lean`); the degreewise split triangle `Bounded.double_distinguished` and `Bounded.exists_distTriang_top` (`Double.lean`, `Generation.lean`). These are the first, second, fourth (composition, equivalences, single-degree inclusions) sentences of §0.1 and all of §0.2 except possibly the octahedral instance.

The smallest change: take `TauCeti.HomotopyCategory.Bounded` as the carrier in Conventions, list the declarations above under a `### From Tau Ceti` contract, and keep as targets only what the library lacks. I did not find: the lift of natural transformations, full faithfulness of the single-degree functor into `Kᵇ(C)`, finite biproducts in `Kᵇ(C)`, the general degreewise-split triangle in `Kᵇ(C)`, and (an instance search for `IsTriangulated (TauCeti.HomotopyCategory.Bounded C)` failed in my probe, possibly for want of an import) the octahedral axiom. If the replete closure is wanted, state it as a target: its equivalence with the library's category.

## R02 (P2) — §1.1 plans the total tensor product, its associator and unitors, and the signed braiding as targets, and the Mathlib contract says tensor totalization is a target here; Mathlib and Tau Ceti have them at the pin.

The sentences "Define (K⊗L)ⁿ=⊕… prove d²=0", "Tensor chain maps and homotopies and descend", "Construct associator and unitors and prove coherence" and "use (−1)ⁱʲ times its braiding and prove the hexagons; if symmetric, prove symmetry" (line 37) ask for what exists: Mathlib's `HomologicalComplex.monoidalCategory` (`Mathlib/Algebra/Homology/Monoidal.lean`) with `ComplexShape.TensorSigns (ComplexShape.up ℤ)`, whose signs `ε₁ = 1`, `ε₂(p,q) = (−1)^p` are exactly the README's differential; `HomologicalComplex.mapBifunctorMapHomotopy₁`/`₂`; Tau Ceti's `CategoryTheory.Functor.map₂HomotopyCategory`, `map₂HomotopyCategoryLeftUnitor`, `map₂HomotopyCategoryAssociator` (`TauCeti/Algebra/Homology/HomotopyCategory/Bifunctor.lean`); and `TauCeti.koszulBraidedCategory`, `TauCeti.koszulSymmetricCategory` with `TauCeti.tensorBraiding_hexagon_forward`/`_reverse` (`TauCeti/Algebra/Homology/Monoidal/Braiding.lean`), whose sign on the `(p,q)` summand is `(−1)^{pq}`, the README's. The sentence in "From Mathlib" (line 61), "Bounded restrictions, tensor totalization and comparison theorems are targets here", is therefore untrue of totalization.

What is new in §1.1 is narrower and should be what it states: the library's monoidal instance on all complexes needs the coproducts over `i + j = n` to exist and be preserved, so the targets are (a) `HasTensor K L` for bounded `K`, `L` from finite biproducts alone, (b) the monoidal, braided and symmetric structures on `TauCeti.HomotopyCategory.Bounded C` obtained by restricting and descending the cited ones, (c) compatibility with shifts and cone triangles, (d) duals and the triangle identities, (e) lifting of monoidal functors. Rewrite the paragraph to cite the declarations above and to state (a)–(e), and correct line 61.

## R03 (P2) — §1.3 plans "X⊗Y≠0 when both X and Y are nonzero" as a target; the pinned Tau Ceti proves it, under weaker hypotheses.

`TauCeti.not_isZero_tensorObj` (`TauCeti/CategoryTheory/Monoidal/Rigid/Simple.lean`) states: in a right rigid monoidal preadditive category with kernels and simple tensor unit, the tensor product of two nonzero objects is nonzero. My probe applied it verbatim under the README's hypotheses (abelian, `MonoidalPreadditive`, `RigidCategory`, `Simple (𝟙_ C)`). For a new roadmap this is a citation, not a target: replace the sentence by the citation in a `### From Tau Ceti` contract, and keep the consequences that the library does not state (faithfulness of tensoring by a nonzero object, detection of zero cohomology, the cohomology formula, simplicity of the unit).

## R04 (P2) — The folder has no `Suggested.lean`, and at least the splitting theorem of §1.2 is statable at the pins.

The roadmap has no acceptance test. Its headline statements are: (H1) `Kᵇ(C)` of a rigid symmetric additive monoidal category is a rigid symmetric triangulated tensor category; (H2) over an abelian category in which every short exact sequence splits, every object of `Kᵇ(C)` is a finite direct sum of single-degree objects; (H3) the Hom-vanishing detection of §1.2; (H4) nonvanishing of tensor products (R03: already proved). H1 is data (instances), so it is named in the module docstring as not statable as a theorem. H2 elaborates against the pinned libraries:

```lean
import TauCeti.Algebra.Homology.HomotopyCategory.Bounded.Functor
open CategoryTheory Limits
universe v u
theorem split (C : Type u) [Category.{v} C] [Abelian C]
    (hC : ∀ S : ShortComplex C, S.ShortExact → Nonempty S.Splitting)
    (K : TauCeti.HomotopyCategory.Bounded C) :
    ∃ (s : Finset ℤ) (A : ℤ → C), ∀ (c : Cofan fun i : s =>
      (TauCeti.HomotopyCategory.Bounded.singleFunctor C i).obj (A i)),
      IsColimit c → Nonempty (K ≅ c.pt) := sorry
```

(`sorry` was the only warning.) Add `Suggested.lean` with H2 and H3 in this form or a better one (for instance with `A i` the cohomology objects), the docstring naming H1, and no restatement of H4.

## C01 — The reference to Ostrik gives §2.5 for bounded tilting complexes; they are in §2.4.

In arXiv:math/0509530v2, §2.5 is the "Key Lemma" on simple objects; the bounded homotopy category of tilting modules and its equivalence with the bounded derived category are §2.4, Proposition 2.7 and Corollary 2.8. Line 70 should read "§2.4, Proposition 2.7".

## C02 — No section carries a locator, so a reader cannot tell which statement rests on which source.

The three references stand only at the end. From the texts: §§0.1–0.2 and §1.1 correspond to Comes–Ostrik §4.1 (which asserts the tensor, braided, symmetric and rigid structures in one paragraph and refers to Kashiwara–Schapira); the splitting of §1.2 to the proof of Proposition 4.1; the Hom-vanishing detection to Proposition 4.4; the use of nonvanishing to the proof of Corollary 4.3(b); simplicity of the unit to Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, Theorem 4.3.8(i) (after Deligne–Milne, Proposition 1.17). Put each at its claim.

## C03 — "Hⁱ(K⊗Y)≅Hⁱ(K)⊗Y for a single-degree Y" (§1.3, line 49) is right only for Y in degree zero.

For `K = 𝟙` in degree 0 and `Y = 𝟙` in degree 1, `H¹(K⊗Y) = 𝟙` while `H¹(K) = 0`. Say "for an object Y placed in degree zero", or write `Hⁱ(K⊗Y[−m]) ≅ Hⁱ⁻ᵐ(K)⊗Y`.

## C04 — The simplicity of the unit in §1.3 is stated with a characteristic-zero hypothesis that neither source uses.

Etingof–Gelaki–Nikshych–Ostrik, Theorem 4.3.8(i), proves it for a ring category with left duals (locally finite, `End(𝟙) = k`, no condition on the characteristic and no symmetry). Drop "characteristic-zero" and "symmetric", or say they are the consumer's standing hypotheses and not needed here.

## C05 — "An additive functor from a semisimple category sends split complexes to split complexes with the same support bounds" (§1.2) holds for every additive functor between additive categories.

An additive functor preserves finite biproducts and commutes with the single-degree functors (`mapHomotopyCategoryBoundedSingleFunctorIso`), so the semisimplicity of the source plays no part and the sentence asks an implementer for little. What Comes–Ostrik use (proof of Proposition 4.1) is the combination: a functor that factors through a semisimple category sends every bounded complex to a split one. State that.

## C06 — The summary and §1.2 name suppliers that the contracts do not list.

"DeligneInterpolationCategories supplies additive rigid diagram categories" (line 5): no layer uses it, and it is not in the supplier contracts; it is an example of an input, and the sentence should say so. §1.2 lists Mathlib `DerivedCategory` for `Dᵇ(C)`; the bounded derived category at the pins is Tau Ceti's `DerivedCategory.Bounded` with the comparison functor `TauCeti.DerivedCategory.Bounded.Qh` (`TauCeti/Algebra/Homology/DerivedCategory/Bounded/`), which belongs on the *Needs:* line.

## C07 — The pull request's title names one of its three roadmaps, and the description does not say that this folder has no Lean file.

Title: "Add Deligne abelian envelopes and tensor ideal roadmap"; the change also adds BoundedTensorHomotopyCategories and revises QuantumGroupsAtRootsOfUnity. The sentence "Suggested.lean uses the native heart API with admitted proofs" describes the envelope roadmap only. A title such as "Add DeligneAbelianEnvelopesAndTensorIdeals and BoundedTensorHomotopyCategories; extend QuantumGroupsAtRootsOfUnity" and one clause on this folder's Lean file would be right. The description also says only pinned Mathlib sources were inspected; the pinned Tau Ceti was not, which is where R01–R03 come from.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Shift convention (Conventions) | `K[a]ⁿ = Kⁿ⁺ᵃ`, differential `(−1)ᵃd`; `A[a]` | Mathlib shift: `X i = K.X (i+a)`, `d` scaled by `a.negOnePow`; `A[a]` nonzero at `n = −a` | agrees | none |
| 0.1 bounded carrier | unbounded contractible complex vs zero | README (replete): in `Kᵇ`; Tau Ceti `bounded` (strict): not in `Kᵇ` | two carriers | R01 |
| 0.1 Check | zero ≅ contractible in `K(C)` | identity null-homotopic ⇒ iso to 0; true when `C ≠ 0` | true | none |
| 0.2 triangulated functor | additive `F`, no exactness | `mapHomotopyCategoryBounded.IsTriangulated` instance at pin, hypotheses zero object and binary biproducts only | already in library | R01 |
| 1.1 differential sign | summand `(i,j)` | README `d⊗1 + (−1)ⁱ 1⊗d`; Mathlib `ε₁ = 1`, `ε₂(i,j) = (−1)ⁱ` | agrees | R02 |
| 1.1 braiding sign and Check | `i = j = 1`; `i = 0` | `(−1)^{1·1} = −1`; `(−1)^0 = +1`; Tau Ceti `σ p q = (p*q).negOnePow` | agrees | R02 |
| 1.2 splitting | field `k`, complex `k →id k`; `k →0 k` | cohomology 0, complex contractible ≅ 0; cohomology `k, k`, complex equals the sum | consistent | R04 (state in Lean) |
| 1.2 detection, ≤0 | split `K = ⊕ Hⁱ[−i]`, `A[n]` in degree `−n` | `Hom(K, A[n]) = Hom(H⁻ⁿ(K), A)`; zero for all `A`, `n<0` ⇔ `Hⁱ = 0` for `i>0` | true | none |
| 1.2 detection, ≥0 | same | zero for all `A`, `n>0` ⇔ `Hⁱ = 0` for `i<0` | true | none |
| 1.2 additive functor preserves split | any additive `F` | `F(⊕Aᵢ[nᵢ]) = ⊕F(Aᵢ)[nᵢ]`; semisimplicity unused | true, hypothesis idle | C05 |
| 1.3 nonvanishing | `ev: X*⊗X → 𝟙` nonzero ⇒ epi; tensor with `Y` | `X*⊗X⊗Y ↠ Y ≠ 0` ⇒ `X⊗Y ≠ 0`; fails for two unit summands of a multifusion category (unit not simple) | true; in Tau Ceti | R03 |
| 1.3 cohomology formula | `K = 𝟙[0]`, `Y = 𝟙` in degree 1 | `H¹(K⊗Y) = 𝟙`, `H¹(K)⊗Y = 0` | false unless degree 0 | C03 |
| 1.3 unit simple | hypotheses vs EGNO Thm 4.3.8(i) | source: ring category with left duals; no characteristic, no symmetry | true, over-hypothesised | C04 |
| H2 in Lean | scratch statement | elaborates; `sorry` only warning | statable | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts | EtaleDualityAndPerverseSheaves §2.1 | yes, on main ("2.1 The abstract heart and its cohomology") | yes: heart abelian, short exact sequences ⇔ distinguished triangles (item ii) | used by consumers only, as the README says |

- Downstream use: Comes–Ostrik §4.1 (`Kᵇ(A)` rigid symmetric triangulated tensor), 5 clauses: `Kᵇ` → Tau Ceti `HomotopyCategory.Bounded` (R01); triangulated → same; tensor → Mathlib `HomologicalComplex.monoidalCategory` restricted, §1.1(a),(b); symmetric → `TauCeti.koszulSymmetricCategory` restricted; rigid → §1.1 duals.
- Downstream use: Comes–Ostrik Proposition 4.1 and 4.4 (split complexes, Hom detection), 3 clauses: every complex over a semisimple category split → §1.2; functor through a semisimple category → §1.2 (C05); Hom-vanishing → §1.2.
- Downstream use: nonvanishing in Corollary 4.3(b), 1 clause → `TauCeti.not_isZero_tensorObj` (R03).
- Source locators checked against the text: 3 of 4 (Comes–Ostrik §4.1 and Proposition 4.1; Ostrik §2.5, wrong, see C01); also Comes–Ostrik Proposition 4.4, Corollary 4.3; EGNO Theorem 4.3.8.
- Library declarations opened at the pins: 21 (Tau Ceti `HomotopyCategory/Bounded/{Basic,Functor,MappingCone,Mk,Double,Generation}.lean`, `HomotopyCategory/Bifunctor.lean`, `Monoidal/Braiding.lean`, `CategoryTheory/Monoidal/Rigid/Simple.lean`, `DerivedCategory/Bounded/Localization.lean`; Mathlib `Algebra/Homology/Monoidal.lean`, `ComplexShapeSigns.lean`, `HomotopyCategory/Plus.lean`).
- Cross-roadmap citations resolved: 1 (table above). Consumers in this pull request citing this roadmap: QuantumGroupsAtRootsOfUnity §§10.8–10.9, DeligneAbelianEnvelopesAndTensorIdeals §§3.1–3.4.
- Dependency check: `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed, the folder lacks `Suggested.lean`; it is real (R04). No targeted build exists to run. Changes outside the three folders of the pull request: none.
- Elaboration: scratch probe with `lake env lean` after building the two Tau Ceti modules it imports; H2 statable, `TauCeti.not_isZero_tensorObj` applies, `Pretriangulated (TauCeti.HomotopyCategory.Bounded C)` found, `IsTriangulated` not found by instance search with those imports.
- Overlap check: read RealizationAndSimpleMindedCollections, OcneanuRigidity, PresentationsOfMonoidalCategories, NonsymmetricTannakaReconstruction; shared object: the bounded homotopy category `Kᵇ(C)`, owner the pinned Tau Ceti (`TauCeti.HomotopyCategory.Bounded`), which RealizationAndSimpleMindedCollections cites. UniversalAbelianTensorFactorizations and DerivedInfinityCategories were listed as close but their files were not among the checkouts given, so ownership against them was not checked.

Source independence: 6 passages compared with 2 sources (Comes–Ostrik §4.1, Propositions 4.1 and 4.4, Corollary 4.3; Ostrik §§2.4–2.5), none shared beyond the forced phrase for `A[n]` in degree −n; largest share Comes–Ostrik, 2 of 4 locators; contents compared with Comes–Ostrik §4: independent (the roadmap's two layers are not its subsections). Kashiwara–Schapira could not be read.

Research link: The roadmap supplies the homological input of Comes–Ostrik (2013 preprint, arXiv:1304.3491), who build Deligne's abelian envelope of Rep(S_d) as the heart of a t-structure on Kᵇ(Rep(S_d)), and of Ostrik (arXiv:math/0509530), who extends functors from tilting modules through Kᵇ; rests on the README's references and both texts as read.

## Not verifiable

- Kashiwara–Schapira, *Categories and Sheaves*, §11: paywalled (Springer); the sources service records it as uncertified. The locator is a whole chapter and was not checked.
- The octahedral axiom for `TauCeti.HomotopyCategory.Bounded C` at the pin: the instance search failed in a probe that may have lacked an import; not settled either way.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kashiwara–Schapira, *Categories and Sheaves* (cited as "§11", one of four locators) is paywalled; wording and arrangement were not compared with it. The source with the largest share, Comes–Ostrik, was read.
