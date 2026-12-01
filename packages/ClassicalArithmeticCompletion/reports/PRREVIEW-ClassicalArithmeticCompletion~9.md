# Review of ClassicalArithmeticCompletion (pull request #3391 at 7e07ecc)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `e4921d5`. The change adds a paragraph, a *Needs* entry and a supplier contract to §7.44, and I checked all three against AdelicAlgebraicGroups AA.1.2 and AA.4.2, the README's ownership statements, `Suggested.lean`, the dependency check, the elaboration and the overlaps. The two strong-approximation statements are the same predicate and the same theorem. The new text makes AdelicAlgebraicGroups their owner and says that nothing is planned here. But the Scope section, the ownership index, §7.44's own instructions and `Suggested.lean` still make this roadmap the owner, so two owners remain (R01, P2). There are also two small corrections (one on untouched text) and one format note, none blocking. A human decides nothing here beyond the usual final approval.

## R01 (P2) — §7.44 now names AdelicAlgebraicGroups as the owner of the strong-approximation predicate and theorem, while the rest of the roadmap still owns them

An implementer reading the README cannot tell whether this roadmap is to prove the semisimple strong-approximation theorem. The theorem is still one of this roadmap's acceptance-test headlines, so the double ownership the change sets out to settle is still there.

The new paragraph at line 14698 says that AdelicAlgebraicGroups "owns the strong approximation predicate and this theorem" and that "no second predicate or theorem is planned here"; the new contract at line 16890 says the same. The head contradicts both:

- The Scope and ownership section, line 16692, says that Layer 7 owns "the strong-approximation theorem used in §7.44".
- The ownership index, line 16915, lists strong approximation under "Order foundations | §§7.10, 7.26, 7.44".
- §7.44 still says "prove strong approximation" (line 14696). At line 14714 it says to define `Approximation.HasStrongApproximation` and to state the theorem as `Approximation.strongApproximation`.
- `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` declares both: the definition at line 677, with a body, and the theorem at line 690, with `sorry`. Its module docstring (line 22) lists "strong approximation" among the headlines that have signatures in the file.

I compared the two declarations with AdelicAlgebraicGroups' `Approximation.HasStrongApproximation` (`TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean:350`) and `Approximation.hasStrongApproximation_of_simplyConnected` (`:375`). The density set is the same in both: products γy, with y equal to 1 at the finite places outside `S_f`. The quotient hypothesis is the same as well: an injective Hopf map, a non-surjective scalar map and noncompact `S`-points. So one predicate and one theorem have two owners.

The phrases "stated here in the form the norm-one application consumes" (line 14698) and "states them in the form it applies to the norm-one groups" (line 16890) are also inaccurate. §7.44 states the theorem for every connected semisimple simply connected G and every finite S, and line 14696 says so explicitly.

The direction the change chose agrees with the other roadmaps on main, which cite AdelicAlgebraicGroups §4.2 for this theorem: ShimuraVarieties `README.md:248`, SieveMethodsAndPrimePatterns `README.md:3717` and OrthogonalTamagawaAndLatticeMass `README.md:72`.

The smallest repair keeps §7.44's statement as the record and makes everything else name one owner:

- **Line 16692.** Replace "and the strong-approximation theorem used in §7.44" with "and applies in §7.44 the strong-approximation theorem of AdelicAlgebraicGroups AA.4.2".
- **Line 16915.** Move strong approximation out of the "Order foundations" row, into a row that names AdelicAlgebraicGroups AA.1.2 and AA.4.2 as imported.
- **Lines 14698 and 16890.** Replace "no second predicate or theorem is planned here" with what the head does. For example: "§7.44 keeps its statement; `Approximation.HasStrongApproximation` and `Approximation.strongApproximation` restate AA.4.2's predicate and theorem on this roadmap's point carrier and are discharged by them". Drop the "norm-one form" clause.

The author could instead drop the two declarations from `Suggested.lean`, together with "strong approximation" in its docstring's headline list, and name AA.4.2 there. That is a larger edit, because §7.44 backticks both names.

## C01 — Not all of the API listed in §7.44 for strong approximation is AA.4.2's

Line 14698 says that `Approximation.HasStrongApproximation` "and its supporting API below are those of AdelicAlgebraicGroups AA.4.2". AA.4.2 has most of that API:

