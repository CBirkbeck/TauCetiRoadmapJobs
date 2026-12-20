Verdict: design
Name: DivisorClassesOnSurfacesOverFiniteFields
Base: none
Owner: none

## Scope

The roadmap states the Tate conjecture for divisors on smooth projective surfaces over finite fields, and what follows from it in positive characteristic, as implications from named inputs. Its source is the OpenAI manuscript *The Tate conjecture for divisors in positive characteristic* (OAI26TCD, December 19, 2026 edition). Its central statement A1 says the following. For a smooth projective surface S over a finite field k of characteristic p and a prime ℓ ≠ p, the ℚ_ℓ-span of the Kummer classes of line bundles is the part of H²(S_k̄, ℚ_ℓ(1)) fixed by geometric Frobenius. A1 is stated given the planar input (P′)_p and the manuscript's three joints at p. Every consequence below is stated given A1 for the characteristic in question:

- divisor Tate in every dimension over every finitely generated field of characteristic p, integrally over finite fields, and Tate for one-cycles;
- finiteness of the Brauer group, the pole order of the zeta function and the Artin–Tate formula for surfaces;
- finiteness of Ш and the Birch–Swinnerton-Dyer formula for every abelian variety over every global function field of characteristic p.

The two Lean statement files of the source collection are kept as formal headlines, with the bridge of the first to MotivesAndAlgebraicCycles §7.2. Each is a special case of a general target.

The roadmap asserts none of the inputs: not (P′)_p, not (P), not the joints. Their only proof is the manuscript's, which is machine-written and not refereed. Every statement that uses one says "Given …" in its own text.

**Decisions of this triage** (the design follows them):

- **G1. Generality of (A).** The filed headline (A) covers only dimension ≤ 2 over finite fields. That is the form of the statement file, not the generality of the sources or of the tree's predicate. MotivesAndAlgebraicCycles §7.2 defines "Tate in codimension p" for smooth projective varieties over every finitely generated field. The manuscript's Main Theorem and Corollary 14.1 reach that generality from the surface case through published reductions: de Jong's reduction as proved in MOR19 Theorem 4.3, AMB18 Corollary 1.2.3, and KAH23 Théorème 2 with Proposition 3. GEI21 Corollary 5.4 shows that the surface case is equivalent to the divisor case and the one-cycle case over finite fields, and to finiteness of Ш over global function fields. So the general statement A3 is a target, given A1. The statement-file form A4 is its case "dimension ≤ 2, finite field".
- **G2. Weakest planar input.** The filed text states (A) given (P): a geometric price over F̄_p for every p (ArithmeticTensorPrices §8.5). The argument uses only the consequence (P′)_p, Euclidean spectral points over F̄_p (filed §4(b); OAI26TCD Theorem 2.20). So the input of A1 is (P′)_p at the one characteristic p, and "(P) ⇒ (P′)_p" is a lemma (filed §4(c); its route is T1 from ArithmeticTensorPrices §§9.2(b), 9.3(b)). Nothing in the tree supplies (P′)_p or (P) in characteristic p. ArithmeticTensorPrices §9.3(d) assumes existence. ArithmeticTensorPricesPartII §9.3(b) (open pull request, merge order 512) constructs the Euclidean price system in characteristic 0 only and says that positive characteristic is not claimed.
- **G3. Route of (B).** The filed text states (B) given (P_L), the resolution statement (R) in every dimension, and two "joints" (filed §12) transcribed from the Lean. That is the Lean's route, and two of its inputs are artefacts of that route. Filed §12(a) is Kato–Trihan's theorem: finiteness of one primary part of Ш implies BSD (KT03, p. 541). It is published and unconditional; OAI26lib states it as the class `KatoTrihan`. Filed §12(b) follows from the surface statement by the classical route of OAI26TCD Lemma 13.1 and Proposition 13.2:
  - Milne's finiteness of Br;
  - the Artin–Grothendieck comparison Ш(J/K) ≅ Br(Y) (TAT66 Theorem 3.1);
  - a closed immersion of A into a Jacobian;
  - resolution of excellent surfaces, which AdicCoefficientsAndComparisonsPartII §0.11 owns.

  So B2–B4 are stated given A1 only, the same input as (A). (R) is resolution of singularities in every dimension in characteristic p, which the literature has only up to dimension 3. (P_L) is a different planar statement from (P). Neither is a hypothesis of any headline here; both become records (R), together with the rest of the Lean route.
