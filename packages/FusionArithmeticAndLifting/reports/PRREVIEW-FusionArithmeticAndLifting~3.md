# Review of FusionArithmeticAndLifting (pull request #6418 at 0ea6730)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review are repaired and the repairs introduce no new defect. Lagrangian subcategories are now Tannakian, with the Ising centre as a negative control; the strong Frobenius property cites the paper that proves it; group-theoreticalness is taken from ConcreteFusionCategories §4.1; and `Suggested.lean` states the two Hopf headlines and elaborates with `sorry` as the only warning. There is one small correction and two format notes, none blocking, and one fact for the human reviewers.

## C01 — In 3.3, "a lifted F" reads as if F were already a lift, which is the conclusion

The new paragraph of 3.3 (line 130) says "prove that a lifted F:Ĉ₁→Ĉ₂ with F̂₂∘F≅F̂₁ descends to F₀", and the same for the other orientation. In Etingof's Theorems 5.4 and 5.5 the functor F is an arbitrary tensor functor between the characteristic-zero lifts Ĉ₁ and Ĉ₂; that it is isomorphic to the lift of some F₀ is what is proved. A reader who takes "lifted F" literally has nothing left to prove. The same sentence says "functors F_i" where the theorems need tensor functors.

Would read correctly as: "for tensor functors F_i:C_i→D, prove that every tensor functor F:Ĉ₁→Ĉ₂ with F̂₂∘F≅F̂₁ is isomorphic to F̂₀ for a tensor functor F₀:C₁→C₂ with F₂∘F₀≅F₁", and likewise for Theorem 5.5.

## N01 — The Lean names and the README do not meet

The README names neither `kacZhu` nor `etingofGelaki`, so a reader of 2.4 or 4.1 cannot tell which sentence the Lean file tests; naming each in its section would do. `kacZhu` concludes that an isomorphism exists (there is no canonical one: it depends on a generator of the group-likes), and the project's convention for such a statement is a name beginning `nonempty_`.

## N02 — The Tau Ceti declaration is cited without its namespace

The *Needs* lines of 2.2 and 2.3 and the supplier contracts write `isSolvable_of_card_eq_prime_pow_mul_prime_pow`; the declaration is `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` (`TauCeti/RepresentationTheory/CharacterTable/Solvable.lean`).

## Previous findings

