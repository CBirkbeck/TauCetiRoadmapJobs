# Review of RestrictionSpacesOfStationsPartIV (pull request #9137 at e5203eb)
**Verdict:** accepted

**Summary.** Accepted, with no findings. I checked the fifteen sampled sections against the collection's library at commit 25d68c0, each of the four headline theorems, the `Suggested.lean` statement and every Check and worked example of the README by computation, and all of them hold as written, with the hypotheses their counterexamples call for. Every supplier citation of PressureLawsAndTaggedPacketsPartIII resolves at its open head and states what is used. There is one small correction (a sentence of the pull request's description) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description calls every roadmap the README names that is not on main a consumer, which is not so for four of them

The description's Dependencies paragraph says that roadmaps on main are cited by name and "everything else named in the README is a consumer, not a prerequisite". The README also names ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartV and PressureLawsAndTaggedPacketsPartV, but only in its Conventions, under "Words with other meanings", to keep their cabins apart from the cabins here. It names PressureLawsAndTaggedPacketsPartIV in the Known paragraph of 1.1 and in the Provenance, as another user of the same normalisation, and in the Boundaries, which say that neither roadmap takes a section from the other. None of the four uses this roadmap or supplies it, so a reader of the description would wrongly count them as consumers.

A sentence that would be right: "Its one supplier not on main is PressureLawsAndTaggedPacketsPartIII. RestrictionSpacesOfStationsPartII, PartV and PartVI and InterpolationAtRetainedPlaces use it. ActivationOfProjectedProductsPartIV and PartV and PressureLawsAndTaggedPacketsPartIV and PartV are named only to tell objects apart or to mark a boundary."

## N01 — The opening overview is about 615 words, above the roughly 500 the house style allows a long roadmap

