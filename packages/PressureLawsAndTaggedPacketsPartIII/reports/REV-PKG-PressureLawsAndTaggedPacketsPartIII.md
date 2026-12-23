<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44011#issuecomment-8000638048 -->
Review (claude) of bd88001

Verdict: needs_changes

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by the OpenAI mathematics collection) meets the test of published mathematics: both sources are OpenAI's unrefereed preprint and Lean library (openai/math), which carry arenas, the world rules, PrismAPI and Local. Field: number theory. No cited author matches the pull request's author. Lowest rung: Mathlib's ℂ_p, number fields and Witt vectors.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The `*Needs:*` lines of 1.2 and 1.3 and the Dependencies paragraph of Layer 1 cite PressureLawsAndTaggedPacketsPartII by bare numbers, which the repository's tools do not read as supplier citations.

   The project schedules work and builds the merge order from these lines. In `packages/PressureLawsAndTaggedPacketsPartIII/README.md` the `*Needs:*` line of 1.2 (line 127) reads `PressureLawsAndTaggedPacketsPartII 1.1; PressureLawsAndTaggedPacketsPartII 1.2; PressureLawsAndTaggedPacketsPartII 1.3`, that of 1.3 (line 174) `PressureLawsAndTaggedPacketsPartII 1.4; … 1.5; … 1.13; … 3.11`, and the Dependencies paragraph of Layer 1 (line 191) repeats both. This roadmap has sections 1.1, 1.2 and 1.3 of its own, which is the case in which a bare id after a roadmap's name is dropped or read as the roadmap's own. Every other supplier on the same lines carries its sign (`PressureLawsAndTaggedPackets §§1.1, 1.2 and 1.3`).

   How I know: I ran the section check on the README as it stands and on a copy in which only these ids were given a sign (`PressureLawsAndTaggedPacketsPartII §1.1`, …). The first run reads no citation of Part II on lines 127 and 174 and reports nothing; the second reads seven (§§1.1, 1.2, 1.3 at line 127; §§1.4, 1.5, 1.13, 3.11 at line 174). So as written the seven edges to Part II do not exist for the tools.

   The sections themselves are sound: I opened `packages/PressureLawsAndTaggedPacketsPartII/design/README.md` and each of 1.1 (sites, Step, Mix), 1.2 (configurations, validity, holding, record, sensor, mask, pull, prod, shift, Mix, rangeLog), 1.3 (costs with `C_fin((p, v))`), 1.4 (means), 1.5 (engines, chip agreement, with the quantifiers the pool of 1.3 uses), 1.13 (modular prices) and 3.11(c) exists and states what is used. The smallest change is the citation with its sign: `PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3` on line 127, `PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11` on line 174, and the same two lists on line 191. One consequence should be said plainly: with the sign, the section check reads the seven citations and at present cannot resolve them, because Part II is an accepted design on the board and neither on main nor in an open pull request of the roadmap repository. That is the supplier's true state (it stands directly before this roadmap in the merge order), and it should be visible to the tools, not hidden from them.

**Summary.** The package needs one change before it is accepted: the `*Needs:*` lines of 1.2 and 1.3 cite PressureLawsAndTaggedPacketsPartII by bare numbers, a form the repository's tools do not read as supplier citations, so seven supplier edges are invisible to them (R01, P2). Everything else I could check holds: `Suggested.lean` elaborates with `sorry` as its only warning, the statements agree with the filed text and with the formal library at the declarations I opened, every Check I recomputed is true, and the four supplier additions are correct as mathematics. There are two small corrections and two format notes, none blocking.

## C01 — The `*Needs:*` line of 2.11 cites the whole of PerfectoidQuotients Layer 0 where one section is used.

Line 269 reads `PerfectoidQuotients Layer 0`, while the route (line 264), the Dependencies paragraph of Layer 2 (line 286) and the supplier contracts (line 602) all name the section used, PerfectoidQuotients §0.8, the unit this package adds. An implementer of 2.11 is otherwise scheduled behind sections 0.0 to 0.7 of that layer, none of which the route uses (§0.2 is needed by §0.8, not by 2.11). Write `PerfectoidQuotients §0.8`.

