# Review of AlgebraicModuliForArithmeticGeometry (pull request #10449 at 3e83abc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 82 changed lines since `9f7510f`. Every Tau Ceti declaration that §§1.1, 1.1a and 1.4 now name was opened at the pin and states what the README says of it, the removed signatures of §1.1a are carried by those declarations with the same content, and no statement, layer or section is lost: accepted. Four small corrections and one format note remain, none blocking; the main one is that the pin does have projectivity of `P(E)` for `E` of finite type, which the README and the description list as missing. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti proves that `P(E) → S` is projective for `E` of finite type, so "projectivity locally on S [is] not there" is wrong

An implementer who reads the `*In Tau Ceti:*` paragraph of §1.1 (line 149, "The uniqueness of the classifying map and projectivity locally on S are not there") would prove again what the library has. `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean` defines `TauCeti.AlgebraicGeometry.IsProjective` (a closed immersion over `S` into the projective bundle of a finite-type quasi-coherent module, Stacks tag 01W8), has the instance that `projectiveBundle.projection S F` is projective for `F` quasi-coherent of finite type, and proves that `IsProjective` is stable under base change; so the projection is projective over all of `S`, hence over every open of it. The description repeats the claim ("Not in Tau Ceti, and still targets: … projectivity locally on the base").

The smallest change: in that paragraph name `TauCeti.AlgebraicGeometry.IsProjective` and its instance for the projection (E finite type), and keep only the uniqueness of the classifying map as "not there"; drop the clause from the description.

## C02 — The module docstring of `Suggested.lean` still says the pins lack relative projective bundles with twists and relative ampleness

The README now says the opposite of the docstring (lines 22–24: "Layer 1's projective-bundle universal property and cohomology … need relative projective bundles with twists, relative ampleness and coherent Hilbert polynomials", under "carriers beyond the pins"). §§1.1 and 1.4 name `projectiveBundle`, `projectiveBundle.twistingSheaf` and `IsRelativelyVeryAmple` at the pin, so a reader of the Lean file is told a carrier is missing that the README builds on. The description's "No Lean file changes" is accurate; the docstring is what the change leaves out of date.

The smallest change: reword that sentence to name only what the pins still lack for those Layer 1 statements (for instance the uniqueness half of the universal property as a proved fact, coherent Grassmannians and flags, Hilbert polynomials of coherent sheaves), without the projective bundle, its twists and relative very ampleness.

## C03 — The ownership sentence no longer lists the projective bundle itself, which §1.1 still states and other roadmaps cite from it

In Scope and ownership (line 10616) "This roadmap owns the projective bundle `P(E) = Proj Sym E` … with its twists, cup products and direct images" became "owns the comparison theorems, twist operations, cup products and direct images for Tau Ceti's projective bundle". §1.1 still carries the bundle with its full statement, as a roadmap's record does for an item the library has realised, and SheafConvolutionOnAbelianVarieties (line 1209), K3Surfaces (line 456) and EnriquesSurfaces (line 73) cite §1.1 for the bundle and its universal property; after the change no sentence says which roadmap that item belongs to. The description does not mention this sentence or the changed line of the layer guide.

The smallest change: keep the bundle in the list, for example "the projective bundle `P(E) = Proj Sym E` of an arbitrary quasi-coherent module, realised by Tau Ceti's `projectiveBundle`, with its comparison theorems, twists, cup products and direct images", and add one sentence on both lines to the description.

## C04 — "The unit and associativity coherence is not there" omits the section-level laws it reduces to, which are at the pin

True as written for the namespace `projectiveBundle` (line 175), but an implementer is not told that the inputs exist: `CategoryTheory.CommMon.relativeProjTwistingSheafMul_assoc` and `relativeProjTwistingSheafMul_comm` in `TauCeti/AlgebraicGeometry/RelativeProj/TwistingSheaf/TensorProduct.lean` (multiplication of sections of the twists is associative and commutative), the unit law `relativeProjTwistingSheafMul_relativeProjUnitIsoTwistingSheafZero_hom_app` in `…/TwistingSheaf/Unit.lean`, and `projectiveBundle.twistingSheafTensorProductIso_hom_tmul`, which says the tensor comparison is that multiplication on pure tensors. The paragraph would be more useful if it named them and said that the coherence diagrams for the isomorphisms are what remains.

## N01 — Untouched text: README, Exact supplier contracts (line 10738): "From Tau Ceti (pinned commit `2fd255d9`)" differs from the pin the new link of §1.1a uses

The manifest pins Tau Ceti at `9843f4fa`, which is the commit in the link §1.1a adds; the heading is on `main` and is for a separate pull request.

## Questions for the author