Its second paragraph lists the prism's data, which the Conventions give in full. That list could shrink to one clause pointing to the Conventions.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
| --- | --- | --- | --- | --- |
| 0.23 tensor lifts, units, universal orders (sample) | K = ℚ, p = 3; ℚ(i) at p = 5 and 2; first and second differences | ℤ_(3): 2 a unit, 1/3 no lift; (1,0) = (1/2,1/2)·(2,0) at 5; at 2 the values differ by 1 ∉ 2·O; ℤ/27, ξ = 4: 9 ∉ I³ = 0 | holds; TensorLift, TensorUnit, UniversalOrder (TensorLift.lean, Gauges.lean) are the same definitions | none |
| 1.1(d) gaps add | 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ | log(2/3) + log(3/5) = log(2/5); 0 + (−0.693147) ≠ 0 = gap(0, 2ℤ) | holds; the hypothesis is needed | none |
| 1.2 counts and coats (sample) | ℤ[t]; (2,2) in ℤ; (x+y)^k in ℤ[x,y]; x = 0 | N(2, t(t²+t+1)) = 8 = 2·4; N(4,t³) = 64 = 2⁶; N(2,4) = 2 ≠ 4; (x+y)² ∈ (x²,y), x+y ∉; (t²) ≠ (t) | holds; Bi, mult, Coat, box_ext (Box, Coat, Split) match | none |
| 1.3(c)–(d) counts at a prism | ℤ₃[[u]], e₀ = 162, e₁ = 54 | (Ξ₀,Ξ₁) = (p, u⁵⁴), count 3⁵⁴ = q^(e_max); the variant e_min gives 3¹⁶² | holds | none |
| 1.3(g) prisms force Galois (headline) | ℚ(∛2); ℚ; read on PL-III's carriers | N(U, X_j) = q^#Gal = q^(n_K); ℚ(∛2): q¹ = q³ is impossible; ℚ: 1 = 1 | holds; writable as Prism p v J → IsGalois ℚ K with no added hypothesis | none |
| 1.4 F, κ, steps (sample) | K = ℚ: κ(1/ℓ), κ(1/p); U², U⁻¹, p·U^(−e_j) | 1/ℓ ∈ ι(T); 1/p ∉ ι(T) since π ∈ m_R·T; steps 2μ, −μ, e_jμ − e_jμ = 0 | holds; StepCost, κ_of (Move, Fraction) match | none |
| 1.5 clean elements (sample) | x = π; x = β(i), X_j | πU divides πU but not U, so (πU, π) is not bi-regular; ι(1) ≡ ι(0) mod π while π ∤ 1 | (c) needs cleanness, holds | none |
| 2.6 canonical lattices and cuts (sample) | cut(x,1), cut(x,x); K = ℚ, x = Ξ_j, R = ℤ_p[[u]] | lat(x) and I(x); ind(I, lat) = #R/(Ξ_j) = 0 (ℤ_p[p^(1/e)] is infinite); U has step μ from N = q | holds; rix_cut, step_of_mult match | none |
| 2.7 forks (sample) | β(i) with itself; β(i) with 1 | ι(β(i)) is not a unit (it would make β(i) | 1), so no fork; f(β(i),1) = 1 is a valid focus | holds | none |
| 2.8(e) relaxed lattices, general (headline, Lean) | ℤ[t], s = t, x = 2, y = 2+t; ℤ, s = 1, x = y = 2; zero ring | index #ℤ[t]/(2,t) = 2; without coprimality 1 against 2; zero ring 1 = 1 | holds; Lean type agrees with README; hypotheses needed | none |
| 2.9 crates (sample) | k = 0; K = ℚ, C(1,1); (c) with k = 0 | C(0,d) = O, index 1 = q⁰; index q, length μ; O ∩ U^d·O = U^d·O | holds; rix_crate uses finrank, no Galois | none |
| 3.10 stitching (sample) | K = ℚ; m = 0 | O_σ = 1 and e_σ ≡ 1; every B_σ = 1, so every congruence holds | holds | none |
| 3.11(c′) interpolation (headline) | K = ℚ, shifts j ≠ k, values (0, 1) and (0, p) | (0,1): 1 ∈ (Ξ_j,Ξ_k) ⊆ (p,u), impossible; (0,p): r = g·Ξ_j with p = gΞ_j + hΞ_k | coherence is needed, and the statement holds | none |
| 3.12 separated lattice (sample) | K = ℚ; m = 0 | sep(j,m) = lat(X_j^m); sep(j,0) = lat(1) = F | holds; (c) under PrismAPI as in Sep.lean | none |
| 3.13 conductor and gap (sample, headline) | ℚ(i) at 2; ℚ(√−3) at 3; p unramified | diffLog = log 2, cl = 1, gap 0.693147, 2.772589, 6.238325 (m = 1, 2, 3); cl = ⌈1/2⌉ = 1, floor 0 fails; contact 0 | holds; (e) under Galois in SepGap.lean, (e′) through 1.3(g) | none |
| 3.14 ratio lattice (sample) | a = m+1, b = −e_j; a = −1; m = 0 | e_j·m ≤ e_j·(m+1) − e_j with equality; b ≥ e_j(m+1); L = F | holds; pp_uu, ratio_clear match | none |
| 4.15 lanes and masts (sample) | ℓ = p; Λ empty | M(p,1)·O = p·O ≠ O; X^∅ ⊆ Y^∅ always (lanes_le assumes Nonempty) | holds | none |
| 4.17 letters (sample) | m_X = 0; one colour | every map realises every message; AB ≡ κ(MN) mod X_j^m | holds; Letter.stable carries the same hypotheses | none |
| 5.18 two shifts (sample) | room e = 2, d = 3, m = 1, n = 3; K = ℚ, X = (j,1), Y = (k,1) | 5 ≤ 6, k = 2: 3 ≤ 4, 3 ≤ 3; both indices q^(e_k) | holds; (b) without Galois, (c) with Galois in Side and Lock | none |
| 5.19(a) iterated Frobenius | ℚ(i) at 3 and 5 | v(conj i) = −v(i) = v(i)³; 5^k ≡ 1 mod 4 | holds | none |
| 5.20(b) units of T | r = π, U, 1 | \|eval(π)\| = 1/p; \|eval(U)\| = p^(−1/e_j) = e^(−p^j·μ) < 1; r = 1 | holds; values of ζ_j have norm ≤ 1 (A_inf, PL-III Conventions) | none |
| 5.21 trims and boost (sample) | min(m, max(n+h,1)) ≤ min(h,m) + min(m, max(n,1)) for m, h, n ≤ 14; h = 0; m_X = 0 | 0 violations of 3375 cases; springs equal F | holds; outer, boost, boost_ghost match | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes: base, branches, #T/(β(i),U) = q, overlaps, β(i) prime, eval_i(β(k)) ≠ 0 | |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: integers prime to p are units of R | |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: invertibility modulo β(i), PrismAPI with local fractions | |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes: PrismAPI holds (its local fractions through 3.6(c)) | status T2 there |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: overlap sum of one shift equals p^(−j)·diffLog/μ | |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: ℓ ≠ p a unit of R | |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | yes | yes: colour condition at m = 0; PrismAPI for (e′) | |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes: 3.6(a), a Frobenius at v exists for K Galois | |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | yes | yes: colour conditions (power of Frobenius, equal absolute values); PrismAPI | |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | yes | yes: lifting, β(i) \| x iff eval_i(x) = 0; PrismAPI | |