- R01 — repaired: Conventions now say "A Lagrangian subcategory is Tannakian and equals its centralizer in a nondegenerate braided fusion category"; 1.1 carries the Z(Ising) Check, which I recomputed (below).
- R02 — repaired: 0.3 cites "EGNO Remark 9.8.2 for weak integrality; Etingof–Nikshych–Ostrik … Definition 1.4, Theorem 1.5 and §6 for the normalized strong Frobenius property".
- R03 — repaired: 0.2 opens "Use the group-theoretical predicate and its pointed Morita characterization from ConcreteFusionCategories §4.1" and lists §4.1 in its *Needs*; that section on main states both.
- R04 — repaired: `Suggested.lean` states `kacZhu` (2.4) and `etingofGelaki` (4.1); its docstring names Burnside, group-theoretical, strong Frobenius and Witt lifting as not statable and what each lacks. It elaborates; no one-tactic closure.
- C01 — repaired: 2.2 and 2.3 name the finite-group Burnside theorem of Tau Ceti; 1.1 adds TensorGroupActionsAndEquivariantization §3.2 (namespace: N02).
- C02 — repaired: 2.1 adds Corollary 9.14.16; 3.2–3.3 cite ENO 2005 Theorem 9.3 and Corollary 9.4 and Etingof Theorems 4.1, 5.4–5.5; 2.5 cites Ostrik's Main Theorem; Ostrik and Zhu are in the References.
- N01 — repaired: six `### From …` entries cover all fifteen supplier roadmaps, Mathlib and Tau Ceti with section numbers; each agrees with the *Needs* lines.
- Question (pseudo-unitarity over ℂ) — answered: 0.3 now plans a finitely generated field of definition with an embedding into ℂ and descent, and uses the pseudo-unitarity target that BraidedFusionAndModularData §4.2 states over ℂ.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Lagrangian subcategory; 1.1 iff | Z(Ising); Z(Vec_{C₂}) | Z(Ising): D=⟨ψ⊠1,1⊠ψ⟩, θ(ψ⊠1)=−1, so not Tannakian, no counterexample left; toric code {1,e} Tannakian, FPdim 2=√4 | true (EGNO 9.13.4–9.13.5) | none |
| 1.1 Check | Z(Ising)=Ising⊠Ising^rev | invertibles 2·2=4; FPdim(D′)=16/4=4, D⊆D′; fermion ψ⊠1; σ⊠1 has FPdim √2, Z(Vec_G^ω) integral | Check true | none |
| Conventions, Lagrangian algebra | Z(Vec_{C₂}), A=1⊕e | FPdim(A)=2, 2²=4=FPdim(C) | sound | none |
| 0.3 strong Frobenius locator | M=C=Rep(S₃) | Σ dim²=1+1+4=6; 6/1, 6/1, 6/2 integers; ENO 2011 Def. 1.4, Thm 1.5 | sound | none |
| 0.3 field of definition | k=Q̄; k of transcendence degree > continuum | finitely many coefficients generate a countable field, which embeds in ℂ whatever k is; split model over it has the same fusion rules, so FPdim preserved | sound | none |
| 3.3 faithfulness (Etingof Thm 4.1, 5.4, 5.5) | D=Vec_k; F₁ not surjective in 5.5 | D=Vec recovers the Hopf case (Thm 3.7); 5.5 keeps "F₁ surjective", as README; Remark 5.6: general F open, README asserts none | matches source | C01 (wording) |
| `kacZhu` (2.4) | p=2; Taft algebras | dim 2: only k[C₂]; Taft has dim n², never prime; `Multiplicative (ZMod p)` is a group, order p | sound; not closed by `simp`, `rfl`, `aesop` | N01 |
| `etingofGelaki` (4.1) | k[C_p], char p; k[G], p∤\|G\| | first: not semisimple, excluded; second: S²=id, finrank=\|G\|≠0 in k; `ConvolutionDual k H` = `WithConv (Module.Dual k H)` | sound; not closed by one tactic | N01 |

The rows of the previous review, of `44006b4`, stand for the untouched statements (0.1, 0.2 closures, 1.2, 2.1–2.3, 2.5, 3.1–3.2).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ConcreteFusionCategories §4.1 | yes (main) | yes | "group-theoretical iff … equivalently Morita equivalent to a pointed category" |
| 0.2 | TensorMoritaAndCentres §§2.1–2.2, 3.1–3.2 | yes (main) | yes | unchanged |
| 0.2 | TensorGroupActionsAndEquivariantization §§1.1–1.3 | yes (main) | yes | unchanged |
| 0.2 | FusionExtensionsAndBrauerPicard §2.1 | yes (main) | yes | unchanged |
| 0.3 | BasedRingsAndFusionGradings §§2.1, 3.3, 4.1–4.2 | yes (this pull request) | yes | headings at this head: regular dimension rays, square classes, trace, codegrees |
| 0.3 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1–2.2 | yes | yes | |
| 0.3 | BraidedFusionAndModularData §4.2 | yes (this pull request) | yes | "Over ℂ prove that a weakly integral fusion category is pseudo-unitary" |
| 1.1 | TensorMoritaAndCentres §§3.1–3.3 | yes (main) | yes | |
| 1.1 | BraidedFusionAndModularData §§0.1, 1.2, 2.3 | yes | yes | |
| 1.1 | ConcreteFusionCategories §§0.1–0.2, 1.1–1.3 | yes (main) | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes (main) | yes | §3.2 is the de-equivariantization with its grading |
| 2.1 | ConcreteFusionCategories §§0.1–0.2, 3.1–3.2 | yes (main) | yes | pointed carriers `Vec_G^ω` and their functors; Tambara–Yamagami construction and classification, which give the Ising case at p = 2 |
| 2.1 | BraidedFusionAndModularData §§0.3, 4.2 | yes (this pull request) | yes | projective centralizers; centralizer dimension formulas for the centre argument |
| 2.2 | BraidedFusionAndModularData §§0.3, 1.1–1.2, 4.2 | yes | yes | §4.2: projective centralization or zero S-entry |
| 2.2 | PivotalSpherical §§6.3, 6.9 | yes (main) | yes | §6.3 over ℂ; the descent is now 0.3 |
| 2.2 | TannakianCategories §4.4 | yes (main) | yes | |
| 2.2 | BasedRingsAndFusionGradings §4.2 | yes | yes | |
| 2.3 | TensorMoritaAndCentres §§2.2, 3.1–3.2 | yes (main) | yes | |
| 2.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes (main) | yes | |
| 2.5 | PresentationsOfMonoidalCategories §§0.1, 1.1–1.3, 3.1–3.3, 5.1–5.3 | yes (main) | yes | F-symbols, the model, gauge classification, the rigidity criterion |
| 2.5 | ConcreteFusionCategories §§0.1–0.2 | yes (main) | yes | the two pointed cyclic categories at n = 0 |
| 2.5 | PivotalSpherical §§6.7–6.9 | yes (main) | yes | Radford isomorphism, pivotalization, nonvanishing in characteristic zero |
| 2.5 | BraidedFusionAndModularData §4.1 | yes (this pull request) | yes | twists of a ribbon fusion category in characteristic zero are roots of unity |
| 3.2 | OcneanuRigidity §§3.1–3.4, 4.1–4.3, 5.4–5.7 | yes (main) | yes | §4.1 gives the vanishing for separable fusion categories over any field, which covers nonzero global dimension in characteristic p |
| 3.3 | OcneanuRigidity §§4.1–4.3, 6.1–6.6 | yes (main) | yes | §4.2 vanishing for monoidal functors; Layer 6 module-symbol models and their formal rigidity |

