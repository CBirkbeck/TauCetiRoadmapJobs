# Review of ClassicalArithmeticCompletion (pull request #9796 at 1a49267)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `ce70b86`. The change adds one section, §5.26 (a presentation of the ray class group from class-group, unit and residue–sign data, the enumeration of abelian extensions of conductor dividing 𝔪, and the completeness conditions on that data), at the end of Layer 5. I recomputed its exact sequence, the presentation, the subgroup–extension and character bijections, the conductor criterion, the three completeness conditions and all ten Checks, and opened both supplier citations and the library declarations it relies on. Nothing in it is false or unsupported. Accepted with no finding: two small corrections (the section re-derives facts the pinned Tau Ceti states, and one sentence of (b) names no theorem) and three format notes. One question is left for a human: the section's only source (Neukirch) could not be read legally, so its wording was not compared with it.

## C01 — §5.26 re-derives facts the pinned Tau Ceti states, and its route to the conductor criterion uses one it does not name

An implementer following the *Needs:* line (line 11295) would prove again, from the Chinese remainder theorem and weak approximation, that α ↦ (residue, signs) is surjective. They would also not be pointed to the compatibility that the last sentence of the route needs. At the Tau Ceti pin:

- `TauCeti.GlobalNumberFields.residueSignHom_surjective` (`NumberTheory/NumberField/Global/RayClass/CongruenceQuotient.lean`) is that surjectivity onto `(𝓞_K/𝔪_0)^× × (𝔪_∞ → ℤ^×)`.
- `mulExact_unitsResidueSignHom_residueSignRayClass`, `mulExact_residueSignRayClass_rayClassToClassGroup` and `rayClassToClassGroup_surjective` (`RayClass/Exact.lean`) are the exact sequence of line 11246. They are the declarations that realise the GlobalNumberFields Layer 2 item the *Needs:* line cites.
- The route's "If the subgroup contains the kernel for `𝔫`, the extension lies in the ray class field of `𝔫`, and conversely" (line 11278) needs restriction from the ray class field of 𝔪 to that of 𝔫 to match `Cl_𝔪(K) → Cl_𝔫(K)`. That is `TauCeti.ClassFieldTheory.restrictNormalHom_rayClassArtinEquiv` (`ClassFields/Tower.lean`), which is not one of the three inputs the route takes from ClassFieldTheory §13.1.
- "Conductor dividing 𝔪" is `isAdmissibleModulus_iff_le_rayClassField` read through `isAdmissibleModulus_iff_abelianConductor_dvd` (`Global/AdmissibleModulus/Basic.lean`).

Would name these at the two sentences and on the *Needs:* line, where they could replace `Ideal.quotientInfRingEquivPiQuotient` and weak approximation. No statement changes.

## C02 — One sentence of (b) asserts a theorem without saying which

Line 11254 reads "From a presentation with diagonal relation matrix this set is listed by a finite search, and completeness of the list is a theorem." It names no theorem, and "listed by a finite search" describes a procedure rather than a fact, so a reader cannot tell what is claimed beyond finiteness. Would write "Since `Cl_𝔪(K)` is finite, both sets are finite", or state the theorem meant.

## N01 — The README's lists do not record what §5.26 uses

- `## Exact supplier contracts` names GlobalNumberFields only for Layers 4–9, and its ClassFieldTheory Layer 13 entry gives only Kronecker–Weber. Neither lists the ray class group, the exact sequence or the ray class field interface that §5.26 uses.
- Layer 5's Dependencies (from line 11301) lacks §5.26's library and roadmap inputs.
- `## References` has no entry for Neukirch, whereas the other sections of the layer link their sources to that list.

## N02 — A Tau Ceti name on the *Needs:* line of §5.26 lacks its namespace

`weakApproximation_denseRange` is `TauCeti.GlobalNumberFields.weakApproximation_denseRange` (`NumberTheory/NumberField/Global/Approximation/Weak.lean`).

## N03 — The completeness conditions are written as instructions

