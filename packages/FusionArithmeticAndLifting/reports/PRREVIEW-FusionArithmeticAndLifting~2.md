# Review of FusionArithmeticAndLifting (pull request #6418 at 44006b4)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The characterisation of centres of pointed fusion categories in 1.1 is false with the README's own definition of a Lagrangian subcategory (symmetric instead of Tannakian); the strong Frobenius property of 0.3 is not in the section of the source it cites; the group-theoretical predicate is defined a second time beside ConcreteFusionCategories §4.1; and the folder has no `Suggested.lean` although two of its headline theorems elaborate against the pinned libraries. There are two small corrections and one format note, none blocking, one question for the author, and one fact for the human reviewers.

## R01 (P1) — With "Lagrangian" defined as symmetric and self-centralizing, the criterion of 1.1 for centres of pointed fusion categories is false

The Conventions say "A Lagrangian subcategory in a nondegenerate braided fusion category is symmetric and equals its centralizer", and 1.1 then asks to prove that a nondegenerate braided C "is braided equivalent to the centre of a pointed fusion category iff C contains a Lagrangian subcategory". An implementer would be asked to prove a false implication, and through it that every C whose centre has such a subcategory is group-theoretical.

Take C = Z(Ising) = Ising ⊠ Ising^rev, of FP dimension 16 and nondegenerate. The pointed subcategory D with simples 1⊠1, ψ⊠1, 1⊠ψ, ψ⊠ψ has FPdim(D) = 4; ψ has trivial double braiding with itself and the two factors centralize each other, so D ⊆ D′, and FPdim(D′) = 16/4 = 4 gives D = D′. So C contains a Lagrangian subcategory in the README's sense. But C has the simple object σ⊠1 of dimension √2, while the centre of a pointed category is integral; equivalently Ising (dimensions 1, 1, √2) would be group-theoretical. The source's definition requires Tannakian (EGNO Definition 9.13.4), and its Exercise 9.13.7 records exactly this failure; Proposition 9.13.8 drops Tannakian only for integral C, which the third sentence of 1.1 states correctly.

Smallest change: in the Conventions define a Lagrangian subcategory as a Tannakian subcategory equal to its centralizer, and keep the form "D = D′ with FPdim(D) = FPdim(C)" only under the integrality hypothesis it already carries in 1.1. The Ising centre would serve as a negative-control Check.

## R02 (P2) — The strong Frobenius property of 0.3 is not in the cited section of the source

0.3 states the strong Frobenius property for weakly group-theoretical categories (for every indecomposable module category, normalized by `Σ_a dim(M_a)² = FPdim(C)`, the quotient `FPdim(C)/dim(M_a)` is an algebraic integer) with "Source: EGNO §9.8". That section contains Definition 9.8.1, Remark 9.8.2 (weak integrality), Lemma 9.8.3 and Propositions 9.8.4–9.8.5 and nothing on module-category dimensions; the book mentions only the weaker property for simple objects of C, in §9.18.2, as a result quoted without proof. The statement and its normalization are Definition 1.4 and Theorem 1.5 of Etingof–Nikshych–Ostrik, *Weakly group-theoretical and solvable fusion categories* (2011), proved in its §6; that paper is already in the References.

Smallest change: cite Definition 1.4 and Theorem 1.5 of that paper for the strong Frobenius property and keep EGNO Remark 9.8.2 for weak integrality.

## R03 (P2) — The group-theoretical predicate is defined here a second time; ConcreteFusionCategories §4.1 already owns it

0.2 asks to "Construct pointed, nilpotent, cyclically nilpotent, group-theoretical, weakly group-theoretical and solvable predicates". ConcreteFusionCategories §4.1, on main, already states "A fusion category is group-theoretical iff it is tensor equivalent to such a bimodule category, equivalently Morita equivalent to a pointed category", with the explicit Morita witness to `Vec_G^ω`, and its Scope claims the group-theoretical bimodule presentations. Two roadmaps would each introduce the notion, and 0.2 does not cite §4.1 (its *Needs* names no section of ConcreteFusionCategories), although 1.1 and 2.1 consume that roadmap.

