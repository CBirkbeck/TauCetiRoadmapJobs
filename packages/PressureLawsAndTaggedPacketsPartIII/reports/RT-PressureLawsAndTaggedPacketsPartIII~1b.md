<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44011#issuecomment-8007556441 -->
Red team round 1 pass b (claude) of 0468b27

Verdict: needs_changes

**Source independence:** 24 passages compared with 2 sources, none shared; largest share OAI26lib, 151 of 179 locators; contents compared with OAI26lib's folders and with sections 3.4.10–3.4.17 of OAI26RHE: independent (the order 1.1 → 1.2 → 1.3, 2.4 → 2.5, 3.6 → 3.7 → 3.8 → 4.9 is forced by the needs lines; no layer matches one folder or one section).

**Research link:** The sections restate the formal library behind §§3.4.10–3.4.17 of the OpenAI manuscript on zeros of elliptic L-functions (2026); 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of a tilt, as PerfectoidSpaces and PerfectoidQuotients state them. Rests on the README and on OAI26RHE 3.4.14, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library carries arenas, the world rules, PrismAPI and Local (files opened at commit 25d68c0). Field: number theory and nonarchimedean analysis. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The unit added to RelativeFarguesFontaine (§3.10) names the wrong factor for the evaluation `ev_(j,κ)` when `j ≠ 0`: the factor is that of the residue embedding `τ` with `θ_j∘τ = κ` on `W(k_𝔭)`, not of the residue embedding that `κ` induces.

   An implementer who follows the second bullet of the unit ("vanishes on every factor but one: the factor of the prime `𝔭_κ` and of the residue embedding that `κ` induces", in `packages/PressureLawsAndTaggedPacketsPartIII/additions/branch-kernels-of-ainf-tensor-ok.md`, line 6) would try to prove a false statement whenever `f_𝔭` does not divide `j`. The factor `(𝔭, τ)` is `A_inf(C) ⊗_(W(k_𝔭),τ) O_(K_𝔭)`, so `ev_(j,κ)` is defined on it only if `θ_j(τ(w)) = κ(w)` for `w ∈ W(k_𝔭)`; since `θ_j = θ∘φ_p^j` acts on `W(k_𝔭) ⊂ A_inf(C)` as the `j`th power of Frobenius, this gives `τ = Frob^(−j)∘κ̄`, where `κ̄` is the embedding `κ` induces. Instance: `K = ℚ(i)`, `p = 3` (inert, `f = 2`), `j = 1`, `κ(i) = ι`. Here `A_inf ⊗ ℤ[i] = A_inf[X]/(X² + 1) = A_inf/(X − [ī]) × A_inf/(X + [ī])` with `θ([ī]) = ι`, and `ev_(1,κ)` sends `X ↦ ι` and `[ī] ↦ θ([ī³]) = ι³ = −ι`; so `ev_(1,κ)(X − [ī]) = 2ι ≠ 0` and `ev_(1,κ)(X + [ī]) = 0`: the map lives on the factor `X = −[ī]`, the one of `Frob^(−1)∘κ̄`, and kills the factor of `κ̄`. At `j = 0` (and at `j = 2`) the sentence is true. The unit's own route already uses the right condition (it needs `θ_j(E^τ(c)) = κ(E(T)) = 0`, which is `θ_j∘τ = κ`), and the filed text (board issue 40895, §4, route of (v)) says "the factor (𝔭, τ) with 𝔭 the prime of κ and θ_j∘τ = κ on W(k_𝔭)". Smallest repair: replace "and of the residue embedding that `κ` induces" by "and of the residue embedding `τ` with `θ_j∘τ=κ` on `W(k_𝔭)`, that is, the embedding `κ` induces composed with the `(−j)`th power of Frobenius"; on the instance this names the factor `X = −[ī]`, as computed. The count of the fourth paragraph (`e_𝔭` maps `κ` on each factor) is unaffected, `κ ↦ (𝔭_κ, Frob^(−j)∘κ̄)` being `e_𝔭`-to-one as well. The README's contract line for §3.10 ("the one factor on which it does not vanish") needs no change.