- **G4. Tree owners the filing missed.** These supply facts that the filing listed among the conclusions (1)–(9) of its §12:
  - **HeightsRationalPointsAndObstructions:**
    - §§0.9–0.10 and 0.19–0.21: function-field Néron–Tate heights and pairing;
    - §§1.9–1.10: Chow trace and Lang–Néron. With a finite constant field the trace points are finite, so A(K) is finitely generated;
    - §1.11: the height is positive definite modulo trace.
  - **NeronModelsAndSemistableAbelianVarieties:**
    - §1.9 `DedekindExistence`: Néron models exist over every connected Dedekind scheme;
    - §2.2: component groups;
    - §5.6: integrality and ℓ-independence of local Euler polynomials. The design checks that it covers local fields of equal characteristic.
  - **ArithmeticGaloisRepresentations §6.3:** the local Euler factor over any nonarchimedean local field.
  - **JacobianChallenge Layer E (§§E.3, E.4, E.6):** the dual abelian variety with its Poincaré bundle.
  - **For L(A, s) as a rational function of q^(−s):** InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T3 (the trace formula) and WeilConjectures §§1.4, 3.2.

  So of the filed (1)–(9), items (2), (3), (4), (6) and (7) are unconditional from the tree, (5) and (8) are routine from these suppliers, and (1) and (9) are B2–B4.
- **G5. Direction of supply with MotivesAndAlgebraicCycles.** MotivesAndAlgebraicCycles (MAC) is a supplier (merge order 107). The filed sentence "MAC §7.2 could cite §10" would create a cycle, so it is dropped. MAC §7.2 records two things as targets:
  - over a finite field, rational divisor Tate implies integral divisor Tate. This is imported for A3(b) and A4(b). Being a planned target of a supplier, it is not an extra hypothesis;
  - for fibred surfaces, the equivalence of divisor Tate, finiteness of Br, finiteness of Ш(J) and BSD for J. MAC has no carrier for Ш or BSD over a function field. The design cites MAC §7.2 for every part MAC can state on its own carriers. It states the Ш and BSD parts on the carriers of B1, and says so in its README.