Smallest change: in 0.2 take group-theoreticalness and its Morita characterisation from ConcreteFusionCategories §4.1 (add it to the *Needs* line), and keep as this roadmap's own the nilpotent, cyclically nilpotent, weakly group-theoretical and solvable predicates and all the closure statements.

## R04 (P2) — The folder has no `Suggested.lean`, while two headline theorems are statable at the pins

The roadmap's acceptance test is missing, so nothing pins the statements an implementer must reach. At least two headlines elaborate against the pinned libraries with `sorry` as the only warning:

```lean
theorem kacZhu (k H : Type*) [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] (p : ℕ) [Fact p.Prime] (h : Module.finrank k H = p) :
    Nonempty (H ≃ₐc[k] MonoidAlgebra k (Multiplicative (ZMod p))) := by sorry

theorem etingofGelaki (k H : Type*) [Field k] [Ring H] [HopfAlgebra k H]
    [Module.Finite k H] [IsSemisimpleRing H] [IsSemisimpleRing (TauCeti.ConvolutionDual k H)] :
    HopfAlgebra.antipode k (A := H) ∘ₗ HopfAlgebra.antipode k (A := H) = LinearMap.id ∧
      (Module.finrank k H : k) ≠ 0 := by sorry
```

The first is the prime-dimension theorem of 2.4 (imports `Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra`, `Mathlib.RingTheory.Bialgebra.Equiv`, `Mathlib.FieldTheory.IsAlgClosed.Basic`), the second is 4.1 (import `TauCeti.Algebra.HopfAlgebra.FiniteDual.Basic`, `Mathlib.RingTheory.SimpleModule.Basic`). Add `Suggested.lean` stating these (and the p² classification of 2.4 if wanted), and name in its module docstring the headlines that are not statable and the carrier each lacks: the pinned Tau Ceti has no predicate for Morita equivalence of fusion categories, nilpotence or solvability (so Burnside, 2.1, 0.2 and 1.1 are not statable), and no O-linear fusion model (so 3.2 and 3.3 are not).

## C01 — Two *Needs* lines omit an input that the cited route uses

The route of 2.2 and 2.3 (EGNO Proposition 9.15.7 and the end of the proof of Theorem 9.15.9) uses Burnside's theorem for finite groups of order pᵃqᵇ, to find invertible objects in `Rep(G, z)` and a cyclic `Rep(C_ℓ)` inside a Tannakian subcategory. Neither *Needs* line names it. The pinned Tau Ceti has it as `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` (`TauCeti/RepresentationTheory/CharacterTable/Solvable.lean`); name it in both lines and under the supplier contracts.

In 1.1 the converse direction (EGNO Proposition 9.13.5 through 9.13.2) needs the faithful grading of the de-equivariantization of a nondegenerate category by `Rep(G)`, which is TensorGroupActionsAndEquivariantization §3.2; the *Needs* line lists only §§2.1–2.2 of that roadmap.

## C02 — Several statements carry no locator, or one that does not reach them

- 2.1, last sentence (integral prime-power categories are group-theoretical) is EGNO Corollary 9.14.16; the Source line stops at 9.14.9.
- 3.2 and 3.3: existence and uniqueness of the lift of a category and of a tensor functor are Theorem 9.3 of Etingof–Nikshych–Ostrik, *On fusion categories* (2005), and the braided case its Corollary 9.4; EGNO Theorem 9.16.1 states only the category case, without proof. "Etingof's faithfulness-of-lifting paper" proves faithfulness of lifting, which 3.3 does not state; say which statement of 3.3 it is cited for.
- 2.5: EGNO §4.10 only remarks, after Exercise 4.10.7, that `X² = 1 + nX` is not categorifiable for n > 1; the classification is the Main Theorem of Ostrik's paper. That paper and Zhu's (cited in 2.4) are missing from the References.

## N01 — The supplier contracts name two of the fourteen suppliers

`## Exact supplier contracts` names only BraidedFusionAndModularData and OcneanuRigidity; the other roadmaps the *Needs* lines cite (among them TannakianCategories, PivotalSpherical, PresentationsOfMonoidalCategories, NonsymmetricTannakaReconstruction, HopfologicalAlgebra, QuasiHopfAlgebrasAndTwists) and Mathlib's Witt vectors appear there only as "based rings, Morita theory and actions" or not at all. A `### From <Roadmap>` entry each, with the sections used, would let a reader check the contracts.