Lines 11257–11273 use instructions such as "verify `A = RC`", "Apply one of them" and "the list … is verified to be complete". Stating them as hypotheses would make the implication explicit and match §§5.3a, 5.11a and 5.22, for example "if `A = RC` and the columns of A span `Λ_I`, the `R_k` span `Λ_I`".

## Verified sound

**Previous findings.** The previous review of this folder read another pull request's head (§3.68) and raised no finding. Its C01 and N01 concern §3.68, which this head does not contain. Its N02–N04 lie in untouched text that this change leaves alone, and still stand there.

### Adversarial table

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| α ↦ (residue, signs) onto U (11245) | ℚ, 𝔪=(5)∞: (3,−) from α=−2, (4,+) from 4, (2,−) from −3; Tau Ceti `residueSignHom_surjective` states it | holds (C01) |
| Exact sequence 𝓞^× → U → Cl_𝔪 → Cl → 1 (11246) | ℚ,(5): #U=4, image of ±1 = {1,4}, #Cl_𝔪=2, Cl=1. ℚ(√−14), 𝔪=1: U trivial, Cl_𝔪=Cl≅ℤ/4 | holds |
| (a) presentation (11249–11251) | ℚ,(8)∞: U≅C2³, ε=−1↦(7,−); quotient C2×C2=(ℤ/8)^×. ℚ(√−14),𝔪=1: p_2,p_3, relations (2,0),(1,2) give ℤ/4 | holds |
| α_k prime to 𝔪_0 (11250) | v_𝔭(∏I_i^{R_k})=0 for 𝔭∣𝔪_0, since each v_𝔭(I_i)=0; I_1=(5), 𝔪=(5) excluded (Check 6) | holds |
| Route of (a) (11277) | relation u^a I^b=1 ⇒ b=Σc_kR_k ⇒ remainder in U, trivial in Cl_𝔪 ⇒ image of unit. ℚ,(5): forces u²=1 | holds |
| (b) subgroups of index d ↔ L, conductor ∣ 𝔪 (11253) | ℚ,(8)∞: index 2 ↔ ℚ(i) (4∞), ℚ(√2) (8), ℚ(√−2) (8∞); index 4 ↔ ℚ(ζ_8); index 1 ↔ ℚ | holds |
| Character duality (11254) | C2²: 3 order-2 character subgroups ↔ kernels {1,5},{1,7},{1,3}; full group ↔ {1}; \|H^⊥\| = index of H | holds |
| Conductor = 𝔪 criterion (11254–11255) | ℚ,(8)∞: ker to Cl_(8) = {1,7}, to Cl_(4)∞ = {1,5}. ℚ(√2)={1,7}: conductor 8. ℚ(i)={1,5}: 4∞. ℚ(√−2)={1,3}: 8∞ | holds |
| Direct checks: words, ideals, D=PMQ (11259–11262) | Check 7: empty word gives C4, true group C2. Check 4: α_1=1 makes (2)=(1) false. PMQ keeps the cokernel | needed and sufficient |
| Generation (11266–11267) | ℚ(√−14), M_K≈4.76, I=(p_3): p_2·p_3² principal ((1,2)∈Λ), so e=2 works; ℚ: M=1, no prime | holds |
| Relations via §5.22 (11268) | Check 5: R=(2), A=(1) passes §5.22 (1·1<2), but A≠RC. R=(1), C=(1): passes | holds |
| Relations via §5.11a; columns of P^{−1} (11269) | ℚ(√−14), A=[[2,1],[0,2]]: P=[[1,0],[2,−1]]=P^{−1}, PAQ=diag(1,4); J_1=p_2p_3² principal, J_2=p_3^{−1}, J_2^4 principal; 3·p_3^{−1}=p_3′ integral | holds |
| Units (11271–11273) | ℚ(i): empty family passes §5.3, i∈⟨ε⟩ needed. ℚ(√2), u=ε²: [𝓞^×:⟨ε⟩μ]=1 divides [𝓞^×:⟨ε²⟩μ]=2 | holds |
| Checks 1–3 (11282–11284) | (5): (ℤ/5)^×/±1, order 2, ℚ(√5); (5)∞: order 4, ℚ(ζ_5). (ℤ/8)^×≅C2², no order-4 character. χ, χ^a, (a,d)=1: same kernel | true |
| Checks 4–7 (11285–11288) | Λ=ℤ, R=(1) complete; ℚ has M=1; −1 generates μ_ℚ. 2 generates (ℤ/5)^×, 2²≡−1. (5) not prime to (5) | true |
| Checks 8–10 (11289–11291) | ℚ(i): rank 0, R(∅)=1=R_K, #𝓞^×=4. ℚ(√−14): ℤ^0, h=4. 𝔪=1: U=(𝓞/𝓞)^××{±1}^∅ trivial, so §5.2 | true |
| Description: adds "§5.26 to ClassicalArithmeticCompletion", a presentation and enumeration (title and prose) | Diff: 54 insertions, 0 deletions, §5.26 only, after §5.25; no Lean, metadata or list change | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.26 | GlobalNumberFields Layer 2 | yes, `Completed/GlobalNumberFields` on main | yes: moduli, `RayClassGroup`, "the ray-class exact sequence including the unit-sign obstruction" | realised in Tau Ceti `RayClass/Exact.lean` (C01) |
| 5.26 | ClassFieldTheory §13.1 | yes | yes: `rayClassField`, Galois group = ray class group, largest abelian extension of conductor dividing 𝔪 | Tau Ceti names at the pin; transition compatibility not among them (C01) |
| 5.26 | §5.1 (this roadmap) | yes | yes: primes of norm ≤ M_K generate | |
| 5.26 | §5.2 | yes | yes: Λ_I = ker φ_I | |
| 5.26 | §§5.3, 5.3a | yes | yes: rank-size family with μ_K is everything; p ∤ index | |
| 5.26 | §§5.11a, 5.22 | yes | yes: both assume generation; ⊕ℤ/n_i ≅ Cl(K); range A = ker φ, units complete | |
| 5.26 | §§3.22, 3.24, 3.40 | yes | yes: Smith form existence, uniqueness, cokernel | |
| 5.26 | §5.18 | yes | yes: Cl(ℚ(√−14)) ≅ ℤ/4, used by Check 9 | |
| 5.26 | Mathlib `Ideal.quotientInfRingEquivPiQuotient` | yes, `RingTheory/Ideal/Quotient/Operations.lean` | yes | |
| 5.26 | Tau Ceti `weakApproximation_denseRange` | yes, `TauCeti.GlobalNumberFields.*`, `Approximation/Weak.lean` | yes | N02 |
| 5.26 | Mathlib `CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity` | yes, `GroupTheory/FiniteAbelian/Duality.lean` | yes, with `forall_apply_eq_apply_iff` beside it | |

