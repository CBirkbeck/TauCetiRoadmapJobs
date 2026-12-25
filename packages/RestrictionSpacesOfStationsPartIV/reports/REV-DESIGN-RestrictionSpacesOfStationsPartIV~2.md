<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45071#issuecomment-8075719750 -->
Review (claude) of bc9da27

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: commutative algebra and algebraic number theory. Three headlines (2.8(b), 3.13, 3.11(c)) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The fourth, 1.3(g), with the primed clauses resting on it, is in neither development (no such declaration in Prism.lean; the README says so) and in no refereed source: the test of published mathematics fails for it alone. Source authors (OpenAI) do not match the repository user.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 2 sources (OAI26lib, OAI26TSF), none shared beyond two-word terms; largest share OAI26lib, 347 of 363 locators; contents compared with OAI26lib's folders: independent.

**Research link:** the README's Summary and Provenance, with OAI26TSF Definition 16.8 and the library as read: the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Ш and on BSD over ℚ, and feeds their formal assemblies through Parts V and VI.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: one of the four headlines, 1.3(g) (a prism forces K Galois), is the design's own, carried by neither formal development nor a refereed source. The design is accepted: the one finding of round 1 is repaired by the new section 0.23, whose definitions agree with the formal library and whose three Checks I recomputed, and I found no false statement in the new or changed text, in the fifteen sampled sections or in the headlines. There are one small correction and two format notes, none blocking.

## Round 1, finding by finding

- **F01 (P2), the unsigned citations of RestrictionSpacesOfStationsPartII on the Needs lines of 4.16, 5.20 and 5.21: repaired.** The three lines now read "*Needs:* §§0.23, 1.1, …" (4.16), "*Needs:* §§0.23, 1.5 and 3.11; PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8" (5.20) and "*Needs:* §§0.23, 3.10, 4.15, 4.17 and 5.20" (5.21); the two Dependencies paragraphs follow. Section 0.23 opens "This section belongs in RestrictionSpacesOfStationsPartII, beside its lattice modes and beside its tensor units and universal orders, and is stated here in the generality of that roadmap". The plan has the entry `lattice-modes-tensor-units-universal-orders` with this roadmap as supplier and the matching prerequisites on 0.23, 4.16, 5.20 and 5.21, and its supplier list no longer names Part II. No Needs line or Dependencies paragraph of the README cites a roadmap without text; the only supplier roadmap is PressureLawsAndTaggedPacketsPartIII, always with its sign. I looked for the repaired pattern elsewhere (a roadmap cited without a sign, or a roadmap without text given a contract) and found none: Parts II, V, VI and InterpolationAtRetainedPlaces occur in prose only (Summary, Downstream consumers, Scope), and each is a filed target on the board.
- **C01 (the clause of Provenance item 9 shared with the manuscript): repaired.** Item 9 now ends "so passing to another shift composes this naming with a power of Frobenius"; against OAI26TSF lines 21952–21955 (printed p. 440) no run of three words is shared, and the content is right (the label of a component at shift j is the σ with Frob_p^j∘τ = ι_v∘σ).
- **N01 ("filed there as …"): repaired.** No occurrence of "filed" remains in the README.
- **N02 (the homonym *cabin*): repaired.** The Conventions name ActivationOfProjectedProductsPartIV §4.16 and PressureLawsAndTaggedPacketsPartV §3.7; both headings exist at the open heads ("Cabins, shields and the radar statement", "Barriers, cabins and consoles").
- **N03 (letters doing double duty): repaired.** 1.1 writes V, V′ for the intermediate submodules; the spring of 5.21 is "of order n"; 5.19(c) reads "let k ∈ ℕ, and let X, Y be cabins with …", which is the formal statement (OAI26lib RR/Lens/Common.lean, `common`, `{k : ℕ}` bound before the disjunction).

## C01 — In 5.19 the standing hypothesis "Let K be Galois" is automatic for clauses (b) and (c), which the section does not say although 1.3(g) is a headline.

A reader of 5.19(b)–(c) takes "K Galois" for a real restriction on the two-shift realisation, while 1.3, 3.13, 4.16 and 5.18 each carry a primed clause saying that the Galois hypothesis is free once a prism is given. Clauses (b) and (c) quantify over a prism (through c(i, i′) and through the cabins), so by 1.3(g) their K is Galois; only (a), which mentions no prism, needs the hypothesis (for Frob_v to be a Frobenius at v, PressureLawsAndTaggedPacketsPartIII §3.6(a)). The library states all three under `[IsGalois ℚ K]` (RR/Lens/Common.lean), so nothing is false. One sentence after the statement would do, for instance "By 1.3(g) the hypothesis that K is Galois holds for every K carrying a prism, so it restricts (a) only"; the Needs line would then list 1.3 as well.