## Questions for the author

- 2.2 cites PivotalSpherical §§6.3, 6.9 "for pseudo-unitarity". §6.3 is stated over ℂ, while Layers 0–2 work over any algebraically closed field of characteristic zero. Is the passage from ℂ to such a field (for the pseudo-unitarity of weakly integral categories, EGNO Proposition 9.6.5, also stated over ℂ) meant to be a target of 0.3, or is a supplier section intended? I did not find one, and did not work out the descent.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 pointed centre iff Lagrangian | Z(Ising); Z(Vec_{C₂}) | D=⟨ψ⊠1,1⊠ψ⟩: FPdim 4 = 16/4, D=D′; σ⊠1 has dim √2. Toric code: {1,e} Tannakian, {1,f} super, both self-centralizing | false as defined | R01 |
| 1.1 integral criterion (EGNO 9.13.8) | Ising excluded: dims 1,1,√2 | integrality fails, so no contradiction with Z(Ising) | sound | none |
| 0.1 dimension multiplicativity | Ising over C₂ | 4 = 2·2, components {1,ψ}, {σ}: 2 and (√2)² | sound | none |
| 0.2 closures (EGNO 9.7.9, 9.8.4, 9.8.5, Rem. 9.7.6) | centre of solvable; gt under equivariantization | Z(C) Morita to C⊠C^op, both solvable; README asserts no gt closure under extensions | sound | R03 (ownership) |
| 0.2 cyclic nilpotence, prime order vs EGNO cyclic | C_{ab}-grading | subgroup C_a gives C_a-extension of C_e, then C_b-extension: same class | agree | none |
| 0.3 strong Frobenius | M = C; Rep(S₃) | M=C: 6/1, 6/1, 6/2 integers; normalization Σ dim² = FPdim(C) as ENO 2011 Def. 1.4 | true; wrong locator | R02 |
| 1.2 (EGNO 9.14.12, 9.14.14, 9.14.15) | pointed braided C, K maximal isotropic | (K′)_ad = Vec ⊆ K | matches source | none |
| 2.1 prime power (EGNO 9.14.1–9.14.9) | p=2: Vec_{C₂}^ω, Ising; n=0 excluded | Ising: FPdim 4, U(C)=C₂, not pointed; Check true | sound | C02 |
| 2.2 (EGNO 9.15.1–9.15.8) | sVec ⊠ nondegenerate pointed | χ⊗Y≇Y; last step 2 ≡ 0 mod p forces p odd, as stated | sound | C01 |
| 2.3 Burnside (EGNO 9.15.9) | r=s=0; Rep(S₃), dim 6; Ising, dim 4 | Vec solvable; S₃ solvable; Ising C₂-extension of Vec_{C₂} | sound | C01 |
| 2.4 (EGNO 9.14.6, 9.14.7, 9.14.10) | p=2; Taft of dim p² | dim 2 commutative; Taft nonsemisimple, excluded by "semisimple" at p² | sound | R04 |
| 2.5 rank two (Ostrik, Main Theorem) | n=0,1,2 | H³(C₂,k×)=C₂: 2 categories; Fibonacci and conjugate: 2; total 4 | sound | C02 |
| 3.2–3.3 lifting (ENO 2005 Thm 9.3, Cor 9.4) | Vec(C_p) in char p | global dim p = 0, excluded; H¹_DY ≠ 0 (OcneanuRigidity §4.3) | sound | C02 |
| 4.1 (EGNO 9.16.2) | k[C_p] in char p; k[G], p∤|G| | first not semisimple; second S²=id, dim=|G|≠0 in k; Check true | sound | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | BasedRingsAndFusionGradings §§0.2, 1.2, 3.1–3.3 | yes (this pull request) | yes | dimensions, gradings, central series, square classes |
| 0.2 | TensorMoritaAndCentres §§2.1–2.2, 3.1–3.2 | yes (main) | yes | Morita witnesses, centre transport |
| 0.2 | TensorGroupActionsAndEquivariantization §§1.1–1.3 | yes (main) | yes | §1.3 gives the Morita comparison of C^G with C ⋊ G |
| 0.2 | FusionExtensionsAndBrauerPicard §2.1 | yes (main) | yes | components of a faithful grading |
| 0.3 | BasedRingsAndFusionGradings §§2.1, 3.3, 4.1–4.2 | yes (this pull request) | yes | dimension rays, weak integrality |
| 0.3 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1–2.2 | yes | yes | module categories |
| 1.1 | TensorMoritaAndCentres §§3.1–3.3 | yes (main) | yes | §3.3 recovers a witness from a braided equivalence |
| 1.1 | BraidedFusionAndModularData §§0.1, 1.2, 2.3 | yes | yes | centralizers, nondegenerate centre |
| 1.1 | ConcreteFusionCategories §§0.1–0.2, 1.1–1.3 | yes (main) | yes | §4.1 not cited: R03 |
| 1.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2 | yes (main) | partly | faithful grading is §3.2: C01 |
| 1.2 | BraidedFusionAndModularData §§0.1, 0.3, 1.2, 4.2 | yes (§§0.3, 4.2 added by this pull request) | yes | projective centralizer, commutator, dimension formula |
| 1.2 | TannakianCategories §4.4 | yes (main) | yes | super fibre functors |
| 1.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes (main) | yes | |
| 2.1 | BasedRingsAndFusionGradings §3.3 | yes | yes | |
| 2.1 | ConcreteFusionCategories §§0.1–0.2, 3.1–3.2 | yes (main) | yes | Tambara–Yamagami classification |
| 2.1 | BraidedFusionAndModularData §§0.3, 4.2 | yes | yes | |
| 2.2 | BraidedFusionAndModularData §§0.3, 1.1–1.2, 4.2 | yes | yes | §4.2 has the coprime-dimension criterion |
| 2.2 | PivotalSpherical §§6.3, 6.9 | yes (main) | partly | §6.3 is over ℂ: question |
| 2.2 | TannakianCategories §4.4 | yes (main) | yes | |
| 2.2 | BasedRingsAndFusionGradings §4.2 | yes | yes | |
| 2.3 | TensorMoritaAndCentres §§2.2, 3.1–3.2 | yes (main) | yes | |
| 2.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes (main) | yes | |
| 2.4 | DistinguishedObjectsAndQuasiHopfIntegrals §§2.1–2.3, 3.2, 4.2 | yes (this pull request) | yes | §2.3 trace criterion, §3.2 Radford |
| 2.4 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | |
| 2.4 | ConcreteFusionCategories §§0.1–0.2, 3.3 | yes (main) | yes | |
| 2.4 | QuasiHopfAlgebrasAndTwists §§1.2, 2.1 | yes (main) | yes | twists |
| 2.5 | BasedRingsAndFusionGradings §4.2 | yes | yes | |
| 2.5 | PresentationsOfMonoidalCategories §§0.1, 1.1–1.3, 3.1–3.3, 5.1–5.3 | yes (main) | yes | F-symbols, gauge classification |
| 2.5 | ConcreteFusionCategories §§0.1–0.2 | yes (main) | yes | |
| 2.5 | PivotalSpherical §§6.7–6.9 | yes (main) | yes | |
| 2.5 | BraidedFusionAndModularData §4.1 | yes (added by this pull request) | yes | finite order of twists |
| 3.1 | PresentationsOfMonoidalCategories §§0.1–0.2, 1.1–1.3, 3.1–3.3 | yes (main) | yes | §0.2 base change of F-symbols along ring maps |
| 3.1 | OcneanuRigidity §§5.2–5.3, 7.1–7.2 | yes (main) | yes | coordinate rings over ℤ |
| 3.2 | OcneanuRigidity §§3.1–3.4, 4.1–4.3, 5.4–5.7 | yes (main) | yes | §4.1 gives Hⁿ=0, n≥1, for separable C; §§5.4–5.7 are equal-characteristic, the mixed-characteristic obstruction is this roadmap's |
| 3.3 | OcneanuRigidity §§4.1–4.3, 6.1–6.6 | yes (main) | yes | §4.2 gives the functor case |
| 3.3 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | |
| 4.1 | NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4 | yes (main) | yes | finite reconstruction, antipode |
| 4.1 | HopfologicalAlgebra §§1.1–1.4 | yes (main) | yes | integrals |
| 4.1 | DistinguishedObjectsAndQuasiHopfIntegrals §§2.3, 4.2 | yes (this pull request) | yes | |

