# Review of HopfBraidingAndDoubles (pull request #6892 at fcf1504)
**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `578f68e`: a merge of `main`, which regenerates the status files and renames one import of `Suggested.lean` after the pin moved; the README is unchanged. The file elaborates at the new pins with `sorry` as its only warning, every library name Layer 4 cites was opened again at the new pin, and no finding arises. The new pin does change one fact: the library now has the flip symmetry on the Hopf-module carriers that §4.1 asks to construct, so the earlier correction on that sentence is restated with the instance to cite. Accepted, with three small corrections and two format notes, none blocking; the earlier question for the human reviewers stands.

## C01 — The flip braiding §4.1 asks to construct on the Hopf-module carriers is in the pinned library, and is the case `R=1` of §1.1

§4.1 says "Cocommutativity of `U(L)` … makes the flip a `U(L)`-module map; construct that braiding on the Hopf-module carriers" (lines 264–267). At the Tau Ceti pin this head carries, `TauCeti/Algebra/Category/HopfModuleCat/Symmetric.lean` declares, for every cocommutative bialgebra over a field, the instances `TauCeti.HopfModuleCat.instBraidedCategory` and `instSymmetricCategory` (braiding the flip, `braiding_hom_tmul`), and `TauCeti/Algebra/Category/FiniteHopfModuleCat/Symmetric.lean` restricts them to `TauCeti.FiniteHopfModuleCat`; the pin the previous head carried had neither file. An implementer following the sentence would build a second braiding beside an instance that already applies to `U(L)` through `instIsCocomm`. The same braiding is also §1.1 of this roadmap for `R=1⊗1` (the library's `TauCeti.RMatrix.ofIsCocomm`): the twist axiom is cocommutativity, both hexagon identities read `1=1`, and `m⊗n ↦ Σ b_i n ⊗ a_i m` is the flip.

The smallest change: replace "construct that braiding on the Hopf-module carriers" by a citation of the two instances (and list them under "From Tau Ceti"), keep "prove the equivalences send the §6.3 symmetry to it", and say in one clause that it is the braiding of §1.1 for `R=1⊗1`. This was C01 of the previous review; the README has not changed since.

## C02 — The supplier contracts name LieHighestWeight §6.3 only inside the paragraph on Tau Ceti

Unchanged since the previous review. Under "Exact supplier contracts" the new supplier appears only in a clause of "From Tau Ceti" ("their `k`-linear and symmetric monoidal structure is LieHighestWeight §6.3", line 424), where it reads as if the pinned library had the structure; it has none (no monoidal or `Linear` instance on `TauCeti.LieModuleCat` or `TauCeti.FGLieModuleCat` at the new pin either). A short subsection "From RepresentationTheory/LieHighestWeight" stating what §§4.1–4.2 take from §6.3 would put it where the other roadmaps are.

## C03 — Untouched text: `Suggested.lean`, module docstring, "no braiding is yet attached to each R-matrix"

The docstring of the file as `main` has it says of the pinned library that "no braiding is yet attached to each R-matrix" (line 26). At the pin this head and `main` carry, `TauCeti.HopfModuleCat.braidedCategory r` and `TauCeti.FiniteHopfModuleCat.braidedCategory r` (`TauCeti/Algebra/Category/HopfModuleCat/Braided.lean`, `TauCeti/Algebra/Category/FiniteHopfModuleCat/Monoidal/Braided.lean`) attach the braiding `m⊗n ↦ Σ b_i n ⊗ a_i m` to each `TauCeti.RMatrix`. The sentence is not this pull request's and its repair belongs to a separate one: say that the library's braiding is a definition depending on the R-matrix, not an instance, which is the reason the docstring needs.

## N01 — The *Needs:* paragraph of §4.2

Unchanged: it ends with "The rational-integration remark above is not a need" (lines 325–326), which is not a prerequisite and belongs outside the paragraph; and the statement's "strong symmetric monoidal" uses LieHighestWeight §6.3 on the Lie side, which the line reaches only through §4.1.

## N02 — The reference entry for Layer 4

Unchanged: the added entry (lines 473–479) opens a second bullet with `[EGNO]` and carries Humphreys inside it without a key; folding the example numbers into the existing `[EGNO]` entry and giving Humphreys its own bullet would match the list.

## Previous findings

The previous report, of `578f68e`, had no finding (R01, …) open. Its other remarks:

- C01 — not repaired: "construct that braiding on the Hopf-module carriers and prove the equivalences send the §6.3 symmetry to it" (unchanged); restated above as C01, now with the pinned instances.
- C02 — not repaired: "their `k`-linear and symmetric monoidal structure is LieHighestWeight §6.3" stands only under "From Tau Ceti"; C02 above.
- N01 — not repaired: "The rational-integration remark above is not a need"; N01 above.
- N02 — not repaired: second `[EGNO]` bullet with Humphreys inside; N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `exists_equiv_finiteLieRep_finiteHopfModuleCat` (its carrier comes from the renamed import) | new pin; `L=0`; search for an existing equivalence | `FiniteHopfModuleCat/Monoidal/Basic.lean` exists, `Monoidal.lean` gone; `L=0`: `U=k`, both sides finite `k`-modules; `LieModuleCat` used only in its own four files and one `Sl2` file | elaborates; not proved at the pin | none |
| `exists_equiv_lieRep_hopfModuleCat` | new pin | no functor or equivalence from `LieModuleCat` to `HopfModuleCat` in the library; binders `(k L : Type u) [Field k] [LieRing L] [LieAlgebra k L]` kept | still a real target | none |
| 4.1 flip braiding on Hopf-module carriers | `R=1⊗1`; flip on `x·(v⊗w)`; new pin | flip of `xv⊗w+v⊗xw` is `w⊗xv+xw⊗v=x·(w⊗v)`; twist axiom is `Δᵒᵖ=Δ`, hexagons `1=1`; pin: `HopfModuleCat.instSymmetricCategory` under `[Coalgebra.IsCocomm k H]` | already in the library | C01 |
| 4.1 "has no instance at the pin" (Lie-side monoidal structure, Lean docstring) | new pin search | no `MonoidalCategory`, `BraidedCategory` or `Linear` in `TauCeti/Algebra/Category/LieModuleCat/` | still true | none |
| docstring "no braiding is yet attached to each R-matrix" | new pin | `HopfModuleCat.braidedCategory (r : RMatrix k H)`, a `def`, `c(m⊗n)=Σ b_i n ⊗ a_i m` | false at the pin; text of `main` | C03 |

The rows of the previous review for the untouched statements stand as in that review, of `578f68e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | HopfologicalAlgebra §2.1 | yes, on main | yes | unchanged |
| 4.1 | QuantumGroups §8.5 | yes, on main | yes | unchanged |
| 4.1 | LieHighestWeight §6.3 | yes, at this head | yes | unchanged by the merge |
| 4.2 | (§4.1 only) | — | — | N01 |

- Changed since `578f68e` in the folder: one import line of `Suggested.lean`; the generated `STATUS.md` and `PROGRESS.md` as `main` has them; README identical.
- Library declarations opened at the new pin (Tau Ceti `cfcbe3f`): `asModule`, `isScalarTower_asModule`, `asLieRingModule`, `asLieModule`, `lieModuleHomEquiv`, `lieModuleEquivEquivLinearEquiv`, `tensorAction_eq_representation`, `representation_dual`, `instHopfAlgebra`, `instCommRing`, `symmetricAlgebraEquiv`, `polynomialEquiv`, `polynomialEquiv_X`, `instIsCocomm`, `antipode_antipode`, `antipode_bijective`, the biproducts of `LieModuleCat/Basic.lean`, `HopfModuleCat/Monoidal.lean`; all present. New at this pin: `HopfModuleCat/Symmetric.lean`, `HopfModuleCat/Braided.lean`, `FiniteHopfModuleCat/Symmetric.lean`, `FiniteHopfModuleCat/Monoidal/Braided.lean`, `RMatrix.ofIsCocomm`.
- Automatic checks: all passed. Dependency check: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 6317157cb157`.
- Elaboration of `Suggested.lean`: four `sorry` warnings (lines 69, 77, 99, 110), nothing else.
- Fingerprint record: 14 editorial, 0 unclassified, 0 problems; each is the one summary sentence naming Layer 4, as read in the previous review.
- Outside the folder: nothing but LieHighestWeight §6.3 with its list lines and the fingerprint record; the merge's other changes are `main`'s.
- The pull request's text against the head: the description states the merge, the pins, the renamed import and the four warnings; no sentence is contradicted. Overlaps: the other open revision of this README is named with its order; no cited id dropped.
- Filed text: none found.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction; the tensor structure on native Lie-module categories is owned by LieHighestWeight §6.3 and consumed here; nothing else shared.

Source independence: changed passages only; the change adds no prose and no locator (one import line), so 0 passages compared; largest share [EGNO]; no layer added, removed or reordered since `578f68e`.

Research link: Layer 4 is the cocommutative case `U(𝔤)` of the Hopf-algebra representation categories of Etingof–Gelaki–Nikshych–Ostrik (2015), Examples 2.3.5 and 5.5.1, the classical limit of the quantum-group categories the roadmap's consumers treat; rests on [EGNO] as read.

Scope: mainstream mathematics — the added Layer 4 is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), Examples 2.3.5, 2.10.13, 5.5.1, read in the authors' final version, title page verified; no manuscript of the pull request's author is cited; the carriers exist at the pin.

## Filed text

Filed text: none found.

## Not verifiable

- J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §17: no legal copy read; the statements it is cited for were checked against [EGNO] Example 5.5.1 and the pinned declarations in the previous review.

## Source issues

- none

## For the human reviewers

- Layer 4 (Lie-module categories against enveloping modules) is consumed by no other layer of this roadmap on Hopf braidings and doubles (README summary, lines 17–19); whether it belongs here or in a roadmap of its own is yours to decide.