## C02 — The second Check of 2.4 says a convention with `ghost_0(ϖ) = 1` "would make ξ = p − 1", which holds only for ϖ = 1.

A Teichmüller ϖ with `ghost_0(ϖ) = 1` may have a `p`-th root of unity ζ ≠ 1 as `ghost_(−1)(ϖ)`, and then `ghost_(−1)(ξ) = p − ζ ≠ p − 1`. The point of the Check survives for every such ϖ: `|ghost_0(ξ)| = |p − 1| = 1`, so ξ is a unit of A_inf by the last clause of (d) and divides 1, whose `ghost_0` is not 0. Would "would make `ghost_0(ξ) = p − 1`, so ξ a unit of A_inf" serve?

## N01 — IdelicReciprocityCountsAndCyclotomicClassGroups is a nested roadmap (`TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups`); the supplier heading "From TauCetiRoadmap.IdelicReciprocityCountsAndCyclotomicClassGroups" and the Summary name it without its parent, where the filed text writes ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups.

## N02 — In `Suggested.lean`, `IsFrobeniusAt` and `frobeniusAt` take any field `K` (`[Field K]` only), while the Conventions define a Frobenius at `v` for a number field; no statement changes, since `Prism` and `PrismAPI` carry `[NumberField K]`.

## Questions for the author