- the equivalence with density away from S;
- enlargement of S;
- `G(𝔸_F^S)=G(F)U`;
- the converse through the compact-open basis.

These are at AdelicAlgebraicGroups `README.md:3813–3822` and `:4107–4109`. The second bullet at line 14719, however, also says that finite products preserve strong approximation, and AA.4.2 states no such clause. It is only implicit in the route of its semisimple theorem (`:4110`). A reader of the sentence would look for it there and find nothing. Either say "except preservation under finite products, which is a target here", or cite where it is stated.

## C02 — Untouched text: §7.26 constructs `SL₁(C)` itself, while AdelicAlgebraicGroups AA.3.4 constructs `SL₁(D)` and lists §7.26 as its consumer

This is in `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md`, §7.26, line 14260. The section constructs SL₁(C) for every central simple C, division algebras included, and cites neither AdelicAlgebraicGroups section. AdelicAlgebraicGroups constructs SL₁(D) for a central division algebra D (`README.md:3045–3046`, in its §3.4). Its consumer table (`:5249`, the row this pull request edits) says that §7.26 "builds the norm-one groups of the simple components on `SL₁(D)`". The two texts disagree about who builds SL₁(D), which is the same kind of ownership question R01 settles for strong approximation. It belongs in a separate pull request: §7.26 would either cite AA.3.4 for the division-algebra case, or the consumer row would say that §7.26 builds its own.

## N01 — The supplier's theorem name looks like one of this roadmap's own names

Line 14698 writes AdelicAlgebraicGroups' theorem as `Approximation.hasStrongApproximation_of_simplyConnected`. That is the same `Approximation.` prefix this roadmap uses for its own declarations, but this roadmap's `Suggested.lean` does not declare the name. Writing it as `TauCetiRoadmap.AdelicAlgebraicGroups.Approximation.hasStrongApproximation_of_simplyConnected`, or describing it in prose, would make the attribution unambiguous. The same applies to the contract at line 16890.

## Verified sound

### Previous findings