**Summary.** One finding (P2), in the unit the package adds to RelativeFarguesFontaine; two small corrections and one format note, none blocking. The README's eleven sections, the Lean file and the other three supplier units were recomputed and hold; every source locator was opened and stands.

## C01 — Three sentences speak of roadmaps that exist only as filed targets as if their text stood, and one consumer line contradicts that roadmap's own triage.

A reader takes "ActivationOfProjectedProductsPartIV states the local worlds" (Boundaries, line 532) and "belong to PressureLawsAndTaggedPacketsPartIV … belongs to PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartX" (line 534) as citations of existing sections; on the board each of these roadmaps has a target only, no design and no README. Say "is planned to state" and "are planned for", as the Downstream consumers already do with "is to use".

In the Downstream consumers (line 498), "PressureLawsAndTaggedPacketsPartVII is to use 4.10" disagrees with that part's target on the board, which says that its layers on a stage are another object and that nothing there uses this roadmap (Part X builds them from 4.10). Drop Part VII from that line, or name what it is to use.

## C02 — The needs of the unit added to PerfectoidQuotients (§0.8) name §0.2 and "the sharp congruence of §0.2", which its route does not use.

The route of `additions/ghost-map-of-witt-vectors-of-a-tilt.md` is complete from `fontaineTheta`, `fontaineTheta_teichmuller`, the Frobenius of `W(R♭)` and the `p`-adic completeness of `W(R♭)`; no step invokes the finite maps `θ_r` or a congruence of §0.2 (I followed injectivity, the ring `V_m`, `Δ(pz) = z − p^(p−1)s(z)^p` and the successive approximation line by line). A reader looks in §0.2 for an input that is not there. Either say where §0.2 enters (if the identification of the components of `x_0` with `θ_(−n)(x)` mod `p` is meant, say so), or drop it from the sentence and the needs line.

## N01 — Signing the citations of PressureLawsAndTaggedPacketsPartII, and the id on the needs line of 2.11.

