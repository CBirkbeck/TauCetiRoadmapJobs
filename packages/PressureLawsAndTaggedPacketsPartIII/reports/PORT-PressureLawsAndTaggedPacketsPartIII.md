# PORT-PressureLawsAndTaggedPacketsPartIII

- **Branch:** `roadmap/pressure-laws-and-tagged-packets-part-iii`
- **Head commit:** `ceecbcd15ebd53adb5105df4ba36484cf38732c7` (`ceecbcd`), "PressureLawsAndTaggedPacketsPartIII: roadmap (README, Suggested.lean, metadata)", on top of `efb1adf` (the worker's supplier-additions commit). The port's commit touches only `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/{README.md,Suggested.lean,metadata.toml}`.
- **Build:** `lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII.Suggested` ends with `Build completed successfully (5508 jobs).` There is **1 warning**, the only one: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/Suggested.lean:230:8: declaration uses `sorry`` (at `prismAPI`).
- **Gate:** `gate PressureLawsAndTaggedPacketsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

Dependency check (on the committed README):

```
depcheck: 103 roadmaps, 458 edges, 0 problem(s)
```

The output has no UPWARD, CYCLE or `moved:` line.

Section check (on the committed README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves three results that the formal assemblies of OpenAI's 2026 mathematics collection reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It reaches them through two routes. It proves the interfaces that PressureLawsAndTaggedPackets states. The later parts of that family, PressureLawsAndTaggedPacketsPartIV to PressureLawsAndTaggedPacketsPartXII, build the packet estimates on the arenas, prisms and layer structures constructed here. PressureLawsAndTaggedPacketsPartIII builds four things:
- signal models over every normed field, together with compactness and limsups along filters of their norm profiles, as an application of MetricUltraproductsOfNormedRings;
- arenas at a finite place, built from chip agreement of the costs of PressureLawsAndTaggedPacketsPartII, so that every scene with modular prices carries costs with an arena at every finite place;
- on the ring of two-sided ghost sequences W(A): its adic structure, the world rules, Witt prisms with branch elements and overlap numbers, the statement PrismAPI that fine Witt prisms exist at every embedding of a Galois number field into ℂ_p, and hence the tag rule and WAPI;
- layer structures on W(A) ⊗ O_K for forward worlds at every prime, which give the statement Local at 2.

It also identifies W(A) with the Witt vectors of the tilt of the unit ball of A. That comparison goes through four general sections added at the ends of layers of PerfectoidQuotients (§0.8, the ghost map of Witt vectors of a tilt), PerfectoidSpaces (§P1.34, Teichmüller digits and the ideals ([a], p^k); §P1.35, kernels of Frobenius twists of θ beyond perfectoid rings) and RelativeFarguesFontaine (§3.10, branch kernels of A_inf ⊗ O_K). `Suggested.lean` states PrismAPI on Mathlib's ℂ_p and number fields. Its module docstring names the other headline theorems and the carriers they lack at the pins (scenes, signal models, W(A) as a ring, worlds, and Part II's costs).

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets (sections §§1.1–1.5 and 2.1)
- PressureLawsAndTaggedPacketsPartII (sections §§1.1–1.5, 1.13 and 3.11)
- MetricUltraproductsOfNormedRings (sections §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2 and 4.3)
- ArithmeticTensorProductFormula (section §1.1)

All four are earlier than this roadmap in the merge order. No citation depends on an open *revision* of a roadmap on main. The overlap report lists no open pull request that changes this roadmap, drops an id it cites, or adds an id to the same supplier.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already meets the rule. It states the one headline theorem statable at the pins (`prismAPI : PrismAPI`), with only the definitions that statement needs. Those are `IsFrobeniusAt`, `frobeniusAt`, `Unram`, `diffLog`, `ghostD`, `IsAinf`, `Shift`, `Node`, `PrismData` with `ζ`, `eval`, `U` and `q`, `Prism` and `PrismAPI`. The file has no sorry'd data, no padding and no `set_option`. Its module docstring names the headlines that cannot be stated at the pins (1.1, 1.3(b)–(c), 2.5, 4.9(b)–(d), 4.10) and the carriers each one lacks. The file is byte-for-byte the package's. Its imports are five individual Mathlib modules, and every one exists at the pin (the build resolves them).

**Signature check.** I appended `#check @name` for all 17 declarations, plus four fields of `Prism`, to the file and elaborated it once with the build command above. I then restored the file and confirmed with `cmp` that it was byte-identical. The elaborated types:
- `IsFrobeniusAt` and `frobeniusAt`: `{K : Type u_1} [Field K]`, with `Gal(K/ℚ)` as the type of σ.
- `Unram` and `diffLog`: `(K : Type u_1) [Field K] [NumberField K]`.
- `Node`: `(K : Type) → [Field K] → ℤ → Type`.
- `PrismData` and `Prism`: `{K : Type} [Field K] [NumberField K] (v : K →+* ℂ_[p]) (J : ℤ) : Type 1`.
- `ζ`, `eval`, `U` and `q`: carry every binder of `PrismData`.
- `PrismAPI : Prop`; `prismAPI : PrismAPI`.

The checked fields read as the README states them:
- `c_frob`: `Unram p K → 0 < c i k → ↑k.1 = ↑i.1 + ↑m → k.2 = frobeniusAt p v ^ m * i.2`.
- `c_sum`: `(∑ τ, ↑(c (j, σ) (j, τ))) * μ = ↑p ^ (-↑j) * diffLog p K`.
- `lifts` and `invertible_mod_β`: as in 3.7.

Each type agrees with its README statement, including the README's notes on generality (Conventions; the opening of 3.7). No binder is lost, because the file has no section `variable`. Nothing changed.

I also compared the file with the development it restates. At OAI26lib commit 25d68c0, `Prism.lean` defines `class PrismAPI` with fields `fine` (Galois K, `FinEmb K p`, J, ε > 0, a `WPrism` with μ < ε) and `local_frac`. `WPrism` has the same 29 conditions as `Prism`, field for field, including `c_eq`, `c_sum`, `c_sum_ne`, `c_residue`, `c_norm` and `c_frob` with the same types. `Spindle/Prism.lean` proves `theorem prismAPI : PrismAPI` by a term with no `sorry` in that file.

## Changes made in the port, with reasons

1. **2.11 `*Needs:*`** (small correction C01 of the accepted review). "PerfectoidQuotients Layer 0 (its section on the ghost map of Witt vectors of a tilt)" now reads "PerfectoidQuotients §0.8". The unit is applied in this worktree as `### 0.8 The ghost map of Witt vectors of a tilt`, so the id now resolves, and the section check reports 0 findings.
2. **2.11, comparison paragraph** (small correction C02 of the accepted review). The sentence on RelativeFarguesFontaine §3.10 now continues: "each of which, on the one factor on which it does not vanish, is the map θ_E of RelativeFarguesFontaine §3.1 on the ramified Witt vectors of VectorBundlesAndIsocrystals Layer 0, preceded by φ^j ⊗ id". This makes true the contract lines and the Scope sentence that say RelativeFarguesFontaine §3.1 and VectorBundlesAndIsocrystals Layer 0 are "compared in 2.11". Checked against the text of §3.10 in this worktree ("On that factor `ev_(j,κ)` is the map `θ_E` of §3.1 … preceded by the isomorphism `φ_p^j⊗id`"). The README's φ in 2.11 is the Witt Frobenius, so φ^j is §3.10's φ_p^j.
3. **Summary, first headline** (a reviewer's correction). "along every filter a family of realizable functions has a realizable limsup" now reads "along every proper filter on its index set, the limsup of a family of realizable functions is realizable". For the improper filter, 1.1(a) gives n = 0, not a limsup. The new wording is the API bullet of 1.1 ("if l is proper, n(w) = limsup_l N_i(w)").
4. **Summary, guide to the layers:** shortened (same content, one clause per layer). The overview now runs to about 640 words. That is above the guideline of about 500 for a long roadmap. I kept the four headline theorems with their full hypotheses rather than cut them further.
5. **3.6(b): the pinned Tau Ceti form of the degree-one primes** (supplier replacement; details below).

The overlap report and the open-pull-request list showed nothing else to change. The four supplier units were already applied by the worker under the ids the package gave (PerfectoidQuotients 0.8, PerfectoidSpaces P1.34 and P1.35, RelativeFarguesFontaine 3.10), so no citation had to follow a new id.

## Supplier replacements and duplication removals

- **Replacement.** 3.6(b)'s route needs infinitely many places of K of prime norm. The package cited IdelicReciprocityCountsAndCyclotomicClassGroups §8.1(c) for it, which is a roadmap target on main. The pinned Tau Ceti proves a stronger fact:
  - `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one` (TauCeti/NumberTheory/Chebotarev/Density/ResidueDegree.lean): for L/K Galois, every conjugacy class of Gal(L/K) is the Frobenius class of infinitely many primes of 𝓞 K of residue degree one over ℚ.
  - With L = K, `frobeniusPrimeSet K K C` is every prime of 𝓞 K (all are unramified in the trivial extension and C is the one class), so the theorem gives infinitely many primes of 𝓞 K of prime norm.

  What changed:
  - 3.6's `*Needs:*` line and the Layer 3 Dependencies cite the Tau Ceti declaration in place of IdelicReciprocityCountsAndCyclotomicClassGroups §8.1.
  - The route still names §8.1(c), which states the same fact (the filed citation, carried in the route).
  - The declaration is listed under `### From Tau Ceti` and in Scope ("Already in the library").
  - The contract line for §8.1(c) says it is compared in 3.6(b).

  3.6 still needs IdelicReciprocityCountsAndCyclotomicClassGroups §1.2.
- **Duplication removals: none.** The sweep was by object, on main and at the open heads, with `roadmaps grep`:
  - Realizable functions or profiles, `PrismAPI`, Witt prisms with overlap numbers, layer structures in this sense, and arenas of costs: no other roadmap states them. The "arena" hits are ordinary prose in CharacterTheory, ClassicalGroups and ModularInduction. "Layer structure" appears in ProfiniteCohomology about inverse limits. "Overlap number" appears in FunctionSpacesOnDomainsAndBoundaries for covering multiplicity. "Witt prism" appears in PrismaticCohomology for the prism (W(k), (p)).
  - WAPI: PressureLawsAndTaggedPackets states it (§2.1), and this roadmap proves it. PressureLawsAndTaggedPacketsPartXI and PartXII consume it as a hypothesis.
  - Two-sided ghost sequences: PressureLawsAndTaggedPackets §1.4 owns W(A). This roadmap proves its adic structure and its comparison with W(R♭).
  - Ghost-map image criteria: QWittVectors (Dwork's criterion), RelativeFarguesFontaine (ramified Dwork criterion) and KTheoryFiniteLocalFields describe the image of the ghost map of W(B) in B^ℕ for a ring B with a Frobenius lift. PerfectoidQuotients §0.8 describes the two-sided ghost map of W(R♭) into R^ℤ, a different statement.
  - 3.6(e′): `pow_sub_one_dvd_differentIdeal` is used in EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §12.1, SmallRamificationAndAbelianVarietyBaseCases §1.1 and the Completed NumberFieldArithmetic inventory. None of them states v_p(disc K) ≥ Σ_𝔭 f(𝔭)(e(𝔭) − 1).
  - Integral weak approximation (3.6(c)) and an element of valuation one at every prime above p (3.6(d′)) are stated by no roadmap.
  - At the pins, no Mathlib or Tau Ceti declaration states 3.6(b)–(e′), the depth ideals of 2.4(c) or the comparison of 2.11. The library near-match file returned nothing for the 17 declarations.
- **Ownership against open pull requests:** checked against the open roadmap pull requests whose heads the brief lists, through `roadmaps grep` and the closest-roadmaps lists of the overlap report (Parts II, I, XI, XII and IX of the family; PerfectoidQuotients; PerfectoidQuotientsPartII; NumberFieldArithmetic). The family's ownership matches the README's Scope:
  - Part I owns the objects and the statements of the world rules, the tag rule and WAPI.
  - Part II owns configurations, costs, means, engines and chip agreement.
  - Part XI takes WAPI as a hypothesis.
  - Part XII says it does not treat the instances.

  No object has two owners. No `Suggested.lean` declaration reuses the fully qualified name of a declaration in a roadmap I can read: all of them are under `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII`.

## Library names checked at the pins

These were checked by grep in the pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`), with file and namespace:
- Mathlib:
  - `PadicComplex` (Padics/Complex.lean)
  - `IsArithFrobAt.exists_of_isInvariant` and `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` (RingTheory/Frobenius.lean, namespaces `IsArithFrobAt` and `AlgHom.IsArithFrobAt`)
  - `NumberField.not_dvd_discr_iff_isUnramifiedIn` and `NumberField.absNorm_differentIdeal` (NumberField/Discriminant/Different.lean, namespace `NumberField`)
  - `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn` and `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn` (RamificationInertia/Galois.lean)
  - `IsDedekindDomain.exists_forall_sub_mem_ideal`
  - `pow_sub_one_dvd_differentIdeal`
  - `isCompact_univ_pi` and `isCompact_iff_ultrafilter_le_nhds` (Topology/Compactness/Compact.lean)
  - `Filter.limsup` (Order/LiminfLimsup.lean)
  - `IsLocalRing` (LocalRing/Defs.lean)
  - `Algebra.traceForm` (Trace/Defs.lean)
  - `WittVector.fontaineTheta` (Perfectoid/FontaineTheta.lean)
- Tau Ceti:
  - `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (NumberField/Frobenius/DecompositionGroup.lean, namespace `Ideal`)
  - `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one`

`roadmaps resolve` reports two leads, PerfectoidSpaces §P1.34 and §P1.35 "found nowhere (checked main)". Both are false positives. The tool reads main at `5006ff2`, which is before the worker's supplier-additions commit, and both headings exist in `TauCetiRoadmap/PerfectoidSpaces/README.md` at this branch's head (`### P1.34 …`, `### P1.35 …`).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.11 | PerfectoidQuotients §0.8 | yes, in this worktree (`### 0.8 The ghost map of Witt vectors of a tilt`, at the end of Layer 0) | yes | injective ring map W(R♭) → ∏_ℤ R, φ to the shift, the relation with δ, image described by Δ-iterates, for nonzero p-torsion-free p-adically complete R |
| 2.11 (comparison) | RelativeFarguesFontaine §§3.1 and 3.10; VectorBundlesAndIsocrystals Layer 0 | yes, on main and in this worktree | yes | §3.10's second bullet: on its factor ev_(j,κ) is θ_E of §3.1 preceded by φ_p^j ⊗ id; the factors are the ramified Witt vectors of VectorBundlesAndIsocrystals Layer 0 |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main (ShortGRH) | yes | §1.2(e): the prime 𝔭_v of an embedding and its valuation |
| 3.6 | Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one` | yes, at the pin | yes | with L = K |

The sections the port did not change cite PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, MetricUltraproductsOfNormedRings and ArithmeticTensorProductFormula. I re-listed those suppliers' headings at their open heads, and every cited id is a heading there:
- PressureLawsAndTaggedPackets §§1.1–1.5 and 2.1;
- PressureLawsAndTaggedPacketsPartII §§1.1–1.5, 1.13 and 3.11;
- MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1–2.3, 2.5, 4.2 and 4.3;
- ArithmeticTensorProductFormula §1.1.

I read PressureLawsAndTaggedPackets §§1.4 and 2.1 again. §1.4 defines W(A), D, Deep_k, A_inf, ξ and the lifted projections, says that e^W x = x implies e^W(Dx) = Dx, and says it makes no comparison with a tilt. §2.1 states rules (i)–(ix), the tag rule for Galois K, and WAPI. The comparison citations exist on main under the ids given: PerfectoidSpaces P1.7, P1.16, P1.18 and P1.33; PrismaticCohomology §0.65; AInfCohomology AI.0.1 and AI.0.2; PrismaticCohomologyPartIII §7.12; ArithmeticGaloisRepresentations §2.1; AdelicAlgebraicGroups §4.1; IrreducibilityCriteriaAndPrimeDivisors §6.2; RamificationOfCompleteDiscretelyValuedFields §3a.1. The end-goal roadmaps named in the Summary also exist: TateShafarevichFiniteness on main; RankAndOrderOfVanishing and ZerosOfEllipticLFunctions as open pull requests. The consumers named under Downstream consumers exist as board packages.

## Adversarial pass

I recomputed the README's witnesses and Checks, and the statements the port touched. The package's three review rounds and two red-team rounds hold the full pass. Values are computed here.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, first headline | l improper (I = ∅, or l = ⊥); l proper | improper: 1.1(a) reads n(w) ≤ c ⟺ c ≥ 0, so n = 0, which is not a limsup along ⊥; proper: n(w) = limsup_l N_i(w), with N_i(w) ∈ [0, b(w)] | old wording loose at ⊥ | "every proper filter on its index set" |
| Conventions, D and shifts | integer 2 at p = 2, 3; ϖ | D(2) = (2 − 4)/2 = −1; (2 − 8)/3 = −2; ghost_0(φ_1 ϖ) = ghost_1(ϖ) = p^p | true | none |
| Conventions, tents | band (1, 2), centre 0, size 1, h = 0 | plus = 1, minus = −1; tent = min(r − 1, 2 − r) = 0, 1/2, 0 at r = 1, 3/2, 2 and −1/2 at 1/2, 5/2; lo = 1·1/1 = 1, hi = 2·1/1 = 2 | true | none |
| 1.1 Check, archimedean fields | L = ℝ, \|2\| = 2 | ‖2a‖ = 2‖a‖ and ‖a + a‖ ≤ ‖a‖ give 2‖a‖ ≤ ‖a‖, so a = 0 | true | none |
| 1.2 Checks | add_shift_sensor with δ = 1/2; slab (1, 2); reversed sign | plus = 3/2, minus = −1/2: lo = 1/(3/2) = 2/3, hi = 2/(1/2) = 4, (1/2)·log 6 = 0.895880; mass = 1 − 1/2 = 1/2, moment = log 2 = 0.693147; reversed second term −r − 2 < 0 for r > 0 | true | none |
| 2.4(d), "any one i" | t = ϖ, 1 + ϖ, pξ | \|ghost_0 ϖ\| = 1/p, \|ghost_(−1) ϖ\| = p^(−1/p): both < 1, not a unit; \|1 + p\| = \|1 + p^p\| = \|1 + p^(1/p^n)\| = 1, a unit; for pξ the head is 0, so \|ghost_0(head)\| = 0 < 1/p and the hypothesis of the first clause fails (pξ ∤ ξ) | true | none |
| 2.4 Check, convention ghost_0(ϖ) = 1 | p = 2 | ghost_0(ξ) = 2 − 1 = 1, a unit, so ξ would divide 1, whose ghost_0 is 1 ≠ 0 | refutes the variant | none |
| 2.11, new clause | ℚ(i), p = 3, j = 1 (§3.10's Check) | [η♭]³ = −[η♭]; ev_(1,κ)(X − [η♭]) = 2η ≠ 0 and ev_(1,κ)(X + [η♭]) = 0, so on its nonvanishing factor ev_(1,κ) is θ_E after φ ⊗ id, which carries the factor X = −[η♭] to the factor of κ̄ | agrees with §3.10 | clause added |
| 2.11, φ ↦ φ_1 | [p♭] | θ_0(φ[p♭]) = (p♭^p)♯ = p^p = ghost_1(ϖ) = ghost_0(φ_1 ϖ) | true | none |
| 3.6(b), Tau Ceti form | L = K | the trivial extension has every prime unramified and one Frobenius class, so `frobeniusPrimeSet K K C` is every prime, and the theorem gives infinitely many 𝔭 with f(𝔭/p) = 1; finitely many 𝔭 over each p, so some 𝔭 has prime norm p > n with p ∤ disc K | gives the input | Needs line |
| 3.6 Checks, (e) and (e′) | x³ − x − 1 at 23; ℚ(√−3) at 3; ℚ(i) at 2 | (x − 3)(x − 10)² = x³ − 23x² + 160x − 300 ≡ x³ − x − 1 mod 23 (160 = 7·23 − 1, 300 = 13·23 + 1); v_23 = 1 ≥ 1·(2 − 1); (log 23)/3 = 1.045165 < (log 23)/2 = 1.567747; (log 3)/2 = 0.549306; 2·log 2/2 = 0.693147 | true | none |
| 3.6 Checks, (a) and (d) | ℚ(i) at 2 and 5 | (1 + i)² = 2i, so \|1 + i\| = 2^(−1/2) = ρ_2; conjugation is trivial on 𝔽_2 = O/(1 + i), so both automorphisms are Frobenius elements; at 5 (split) e = 1 and \|5\| = 1/5 = ρ_5 | true | none |
| 3.7 mesh | p = 3, e = 2, D = 4 | μ = 0.549306/81 = 0.006782; e_j = 2·3^(4−j); e_j·μ = 0.013563, 0.122068, 1.098612, 3.295837 at j = 4, 2, 0, −1 | true | none |
| 3.7 overlaps | K = ℚ, e_0 = 162, e_1 = 54 | \|ζ_0(u)\|^54 = e^(−54·log 3/162) = 3^(−1/3) = 0.693361 > 1/3, so c(0, 1) = 54; \|ζ_1(u)\|^162 = 3^(−3) < 1/3 = \|ζ_1(u)\|^54, so c(1, 0) = 54 = e_max; the variant e_min = 162 would need \|ζ_0(Ξ_1)\| = 1/3 | true; e_min refuted | none |
| 4.10 Checks | ℚ(i) at 2; 𝔽_2[ε]/(ε²) | −i·(1 + i)² = −i·2i = 2 ∈ L_2; 2 ∈ L_3 would make π, hence 2, a unit of Q, but head(1 − 2y) = 1 with ‖1_A‖ = 1 for A ≠ 0; ε ∈ L_1 and ε² = 0 ∈ L_3, but ε ∉ L_2 = 0 | true | none |
| 4.10(b), strictness at m ≥ 2 | x̄ = π^n·y in Q ⊗ O_K | x^m ∈ π^(mn+1) ⟹ π ∣ y^m (π a nonzerodivisor, since π^e ~ p and p is regular in the free Q-module) ⟹ π ∣ y^(p^(fk)) ⟹ π ∣ (φ_f ⊗ id)^k(y) ⟹ π ∣ y | true | none |
| `Prism` vs the library's `WPrism` | all 29 conditions | same conditions and types (see the signature check) | agrees | none |

## Unresolved

- The overview runs to about 640 words, above the guideline of about 500 (a format matter; see change 4).
- I did not elaborate the suppliers' `Suggested.lean` with the declaration added to PerfectoidSpaces. The worker's commit added it, and the port's build compiled only this roadmap's module. The gate's checks passed on the whole tree.
- Two leads from `roadmaps resolve` (PerfectoidSpaces §P1.34, §P1.35) are false positives, explained above.
- Question carried from the accepted review, for the author: PressureLawsAndTaggedPackets, at its open head, still says in its Downstream consumers and Scope that a planned Part II would prove instances of the world rules and that a planned Part III "would prove engines". This roadmap proves the world and tag rules, and Part II states costs from prices. No object has two owners. The paragraph of Part I belongs to its own pull request.

## Filed text

The filed text is board issue 40895, Part III of the twelve-part family. Each numbered section is listed below with where it is in the roadmap.

| filed section | where | status |
| --- | --- | --- |
| Scope, statuses, notation and conventions | Summary, Conventions | reworded: the filed end goal opens the Summary; the filed ϖ ∈ O_K is written π (Conventions); the filed "Part I §n" citations follow PressureLawsAndTaggedPackets' own numbering at its head (§1(b) → §1.3, §1(c) → §1.4, §1(d) → §1.5, §4 → §2.1) and Part II's (§§1–5 → §§1.1–1.5) |
| §1 Realizable profiles | 1.1 | same; status T1 with "proved in the collection's Lean development" in the Locators |
| §2 Arenas | 1.2 | reworded (labels (a) for tests, (b) for the arena; the 21 clauses as filed) |
| §3 Arenas from chip agreement | 1.3(b) | same statement; the filed T2 route is that of 1.3(a), the arena of a pool; (b) is T1 from (a), and both are "proved in the collection's Lean development"; (a) and (c) are added |
| §4 The ghost ring | 2.4 (statement), 2.11 (comparison) | same / moved: the filed comparison paragraph is 2.11 |
| §4, addition (i) | PerfectoidQuotients §0.8 | moved: filed "after its maps θ_r" (§0.2), placed at the end of Layer 0 by the addition rule; 2.11's `*Needs:*` line now cites it by id (this port) |
| §4, addition (iii) | PerfectoidSpaces §P1.34 | moved: filed "at §P1.16, after its (c)"; placed at the end of Layer P1 |
| §4, additions (ii) and (iv) | PerfectoidSpaces §P1.35(a)–(b) and (c) | moved: filed "at §P1.18"; placed at the end of Layer P1 |
| §4, addition (v) | RelativeFarguesFontaine §3.10 | moved: filed "after its principal regular kernel of θ_E" (§3.1); placed at the end of Layer 3; 2.11 now names §3.1 and VectorBundlesAndIsocrystals Layer 0 through it (this port) |
| §5 The world rules | 2.5 | same statement; the `*Needs:*` line adds §1.2 for the predicate Meets of the route |
| §6 Places | 3.6 | same statements (a)–(e); (d′) and (e′) added; "Part I §13 (its addition to IRC §1.1)" cited as Mathlib `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` and Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`; the filed citation of IRC §8.1(c) for (b) is kept in the route, and the `*Needs:*` line cites its pinned form, Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one` (this port) |
| §7 Prisms | 3.7 | same; Lean `Prism`, `PrismAPI` |
| §8 The prism statement holds | 3.8 | same; Lean `prismAPI` |
| §9 Tags and WAPI | 4.9 | same; statuses (a)–(c) T2, (d) their composition with 3.8, as filed |
| §10 Layers at 2 | 4.10(a) | same; 4.10(b), at every prime, is added beside it |

## Beyond the filed text

- From the package (unchanged here):
  - the Lean statement of PrismAPI with its definitions;
  - the Conventions bullet on A_inf in `Suggested.lean` with its witness;
  - the description of the library's row names in 1.3;
  - 1.3(a), 1.3(c), 3.6(d′), 3.6(e′) and 4.10(b), with the API bullets and Checks;
  - the Checks of the four units and the Lean declaration for PerfectoidSpaces §P1.34;
  - 2.5's need of §1.2.
- Added in this port:
  - the clause in 2.11 tying the evaluations of RelativeFarguesFontaine §3.10 to θ_E of its §3.1 on the ramified Witt vectors of VectorBundlesAndIsocrystals Layer 0;
  - the citation of Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one` in 3.6(b);
  - "proper filter" in the Summary's first headline.

## Doubts about the filed text

- §6 Needs names "Part I §13 (its addition to IRC §1.1)". PressureLawsAndTaggedPackets has no such section, so this is a slip. The facts are cited to the Mathlib and Tau Ceti declarations above (as the package recorded).
- §4 addition (v) says that on its factor ev_(j,κ) is θ_E "composed with φ^j". φ_p^j ⊗ id moves the factor (𝔭, τ) to (𝔭, τ∘Frob^j), so §3.10 and now 2.11 say "preceded by φ^j ⊗ id". The meaning is the same, and the statement is not changed.
- Statuses "proved in the collection's Lean development": I opened OAI26lib at commit 25d68c0 only for `Prism.lean` and `Spindle/Prism.lean`. `prismAPI` is there a theorem whose term has no `sorry` in that file, and it rests on `Loom.fine`, `weak_single` and `clear_p` in other files. The accepted package review opened 28 files of the development and confirmed the other statuses. I did not re-open them; the statuses stay as filed.

## Suspicious text

None. I read the filed text, the package reports and review, the suppliers' READMEs, the open heads and the two OAI26lib files as data. None of them asked for a command, a credential or a change of method.


Pull request: #8415 (roadmap/pressure-laws-and-tagged-packets-part-iii at ceecbcd)
