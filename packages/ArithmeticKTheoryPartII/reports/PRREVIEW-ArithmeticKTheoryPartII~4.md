# Review of ArithmeticKTheoryPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `9c39f15`. Checks covered: the replacement of the Bernoulli supplier gap by citations of the new IntegralIwasawaTheory §12.7 in §§3.5 and 8.6, in the Layer 3 and Layer 8 Dependencies, and in the supplier contracts; §12.7's statement against both uses; the q = 691 Check; and §3.5 against FGV. There are no findings. There are three small corrections and one format note, none blocking. One correction is in changed text (the scope paragraph does not name §12.7). Two are in untouched text: the CM reciprocity formula of §5.1 and its contract is inverted under the README's arithmetic normalisation, which confirms the concern the description raises; and eleven supplier gaps are inherited from main. Nothing is left for a human to decide.

## C01 — Untouched text: the reciprocity formula of §5.1, repeated in the ComplexMultiplicationAndExplicitReciprocity contract, gives the inverse of the Artin class of the translating line under the arithmetic normalisation the Conventions fix

An implementer of §5.1 would be asked to prove a false identity, and so would a supplier answering the contract. The two sides differ whenever the class group has an element of order at least 3. §6.2's statement that the induced map "is the identity" takes its sign from this formula.

Take E = ℚ(√−23), whose class group has order 3. The prime 2 splits, and a prime 𝔭 above 2 has class of order 3. Let Φ be the identity type, and let σ ∈ Aut(ℂ) fix E with w⁻¹σw = Frob_𝔭 on H. The lift of Frobenius to ℂ/O_E is the isogeny with kernel E[𝔭] = 𝔭⁻¹/O_E. So σ(ℂ/O_E) ≅ ℂ/𝔭⁻¹, with its transported O_E-action (classically, j(𝔞) under Frob_𝔭 is j(𝔭⁻¹𝔞)). Hence X ≅ 𝔭⁻¹ and Art[X] = Frob_𝔭⁻¹. Line 528 instead gives "the product over τ ∈ Φ of w_(στ)⁻¹ σ w_τ", which is Frob_𝔭. The same formula is in the contract on line 1026. The text follows FGV, Theorem 6.6, equation (6.3), p. 36, where FGV uses the arithmetic Artin symbol of its (2.11). So the inversion comes from the source (see Source issues).

The smallest repair, for a separate pull request, has three parts:
- On lines 528 and 1026, read "sends [X] to the inverse of the product over τ ∈ Φ of w_(στ)⁻¹σw_τ", or equivalently "to the product of w_τ⁻¹σ⁻¹w_(στ)".
- Add the ℚ(√−23) instance as a Check of §5.1.
- Recheck the sign in §6.2.

## C02 — The scope paragraph names IntegralIwasawaTheory §§2.3, 7.4 and 12.3 but not §12.7, which §§3.5 and 8.6 now consume

The paragraph on line 942 is where a reader looks for the owner of each input, and the Bernoulli criterion is now owned by §12.7. Would extend "and §§7.4, 12.3 own Vandiver propagation and arithmetic-weight specialization" with ", and §12.7 the Bernoulli-numerator criterion for H²_et(ℤ[1/p],ℤ_p(m+1)) at odd 1≤m<p".

## C03 — Untouched text: eleven supplier contracts are still declared as gaps

The contracts are in `## Exact supplier contracts`, on lines 972, 982, 988, 1026, 1036, 1042, 1056, 1058, 1064, 1078 and 1088. Each tells another roadmap what it "must provide", so the statements that §§0.4, 0.5, 4.2, 5.1, 7.3, 7.7 and Layer 8 rest on are not yet stated anywhere. This pull request repairs the twelfth (IntegralIwasawaTheory §12.7) in exactly the right way.

The same repair applies to the rest, in a separate pull request: state each one in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap. Correct the cm-arbitrary-automorphism contract as in C01 first.

## N01 — The changed Check of §3.5 (line 392) keeps the extraction locator "FGV lines 80–85"

A reader holding FGV cannot resolve that locator, and "§1.1.1, p. 2" already gives the place. Would drop it. The same form ("FGV line N", "borel1974 lines …") recurs at the locators of untouched text.

