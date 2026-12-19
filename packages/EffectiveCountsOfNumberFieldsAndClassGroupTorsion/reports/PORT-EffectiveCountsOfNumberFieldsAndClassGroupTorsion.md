# PORT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion

## Result

- Branch: `roadmap/effective-counts-of-number-fields-and-class-group-torsion`, from `3e7ef4e`.
- Head commit: `475656ad944e0aeebc9e0a586a5dd76255392420`, "EffectiveCountsOfNumberFieldsAndClassGroupTorsion: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/{README.md,Suggested.lean,metadata.toml}` and nothing else.
- Build (`lake build TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsion.Suggested`): `Build completed successfully (7284 jobs).` Two warnings, both `declaration uses `sorry`` (lines 193 and 205: the two headline theorems). No other warning, no error.
- Gate: `gate EffectiveCountsOfNumberFieldsAndClassGroupTorsion: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- Dependency check, verbatim: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)` (no UPWARD, CYCLE or moved: line).
- Sections check, verbatim: `sections: 0 finding(s) against 3e7ef4e918c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- Citation resolver on the ported README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

This roadmap builds the arithmetic of log tangent vectors at a point with coordinates in a number field and uses it to count rigid rational points, the points with no small first-order deformation. Over any number field it defines places with a step normalisation that extends the absolute values of ℚ, integer polynomials and relations of size g, the tangent space 𝒯_g(y; S) to the relations of size g of a point, relations of bounded degree and height, and the log tangent norm, whose unit ball at a prime consists of the vectors integral up to one simple pole along the vector of orders of the point; over ℚ it defines slow log tangent vectors, rigid points and growth scales. It states, as an explicit hypothesis 𝒮, the short-tangent statement (a point either has chosen coordinates on a hypersurface of small height or carries as many short tangent vectors as chosen coordinates), and proves two headline theorems: a set U ⊆ ℚ all of whose k-tuples lie on nonzero polynomials of degree at most κ and coefficient height at most H ≥ 1 has at most exp(49·(κ+1)^k·H) elements; and, under 𝒮, for every growth scale σ and level s with #ι, g ≤ σ(s) and η ≥ 0, at most T₄(σ(s+26))·e^(H/σ(s))·e^(Σ η_l) points of ℚ^ι of height at most H are rigid. Layer 1 fixes the objects its continuation counts: Malle's index of an automorphism on the embeddings of a number field, the fields of bounded degree unramified outside m, and the tower constants. The roadmap is the base of a development whose later parts count number fields of bounded degree and bound torsion in their class groups.

## Roadmaps this one depends on that are still pull requests

None. The four supplier roadmaps (ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1, ArithmeticStatisticsPartV §3.9, ArithmeticGaloisDuality §R02.3.1) are on main; the completed roadmap GlobalNumberFields (Layer 0) and GlobalFields (§§0.1, 0.4) are named in prose only and are on main. No id this README cites is dropped by an open pull request (overlaps report: none).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form: 13 definitions with real bodies (one a structure), all needed by the statements, the proposition `ShortTangentStatement` and the two headline theorems; no padding, no sorry'd data, no `set_option`. The changes to the file are supplier repairs:

- `placeOrd` at a prime is now Tau Ceti's `Valuation.ord (v.valuation F) x` instead of the inline `-WithZero.log (v.valuation F x)` (the same term: `Valuation.ord_def`), with the import `TauCeti.RingTheory.Valuation.Discrete.Order`; its docstring names Tau Ceti's order.
- The Layer 4 section comment follows the renamed layer (below).

Headline theorems: 𝒮 is a hypothesis (no target proves it, so it stays a `def … : Prop`, as the review decided); 4.1 and 6.3 are stated; no other headline exists. The docstring's "Every headline is statable at the pins" holds.

Signature check: I appended `#check @name` for all 16 declarations to a temporary copy of the file and built it once. Every elaborated type carries its own binders (`[NumberField F]`, `[Fintype ι]`, `[Fintype τ]`); `finite_and_ncard_le_of_small_hypersurfaces` has `1 ≤ H` and no hypothesis on k; `finite_and_ncard_rigidPoints_le` has `ShortTangentStatement`, `Fintype.card ι ≤ σ.size s`, `g ≤ σ.size s`, `∀ l, 0 ≤ η l`, `0 ≤ H`. Each agrees with its README statement; nothing changed. The same copy elaborated three tests of the changed `placeOrd`: value 0 at x = 0 (`Valuation.ord_zero`), equality with `-WithZero.log (v.valuation F x)` (`Valuation.ord_def`), value 0 at an infinite place (`rfl`). `#min_imports` reported the header as minimal (it notes that `Mathlib.Algebra.MvPolynomial.PDeriv` and `Mathlib.RingTheory.RamificationInertia.Ramification` are also re-exported; both are needed modules and stay). A second temporary copy importing Mathlib and the Tau Ceti modules concerned elaborated `#check` of all 82 Mathlib and Tau Ceti names the README cites. The file was restored before the build above.