- Downstream use: categorical Burnside (2.3), 5 clauses: fusion category over algebraically closed k of characteristic 0 → Conventions; FPdim → BasedRingsAndFusionGradings §1.2 and 0.1; solvable → 0.2; Morita equivalence → TensorMoritaAndCentres §2.2; cyclic extension/equivariantization tower → 0.1, 0.2, TensorGroupActionsAndEquivariantization §1.3. Not statable in Lean at the pins (no Morita or solvability carrier).
- Downstream use: Witt lifting (3.2–3.3), 5 clauses: k, O = W(k) → Mathlib Witt vectors; nonzero global dimension → OcneanuRigidity §5.1; O-linear model and reduction → 3.1; existence → 3.2; uniqueness up to marked equivalence → 3.3.
- Downstream use: semisimple cosemisimple Hopf algebras (4.1), 4 clauses: Hopf algebra → Mathlib `HopfAlgebra`; semisimple → `IsSemisimpleRing`; cosemisimple → `TauCeti.ConvolutionDual`; S² = id and dim ≠ 0 → 4.1. Scratch statement elaborates (R04).
- Source locators checked against the text: 24 in EGNO (§§3.5–3.6, 4.10, 4.14, 9.6–9.8, 9.13–9.16; e.g. EGNO lines 14493, 14604–14650, 15803–15840, 15845–15992, 15998–16160, 16172–16200), 2 in ENO 2011 (lines 66, 74), 3 in ENO 2005 (lines 2016–2025, 2135), 1 in Ostrik (Main Theorem), 1 in Etingof 2017 (abstract and §1).
- Library declarations opened at the pin: `TauCeti.ConvolutionDual` (`TauCeti/Algebra/HopfAlgebra/FiniteDual/Basic.lean`), `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow`, `universalGradingGroup` (`TauCeti/CategoryTheory/Monoidal/Grading/Universal.lean`), Mathlib `MonoidAlgebra` Hopf instance.
- Cross-roadmap citations resolved: 39 rows above, all sections exist; 2 partly cover the use.
- Automatic checks: the dependency check reports `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`, no UPWARD or CYCLE line; the only failed check is the missing `Suggested.lean` (R04). No targeted build is possible without the file; the two scratch statements elaborate with `sorry` as the only warning.
- Ownership against open pull requests: searched main and the heads given for weakly group-theoretical, solvable and nilpotent fusion categories, Lagrangian subcategories, Burnside, rank two, Witt lifting; only the group-theoretical predicate is shared (R03).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization (and BraidedFusionAndModularData, BraidedFusionWittAndCores of this pull request); group-theoretical categories → ConcreteFusionCategories §4.1 (R03); G-extension obstruction theory → FusionExtensionsAndBrauerPicard; equivariantization → TensorGroupActionsAndEquivariantization; nothing else shared.

Source independence: 14 passages compared with 4 sources (EGNO, ENO 2011, ENO 2005, Ostrik), none shared; largest share EGNO, 14 of 14 located source lines; contents compared with EGNO Chapter 9: independent (§9.14 is split over 1.2, 2.1 and 2.4, §9.16 over four sections, rank two is not from that chapter; the order 0 → 1 → 2 is forced by the *Needs* of 2.1–2.3 on 0.2, 1.1, 1.2).

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2017, and Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras; README References and the texts read.

## Not verifiable

- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2.
- DGNO Theorem 4.8, to which EGNO defers the proof of Proposition 9.13.8: not opened.

## Source issues

- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2017), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says the EGNO locators "were checked against existing index summaries" and that this "is not a complete original-source audit"; the README cites EGNO for every located statement (14 Source lines).