The previous review of this folder (pull request #1409 at a00d041) was an acceptance with no open finding. Nothing carries over.

### Adversarial table

The first nine rows cover the statements the diff adds and the statements R01 and C01 touch. The remaining rows cover the seeded sample. None of the fifteen seeded targets falls in the changed or affected passages: a scan of each for 7.44, strong approximation and AdelicAlgebraicGroups found 0 hits. Their locators were therefore not reopened; their statements were recomputed.

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| :14698 the predicate "is AA.4.2's" | Suggested.lean :677 vs AA Suggested.lean :350: both are density of {γy : y_v = 1 for finite v ∉ S_f}, γ on the left. H = F: one point, dense on both sides. G_m/ℚ, S_f = ∅: x₂ = 2, U₅ = 1+5ℤ₅, rational points ±2 ≢ 1 mod 5, false on both sides. | same predicate |
| :14698 the theorem is AA.4.2 "Strong approximation for semisimple groups" | :690 vs AA :375: the hypothesis hS matches clause for clause. SL₂/ℚ, S = {∞}: quotients SL₂ and PGL₂ have noncompact real points, both conclude; SL₂(ℤ) → SL₂(ℤ/N) is onto. D¹_definite × SL₂: the quotient D¹(ℝ) ≅ SU(2) is compact, so the hypothesis fails on both sides. | same theorem |
| :14698 its absolutely almost simple case is *strong-approximation-sufficiency* | An absolutely almost simple G is F-simple; its nontrivial quotients are central-isogeny images with the same compactness, so hS ⟺ G_S noncompact, which is AA :4073–4076. Definite D¹, S = ∞: excluded on both sides. | holds |
| :14698 "supporting API below are those of AA.4.2" | :14718 projection ⟺ AA :3817; enlarging S ⟺ AA :3821; finite products: absent from AA :3786–4133; :14720 G(F)U ⟺ AA :3820; converse ⟺ AA :4109. | one clause unsupported (C01) |
| :14698 "the restricted-product comparison is AA.1.2" | §7.44 API :14704–14708 vs AA :719–733 (*restricted-product-comparison*, independence of model and S). G_a/ℚ: 𝔸_f = Πʳ(ℚ_p, ℤ_p) on both sides. | holds |
| :14698, :16890 "no second predicate or theorem is planned here" | Head: :14696 "prove", :14714 "define … State the theorem as", Suggested.lean :677 and :690, docstring :22, Scope :16692, index :16915. | contradicted (R01) |
| :14698, :16890 "in the form the norm-one application consumes" | §7.44 :14696 quantifies over every connected semisimple simply connected G and every finite S ("not only to the norm-one application"); Lean :690 quantifies over every G and S_f. | contradicted (R01) |
| *Needs* :14729 + AA.1.2 and AA.4.2 | AA is on main; AA.1.2 at :679 and AA.4.2 at :3786 on main, and at :685 and :4282 at #3027's head. AA cites this roadmap only in Downstream consumers (:5249). The dependency check reports 0 problems. | holds |
| Contract :16890, four clauses | Predicate AA :3816; equivalence :3817–3820; G(𝔸^S) = G(F)U :3820–3821; semisimple theorem :4104–4122; AA.1.2 restricted product :719–726. | holds |
| 1.5 (:192) | p = 3: χ(2) = −1, conductor ∣ 3, ≠ 1, so 3. p = 2: trivial, conductor 1 (excluded). Even ⟺ p ≡ 1 mod 4: χ₅(−1) = (4/5) = 1, χ₃(−1) = −1. | holds |
| 1.18 (:589) | 2·(3/2)² = 9/2 = 18·(1/2)², with 18 not squarefree. −3·2² = −12 = −3·(−2)², and 3c² = −12 has no solution. d = −1 is squarefree in ℤ. | holds |
| 2.70 (:4190) | k = 2, d = 4, c = 3, e = 4: 7 = 2·3 + 1, c′ = 3 ≤ 4, while a bound of 2 fails. In general c + e ≤ 2d, so ⌊2d/k⌋ ≤ d. k = 3: [3] and [0,1] both give V = 3. | holds |
| 3.58 (:6326) | ℤ₍₂₎[i] at π = 1+i, q = 2: w₂(2,3,4) = 1, 1, 3, so I₂ = I₃ = π⁻¹V and I₄ = π⁻³V; v_π(24) = 2·3 = 6. ℤ₍ₚ₎: w_p(n) = v_p(n!). | holds |
| 4.12 (:7202) | n = 4: 16 − 7 = 9, x = ±3. n = 6: 57 is not a square. n = 0, 2: x² = −6, −3. Factor pair (7, 1): 2^(m+1) = 8, so m = 2. | holds |
| 4.87 (:9184) | k = −2: x₁ = x₂ = 3 gives x₃² − 9x₃ + 20 = 0, so x₃ ∈ {4, 5}; x₃ ≤ 4.5 gives (3,3,4), and 9+9+16−36 = −2. k = −4: discriminant 81 − 88 < 0, so ∅. x₁ = 2: (x₂ − x₃)² = k − 4 < 0. | holds |
| 4.96 (:9400) | (2,a,a): 4 + 2a² − 2a² = 4. V₁(2,a,a) = (a² − 2, a, a). (−1,1,1): 3 + 1 = 4. Δ(2,2,2) = 9 − 16 = −7 < 0. | holds |
| 4.101 (:9519) | 25 + 169 + 37636 = 37830 = 3·5·13·194. gcd(13, 194) = gcd(13, 12) = 1; gcd(5, 194) = 1. | holds |
| 6.15 (:11685) | h(2) = log 2, so h(2ⁿ) = n log 2. M(φ) = φ, degree 2, so h(φ) = ½ log φ and h(φ⁵) = (5/2) log φ. n = 0: H = 1, h = 0. | holds |
| 6.24 (:11936) | Quartic: τ + τ⁻¹ = 2.618 = φ², 2cos θ = 0.382, polynomial X⁴ − 3X³ + 3X² − 3X + 1. \|0.19098 + 0.98159i\|² = 0.99999 and τ⁻¹ = 0.46432. Lehmer: degree 10. | holds |
| 6.43 (:12398) | 1/(z−2) = Σ_{j≥1} 2^(j−1) z^(−j) for \|z\| > 2. √(1−1/z) has a₁ = −½. The z⁻¹ coefficient of z^k G is a_(k+1). | holds |
| 7.12b (:13873) | ℚ₃ quadratic: 3^(−1·(1+0)) = 1/3 = (−i/√3)/(−i√3). ℚ₃(√3): f = 1, v₃(12) = 1, so a = 0 + 1 = 1. ℚ₂(i): v₂(−4) = 2. | holds |
| 7.48 (:14815) | ℤ/6 ⊗ ℤ_p ≠ 0 ⟺ p ∈ {2, 3}. [ℤ : 2ℤ] = 2, so they differ only at 2. A field has no nonzero primes. | holds |
| 7.74 (:15408) | Tr(ζ_p) = −1. Tr_{ℚ(i)/ℚ}(a+bi) = 2a, image 2ℤ ≠ ℤ, consistent with wild ramification at 2. | holds |
| 7.120 (:16432) | Abelian groups: one-dimensional characters, indicator ≠ −1. Odd order: only the trivial character is real. Q₈: the 2-dimensional character has indicator −1. 2t(W) = 0. | holds |

### Counts

- **Source locators.** The change adds no source locator, so 0 were opened. Seeded locators were not reopened, since none falls in the change. The README carries 1107 anchored locators.
- **Library declarations, at Mathlib `1b1ccf4` and Tau Ceti `2fd255d`.**
  - A grep of both pins for strong approximation finds 0 declarations.
  - `TauCeti.simplyConnectedSemisimpleCommHopfAlgProperty` is in `TauCeti/Algebra/AlgebraicGroup/SimplyConnected/Basic.lean`.
- **Cross-roadmap citations resolved.** These are AA.1.2, AA.4.2 and *strong-approximation-sufficiency*, plus AdelicAlgebraicGroups' `Suggested.lean:350` and `:375`. I resolved them on main and at #3027's head.
- **Dependency check**, output verbatim: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- **Automatic checks on my run.** Every check passes except two:
  - the backticked-name check, whose one hit is N01;
  - the check for edits outside the folder, which lists the seventeen other folders this pull request revises.
- **Elaboration.** `lake env lean TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` exits 0, with 45 `sorry` warnings and 0 errors; the only other output is the two `#check` pins.
- **Signatures.**
  - `Suggested.lean` is unchanged since `e4921d5`.
  - A copy of the signature file with 75 `#check @` lines elaborates. Its only errors are the two spurious entries `targets` and `group`, which come from docstring words.
  - The README–Lean comparison of the earlier reports stands, and nothing changed.
- **Overlaps.** The open pull request #2772 also changes this README, but only two reference lines (17097, 17389), so it does not conflict. No dropped id is cited, and no id is defined only by an open revision.

Overlap check: I searched EffectiveDiophantineMethods, ComputationalNumberTheory and ArithmeticDynamics on main for the changed object, and AnalyticNumberTheoryPartI, CharacterSumsOverFiniteFields, DiophantineApproximationAndTranscendence, GeometryOfNumbersAndQuadraticArithmetic and HeightsRationalPointsAndObstructions at #3027's heads. None states strong approximation for algebraic groups; HeightsRationalPointsAndObstructions names AdelicAlgebraicGroups §4.2 as its owner. The shared object, the strong-approximation predicate and the semisimple theorem, is owned by AdelicAlgebraicGroups AA.4.2 (R01). No roadmap is in the results-and-headings list.

Ownership against the other open pull requests was checked through the roadmaps tool only; no checkout of #2772 or #3027 was supplied.

Source independence: 2 passages compared (the new paragraph of §7.44 and the new contract, changed passages only), with 2 sources: the AdelicAlgebraicGroups README AA.1.2 and AA.4.2, and Rapinchuk Theorem 2.3, which is named but not quoted. They share nothing beyond declaration and section names. The largest share is Johnston, *Notes on Galois Modules*, with 65 of 1107 anchored locators. Contents were not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 7 reaches Taylor's 1981 proof of Fröhlich's conjecture for tame extensions, and §7.44 supplies the Eichler-condition strong approximation (Rapinchuk 2012; Jacobinski 1968) that its locally free class-group computations use. Layer 6 reaches Smyth (1971) and Dimitrov's Schinzel–Zassenhaus theorem (2019), and Layer 4 reaches Bourgain–Gamburd–Sarnak (2016). This rests on the README's overview and references.

## Not verifiable

- None. The changed passages add no locator, and the seeded targets fall outside the change.

Automatic checks set aside as false positives: the check for edits outside the roadmap folder, which lists the seventeen other roadmap folders this pull request revises as its own.

## Source issues

- none

## For the human reviewers

- none