## N01 — 0.23 quantifies a universal order over "every commutative ring S" without a universe; the library's `UniversalOrder` takes `R : Type`, and 5.21(c) uses it at F, which lies in the lowest universe. A clause "in the lowest universe (the property is that of the universal case ℤ[ξ_a^(±1)] with I = (ξ_a − 1), so the universe does not matter)" would tell the package stage which signature is meant.

## N02 — The statements of 2.6(c) and 2.8(b), (d) use the count N(x, y) of 1.2, which their Needs lines reach only through 1.5 (and 5.21 uses cabins of 4.16 only through 4.17). Scheduling is unaffected, the listed sections needing those; listing 1.2 (and 4.16) would make the lines complete item by item.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.23 lattice mode | modes (0, 0), (1, 1), (2, −1) in 4.16 | P_X(0, 0) = lat(c_X); P_X(1, 1) = p·sep ⊆ sep; P_X(2, −1) = p^(−1)·ratio ⊇ ratio; library `Gauge` has `shape : Fin 3`, `shift : ℤ` | agrees with 4.16(a) and the library | none |
| 0.23 tensor lift, (a) | K = ℚ at p = 2, 3; K = ℚ(i) at p = 5 and 2 | ℚ: T_p = ℤ_(p), closure ℤ_(p); ℚ(i), 5: (i, i)·(i, −i) = (−1, 1), (1, 1) − (−1, 1) = (2, 0), times (1/2, 1/2) gives (1, 0); ℚ(i), 2: lifts ⊆ {(g(i), g(−i))}, i^n − (−i)^n ∈ {0, 2i^n}, and 1 − 0 = 1 ∉ 2·ℤ_(2)[i] | (1, 0) a lift at 5, not at 2: the Check separates "generated" from "integral-valued" | none |
| 0.23 integral elements of ℚ(i) | p = 2 (ramified), p = 5 (split) | x/y with y outside the primes above p equals x·(N(y)/y)/N(y), N(y) prime to p: the ring is ℤ_(p)[i] in both cases | the O of the Check is right | none |
| 0.23 tensor unit, (b) | ℚ: 2 at 3 and at 2; 1/3 at 3; ℚ(i): f constant i, τ = conjugation | \|2\|_3 = 1, \|2\|_2 = 1/2, \|1/3\|_3 = 3; \|w(c(i))\| = \|w(−i)\| = 1 | holds; w∘τ is an embedding | none |
| 0.23 universal order, (c) | row (1, −2, 1), k = (2, 1, 0), B first column 1; row (1, −1, 0), k = (1, 0, 0); h = 0 | entry (1,1) = ξ² − 2ξ + 1 = (ξ − 1)² ∈ I²; ℤ/27, I = (3), ξ = 4: 9 ≠ 0 = I³; entry ξ − 1; ℤ/9: 3 ≠ 0 = I²; I^0 = S | exponents exactly 2 and 1; exponent 0 always; monotone by I^h ⊆ I^(h′) | none |
| 1.1 (letters V, V′) | X = 2ℤ ≤ V = ℤ, V′ = 2ℤ ≤ Y = ℤ; Check 2ℤ, 3ℤ, 5ℤ and 0, ℤ, 2ℤ | ind(2ℤ, ℤ) = 2, ind(ℤ, 2ℤ) = 1 ≤ 2; [3ℤ:6ℤ] = 2, [2ℤ:6ℤ] = 3, log(2/3) + log(3/5) = log(2/5); 0 + (−log 2) ≠ 0 | holds; (d) needs commensurability | none |
| 1.2(b), (c) | ℤ[t]: N(2, t(t² + t + 1)), N(4, t³); ℤ: N(2, 4); z = 0 in N(x, yz); (x + y)^k in (x^n, y^m) | 8 = 2·4; 4³ = 64 = 2^6; 2 against 4; N(x, 0) = N(x, y)·N(x, 0) since A/(x) finite forces N(x, y) = 1; i = n − 1 needs k − n + 1 ≥ m | holds with junk value 0; bound sharp | none |
| 1.3(c), (d), Check | ℤ_3[[u]], e_0 = 162, e_1 = 54 | Ξ_0 − Ξ_1 = u^54·(1 − u^108), (Ξ_0, Ξ_1) = (3, u^54), count 3^54; e_0 = 3·e_1 | e_max, not e_min | none |
| 1.3(g) (headline) | K = ℚ; ℚ(∛2); library fields `prod_beta`, `beta_card`, `q_gt` | N(U, X_j) = Π_σ q = q^(#Aut K); (U, X_j) = (U, π·a) = (U, π), #T/(π, U) = q^(n_K); 1 ≠ 3 for ℚ(∛2), q > 1 finite as a `Nat.card` | holds for every prism | none |
| 1.4(a)–(c), Checks | K = ℚ: κ(1/ℓ), κ(1/p); U, U², U^(−1), p·U^(−e_j) on lat(Ξ_j) | π ∈ m_R·T not a unit of T; steps μ, 2μ, −μ, e_j·μ − e_j·μ = 0 | holds; sign pinned by [L : U·L] = q | none |
| 2.8(b), (d) (headline) | y = 1; K = ℚ, x = Ξ_j, y = Ξ_k, j < k; L = lat(y) | 1 = N(x, 1); q^(e_k); (d) reduces to (b); transfer of (d) checked: w ≡ 0 mod x, w ≡ z mod y lies in lat(x) ∩ L | holds | none |
| 2.9(b), (c) | k = 0; d = 0; K = ℚ, (1, 1) | index q^0 = 1 twice; #R/(p, u) = q, length μ; U^d·y ∈ (π^k, U^(d+e)) ⟺ y ∈ (π^k, U^e) | holds | none |
| 3.10 | K = ℚ; m = 0 | O_σ = 1, e_σ ≡ 1 mod X_j^m; all B_σ = 1 | holds | none |
| 3.11(c) (headline) | s empty; two overlapping nodes, equal values; unequal values with c = 0 | r = 0; correction ι(wda)·(κ(y_t) − κ(y_t′)) = 0; f_t′ divides d | holds; library `interpolate` has the same hypotheses (injective on s, integral, coherent) | none |
| 3.12 | K = ℚ; m = 0 | sep(j, m) = lat(X_j^m); sep(j, 0) = F | holds | none |
| 3.13(a), (d), (e) (headline) | ℚ(i) at 2; ℚ(√−3) at 3; p ∤ disc | diffLog = log 2, cl = 1, contact = 2e_j, gap m²·2^(−j)·log 2 (0.693147, 2.772589, 6.238325 at j = 0); Σc = e_j/2, ⌈1/2⌉ = 1, floor gives e_j/2 ≤ 0; index 1; Summary's form m²·p^(−j)·v_p(disc)·log p/2 = m²·n_K·p^(−j)·diffLog/2 | holds; ceiling pinned | none |
| 3.14(a), (b) | (a, b) = (m + 1, −e_j); (−1, e_j·(m + 1)); p^m·ρ^i on sep | e_j·m ≤ e_j·m; equality; e_j·m ≤ e_j·(m + i) − e_j·i | holds | none |
| 4.16(a), (c), (d) | m_X = 0; K = ℚ, m = 1; ρ_j | all options F, steps 0; steps μ and e_j·μ; ρ_j step m·n_K·e_j·μ − e_j·m·n_K·μ = 0; P_Y(a) + g_X = p^s·(r_Y + g_X) | holds | none |
| 4.17(a)–(e) | m_X = 0; one colour; inertia-coherent M with c((j, σ), (j, τ)) > 0 | every map realises every message; AB ≡ κ(MN); colour condition at m = 0 makes τσ^(−1) inertial, M(τ) = M(σ) | holds; matches library `stable` | none |
| 5.19(a)–(c) (k fixed first) | ℚ(i) at 3 and 5; m_X = m_Y = 0 with any k; j_Y = j_X + k, j_X ≠ j_Y | v(conj i) = −v(i) = v(i)³; 5^k ≡ 1 mod 4; zero map realises at order 0; k ≥ 1 in the second case | holds | C01 |
| 5.20(b), Check | r = π, U, 1 | 1/p; ζ_j(Ξ_j) = 0 gives \|ζ_j(u)\|^(e_j) = 1/p, so p^(−1/e_j) = e^(−p^j·μ) (at j = 0 the prism's e^(−μ)); 1 | holds; \|ζ_j\| ≤ 1 from the supplier's A_inf | none |
| 5.21(b), (c) (spring of order n) | (m, h, n) = (2, 3, 0), (3, 2, 1), (m, 0, 0); m_X = 0 | 2 ≤ 2 + 1; 3 ≤ 2 + 1; min(m, 1) ≤ 0 + min(m, 1); spring I(1) = F; ξ_a = ι(w_a)^(−1)·κ(f(a)(σ)) a unit as \|f\| = 1 | holds; first clause is 0.23 at S = F, I = ρF | none |

## Verified sound

- Section 0.23 against the formal library, read in full: `Gauge` (RR/Mode.lean), `TensorLift` with `TensorLift.one`, `.mul`, `.prod` (RR/TensorLift.lean), `UniversalOrder` and `TensorUnit` (RR/Gauges.lean), and `FinEmb K p = K →+* Cp p` (RankCircuits/Place.lean). Each definition of 0.23 says what the declaration says (integrality at every embedding, both generators, units ξ with ξ − 1 ∈ I, I^h). It also agrees with the sections on lattice modes and on tensor units of the filed text of RestrictionSpacesOfStationsPartII (board issue of that target, its sections 6(a) and 18(a)).
- The planned addition: one `gaps` entry, supplier this roadmap; the README states it in a section of its own that says where it belongs; no "must provide", no undeclared `gap:` token, no sentence saying that Part II states it today.
- Sources, the seeded sample (1.1, 1.2, 1.3, 1.4, 2.8, 2.9, 3.10, 3.11, 3.12, 3.14, 4.16, 4.17, 5.19, 5.20, 5.21) and 0.23: the 26 library files their Locators name, with RankCircuits/Prism.lean and RankCircuits/Place.lean, were read at commit 25d68c0 and all 236 declaration names of those Locators lines found in their files; the statements were compared clause by clause for 1.3 (Axes, Split, Squeeze, with `[IsGalois ℚ K]` exactly on `mult_X_U`, `mult_X_pi`, `mult_X_X`, `box_lo`, `box_hi`), 1.4 (Fraction, Move), 2.8 (Double), 2.9 (Crate, Cross), 3.11 (Interpolate, `[PrismAPI]` on `node_den`, `interpolate`), 3.12 (Sep, `sep_pad`, `κ_lat_beta`, `Represents.mem_lat`), 4.16 (Cabin, Fees), 4.17 (Letter, `[PrismAPI]` on `stable`), 5.19 (Common), 5.20 (Signal), 5.21 (Outer, Boost). The prism's fields in RankCircuits/Prism.lean match the conditions listed in the Conventions, and `PrismAPI.fine` is stated for Galois K, `local_frac` for every K. No locator is flagged as unverified by the author.
- Library names at the pins, opened: `Subring.mem_closure`, `Subring.prod_mem` (`Mathlib/Algebra/Ring/Subring/Basic.lean`), `Subring.one_mem`, `Subring.mul_mem` (`Mathlib/Algebra/Ring/Subring/Defs.lean`), `Ideal.one_eq_top`, `Ideal.pow_le_pow_right` (m ≤ n gives I^n ≤ I^m; `Mathlib/RingTheory/Ideal/Operations.lean`), `Matrix.diagonal`, `Int.castRingHom`, `PadicComplex`, `IsGalois.of_card_aut_eq_finrank` (`Mathlib/FieldTheory/Galois/Basic.lean`), `AddSubgroup.Commensurable.equivalence` (additive version present; `map`, `comap` in `Mathlib/GroupTheory/Commensurable.lean` carry none, as the README says), the nine `relIndex` lemmas (additive versions), `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`, `Ring.ord_mul`, `IsCoprime.mul_dvd`, `Submodule.pi`, `Algebra.TensorProduct.basis`, `NumberField.RingOfIntegers.basis`; Tau Ceti `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`, `Submodule.shortExact_quotientInfSupShortComplex`, `IsArithFrobAt.mk_pow_smul`, `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`. All exist where cited.
- Supplier PressureLawsAndTaggedPacketsPartIII at its open head: Conventions (Frobenius at v, Frob_v, diffLog, A_inf with entries of norm at most 1), §3.6(a) and (c), §3.7 (every condition the Conventions list, the consequences, PrismAPI as the conjunction of fine and local fractions), §3.8 (PrismAPI holds, local fractions from 3.6(c)) read and matched. PressureLawsAndTaggedPacketsPartIV §3.7 writes len(X, Y) = μ·log[Y : X ∩ Y]/log q inside its route, as the Boundaries say. GroebnerEliminationAndBezout §6.4 and the contract *Different and discriminant* of the completed LocalFieldsRamification exist. PrismaticCohomologyPartIII §7.12 exists.
- Dependency check: `candidate: RestrictionSpacesOfStationsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)`; `depcheck: 136 roadmaps, 668 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`; `sections: 0 finding(s) against 909e91bc0c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Needs lines against routes: every section used by a route is listed or reached through a listed section (N02 names the three reached only transitively); every layer has its Dependencies paragraph; plan and README agree on the 22 sections (the plan adds the sub-targets for 1.3(g) and the primed clauses of 3.11), 42 tests, one planned addition.
- Organisation: the layers are named by their mathematics and ordered by their Needs lines; they do not follow the library's folders (Local feeds Layers 1–3 and 4.15, Probe 2.9, Dock 4.16–4.17, Lens and Compass Layer 5, three files directly under Rectangle Layer 0).
- Duplication by object: tensor lifts and units at p, universal orders, lattice modes, bi-regular pairs, lengths of relative indices searched on main and at the open heads; only homonyms (a tensor lift of a coaction in FunctionFieldArithmeticPartII, a monoidal tensor unit in EndoscopicTransferAndUnitaryTraceComparisonPartII, a universal order in DegreeTheory, lattice models elsewhere). The Mathlib and Tau Ceti statements behind 1.1, 1.2, 2.7, 2.8 are cited, not restated.
- Elaboration: not available in this lane, and a design has no Lean file.

Downstream use: the gap of separation 3.13(e′), 7 clauses: prism → PressureLawsAndTaggedPacketsPartIII §3.7; shift and order → Conventions; lat → 2.6; sep → 3.12; gap with μ, q → 1.1; diffLog → PressureLawsAndTaggedPacketsPartIII Conventions; no Galois hypothesis → 1.3(g).

Downstream use: interpolation 3.11(c′), 6 clauses: nodes and overlaps → PressureLawsAndTaggedPacketsPartIII §3.7; integrality at a node → Conventions; κ and ι → 1.4; congruence → 1.5; branch elements → PressureLawsAndTaggedPacketsPartIII §3.7; local fractions → PressureLawsAndTaggedPacketsPartIII §3.8.

Downstream use: the boost 5.21(c′), 7 clauses: cabin → 4.16; trim, whirl, spring → 5.21; lifted unit → 5.20; realises → 4.17; integer matrices → Mathlib `Matrix.diagonal`, `Int.castRingHom`; tensor unit → 0.23 (planned addition); universal order → 0.23 (planned addition).

Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartIV; prisms: owner PressureLawsAndTaggedPacketsPartIII §3.7, cited; len(X, Y): written inline in the route of PressureLawsAndTaggedPacketsPartIV §3.7 and stated by this roadmap (1.1); cabins of the two other families are other objects (Conventions); nothing else shared. Lattice modes, tensor lifts, tensor units and universal orders have no owner on main or at an open head; RestrictionSpacesOfStationsPartII, a filed target without text, files the same definitions and must cite 0.23 or take it over when it is designed.

Filed text: 22 sections and the scope paragraph compared; departures: none. (The filed citations of Part II for lattice modes and for tensor lifts, tensor units and universal orders, which the section check refuses because that roadmap has no text, are recorded as the planned section 0.23 with this roadmap as supplier; 1.3(g), the primed clauses and the clauses (a)–(c) of 0.23 are additions, each with a route I checked.)

Source independence: 10 passages compared with 2 sources (OAI26lib, OAI26TSF), none shared beyond two-word terms; largest share OAI26lib, 347 of 363 locators; contents compared with OAI26lib's folders: independent.

Research link: the README's Summary and Provenance, with OAI26TSF Definition 16.8 and the library as read: the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Ш and on BSD over ℚ, and feeds their formal assemblies through Parts V and VI.

Scope: POSSIBLY OUT OF SCOPE — field: commutative algebra and algebraic number theory. Three headlines (2.8(b), 3.13, 3.11(c)) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The fourth, 1.3(g), with the primed clauses resting on it, is in neither development (no such declaration in Prism.lean; the README says so) and in no refereed source: the test of published mathematics fails for it alone. Source authors (OpenAI) do not match the repository user.

## Not verifiable

- Whether the library's closed terms build: nothing was built; the status "proved in the collection's Lean development" is carried as filed.
- The thirteen library files named only by sections outside the sample or for coordinates (Principal, On, Canon, CRT, Annex, Flat, Conduct, SepGap, Rack, Stylus, Side, Lock, and Place/Inertia) were not reopened this round; round 1 found all their declaration names, and no repair touched those sections.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: headline 1.3(g) (a prism at (v, J) forces K Galois) and the primed clauses (e′) of 1.3, 3.13, 4.16, 5.18 are the design's own; OAI26lib states the unprimed forms under `[IsGalois ℚ K]`. The proof given is correct.
- Licence: the sources are OpenAI's repository openai/math at commit 25d68c0 (Apache-2.0 per the manifest; unrefereed, machine-written); the roadmap restates a formal library in its own words and order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bc9da2777e4351833d3ef8280aca2796da976df2", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartIV~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