- **G6. Surface consequences promoted.** Filed §14(b)–(c) listed these as "what only the manuscript states". Given (C_ℚ) for a surface, they follow from published theorems (TAT66 Theorem 5.2; MIL75 Theorems 4.1 and 6.1; MIL86 Lemma 9.1; MIL88 §8), so they are target S1. Br finiteness is needed for B2 anyway.
- **G7. Lean acceptance test.** The joints speak of μ_n-gerbes, twisted bundles, root stacks and rank tests, and are far from statable at the pins. The design should state the following in `Suggested.lean`, as implications with Prop-valued hypotheses and no sorry'd data:
  - the surface statement A1, as a predicate on a characteristic;
  - the implications A1 ⇒ A3(a) and A1 ⇒ B4;
  - the two statement-file headlines, each given A1.

  (P′)_p and J6–J8 stay as exact README statements. The statement files show that the needed carriers (packages over Mathlib's `Sheaf.H` on the small étale site) elaborate at a Mathlib of December 2026.

**Owned here:**
- the surface statement A1 and its deduction from the inputs;
- the general consequences A3, S1, B2 and B4, as statements with published routes;
- the function-field BSD carriers of B1: Ш with all places, L(A, s) with all Euler factors, the regulator, the leading-term formula and the BSD predicate. A search of main and of the open pull requests finds no other owner of these. HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology §2.12a define Ш over number fields only;
- Kato–Trihan's theorem B3, stated with its locator;
- the statement-file notions and headlines A4 and B4(b), with their pinning remarks and comparison lemmas;
- the universe-lift lemma (★) of filed §9, for which the filing found no owner.

**Not owned:**
- the predicate "Tate in codimension p" and the implication from rational to integral divisor Tate (MotivesAndAlgebraicCycles §7.2);
- cycle classes and the étale realization (MotivesAndAlgebraicCycles §§2.4, 2.7);
- ℓ-adic and finite-level cohomology (EtaleCohomologyFoundations);
- geometric prices (ArithmeticTensorPrices) and spectral points (SpectralPointsOfPlacedTensors, AsymptoticSpectra);
- zeta functions (WeilConjectures) and hard Lefschetz (DeligneWeightsAndPurity §9.6);
- Néron models, heights and Lang–Néron (G4);
- resolution of surfaces and threefolds (AdicCoefficientsAndComparisonsPartII §§0.11–0.12).

**Out of scope:** the proofs of the joints J6–J8. Their outlines are the manuscript's, and they are left to a later part. Also out of scope: Tate in codimension ≥ 2 beyond one-cycles, characteristic 0, and the manuscript's own leading-coefficient computation through Weil-étale cohomology (OAI26TCD §13.2), which is a second route to B4 and is not needed.

## Final targets

Notation. k is a finite field of characteristic p, k̄ an algebraic closure, and Frob the geometric Frobenius (the inverse of x ↦ x^#k on k̄). For X smooth projective over k and ℓ ≠ p:
- HZ(X_k̄) = lim_n H²(X_k̄, μ_(ℓ^n)), on Mathlib's cohomology of the small étale site, and HQ = ℚ_ℓ ⊗ HZ;
- cl : Pic X → HZ(X_k̄) is the Kummer first Chern class (EtaleCohomologyFoundations §0.9) pulled back to X_k̄;
- (C_ℚ)(X, ℓ) says ℚ_ℓ·cl(Pic X) = HQ(X_k̄)^Frob, and (C_ℤ) is the same with ℤ_ℓ and HZ.

"Status T3" means the statement is exact and its only proof is the manuscript's. Every locator of OAI26TCD is a printed theorem or section number and page. The filing cites lines of build/main.tex and of Lean files; the design converts every such line to a printed number or a declaration name.

**P. Planar input.**
- (a) Tensors on a finite S ⊂ ℝ² over a field, restriction, and spectral points on S (SpectralPointsOfPlacedTensors §§4.1–4.2; AsymptoticSpectra §§1.2, 3.1). The binary wire w_xy.
- (b) (P′)_p: for every finite S ⊂ ℝ² with #S ≥ 2 there are a spectral point F on S over F̄_p and a real a > 0 with a·log₂ F(w_xy) = ‖x − y‖ for all x ≠ y in S. This is a named input; the manuscript takes it as its Theorem 2.20 (p. 15), cited from the collection's preprint *Euclidean geometry in the asymptotic spectrum of tensors*.
- (c) Lemma: a geometric price over F̄_p (ArithmeticTensorPrices §8.5) gives (P′)_p, with a = V₁(S), by ArithmeticTensorPrices §§9.2(b) and 9.3(b). Status T1.

Filed §4(a)–(c).

**J6. Rank tests and simultaneous approximation.** Given (P′)_p: the filed §6(c), with the definitions of filed §6(a)–(b). OAI26TCD Theorem 2.7 (p. 9), with Lemma 2.12 (p. 10). Status T3.

**J7. Brauer classes and twisted bundles from a non-algebraic class.** The filed §7(d), with the definitions of filed §7(a)–(c). OAI26TCD Theorem 3.11 (p. 21). Status T3. The manuscript's proof cites log resolution of threefolds, which is AdicCoefficientsAndComparisonsPartII §0.12 at most.

**J8. A rank test from the cross.** The filed §8. OAI26TCD Theorem 5.1 (p. 25), in Section 5, "Sections of opposite charge on the cross". Status T3.

**A1. The surface statement.** For every prime p, given (P′)_p, J6, J7 and J8 at p, the following holds. For every finite field k of characteristic p, every smooth projective surface S over k (not necessarily geometrically connected) and every prime ℓ ≠ p, (C_ℚ)(S, ℓ) holds. The route is the filed §9 for dimension 2 (OAI26TCD §12.4, proof of Theorem 1.1, p. 61; the first assertion of Theorem 1.1, p. 1). The inputs are needed at the one characteristic p only. Write SurfaceTate(p) for the conclusion over all k, S and ℓ.

**A2. Dimension at most one and the universe lemma.**
- (C_ℚ)(X, ℓ) holds unconditionally for X smooth projective of dimension ≤ 1 over k (filed §9 route; ECF §0.11 via MAC §2.7).
- The lemma (★) of filed §9: cohomology of a sheaf of abelian groups on the small étale site agrees with that of its lift one universe up, compatibly with maps, pullbacks and products with extension classes.

Status T1.

**A3. Divisor and one-cycle Tate in characteristic p.** For every prime p, given SurfaceTate(p):
- (a) MotivesAndAlgebraicCycles §7.2's "Tate in codimension 1" holds for every smooth projective variety over every field finitely generated over F_p, at every ℓ ≠ p. The route over finite fields is de Jong's reduction (MOR19 Theorem 4.3, with Lemma 4.2, Proposition 4.1 and Corollary 1.5). The extension to finitely generated fields is AMB18 Corollary 1.2.3 or KAH23 Théorème 2 with Proposition 3. Smooth varieties that are not projective are covered by KAH23 Théorème 1. This is OAI26TCD Main Theorem (p. 1) and Corollary 14.1 (p. 74).
- (b) Over a finite field, the integral form (C_ℤ) holds, by MotivesAndAlgebraicCycles §7.2's implication from rational to integral divisor Tate. The Kummer argument is CTS09 §2, last paragraph (p. 5), and OAI26TCD Corollary 14.1, proof (p. 75).
- (c) For X smooth projective of pure dimension e ≥ 2 over a finite field, Tate holds for one-cycles in H^(2e−2)(e−1), by hard Lefschetz (DeligneWeightsAndPurity §9.6; GEI21 Corollary 5.4, (1) ⇔ (3)). OAI26TCD Corollary 14.1 states it over finitely generated fields; the design adds that case if hard Lefschetz over such fields is available in the tree.

Status: published theorems cited with their locators. A3(a) over finite fields is equivalent to SurfaceTate(p) (GEI21 Corollary 5.4).

**A4. The statement-file headline (A) and its bridge.**
- The Picard, Kummer and adic packages with cycleZ, cycleQ and the Frobenius action (filed §1), and the standard packages with their pinning remark (filed §2).
- (a) Given SurfaceTate(p) for every p, there is a Picard package P such that for every prime ℓ there is a Kummer package for P at ℓ with the following property. For every finite field k, every smooth projective X over k with Krull dimension ≤ 2, every algebraic closure Ω and ℓ ≠ 0 in k, the range of cycleQ is the pullQ(Frob_X)-fixed part of HQ(X_Ω).
- (b) The same holds with cycleZ, HZ and pullZ, through A3(b).
- The bridge (filed §10): (C_ℚ) and (C_ℤ) of A1 and A3(b) are MotivesAndAlgebraicCycles §7.2's predicate and its integral form, with the Kummer class of EtaleCohomologyFoundations §0.9.

Sources: OAI26CC `Comparator.tate_divisors_surface` and `Comparator.tate_divisors_surface_integral`. The filed §11 and §10. Status T1 given A1, with A2 and the remark of filed §2(b) argued.

**S1. Consequences for one surface.** Let Y be a smooth projective surface over F_q and suppose (C_ℚ)(Y, ℓ) holds for one ℓ ≠ p.
- (a) Br(Y) is finite, including its p-part. For the prime-to-p part see TAT66 Theorem 5.2 (p. 436). For p ≠ 2 see MIL75 Theorem 4.1 (p. 525). In all characteristics see MIL86 Lemma 9.1 (p. 349) with the corrections of MIL88 §8 (p. 100), as used in OAI26TCD Lemma 13.1 (p. 62).
- (b) ρ(Y), the rank of the image of Pic Y in NS(Y_k̄), equals the multiplicity of q as a reciprocal root of the degree-two factor of ζ(Y, s). Equivalently, −ord_(s=1) ζ(Y, s) = ρ(Y). See TAT66 Theorem 5.2 (ii) ⇔ (iv) and MIL75 Theorem 4.1. The zeta function is that of WeilConjectures.
- (c) For Y geometrically connected, the Artin–Tate formula holds. See TAT66 §4, Conjecture (C) (p. 426); MIL75 Theorem 6.1 (p. 528) for p ≠ 2; MIL88 Remark 6.5 (p. 94) for the exponent. Characteristic 2 is as OAI26TCD Corollary 14.1, proof (p. 75), explains from Milne's later comments; the design must check that source before stating p = 2.

Hence, given SurfaceTate(p), (a)–(c) hold for every such surface of characteristic p. This is the second assertion of OAI26TCD Theorem 1.1 and the last sentence of Corollary 14.1.

**B1. Function-field BSD carriers.** Let K be the function field of a smooth projective geometrically connected curve B over F_q, and A an abelian variety over K with Néron model 𝒜 over B (NeronModelsAndSemistableAbelianVarieties §1.9).
- Ш(A/K) is the kernel of H¹(K, A) → ∏_v H¹(K_v, A) over all closed points v of B, with the p-part included.
- P_v is the local Euler factor of ArithmeticGaloisRepresentations §6.3 for A over K_v, and L(A, s) = ∏_v P_v(q_v^(−s))⁻¹, with all places included.
- Reg(A/K) is the absolute determinant of the Néron–Tate pairing between A(K)/tors and A^∨(K)/tors. The pairing is taken through the Poincaré bundle (JacobianChallenge Layer E). Heights use natural logarithms with weight log q_v; HeightsRationalPointsAndObstructions' polarized height is the same divided by log q.
- c_v = #π₀(𝒜_v)(κ(v)), and χ(B, Lie 𝒜).
- BSD(A) says: Ш(A/K) is finite, ord_(s=1) L(A, s) = rank A(K), and the leading coefficient is #Ш·Reg/(#A(K)_tors·#A^∨(K)_tors)·q^χ·∏_v c_v. See OAI26TCD (1.1) (p. 2), GS20 Conjecture 2.1, Proposition 4.4 and Corollary 4.5, and TAT66 §1.

Unconditional facts from the tree:
- A(K) is finitely generated, with finite torsion (HeightsRationalPointsAndObstructions §1.10, the constant field being finite);
- Reg ≠ 0 (§1.11);
- L(A, s) is rational in q^(−s) (InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T3; WeilConjectures);
- the P_v have rational coefficients independent of ℓ (NeronModelsAndSemistableAbelianVarieties §5.6).

The statement-file notions of filed §3 (bases, completions, degrees, Dual, NT, Regulator, local polynomials, Continuation, Néron models, volume and restriction data, formula) have comparison lemmas to these carriers, and the pinning remark of filed §3 is argued. Status T1, from the suppliers.

**B2. Finiteness of Ш.** For every prime p, given SurfaceTate(p), Ш(A/K) is finite for every abelian variety A over every global function field K of characteristic p. The route is the closed immersion of A into the Jacobian J of a complete-intersection curve Γ ⊂ A^∨ (OAI26TCD Proposition 13.2, pp. 62–63; compare KAH23 Remarque 1 and GEI21 Corollary 5.4, proof). Then:
- take a regular proper model Y of Γ over B (AdicCoefficientsAndComparisonsPartII §0.11);
- Ш(J/K) ≅ Br(Y) (TAT66 Theorem 3.1, p. 424; GEI21 Theorem 1.1);
- Br(Y) is finite by S1(a);
- the kernel of Ш(A) → Ш(J) is finite, since (J/A)(K) is finitely generated and H¹(K, A) is torsion.

GEI21 Corollary 5.4 also gives the converse.

**B3. Kato–Trihan.** For every abelian variety A over a global function field K, suppose the ℓ-primary part of Ш(A/K) is finite for one prime ℓ, with ℓ = char K allowed. Then BSD(A) holds. This is KT03, the main theorem (p. 541). It is a published theorem; the text is paywalled and was not read, so the locator is OAI26TCD's (§13.2, p. 63). It is not conditional on resolution. It is the class `KatoTrihan` of OAI26lib (filed §12(a)).

**B4. The function-field headline (B).**
- (a) For every prime p, given SurfaceTate(p), BSD(A) holds for every abelian variety A over every global function field of characteristic p, by B2 and B3. This is OAI26TCD Theorem 1.2 (p. 2).
- (b) Given SurfaceTate(p) for every p, the statement-file headline holds. Its conclusion is that there are a Picard package and a system of H¹-packages such that every base is good and the conclusions (1)–(9) of filed §12 hold. This follows from (a) and B1's comparison lemmas.

Sources: OAI26CC `Comparator.birch_swinnerton_dyer`, and the filed §13 with its route corrected (G3).

**R. Records** (statements about the collection's Lean, "by the repository's own account"; no headline takes them as hypotheses):
- (P_L) (filed §4(d)) and the library's own term for it;
- (R) and (R) ⇒ (R₀) (filed §5). (R) holds in the literature up to dimension 3 (AdicCoefficientsAndComparisonsPartII §§0.11–0.12); LogicAndDefinabilityInNumberTheoryPartII takes RS(F₂) as a hypothesis. OAI26lib states (R) as `SupportedLogResolution` and gives it a term, `supported_log_resolution`;
- the formal routes of filed §§11 and 13;
- the Lean class `MinSha` of filed §12(b).

| Filed | Here |
|---|---|
| §§1–2 | A4 (packages, pinning) |
| §3 | B1 (statement-file notions, with native carriers) |
| §4(a)–(c) | P |
| §4(d), §5 | R |
| §§6, 7, 8 | J6, J7, J8 |
| §9 | A1 (dimension 2), A2 (dimension ≤ 1 and the lemma (★)) |
| §10, §11 | A4 |
| §12(a) | B3 (unconditional) |
| §12(b) | B2 (given A1); the Lean class goes to R |
| §13 | B4 |
| §14(a) | A3 |
| §14(b), (c) | S1, A3(c) |
| §14(d) | B2 (Ш); the manuscript's leading-coefficient computation is not needed |

## Suppliers

All are on main, and so earlier in the merge order, except where an open pull request is named.

- **MotivesAndAlgebraicCycles:**
  - §7.2: the predicate, rational ⇒ integral over finite fields, and the recorded fibred-surface equivalences (G5);
  - §§2.4, 2.7: cycle classes and the étale realization.
- **EtaleCohomologyFoundations:**
  - §§0.9, 0.11: the Kummer first Chern class and the trace;
  - §F.1: cohomology of module sheaves;
  - §F.3: finiteness;
  - §§F.4.2, F.4.4, F.4.6: adic limits, integral finiteness and continuous actions.
- **SchemeAndStackFoundations:**
  - §2.1: the small étale site;
  - §2.22: the Brauer group;
  - §§3.4, 5.1: Pic, divisor classes and CH¹.
- PurityForFlatCohomology §7.4: regular local rings are factorial.
- WeilConjectures §§1.4, 3.2: zeta factors and their ℓ-independence. DeligneWeightsAndPurity §9.6: hard Lefschetz.
- InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T3: the Grothendieck–Lefschetz trace formula.
- **NeronModelsAndSemistableAbelianVarieties:**
  - §§1.1, 1.9: the mapping property and existence;
  - §2.2: component groups;
  - §5.6: local Euler polynomials.
- ArithmeticGaloisRepresentations §6.3: local Euler factors.
- **HeightsRationalPointsAndObstructions:**
  - §§0.9–0.10, 0.19–0.21: function-field heights and the Néron–Tate pairing;
  - §1.0a: native points;
  - §§1.9–1.11: trace, Lang–Néron and positivity.
- JacobianChallenge Layer E (§§E.3, E.4, E.6): the dual, the Poincaré bundle and Jacobians. AbelianSchemesAndArithmeticModuli A2.10: Néron–Severi.
- AdicCoefficientsAndComparisonsPartII §0.11: resolution of excellent surfaces, for B2. §0.12 is cited by J7's proof.
- ArithmeticTensorPrices §§8.5, 9.2, 9.3: geometric prices, wires and spectral points, for P(c).
- SpectralPointsOfPlacedTensors §§4.1–4.2 (open pull request, merge order 510) and AsymptoticSpectra §§1.2, 3.1: spectral points.
- ArithmeticTensorPricesPartII §9.3 (open pull request, merge order 512): context for G2 only.

## Consumers

No roadmap on main or in an open pull request takes divisor Tate in characteristic p, or BSD over global function fields, as an input. GrossZagierAndArithmeticHeightsPartII §2.2 proves Tate classes for one family of varieties and says, in its Checks, that the general Tate conjecture is not asserted there.

MotivesAndAlgebraicCycles must not cite this roadmap, because it is a supplier (G5). The likely consumers are:
- a later part that proves the joints J6–J8 from the manuscript's Parts I–II and so discharges A1's inputs;
- future roadmaps over global function fields that need finiteness of Ш or BSD, such as an arithmetic-statistics roadmap over F_q(t).

## Sources

All certified ones are recorded in `packages/DivisorClassesOnSurfacesOverFiniteFields/sources.toml` with their fetch data. No text was requested.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19, 2026 edition, paper.pdf at commit 25d68c0 of openai/math. Author-page, Apache-2.0, certified. Not refereed. Printed pages equal PDF positions. The labels of build/main.tex are not the printed numbers.
- **OAI26CC.** The statement files TateDivisorsSurface.lean and FunctionFieldBSD.lean. Author-page, certified.
- **OAI26lib.** The formal library, folders lean/OAI/AlgebraicGeometry/FunctionFieldBSD and lean/OAI/AlgebraicGeometry/Resolution. Author-page, certified. Machine-written, consulted as text only.
- **GEI21.** Geisser, J. Inst. Math. Jussieu 2021, arXiv v2: Theorem 1.1 and Corollary 5.4. Open repository.
- **GS20.** Geisser–Suzuki, J. Number Theory 2020, arXiv v2: Conjecture 2.1, Proposition 4.4 and Corollary 4.5. Open repository.
- **MOR19.** Morrow, J. Eur. Math. Soc. 2019, arXiv v2: Corollary 1.5, Proposition 4.1, Lemma 4.2 and Theorem 4.3. Open repository.
- **AMB18.** Ambrosi, Pure Appl. Math. Q. 2018, arXiv v3: Corollary 1.2.3. Open repository.
- **KAH23.** Kahn, Essential Number Theory 2023, arXiv v3: Théorèmes 1 and 2, Proposition 3 and Remarque 1, cited with the arXiv numbering. Open repository.
- **CTS09.** Colliot-Thélène–Szamuely, arXiv v3: §2. Open repository.
- **TAT66.** Tate, Séminaire Bourbaki Exposé 306 (Numdam): Theorem 3.1 (p. 424), Conjecture (C) (p. 426) and Theorem 5.2 (p. 436). Open repository.
- **MIL75.** Milne, Ann. of Math. 1975, the author's scan read through OCR: Theorems 4.1 and 6.1. Certified.
- **MIL86.** Milne, Amer. J. Math. 1986, the author's scan: Lemma 9.1. Certified.
- **MIL88.** Milne, Compositio 1988 (Numdam): Remark 6.5 and §8. Certified.
- **KT03.** Kato–Trihan, Invent. Math. 153 (2003): the main theorem, p. 541. Paywalled, so uncertified: cited by its locator alone.

## Risks

- **Every headline is conditional.** Each rests on (P′)_p and three joints whose only proof is an unrefereed, machine-written manuscript. (P) may be false: existence of geometric prices in characteristic p is open in the tree (ArithmeticTensorPrices §9.3(d); ArithmeticTensorPricesPartII §9.3 claims characteristic 0 only). If (P′)_p fails, A1 and everything after it are vacuous implications. The README must say "Given …" at every statement and must not present A1, A3 or B4 as theorems.
- **Statability.** J7 needs μ_n-gerbes, twisted bundles, root stacks and the frames of filed §7(b)–(c). These are far above the pinned libraries. J6 and J8 need long finite-dimensional definitions. The joints can stay README statements (G7). If the design tries to state them in Lean, `Suggested.lean` would need sorry'd data.
- **Carriers.** Tau Ceti pins no ℓ-adic cohomology of schemes. The statement files work around this with existential packages over Mathlib's `Sheaf.H`, one universe up, and need the comparison (★), for which no section of the tree was found. Ш over a global function field also needs a carrier: Mathlib's `ContinuousCohomology.tateShafarevich` may serve, and the design must check its universes and its places.
- **Ownership with MotivesAndAlgebraicCycles §7.2** (G5). MAC records the fibred-surface equivalences as its targets without carriers for Ш and BSD. The design must cite MAC wherever MAC states a part on carriers, and must never be cited back.
- **Sources.**
  - KT03 is paywalled. B3 is cited by its locator without the text, so its exact hypotheses must be checked against GS20 and OAI26TCD §13.2.
  - MIL75 and MIL86 are OCR'd scans, and their printed theorems assume p ≠ 2. Characteristic 2 in S1(c) rests on Milne's later comments; the design must locate them or restrict S1(c) to p ≠ 2.
  - KAH23's published numbering differs from arXiv v3.
- **Scope of A3.** Morrow's proof uses crystalline cohomology and a variational Tate statement. A3 is therefore stated with published locators and no route planned here; planning that route would need crystalline roadmaps.