- PressureLawsAndTaggedPackets, at the head of its open pull request, says in its Scope and ownership that the formal library "gives no instance" of the world rules, and in its Downstream consumers that a planned Part II would prove the world rules and the tag rule and a planned Part III engines, the coarse input and the packet estimates. I read `World.worldRules (S) (p) : Rules S p` and `wapi_of_prism [PrismAPI] : WAPI` in the library's W/Rules.lean, and this package (Part III of twelve, as the filed text of board issue 40895 lays the family out) proves exactly those. Nothing in this package is wrong on that account, and no object has two owners (the Part II on the board states costs, not world rules); is Part I's paragraph to be revised in its own pull request?
- R01: is there a reason, other than the section check not resolving a supplier that is still a design on the board, for the bare form of the Part II citations?

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) characterisation of n | l improper; l proper; principal ultrafilter at i₀ | improper: condition reads n(w) ≤ c ⟺ c ≥ 0, so n = 0 (zero algebra, ‖1‖ = 0 ≤ 1); proper: n = limsup, and n ≤ c forces c ≥ 0 since N_i ≥ 0; principal: n(w) ≤ c ⟺ c ≥ N_(i₀)(w) | true | none |
| 1.1 Check, limsup not liminf | profiles 1, 0, 1, 0, … at the word 1 | cofinite filter: limsup 1, liminf 0; ultrafilter containing the odd numbers: 0 | true | none |
| 1.1 Check, archimedean fields | L = ℝ, a ≠ 0 | ‖2a‖ = 2‖a‖ and ‖a + a‖ ≤ ‖a‖ give ‖a‖ ≤ 0 | true | none |
| 1.1(b), (c) | l = {I}; I empty; α a point | n = sup_i N_i (0 for I empty); set inside ∏_w [0, b(w)], closed by (a) along an ultrafilter | true; agrees with the library's realize_filter, realize_sup, compact | none |
| Conventions, tents | band (1, 2), centre 0, size 1, h = 0 | tent = min(r − 1, 2 − r): 0, 1/2, 0 at r = 1, 3/2, 2; −1/2 at 1/2 and 5/2; lo = 1, hi = 2; tent ≥ 0 ⟺ lo ≤ r ≤ hi | true | none |
| 1.2 Check, add_shift_sensor | δ = 1/2 | plus = 3/2, minus = −1/2, lo = 2/3, hi = 4, (1/2)·log 6 = 0.895880; reversed sign gives −r − 2 < 0 | true | none |
| 1.2 Check, slab test | slab (1, 2) | mass 1 − 1/2 = 1/2; moment log 2 = 0.693147 | true | none |
| 1.2(b) arena clauses | all 21 against the library's structure Arena | same hypotheses clause by clause (move with two validities; copy with s nonempty, s ⊆ r; copy_bit with ∃ T before ∀ α; stable as "eventually in the neighbourhood filter") | agrees | none |
| 1.3 N_P exists | zero family; supremum | zero family satisfies transport (0 ≤ 0), wall, test, sensor (0 ≤ e^(−β)); sup preserves each: sup N(y) ≤ e^d·sup N(x) | true | none |
| 1.3 Check, trivial engines | pair law of Part II §1.3 | C_v(record(core 0, id) + record(core 1, id)) = 1·log 2 with Step(core 0, core 1, 1) | true | none |
| Conventions, D | integer 2; ϖ; constant 1/p | D(2) = (2 − 2^p)/p: −1 at p = 2, −2 at p = 3; D(ϖ) = 0; ‖1/p‖ = p > 1 | true | none |
| 2.4(c) | h ≤ 0; h > 0; k = 0; t a unit | for p^j h ≤ log p the bound e^(−p^j h) ≥ 1/p, so the bound on ghost_j(y) and on ghost_j(head y) = ghost_0(head y)^(p^j) agree; h ≤ 0 holds always; h = 0 gives the unit ideal | true | none |
| 2.4(d) | ξ at j = 0, 1; 1 + ϖ; ϖ | ghost_0(ξ) = 0, ghost_1(ξ) = p − p^p of norm 1/p; \|1 + p\| = 1, \|1 + p^p\| = 1; \|ghost_0 ϖ\| = 1/p, \|ghost_(−1) ϖ\| = p^(−1/p) | true | C02 on the wording of the Check |
| 2.5 Checks | rule (iii); shell at p = 2, a = 1 | c ≤ 0 gives e^(−p^j c) ≥ 1; shell {1 < q₁ < 2}, mass 1/2, moment log 2 | true; agrees with PressureLawsAndTaggedPackets §2.1 | none |
| 2.11 | A = 0; φ ↦ φ_1; D | A = 0: both rings 0, R = 0 excluded; θ_j(φx) = θ_(j+1)(x), ghost_0 of image of [p♭^p] is p^p; (θ_j x − θ_(j−1)(x)^p)/p = θ_j(φ^(−1)δx) | true | C01 |
| addition PerfectoidQuotients §0.8 | R = ℤ_2, step sequence 1 then 3 | Δ = 0, (3 − 1)/2 = 1, (3 − 9)/2 = −3; next iterate (1 − 0)/2 = 1/2 ∉ ℤ_2; Δ(pz) = z − p^(p−1)s(z)^p; Δ(ab) = bΔa + s(a)^pΔb | true; route complete | none |
| addition PerfectoidSpaces §P1.34 | k = 0; a = 0; a a unit; x = p[t^(1/p)], a = t, k = 2 | unit ideal; p^k W(P); unit ideal; coordinates (0, t, 0, …), digits (0, t^(1/p), 0, …), t^(1/p) ∉ tP | true; the Lean statement elaborates | none |
| addition PerfectoidSpaces §P1.35 | t = ξ, pξ, [p♭]ξ; i = 1, j = 0; R = O_C⟨T⟩ | \|θ([t_0])\| = \|p\|, 0, \|p\|²; \|θ_i(ξ_j)\| = p^(−min(1, p^(i−j))) ≠ 0; ξ − ξ_1 = [p♭]^(1/p)·unit, quotient O_C♭/(p♭)^(1/p); T has no p-th root mod p | true | none |
| addition RelativeFarguesFontaine §3.10 | K = ℚ; ℚ(i) at 2 and 5 | one factor, kernel (ξ_j); π = 1 + i, π² − 2π + 2 = 0, one factor, two κ; 5 split, two factors; Σ e_𝔭 f_𝔭 = 2 in each | true | none |
| 3.6(e), (e′) | x³ − x − 1 at 23; ℚ(√−3) at 3; ℚ(i) at 2 | (x − 3)(x − 10)² = x³ − x − 24 ≡ x³ − x − 1; v_23 = 1 ≥ 0 + 1; (log 23)/3 = 1.045165 < 1.567747; (log 3)/2 = 0.549306; log 2 = 0.693147 | true; the Galois hypothesis of (e) is needed | none |
| 3.6(a), (d) | ℚ(i) at 2 and 5 | both automorphisms are Frobenius at 2 (residue field 𝔽_2); \|1 + i\| = 2^(−1/2); π = 5 at 5; π = 2 has valuation 2 | true | none |
| 3.7 mesh | p = 3, e = 2, D = 4 | μ = 0.006782; e_j·μ = 3^(−j)·log 3: 0.013563, 0.122068, 1.098612, 3.295837 at j = 4, 2, 0, −1; e_(j−1) = 3e_j | true | none |
| 3.7 overlaps | e_0 = 162, e_1 = 54 | \|ζ_0(u)\|^54 = 3^(−1/3) = 0.693361 > 1/3; \|ζ_1(u)\|^162 = 1/27 < 1/3 and \|ζ_1(u)\|^54 = 1/3; e_min would need 3^(−1/3) = 1/3 | true: e_(max(j, j′)) | none |
| 3.7 definition and consequences | K = ℚ; unramified p | c(j, j) = 0 from the sum; diffLog = 0 and μ > 0 force c((j, σ), (j, τ)) = 0; one term e_(j′) | agrees with the library's WPrism field by field | none |
| 3.8 `prismAPI` (headline, in Lean) | local fractions at x = 0, x = 1/3 at p = 2; one-tactic probe | a = 1, b = 0; a = 3, b = 1, \|3\|_2 = 1; `rfl`, `simp [PrismAPI]`, `infer_instance`, `trivial`, `decide` all fail | not padding; not vacuous | none |
| 4.9(a) Check | K = ℚ | β(j) = Ξ_j, \|ghost_j(head(−map Ξ_j))\| = e^(−p^j μ e_j) = 1/p | true | none |
| 4.10 definition, (a), (b) | ℚ at 2; ℚ(i) at 2; 𝔽_2[ε]/(ε²); band with p·a_b ≤ b_b | π = 2, r = 1; 2 = −i(1 + i)² ∈ L_2, ∉ L_3 since head(1 − 2y) = 1; ε² = 0, ε ∉ L_2; the clause at p asks the conclusion for more bands than the clause at 2 (≤ against <), so (b) at 2 gives (a) | true; agrees with the library's Layers, Local, hush_shell, Uniform.pad | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes, open pull request | yes | scenes, cells; signal models with the seven laws |
| 1.1 | MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2, 4.3 | yes, open pull request | yes | norm formula and completeness along every filter; §4.2 is for proper filters, and the route treats the improper one apart |
| 1.2 | PressureLawsAndTaggedPackets §§1.1, 1.2, 1.3 | yes | yes | slabs; mass 1/a − 1/b, moment log(b/a) |
| 1.2 | PressureLawsAndTaggedPacketsPartII 1.1, 1.2, 1.3 | yes, accepted design on the board | yes | form of the citation: R01 |
| 1.2 | ArithmeticTensorProductFormula §1.1 | yes, open pull request | yes | w(S) = √(2π)∫max⟨g, x⟩dγ, w(∅) = 0 |
| 1.3 | PressureLawsAndTaggedPacketsPartII 1.4, 1.5, 1.13, 3.11 | yes, accepted design on the board | yes | form of the citation: R01 |
| 2.4 | PressureLawsAndTaggedPackets §§1.3, 1.4 | yes | yes | W(A), D, Deep_k, lifted projections |
| 2.5 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | rules (i)–(ix) as recalled |
| 2.11 | PressureLawsAndTaggedPackets §1.4 | yes | yes | says it makes no comparison with a tilt |
| 2.11 | PerfectoidQuotients Layer 0 (§0.8, added by this package) | layer on main; unit in `additions/` | yes | C01 |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2, 8.1 | yes, on main under ShortGRH | yes | §1.2(e) for any ultrametric normed ℚ_p-algebra field; §8.1(c) infinitely many places of prime norm |
| 3.7 | PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf = W(ℂ_p) |
| 4.9, 4.10 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | branch(v, j), signal, Tag, Quiet, the tag rule for Galois K |
| addition §0.8 | PerfectoidQuotients §0.2 | yes, on main | yes | θ_r, the sharp congruence |
| addition §P1.34 | PerfectoidSpaces P1.16 | yes, on main | yes | *witt-vectors-of-perfect-plus-ring* |
| addition §P1.35 | PerfectoidSpaces P1.8, P1.16, P1.17, P1.18 | yes, on main | yes | *fontaine-theta-and-primitive-kernel*, *distinguished-element-criterion* |
| addition §3.10 | RelativeFarguesFontaine §3.1; VectorBundlesAndIsocrystals Layer 0, "Ramified coefficient rings and coefficient changes"; PerfectoidSpaces P1.18, P1.35 | yes, on main; P1.35 in `additions/` | yes | φ_p is in the supplier's Conventions |

