<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45711#issuecomment-8077276609 -->
Review (claude) of caed0c8

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: commutative algebra and algebraic number theory. The notions and three headlines (3.13, 3.11(c), and 2.8(b), of which 2.8(e) is the general form) are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue, read as text), which maintainers' decision 1 covers. The headline 1.3(g), with the primed Galois-free clauses resting on it, is in neither development (RankCircuits/Prism.lean has no such declaration) and in no refereed source: the test of published mathematics fails for it alone. Source authors (OpenAI) do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 3 sources (OAI26lib, OAI26TSF, OAI26BSD), none shared beyond a five-word technical phrase (OAI26BSD line 2544); largest share OAI26lib, 345 of about 370 locators; contents compared with OAI26lib's folders and with OAI26TSF §16.3: independent.

**Research link:** resting on the README's Summary and Provenance and on OAI26TSF §§16.1, 16.3 as read: the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Tate–Shafarevich groups and on the Birch and Swinnerton-Dyer conjecture over ℚ, and feeds their formal assemblies through Parts V and VI of its family.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: one headline (1.3(g), a prism forces K Galois) is in neither covered formal development nor in a refereed source. The package is accepted: no statement, Check or route I computed is false, every sampled locator holds, `Suggested.lean` elaborates with `sorry` as its only warning, and the filed text is carried without departure. There are no findings, one small correction and two format notes, none blocking.

## C01 — The Boundaries sentence on PressureLawsAndTaggedPacketsPartIV says that roadmap "precedes this one", and in the merge order it follows it

A reader who takes "precedes" as the direction of supply would expect PressureLawsAndTaggedPacketsPartIV to be an earlier roadmap that this one could cite, and it is the reverse. In `merge-order/ORDER.txt` the run is PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartIV; this README cites nothing of PressureLawsAndTaggedPacketsPartIV on any `*Needs:*` line (the dependency check reports 0 problems), and that roadmap's §3.7 writes the same length in step 2 of its own route with Mathlib's relative index, citing nothing of this one. So the second half of the sentence ("cites nothing of it") is true and the first half is not, in the only order the project defines.

The smallest change, in "Scope and ownership", Boundaries, first bullet (README line 875): replace "that roadmap precedes this one and cites nothing of it" by "neither roadmap cites the other". The same paragraph of 1.1 ("which PressureLawsAndTaggedPacketsPartIV also uses inside the route of its rebates") is accurate and stays.

## N01 — Four `*Needs:*` lines reach the maps ι and κ of 1.4 only through 1.5

The statements of 3.11(b), (c), 3.12 and 5.20(a), (e) use κ : K → F and ι of 1.4; their `*Needs:*` lines list 1.5 (which needs 1.4) and not 1.4. Scheduling is unaffected; listing 1.4 would make the lines complete item by item.

## N02 — The last paragraph of Provenance gives an import closure to a roadmap section