## Supplier replacements and duplication removals

- **Order at a prime → Tau Ceti `Valuation.ord`.** Tau Ceti's `Valuation.ord v f = -WithZero.log (v f)` (TauCeti/RingTheory/Valuation/Discrete/Order.lean, with `ord_def`, `ord_zero`) is exactly the package's order at a prime. Section 2.1 now defines ord_𝔭 as that order of Mathlib's adic valuation, the scope section lists it as already in Tau Ceti, and the contracts list `Valuation.ord`, `Valuation.ord_def`, `Valuation.ord_zero`. The roadmap keeps the step, the order and step as functions on all places (0 at the infinite places), the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, integrality and the scaling under restriction.
- **Scaling of the order under restriction.** The route of the restriction bullet of 2.1 now cites Mathlib `IsDedekindDomain.HeightOneSpectrum.valuation_liesOver` (v(x)^e = w(x)), with `Valuation.ord_def` and Mathlib `WithZero.log_pow`; the 2.1 needs line and the Mathlib contract list them.
- **GlobalFields.** GlobalFields §0.1 defines ord_v at a discrete place and §0.4 proves ord_w = e_w·ord_v, for places as classes of absolute values on a global field. 2.1 works with the prime ideals of 𝓞_F (Tau Ceti's `TauCeti.GlobalNumberFields.Place`), so nothing is cited from it; one clause in "Scope and ownership" says how the two differ.
- Duplication sweep, by object, against every roadmap on main and the 53 open roadmap pull requests whose heads the brief gives: searches for the log tangent norm, growth scales, rigid points in this sense, the short-tangent statement, slow tangent vectors, relations of size g, tangent spaces to relations, relations of bounded degree and height, fields unramified outside m, the index of an automorphism on embeddings, the step of a place, the tower inequality 2^t·T_(k+1)(y) ≤ T_(k+1)(y+t) and classes of nearly equal numbers. "Rigid point" occurs elsewhere only in the rigid-analytic sense, which the Conventions set apart. ExplicitConsequencesOfAbc §2.1 (open, later in the merge order) has towers with monotonicity and x < T₁(x), not 2.8(v); ExplicitConsequencesOfAbcPartII §4.1 counts elements of bounded height in a number field, which 4.1 uses only as a one-line route step over ℚ. LatticeSystemsWithRealScalingAndPlaces, ArithmeticTensorPrices(PartII), ArithmeticGaloisRepresentations (which uses `relativeAbsValue`, no order or step), SubspaceTheorem and GlobalFields own nothing this roadmap states. Tau Ceti's `normAbs` (Global/Places/Basic.lean) is the global-degree normalisation, not this one. No further removal.
- Ownership: this roadmap owns 2.1 because the statement belongs with the completed roadmap GlobalNumberFields (Layer 0), to which no section can be added; the README says so in 2.1 and in the scope section. `additions.json` keeps its one record (supplier this roadmap, 2.1); nothing is written outside the folder.

## Review remarks

- REV-PKG~2 C01 (the route of 4.1 is the source's): already applied in the package ("The route is the source's, except that the polynomials are counted directly over ℚ …"); kept.
- REV-PKG~2 N01 (the Summary does not name the absolute value 2.1 takes from Tau Ceti): applied. The Summary's Tau Ceti clause now reads "Tau Ceti supplies the type of places of a number field, the absolute value at a prime normalised to restrict to the p-adic absolute value on ℚ, the order of a discrete valuation, the extension of automorphisms …, and towers of twos."
- The README was already in the shape the brief asks for (Summary, How to read the build, Conventions, Layers 1–6 each with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References); no reordering was needed.

## Fixes from the reviewer's read of the whole README

1. Layer 4 was titled "Two counting lemmas over ℚ", but 4.2 is a lemma about real numbers. Renamed "Layer 4: Points on small hypersurfaces and classes of nearly equal numbers" (README heading, the guide to the layers, the Lean section comment); id and content unchanged.
2. 2.1 restated the order at a prime, which Tau Ceti has (above).
3. 2.1 cited GlobalNumberFields as "its layer on places, completions and the product formula"; it now names the layer by its id, "its Layer 0, on places, completions and the product formula" (heading on main: `### Layer 0: places, completions, and the product formula`).
4. Conventions, "Lettered statements": "Sections without a letter, such as 2.9, are added next to the lettered ones" read as process narrative; now "stand next to".

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | yes, on main (`### 0.7 Discriminant-ordered fields`, label **Number fields ordered by discriminant.**) | yes: embedded fields as finite-dimensional intermediate fields ℚ ⊆ K ⊆ A, A of characteristic 0; n/#Aut(K/ℚ) embedded representatives for A algebraically closed | none |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main (`### 3.1 Field counts and class-group statistics`, label **Torsion count of class groups.**) | yes: h_m(K) = Nat.card {c : ClassGroup (𝓞 K) // c^m = 1}, 1 ≤ h_m(K), isomorphism invariance | no needs line cites it |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main (`#### Malle invariants of a permutation group`) | yes: ind(g) = n − #orbits of ⟨g⟩ = Σ(length − 1), and ind(g) = #support(g) − #cycles(g) for g ∈ S_n | none |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: unramified outside S through `Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal`; **Hermite: finitely many extensions of bounded degree unramified outside a finite set**, realised by `RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (Tau Ceti, read at the pin: intermediate fields of an arbitrary Ω over K, S a finite set of finite places, degree ≤ n) | none |

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (i)–(iii), Checks | ℚ; ℚ(√2); ℚ(∛2); ℚ(ζ₇+ζ₇⁻¹) | ℚ: one embedding, index 0, Ind(a) ∀a; transposition 2 − 1 = 1; 3-cycle 3 − 1 = 2 = n − 1; moved points would give 3, nontrivial cycles 1; n ≥ 2: 1 ≤ ind ≤ n − 1 < a | holds | none |
| 1.2 (i)–(iii), Checks | m = 0, 1, 2; d = 0, 1, 2; n = 0 | U(2,2): discriminants 1, −4, 8, −8 (four fields), −4 ∤ 2; U(2,0) ⊇ all quadratic fields; (dl+1)+40 = dl+41; 40² = 1600, 41² = 1681; A(d,0) = T₄(1) = 2^16 = 65536 | holds | none |
| 2.1 definition (order now `Valuation.ord`), API, Checks | x = 0; ℚ(i) at (1+i) and (3); 12 on ℚ; k = ℚ(i) ⊂ ℚ(ζ₈) | ord 0 = 0 (`Valuation.ord_zero`, elaborated); (1+i): N = 2, e·f = 2, values 1/2, 1/4, roots 2^(−1/2), 1/2 = exp(−2·(log 2)/2); (3): 1/9, root of order 2 is 1/3 = exp(−log 3), root of order e alone 1/9; (1/4)(1/3)·12 = 1; restriction: ord_w(1+i) = 2·1 = 2, step_w = (log 2)/4, exp(−2·(log 2)/4) = 2^(−1/2) = abs_q(1+i); −log(v(x)^e) = −e·log v(x) (`WithZero.log_pow`) | holds | ord cited from Tau Ceti |
| 2.1 value group, integrality | x = 1/2, i in ℚ(i); n ∈ ℤ | abs_𝔭(x) ≤ exp(step) ⟺ −ord ≤ 1; abs_𝔭(x) < 1 ⟹ ord ≥ 1 ⟹ abs_𝔭(x) ≤ exp(−step); abs(1/2) at (1+i) = 2 > 1; abs_𝔭(n) = abs_p(n) ≤ 1, = 1 iff p ∤ n, abs(0) = 0 | holds | none |
| 2.2 API, Checks | 2X²+2X+2; X−12; X²−2; 3a²−b; S = ∅; g = 0 | sums 6 (≤ 8, > 4), 13 (≤ 16, > 8), 3 ≤ 4, 4 ≤ 4; product 2^g·2^g′; sum 2^g + 2^g′ ≤ 2^(max+1); S = ∅: integers n with abs(n) ≤ 2^g | holds | none |
| 2.3 (i)–(v), Checks | 12; (12, 144), g = 0…4 | lowest coefficient −12·q(0), of absolute value ≥ 12 > 8; size-1 relations at (12,144): 12a + 144b + c = 0 with abs(a) + abs(b) + abs(c) ≤ 2 forces 0, so 𝒯₁ = ℚ²; X₂ − X₁² (sum 2 ≤ 4) gives 𝒯₂ = 𝒯₃ = span(1, 24); X₁ − 12 (13 ≤ 16) gives 𝒯₄ = 0; X_d − X_a + X_b sum 3 ≤ 4; X_l − c sum 2 ≤ 2; (v): constants s = x_(c(a)) become X_(c(a)), derivative terms carry u_(c(a)) = 0 | holds | none |
| 2.4 API, Checks | empty tuple; H < 0; (t, t²); 12 | nonzero constant has no zero; nonzero polynomial has a coefficient of height ≥ 0 > H; h(±1) = 0; X/4 − 3: heights log 4, log 3 | holds | none |
| 2.5 (i)–(v), Checks | (3,9) at 3; (2,4) at 2; 12; 0; ι = ∅ | (1/3, 2/3): (1/3)·3 = 1, minor 2/3 − 2/3 = 0, norm 1; (1/3, 0): minor 2/3, of 3-adic absolute value 3; at 2: abs₂(o₂) = 1/2, so ξ₂ ∈ ℤ₂, ξ₁ ∈ (1/2)ℤ₂, minor 2ξ₁ − ξ₂ automatic; Λ₁₂ = (1/3)ℤ (ord₂ = 2, ord₃ = 1); Λ₀ = ℤ; converse of (i) with c = ξ_(l₀)/o_(l₀); empty supremum 0 | holds | none |
| 2.6 API, Checks | x_l·b_l; x = 12, u = 4; τ = ∅ | quotients b_l: coordinates ≤ 1, minors abs(o_m) ≤ 1, length 0; 1/3 at 3: (1/3)·3 = 1, at ∞ 1/3 = e^(−log 3); least nonzero abs(ξ) in (1/3)ℤ is 1/3; empty sum 0 ≤ ℓ iff ℓ ≥ 0; Σa_t u_t = 0 ⟹ Σa_t u_t/x = 0 | holds | none |
| 2.7 (i)–(iii), Checks; Layer 2 example | 12; 0; ι = ∅; (12, 144) | v/12 ∈ (1/3)ℤ iff v ∈ 4ℤ, rigid iff 12e^(−η) < 4 iff e^η > 3; abs(v) ≤ e^(−η)·0 forces v = 0; v = q(1,24), v/y = (q/12, q/6): at 2 q ∈ 4ℤ₂, at 3 q/4 ∈ ℤ₃ and minor 2q/12 − q/6 = 0, at p ≥ 5 q ∈ ℤ_p, so q ∈ 4ℤ; box abs(q) ≤ 12e^(−η₁), abs(24q) ≤ 144e^(−η₂) | holds | none |
| 2.8 (i)–(v), Checks | X = 0, 1, 2; s = 0, 1, 2; k = 0, 1 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s + 2; s² + s + 1 ≤ (s+1)²; X = 1: σ₁(0) = 3 > 1; k = 0: 2^t·2^y = 2^(y+t) (equality); k = 1, y = 0, t = 1: 2·2 = 4 = T₂(1); induction T_j(y+t) ≥ T_j(y) + t from 2^t·a ≥ a + t | holds | none |
| 2.9 (i)–(iv), Checks | σ(s) = 2; s ↦ 2^(s+1); σ_X | 8 ≤ σ³, so (8σ)^20(σ+1) ≤ σ^80·σ² = σ^82 ≤ σ^256 ≤ σ(s+8); 3σ² ≤ σ⁴ ≤ σ(s+2); 4² = 16 > 8; 2^(s(s+1)) ≥ s + 1; s(s+1) + s + 1 = (s+1)² ≤ (s+1)(s+2) | holds | none |
| 3.1 𝒮 and (a)–(d), Checks | ℚ; ℚ(i); τ = ∅; B = 0; r = 0, B = 1 | bracket ≥ 0 + 1 + 0 and Q^κ ≥ 1, so B·ℓ ≥ 1: B = 0 impossible, ℓ ≥ 1/B > 0; ℚ: 0 + (1 + 0)^κ + 0 = 1; ℚ(i): log 4/2 = log 2; (8·1)^20·1 = 8^20; x = (2): X − 2, heights 0 and log 2 | holds | none |
| 4.1 statement, route, Checks | k = 0; κ = 0, k ≥ 1; k = κ = 1; H = 0 and H = 1/100 | k = 0: hypothesis fails at the empty tuple; κ = 0: nonzero constants vanish nowhere, U = ∅, #S·κ = 0; (2e^H + 1)e^H ≤ 3e^(2H); monomials C(κ+k, k) ≤ (κ+1)^k; T(2H + log 3) + TH ≤ 5TH (log 3 = 1.099 < 2H); k = κ = 1: 3e^(4H) ≤ e^(98H); H < log 2: U = {0, ±1}, 3 > e^(98H) = 1 at 0 and 2.664 at 1/100 | holds; H ≥ 1 needed | none |
| 4.2 route, Checks, example | R = Y = 1; R = 4, Y = 1; r = 2, s = −2; r = 0 | floors in [−2RY − 1, 2RY]: 2(4RY + 2) + 1 = 8RY + 5 ≤ 13RY; R = Y = 1: n ∈ {−2,…,2}, 11 values; e^(1/2) − 1 = 0.649; ⌊8 log 1.1⌋ = ⌊0.762⌋ = 0, ⌊8 log 1.2⌋ = ⌊1.459⌋ = 1; 4R > 2 | holds | layer renamed |
| 5.1 route | α = ∅; x_l = 0; x_(c(a)) = 12 | 𝒮 at B = g = r = σ(s): hyp. 4 from (8σ)^20(σ+1) ≤ σ(s+8); hyp. 6: Q^κ ≤ σ(s)·L; #M ≥ e^((n−1)L)(2n)^(−n); values ≤ ∏(q_a e^L + 1) ≤ (2e^((2b+1)L))^#α; gap ≥ 2L > n·log(4n) ≥ n·log(2n) + #α·log 2; abs(v_l) ≤ Σ(θ_t/2)e^(ℓ_t) = e^L/2; v vanishes where x does; q = 6 ≤ 144 | holds | none |
| 5.2 route, Checks | σ(s) = 2; all y_j equal; η = 0, L = log 2 | M₀ ≤ (σ(s+4) + 1)σ(s) ≤ σ(s+4)², M₀ + M₀² ≤ σ(s+4)^5 ≤ σ(s+8); heights ≤ 2σL + log 2 ≤ (2σ+1)L; σ(2σ+1) + 2 < σ(s+4) + 1; abs(v_(j,l)) ≤ e^L·abs(y_(j,l) − y_(0,l)) ≤ e^(−η_l)·abs(y_(j,l)); 2·abs(2−1) = 2 ≤ 2 but 2·abs(1−2) = 2 > 1; X₀ − X₁ degree 1 height 0 | holds | none |
| 6.1 route | one point; ι = ∅ | log₂ 49 = 5.61 < 6; 6 + κ² ≤ κ³ (κ ≥ 16); κ⁴ = 2^(2^(a+2)) = T₂(a+2), a = σ(s+16); Q^κ ≤ T₃(a+2) ≤ T₃(σ(s+22)) as σ(s+22) ≥ σ(s+16) + 6; 49(κ+1)^(k+1)·L/Q = L; L/Q ≥ 1 | holds | none |
| 6.2 route, Checks | ι = ∅; y_l = 0 | R = e^(η_l + L) ≥ 1 needs η_l ≥ 0; abs(log abs(a/b)) ≤ max(log abs(a), log b); 18σL ≤ L²/2 iff L ≥ 36σ, L²/2 ≤ e^L; e^(Σ(η_l + 2L))·e^(#ι·L) = e^(3#ι·L + Ση) | holds | none |
| 6.3 statement, route, Checks; Lean | y = 0 with η → −∞; ι = ∅; 12 | 3σ² ≤ σ⁴ ≤ σ(s+3), H ≤ σ(s+3)L; 3σ·H/(3σ²) = H/σ; e ≤ 4: e^(3σL₀) ≤ 2^(6σL₀); 6σ ≤ 2^(σ(s+25)); 2^(T₃(σ(s+26))) = T₄(σ(s+26)); y = 0 rigid for every η while the bound falls below 1 once η < −log T₄ − H/σ | holds; η ≥ 0 needed | none |

## Ownership against open pull requests

Checked: the 53 open roadmap pull requests whose heads the brief gives (by object, above), and the `roadmaps grep` index for the vocabulary. None owns an object of this roadmap. No open pull request changes this roadmap or drops an id it cites (overlaps report, rechecked).

## Unresolved

- Carried from the accepted review, for the maintainers (not findings): the only source, LSABC26, is an unrefereed Lean repository; every theorem of Layers 5 and 6 and the headline count assume 𝒮, whose proof no roadmap plans.
- The continuation is named in prose ("Its Part II", "a third part"); the board holds it at the design stage as EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII and PartIII, which are not yet roadmaps, so the README does not cite them by name.
- Nothing suspicious was found in the text read.


Pull request: #7301 (roadmap/effective-counts-of-number-fields-and-class-group-torsion at 475656a)