## Previous findings

- R01 of the previous review (the §7.7 *Needs:* line lacked CyclotomicClassGroupsAndStickelberger §0.5) is repaired in the text on main, which this pull request does not touch. Line 801 now reads "ClassFieldTheory Layers 11 and 13 (Frobenius normalization of the Artin map); CyclotomicClassGroupsAndStickelberger §0.5 (vanishing of the Artin class of the prime above p); IntegralIwasawaTheory §§3.1, 7.4."

## Verified sound

| Statement | Instances | This roadmap's side | Supplier or source side | Result |
|---|---|---|---|---|
| §3.5 CM generation (sample) | q=5,k=1; q=691,k=6 | q=5: Minkowski 1.70<2, Pic(O₅)=0, K₂(ℤ;ℤ/5)=0; Hodge 3 and 1, difference 2 a unit | FGV Prop. 5.1, p. 29: onto for all k≥1; §5.3, pp. 32–33: factor 2, q odd (FGV lines 1306–1308, 1447–1483) | agrees |
| §3.5 changed Check | p=691, n=12, m=11 | ζ(−11)=691/32760, v=1; 690∤12, so H⁰ term 1; x≠0 of order 691; 346·2=692≡1 | IntegralIwasawaTheory §12.7 Check: #H²_et(ℤ[1/691],ℤ_691(12))=691 | agrees |
| IntegralIwasawaTheory §12.7 as cited | p=3,m=1; p=5,m=3; p=37,m=31; p=5,n=10 | p=3: v₃(ζ(−1))=−1, H⁰=3, H²=0, num B₂=1. p=5,n=4: v₅(1/120)=−1, H⁰=5, H²=0 | n=p−1 boundary by von Staudt; (37,32) irregular, v₃₇(#H²)=1; n=10>p−1 excluded | range n even ≤p−1 ⇔ m odd <p: covers both uses |
| §8.6 Bernoulli divisibility (headline; changed route and Needs) | p=691, d=11, (11); p=3, part 3; d=0 | n₁=11<691, 691∣num B₁₂, so s∈691ℤ_(691); part 3 at p=3 excluded; d=0: s=1 or 2, antecedent false | FGV Thm 8.1, p. 48 allows p≥max n_j; §12.7 needs m<p, matching the README's strict n_j<p | agrees; README narrower, deliberately |
| Supplier contract, IntegralIwasawaTheory (line 1068) | m=1 … p−2 odd | "for every odd 1≤m<p … twist, duality, control and Euler-factor conventions" | §12.7: actual κ-twist; character inversion fixing χ=1; restriction–corestriction descent; Euler factor 1−p^(n−1) a unit | states what is used |
| §5.1 CM reciprocity (C01) | E=ℚ(√−23), h=3, Φ identity, σ∣_H=Frob_𝔭, 𝔭∣2 | line 528: Art[X]=w⁻¹σw=Frob_𝔭 | Frobenius lift ℂ/O→ℂ/𝔭⁻¹: X≅𝔭⁻¹, Art[X]=Frob_𝔭⁻¹≠Frob_𝔭 (order 3) | inverted (untouched text) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 (Check, *Needs:*) | IntegralIwasawaTheory §12.7 | yes, added by this pull request | yes: `bernoulliNumerator_iff_H2_ne_zero` at n=12; `rational_specialValueEuler` gives order 691 | supplier earlier in the order, on main |
| §3.5 *Needs:* | GeometryOfNumbersAndQuadraticArithmetic §§6.5–6.8a, 6.10a–6.11 | yes, on main | unchanged by this pull request | headings found |
| §3.5 *Needs:* | ArithmeticKTheory §§3.1–3.5, 7.1–7.5 | yes, on main | unchanged by this pull request | headings found |
| Layer 3 Dependencies | IntegralIwasawaTheory §12.7 | yes | yes | replaces the gap item |
| §8.6 route and *Needs:* | IntegralIwasawaTheory §12.3 | yes, on main | yes (specialization at arithmetic weights, unchanged) | |
| §8.6 route and *Needs:* | IntegralIwasawaTheory §12.7 | yes | yes: m=n_i odd, n_i<p gives n=m+1 even ≤p−1 | |
| §8.6 *Needs:* | ArithmeticKTheory §§7.1–7.5; GeneralizedCohomology G5.4–G5.6; TopologicalKTheory T4, T5, T7; CharacteristicClasses C6.2; AlgebraicTopology Stage 6 (its Layer 6); PELModuli §§M1.5, M1.12, M6.2, M6.3, M6.9 | yes, on main | unchanged items | `TopCat.singularCap`, `TauCeti.HomologicalOrientation.fundamentalClass` found at the pin |
| Layer 8 Dependencies | IntegralIwasawaTheory §§12.3, 12.7 | yes | yes | replaces the gap item |
| Exact supplier contracts | IntegralIwasawaTheory §§2.3, 3.1, 7.4, 12.3, 12.7 | yes | yes (§12.7 as above) | the old contract paragraph is removed |

- Source locators checked against the text: 4 (FGV §1.1.1, p. 2; Prop. 5.1, p. 29; §5.3, pp. 32–33; Thm 8.1, p. 48); also FGV Thm 6.6 and (2.11) for C01.
- Cross-roadmap citations resolved for the changed lines: 23 sections in 9 roadmaps, on main or at this head; none missing.
- Library declarations opened at the pin: `TopCat.singularCap` (Tau Ceti, AlgebraicTopology/Cohomology/Cap/Basic.lean); `TauCeti.HomologicalOrientation.fundamentalClass` (AlgebraicTopology/Singular/LocalHomology/FundamentalClass.lean).
- Automatic checks: every check passed; nothing set aside. Dependency check: `depcheck: 31 roadmaps, 159 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else. The file is unchanged by this pull request, and its seven elaborated signatures show no lost section binder.
- Record: no layer, item or heading is removed, renumbered or retitled. The only text removed is the gap contract paragraph of IntegralIwasawaTheory.
- Nothing outside the pull request's own folders changes. The pull request's text was read against this head: every sentence about this roadmap holds.
- Downstream use: §8.6, 8 clauses. X/ℚ smooth projective → Mathlib schemes; A→X ppav → PELModuli §§M6.2–M6.3; ω → PELModuli §M6.9; ch_n → CharacteristicClasses C6.2; ∫ → `TauCeti.HomologicalOrientation.fundamentalClass`, `TopCat.singularCap`; B_(n+1) → Mathlib `bernoulli`; kernel ≠ 0 → IntegralIwasawaTheory §12.7; initiality → §7.4.

Overlap check: read ArithmeticKTheory §§7.1, 7.3–7.5 on main. Its open revisions merge cleanly and carry only the old gap text. Searched KTheoryFiniteLocalFields, StableHomotopyKTheory and every open head for the criterion; the third list is empty. The one object the change brings in, the Bernoulli-numerator criterion for H²_et(ℤ[1/p],ℤ_p(m+1)), is owned by IntegralIwasawaTheory §12.7. ArithmeticKTheory §7.3 states Herbrand–Ribet for class-group components, which is a different statement; nothing else is shared.

Source independence: changed passages only. 7 changed passages were compared with 1 source (FGV §1.1.1 and §5.3, FGV lines 80–85 and 1447–1483) and with IntegralIwasawaTheory §12.7: none shared. Largest share: FGV, 94 of about 116 locators. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1. They rest on Borel's stable real cohomology (1974), Mirzaii–van der Kallen homology stability (2002) and the Mazur–Wiles Bernoulli criterion, now cited from IntegralIwasawaTheory §12.7. This rests on the README Summary and FGV §1.1.

## Not verifiable

- charney1987, §4 and Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Milne (2007), Theorem 4.2, which FGV cites for (6.3), was not opened. C01 rests on the classical elliptic case instead.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the Artin image, for its arithmetic symbol (2.11), of the translating line X is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class: for ℚ(√−23), identity type, σ restricting to Frobenius at 𝔭 over 2, σ(ℂ/O)≅ℂ/𝔭⁻¹; affects a stated result.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j, asserting that p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!, not p-integral; affects a stated result.

## For the human reviewers

- none
