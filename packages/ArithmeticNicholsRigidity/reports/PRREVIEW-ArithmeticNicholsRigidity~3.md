# Review of ArithmeticNicholsRigidity (pull request #6841 at d1d4e21)
**Verdict:** needs changes

**Summary.** Needs changes: one finding. The Nichols–Zoeller freeness theorem, which sections 0.2, 3.4, 4.1 and 4.3 rest on, is planned here only as a clause without a statement, and a second open roadmap (TensorCategorySemisimplificationFunctoriality §4.3) states it as a target it owns, so the theorem has two owners and no citable statement in this one. All three findings of the previous review are repaired, and the 19 sections were compared again with the source and agree with it. There are four small corrections and one format note, none blocking; one fact about the main source's publication status is left for the human reviewers.

## R01 (P2) — The Hopf freeness theorem is planned here without a statement, and another open roadmap owns the same theorem

Section 0.2 (line 30) ends its divisibility argument with "include the required finite-dimensional Hopf freeness theorem", and the contract "From Mathlib and Tau Ceti" (line 236) lists "Finite Hopf freeness" among the "explicit prerequisites of the rigidity proofs"; the References cite Nichols–Zoeller for it. So this roadmap plans to prove the theorem, but nowhere says what it is: no Hopf algebra, no subalgebra, no conclusion. It is used four times: for `dim B(W) ∣ dim R` in 0.2, for the inclusion `B(E)#k⟨g⟩ ⊆ B(V)#kG` in 3.4, for `|G| ∣ dim H` in 4.1 and for `dim H' ∣ dim H` in 4.3.