- Source locators checked against the text: 3 in Etingof, arXiv:1704.07855v1 (Theorem 4.1 at Etingof2018 line 466, Theorem 5.4 at line 816, Theorem 5.5 at line 845; Remark 5.6 at line 864); the EGNO, ENO 2005, ENO 2011 and Ostrik locators the repair adds are those verified in the previous review.
- Library declarations opened at the pin: `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` (`TauCeti/RepresentationTheory/CharacterTable/Solvable.lean`), `TauCeti.ConvolutionDual` (`TauCeti/Algebra/HopfAlgebra/FiniteDual/Basic.lean`), `antipode_antipode` of `TauCeti/Algebra/HopfAlgebra/Antipode.lean` (special cases only, no match for 4.1).
- Cross-roadmap citations resolved: 25 rows above; the six supplier-contract entries were compared with the *Needs* lines section by section.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else; `#check @name` on both declarations gives the types the README states (no binder lost). One-tactic probe on a copy: `simp`, `rfl`, `infer_instance`, `aesop` close neither.
- Dependency check: `depcheck: 35 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Automatic checks: the one hit, on the name of a theorem that concludes `Nonempty` of an isomorphism, is N01. Changes outside the folder are the pull request's seven other roadmap folders.
- The pull request's text: the description quoted to me names an older revision head; the description as it stands on the pull request no longer does, the folder is identical at the later head, and its count of 59 numbered sections for the five new roadmaps is right (11+13+11+14+10). Nothing about this folder is contradicted or left unstated.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction (and BraidedFusionAndModularData, DistinguishedObjectsAndQuasiHopfIntegrals of this pull request); group-theoretical categories → ConcreteFusionCategories §4.1, now cited; pseudo-unitarity of weakly integral categories → BraidedFusionAndModularData §4.2, cited; Hopf trace criterion → DistinguishedObjectsAndQuasiHopfIntegrals §4.2, cited; nothing else shared.

Source independence: changed passages only; 5 passages compared with 3 sources (Etingof 2018, ENO 2011, EGNO), none shared beyond the formulas of Theorems 5.4–5.5; largest share EGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, and Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras; README References and the texts read.

## Not verifiable

- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2.
- Etingof 2018 as published in Algebra & Number Theory: I read arXiv version 1, which the README links; whether the published theorem numbers 4.1, 5.4, 5.5 agree was not checked.

## Source issues

- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2018), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says its validation is "not complete mathematical or original-source review" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