- Is the uniqueness of the classifying map (a map `g` over `S` with `g^*` of the tautological quotient isomorphic to `q` equals `classifyingMap f E L q`) now statable in `Suggested.lean` against `TauCeti.AlgebraicGeometry.ProjectiveBundles`? I read the declarations and believe every carrier is there, but did not elaborate a statement: the object files of the `ProjectiveBundle` modules are not built in the checkout I read.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.1 `P_S(E) = Proj_S Sym E`, quotient convention, now `projectiveBundle` (`ProjectiveBundle/Basic.lean`) | `E = 0`; `E = L` invertible; `E = O²` over a field | `Sym 0 = O` in degree 0, irrelevant ideal 0, so `Proj = ∅`; `P(L) ≅ S` with `O(1) = π^*L`, not its dual; `P¹` | Carrier body is `relativeProj` of `gradedSymmetricAlgebra`, no finiteness hypothesis; agrees with all three Checks; none |
| §1.1 base change `P_T(f^*E) ≅ P_S(E) ×_S T`; removed `baseChange` iso vs `pullbackHom`, `isPullback` | nonflat `f` (a closed point); identity `f` | `isPullback g F : IsPullback (projection X _) (pullbackHom g F) g (projection Y _)` with no hypothesis on `g`; an `IsPullback` gives the removed iso to `Limits.pullback` and conversely | Same content; `pullbackHom_pullback_universalQuotient` gives "preserving the quotient"; none |
| §1.1 classifying map; `classifyingMap f E L q`, `[Epi q]` | `q = 0` to `L` on nonempty `T`; `f = 𝟙`, `q = 𝟙_L` | zero map is not epi, so no map, consistent with `P(0) = ∅`; `sectionOfQuotient_id = (rankOne L).inv`; `classifyingMap_projection : _ ≫ π = f` | Agrees; pullback of the quotient proved for sections only, as the README says; none |
| §1.1 finiteness of the projection | `E = O^(ℕ)`; `E` finite type; `E` finitely presented | `P(O^(ℕ))` not quasi-compact, so not proper; `isProper_projection` has `[E.IsFiniteType]`; `locallyOfFinitePresentation_projection` has `[E.IsFinitePresentation]` | Hypotheses as the README states them; projectivity is also at the pin: C01 |
| §1.1 twists; removed `zero`, `add`, `pullback` vs `unitIsoTwistingSheafZero`, `twistingSheafTensorProductIso`, `pullbackHomTwistingSheafIso` | `(a,b) = (1,−1)`; `m = −1`; `m = 0` | `O(1)⊗O(−1) ≅ O(0) ≅ O`; `[O(−1)] = [O(1)]⁻¹` by `lineBundleClass_twistingSheaf_eq_zpow`; unit iso is `O ≅ O(0)`, the removed one was `O(0) ≅ O` | Same isomorphisms up to direction; coherence diagrams absent, inputs present: C04 |
| §1.4 relative very ampleness; removed definition vs `IsRelativelyVeryAmple` (`ProjectiveBundle/VeryAmple.lean`) | `O(1)` on `P(E)`; `O` on `P¹_k`; `A¹ ⊂ P¹` | Both definitions: `∃ E` quasi-coherent, `i` immersion, `i ≫ π = f`, `Nonempty (i^*O(1) ≅ L)`, clause for clause; identity witnesses `O(1)`; a map with `i^*O(1) ≅ O` on `P¹` is constant on fibres, no immersion; open immersion not closed | Identical; `exists_isClosedImmersion` needs `[UniversallyClosed f]`, which proper gives, and the non-proper instance shows it is needed; none |
| §1.1a remaining signatures (`fromQuotient`, `projectiveSpace`, `twistMultiplication`, `evaluationQuotient`, `completeMap`, `projectiveSpaceCechComparison`, `cmRegularity`) | each use of `projectiveBundle`, `.twistingSheaf`, `.projection` after `open TauCeti.AlgebraicGeometry.ProjectiveBundles` | Tau Ceti's `projectiveBundle (S) (E : S.Modules) [E.IsQuasicoherent] : Scheme`, `twistingSheaf S E m : InvertibleSheaf _`: the argument shapes the block uses | Block reads consistently against the supplied carrier; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | SchemeAndStackFoundations §0.3 | yes, on main ("0.3 Proj, base change and the relative Proj") | yes: `relativeProj`, `relativeProj_eq_stableReduction` | line unchanged |
| §1.1 | SchemeAndStackFoundations §5.4 | yes, on main ("5.4 Projective bundles and Chern classes") | yes: `projectiveBundle` of `E^∨`, `projectiveBundle_dual_convention` | line unchanged |
| §1.1 | StableReduction Layer 2 | yes, on main (its §2.5 has relative Proj and relative ampleness) | yes | line unchanged |
| §1.1 | AlgebraicVectorBundles L0C | yes, on main (L0C is its Layer 3, polynomial operations) | yes: symmetric algebras | line unchanged |
| §1.1 | ModularCurves §0.7 | yes, on main ("0.7 Parameter spaces for subgroup schemes", relative Grassmannian) | yes | line unchanged |
| §1.4 | StableReduction Layer 2 | yes, on main | yes: relative ampleness | line unchanged |

