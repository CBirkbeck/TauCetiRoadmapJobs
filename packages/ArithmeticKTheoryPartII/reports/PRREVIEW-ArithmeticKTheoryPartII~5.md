# Review of ArithmeticKTheoryPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `9c39f15`. Checked: the replacement of the Bernoulli supplier gap by citations of the new IntegralIwasawaTheory §12.7 in §§3.5 and 8.6, in the Dependencies of Layers 3 and 8 and in the supplier contracts; the statement of §12.7 against both uses, with values recomputed; the changed q = 691 Check; the FGV locators of the changed passages. There are no findings. There are three small corrections and one format note, none blocking: one correction in changed text (the scope paragraph does not name §12.7) and two in untouched text (the Artin formula of §5.1 and of its supplier contract is the inverse of the true one under the README's arithmetic normalisation, as the description suspects; eleven supplier gaps are inherited from `main`). Nothing is left for a human to decide.

## C01 — Untouched text: the reciprocity formula of §5.1, repeated in the contract on ComplexMultiplicationAndExplicitReciprocity, gives the inverse of the Artin class of the translating line

An implementer of §5.1, and a supplier answering the contract, would be asked to prove an identity that fails whenever the class group has an element of order at least 3; the sign of §6.2's "identity" statement is taken from it.

Take E = ℚ(√−23), class number 3, 𝔭 a prime above 2 (its class has order 3), Φ the identity type, and σ ∈ Aut(ℂ) fixing E with σ = Frob_𝔭 on H. The abelian variety ℂ/O_E has first homology O_E, and its conjugate by σ is ℂ/𝔭⁻¹ (classically j(𝔞) goes to j(𝔭⁻¹𝔞) under Frob_𝔭), so X ≅ 𝔭⁻¹ and, with the arithmetic Artin map the Conventions fix (line 29), Art[X] = Frob_𝔭⁻¹. Line 528 gives "the product over τ ∈ Φ of w_(στ)⁻¹ σ w_τ", which here is w⁻¹σw = Frob_𝔭 ≠ Frob_𝔭⁻¹. The contract on line 1026 has the same formula. Both follow FGV, Theorem 6.6(i), equation (6.3), p. 36, whose Artin symbol (2.11) is arithmetic and whose first homology of ST(L,b) is L, so the inversion is the source's (Source issues).

For a separate pull request: on lines 528 and 1026 read "sends [X] to the inverse of the product over τ ∈ Φ of w_(στ)⁻¹σw_τ"; add the ℚ(√−23) instance as a Check of §5.1; recheck the sign in §6.2.

## C02 — The scope paragraph names IntegralIwasawaTheory §§2.3, 7.4 and 12.3 but not §12.7, which §§3.5 and 8.6 now consume

The paragraph on line 942 is where a reader looks for the owner of each input, and the Bernoulli criterion now has one. Would extend "and §§7.4, 12.3 own Vandiver propagation and arithmetic-weight specialization" by ", and §12.7 the Bernoulli-numerator criterion for H²_et(ℤ[1/p],ℤ_p(m+1)) at odd 1≤m<p".

## C03 — Untouched text: eleven supplier contracts are still declared as gaps

Lines 972, 982, 988, 1026, 1036, 1042, 1056, 1058, 1064, 1078 and 1088 of `## Exact supplier contracts` each say what another roadmap "must provide", so the statements that §§0.4, 0.5, 4.2, 5.1, 7.3, 7.7 and Layer 8 rest on are stated nowhere yet. This pull request closes the twelfth in the right way. The same repair applies to the rest, in a separate pull request: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap; correct the CM contract as in C01 first.

## N01 — The changed Check of §3.5 (line 392) keeps the locator "FGV lines 80–85"

A reader holding FGV cannot resolve it, and "§1.1.1, p. 2" already gives the place. Would drop it; the same form ("FGV line N") recurs in untouched locators.

## Previous findings