The open roadmap TensorCategorySemisimplificationFunctoriality (pull request #7028, `TauCetiRoadmap/TensorCategorySemisimplificationFunctoriality/README.md`, §4.3, line 375) states the same theorem and claims it: "First prove the Nichols–Zoeller freeness theorem as a target owned here: for a finite-dimensional Hopf algebra H over a field k and a Hopf subalgebra K, both the left and right K-modules H are free". No roadmap on main states it, and neither of the two cites the other, so two open pull requests each build it.

Smallest change, one of two. This roadmap already has its place in the merge order and the other does not, so the natural owner is this one: state the theorem as a numbered section at the end of Layer 0 (H a finite-dimensional Hopf algebra over a field, K a Hopf subalgebra; H is free as a left and as a right K-module, so `dim K ∣ dim H`; for a quotient Hopf algebra the divisibility follows through the dual), with a sentence saying that it belongs to general finite-dimensional Hopf algebra theory, and cite that section from the `*Needs:*` of 0.2, 3.4, 4.1 and 4.3; the other roadmap then cites it. Or cite TensorCategorySemisimplificationFunctoriality §4.3 in those four `*Needs:*` lines and remove the clause from 0.2 and from the contract.

## C01 — Sections 2.3 and 2.4 apply the transfer of 1.2 without the algebraic closure under which 1.2 is stated

The Conventions (line 13) let k be any extension of the residue field, and 2.3 (line 90) says "For any first kernel in characteristic p with p∤dim R use §§0.2 and 1.2 to put its weights in E(V_K)"; 2.4 inherits this. Section 1.2 is stated for an algebraically closed field, and the source's Theorems 4.6 and 4.7 and Corollary 4.8 assume an algebraically closed extension. The statements are still true for every extension of the residue field, because the residue field already contains the m-th roots of unity and Nichols algebras, first kernels and dimensions commute with field extension; but an implementer following the cited route is stopped at 1.2. Either add "k algebraically closed" to 2.3 and 2.4, or add one sentence reducing to the algebraic closure (NicholsObstructionsAndIntegralReduction §0.2 has the field-extension statement).

## C02 — The relation numbers (48), (54), (63), (64), (65) in 2.3 are Angiono's, not the source's

Section 2.3 (line 90) says "Include X's appendix refinements for relations (48), (54), (63), (64), (65)". X has no equations with these numbers; they are the relations of Angiono's Theorem 3.1 (numbering of arXiv:1104.0268v4), which X's Appendix A treats. Write "relations (48), (54), (63), (64), (65) of Angiono, Theorem 3.1".

## C03 — "divisibility of irreducible degrees by the group order" in 3.4 reads the wrong way round

Section 3.4 (line 145) says "Transfer the characteristic-zero divisibility of irreducible degrees by the group order". Read literally this says that the group order divides the degrees. What is used, and what RepresentationTheory.CharacterTheory §4.3 states, is `χ(1) ∣ |G|`; the next sentence ("is odd by degree divisibility") shows that this is meant. Write "the fact that irreducible degrees divide the group order".

## C04 — The description says the repair touches three roadmap folders; the head changes two

The description says "The repair touches three roadmap folders" and then lists ArithmeticNicholsRigidity twice and HochschildHomologyAndHKR. At this head the pull request changes `TauCetiRoadmap/ArithmeticNicholsRigidity/`, `TauCetiRoadmap/HochschildHomologyAndHKR/` and one fingerprint record; RepresentationTheory.CharacterTheory is no longer changed (its sections 4.3 and 4.5 are cited as they are on main). Write "two roadmap folders".

## N01 — `IsPointed` is declared in `Suggested.lean` and not mentioned in the README

The README never says how pointedness is expressed in the Lean file. One clause in 4.1 would do: "pointedness is stated as: every nonzero subcoalgebra contains a group-like element (`IsPointed`)", which for a coalgebra over a field is equivalent to every simple subcoalgebra being one-dimensional.

## Earlier findings

- R01 of the previous review (algebraic closure missing in 3.2, 3.3, 4.3, 5.2): repaired. Line 116 "Let k be algebraically closed with |G|1_k≠0"; line 137 the same; line 171 "Over an algebraically closed field k of characteristic p>0"; line 189 the same.
- R02 (two inputs cited to sections that do not state them): repaired. The `*Needs:*` of 3.2, 3.3 and 3.4 now cite NicholsObstructionsAndIntegralReduction §2.2, which states the bound `min≤2`, `max≤4`; 1.3 cites its §0.2 "(degreewise symmetrizer kernels in arbitrary characteristic)"; the contract for the diagonal roadmap no longer lists quantum symmetrizers.
- R03 (the odd-order generation theorem absent from `Suggested.lean`): repaired. `pointed_generation_odd` is stated, with `IsPointed`; the docstring names the rigidity and cocycle headlines as not statable and what each lacks.
- C01 (CharacterTheory §4.7 against §4.8): settled differently and correctly. No section is added to CharacterTheory; 3.4 cites ModularCharactersAndBlocks §§1.1, 2.3–2.4, 4.2 and CharacterTheory §§4.3, 4.5, which state what is used.
- C02 (`S(G)` undefined): repaired; 4.3 uses `S_odd(G)` and 3.1 introduces `S(G,d)`.
- C03 (TeX labels as locators): repaired; every `Source:` line gives printed numbers, all checked below.
- C04 (two one-step declarations): repaired; both are gone.
- C05 (constructions worded as owned): repaired; 0.2 and 4.1 say "Extend DiagonalNicholsAlgebrasAndPointedGeneration §3.1 / §3.3", 4.1 takes the diagram "from CoalgebraFiltrationsAndChevalley §3.2", 4.2 cites its §3.3.
- C06 (root-system theorems uncited): repaired; 1.2 names Heckenberger–Schneider Theorems 6.7, 7.2, 7.3 and the semisimplicity it uses; Graña is in the References.
- N01 (process wording): repaired.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 trace identity (X Lemma 2.2) | `UX=XU+G_g`, `G_gX=qXG_g`; q=1 | `TX−q⁻¹XT=1`; q=1: `0=tr(1)=(dim R)1_k`; X line 269–288 | agrees | none |
| 0.1 characteristic zero | N=2, q=−1 | `[M]_{q⁻¹}=0` forces `N∣M`; `g^N·r^N=q^{N²}r^N=r^N`, so `r^N=0` | agrees | none |
| 0.2 first kernel, bound, divisibility (X (2.1), (2.2), Lemma 2.1, (2.4)) | top degree h; `W=V⊕E_n` | `J(h+1)=T^{h+1}` gives `n≤h+1`; `dim B(W)∣dim gr U=dim U∣dim R` by freeness | agrees | R01 |
| 0.3 twist criterion (X (2.5), Lemma 2.3, Thm 2.4, Cor. 2.5, (A.1)) | `Θ_V=q`; rank one | `Θ⁻¹S²=q⁻ⁿ` on R(n); primitives `Θr=qⁿr`; `q_ρρ=∏q_ii^{a_i}` | agrees | none |
| 1.1 localized model (X Prop. 3.1) | minors of `μ_n` (1≤n≤h), `Δ̄_n` (2≤n≤h) | residue fibre generated in degree 1 with `P=B(1)`, hence Nichols | agrees | none |
| 1.2 transfer (X Prop. 4.3, (4.5), (4.6)) | q=(1) in characteristic p; constant q of order N | q=1: `dim B_k=p`, `B_ℂ` infinite, both sides false; `dim=∏N_β`, `N_β∣m`, `p∤m` | agrees | none |
| 1.3 cyclotomic model (X (4.8), Prop. 4.4) | equal rank b at generic and residue point | b-minor a unit in D, larger minors 0: Smith form `diag(I_b,0)`, kernel commutes with reduction | agrees | none |
| 2.1 cochains, dual twist, projector (X (3.1), (3.2), Prop. 3.2, (3.4), (3.6)) | `f∈(X_g)*` | degree g⁻¹; `(g⁻¹·f)(x)=f(g·x)`; `Θ^j(x_g)=g^j·x_g`, `Θ^m=1`, `e²=e` | agrees | none |
| 2.2 HH³ torsion (X Thm 4.1, (4.1), (4.2), Cor. 4.2) | D→D by a uniformizer | `Hⁿ=0`, `Hⁿ⁺¹=κ`, reduced `Hⁿ=κ=Tor₁`; `(1−e)HH²_D` torsion-free, generic fibre 0 | agrees | none |
| 2.3 admissible weights (X Prop. 4.5, App. A, Thm 4.6, (4.12)) | weight γ of `r∈E_n`; non-closed k | `dim B(kr)∣dim R` gives `χ(g)≠1`; `γ*=(g⁻¹,χ⁻¹)`; true over any k/κ by base change | agrees | C01, C02 |
| 2.4 exceptional set (X (4.13), (4.14), Thm 4.7, Cor. 4.8) | finitely generated torsion over Dedekind O | annihilated by a nonzero ideal; finitely many primes; degrees 2..h+1 | agrees | C01 |
| 3.1 bounded uniformity (X Thm 1.1 and proof) | at most d weights in `G×Ĝ` | finite list; `dim B(V)∣dim R`, so generic model is on the list | agrees | none |
| 3.2 relative rigidity (X Prop. 2.6, Lemmas 5.1–5.2, Cor. 5.3) | monodromy on `v_h⊗e_g` | `(hgh⁻¹)·v_h⊗h·e_g`; identity forces `hg=gh`; centerless: `supp E_n=1`, q=1 | agrees | none |
| 3.3 structural (X Thm 5.4, (5.2)–(5.4)) | G abelian; relation mapping to `k_χ^g` | `C=G` gives `S(G,r)⊆S_str(G,r)`; `χ(g)=aⁿ=bⁿ`, `ab=1`, `χ(g)²=1` | agrees | none |
| 3.4 odd order (X Lemma 5.5, Thm 5.6; Graña Prop. 3.2) | constant q of order N=3, N≥5; `G=C₃` | `−a_ij=N−2`; N=3 rank 3 affine, N≥5 rank 2 infinite; bound `8≤18`; class size odd, ≠3 | agrees | C03, R01 |
| 4.1 graded dual, generation (X Thm 1.2, Lemma 6.1, Cor. 6.2–6.5) | `p∤dim H`; trivial G | `|G|∣dim H`, `dim Q*=dim H/|G|`; G=1: connected, `dim=pⁿ`, so H=k | agrees | R01 |
| 4.2 fibre functor (X Cor. 6.6; EGNO Prop. 5.11.9, 4.5.7) | EGNO lines 5669, 3944, 5013 | generation ⇔ tensor generation by length-2 objects; `FPdim(C)=dim H` | agrees | none |
| 4.3 selected skew primitives (X Cor. 6.7) | G odd abelian | `S(1)=V'`, `dim S=dim H'/|G|`; `S_odd(G)⊇S(G,2|G|²)` | agrees | R01 |
| 5.1 specialization (X Lemma B.1) | constructible set in Spec A missing the generic point | finite; nonempty finite-type fibre over closed k has a k-point | agrees | none |
| 5.2 cocycle consequence (X Cor. 6.8) | `d_G=2|G|²` | `S_def(G)⊇S_odd(G)`; finitely many models, finitely many excluded primes | agrees | none |
| `pointed_generation_odd` | README 3.4 with 4.1; elaborated type | G finite odd; finite S; k closed, `CharP k p`; pointed, `G(H)≃G`, `p∤dim` ⟹ adjoin = ⊤ | README = Lean = X Thm 1.2 | none |
| `IsPointed` | group algebra; simple subcoalgebra D | D contains group-like g, `kg⊆D` nonzero subcoalgebra, so `D=kg`; converse via a simple subcoalgebra | the usual notion | N01 |
| Worked examples 1–4 | `k[x]/(x^{p²})`; q=−1; D→D; exterior lines | dim p², divisible by p; `k[x]/(x²)`; Tor₁ class; dim `2^r`, prime to odd p | all true | none |

Supplier citations of the roadmap's sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes | Yetter–Drinfeld category |
| 0.1 | CoalgebraFiltrationsAndChevalley §3.1 | yes (open) | yes | `T(V)`, `B(V)` |
| 0.2 | CoalgebraFiltrationsAndChevalley §§3.1, 3.3 | yes | yes | |
| 0.2 | DiagonalNicholsAlgebrasAndPointedGeneration §3.1 | yes (open) | yes | diagonal form, extended here |
| 0.2 | NonsymmetricTannakaReconstruction §§2.4, 5.4 | yes | yes | duals, bosonization |
| 0.3 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 1.1 | NicholsObstructionsAndIntegralReduction §3.1 | yes (open) | yes | projective orders |
| 1.2 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–0.3, 1.1–1.3 | yes | yes | characteristic-zero side |
| 1.2 | NicholsObstructionsAndIntegralReduction §§0.1–0.2, 2.1 | yes | yes | reflections in every characteristic |
| 1.3 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.3, 1.1 | yes | yes | generic fibre |
| 1.3 | NicholsObstructionsAndIntegralReduction §0.2 | yes | yes | `ker(Ω_n)` in every characteristic |
| 2.1 | HochschildHomologyAndHKR §§1.2, 2.2, 10.1–10.3 | yes (this pull request) | yes | |
| 2.2 | HochschildHomologyAndHKR §§10.1–10.2 | yes | yes | torsion-free HH², universal coefficients |
| 2.3 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.3, 3.1–3.2 | yes | yes | relation family, exclusions |
| 2.3 | HochschildHomologyAndHKR §§10.1–10.3 | yes | yes | |
| 2.4 | HochschildHomologyAndHKR §10.2 | yes | yes | finite torsion support |
| 3.2 | NicholsObstructionsAndIntegralReduction §§0.2, 2.1–2.2 | yes | yes | §2.2 states the bound |
| 3.3 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1, 3.2 | yes | yes | characteristic-zero rigidity of D |
| 3.3 | NicholsObstructionsAndIntegralReduction §§0.2, 2.2 | yes | yes | |
| 3.4 | NicholsObstructionsAndIntegralReduction §§2.1–2.2 | yes | yes | |
| 3.4 | RepresentationTheory.ModularCharactersAndBlocks §§1.1, 2.3–2.4, 4.2 | yes (main) | yes | §2.4: dimension-preserving bijection when `p∤|G|` |
| 3.4 | RepresentationTheory.CharacterTheory §§4.3, 4.5 | yes (main) | yes | `χ(1)∣|G|`; cyclotomic splitting |
| 4.1 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1–3.3 | yes | yes | |
| 4.1 | DiagonalNicholsAlgebrasAndPointedGeneration §3.3 | yes | yes | abelian form, extended here |
| 4.1 | NonsymmetricTannakaReconstruction §§2.4, 5.4 | yes | yes | |
| 4.2 | NonsymmetricTannakaReconstruction §§2.2–2.4, 6.2–6.4 | yes | yes | |
| 4.2 | CoalgebraFiltrationsAndChevalley §§0.1, 1.1, 3.3 | yes | yes | §3.3: tensor-category form |
| 4.2 | FiniteTensorAndExactModuleCategories §0.5 | yes (main) | yes | FPdim |
| 4.3 | CoalgebraFiltrationsAndChevalley §1.1 | yes | yes | |
| 5.1 | PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3 | yes (open) | yes | `L≅(B(V)#H)_σ`, closed characteristic zero |
| 5.1 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1 | yes | yes | |
| 5.1 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | cocycle twist |
| 5.2 | NonsymmetricTannakaReconstruction §§4.2, 7.1–7.2 | yes | yes | bi-Galois equivalence |

- Source locators checked against the text: all 19 `Source:` lines of X (about 50 numbered statements and equations, X lines 56–1259); Heckenberger–Schneider Theorems 6.7, 7.2, 7.3 (HS lines 1082, 1202, 1253, arXiv numbering); Graña Proposition 3.2 (Grana line 549, arXiv numbering); EGNO Propositions 5.11.9 and 4.5.7 (EGNO lines 5669, 3944).
- Library declarations opened at the pins: `TauCeti.Subcoalgebra` (`TauCeti/Algebra/Coalgebra/Subcoalgebra/Basic.lean`), `IsGroupLikeElem` (`Mathlib/RingTheory/Coalgebra/GroupLike.lean`), `Coalgebra.IsSkewPrimitiveElem` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`), `PrimeSpectrum.isConstructible_comap_image` (`Mathlib/RingTheory/Spectrum/Prime/Chevalley.lean`). No Nichols, Yetter–Drinfeld, coradical or pointedness declaration at either pin.
- Cross-roadmap citations resolved: 33 (table above), on main or at the open heads of the four suppliers and of this pull request.
- Dependency check: `depcheck: 152 roadmaps, 786 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the four open suppliers read at their heads. No change outside the two roadmap folders and the fingerprint record.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (one). Elaborated types of both declarations compared with the README: nothing dropped. One-tactic probe decided by reading: the theorem is the headline and cannot close; `IsPointed` has a real body.
- Downstream use: odd-order generation (X Theorem 1.2, first half; stated in Lean), 7 clauses: G finite odd → Mathlib; finite set `S_odd(G)` → 3.4 via 3.3, 3.1, 2.4; k closed of characteristic p → Mathlib; H finite-dimensional pointed → CoalgebraFiltrationsAndChevalley §1.1 (`IsPointed` in Lean); `G(H)≃G` → Mathlib `GroupLike`; `p∤dim H` → Mathlib; generation → 4.1 with CoalgebraFiltrationsAndChevalley §3.3.
- Downstream use: bounded abelian rigidity (X Theorem 1.1), 6 clauses: G finite abelian, d → Mathlib; `S(G,d)` → 3.1 via 2.4; k closed → Mathlib; V with `dim V≤d` → NonsymmetricTannakaReconstruction §5.4; R finite pre-Nichols, `p∤dim R` → Conventions, CoalgebraFiltrationsAndChevalley §3.1; `R≅B(V)` → 3.1. Cocycle deformation (X Corollary 6.8), 5 clauses: G odd abelian → Mathlib; `S_def(G)` → 5.2 with 5.1; H as above; `gr H` → CoalgebraFiltrationsAndChevalley §3.2; `H≅(gr H)_σ` → 5.2 with NonsymmetricTannakaReconstruction §4.2.
- Filed text: none found.

Overlap check: read PrincipalDiagonalHopfLiftings, DiagonalNicholsAlgebrasAndPointedGeneration, OddOrderNicholsSupport, NicholsObstructionsAndIntegralReduction, NonsymmetricTannakaReconstruction, TensorCategorySemisimplificationFunctoriality; Nichols–Zoeller freeness: owned by this roadmap (0.2) and by TensorCategorySemisimplificationFunctoriality §4.3, no single owner (R01); first-kernel primitivity and the graded-dual comparison: DiagonalNicholsAlgebrasAndPointedGeneration §§3.1, 3.3 own the diagonal and abelian forms, this roadmap the form over a finite group; the rank-two bound: NicholsObstructionsAndIntegralReduction §2.2; integral symmetrizer orders: NicholsObstructionsAndIntegralReduction §3.2 claims no equality of fibres, 1.3 here proves it for cyclotomic diagonal data; commuting support in characteristic zero: OddOrderNicholsSupport §4.1, distinct from 3.4.

Source independence: 24 passages compared with 4 sources (X, Heckenberger–Schneider, Graña, EGNO), none shared; largest share X, 19 of 19 `Source:` lines (about 50 of 56 locators); contents compared with X: independent (Layer 1 joins Proposition 3.1 of §3 with Propositions 4.3–4.4 of §4.2; Layer 3 joins Proposition 2.6 of §2, the proof of Theorem 1.1 in §4.3 and §5; Layer 5 joins Appendix B with Corollary 6.8).

Research link: The headline targets are the theorems of Xiong (arXiv 2026) on the Andruskiewitsch–Schneider generation conjecture in positive characteristic, continuing Angiono (2013), Angiono–García Iglesias (2019) and Andruskiewitsch–Heckenberger–Vendramin (2024), and the pointed case of the tensor-generation conjecture of EGNO §5.11; rests on X's introduction and EGNO, both read.

Scope: mainstream mathematics — headline targets are in Xiong, arXiv:2610.25242v1 (18 Oct 2026), an unpublished preprint, counted with refereed literature stating its notions: Angiono, J. Reine Angew. Math. 683 (2013); Angiono–García Iglesias, Selecta Math. 25 (2019); EGNO, AMS 2015. Venues read in X's bibliography and EGNO's text; no author matches the pull request's author.

## Not verifiable

- The freeness step in the characteristic-zero half of 0.1: X takes it from Xiong, arXiv:2609.29853, Theorem 3.1, not opened; checked here only for N=2.
- Angiono's Lemmas 4.2–4.12, Heckenberger's tables and the Andruskiewitsch–Angiono presentations used in X's Appendix A (README 2.3): not opened; the weight formula (A.1) and the logic of the appendix were checked.
- The published numbering of Heckenberger–Schneider (Proc. Lond. Math. Soc. 101) and of Graña (Contemp. Math. 267): the arXiv versions were read, and the README cites the published ones.
- Heckenberger–Vendramin Theorem 2.1, Angiono–García Iglesias Corollary 1.2, Nichols–Zoeller, Weibel: cited through X or the suppliers, not opened.

Automatic checks set aside as false positives: the word "catalogue" in the supplier contract for the diagonal roadmap ("the full relation catalogue") is ordinary English for that roadmap's relation family, not process residue.

## Source issues

- none

## For the human reviewers

- Licence: the source carrying every headline target, arXiv:2610.25242v1, is a single-author preprint dated 18 October 2026 with no journal reference; its Lemma 2.2 relies on the same author's preprint arXiv:2609.29853 (README lines 14 and 240).