- **Previous review.** The earlier report in the package is of another pull request (#7685) and has no finding; its two remarks on untouched text stand unchanged on `main` (the first is not repeated here, the second is N01).
- **Library declarations opened at the pin (Tau Ceti `9843f4fa`): 27**, all in `TauCeti/AlgebraicGeometry/ProjectiveBundle/` (`Basic`, `BaseChange`, `Classifying`, `RankOne`, `Projection`, `TwistingSheaf`, `VeryAmple`) and `Morphisms/Projective.lean`: every name the three `*In Tau Ceti:*` paragraphs and §1.1a give exists under the namespace given, with the hypotheses given. Searched for and not found: a uniqueness statement for `classifyingMap`; coherence diagrams for the twist isomorphisms; an evaluation criterion; cup products of twists.
- **The record.** Headings: 0 removed, 0 added; layers: 9 at the base, 9 at the head, none retitled. §1.1 keeps its statement and API bullets; §1.1a loses ten signatures (`projectiveBundle`, `projection`, `twistingSheaf`, `universalQuotient`, `baseChange`, `rankOne`, `zero`, `add`, `pullback`, `IsRelativelyVeryAmple`), each a display of a statement that §1.1 or §1.4 keeps in prose and that a named declaration realises.
- **Fingerprints.** 102 units, all recorded and read as `editorial`. §§1.1, 1.1a and 1.4 (the three with changed text of their own) read at the base and at the head: no hypothesis or conclusion changes, nothing they rest on is lost. The other 99 change through the layer guide's sentence alone.
- **The pull request's text.** Title and first paragraph agree with the head; "the signatures in §1.1a that repeated them are removed" (ten, counted); "No Lean file changes" (the diff touches `README.md` only). Contradicted by the pin: C01. Not stated: C03. The linked run was not opened.
- **Seeded sample.** None of the sampled targets (§§1.9, 3.1, 3.2, 3.5, 4.6, 4.8a, 4.11, 4.15, 4.21, 5.4, 7.5, 7.10.6, 9.2a, 9.3, 9.4) lies in a changed or affected passage; the README flags no locator as unverified in them.
- **Automatic checks and elaboration.** All passed. `depcheck: 163 roadmaps, 1137 edges, 0 problem(s)`. `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: ten `sorry` warnings and nothing else. Nothing changes outside the folder and its record file.
- **Overlaps.** #7915 conflicts in this README, but it already conflicts with the merge base (it adds 15 lines after §1.7a, where `main` gained §§1.8–1.10); this change touches lines 50–515 and 10616 and adds nothing to that conflict. #6810 merges cleanly. No id dropped or added.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (§§0.3 and 5.4: relative Proj; the projective bundle of `E^∨` for locally free `E`, related to this one by `projectiveBundle_dual_convention`, owner SchemeAndStackFoundations), FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero; nothing else shared, and the change moves no object between roadmaps.

Source independence: changed passages only; 6 passages (the opening sentence of §1.1, the three `*In Tau Ceti:*` paragraphs, the paragraph of §1.1a, the ownership sentence) compared with 1 source, the module docstrings of the pinned Tau Ceti files they describe, none shared; the change adds no locator. Arrangement not compared: no layer is added, removed or reordered.

Research link: the roadmap supplies the representability tools of arithmetic moduli: Hilbert and Quot constructions via Castelnuovo–Mumford regularity (Nitsure 2005), rigidification and tame stacks (Abramovich–Olsson–Vistoli 2008), Artin approximation (Artin 1969). This rests on the README's Summary and References; I did not reopen the sources for this change.

Scope: mainstream mathematics — the change adds no section, target or source: it names library declarations for projective bundles and relative very ampleness (Stacks Project tags 01OA, 01VM, cited by the README and by the Tau Ceti files; EGA II §4.1). The Stacks locators were not reopened. No statement is the pull request author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Whether #3027 conflicts with this change in this README: its head was not available to read.
- An elaboration of the named Tau Ceti declarations: the object files of the `ProjectiveBundle` modules are not built in the checkout; the declarations were read in the source at the pin instead.
- The workflow run the description links to.

## Source issues

- none

## For the human reviewers

- none
