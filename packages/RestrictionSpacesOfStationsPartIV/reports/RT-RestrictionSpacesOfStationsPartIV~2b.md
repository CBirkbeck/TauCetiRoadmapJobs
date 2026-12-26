<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45711#issuecomment-8080879398 -->
Red team round 2 pass b (claude) of fbcc88a

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: commutative algebra and algebraic number theory. The gap of separation, interpolation at nodes, 2.8(b) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The headline 1.3(g) and the general form 2.8(e) are in neither development (no such declaration in the 161 files on prisms) and in no refereed source: the test of published mathematics fails for these two. Source authors (OpenAI) do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 3 sources (Provenance items 1, 2, 3, 5, 9 and 10 against OAI26TSF Definition 16.14, 16.3.2, 16.3.3, 16.3.4, Definition 16.8 and OAI26BSD §3.4.4; the Layer 0 introduction, 4.17 and 5.21 against the library's docstrings), none shared beyond formulas and two-word terms; largest share OAI26lib, 345 declaration locators against fewer than 20 of the two manuscripts, all in the Provenance; contents compared with OAI26lib's folders: independent (its folder Local is spread over Layers 1 to 4, Layer 5 joins Lens and Compass, and the order of the sections is forced by their Needs lines).

**Research link:** per the README's Summary and Provenance and the texts read (OAI26TSF §16.3, OAI26lib): the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Tate–Shafarevich groups and on Birch–Swinnerton-Dyer over ℚ, feeding their formal assemblies through Parts V and VI of the family.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline 1.3(g) and the general form 2.8(e) are the roadmap's own statements, carried by neither formal development nor a refereed source. The one finding of round 1 is repaired and the repair introduced no error. The full pass was run again: every statement, route and Check of the 22 sections and the Lean theorem were recomputed, this time with the library files of Layers 0, 4 and 5 compared statement by statement, and no finding results. Accepted; two format notes, none blocking.

## Earlier findings, at this head

- **Round 1, F01 (P2, both passes): the route of 2.8(e) derived (x) ∩ (y) = (xy) from a false divisibility — repaired.** The parenthesis now reads "a multiple yt of y lying in (x) has ι_s(x) | ι_s(y)·ι_s(t), so ι_s(x) | ι_s(t) by coprimality, that is ι_s(t) ∈ I_s(x); hence x | t and yt ∈ (xy)" (`packages/RestrictionSpacesOfStationsPartIV/README.md`, line 359). On the refuting instance A = ℤ, s = 1, x = 2, y = 3: 3t ∈ (2) gives 2 | 3t, 2 | t, 3t ∈ (6). On A = ℤ[t], s = t, x = 3, y = 3 + t²: (3 + t²)r ∈ (3) gives t²r ∈ (3), so 3 | r (t² is a nonzerodivisor of 𝔽₃[t]), and yr ∈ (xy). The step "ι_s(t) ∈ I_s(x) exactly when x | t" is the one stated just before it, from (x, s^n) bi-regular. The Known paragraph (line 361) now names the element the same way and agrees with it. Statement, Summary and `relIndex_canonicalLattice_mul` are unchanged and true (table below).
- **Round 1, C01 (both passes): the Boundaries sentence on the order of PressureLawsAndTaggedPacketsPartIV — repaired.** Line 875 reads "that roadmap cites nothing of this one". Its README at the open head names this family once, in its Downstream consumers, and cites no section of this roadmap.
- **Round 1, pass a N01: "its §4.16", "its §3.7" — repaired.** Line 50 writes `ActivationOfProjectedProductsPartIV §4.16` and `PressureLawsAndTaggedPacketsPartV §3.7`; the dependency check counts no new edge for them (0 problems, below).
- **Round 1, pass a N02: `cited_for` of the two manuscripts — repaired.** `packages/RestrictionSpacesOfStationsPartIV/sources.toml` has `cited_for = ["Provenance"]` for OAI26TSF and OAI26BSD; the README cites them only in the Conventions, Provenance and References.
- **Round 1, pass b N01: Needs lines of 2.6 and 2.7 — repaired.** "*Needs:* §§1.1, 1.2, 1.4 and 1.5" (line 301) and "*Needs:* §§1.3, 1.4 and 1.5; …" (line 328); the Layer 2 Dependencies paragraph (line 411) says the same. 1.4 precedes both; the section check reports no cycle.

The repair changed fourteen lines of the README and two of the manifest and nothing else (the diff between the two heads was read whole); `Suggested.lean`, `additions.json` and the plan are untouched.

## N01 — The Downstream consumers do not name RestrictionSpacesOfStationsPartII, whose submitted package cites 0.23

The package of RestrictionSpacesOfStationsPartII now submitted on the board cites RestrictionSpacesOfStationsPartIV §0.23 in its sections 1.6 (lattice modes), 4.18 (tensor units and universal orders, where it recalls the definitions) and 4.21 (integrality of tensor lifts, where it uses 0.23(a)), and lists this roadmap among its suppliers. A line for it under "Downstream consumers" (line 850), naming 0.23 and 0.23(a), would tell a reader who uses Layer 0. Nothing stated is wrong without it.

## N02 — Three Needs lines reach a notion only through another section

5.19(c) speaks of cabins (4.16) and of O^Λ (2.6) and lists §§1.3, 3.11, 4.15 and 4.17; 5.21 defines the spring as an I(·) of 1.5 and lists §§0.23, 3.10, 4.15, 4.16, 4.17 and 5.20. Scheduling is unaffected (4.17 needs 4.16 and 2.6; 4.16 needs 1.5); listing them would make the lines complete item by item, as was done for 2.6 and 2.7.

## Verified sound

Counts: 3 declarations read (2 definitions, 1 theorem); 22 sections read whole with the Conventions, Provenance, consumers, scope and contracts; 42 Checks recomputed, none false or vacuous; 345 declaration names on the 22 Locators lines resolved by script in the library file each names (343 as declarations, `WPrism.prod_beta` and `WPrism.beta_card` as fields of the prism structure, with `q_gt`); 6 manuscript passages reopened at their locators (the other manuscript locators were verified in round 1 and are unchanged); 55 names in code font, 52 of them library names resolved at the pins and 3 this roadmap's own, declared in `Suggested.lean`; 13 supplier citations on Needs lines opened.

Headline theorems (Summary): relaxed lattices (2.8(e), stated in Lean); the exact gap of separation (3.13(c), (d), (e′)); interpolation at nodes (3.11(c′)); prisms live over Galois fields (1.3(g)). The last three need the prisms of PressureLawsAndTaggedPacketsPartIII §3.7, which neither pinned library has; the module docstring names each with the carrier it lacks. No padding: the two definitions are those the theorem needs, and the theorem is no one-lemma consequence of the pins.

Declarations of `Suggested.lean` (no `variable` block; the supplied elaborated types agree with the signatures binder for binder):

| declaration | context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `IsBiregularPair` | `{A} [CommRing A] (x y : A)` | 1.2 | (3, t) in ℤ[t]: true; (2, 2) in ℤ: 2 ∣ 2·1, 2 ∤ 1, false; zero ring: true | agrees |
| `canonicalLattice` | `{A} [CommRing A] (s x : A) : Submodule A (Localization.Away s)` | 2.8(e) | range of A ⊔ span{ι x} restricted to A = ι(A) + ι(x)·A[1/s]; s = 1: ⊤; x = 1: ⊤ | agrees |
| `relIndex_canonicalLattice_mul` | `{A} [CommRing A] {s x y}`, two bi-regular pairs, `IsCoprime` of the images | 2.8(e), Summary | ℤ[t], s = t, x = 3, y = 3 + t²: both sides #𝔽₃[t]/(t²) = 9; ℤ, s = 6, x = 5, y = 7: 1 = 1 (everything is ℤ/35 modulo I(35)); ℤ[t], s = t, x = 2, y = 2 + t: 2 = 2; zero ring: 1 = 1; ℤ, s = 1, x = y = 2 (not coprime): 1 ≠ 2, excluded | true as typed, at the README's generality; `H.relIndex K` is [K : H ⊓ K] with H = lat(xy) |

Adversarial pass (README targets; fresh instances where round 1 had used others):

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.23 definitions, (a)–(c) | ℚ(√2) at 7 and at 2; row (1, −1, 0), k = (2, 0, 0) | (√2, √2)(√2, −√2) = (2, −2), (0, 1) = ¼((2, 2) − (2, −2)), ¼ ∈ ℤ_(7); at 2 the two values of a lift differ by an element of √2·O, 1 ∉ √2·O; ξ² − 1 ∈ I, and 15 ≡ 6 ≠ 0 in ℤ/9 (ξ = 4): exponent 1, not 2 | true; equal to the library's `TensorLift`, `TensorUnit`, `UniversalOrder`, `Gauge` (bodies read) | none |
| 0.23 universe remark | S₀ = ℤ[ξ_a^(±1)], ξ_a = 1 off the image of ℓ | a ring map S₀ → S carries I₀^h into I^h | true | none |
| 1.1 (a)–(d) | Λ empty with ind = 0; 2ℤ, 3ℤ, 5ℤ | 1 = 0⁰; len 0 = 0·0; log(2/3) + log(3/5) = log(2/5) | true | none |
| 1.2 (a)–(c) | ℤ[t]: N(3, t(t + 1)); N(9, t²); ℤ: x = 4, z = 2, y = 6; coat induction at N = n + 1 | 9 = 3·3; 81 = 3^(2·2); N(4, 6) = N(4, 2) = 2 and (4, 6) = (2) = (4, 2); n + m + 1 ≤ k + 1 and n + 1 + m ≤ k + 1 both hold | true | none |
| 1.3 (a)–(f), (e′) | e_j = 2, m = 1, a = 2, b = 2; a = 1, m = 1, b = 4 | π² ∈ (X_j, U²); 2·(1 + 1) ≤ 4 gives U⁴ ∈ (X_j, π) | true | none |
| 1.3(g) | ℚ(√2); ℚ(2^(1/4)) | q² = q²; q² = q⁴ impossible for q > 1 | true; uses only the product, #T/(β(i), U) = q, e_j > 0 and q > 1 | none |
| 1.4, 1.5 | u^(−1) from step t; x = π | gap(u^(−1)L, L) = gap(L, uL) = −t; ι(1) ≡ 0 mod π, π ∤ 1 | true | none |
| 2.6, 2.7 | cut(x, 1), cut(x, x); empty product in 2.7(a) | lat(x), I(x); x forks 1 | true | none |
| 2.8 (a)–(d) | junk values in the tower of (d) | 0 on one side forces 0 on the other (an infinite factor makes the whole index infinite) | true | none |
| 2.8(e) with its route | the instances of the Lean row | as there | true; route repaired | none |
| 2.9 | infinite Λ in (d); C(k, d + e) ∩ U^d·O | trace and range need no finiteness; U^d·y ∈ (π^k, U^(d+e)) iff y ∈ (π^k, U^e) | true | none |
| 3.10–3.12 | m = 0; induction step of 3.11(c) | every congruence modulo 1 holds; ι(r′) ≡ κ(y_t) mod f_t, correction ≡ 0 or f_t′ ∣ d | true | none |
| 3.13 (a)–(e′) | ℚ(√2) at 2 (disc 8) | diffLog = (3/2)·log 2, cl = 2, Σ_τ c = 3e_j/2 ≤ 2e_j; contact = 3e_j; (d): index q^(3m²e_j/2), length (3/2)·m²·2^(−j)·log 2; (e): the same; Summary's formula: the same; 1.039721 at j = 0, m = 1 | (d), (e) and the Summary agree | none |
| 3.14 | e_j = 2, m = 1, a = −1, b = 4 | 2 ≤ −2 + 4; 1.3(f) second clause with 2·(1 + 1) ≤ 4 | true | none |
| 4.15–4.17 | infinite Λ in 4.15(a); the inertia step of 4.17(e) | sums of lanes by a choice of decompositions; x = σ^(−1)y gives \|v(τσ^(−1)y) − v(y)\| < 1 | true | none |
| 5.18 (a)–(c′) | f = 0; second clause without counts | m_Y = 0 and lat(c_Y) = F; X_(j_Y) ∈ (π, U^e) ⊆ (X_(j_X), U^e) | true (the second and third clauses of (c) do not use the Galois hypothesis; (c′) removes it anyway) | none |
| 5.19 | the four pairs of nodes in (c) | same shift: k = 0 and inertia-coherence; two shifts: (b), with c symmetric; g·colour(i′) = Frob_v^k·colour(i) | true | none |
| 5.20, 5.21 | m = 1, h = 5, n = 0; m = 4, h = 1, n = 2; m = 0 | 1 ≤ 2; 3 ≤ 3; 0 ≤ 0 | true | none |
| Conventions, witness of steps | K = ℚ | U: +μ; p: e_j·μ; U^(−1): −μ; the same signs in 1.4, 2.6 and 4.16 | consistent | none |

Library compared statement by statement in this round (hypotheses and conclusions against the README clause): Dock/Cabin, Dock/Fees, Dock/Letter, Lens/Side, Lens/Lock, Lens/Common, Compass/Signal, Compass/Outer, Compass/Boost, Probe/Crate, Local/Rix (transfer and lanes), Mode, TensorLift, Gauges. The Galois hypothesis stands exactly on the clauses the README marks (fee_U, fee_P, link_rack, link; lock_vol, slits_u, box_below, slit_lo, slit_layer, slit_upper, slit_lower; frob_power, collide_val, common), and PrismAPI exactly on stable, common, cable_lift, lift_at, outer_ratio, boost and boost_ghost; order_here, whirl_ok, trim_cancel and trim_preserves carry neither, as 5.21 says. No file at the commit that mentions the prism structure (161 files) has a declaration concluding that K is Galois, as the Status of 1.3 says.

Supplier citations on Needs lines (opened at the head of the open pull request that adds PressureLawsAndTaggedPacketsPartIII):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | base, mesh, Eisenstein elements, branches with #T/(β(i), U) = q, overlaps with both sums; consequences: β(i) prime, eval_i(β(k)) ≠ 0 |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | every integer prime to p is a unit of R |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | invertibility modulo β(i); PrismAPI with its clause local fractions |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds; the clause used has its route from §3.6(c) there |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the overlap sum of one shift; c symmetric, c(i, i) = 0 |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | as 1.4 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the colour condition at m = 0 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.12(c′) |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | clause (a): a Frobenius at v exists for K Galois |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | both colour clauses |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.11(c′) |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the lifting condition; β(i) ∣ t iff eval_i(t) = 0 |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.11(c′) |

The conditions of a prism listed in the Conventions were set beside the definition in §3.7 there, clause by clause: each is a condition or a stated consequence of it, and the three the README says it does not use (the Teichmüller condition, the Frobenius coupling at unramified p, the discriminant bound) are the only ones left out. Every citation of another roadmap carries the full name and a section sign; none is a bare list or a shorthand.

Library names at the pins: all 52 exist under the names given; reopened with their hypotheses: `Ideal.natCard_quotient_span_singleton_mul` and `…_mul_ideal` (a ∈ nonZeroDivisors, any b or I), `Ideal.Quotient.isLeftRegular_mk_iff`, `Submodule.shortExact_quotientInfSupShortComplex` (any ring, as the Known paragraph says), `IsArithFrobAt.mk_pow_smul`, `AddSubgroup.relIndex_comap`, `relIndex_sup_left` (normality automatic) and `relIndex_ne_zero_trans` (additive forms by attribute).

Ownership: bi-regular pairs, canonical lattices of a localisation and their relative index are stated by no roadmap on main or at an open head; the one planned supplier statement is section 0.23 of this roadmap, with a needs line citing only Mathlib and no gap wording anywhere, and `additions.json` records it with this roadmap as supplier. The submitted package of RestrictionSpacesOfStationsPartII cites §0.23 and recalls the definitions as this roadmap's, so they have one owner. The pull request changes only this folder.

Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request numbers, no machine paths, no extraction line numbers; 22 sections, each with a `*Needs:*` line and a Locators line.

Dependency check:

    depcheck: 140 roadmaps, 689 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Source independence: 9 passages compared with 3 sources (Provenance items 1, 2, 3, 5, 9 and 10 against OAI26TSF Definition 16.14, 16.3.2, 16.3.3, 16.3.4, Definition 16.8 and OAI26BSD §3.4.4; the Layer 0 introduction, 4.17 and 5.21 against the library's docstrings), none shared beyond formulas and two-word terms; largest share OAI26lib, 345 declaration locators against fewer than 20 of the two manuscripts, all in the Provenance; contents compared with OAI26lib's folders: independent (its folder Local is spread over Layers 1 to 4, Layer 5 joins Lens and Compass, and the order of the sections is forced by their Needs lines).

Research link: per the README's Summary and Provenance and the texts read (OAI26TSF §16.3, OAI26lib): the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Tate–Shafarevich groups and on Birch–Swinnerton-Dyer over ℚ, feeding their formal assemblies through Parts V and VI of the family.

Scope: POSSIBLY OUT OF SCOPE — field: commutative algebra and algebraic number theory. The gap of separation, interpolation at nodes, 2.8(b) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The headline 1.3(g) and the general form 2.8(e) are in neither development (no such declaration in the 161 files on prisms) and in no refereed source: the test of published mathematics fails for these two. Source authors (OpenAI) do not match the pull request's author.

Filed text: 22 sections compared (§§1–22 of board issue 41563, with its Scope, conventions and sources); departures: none. (Statements and statuses of §§1–21 are carried clause for clause; §22 is the Provenance; the citations of Part II §6(a) and §18(a) are carried as section 0.23, the planned section; the monogenic formula of §13 is cited by its Tau Ceti name; 1.3(g), the primed clauses, 2.8(e), 0.23(b)–(c) and the Checks are additions beside the filed statements, all recomputed true.)

## Not verifiable

- That the import closure of the rebates of PressureLawsAndTaggedPacketsPartIV contains the six files named at the end of the Provenance: that roadmap's README counts seven files of the folder in the closure and names one; the files between were not read.
- "Proved in the collection's Lean development": the library was read as text and nothing was built; the claim rests on the declarations being present with closed terms in the files read.
- "Used in ActivationOfProjectedProductsPartV" (Conventions, line 50) was not opened.
- The plan of InterpolationAtRetainedPlaces to use the sections its consumer line lists: only its target is on the board.

## Source issues

- none

## For the human reviewers

- Scope: headline 1.3(g) (a prism forces K Galois) and the general form 2.8(e) have no source; the README derives them (lines 189, 198, 352, 359) from the prism's conditions and pinned lemmas. All else is carried by openai/math.
- Licence: all three sources are from the repository openai/math (Apache-2.0 per `sources.toml`), machine-written and unrefereed; `Suggested.lean` shares no declaration name with its library.
- Ownership: the submitted package of RestrictionSpacesOfStationsPartII cites §0.23 here and adds a section on integrality of tensor lifts that it says belongs in this roadmap's Layer 0; a maintainer may want it moved here at the port.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fbcc88a0c3c195bf2bab3dcdf2d3a3c02fbeb7f4", "job": "RT-RestrictionSpacesOfStationsPartIV~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