- The previous review, of this same head, had no findings. Its three small corrections and its format note are raised again above, unchanged: none is repaired, and none blocks.
- Seeded sample: none of the fifteen sampled targets (§§1.1, 2.1, 2.3, 3.2, 3.4, 4.3, 4.5, 5.2–5.4, 7.1, 8.1–8.4) lies in a passage the change adds, changes or affects, so the locators checked are those of the changed passages (§§3.5, 8.6).

## Verified sound

| Statement | Instances | This roadmap's side | Supplier or source side | Result |
|---|---|---|---|---|
| §3.5 changed Check (q=p=691, k=6) | n=12, m=11 | B₁₂=−691/2730, 2730=2·3·5·7·13; x of order 691; 2x≠0; 346·2=692≡1 mod 691 | §12.7: ζ(−11)=−B₁₂/12=691/32760, v=1; 690∤12 so H⁰ term 0; #H²=691. FGV line 80–85: k=6, p=691 first example | agrees |
| IntegralIwasawaTheory §12.7 as cited | p=3,n=2; p=5,n=4; p=5,n=10; p=691,n=12 | uses need: m odd, 1≤m<p ⇒ n=m+1 even, 2≤n≤p−1 | p=3: v₃(−1/12)=−1, H⁰=3, H²=0, num B₂=1. p=5,n=4: v₅(1/120)=−1, +1 =0, num B₄=−1. n=10: v₅(5/66)−v₅(10)=0 though 5∣num B₁₀, excluded by n≤p−1 | covers both uses |
| §8.6 Bernoulli divisibility (headline; route and Needs changed) | p=691,d=11,(11); n_i=p−2; part p at p=3; d=0 | n_i odd <p odd ⇒ n_i+1≤p−1, inside §12.7's range; n_i=p−2: v_p(B_(p−1))=−1, antecedent never holds; d=0: s=1 or 2 | FGV Thm 8.1 (line 2217–2219) allows p≥max n_j; README strict, since ch_p=c₁^p/p! | agrees; README deliberately narrower |
| Supplier contract paragraph (line 1068) | every odd 1≤m<p | "identification of nonvanishing of H²_et(ℤ[1/p],ℤ_p(m+1)) with p dividing the numerator of B_(m+1)" | §12.7 `bernoulliNumerator_iff_H2_ne_zero`, even 2≤n≤p−1; twist by κ, χ=1 fixed by duality, Euler factor 1−p^(n−1) a unit | states what is used |
| Mathlib inputs named by §12.7 | k=n−1 odd | ζ(1−n)=−B_n/n | `riemannZeta_neg_nat_eq_bernoulli`: ζ(−k)=(−1)^k B_(k+1)/(k+1); `Bernoulli.vonStaudt_clausen` exists | agrees |
| §5.1 CM reciprocity (C01) | E=ℚ(√−23), Φ identity, σ∣_H=Frob_𝔭, 𝔭∣2 | line 528: Art[X]=w⁻¹σw=Frob_𝔭 | σ(ℂ/O)=ℂ/𝔭⁻¹, X≅𝔭⁻¹, Art[X]=Frob_𝔭⁻¹; class of order 3 so they differ | inverted (untouched text) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 (Check, *Needs:*) | IntegralIwasawaTheory §12.7 | yes, added by this pull request at the end of Layer 12 | yes: criterion at n=12, order 691 from `rational_specialValueEuler` | supplier on main, earlier in the order |
| §3.5 *Needs:* | GeometryOfNumbersAndQuadraticArithmetic §§6.5–6.8a, 6.10a–6.11 | yes, on main (seven headings) | item unchanged | |
| §3.5 *Needs:* | ArithmeticKTheory §§3.1–3.5, 7.1–7.5 | yes, on main (ten headings) | item unchanged | finite generation, Bernoulli indexing |
| Layer 3 Dependencies | IntegralIwasawaTheory §12.7 | yes | yes | replaces the gap item |
| §8.6 route and *Needs:* | IntegralIwasawaTheory §12.3 | yes, on main | yes: F=ℚ totally real, p odd, χ=1 with n even | unchanged |
| §8.6 route and *Needs:* | IntegralIwasawaTheory §12.7 | yes | yes: m=n_i odd <p | |
| §8.6 *Needs:* | ArithmeticKTheory §§7.1–7.5 | yes, on main | item unchanged | |
| §8.6 *Needs:* | GeneralizedCohomology G5.4–G5.6; TopologicalKTheory T4, T5, T7 | yes, on main | items unchanged | |
| §8.6 *Needs:* | CharacteristicClasses C6.2 | yes, on main ("6.2 The Chern character (C6.2)") | item unchanged | |
| §8.6 *Needs:* | AlgebraicTopology Stage 6 | yes, on main, as "Layer 6: cohomology, products, and manifold duality" | item unchanged | |
| §8.6 *Needs:* | PELModuli §§M1.5, M1.12, M6.2–M6.3, M6.9 | yes, on main (five headings) | item unchanged | |
| Layer 8 Dependencies | IntegralIwasawaTheory §§12.3, 12.7 | yes | yes | replaces the gap item |
| Exact supplier contracts | IntegralIwasawaTheory §§2.3, 3.1, 7.4, 12.3, 12.7 | yes | yes (§12.7 as above) | the "must provide" paragraph is removed |

