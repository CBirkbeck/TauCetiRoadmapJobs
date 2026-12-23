<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44011#issuecomment-8010427005 -->
Red team round 2 pass b (claude) of ef924c9

Verdict: needs_changes

**Source independence:** 7 passages compared with 2 sources, none shared (the longest run of common words, five, is in the description of Definition 3.117, where the hypothesis can be said in one way); largest share OAI26lib, 151 of 179 locators (the count of round 1; the README's locators are unchanged); contents compared with OAI26lib's folders and with sections 3.4.10–3.4.17 of OAI26RHE: independent, the order 1.1 → 1.2 → 1.3, 2.4 → 2.5 and 3.6 → 3.7 → 3.8 → 4.9 being forced by the needs lines, the folder W divided between Layers 2 and 4 and Layer 3 joining three folders.

**Research link:** The sections restate the formal library behind §§3.4.10–3.4.17 of the OpenAI manuscript on zeros of elliptic L-functions (2026); 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of a tilt, for which OAI26RHE 3.4.14 refers to Fontaine and to Bhatt–Morrow–Scholze. Rests on the README and on OAI26RHE 3.4.14, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library carries arenas, the world rules, PrismAPI and Local (files opened at commit 25d68c0). Field: number theory and nonarchimedean analysis. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The seven citations of PressureLawsAndTaggedPacketsPartII on the needs lines of 1.2 and 1.3 carry no section sign, and the section check no longer reads them

   A supplier citation that the tools pass over is not checked: if PressureLawsAndTaggedPacketsPartII renumbers a section before it merges, nothing reports that 1.2 or 1.3 here cites an id that is gone, and the needs of these two sections, as the tools build them, lack their Part II entries. The needs line of 1.2 (line 127) reads "PressureLawsAndTaggedPacketsPartII 1.1; PressureLawsAndTaggedPacketsPartII 1.2; PressureLawsAndTaggedPacketsPartII 1.3", that of 1.3 (line 174) "PressureLawsAndTaggedPacketsPartII 1.4; … 1.5; … 1.13; … 3.11", and the Dependencies paragraph of Layer 1 (line 191) repeats both; every other citation in the README is signed. Three of these ids (1.1, 1.2, 1.3) are also section numbers of this roadmap.

   How I know. PressureLawsAndTaggedPacketsPartII is now an open pull request of the roadmap repository (8410, head fa88cf9), with the sections 1.1–1.5, 1.13 and 3.11 under those ids. The section check of the README as it stands lists the roadmaps it read at open heads as MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula: Part II is not among them, although it is cited seven times. On a copy of the README in which only these three lines are changed to the signed form, the same check lists "PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9)" as read and reports 0 findings, and the dependency check is unchanged (103 roadmaps, 456 edges, 0 problems). So the unsigned ids are dropped, and the signed ones resolve.

   The earlier repair kept the unsigned form because, at that time, Part II was neither on main nor an open pull request and the signed form gave seven unresolved lines; its own report says the citations can be signed once Part II is an open pull request. That is now the case, so the reason no longer holds.

   Smallest repair, tested as above: line 127 "PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3"; line 174 "PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11"; in line 191 the same two, and "its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartII §§1.13 and 3.11". Nothing else changes.

**Summary.** Every finding and correction of round 1 is repaired at this head, and the repairs introduce no error: the two rewritten supplier units were recomputed line by line. One new finding (P2): the seven citations of PressureLawsAndTaggedPacketsPartII on the needs lines of 1.2 and 1.3 carry no section sign, and since that roadmap became an open pull request the section check passes over them; the signed form is read and resolves. One small correction, none blocking. The README's eleven sections, the Lean file and the four supplier units were read whole and recomputed; the dependency and section checks report no problem.

## Round 1, finding by finding

**Pass a F01 and pass b F01 (P2), the factor of `ev_(j,κ)` in the unit for RelativeFarguesFontaine §3.10: repaired.** The second bullet of `additions/branch-kernels-of-ainf-tensor-ok.md` now reads "the factor of the prime `𝔭_κ` … and of the residue embedding `κ̄∘Frob^(−j)` … equivalently, of the `τ` with `θ_j∘τ=κ` on `W(k_𝔭)` … It is the factor of `κ̄` itself exactly when `f_𝔭` divides `j`". Recomputed: on the factor `(𝔭, τ)`, `ev_(j,κ)` is defined exactly when `θ(φ_p^j W(τ)(w)) = κ(w)` on `W(k_𝔭)`; `φ_p^j∘W(τ) = W(τ∘Frob^j)` and a ring map `W(k_𝔭) → 𝒪_C` is fixed by its residue map, so `τ∘Frob^j = κ̄`. On both refuting instances the repaired text gives the right factor: ℚ(i) at 3 with `j = 1` (`φ_p[η♭] = [η♭]³ = −[η♭]`, so `X − [η♭] ↦ 2η ≠ 0` and `X + [η♭] ↦ 0`: the factor `X = −[η♭]`, that of `κ̄∘Frob^(−1)`), and ℚ(ω) at 2 with `j = 1` (the factor of `κ̄∘Frob`, `f = 2`). The count paragraph ("those with `𝔭_κ=𝔭` and `κ̄=τ∘Frob^j`") and the route (`E^τ`, `θ_j(E^τ(c)) = κ(E(T)) = 0`) agree with it. No new error: I followed the route again (first digit of `E^τ(c)` is `c_0^(e_𝔭)`; the kernel on the factor is `(T − c)` because `A_inf[T]/(E^τ, T − c) = A_inf/(E^τ(c))`, which `θ_j` maps isomorphically onto `𝒪_C`; `ξ_j` lies in the product of the primes `(T − c_κ)` because no `T − c_κ` lies in another of them, the roots `κ(T)` being distinct).

**Pass a C01, the lift of universe in 1.1: repaired.** Line 72 now reads "The lift of universe is the construction of (a) and (b) for a one-point family whose algebra lies in the lowest universe: that construction uses nothing of the universe of the `A_i`". The reduced product over a one-point index set in the higher universe lies in that universe; true.

**Pass a C02, "preserve D-fixedness": repaired.** 2.4(e) (line 211) and the contract (line 555) now read "D preserves the elements fixed by `e^W_(F,U)`", which is what PressureLawsAndTaggedPackets §1.4 states at its open head ("if `e^W_(F,U)x = x` then `e^W_(F,U)(Dx) = Dx`").

**Pass a C03, the consumer list of PressureLawsAndTaggedPackets: not for this package**, recorded for the maintainer by the repair; nothing here depends on it.

**Pass b C01, roadmaps that are board targets: repaired in the part that was wrong.** Line 532 reads "ActivationOfProjectedProductsPartIV is to state the local worlds", and Part VII is gone from the consumers (line 499). The sentence on Parts IV, V and X in the Boundaries assigns ownership and cites no section; each of those roadmaps is a package on the board. I accept the repair's reason.

**Pass b C02, §0.2 in the unit for PerfectoidQuotients §0.8: repaired.** The unit no longer names §0.2; its needs line is Mathlib only, with `WittVector.mk_fontaineTheta` (found at the pin in `Mathlib/RingTheory/Perfectoid/FontaineTheta.lean`) for the one congruence the route uses, and `WittVector.isAdicCompleteIdealSpanP` (`Mathlib/RingTheory/WittVector/Complete.lean`) for completeness. The route stands without §0.2.

**Pass a N01 (the unit's title), pass a N02 and pass b N01 (signs and the id on the needs line of 2.11): not applied.** The title is a matter of form. The id `PerfectoidQuotients §0.8` on the needs line of 2.11 still cannot resolve before the unit is in the supplier, and I do not raise it. The reason given for leaving the Part II citations unsigned has lapsed: see S01.

## C01 — The route of 2.5 uses Meets, which is defined in 1.2(a), and the needs line of 2.5 does not list 1.2

In the route of 2.5, rule (iv) is proved by "a shear of Meets along the slope" and rule (i) by "the test compiled at a shift j" (lines 238 and 240). Meets is defined only in 1.2(a) of this roadmap (PressureLawsAndTaggedPackets does not have the word; I searched its README at the open head), while the needs line of 2.5 (line 245) lists §2.4 and PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1. An implementer of 2.5 who follows the route needs the predicate of 1.2(a) first. Either add §1.2 to the needs line of 2.5 and to the Dependencies paragraph of Layer 2 (no cycle: 1.2 needs 1.1 and suppliers only), or say the condition in words in the route (the right-hand side of rule (i) is the bound it means).

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes, open head | yes | scenes, frames, cells; signal models over ℂ_p with the laws identity, zero, cut, intersection, unit, products, tandem; symbols, words; the point model (Checks of §1.3) |
| 1.1 | MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2, 4.3 | yes, open head | yes | headings opened this round (reduced product and its norm; completeness for complete factors; induced maps; rings; modules and algebras; bounded additive maps; norm properties along every filter; profiles; compactness); statements as compared in round 1 |
| 1.2 | PressureLawsAndTaggedPackets §§1.1, 1.2, 1.3 | yes | yes | slabs and cells; mass and moment of Λ; words |
| 1.2 | PressureLawsAndTaggedPacketsPartII 1.1, 1.2, 1.3 | yes, open head (8410) | yes | Step, core, shift, site_F, Mix of sites; configurations, validity (Sep and Good), holding, record, sensor, mask, pull, prod, shift, Mix, rangeLog, plus_z and minus_z; costs with C_fin(v) and the laws; unsigned: S01 |
| 1.2 | ArithmeticTensorProductFormula §1.1 | yes, open head | yes | the Gaussian width with the factor √(2π) |
| 1.3 | PressureLawsAndTaggedPacketsPartII 1.4, 1.5, 1.13, 3.11 | yes, open head (8410) | yes | means (normalised, additive, homogeneous, monotone between bounded functions); engines over R at v, tapes, chip agreement "for every infinite set R" with I in the next universe; the Check on the constant engines 0 and +∞; modular prices of a scene (1.13(e)); 3.11(c) word for word what 1.3(c) uses; unsigned: S01 |
| 2.4 | PressureLawsAndTaggedPackets §§1.3, 1.4 | yes | yes | W(A), ghost_j, D, Teichmüller lifts of p with ghost_0 = p, ξ, Deep_k with the range p^j h ≤ log p, lifted projections and their laws |
| 2.5 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | rules (i)–(ix) as stated there; Hit, forward, QuietThrough, Carries |
| 2.11 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A) by iterates of δ; that section says it makes no comparison with a tilt |
| 2.11 | PerfectoidQuotients Layer 0 (the unit §0.8 this package adds) | the unit; 0.7 is the layer's last section on main and no line of that README uses 0.8 as its own id | yes | hypotheses cover the unit ball of A ≠ 0 |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2, 8.1 | yes, main (under ShortGRH) | yes | §1.2(e): the prime of an embedding into a p-adic normed field; §8.1: primes of degree one |
| 3.7 | PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf and ghosts |
| 4.9 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | branch(v, j), signal, Tag, Carries; the tag rule for Galois K; WAPI |
| 4.10 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | signal, worlds, forward, Quiet, Tag; rule (viii) |
| §0.8 (unit) | Mathlib only | at the pin | yes | `PreTilt`, `WittVector.frobeniusEquiv`, `fontaineTheta`, `fontaineTheta_teichmuller`, `mk_fontaineTheta`, `isAdicCompleteIdealSpanP` |
| P1.34 (unit) | PerfectoidSpaces P1.16 | yes, main | yes | Teichmüller expansions; P1.33 is the layer's last section |
| P1.35 (unit) | PerfectoidSpaces P1.8, P1.16, P1.17, P1.18 | yes, main | yes | PreTilt, Frobenius twists, θ = fontaineTheta, the primitive kernel |
| §3.10 (unit) | RelativeFarguesFontaine §3.1; VectorBundlesAndIsocrystals Layer 0; PerfectoidSpaces P1.18, P1.35 | yes (P1.35 is this package's unit); the layer's sections end before 3.10 and no line of that README uses 3.10 as its own id | yes | θ_E with principal regular kernel; P1.35(b) for R = 𝒪_C |

The comparison-only citations (no route uses them) were checked for existence on main this round: ArithmeticGaloisRepresentations, AdelicAlgebraicGroups, IrreducibilityCriteriaAndPrimeDivisors, RamificationOfCompleteDiscretelyValuedFields, AInfCohomology, PrismaticCohomology, PrismaticCohomologyPartIII and VectorBundlesAndIsocrystals are folders on main; their sections were opened in round 1 and not again.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, D and shifts | 2 ∈ W(A) at p = 2, 3; ϖ | (2 − 4)/2 = −1; (2 − 8)/3 = −2; ghost_0(φ_1ϖ) = ghost_1(ϖ) = p^p | as stated | none |
| Conventions, `IsAinf` | 0; ϖ; constant 1/p | D^n 0 = 0; Dϖ = 0 with entries of norm p^(−p^j) ≤ 1 for all j ∈ ℤ; ‖1/p‖ = p | as stated | none |
| Conventions, tents | band (1, 2), centre 0, size 1, h = 0 | min(r − 1, 2 − r) = 0, 1/2, 0 at 1, 3/2, 2 and −1/2 at 1/2, 5/2; lo = 1, hi = 2; ≥ 0 exactly on [1, 2] | as stated | none |
| 1.1(a) | improper filter; proper filter; principal at i₀ | condition reads c ≥ 0, so n = 0; for proper l, limsup ≤ c forces c ≥ 0 since N_i ≥ 0, so "c ≥ 0 and" is redundant there and needed only for the improper filter; n = N_(i₀) | consistent | none |
| 1.1(b) | I empty; I a point | the filter {I} is improper for I = ∅, n = 0 and "n ≥ N_i" is vacuous; one point gives n = N | as stated | none |
| 1.1 Checks | alternating point model and zero algebra; ℝ | profile at the word 1: 1, 0, 1, 0; limsup 1, liminf 0; ‖2a‖ = 2‖a‖ ≤ ‖a‖ gives a = 0 | as stated | none |
| 1.2, the clauses against Part II at its open head | free, move, copy, mask_zero, convex, prod, pull, mono | each is the law of the same name of the cost class (Part II 1.3) with a multiset of tests added; copy asks s nonempty in both | agree | none |
| 1.2 Checks | sensor moved by δ = 1/2; slab (1, 2); empty configuration | plus = 3/2, minus = −1/2, lo = 1/(3/2) = 2/3, hi = 2/(1/2) = 4, (1/2)·log 6 = 0.895880; mass 1 − 1/2 = 1/2, moment log 2 = 0.693147, with a + b·q₁ ≥ 0 on the slab for (1, 0) and (0, 1); Sep(0) forces one label, as Part II 1.2 says | as stated | none |
| 1.3, N_P | zero family; suprema of families | 0 is realizable and satisfies transport (0 ≤ 0), wall, test, sensor; the four clauses are upper bounds or the homogeneous inequality N(y) ≤ e^d N(x), all kept by suprema; 1.1(b) gives the supremum realizable for finite α | the largest family exists | none |
| 1.3(a) against the library | Virtual/Arena.lean | Pool.arena has the 21 fields with cost := P.price and N := worst v c ts, which does not depend on the pool; the theorem arena is (pool a).map Pool.arena | 1.3(a), (b) and "depends on v, c and ts only" agree | none |
| 1.3 Checks | constant engines 0 and +∞ | +∞ is not real at the empty tape; 0 would give C_v = 0 against pair, log 2 on two labels (Part II 1.3, 1.5 Checks say the same) | as stated | none |
| 2.4(c) | h ≤ 0; k = 0; x Teichmüller with ‖ghost_0 x‖ = e^(−h₀); x = p; x = p·[u], u a Teichmüller unit, k = 2 | all bounds ≥ 1; trivial; Deep_1(h, x) ⟺ h₀ ≥ h; ‖ghost_j(p)‖ = 1/p ≤ e^(−p^j h) exactly on the range p^j h ≤ log p, and head(p) = 0; head(D(p[u])) = u·head(1 − p^(p−1)) of norm 1, so Deep_2(h, ·) fails for h > 0, and p[u] ∉ (t, p²) for ‖ghost_0 t‖ < 1 | both sides agree | none |
| 2.4(d) | ξ at j = 0, 1; "≥ 1/p" against "= 1/p"; unit criterion | ghost_0 ξ = 0, head(−ξ) = ϖ of norm 1/p; ghost_1 ξ = p − p^p ≠ 0; ghost_j(t) = 0 forces ‖ghost_j(head t)‖ ≤ 1/p, so the two forms coincide; ‖1 + p‖ = 1, ‖ghost_(−1)ϖ‖ = p^(−1/p) | as stated | none |
| 2.11 | A = 0; R[1/p]; Frobenius direction; D | both rings 0; ‖p^n a‖ = p^(−n)‖a‖ so R[1/p] = A and the image of §0.8 is W(A); θ_j(φx) = θ_(j+1)(x); D(Θx)_j = θ_(j−1)(δx) = Θ(φ^(−1)δx)_j | as stated | none |
| §0.8 (unit) | V_m a ring; Δ(pz); ℤ_2 with 1 then 3 | Δ(xy) = s(x)^pΔy + s(y)^pΔx + pΔxΔy and the sum formula give V_m ⊆ ring by induction; Δ(pz) = z − p^(p−1)s(z)^p; Δ: 0, (3 − 1)/2 = 1, (3 − 9)/2 = −3, next iterate (1 − 0)/2 = 1/2 | route complete; Check as stated | none |
| P1.34 (unit) | closure under sums; a = 0; a a unit; k = 0 | digit n of a sum is homogeneous of degree 1 in the p^n-th roots of the digits, so stays in aP; p^k W(P); unit ideal; unit ideal | statement and its Lean form agree | none |
| P1.35 (unit) | p♭ regular in R♭; a♯ ∈ pR; (b) for ξ, pξ, [p♭]ξ; (c) at i = 1, j = 0; 𝒪_C⟨T⟩ | r ∈ p^(1−1/p^(n+1))R gives r^p ∈ pR; b_n = (a^(1/p^n))♯/p^(1/p^n) has b_n^(p^n) = a♯/p ∈ R and b_(n+1)^p = b_n; ‖θ[t_0]‖ = 1/p, 0, 1/p²; ξ − ξ_1 = [p♭]^(1/p)·unit, quotient 𝒪_C♭/(p♭)^(1/p); ‖θ_i(ξ_j)‖ = p^(−min(1, p^(i−j))); T has no p-th root in (𝒪_C/p)[T] (reduce to the residue field) | as stated | none |
| §3.10 (unit) | ℚ; ℚ(i) at 2, 3, 5; ℚ(ω) at 2 | see the first paragraph of this report; ℚ(i) at 2: π² − 2π + 2 = 0 for π = 1 + i, one factor, two κ; at 5: two factors, one κ each | as stated after the repair | none |
| 3.6(a) | Frobenius on elements integral at 𝔭_v, not only on O_K; ℚ(i) at 2 | for x = a/b with b ∉ 𝔭: σx − x^p has numerator (σa − a^p)b^p − a^p(σb − b^p) ∈ 𝔭; both automorphisms act trivially on 𝔽_2 | an arithmetic Frobenius is a Frobenius at v; uniqueness needs Unram | none |
| 3.6(c)–(e′) | cubic of discriminant −23; ℚ(√−3); ℚ(i) | (x − 3)(x − 10)² = x³ − x − 24 ≡ x³ − x − 1 mod 23; (log 23)/3 = 1.045165 < 1.567747; (log 3)/2 = 0.549306; log 2 = 0.693147; Galois: v_p(disc)/n ≥ 1 − 1/e ≥ 1/2 | as stated | none |
| 3.7, mesh and overlaps | p = 3, e = 2, D = 4; K = ℚ | μ = (log 3)/162 = 0.006782; e_jμ = 0.013563, 0.122068, 1.098612, 3.295837 at j = 4, 2, 0, −1; e_0 = 162, e_1 = 54; ‖ζ_0(u)‖^54 = 3^(−1/3) = 0.693361 > 1/3; ‖ζ_1(u)‖^162 = 1/27 < 1/3 = ‖ζ_1(u)‖^54; diffLog(ℚ, p) = 0 | c = e_max consistent | none |
| 3.7 consequences | β(i) prime; eval_i(β(k)); n prime to p; Unram | a unit divides p; eval_i(U)^c·ζ(a) ≠ 0; 1 = an + bp ∉ (p, u); Σ_τ c·μ = 0 with μ > 0 and c ∈ ℕ | hold | none |
| `Prism`, `PrismAPI` against README 3.7 | each of the 30 fields | `e_mul` and `c_sum` use p^(−j) as a real power of an integer exponent; `c_frob` multiplies in the automorphism group, which is composition as the Conventions say; `diffLog` is (−log‖disc‖)/n; `PrismAPI` asks `IsGalois ℚ K` in fine only | agree with the README | none |
| 3.8 route | steps 3–4 | ‖ghost_(−D)(s)‖ = ρ_p^(p^(−D)) = e^(−μ); ζ_j(u^(p^(D−j))) = ghost_0(s) = v(t) − ghost_0(c), and a_j = φ_(−j)(c) lies in Base | consistent | none |
| 4.9(a) | K = ℚ; hypothesis of 2.4(d) | ghost_j(map Ξ_j) = 0 follows from Π_σβ(j, σ) = Ξ_j ⊗ 1 and eval_i(β(i)) = 0; ‖ghost_j head(−map Ξ_j)‖ = e^(−μp^j e_j) = 1/p | 2.4(d) applies | none |
| 4.10 | ℚ and ℚ(i) at 2; 𝔽_2[ε]/(ε²); m ≥ 2; p-form against 2-form; separation of Q | π = 2; 2 = −i(1 + i)² ∈ L_2, and 2 ∈ L_3 would make 2 a unit of Q, while head(1 − 2y) = 1 has norm 1; ε ∈ L_1, ε² = 0 ∈ L_3, ε ∉ L_2 = 0; π ∣ y^m ⟹ π ∣ y^(p^(fk)) ≡ (φ_f ⊗ id)^k(y) ⟹ π ∣ y; p·a ≤ b contains 2a < b; x ∈ p^nW + N_w for all n gives x ∈ H_n for all n | as stated | none |

## Headline theorems and `Suggested.lean`

The headlines are compactness of realizable profiles (1.1), arenas from chip agreement (1.3), the world and tag rules with PrismAPI and WAPI (2.5, 3.8, 4.9) and layer structures (4.10). The one statable at the pins with a few simple definitions, that PrismAPI holds, is stated (`prismAPI`); the module docstring names the others with the carriers they lack. No declaration is padding: every definition is used by `Prism` or `PrismAPI`. I compared the elaborated types of the 16 declarations with README 3.7 and the Conventions; the file uses no section variable, so none can be lost. I ran no Lean.

## Questions for the author

- `IsFrobeniusAt`, `frobeniusAt` and `Node` take `[Field K]` alone and use `K ≃ₐ[ℚ] K`. At the pin the only instance of `Algebra ℚ R` I can find is `DivisionRing.toRatAlgebra` (Mathlib, `Algebra/Algebra/Rat.lean`), declared under `[DivisionRing R] [CharZero R]`. The elaborated types list `Field K` only, so the file is reported to elaborate, and I could not run Lean to see how. Which instance supplies the ℚ-algebra structure? If none does for a field of characteristic p, the README's "for every field K" (Conventions, line 35) should read "for every field of characteristic zero" with `[CharZero K]` in the three signatures. This question was put in round 1 and is not answered in the repair.
- PerfectoidSpaces' sections carry signatures and the unit P1.34 has one; P1.35 has none. Is P1.35(c), which lives in `W(𝒪_C♭)` alone, left out on purpose?

## Verified sound

- Declarations read: 16 of `Suggested.lean` and the one of `additions/teichmuller-digits-ideal.lean`. Targets read: the 11 sections of the README with their clauses and the 4 supplier units, every line.
- Locators verified: the 15 printed locators of OAI26RHE, each on its printed page (Definition 3.12, p. 118; Definitions 3.64 and 3.65, p. 187; 3.4.10, p. 188; 3.4.11, p. 190; 3.4.12, p. 191; "Outer limits" and 3.4.13, p. 192; 3.4.14, p. 194; Definition 3.76, p. 195; 3.4.15 to 3.4.17, pp. 196 to 198; Definition 3.108, p. 233; Definition 3.117, p. 246), and what the README says of Definitions 3.12, 3.76 and 3.117 and of "Outer limits" read against the text. In OAI26lib, Virtual/Arena.lean read whole (Pool.arena, the theorem arena, add_test, add_sensor, add_shift, bit).
- Checks tested: 41 read (30 of the README, 11 of the units); the numerical ones recomputed in the table; none false, none vacuous.
- Sibling citations checked: the 18 rows above. The seven sections of PressureLawsAndTaggedPacketsPartII were read at its open head for the first time (round 1 read a design): every object the README takes from them is there under the cited id, and the "Configurations, recalled" paragraph of the Conventions and the contract lines for Part II agree with it.
- Pinned declarations found at the pins: `IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `NumberField.absNorm_differentIdeal`, `pow_sub_one_dvd_differentIdeal`, `isCompact_univ_pi`, `isCompact_iff_ultrafilter_le_nhds`, `WittVector.fontaineTheta_teichmuller`, `WittVector.mk_fontaineTheta`, `WittVector.frobeniusEquiv`, `WittVector.isAdicCompleteIdealSpanP`, `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff` (Mathlib); `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (Tau Ceti, used in five files of the library).
- Supplier units: ids 0.8, P1.34, P1.35 and 3.10 follow the last sections of their layers on main; no record line, no gap wording, no source cited outside the READMEs' locators. The unit for §0.8 keeps the supplier's "Prerequisites are …" sentence.
- Ownership: the closest roadmaps (Parts I, II, XI and XII of the family at their open heads) do not state arenas, PrismAPI, layer structures or the four added statements; Part II's consumer list names this roadmap as the one that builds arenas from chip agreement.
- Policy: no pull-request number, no `lemma`, no `set_option`, no sorry'd data and no machine path in the README, the Lean file or the units; the pull request changes only the package folder.
- Dependency check: no UPWARD, CYCLE or moved line.

  ```
  depcheck: 103 roadmaps, 456 edges, 0 problem(s)
  ```

- Section check:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
  sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  On the copy with the Part II citations signed (S01) the first line ends "…; PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9)" and the second is the same.

Filed text: 12 sections compared (the scope and notation, §§1–10 of board issue 40895, and the additions of its §4); departures: none

- The rows worth a word are those of round 1 and stand: §4(e) is carried as the citation of PressureLawsAndTaggedPackets §1.4 with the shift identity; the filed need "Part I §13" of §6 is carried as the Mathlib and Tau Ceti declarations that state uniqueness and order of Frobenius; the additions stand at the ends of their layers; §10 is 4.10(a) beside the added 4.10(b). The two rows the last repair touched (§1, route of (b); §4, additions (i) and (v)) are reworded and say what the filed text says: the filed route of (v) already has "θ_j∘τ = κ on W(k_𝔭)". Beyond the filed text: 1.3(a) and (c), 3.6(d′) and (e′), 4.10(b), the Checks.

## Not verifiable

- The proofs behind the T2 routes (1.3(a), 2.4(a)–(d), 2.5, 3.8, 4.9(a)–(c), 4.10): the library files other than Virtual/Arena.lean were not opened this round; round 1 opened fourteen of them. The mathematics of each statement was tested on the instances of the table.
- That `Suggested.lean` and the appended declaration of P1.34 elaborate: read, not rebuilt (see the first question).
- MetricUltraproductsOfNormedRings, ArithmeticTensorProductFormula and IdelicReciprocityCountsAndCyclotomicClassGroups: headings and the passages used were opened; their statements were compared in full in round 1, not again.

## Source issues

- none

Source independence: 7 passages compared with 2 sources, none shared (the longest run of common words, five, is in the description of Definition 3.117, where the hypothesis can be said in one way); largest share OAI26lib, 151 of 179 locators (the count of round 1; the README's locators are unchanged); contents compared with OAI26lib's folders and with sections 3.4.10–3.4.17 of OAI26RHE: independent, the order 1.1 → 1.2 → 1.3, 2.4 → 2.5 and 3.6 → 3.7 → 3.8 → 4.9 being forced by the needs lines, the folder W divided between Layers 2 and 4 and Layer 3 joining three folders.

Research link: The sections restate the formal library behind §§3.4.10–3.4.17 of the OpenAI manuscript on zeros of elliptic L-functions (2026); 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of a tilt, for which OAI26RHE 3.4.14 refers to Fontaine and to Bhatt–Morrow–Scholze. Rests on the README and on OAI26RHE 3.4.14, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library carries arenas, the world rules, PrismAPI and Local (files opened at commit 25d68c0). Field: number theory and nonarchimedean analysis. No cited author matches the pull request's author.

## For the human reviewers

- Licence: `Suggested.lean` follows OAI26lib's Prism.lean and Place/Frobenius.lean field by field (PrismRaw/WPrism, PrismAPI, Unram, frobeniusAt, diffLog, many field names kept); repository openai/math, lean/OAI/NumberTheory/RankCircuits, Apache-2.0 per the manifest.
- Scope: 4.10(b) (layer structures at every prime) and 2.11 (the comparison with Witt vectors of a tilt) are stated here and not declared in the library, which has the lemmas of 4.10 at every prime and the assembly at 2 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ef924c94c39a7b0a30114727c34e1d00a7fd04a0", "job": "RT-PressureLawsAndTaggedPacketsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