### Counts

- Source locators: the change cites one, Neukirch, Chapter VI, §§1, 6–7. It is not legally readable. Its venue was checked on Crossref (Springer, Grundlehren der mathematischen Wissenschaften, 1999). The pinned Tau Ceti cites the same chapter: §1 for the exact sequence, §§5–7 for ray class field towers. The seeded sample (1.5, 1.21, 1.69, 2.18, 2.28, 2.33, 3.28, 4.114, 6.62, 6.72, 6.77, 7.32, 7.43, 7.82, 7.93) lies outside the change and outside what it affects. The README flags no locator as unverified.
- Library declarations opened at the pins: 16. Tau Ceti `Modulus`, `RayClassGroup`, `residueSignHom_surjective`, both `mulExact_*` above, `rayClassToClassGroup_surjective`, `rayClassField`, `isAdmissibleModulus_iff_le_rayClassField`, `gal_rayClassField_equiv_rayClassGroup`, `isAdmissibleModulus_iff_abelianConductor_dvd`, `restrictNormalHom_rayClassArtinEquiv`, `kerClassMapArtinEquiv`, `weakApproximation_denseRange`; Mathlib `Ideal.quotientInfRingEquivPiQuotient`, `CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity`, `CommGroup.forall_apply_eq_apply_iff`.
- Placement and consumers: §5.26 stands after §5.25 and before Layer 5's Examples. The id was free at the merge base, and the heading matches the layer's form. The change adds no record line, gap wording, HTML comment, hidden character or list line. No roadmap on main or in this pull request cites §5.26 (EffectiveDiophantineMethods cites only §§7.64, 7.70, 7.75 here), so it was reviewed as a new section of Layer 5, stated for any number field and modulus.
- Record: all 8 layers at the merge base are kept; 0 lines removed. No Lean declaration and no fingerprint changes; `metadata.toml` has `core = true`, topic math.NT. Nothing changes outside the two folders of the pull request.
- Dependency check, verbatim: `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`. Section check, verbatim: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` exits 0, with 45 `sorry` warnings, no other diagnostic and no `set_option`. The file is unchanged, so no signature comparison or one-tactic probe applies.
- Downstream use, §5.26(a)–(b), 9 clauses:
  - modulus → Tau Ceti `Modulus` (GlobalNumberFields Layer 2);
  - U and residue–sign map → `residueSignHom`, surjective;
  - Cl_𝔪 and exact sequence → `RayClassGroup` and the `mulExact_*` declarations;
  - relation lattice → §5.2;
  - structure → §§3.22, 3.24, 3.40;
  - ray class field and Artin isomorphism → ClassFieldTheory §13.1;
  - conductor ∣ 𝔪 ⇔ containment → `isAdmissibleModulus_iff_le_rayClassField` with `isAdmissibleModulus_iff_abelianConductor_dvd`;
  - transition compatibility → `restrictNormalHom_rayClassArtinEquiv` (uncited, C01);
  - character duality → Mathlib Duality.lean.
- Filed text: none found.

Overlap check: I read EffectiveDiophantineMethods, NumberFieldArithmetic and AnalyticNumberTheoryPartI (the results-and-headings list is empty). By object I also read ComputationalNumberTheory, ExplicitNumberFields, ClassFieldTheory Layer 13 and GlobalNumberFields Layer 2 on main, and searched the open pull requests for ray class presentations; there is none. GlobalNumberFields owns the ray class group and its exact sequence, which §5.26 cites. ClassFieldTheory owns ray class fields, which §5.26 cites. Nothing else is shared. No other open pull request adds a §5.26 here. Of the other open pull requests that change this roadmap, two merge cleanly, and the third conflicts only in a folder this change does not touch; the description names the order.

Source independence: changed passages only. I examined 6 passages of §5.26: the setup, (a), (b), and the generation, relations and units conditions. Their one source, Neukirch, could not be read legally, so none was compared with it. Largest share: Neukirch, 1 of 1 new locators. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap's headlines are the power reciprocity law, Christol's theorem, Smyth's and Dimitrov's bounds and Taylor's theorem; Layer 5 certifies class groups and unit groups (README Summary; Biasse–Fieker). §5.26 extends that layer to ray class groups and the ray class field correspondence of class field theory (Neukirch 1999, VI). This rests on the README.

Scope: mainstream mathematics — ray class groups, their exact sequence and the ray class field correspondence are textbook class field theory: Neukirch, *Algebraic Number Theory*, Springer Grundlehren, 1999 (venue on Crossref; text not read; the pinned Tau Ceti formalises both and cites it). (a) follows from the exact sequence. No source author is kim-em.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch, *Algebraic Number Theory* (Springer 1999), Chapter VI, §§1, 6–7: paywalled, and the sources service does not read Springer DOIs. I relied on the mathematics, recomputed above, and on the Tau Ceti files that cite the same sections.

## Source issues

- none

## For the human reviewers

- Not tested: §5.26 cites only Neukirch, *Algebraic Number Theory* (Springer 1999), Chapter VI, and no legal copy was available, so its wording and locators were not compared with the text.