"the import closure of the rebates of PressureLawsAndTaggedPacketsPartIV" (README line 846) means the import closure of the library's files behind those rebates; a roadmap section has no imports. Would read more exactly as "the import closure of the library's files for the rebates (PressureLawsAndTaggedPacketsPartIV §3.7)".

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.23 tensor lifts, units | K = ℚ, p = 2, 3; K = ℚ(i), p = 5 and p = 2 | ℚ: lifts = ℤ_(p); 2 is a unit at 3, not at 2; 1/3 not a lift at 3. ℚ(i), p = 5: (i, i)·(i, −i) = (−1, 1), (1, 1) − (−1, 1) = (2, 0), times (1/2, 1/2) = (1, 0). p = 2: every lift is (g(i), g(−i)), g(i) − g(−i) ∈ 2·ℤ_(2)[i] since i^n − (−i)^n ∈ {0, 2i^n}; (1, 0) has difference 1 ∉ 2·O | Checks true; "p-integral values" is excluded as a wrong model | none |
| 0.23 universal order | row (1, −2, 1), k = (2, 1, 0); row (1, −1, 0), k = (1, 0, 0) | entry (ξ − 1)²: in ℤ/27, I = (3), ξ = 4: 9 ≠ 0 = I³. Entry ξ − 1: in ℤ/9, 3 ≠ 0 = I² | exponents 2 and 1 exact | none |
| 0.23 universe remark | S₀ = ℤ[ξ_a^(±1)], I₀ = (ξ_a − 1) | the map S₀ → S sends I₀^h into I^h and the matrix entry to the matrix entry | the notion does not depend on the universe | none |
| 1.1(a)–(d) | ℤ with 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ; Λ empty | ind(2ℤ, 3ℤ) = 2, ind(3ℤ, 2ℤ) = 3, gap = log(2/3); + log(3/5) = log(2/5) = gap(2ℤ, 5ℤ). Non-commensurable: 0 + (−log 2) ≠ 0 = gap(0, 2ℤ). Λ = ∅: index 1 = 0⁰ | (d) needs commensurability, as stated; junk value consistent | none |
| 1.2(a)–(c) | ℤ[t] with (2, f); (2, 2) in ℤ; z = x + y in ℤ[x, y]; x = 0 in ℤ[t]; zero ring | N(2, t(t² + t + 1)) = 8 = 2·4; N(4, t³) = 64 = 2^(2·3); N(2, 4) = 2 ≠ 4; (x + y)^k ∈ (x^n, y^m) iff no i with i ≤ n − 1 and k − i ≤ m − 1, i.e. n + m ≤ k + 1; N(0, t²) = N(0, t) = 0 with (t²) ≠ (t); zero ring: all counts 1 | hypotheses sharp, Checks true | none |
| 1.3(c), (d), (e) | R = ℤ_p[[u]], Ξ_j = p − u^(e_j), p = 3, e_0 = 162, e_1 = 54 | (Ξ_0, Ξ_1) = (p, u^54), count 3^54 = q^(e_max(0,1)); the variant e_min gives 3^162; e_0 = 3·e_1 | max, not min | none |
| 1.3(g) (headline) | K = ℚ; K = ℚ(∛2) | N(U, X_j) = Π_σ N(U, β(j, σ)) = q^(#Aut K) by 1.2(b), each (U, β) bi-regular; also (U, X_j) = (U, π·a) = (U, π), T/(π, U) ≅ (R/m_R)^(n_K), count q^(n_K); q > 1 gives #Aut = n_K. ℚ(∛2): q¹ = q³ impossible | true; uses only fields of the prism that carry no Galois hypothesis (prod_beta, beta_card, q_gt in RankCircuits/Prism.lean) | none |
| 1.4, 1.5 | K = ℚ; x = π | κ(1/p) ∉ ι(T) since π·t = 1 is impossible in T; πU ∣ π·U and πU ∤ U, so π is not clean and ι(1) ≡ ι(0) mod π although π ∤ 1 | cleanness needed in 1.5(c) | none |
| 2.6(c), steps | K = ℚ, x = Ξ_j; cut(x, 1), cut(x, x) | [lat : U·lat] = N(Ξ_j, u) = q, gap(U·L, L) = +μ; N(Ξ_j, p) = #R/(u^(e_j), p) = q^(e_j), step e_j·μ = p^(−j)·log p; cut(x, x) = I(x), index #T/(x), 0 when infinite | sign convention pinned (positive step = smaller lattice) | none |
| 2.7 | β(i) with itself; β(i) with 1 | β(i) not a unit of F (else β(i) ∣ 1 by 1.5(c)); f(β(i), 1) = 1 | no element forks itself | none |
| 2.8(e) and `relIndex_canonicalLattice_mul` (headline) | A = ℤ[t], s = t, x = 2, y = 2 + t; A = ℤ, s = 2, x = 3, y = 5; A = ℤ, s = 1, x = y = 2; zero ring | ℤ[t]: (lat x ∩ lat y)/I(xy) ≅ 𝔽₂[t] × ℤ, image of f ↦ (f mod 2, f(−2)) has cokernel ℤ[t]/(2, t), index 2 = #A/(x, y). ℤ, s = 2: all three lattices are ℤ[1/2], index 1 = #ℤ/(3, 5). s = 1, x = y = 2: index 1 against #ℤ/2 = 2, and coprimality fails. Zero ring: 1 = 1 | true in both directions of the junk value (both sides 0 when infinite); coprimality needed | none |
| 2.9 | C(0, d), C(k, 0), C(1, 1) for K = ℚ | O; O; index #R/(p, u) = q, length μ | agrees with q^(k·d·n_K) | none |
| 3.11(c′) (headline) | K = ℚ, two shifts | c(j, k) = e_max > 0 and (Ξ_j, Ξ_k) ⊆ (p, u): not coprime, so values at overlapping nodes must agree; induction step: r′ = r + w·d·(b − a·r), w·d·a ≡ 1 mod f_t, d ≡ 0 mod f_t′ when y_t′ ≠ y_t | route complete; coherence needed | none |
| 3.13 (headline) | ℚ(i) at 2; ℚ(√−3) at 3; p ∤ disc K; K = ℚ | ℚ(i): diffLog = log 2, cl = 1, c = e_j, contact = 2e_j, index q^(m²·e_j), gap m²·2^(−j)·log 2 = 0.693147, 2.772589, 6.238325 at j = 0, m = 1, 2, 3 by (d) and by (e) alike. ℚ(√−3): diffLog = 0.549306, cl = ⌈1/2⌉ = 1 (floor would give e_j/2 ≤ 0). Unramified: all c = 0, index 1. Summary form: m²·n_K·p^(−j)·diffLog/2 = m²·p^(−j)·v_p(disc K)·log p/2 | (d) and (e) agree; ceiling needed; Summary equals 3.13(e′) | none |
| 3.14(a) | a = m + 1, b = −e_j; a = −1; m = 0 | e_j·m ≤ e_j·(m + 1) − e_j; b ≥ e_j·(m + 1); ratio(j, 0) = F | boundary cases hold | none |
| 4.15(c), 4.16(d), 4.17 | ℓ = p; K = ℚ, m = 1; m_X = 0 | M(p, 1)·O = p·O ≠ O; steps μ and e_j·μ, ρ_j has step m·n_K·e_j·μ − e_j·m·n_K·μ = 0; order 0: all options F, every map realises every message | consistent with 1.4(c) and the Conventions | none |
| 5.18 | e = 2, d = 3, m = 1, n = 3; K = ℚ, orders 1 | k = 2: 3 ≤ 4, 3 ≤ 3; both indices of the fourth clause are q^(e_k); general value q^(n_K·e·m_X·m_Y) on both sides | holds | none |
| 5.19(a), (c′) | ℚ(i) at 3 and 5; m_X = m_Y = 0 | conj(i) = −i = i³; i^(5^k) = i; φ = 0 | holds | none |
| 5.20, 5.21 | π, U; (m, h, n) = (2, 3, 0), (3, 2, 1); n = 0 with h = 0 | \|eval(π)\| = 1/p, \|eval(U)\| = p^(−1/e_j) = e^(−p^j·μ) < 1; 2 ≤ 3; 3 ≤ 3; min(m, 1) ≤ 0 + min(m, 1) | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | base, Eisenstein, branch and overlap conditions; β(i) prime, eval_i(β(k)) ≠ 0 |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | integers prime to p are units of R |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | invertibility modulo β(i); local fractions, for every number field; PrismAPI holds |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the overlap sum of one shift |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | integers prime to p are units |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | the colour condition at m = 0 |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7 and 3.8 | yes | yes | 3.6(a): a Frobenius at v exists for K Galois; both colour conditions |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | β(i) ∣ t iff eval_i(t) = 0; the lifting condition |

Read at the head of the open pull request that adds PressureLawsAndTaggedPacketsPartIII; its numbering table maps the family's §§6–8 to 3.6–3.8, and its Conventions define Frobenius elements, Frob_v and diffLog as this README quotes them.

## Verified sound

- Principles: no route-specific shortcut, no `set_option`, no sorry'd data, no algorithm, no gap token or "must provide" line, no machine path in the five files. The one planned addition (lattice modes, tensor lifts and units, universal orders) is written as section 0.23 of this roadmap with the sentence saying it belongs in RestrictionSpacesOfStationsPartII, and `additions.json` records it with this roadmap as supplier and no unit file; RestrictionSpacesOfStationsPartII has no README on the board, on main or in an open pull request, and its filed §6(a) and §18(a) state the same three definitions.
- Sources, the seeded sample (15 targets) and beyond: all 345 declaration names on the 43 file locators of the 22 Locators lines exist in the named files of OAI26lib at commit 25d68c0. For the sampled targets I read the statements themselves: Mode.lean (Gauge: shape in Fin 3, shift in ℤ), TensorLift.lean, Gauges.lean (UniversalOrder, TensorUnit), Rix.lean, Gap.lean, Box.lean (Bi), Axes.lean, Split.lean, Squeeze.lean, Principal.lean, On.lean, Canon.lean, CRT.lean, Double.lean, Probe/Crate.lean, Cross.lean, Colors.lean, Conduct.lean, SepGap.lean, Ratio.lean, Rack.lean, Stylus.lean, Dock/Cabin.lean, Dock/Fees.lean, Dock/Letter.lean, Lens/Common.lean, and also Interpolate.lean, Sep.lean, Fraction.lean and RankCircuits/Prism.lean. Hypotheses agree with the README clause by clause: the Galois hypothesis stands exactly where the README has it (mult_X_U, mult_X_pi, mult_X_X, box_lo, box_hi, contact_mass, gap_sep, fee_U, fee_P, link_rack, frob_power, collide_val, common) and is absent where the README has none (sep_sq, linked_sep, rix_crate), and PrismAPI stands exactly on node_den, interpolate, κ_lat_beta, Represents.mem_sep, Represents.mem_lat, stable, common, cable_lift, lift_at.
- Manuscript locators: 17 of 17 printed pages of the Provenance section agree with the texts (OAI26TSF §16.1 p. 436, Definitions 16.6, 16.8, 16.9, 16.11 on pp. 439–442, §16.3 and 16.3.1 p. 446, Definition 16.14 and 16.3.2 p. 447, 16.3.3 p. 449, 16.3.4 p. 450; OAI26BSD §3.4.1 p. 50, Definitions 3.32, 3.33 p. 52, §3.4.2 p. 53, Definition 3.35 p. 54, §3.4.4 p. 58, "Characters on the full module" p. 59, Definition 3.81 p. 104); running heads read on pp. 447 and 52.
- Library names at the pins, all found: Mathlib `Subgroup.relIndex_mul_relIndex`, `relIndex_eq_one`, `relIndex_map_map_of_injective`, `relIndex_comap`, `inf_relIndex_right`, `relIndex_sup_left`, `relIndex_le_of_le_left`, `relIndex_le_of_le_right`, `relIndex_ne_zero_trans`, `index_pi` (all additivised, `Mathlib/GroupTheory/Index.lean`); `Subgroup.Commensurable` and `Commensurable.equivalence` (additivised; `Commensurable.map` and `map_injective_iff` carry no additive version, as the supplier contract says, `Mathlib/GroupTheory/Commensurable.lean`); `Subring.mem_closure`, `Subring.one_mem`, `Subring.mul_mem`, `Subring.prod_mem`; `Ideal.one_eq_top`, `Ideal.pow_le_pow_right`; `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`, `Ring.ord_mul` (`Mathlib/RingTheory/OrderOfVanishing/Basic.lean`); `Ideal.quotientInfRingEquivPiQuotient`, `Ideal.quotientInfToPiQuotient`, `DoubleQuot.quotQuotEquivQuotSup`; `RingTheory.Sequence.IsWeaklyRegular`; `IsGalois.of_card_aut_eq_finrank`; `IsCoprime.mul_dvd`; `PadicComplex`; `Algebra.TensorProduct.basis`; `NumberField.RingOfIntegers.basis`; `IsLocalization.lift`. Tau Ceti: `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors` (`TauCeti/RingTheory/Intersection/Basic.lean`), `Ideal.natCard_quotient_span_singleton_mul_ideal`, `Ideal.natCard_quotient_span_singleton_mul`, `Ideal.Quotient.isLeftRegular_mk_iff` (`TauCeti/RingTheory/Ideal/Quotient/Regular.lean`, statements read: they say what 1.2 uses), `Submodule.shortExact_quotientInfSupShortComplex`, `IsArithFrobAt.mk_pow_smul`, `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`.
- Duplication by object: no roadmap on main or in an open pull request has bi-regular pairs, separated or ratio lattices, or cites this roadmap; the relative-index calculus, the two exact sequences and the Chinese remainder theorem are cited, not restated; no library declaration states `relIndex_canonicalLattice_mul`. The other cross-roadmap mentions resolve: GroebnerEliminationAndBezout §6.4 names `TauCeti/RingTheory/Intersection/Basic.lean`; the completed LocalFieldsRamification has the contract *Different and discriminant*; PrismaticCohomologyPartIII §7.12, ActivationOfProjectedProductsPartIV §4.16 and PressureLawsAndTaggedPacketsPartV §3.7 exist with the subjects named.
- Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartV; nothing shared (prisms are owned by PressureLawsAndTaggedPacketsPartIII and cited; PressureLawsAndTaggedPacketsPartIV writes the length μ·log[Y : X ∩ Y]/log q as notation inside one route and owns no target on it).
- Dependency check: `depcheck: 137 roadmaps, 673 edges, 0 problem(s)`. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (its head 2c122f3)`; `sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: `lake env lean` on `packages/RestrictionSpacesOfStationsPartIV/Suggested.lean` gives one warning, `declaration uses sorry` at the theorem. `#check @` on the three declarations: every hypothesis of README 2.8(e) is in the signature; the file has no section variables. One-tactic probe on the one sorried theorem: `simp` (with both definitions unfolded), `rfl`, `infer_instance`, `simp_all`, `aesop` all fail; nothing is padding. The three backticked names of this roadmap's own in the README (`IsBiregularPair`, `canonicalLattice`, `relIndex_canonicalLattice_mul`) are the three declarations.
- Headlines: relaxed lattices (2.8(e)) is stated in Lean in the README's generality; the exact gap (3.13), interpolation (3.11(c′)) and prisms over Galois fields (1.3(g)) are named in the module docstring as not statable, for the reason that the Witt prisms are in neither library and are declared only in another roadmap's file, which holds.
- Downstream use: the exact gap of separation (3.13(e′), what RestrictionSpacesOfStationsPartV is to use), 9 clauses: prism → PressureLawsAndTaggedPacketsPartIII §3.7; F and ι → 1.4; β(j, σ)^m → 3.10; lat → 2.6; sep → 3.12; commensurable, len, gap with the prism's μ and q → 1.1; finite index → 3.13(d); diffLog → Conventions of PressureLawsAndTaggedPacketsPartIII; no Galois hypothesis → 1.3(g).
- Downstream use: one realisation at two shifts (5.19(c′), what RestrictionSpacesOfStationsPartVI is to use), 8 clauses: cabins → 4.16; messages and "realises" → 4.17; inertia-coherent → Conventions; Frob_v → PressureLawsAndTaggedPacketsPartIII Conventions and §3.6(a); integrality at nodes → Conventions; T-linear maps of F^Λ → 4.15; O^Λ → 2.6 and 1.1; no PrismAPI hypothesis → 3.11(c′) with PressureLawsAndTaggedPacketsPartIII §3.8.
- Downstream use: the index of relaxed lattices over a commutative ring (2.8(e)), 6 clauses: commutative ring and `Localization.Away` → Mathlib; bi-regular pair → `IsBiregularPair`; canonical lattice → `canonicalLattice`; coprimality → Mathlib `IsCoprime`; relative index → Mathlib `AddSubgroup.relIndex`; count → Mathlib `Nat.card` of the quotient by `Ideal.span {x, y}`. The statement in the file is the witness; it needed no instance argument or hypothesis beyond the README's.
- Copyright and arrangement: the README's layers are named by their mathematics and ordered by their `*Needs:*` lines (1.1 → 1.2 → 1.3 → 1.4 → 1.5 → 2.6 → 2.7 → 2.8, 3.10 and 3.11 → 3.12 → 3.13 and 3.14 → 4.16 → 4.17, 5.18–5.21); the library has no contents page, and the four subsections of OAI26TSF §16.3 do not map one to one onto 22 sections.
- Metadata: `topic = "math.NT"`, `core = true`, right for a roadmap in number theory and commutative algebra.
- Filed text: 23 sections compared (Scope with conventions, §§1–22 of board issue 41563); departures: none. The filed citations of RestrictionSpacesOfStationsPartII §6(a) and §18(a) are carried as section 0.23 of this roadmap, the planned addition, which says where it belongs; the filed pointer to the supplier contracts of HodgeTateAndCanonicalSubgroups for the monogenic different is carried as the Tau Ceti declaration itself. Beyond the filed text and checked above: 1.3(g) with the primed clauses, 2.8(e), 0.23(b), (c), the Tau Ceti cardinality lemmas in 1.2, the Checks, and the page numbers of the Provenance section.

Source independence: 10 passages compared with 3 sources (OAI26lib, OAI26TSF, OAI26BSD), none shared beyond a five-word technical phrase (OAI26BSD line 2544); largest share OAI26lib, 345 of about 370 locators; contents compared with OAI26lib's folders and with OAI26TSF §16.3: independent.

Research link: resting on the README's Summary and Provenance and on OAI26TSF §§16.1, 16.3 as read: the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Tate–Shafarevich groups and on the Birch and Swinnerton-Dyer conjecture over ℚ, and feeds their formal assemblies through Parts V and VI of its family.

Scope: POSSIBLY OUT OF SCOPE — field: commutative algebra and algebraic number theory. The notions and three headlines (3.13, 3.11(c), and 2.8(b), of which 2.8(e) is the general form) are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue, read as text), which maintainers' decision 1 covers. The headline 1.3(g), with the primed Galois-free clauses resting on it, is in neither development (RankCircuits/Prism.lean has no such declaration) and in no refereed source: the test of published mathematics fails for it alone. Source authors (OpenAI) do not match the pull request's author.