- Source locators checked against the text: 3 (FGV §1.1.1, p. 2, FGV lines 65–87; Theorem 8.1 and its proof, p. 48, FGV lines 2217–2232; Theorem 6.6 with (2.11) and Remark 4.5 for C01, FGV lines 712–720, 1206, 1624–1636).
- Library declarations opened at the pin: Mathlib `riemannZeta_neg_nat_eq_bernoulli` (NumberTheory/LSeries/HurwitzZetaValues.lean), `Bernoulli.vonStaudt_clausen` (NumberTheory/Bernoulli.lean); Tau Ceti `TopCat.singularCap` (AlgebraicTopology/Cohomology/Cap/Basic.lean), `TauCeti.HomologicalOrientation.fundamentalClass` (AlgebraicTopology/Singular/LocalHomology/FundamentalClass.lean).
- Cross-roadmap citations of the changed lines resolved on main or at this head: 13 rows above, none missing.
- Automatic checks: every check passed; none set aside. Dependency check: `depcheck: 30 roadmaps, 158 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; the file is unchanged by this pull request and its seven elaborated signatures show no lost binder.
- Record: no layer, item or heading removed, renumbered or retitled; the only text removed is the gap contract paragraph on IntegralIwasawaTheory. Nothing changes outside the pull request's own folders.
- The pull request's text against this head: its sentences about this roadmap hold (§12.7 for ArithmeticKTheoryPartII; the CM gap left declared; "Nothing is changed in that roadmap for this point").
- Downstream use: §8.6, 8 clauses: X/ℚ smooth projective → Mathlib schemes; A→X ppav → PELModuli §§M6.2–M6.3; ω → PELModuli §M6.9; ch_n → CharacteristicClasses C6.2; ∫ → `TauCeti.HomologicalOrientation.fundamentalClass`, `TopCat.singularCap`; B_(n+1) → Mathlib `bernoulli`; kernel ≠ 0 → IntegralIwasawaTheory §12.7; initiality → §7.4.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the open revisions of ArithmeticKTheory merge cleanly with this head); the third list is empty. The one object the change brings in, the Bernoulli-numerator criterion for H²_et(ℤ[1/p],ℤ_p(m+1)), is owned by IntegralIwasawaTheory §12.7; ArithmeticKTheory §7.5 states the K-group orders through §12.3 and §7.3 Herbrand–Ribet for class-group components, neither the étale criterion; nothing else shared.

Source independence: changed passages only; 7 changed passages compared with 1 source (FGV §1.1.1 and Theorem 8.1 with its proof) and with IntegralIwasawaTheory §12.7, none shared; largest share FGV, about 94 of 116 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion now cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Milne's statement of the main theorem of complex multiplication, which FGV cites for (6.3), was not opened; C01 rests on the classical elliptic case.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