The three lines that cite Part II by a bare id after the name (needs of 1.2 and 1.3, Dependencies of Layer 1) and the needs line of 2.11 that names PerfectoidQuotients §0.8 in words read correctly and lose no edge today; once Part II is readable by the tools and the unit is in PerfectoidQuotients, write `PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3`, `§§1.4, 1.5, 1.13 and 3.11` and `PerfectoidQuotients §0.8`. The earlier repair's reason for keeping the present form holds, and I do not re-raise it.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes, open head | yes | scenes, cells; signal models over ℂ_p with the seven laws, symbols, words |
| 1.1 | MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2, 4.3 | yes, open head | yes | limsup norm along every filter; completeness for complete factors; induced maps; rings, algebras over a fixed ring; bounded maps with constants; ‖1‖ ≤ 1, ultrametric, power-multiplicative, identities; profiles; the ultrafilter argument |
| 1.2 | PressureLawsAndTaggedPackets §§1.1, 1.2, 1.3 | yes | yes | slabs, cells; mass and moment; words |
| 1.2 | PressureLawsAndTaggedPacketsPartII 1.1, 1.2, 1.3 | yes, accepted design on the board | yes | Step, core, shift; configurations, validity, holding, record, sensor, mask, pull, prod, shift, Mix, rangeLog; costs with C_fin((p, v)) |
| 1.2 | ArithmeticTensorProductFormula §1.1 | yes, open head | yes | the Gaussian width |
| 1.3 | PressureLawsAndTaggedPacketsPartII 1.4, 1.5, 1.13, 3.11 | yes, accepted design | yes | means; engines over a set of row names and chip agreement "for every infinite set R"; modular prices; 3.11(c) as quoted |
| 2.4 | PressureLawsAndTaggedPackets §§1.3, 1.4 | yes | yes | W(A), δ, D, Deep, A_inf, ϖ, ξ, lifted projections with their laws |
| 2.5 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | rules (i)–(ix) as stated there |
| 2.11 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A) by iterates of δ |
| 2.11 | PerfectoidQuotients Layer 0 (the unit §0.8 this package adds) | yes, the unit | yes | hypotheses cover the unit ball of A ≠ 0 |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2, 8.1 | yes, main | yes | §1.2(e): the prime of an embedding, equivalent valuation; §8.1(c): infinitely many places of prime norm |
| 3.7 | PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf and ghosts |
| 4.9 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | branch(v, j), signal, Tag, Carries; the tag rule for Galois K; WAPI |
| 4.10 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | signal, worlds, forward, Quiet, Tag; rule (viii) |
| §0.8 (unit) | PerfectoidQuotients §0.2 | yes, main | not used by the route | C02 |
| P1.34 (unit) | PerfectoidSpaces P1.16 | yes, main | yes | Teichmüller expansions in W of a perfect ring |
| P1.35 (unit) | PerfectoidSpaces P1.8, P1.16, P1.17, P1.18 | yes, main | yes | PreTilt; Frobenius twists; Mathlib's θ; ker θ = (ξ) for 𝒪_C and the criterion on generators |
| §3.10 (unit) | RelativeFarguesFontaine §3.1; VectorBundlesAndIsocrystals Layer 0; PerfectoidSpaces P1.18, P1.35 | yes (P1.35 is this package's unit) | yes | θ_E with principal regular kernel; ramified Witt vectors; P1.35(b) for R = 𝒪_C |

The comparison-only citations (ArithmeticGaloisRepresentations §2.1, IdelicReciprocityCountsAndCyclotomicClassGroups §1.1, AdelicAlgebraicGroups §4.1, IrreducibilityCriteriaAndPrimeDivisors §6.2, RamificationOfCompleteDiscretelyValuedFields §3a.1, PerfectoidSpaces §§P1.7, P1.16, P1.18, P1.33, PerfectoidQuotients §0.2, PrismaticCohomology §0.65, AInfCohomology §§AI.0.1, AI.0.2, RelativeFarguesFontaine §3.1, PrismaticCohomologyPartIII §7.12) all exist on main under those ids.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, D and shifts | 2 ∈ W(A), p = 2, 3; ϖ | D(2) = (2 − 4)/2 = −1, (2 − 8)/3 = −2; ghost_0(φ_1ϖ) = ghost_1(ϖ) = p^p | as stated | none |
| Conventions, tents | band (1, 2), c = 0, s = 1, h = 0 | tent = min(r − 1, 2 − r): 0, 1/2, 0 at 1, 3/2, 2; −1/2 at 1/2 and 5/2; lo = 1, hi = 2 | as stated | none |
| `diffLog`, `Unram` | ℚ(i), p = 2; ℚ(√−3), p = 3; cubic of discriminant −23 | −log(1/4)/2 = log 2; (log 3)/2 ≈ 0.549306; (log 23)/3 ≈ 1.045165 | Lean `-log ‖disc‖ / n` parses as (−log)/n and agrees | none |
| 1.1(a) | improper filter; principal filter; cofinite on ℕ with profiles 1, 0, 1, 0, … | n = 0 (zero algebra); n = N_(i₀); limsup 1, liminf 0, 0 along an ultrafilter on the odds | as stated | none |
| 1.1, route | conditional laws under reduced product | representative (e(a_i))_i fixed in every coordinate since e is idempotent on cells; non-cells get e = 0, and cell-ness of a tandem pair depends on the constants c_i only | laws pass | none |
| 1.1 Check, archimedean | L = ℝ | ‖2a‖ = 2‖a‖ ≤ ‖a‖ ⟹ a = 0 | only the zero model | none |
| 1.2 Checks | sensor moved by δ = 1/2; slab (1, 2) | plus = 3/2, minus = −1/2, lo = 2/3, hi = 4, (1/2)log 6 ≈ 0.895880; mass 1/2, moment log 2 | as stated | none |
| 1.2(b) against the library | Arena structure, 21 clauses | each clause compared with its field (hypotheses of move, add_shift_sensor, copy_bit, wall) | agree | none |
| 1.3, N_P | zero family; suprema | 0 is realizable and meets transport, wall, test, sensor; each is an upper bound, preserved by sup; 1.1(b) gives the sup realizable | largest family exists | none |
| 1.3, pools | R, infinite quotes | R = ℕ ⊔ (ℕ ⊔ ℂ_p ⊔ sequences of splits); toReal of ±∞ is 0 | as the library | none |
| 2.4(c) | h ≤ 0; k = 0; h > 0 with head(y) and y = head + pz | bounds e^(−p^j h) ≥ 1 trivial; for the top j with p^j h ≤ log p, ‖p·ghost_j z‖ ≤ 1/p ≤ e^(−p^j h) | equivalence with ‖ghost_0(head)‖ ≤ e^(−h) holds | none |
| 2.4(d) | t = ξ, j = 0, 1; convention ghost_0(ϖ) = 1 | ghost_0 ξ = 0, head(−ξ) = ϖ of norm 1/p; ghost_1 ξ = p − p^p ≠ 0; variant gives ghost_0 ξ = p − 1, a unit | as stated | none |
| 2.4(e) shift identity | ghost_j of both sides | e_(F,p^(i+j)U)(x_(i+j)) on both | holds | none |
| 2.11 | A = 0; A = ℂ_p; Frobenius direction | unit ball 0, p a unit; θ_j(φx) = θ_(j+1)(x); image of [p♭^p] has ghost_0 = p^p; Θ(φ^(−1)δx)_j = θ_(j−1)(δx) = D(Θx)_j | as stated; R[1/p] = A so the image is W(A) | none |
| §0.8 (unit) | R = ℤ_2; sequence 1, …, 1, 3, 3, … | Δ = 0, 1, −3; Δ² has 1/2 at j₀; Δ(pz) = z − p^(p−1)s(z)^p; pV_m ⊆ V_(m+1) for m ≥ 1 | injective, image as stated | C02 (needs line only) |
| P1.34 (unit) and its Lean | a = 0; k = 0; a unit; x = p[t^(1/p)], a = t, k = 2 | (p^k); ⊤; ⊤; coeff = (0, t), digits (0, t^(1/p)), t^(1/p) ∉ tP | statement and signature agree | none |
| P1.35 (unit) | t = ξ, pξ, [p♭]ξ; i = 1, j = 0; R = 𝒪_C⟨T⟩ | \|θ[t_0]\| = \|p\|, 0, \|p\|²; ξ − ξ_1 = [p♭]^(1/p)·unit, quotient 𝒪_C♭/(p♭)^(1/p); \|θ_i(ξ_j)\| = p^(−min(1, p^(i−j))) | as stated | none |
| §3.10 (unit) | ℚ, ℚ(i) at p = 2, 5; ℚ(i) at p = 3 with j = 1 | one factor; A_inf[π]/(π² − 2π + 2); two factors; ev_(1,κ)(X − [ī]) = 2ι ≠ 0, ev_(1,κ)(X + [ī]) = 0 | the factor is that of Frob^(−j)∘κ̄ | R01 |
| 3.6(a) | ℚ(i), p = 2 | both automorphisms are Frobenius at v (residue field 𝔽_2) | uniqueness needs Unram | none |
| 3.6(d), (d′) | ℚ(i): π = 1 + i at 2, π = 5 at 5; π = 2 at 2 | 2^(−1/2); 1/5; valuation 2 | as stated | none |
| 3.6(e), (e′) | x³ − x − 1 mod 23; ℚ(√−3); ℚ(i) | (x − 3)(x − 10)² = x³ − x − 24; 1 ≥ 0 + 1; equality (log 3)/2; log 2 > (log 2)/2 | (e) fails without Galois, as the Check says | none |
| 3.7, mesh and overlaps | p = 3, e = 2, D = 4; K = ℚ, j < j′ | μ = log 3/162 ≈ 0.006782; e_jμ = 0.013563, 0.122068, 1.098612, 3.295837; Ξ_(j′) ≡ u^(e_(j′))·(unit) mod Ξ_j; 3^(−1/3) ≈ 0.693361; 1/27 < 1/3 | c = e_max consistent with c_spec | none |
| 3.7 consequences | β prime; n prime to p; unramified | β ∤ p so not a unit; 1 = an + bp ∉ m_R; Σ_τ c·μ = 0 with μ > 0 | hold | none |
| `Prism`, `PrismAPI` against README 3.7 | every field of the structure | 30 conditions, each matched to its clause; `c_frob` uses `f * g = f ∘ g`, as the Conventions say | agree; same content as the library's structure | none |
| 4.9 Check, one node | K = ℚ | head(−map Ξ_j) = map(u)^(e_j)·head(map b), ghost_j of norm (e^(−p^j μ))^(e_j) = 1/p | 2.4(d) applies | none |
| 4.10, strictness for m ≥ 2 | x = π^n y, x^m ∈ π^(mn+1) | π ∣ y^m ⟹ π ∣ y^(p^(fk)) ≡ (φ_f ⊗ id)^k(y) ⟹ π ∣ y | holds at every p | none |
| 4.10, the two definitions at p = 2 | padding bands | 2a ≤ b contains 2a < b; strictness at m = 2 | (b) at 2 gives (a) | none |
| 4.10 Checks | ℚ; ℚ(i); 𝔽_2[ε]/(ε²) | π = 2; 2 = −i(1 + i)², 2 ∈ L_3 would make 2 a unit of Q, but head(1 − 2y) = 1 with ‖1‖ = 1 for A ≠ 0; ε ∈ L_1, ε² ∈ L_3, ε ∉ L_2 | as stated | none |

## Headline theorems and `Suggested.lean`

The README's headlines are compactness of realizable profiles (1.1), arenas from chip agreement (1.3), the world and tag rules with PrismAPI and WAPI (2.5, 3.8, 4.9) and layer structures (4.10). Statable at the pins with a few simple definitions: PrismAPI holds, which is stated (`prismAPI`). The others need scenes, cells, signal models, `W(A)` as a ring, worlds and the cost vocabulary of two roadmaps that are not in the libraries; the module docstring names each with what it lacks. No declaration is padding: every definition is used by `Prism` or `PrismAPI`. The elaborated types supplied for the 16 declarations were compared with README 3.7 and the Conventions (no section variable is used, so none is lost); I ran no Lean.

## Verified sound

- Declarations read: 16 of `Suggested.lean` and the one declaration of `additions/teichmuller-digits-ideal.lean`. Targets read: the 11 sections of the README and the 4 supplier units, every line.
- Locators verified: 15 of 15 printed locators of OAI26RHE (Definition 3.12 on p. 118; Definitions 3.64, 3.65 on p. 187; 3.4.10 on p. 188, 3.4.11 on p. 190, 3.4.12 on p. 191, "Outer limits" and 3.4.13 on p. 192, 3.4.14 on p. 194, Definition 3.76 on p. 195, 3.4.15 to 3.4.17 on pp. 196–198; Definition 3.108 on p. 233; Definition 3.117 on p. 246), with what the README says each states (for instance that the negative ghosts determine a Witt vector, 3.4.14, and that ξ generates ker θ without surjectivity, Definition 3.76(3)). In OAI26lib, 9 files opened at the commit named: Prism.lean (PrismRaw, WPrism, PrismAPI and the five consequences), Spindle/Prism.lean (prismAPI), Sharp/Layers.lean (Encoder.Layers, Encoder.Local), W/Layers.lean (layer, Uniform.level, Uniform.all_layer, Uniform.saturated, stable, quiet_pi, Uniform.decode, Uniform.silence, hush_shell, Uniform.pad, layers, encoderLocal; the lemmas are at every prime, the assembly at 2, as 4.10 says), Spectrum/Arena.lean (EnvelopeStable, Slabs, Arena, Arenas), Place/Frobenius.lean (Unram, IsFrobenius, frobeniusAt, diffLog), W/Rules.lean (World.worldRules, wapi_of_prism), Virtual/Names.lean (Row), Virtual/Pool.lean (Pool, pool, Pool.bill, Pool.price, Pool.info, Pool.base).
- Checks tested: 40 (the README's 30 and the units' 10), each recomputed; none false, none vacuous.
- Sibling citations checked: 18 rows above, plus 15 comparison-only citations. Pinned declarations located at the pins: 20 of Mathlib and 1 of Tau Ceti (`Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`, with its unramifiedness hypothesis).
- Supplier units: ids 0.8, P1.34, P1.35 and 3.10 are the next free ones in their layers on main; no record line, no gap wording, no source cited outside the READMEs' locators; none of the four statements is stated on main, at an open head or in the pinned libraries (searched by object: two-sided ghost sequences, Teichmüller digits and `([a], p^k)`, kernels of `θ_j`, `A_inf ⊗ O_K`).
- Ownership: no other roadmap on main or at an open head states Witt prisms, PrismAPI, arenas of costs or layer structures; no fully qualified Lean name is shared.
- Policy: no pull-request number, no `lemma`, no `set_option`, no sorry'd data, no machine path; the pull request changes only the package folder (README, Lean file, units, reports, manifest).
- Dependency check: `depcheck: 94 roadmaps, 418 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s)` (citations of MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula read at their open heads).
Filed text: 10 sections compared; departures: none

- On the filed text (its ten sections, with the scope, the conventions and the three filed additions), the rows worth a word: §4(e) is carried as the citation of PressureLawsAndTaggedPackets §1.4 with the shift identity kept; the filed needs "Part I §13 (its addition to IRC §1.1)" of §6 is carried as Mathlib `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` and Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (that roadmap has no §13; recorded as a doubt at the design); the filed additions stand at the ends of their layers, as the rules of additions require, not at §0.2, §P1.16, §P1.18 and §3.1; §10 is kept as 4.10(a) beside the added 4.10(b). Beyond the filed text: 1.3(a) and (c), 3.6(d′) and (e′), 4.10(b), the Checks; all recomputed above.

Source independence: 24 passages compared with 2 sources, none shared; largest share OAI26lib, 151 of 179 locators; contents compared with OAI26lib's folders and with sections 3.4.10–3.4.17 of OAI26RHE: independent (the order 1.1 → 1.2 → 1.3, 2.4 → 2.5, 3.6 → 3.7 → 3.8 → 4.9 is forced by the needs lines; no layer matches one folder or one section).

Research link: The sections restate the formal library behind §§3.4.10–3.4.17 of the OpenAI manuscript on zeros of elliptic L-functions (2026); 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of a tilt, as PerfectoidSpaces and PerfectoidQuotients state them. Rests on the README and on OAI26RHE 3.4.14, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library carries arenas, the world rules, PrismAPI and Local (files opened at commit 25d68c0). Field: number theory and nonarchimedean analysis. No cited author matches the pull request's author.

## Not verifiable

- The proofs behind the T2 routes (1.3(a), 2.4(a)–(d), 2.5, 3.8, 4.9(a)–(c), 4.10): I read the statements of the library's declarations, not their proofs, and built nothing. The mathematics of each statement was tested on the instances of the table.
- WBase.lean, W/Digit.lean and the files of the routes that I did not open (W/Adic, W/Depth, W/Xi, W/Tint, Spindle/Base to Different, the Virtual files other than Names and Pool): their declaration names are taken from the README.
- That the appended declaration of P1.34 elaborates at the end of PerfectoidSpaces' Lean file: read only (the file ends at the root after its last `end`, with no `open` in force; the name is new there).
- PressureLawsAndTaggedPackets at its open head still describes, among its consumers, a "Part II" proving the world rules and a "Part III" proving engines; that text is that roadmap's and nothing here depends on it.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` follows OAI26lib's Prism.lean and Place/Frobenius.lean field by field (the structures PrismRaw/WPrism, PrismAPI, Unram, frobeniusAt, diffLog, many field names kept); repository openai/math, lean/OAI/NumberTheory/RankCircuits, Apache-2.0 per the manifest.
- Scope: 4.10(b) (layer structures at every prime) and 2.11 (the comparison with Witt vectors of a tilt) are stated here and not declared in the library; the library has the lemmas of 4.10 at every prime and the assembly at 2 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0468b274e5fe0b8f312683b349fa3600fd0d1ad8", "job": "RT-PressureLawsAndTaggedPacketsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