The comparison citations of 2.11, 3.6 and 3.8, which no route uses, also resolve on main: PerfectoidSpaces P1.7, P1.16, P1.18, P1.33; PerfectoidQuotients §0.2; PrismaticCohomology §0.65; AInfCohomology AI.0.1, AI.0.2; RelativeFarguesFontaine §3.1; PrismaticCohomologyPartIII §7.12; ArithmeticGaloisRepresentations §2.1; AdelicAlgebraicGroups §4.1; IrreducibilityCriteriaAndPrimeDivisors §6.2; RamificationOfCompleteDiscretelyValuedFields §3a.1.

## Verified sound

- **Principles.** No route-specific shortcut (4.10 is stated at every prime beside the filed statement at 2; 3.6 has (d′) and (e′) for every number field), no re-planned roadmap, no upward supply, no algorithm, no sorry'd data, no `set_option`, no machine path, no process residue in the README or the Lean file.
- **Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartIII/Suggested.lean`: one warning, `declaration uses sorry` at `prismAPI`; nothing else. The 16 other declarations are definitions and structures with real bodies. The declaration of `additions/teichmuller-digits-ideal.lean` elaborates against `Mathlib.RingTheory.Perfectoid.FontaineTheta`, which the supplier's file imports (the supplier's own file imports another roadmap's file whose object file is not built here, so I could not elaborate it appended in place).
- **Dependency check.** Output: `depcheck: 96 roadmaps, 426 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Section check.** Output: citations of the roadmaps not on main were read against the heads of the open pull requests that add MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula; `sections: 0 finding(s)`. See R01 for what this run does not read.
- **Sources, the sample (all eleven targets).** OAI26RHE: all 15 printed locators are at the pages given (Definition 3.12 p. 118, line 5975; Definitions 3.64 and 3.65 p. 187, lines 9594 and 9602; 3.4.10 to 3.4.17 pp. 188, 190, 191, 192, 194, 196, 197, 198; "Outer limits" p. 192, line 9852; Definition 3.76 p. 195, line 9985; Definition 3.108 p. 233, line 11919; Definition 3.117 p. 246, line 12577), and the printed page numbers equal the page positions (running head of p. 118). OAI26lib: I opened 29 of the files named and searched each for the declarations the README names for it (about 140 names, all found), among them Virtual/Profiles.lean (realize_filter, realize_sup, realize_lift, compact), Spectrum/Model.lean, Spectrum/Test.lean, Spectrum/Arena.lean, Virtual/Pool.lean, Virtual/Logic.lean, Virtual/Arena.lean (Pool.arena, arena), Virtual/Names.lean (Row = ℕ ⊕ (ℕ ⊕ L ⊕ sequences of splits)), W/Adic.lean, W/Depth.lean, W/Xi.lean, WAction.lean, W/Rules.lean (worldRules, wapi_of_prism), Place/{Frobenius, Inertia, Split, Weak, Uniformizer}.lean, Prism.lean, Spindle/Prism.lean (prismAPI), Spindle/Loom.lean, W/Branch.lean, W/Tag.lean, W/Tint.lean, W/Layers.lean (encoderLocal; hush_shell and Uniform.pad at every p with `p·a ≤ b`), Sharp/Layers.lean. The statuses "proved in the collection's Lean development" are borne out at realize_filter, compact, arena, worldRules, prismAPI, wapi_of_prism and encoderLocal, each a declaration with a closed term.
- **Library names at the pins.** All exist: `IsArithFrobAt.exists_of_isInvariant` and `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` (Mathlib/RingTheory/Frobenius.lean), `NumberField.not_dvd_discr_iff_isUnramifiedIn` and `NumberField.absNorm_differentIdeal` (Mathlib/NumberTheory/NumberField/Discriminant/Different.lean), `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`, `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn` (Mathlib/NumberTheory/RamificationInertia/Galois.lean), `IsDedekindDomain.exists_forall_sub_mem_ideal` (Mathlib/RingTheory/DedekindDomain/Ideal/Lemmas.lean), `pow_sub_one_dvd_differentIdeal` (Mathlib/RingTheory/DedekindDomain/Different.lean), `isCompact_univ_pi`, `isCompact_iff_ultrafilter_le_nhds`, `PreTilt`, `WittVector.fontaineTheta`, `WittVector.fontaineTheta_teichmuller`, `WittVector.frobeniusEquiv`, `WittVector.isAdicCompleteIdealSpanP`, `WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff`, `PadicComplex`, `IsPowMul`; Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (TauCeti/NumberTheory/NumberField/Frobenius/DecompositionGroup.lean), with the hypotheses the supplier contract gives.
- **Names of this roadmap.** The 16 backticked names the README attributes to this roadmap (`IsFrobeniusAt`, `frobeniusAt`, `Unram`, `diffLog`, `ghostD`, `IsAinf`, `Shift`, `Node`, `PrismData` with `ζ`, `eval`, `U`, `q`, `Prism`, `PrismAPI`, `prismAPI`) are all declared, with the README's generality (K a type in the lowest universe, K Galois in *fine* only).
- **Headline theorems.** From the Summary: compactness of realizable profiles (1.1), arenas from chip agreement (1.3), the world and tag rules with PrismAPI and WAPI (2.5, 3.8, 4.9), layer structures (4.10). Statable at the pins: PrismAPI, stated as `prismAPI`. The others need scenes, signal models, W(A) as a ring, worlds, and the configurations and costs of Part II, which neither pinned library has; the module docstring names each with what it lacks. No padding: the one sorried theorem resists the one-tactic probe.
- **Supplier additions.** Four units, each at the end of its layer with the next free id (PerfectoidQuotients 0.7 → 0.8; PerfectoidSpaces P1.33 → P1.34, P1.35; RelativeFarguesFontaine 3.9 → 3.10), in the form of the layer's last unit, with a needs line, no source line, no record line, no gap; `additions.json` names the layers as the suppliers write them. Each is stated at the supplier's generality, follows from the sections it cites by the route written, and is stated in neither Mathlib, Tau Ceti nor the supplier (PerfectoidQuotients §0.2 has θ_r but no description of the image of the ghosts; PerfectoidSpaces P1.18 has ker θ for perfectoid Tate pairs only).
- **Duplication and ownership.** No open roadmap or roadmap on main states PrismAPI, arenas, realizable functions or layer structures of this kind (searched by object in the open pull requests and on main). The roadmaps named as consumers or in the boundaries exist on main, in open pull requests or as packages on the board.
- `Overlap check: read PressureLawsAndTaggedPackets, MetricUltraproductsOfNormedRings, ArithmeticTensorProductFormula, PerfectoidQuotients; signal models over ℂ_p, W(A), worlds, WAPI as a statement: PressureLawsAndTaggedPackets (this roadmap extends signal models to every normed field and says so); reduced products and profiles of structures: MetricUltraproductsOfNormedRings (1.1 applies them to a class that is not one of its structures, and says why); nothing else shared.`
- Downstream use: an arena for C at v from chip agreement (1.3(b)), 6 clauses: scene → PressureLawsAndTaggedPackets §1.1; v : K → ℂ_p → Mathlib `PadicComplex`; costs → Part II §1.3; chip agreement → Part II §1.5 with §1.4; arena → 1.2(b), with tests 1.2(a), realizability 1.1, mass and moment PressureLawsAndTaggedPackets §1.2, width ArithmeticTensorProductFormula §1.1; proof → 1.3(a).
- Downstream use: WAPI holds (4.9(d)), 4 clauses: world rules and tag rule as statements → PressureLawsAndTaggedPackets §2.1; worlds, Hit, Tag, Carries → its §1.5; the world rules → 2.5; the tag rule → 4.9(b) with 3.8.
- Downstream use: PrismAPI (3.8), 5 clauses: Galois number field and v → Mathlib `IsGalois`, `NumberField`, `PadicComplex`; prism at (v, J) → 3.7, `Prism`; A_inf → PressureLawsAndTaggedPackets §1.4, `IsAinf`; Unram, diffLog, Frob_v → Conventions, `Unram`, `diffLog`, `frobeniusAt`; local fractions → 3.7. In Lean the statement elaborates as written; the product over σ finds its `Fintype` instance, and no hypothesis beyond the README's was needed.
- Downstream use: Local (4.10(a)), 5 clauses: forward world at 2 on a finite set → PressureLawsAndTaggedPackets §1.5; W(A) ⊗ O_K, signal, lifted projections → its §1.4 and 2.4(e); Quiet and Tag → its §1.5; layer structure → 4.10; π and r = e_2 → 3.6(d).
- Filed text: 10 sections compared (board issue 40895, §§1–10, with the additions of its §4); departures: none. §§1–3, 5, 7–10 are carried as filed with their statuses; §4's comparison is moved to 2.11 and its additions are the four units; §6's uniqueness and order of Frobenius are carried as citations of Mathlib and Tau Ceti, which state them; 1.3(a), 1.3(c), 3.6(d′), 3.6(e′) and 4.10(b) are added beside the filed statements.
- `Source independence: 14 passages compared with 2 sources (8 of OAI26RHE at its locators, 6 structures and docstrings of OAI26lib), none shared beyond five consecutive words; largest share OAI26lib, 149 of 171 locators; contents compared with OAI26lib's folders and with OAI26RHE 3.4.10–3.4.17: independent (W/ is split between Layers 2 and 4, Place, Prism and Spindle form Layer 3, and 3.4.16 serves both 3.8 and 4.9).`
- `Research link: the arenas, world rules, Witt prisms and layer structures are inputs of the packet estimates in OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ and its formal library (README Summary; OAI26RHE 3.4.10–3.4.17); 2.11 ties W(A) to Fontaine's A_inf as in the tree's perfectoid roadmaps.`

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by the OpenAI mathematics collection) meets the test of published mathematics: both sources are OpenAI's unrefereed preprint and Lean library (openai/math), which carry arenas, the world rules, PrismAPI and Local. Field: number theory. No cited author matches the pull request's author. Lowest rung: Mathlib's ℂ_p, number fields and Witt vectors.