Downstream use: one realisation at two shifts, 5.19(c′) (named by RestrictionSpacesOfStationsPartVI's supplier contracts), 11 clauses: K Galois → 1.3(g); v → Mathlib `PadicComplex`; prism → PressureLawsAndTaggedPacketsPartIII §3.7; finite Λ and k ∈ ℕ → statement; cabins → 4.16; inertia-coherent → Conventions; Frob_v → PressureLawsAndTaggedPacketsPartIII Conventions and §3.6(a); integrality → statement; realises → 4.17 with 3.12 and 4.15; O^Λ → 2.6 and 1.1; PrismAPI dropped → PressureLawsAndTaggedPacketsPartIII §3.8.

Downstream use: the focus of a forking pair, 2.7(b) (RestrictionSpacesOfStationsPartVI), 4 clauses: clean → 1.5; coprime in F → 1.4 and Mathlib `IsCoprime`; focus → 2.7; congruence → 1.5.

Downstream use: the exact gap of separation, 3.13(c)–(e′) (RestrictionSpacesOfStationsPartV, through lengths), 8 clauses: prism → PressureLawsAndTaggedPacketsPartIII §3.7; shift and m → Conventions; B_σ → 3.10; sep → 3.12; lat(X_j^m) → 2.6; len and gap with μ, q → 1.1; diffLog, n_K → PressureLawsAndTaggedPacketsPartIII Conventions; no Galois hypothesis → 1.3(g).

Downstream use: relaxed lattices, 2.8(e), in Lean, 8 clauses: commutative ring → Mathlib `CommRing`; A[1/s] → `Localization.Away`; bi-regular → `IsBiregularPair`; coprime images → `IsCoprime`; canonical lattice → `canonicalLattice`; index → `AddSubgroup.relIndex`; #A/(x,y) → `Nat.card`, `Ideal.span`; junk 0 → both sides. Scratch probe: 1.3(g) written against PressureLawsAndTaggedPacketsPartIII's `Prism` elaborates with only `[Fact p.Prime]` and `NumberField K`, K in the lowest universe as the README says.

- Locators: the library locators of the 15 sampled sections (0.23, 1.2, 1.4, 1.5, 2.6, 2.7, 2.9, 3.10, 3.12, 3.13, 3.14, 4.15, 4.17, 5.18, 5.21), about 240 declarations in 35 files at commit 25d68c0, plus those of 1.3 and 2.8, all present with the statements and hypotheses the README gives; 19 printed-page locators of OAI26TSF and OAI26BSD in the Provenance, all correct.
- Library declarations opened: 40 Mathlib names elaborated by `#check` at the pin, all present; Mathlib's commensurability map lemmas exist only for multiplicative subgroups (`GroupTheory/Commensurable.lean`), as 1.1 says; 7 Tau Ceti declarations in their files and namespaces as named.
- Cross-roadmap citations resolved: PressureLawsAndTaggedPacketsPartIII Conventions and §§3.6, 3.7, 3.8 (open head); GroebnerEliminationAndBezout §6.4, LocalFieldsRamification's contract *Different and discriminant*, PrismaticCohomologyPartIII §7.12 (main); ActivationOfProjectedProductsPartIV §4.16, PressureLawsAndTaggedPacketsPartV §3.7, PressureLawsAndTaggedPacketsPartIV §3.7 (open heads).
- Automatic checks: all passed at this head. Dependency check: "depcheck: 147 roadmaps, 756 edges, 0 problem(s)". Section check: "0 finding(s) against 2fbaa0e8bd10", citations of PressureLawsAndTaggedPacketsPartIII read at its open head.
- Elaboration: `Suggested.lean` elaborates with the one warning "declaration uses `sorry`" (line 71). `#check @` of its three declarations agrees with README 1.2 and 2.8(e); nothing changed. One-tactic probes (`simp`, `rfl`, `infer_instance`, `decide`, `aesop`) on the theorem all fail, so it is no padding.
- Headlines: four in the Summary. 2.8(e) is stated in Lean. 3.13(c)–(e′), 3.11(c′) and 1.3(g) are named in the module docstring as not statable, correctly: their prisms are declared only in PressureLawsAndTaggedPacketsPartIII's own `Suggested.lean`, a roadmap not on main.
- Filed text: 22 sections and the scope paragraph compared; departures: none. The family citations follow PressureLawsAndTaggedPacketsPartIII's renumbering (§§6–8 → 3.6–3.8). Part II §§6(a) and 18(a) are stated here as 0.23 because RestrictionSpacesOfStationsPartII is neither on main nor an open pull request. The primed clauses, 1.3(g) and 2.8(e) are added beside the filed statements, which stay.
- Core key: `metadata.toml` has topic math.NT and `core = true`, which is right for a number-theory roadmap.

Overlap check: read RestrictionSpacesOfStationsPartVI, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartX, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStations (open), with none listed on main, and also PressureLawsAndTaggedPacketsPartIV and the board packages RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV and InterpolationAtRetainedPlaces. Shared: prisms, owned by PressureLawsAndTaggedPacketsPartIII; foci and 5.19, owned here and cited by RestrictionSpacesOfStationsPartVI. Lattice modes, tensor lifts, tensor units and universal orders are owned here (0.23); the RestrictionSpacesOfStationsPartII package's design also states them (its 1.6(a), 4.18), and since it is not yet a pull request, it is the one to cite 0.23. PressureLawsAndTaggedPacketsPartIV defines len only inside the route of its 3.7. Nothing else is shared.

Source independence: 23 passages compared with 3 sources: the 15 sampled sections with OAI26lib, the opening of Layer 0 with TensorLift.lean's docstring, and Provenance items 2, 3, 4, 5, 7, 9 and 10 with OAI26TSF §16.3 and Definitions 16.8–16.9 and OAI26BSD §3.4.4 and Definition 3.81. None shares wording beyond forced phrases. Largest share: OAI26lib, 56 of about 79 locators. Contents compared with OAI26lib's module layout: the sections follow its modules in the order the Needs lines force (1.2 → 1.1, 1.3 → 1.2, 1.4 → 1.3, 2.8 → 2.6 and 2.7, 3.12 → 3.10 and 3.11, 3.13 → 3.12 and 2.8, 4.16 → 3.13 and 3.14, 4.17 → 4.16, 5.21 → 5.20 and 4.17). The five layers are the roadmap's own and cut across the library's folders Local, Probe, Dock, Lens and Compass: independent.

Research link: the lattices, the exact gap of separation and the boost are the formal form of the length computations in OpenAI's 2026 preprints on finiteness of Ш (OAI26TSF §16.3) and on ranks of elliptic curves (OAI26BSD §3.4.4), which RestrictionSpacesOfStationsPartV–VI use for the fair-boat headline; this rests on the README and those sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every notion is OAI26lib's (openai/math at 25d68c0, unrefereed; 35 files opened); 1.3(g) and the general 2.8(e) are proved here from those notions and Mathlib. Field: number theory. No cited author matches the pull request's author.

## Not verifiable

- Provenance items 1 and 8 (M2 Definition 16.14; M2 Definition 16.11(4) and the paragraph after M1 Definition 3.33) were checked for their printed pages only, not read for content.
- The Provenance's claim on the import closure of the library's rebate files was checked only as far as Local/Annex.lean importing Axes, Gap, Coat, Box and Rix.

## Source issues

- none

## For the human reviewers

- none