## Not verifiable

- The sentence of Provenance that the import closure of the library's files for the rebates contains RL/Rix.lean, Gap.lean, Box.lean, Coat.lean, Axes.lean and Annex.lean: the files that Probe/Rebate.lean imports (Probe/Contact, Stack, Lag, Single) are not among the texts held, so the closure could not be followed. PressureLawsAndTaggedPacketsPartIV §3.7 names Rix.lean, Gap.lean and Annex.lean as its own locators, which supports three of the six.
- Nothing of the formal library was built; "proved in the collection's Lean development" was checked as the presence of the declarations with their statements, read as text.
- The targets outside the sample (1.2, 1.4, 3.11, 3.12, 4.16 in part, 5.18, 5.20, 5.21) were checked by the existence of every named declaration and by recomputing their routes and Checks, and their library statements were read only where the table above says so.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: headline 1.3(g) (a number field carrying a prism is Galois) and the primed clauses built on it are derived in the README (route in 1.3) and appear in neither openai/math nor a refereed source; README 1.3 Status says so.
- Scope: clause 2.8(e), the one statement of `Suggested.lean`, generalises the library's `rix_double` (Rectangle/Local/Double.lean, stated for a prism) to every commutative ring; the general form is the package's own, with its route written in 2.8.
- Licence: all three sources are from github.com/openai/math at commit 25d68c0 (Apache-2.0 per `sources.toml`); the two manuscripts are machine-written and not refereed. The Lean declaration names and statements in `Suggested.lean` differ from the library's.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "caed0c89d8dd52a6ba5671faeb02d6f4a8b45a92", "job": "REV-PKG-RestrictionSpacesOfStationsPartIV", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