## Not verifiable

- OAI26lib W/Digit.lean: the sources service refuses the file ("not a document"), as the manifest's note records; the locators of rule (vi) in 2.5 were not checked.
- OAI26lib Virtual/{Mix, Charge, Probe, Dominated, Sensor}.lean and W/{Transport, Slope}.lean, named in the routes of 1.3 and 2.5 by file: not opened. Virtual/Bit.lean (copy_bit), Virtual/Prices.lean and Virtual/InstallSensor.lean were fetched and exist.
- The T2 routes of 1.3(a), 2.4, 2.5, 3.8, 4.9 and 4.10 were checked for the existence of the library's steps and for the statements they end in, not step by step.
- The supplier's `Suggested.lean` with the new declaration appended in place (see Elaboration above).
- Automatic checks set aside as false positives: the signature listing's entry "there," is the word after "theorem" in the module docstring, not a declaration; the two unresolved citations of PerfectoidSpaces §P1.34 and §P1.35 are the units this package adds.

## Source issues

- none

## For the human reviewers

- Reuse: the definitions `Unram`, `diffLog`, `frobeniusAt` and the fields of `Prism` in `Suggested.lean` agree in name and statement with openai/math, lean/OAI/NumberTheory/RankCircuits/Place/Frobenius.lean and Prism.lean (Apache-2.0, copyright line not filled in).
- 4.10(b) (Local at every prime) and 2.11 (the comparison with Witt vectors of a tilt) are written in this roadmap; the formal library has Local at 2 only, with its lemmas at every prime, and no comparison.
- Both sources are machine-written and unrefereed; the README says so in its Conventions and References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bd88001cd1693109e8f5cbb3a1a41ea49dde992a", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
