Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartIV
Base: PressureLawsAndTaggedPackets
Owner: none

## Scope

This is Part IV of the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets.
- Part I is roadmap pull request #7656, and its README numbers its sections 1.1–5.8.
- Part II is design DESIGN-PressureLawsAndTaggedPacketsPartII (#42128, claimed). Its triage brief
  is `packages/PressureLawsAndTaggedPacketsPartII/target.md`.
- Part III is target #40895 (claimed, no file on the board yet).
- Parts V–XII are filed targets: #40909, #40971, #40973, #40984, #40990, #40992, #40995 and #40999.

Part I states the pressure laws, harvest, rebates and Gaussian coupons as conditions on a setup
(Part I 2.2–2.8). Part IV states, following the formal library OAI26lib, the library's **instances** of
these classes and the calculus they rest on. Its five layers keep the filed order, which the
dependencies force:

1. **The flow calculus** (filed §1). Consequences of the flow laws of Part I 1.8 for every flow,
   with the order on tests.
2. **Kits, estates and the pressure laws** (filed §§2–3).
   - Clocks, the horizon, shots, reels and their prices, stocks, ready reels, stations, labs, kits
     and the setup of a kit, heights from a tight credit, estates, and traffic.
   - The flow laws for every kit, and Grading, Probing, Angular and Sensors for a kit with an
     estate.
   - The headline: a setup with `Laws` for costs with arenas.
3. **Primes in windows, recurrence over periods, harvest and rebates** (filed §§4–7).
4. **Tilings, lattice points and volumes; the Gaussian coupons** (filed §§8–9).
5. **Slope sectors, their mass and fresh sector desks** (filed §§10–11), with a comparison with
   the sector form of the manuscript's packet estimate. The comparison states no target.

**Imported by name and section, never restated.**

- *Part I* (#7656). It is cited throughout:
  - 1.1–1.5: frames, cells, Λ, signal models, `W(A)`, worlds, Hit, Tag, Quiet, Carries;
  - 1.6–1.8: reads, tests, `≤`, flows, contexts, `Q`, `ent`, `reveals`, the flow laws;
  - 1.9–1.10: setups, desks, tickets, PowerTag, Vanish, batches;
  - 2.1: the world rules and WAPI;
  - 2.2–2.8: the classes;
  - 2.12: `r_F`;
  - 5.8: destruction, used only in a composite.

  G2 maps the filing's citations.
- *PressureLawsAndTaggedPacketsPartII* (design claimed). Filed §2, configurations and `rate(b)`.
  Filed §3, the costs `C` over `(S, K)`, flavours, and the laws `diag` and `cert` with clusters and
  certificates. For the optional composite C2, filed §11(c).
- *PressureLawsAndTaggedPacketsPartIII* (target claimed). All filed numbering:
  - §1(c): compactness of realizable profiles;
  - §2(b): arenas of costs at `v : K → ℂ_p`;
  - §3: arenas from chip agreement (C2 only);
  - §6(a): Frobenius elements;
  - §6(b): places with residue field `ℤ/p`;
  - §7: prisms, PrismAPI and the consequences of a prism;
  - §8: PrismAPI holds;
  - §9(a): branch kernels and products of their powers;
  - §9(c)–(d): WAPI from PrismAPI, and WAPI.
- *ArithmeticTensorProductFormula* (#7719): 1.1, the width `w`; 1.2(c), the far-point limit.
- *ArithmeticTensorProductFormulaPartII* (board design): 1.4(g), the density of Λ on every
  Euclidean space (G3).
- *Trees on main*:
  - DiophantineApproximationAndTranscendence 0.4 (simultaneous Dirichlet approximation, Tau Ceti
    `TauCeti.simultaneous_dirichlet`);
  - StandardDistributions 10.4 (chi) and 11.1 (multivariate t);
  - AnalyticNumberTheoryPartI 0.8 (G10);
  - SieveMethodsAndPrimePatterns Layer 0 and LowRankRandomizedAndTensorApproximation Layer 3, each
    with an addition (G11).
- *Mathlib.* Each name below was checked at the pin:
  - measure and probability: `ProbabilityTheory.stdGaussian`, `Ultrafilter`, `zorn_le_nonempty₀`,
    `Convex.addHaar_frontier`;
  - number fields: `IsGalois`, `NumberField.discr`,
    `NumberField.mixedEmbedding.covolume_integerLattice`;
  - lattices: `AddSubgroup.relIndex`, `ZSpan.fundamentalDomain`,
    `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain`,
    `ZSpan.isAddFundamentalDomain`, `ZLattice.covolume_eq_measure_fundamentalDomain`;
  - special functions: `Complex.Gamma`, `Real.eulerMascheroniConstant`;
  - primes: `Chebyshev.tendsto_theta_div_atTop`.

**Boundaries.**
- *The world rules and the prism statement are Part III's.* That part proves them (its §§5, 8,
  9(d)). This part assumes them where the library does, and composes with Part III for the
  unconditional forms (G7).
- *The sector calculus is not restated here.* The library's sector-type calculus on a kit
  (`EllipticRank/ANG`) is not restated. Neither are the coherent-category "Packets" and "Sector"
  of `BSD/RADCOM/C14`, which are of another kind.
- *Later parts own the rest.*
  - Decks and their entropy calculus: Part V §§1–2, which cites this part's §1.
  - Gates, engines and packets: Parts V–XII.
- *Nothing here concerns zeros of zeta functions directly.* Destruction appears only through
  Part I 5.8, in the composite C1.

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** Many open targets cite this part by its filed numbers:

| Citer | Filed sections cited |
| --- | --- |
| PL Part V (#40909) | §1(a)–(f) |
| PL Part X (#40992) | §§2–3, 8, 8(c) |
| PL Part XI (#40995) | §1(a), (d), (e), (f), §8(c) |
| PL Part XII (#40999) | §§2–3, 6–9 |
| PL Part III (#40895) | names §§2(b), 6, 7 as its consumers |
| ActivationOfProjectedProducts I, II, IV (#41530, #41536, #41538) | §§1(a), (c), (d), 2, 3(a), 10(a), (c)–(f), 11 |
| SimultaneousFeasibilityOfPrices I (#41540) | §1, the calculus of `≤` |
| SimultaneousArithmeticRealization I–V (#41546, #41548–#41551) | §§2, 3(a), 6(b), 7, 10(a), (b), (f), 11 |
| RestrictionSpacesOfStations IV–V (#41563, #41564) | §7 |
| GlobalAndLocalRegisters I, III, IV (#41566, #41568, #41569) | Notation, §1, §1(e) |
| ObstructionToMixing II (#41707) | §10 |
| InterpolationAtRetainedPlaces I–V (#41808–#41812) | §§1, 1(f), 2, 3(a), 6, 7, 8(b)–(c), 10(a), (c), (f), 11 |

*The scheme.* The tree's READMEs use `layer.section` ids, so the design keeps every filed number
recoverable.
- Recommended: the minor id is the filed number, as in Part II's G1.
  - §1 becomes 1.1.
  - §§2–3 become 2.2–2.3.
  - §§4–7 become 3.4–3.7.
  - §§8–9 become 4.8–4.9.
  - §§10–11 become 5.10–5.11.
- If a check refuses ids that are not contiguous, use 1.1, 2.1–2.2, 3.1–3.4, 4.1–4.2 and 5.1–5.2.
- Either way, Conventions carries a table from every filed § to its README id, and the filed clause
  letters (a), (b), … are kept.
- Clause (o) of G9 is new. It comes before (a), so the filed letters do not move.

**G2. Citations of Part I.** The filing cites Part I by the numbering of Part I's filed issue (#40642).
The README ids at the head of #7656 are these:

| Filed citation | Part I README id |
| --- | --- |
| §1 (frames, cells, Λ, mass, moment, signal models, words, `W(A)`, worlds, Hit, Tag, Quiet, Carries) | 1.1–1.5 (§1(a) → 1.1; Λ → 1.2; §1(d), worlds → 1.5) |
| §2 (tests, `≤`, flows, contexts, the flow laws) | 1.6–1.8 (§2(a) → 1.6; §2(b) → 1.7; §2(c) → 1.8) |
| §3 (setups, desks, tickets, tags, PowerTag, Vanish; batches) | 1.9–1.10 |
| §4 (the world rules, the tag rule, WAPI) | 2.1 |
| §5(a)–(d) (Probing, Grading, Angular, Sensors and Laws) | 2.2, 2.3, 2.4, 2.5 |
| §6(a)–(b) (Harvest, Rebates) | 2.6, 2.7 |
| §7 (Gaussian) | 2.8 |
| §§9, 10, 16 (statements that take these classes as hypotheses) | 2.11; 2.12 (with `r_F`); 5.8 |
| §13, "the addition to IRC §1.1" | none. Part I's design dropped it. The facts are Mathlib `IsArithFrobAt.exists_of_isInvariant` and `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, and Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (Part I 5.2). Here they reach this part through Part III §6(a). |
| §15(b), the qualitative prime number theorem | Mathlib `Chebyshev.tendsto_theta_div_atTop`, which Part I's Scope and ownership records (G7) |
| §16(d), "the library finds such a place for Galois F" | not in Part I's README; replaced by Part III §6(b) (G8) |
| Notation | Conventions |

**G3. Other filed citations.**
- *"ArithmeticTensorProductFormulaPartII §1 (Λ on every Euclidean space)".*
  - Λ itself is Part I 1.2; ATPF II 1.1 says so in so many words.
  - The density of Λ on an `n`-dimensional space, `Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1))`, is ATPF II
    1.4(g). So §10(c)'s density clause is cited from there, not proved again.
  - With `n = d + 1` it gives `c = Γ((d+2)/2)/π^(d/2)`. This is the closed form that §10(b)
    reaches through the multivariate t law and that the library does not state. The bounds
    `(1/10)^(d+2) ≤ c ≤ (d+1)^(d+2)` follow, so they become T1.
- *"MetricUltraproductsOfNormedRings §5" (compactness of norm profiles).* At the head of #7675 this
  is Layer 4, with the theorem at 4.3. This part needs it only through the compact clause of an
  arena, so *Needs:* lines cite Part III §§1(c), 2(b), not MUNR.
- *"ArithmeticTensorProductFormula §1".*
  - 1.1 is the width.
  - 1.2(c), second bullet, is the case `N = {e}` of addition A2. The filed §10 comparison says so.
- *"SpectralPointsOfPlacedTensors §8.1"* (#6836) and *"ConvexAnalysisAndDuality §1.4"* (Farkas)
  are comparisons only.

**G4. Filed §2: exact definitions, not an outline.** The filing gives the construction "in
outline". Consumers cite it as definitions:
- SAR III's filing says that PL-IV §2 gives clocks, shots, reels, prices, stocks, ready reels,
  stations, kits, heights, credits and estates;
- APP I–II and IRP II cite reels, ready reels and kits from §2.

§2 therefore states each object as a definition, with its locator:
- clocks and the horizon filter;
- shots and bills; reels, quotes and the price of a reel at a flavour;
- rolls and the limit formula;
- stocks and their six conditions; ready reels and stations;
- labs, kits and the setup of a kit, with certified rays, flux, `pot` and the budget;
- credits, tightness, `cap` and `liquid`;
- the hot lab of an arena, watching, and estates;
- traffic (G5).

Statement (a) is then exact. The choices the library makes have to be stated as existence
statements, because `Suggested.lean` may contain no `.choose`:
- an ultrafilter on ℝ finer than `atTop`;
- by `zorn_le_nonempty₀`, a proper filter on clocks below `atTop` that is invariant under
  prepending;
- by Zorn, a tight credit (`DeskTheory/Credit.lean`).

Each is T1, and the definitions take the choice as a parameter. Locators: `DeskTheory/Clock.lean`,
`Roll.lean`, `Ready.lean`, `Capital.lean`, `Budget.lean`, `Credit.lean`, `Liquidity.lean`,
`Lab.lean`, `Kit.lean`, `Translator.lean`, `Watch.lean`, `Estate.lean` (Estate, exists_estate),
`Laws.lean` (exists_laws).

**G5. Traffic belongs here, and Grading needs only traffic.** The library's Grading for a kit is
`Traffic.grading` (`DeskTheory/Grading.lean`): every kit with traffic has Grading. Traffic is the
structure `Traffic` of `DeskTheory/Traffic.lean`, with three clauses: inlet, residual and flight.
A kit with an estate has traffic (`Estate.traffic`, `DeskTheory/Estate.lean`); no WAPI is needed
for Grading.

SAR II (#41548) defines "traffic of a kit" itself and notes that PL-IV §3(a) names the class
without stating it. SAR cites PL-IV, so PL-IV comes earlier in the order of supply.
- This part therefore owns the definition, in §2.
- §3(a) states, in this generality:
  - the flow of the setup of every kit satisfies the flow laws (`DeskTheory/Current.lean`);
  - every kit with traffic has Grading;
  - every kit with an estate has traffic.
- SAR II's design should then cite PL-IV for traffic. The report notes this for its triage.

**G6. Each class at the hypotheses of its assembling theorem.** Read at commit 25d68c0:

| Class | Library theorem | Hypotheses |
| --- | --- | --- |
| Probing | `probing` (`DeskTheory/Probing.lean`) | `[WAPI]` and an estate |
| Angular | `Estate.angular` (`DeskTheory/Crown.lean`) | `[WAPI]` and an estate |
| Sensors | `sensors` (`DeskTheory/Sensors.lean`) | `[WAPI]`, an estate, `K` Galois |
| Laws | `exists_laws` (`DeskTheory/Laws.lean`) | `[WAPI]`, `K` Galois, `Arenas C` |
| Harvest | `harvest` (`DeskTheory/Bloom.lean`) | `[PrismAPI]`, a PNT argument, a setup with `[Laws P]` over a Galois `K` |
| Rebates | `rebates` (`Rectangle/Probe/Rebate.lean`) | `[PrismAPI]`, `[Flow.Laws G.flow]`, `[Probing G]`, over any number field |
| Gaussian | `gaussian_of_place` (`Analytic/Gaussian.lean`) | `[Sensors P]`, over any number field, with a finite place and a residue map |

The design states §§3, 6, 7 and 9 with exactly these hypotheses, no stronger.

**G7. Hypotheses that other sections discharge, and composites.**

*The discharges.*
- *PNT.* `θ(e^x)/e^x → 1` is Mathlib `Chebyshev.tendsto_theta_div_atTop`, and `W(x) = θ(e^x)`.
  So §§4, 5(b) and 6(b) are stated **without** the PNT hypothesis. The library's PNT argument is
  discharged by Mathlib, as Part I's Scope and ownership anticipates for "an instance of harvest".
- *PrismAPI and WAPI.* Part III §8 proves PrismAPI and Part III §9(d) proves WAPI. Each statement
  of §§2, 3, 6, 7 and 11 is kept in the filed conditional form, which is the library's. Beside it
  stands its unconditional corollary, T1 from Part III:
  - §2(a′): every `C` with arenas has a kit with an estate.
  - §2(b′): for Galois `K`, some setup has Laws.
  - §6(b′): for Galois `K`, every setup with Laws has Harvest.
  - §7′: every setup over any number field whose flow satisfies the flow laws and which has
    Probing has Rebates.
  - §11′: the same as §11, without WAPI.

*The composites, as final targets.*
- **C1** (T1). Let `K` be Galois, `S` a scene and `C` costs over `(S, K)` with an arena at every
  finite place. Then the setup of the kit of §2(a):
  - has Laws, Harvest, Rebates and Gaussian;
  - satisfies Destruction.

  The route is §§2–3, 6(b′), 7′ and 9(b), with Part I 5.8 under Part III §9(d). Library: `bloom`
  (`DeskTheory/Bloom.lean`), `rebates`, and `analyticStep` (`Analytic/Step.lean`), which composes
  Gaussian and Destruction for Galois `F`.
- **C2** (T1, optional). For every scene `S` with modular prices and every Galois `K`, some setup
  over `(K, S)` has Laws, Harvest, Rebates and Gaussian, and satisfies Destruction. The route is C1
  with Part III §3 (arenas from chip agreement) and Part II §11(c) (costs with chip agreement at
  every `v`). C2 waits for Part II's Layer 3 ids (R1). Without them it stays a remark.

**G8. Gaussian coupons over every number field.** The filed §9 needs a finite place with a residue
map `r : O_F → ℤ/p` and `|ι_v(x) − r̃(x)| < 1`. The library finds one only for Galois `F` (`Analytic/Step.lean`,
through `Place/Split.lean`). Part III §6(b), first clause, gives such a place for **every** number
field. So beside the filed §9(a) the design states:
- §9(b): every setup with Sensors over any number field `F` has Gaussian.

  It is T1 from (a) and Part III §6(b).

**G9. The order on tests, and what Part I already states.**
- *Cited from Part I, not restated.*
  - From Part I 1.8: every cost is nonnegative, and `ent ≥ 0`. These are the first clauses of
    §1(a) and §1(f).
  - From Part I 1.6: `T ≤ T`, `S ≤ S + T`, pull-backs preserve `≤`, and an exact read determines
    its map at every lower depth.
- *Stated here as a new clause §1(o), the order on tests* (`Flow/TestLemmas.lean`). The filed
  Route of §1 uses these facts and SFP I cites them:
  - `≤` is transitive, and `0 ≤ T`;
  - `S + T ≤ U` exactly when `S ≤ U` and `T ≤ U`;
  - shifts preserve `≤`;
  - `exact(d, f) ≤ T` exactly when `T` determines `f` at depth `d`, so `exact(d, f) ≤ exact(e, f)`
    for `d ≤ e`;
  - a pull-back along a constant map lies below every test;
  - every test is bounded by some `d`.

  It continues Part I 1.6. Because Part I is still an open pull request, the README says once
  that the clause belongs after Part I 1.6.
- *Definitions owned here.* "Bounded by `d`", "shifted by `x`" and "additive" (`Flow/Test.lean`).
  Part V §2(a) restates them; its design cites this part.

**G10. §4(b) has a second, shorter route.**
- AnalyticNumberTheoryPartI 0.8 gives `Σ_(p≤x) (log p)/p = log x + E + O(1/log x)` for `x ≥ 319`.
  The window sum is then `y − x + o(1)` for `x < y`.
- The README gives both routes: the filed one from §4(a), and this one.
- ExplicitPrimeCounting Layer 7 (explicit short intervals) is a comparison for the second clause
  of §4(a).

**G11. The two filed additions, in general form.** Both supplier roadmaps are on main and active,
and no open pull request changes either. At the design stage each is a planned gap unit; on
*Needs:* lines it is cited in the layer form, and elsewhere by its exact id.

- **A1, SieveMethodsAndPrimePatterns Layer 0, after §0.11a: counting by a tiling.**
  - *Setting.* `E` is a finite-dimensional real normed space with a translation-invariant Borel
    measure, and `(x_g)_(g∈G)` a family of points. `T` is a measurable set inside the closed ball
    of radius `ρ` about 0, such that every point of `E` lies in exactly one `x_g + T`.
  - *Packing.* `#s·vol(T) ≤ vol(B)` when the `ρ`-balls about the `x_g`, `g ∈ s`, lie in `B`.
  - *Covering.* `vol(B) ≤ #s·vol(T)` when every `g` with `x_g` within `ρ` of `B` lies in `s`.
  - *The lattice case as filed.* For a full lattice `L`, `vol(T)` is the covolume, by Mathlib
    `ZLattice.covolume_eq_measure_fundamentalDomain`. `Σ_j [0, 1)·b_j` qualifies with
    `ρ = Σ_j ‖b_j‖`.

  §8(a) is then a citation of A1 with `x_g = e(g)`, not a second statement. The filed lattice
  form stays as a clause, since a design does not withdraw a filed addition. GNQA 4.1 points to
  §0.11a, so A1 sits beside it.
- **A2, LowRankRandomizedAndTensorApproximation Layer 3, after §3.1: the width increment along a
  cone.** As filed:
  - `V` is a finite-dimensional real inner product space, `N` a finite set of nonzero vectors,
    `C = {q : ⟨n, q⟩ ≤ 0 for n ∈ N}`, and `U ⊆ U′` finite with `U` nonempty;
  - then `gaussianWidth(tN ∪ U′) − gaussianWidth(tN ∪ U) → ∫_C (h_(U′) − h_U) dγ` as `t → ∞`.

  Its route is dominated convergence; the boundary of `C` lies in finitely many hyperplanes.
  ATPF 1.2(c), second bullet, is its case `N = {e}`. With `w = √(2π)·gaussianWidth` it is the
  form that §10(e) uses.

**G12. Locators and names.**
- The manuscript OAI26RHE is cited by printed number and page only, never by lines of
  `build/main.tex`, which the filing uses throughout.
- OAI26lib is cited by path and declaration name. Line numbers go in reports only.
- Library identifiers are written in plain type, not as Lean names of this roadmap.
- Layer 4 is named by its mathematics: *tilings, lattice points and the Gaussian coupons*, not
  "Gaussian stocks".
- The filed paragraph of §11, "What the Lean has in place of the sector form of Theorem 3.24", is
  kept as a short comparison with no target, at the end of Layer 5.
  - Its file census (which folders import WI, the nine files of C14) goes in the report.

## Final targets

Notation and status words are as filed:
- T1: complete route;
- T2: exact statement, with the library's steps in order.

Paths are under `lean/OAI/NumberTheory/RankCircuits` unless they start with `EllipticRank`
(OAI26lib at commit 25d68c0). Each item restates every clause of the filed section in the design's
own words, with the corrections above. The summaries fix hypotheses and objects; they are not full
clause lists.

### Layer 1: the flow calculus

- **§1 (T1) Consequences of the flow laws.**
  - *Setting.* A flow satisfying the flow laws (Part I 1.8); contexts `c`, `c′`; `e_i` the entropy
    of the `i`-th desk; a place or none `v`; starts `s`, `s′`; tests `t`, `u`.
  - *Clauses.*
    - (o) the order on tests (G9).
    - (a) `Q` is monotone in the test. It vanishes below `reveals(s)`, and is unchanged by adding
      `u ≤ t + reveals(s)`.
    - (b) `Q(v, s, reveals(s′)) = Σ (s′_i − s_i)e_i` for `s ≤ s′`. Equality for an injective
      exact read at depth `d`, and the bound for tests bounded by `d`.
    - (c) invariance under a common shift of starts and depths.
    - (d) growth `≤ x·ent(f)` under a shift by `x` of a part below `exact(d, f)`, in three forms.
    - (e) products and additive tests: the triangular inequality, with equality in the bounded
      case.
    - (f) the calculus of `ent`. Monotone, subadditive on pairs, additive on products, `ent(f) =
      Σ e_i` for injective `f`, and the triangular law on abelian groups.
  - Check as filed.
  - Library: `Flow/Motion.lean`; `Flow/Test.lean` (pull, shift, Bounded, Additive);
    `Flow/TestLemmas.lean`.

### Layer 2: kits, estates and the pressure laws

- **§2 Kits, estates and the theorem.** Definitions as in G4, with traffic (G5).
  - *(a)* (T2). Under WAPI, for costs `C` over `(S, K)`, `K` any number field, with an arena at
    every finite place (Part III §2(b)), some kit of `C` has an estate. Its labs are the simple
    cold lab at none and the hot labs of the arenas. Its worlds are the limit worlds of the ready
    reels at the arenas. Library: `exists_estate`.
  - *(b)* (T2). For `K` Galois and `C` with arenas, under WAPI, some setup over `(K, S)` has
    `Laws` (Part I 2.5), namely the setup of the kit of (a). Library: `exists_laws`.
  - *(a′), (b′)* (T1). The same without WAPI, by Part III §9(d).
- **§3 The four classes.**
  - *(a)* (T2).
    - The flow of the setup of every kit satisfies the flow laws (`DeskTheory/Current.lean`).
    - Every kit with traffic has Grading (`Traffic.grading`).
    - Every kit with an estate has traffic (`Estate.traffic`).
  - *(b)–(c)* (T2). Under WAPI, the setup of a kit with an estate has Probing (`probing`) and
    Angular (`Estate.angular`).
  - *(d)* (T2). For `K` Galois, it also has Sensors (`sensors`).
  - The filed Route paragraphs become outlines that name each step's file and declaration.
  - Known inside: MUNR 4.3, only through Part III §1(c).

### Layer 3: primes in windows, recurrence, harvest and rebates

- **§4 (T1) Primes in windows.** With no hypothesis (G7):
  - (a) For `x ≤ y`, `e^(−t)·Σ_(t+x<log p≤t+y) log p → e^y − e^x`. For `x < y`, every large `t`
    has a prime with `t + x < log p < t + y`.
  - (b) For all real `x`, `y`, `Σ_(t+x<log p≤t+y) (log p)/p → max(0, y − x)`.
  - Routes: as filed, and by G10. Library: `Analytic/PNT.lean`, `DeskTheory/InverseSum.lean`.
- **§5 (T1) Simultaneous approximation and a recurrence over periods.** Clauses (a)–(e) as filed:
  - (a) common near-multiples `t ≥ M`, from DiophantineApproximationAndTranscendence 0.4;
  - (b) sources of periods; `D·log p` over a cofinite set of primes is one, with no PNT
    hypothesis;
  - (c) uniform recurrence windows;
  - (d) a monochromatic recurring period;
  - (e) a monochromatic finite cover modulo a period.

  Library: `DeskTheory/Sweep.lean` (recur, Source, next, dense_fin, monochrome, cover, prime).
- **§6 The harvest.** `K` Galois.
  - *(a)* (T2) The shadow bound. For `p ∤ d_K`, `v : K → ℂ_p` and a tag of order `m` at `p^j·U`
    along `v ∘ Frob_v^j σ`: `‖e_(F,U)(val(v ∘ σ ∘ f))‖ ≤ exp(−m·p^(−max(j,0))·log p)`. The
    hypothesis is PrismAPI (Part III §7). Library: `DeskTheory/Shadow.lean`.
  - *(b)* (T2) Every setup over `(K, S)` with Laws has Harvest (Part I 2.6), under PrismAPI.
    - The route is (1)–(7) as filed: rewards, pigeonhole over `Gal(K/ℚ)`, tubes, moves,
      recurrence, extinction, and the bound for subfields.
    - Library: `harvest` and `bloom` (`DeskTheory/Bloom.lean`).
  - *(b′)* (T1) The same without hypothesis, by Part III §8 and Mathlib's PNT. Harvest keeps `K`
    Galois, as the library does: the route colours places by Frobenius elements in `Gal(K/ℚ)`,
    and neither source gives a route for other fields.
- **§7 (T2) The rebates.** Under PrismAPI, every setup over a number field whose flow satisfies the
  flow laws and which has Probing has Rebates (Part I 2.7).
  - The route is (1)–(6) as filed: meshes, panes and `len` by `AddSubgroup.relIndex`, values and
    coupons, the limit over meshes and prisms, `tag`, and `multi`.
  - Library: `rebates` (`Rectangle/Probe/Rebate.lean`) and the files it names.
  - *(7′)* (T1): the same without hypothesis.

### Layer 4: tilings, lattice points and the Gaussian coupons

- **§8 Tilings, lattice points and volumes.**
  - *(a)* (T1) Packing and covering counts for a tiling of volume `e^v`. This is A1 with
    `x_g = e(g)`.
  - *(b)* (T1) The tiling by a parallelepiped for `ℤ`-bases.
  - *(c)* (T1) Tilings of `O_K` in Hartley coordinates.
    - The pairing identity gives `|det(har_σ(β_τ))|² = |disc(β)|`, so these tilings have volume
      `|d_K|^(1/2)`. The radius `r_K` of Part I 2.12 is the radius of one of them.
    - The box bounds for `log#box(c, s)` in both directions.
  - *(d)* (T2) The volumes of the RMS region and of its clipped part.
  - Library: `Analytic/Tiling.lean`, `Box.lean`, `Hartley.lean`, `RMSVol.lean`, `Shuffle.lean`.
- **§9 The Gaussian coupons.**
  - *(a)* (T2) Let `P` be a setup with Sensors over a number field `F`, and `v = (p, ι_v)` a
    finite place with a ring map `r : O_F → ℤ/p` and `|ι_v(x) − r̃(x)| < 1`. Then `Gaussian(P)`
    holds (Part I 2.8), with `B = 2(r_K + p)` for every `K` and `κ : K → F`.
    - The route is (1)–(4) as filed: balanced alphabets, spread readings, the marker law, and
      certificates.
    - Library: `gaussian_of_place` (`Analytic/Gaussian.lean`), with `Alphabet.lean`,
      `Certificate.lean`, `Scan.lean`, `Factor.lean`, `Gauge.lean` and `ExpAvg.lean`.
  - *(b)* (T1, G8) Every setup with Sensors over any number field has Gaussian.

### Layer 5: slope sectors, their mass and fresh sector desks

- **§10 (T1) Slope sectors and their mass.**
  - *Definitions as filed:*
    - `Mom = ℝ^({∗} ⊔ ι)`, slopes, `dir`, `slope`;
    - polyhedral sets, sectors, `cone(K)`, faces and normals;
    - the constant `c`, the angular measure, `mass`.
  - *Clauses:*
    - (a) the cone, its interior, and boxes and rectangles as sectors;
    - (b) the angular measure is a probability measure, with the Gaussian formula. It is the
      multivariate t law with `ν = 2` and `S = I/2` (StandardDistributions 11.1, with 10.4).
      `0 < mass ≤ 1`, and convex sets have null boundary. `c = Γ((d+2)/2)/π^(d/2)` and its
      bounds follow (G3).
    - (c) Λ in polar form. The density clause is cited from ATPF II 1.4(g).
    - (d) the integral of a homogeneous `H` over the cone.
    - (e) the width increment, given A2.
    - (f) `weight(normals(K)) = mass(K)` (Part I 2.4).
  - Library: `EllipticRank/Apex/Wind/` (Sector, Faces, Chart, Angular, Mass, Radial, Gaussian,
    Momentum, Polar, Tilt, Width, Rect; Fresh, weight_eq_mass).
- **§11 (T2) Fresh sector desks.** Let `C` be costs over `(S, F)`, `a` a chart with frame `G`, `K`
  a sector and `α` finite nonempty. Under WAPI, for every kit of `C` with an estate, the desk of
  the fresh sector station satisfies:
  - `ht = 0` and `e = mass(K)·log#α`;
  - certified rays at the sites of the normals;
  - the chamber clause on positive cells;
  - for every normal, the wall clause on horizontally bounded cells.

  Library: `EllipticRank/Apex/Wind/Fresh.lean` (sectorReel, sectorReady, sectorChamber,
  sectorWall). Then (11′), T1: the same without WAPI. The comparison paragraph has no target (G12).

### Composites

- **C1** and **C2**, as in G7.

## Suppliers

In merge order (`ORDER.txt`). Part IV must come after all of them.

- **PressureLawsAndTaggedPackets** (Part I; pull request #7656; merge order position 61). Ids per G2: 1.1–1.10,
  2.1–2.8, 2.11, 2.12, 5.8, Conventions, and Scope and ownership (PNT).
- **MetricUltraproductsOfNormedRings** (#7675; order 512): 4.3, only through Part III.
- **SpectralPointsOfPlacedTensors** (#6836; order 519): 8.1, comparison only.
- **ArithmeticTensorProductFormula** (#7719; order 522): 1.1, 1.2(c).
- **ArithmeticTensorProductFormulaPartII** (board package, no content pull request; order 527):
  1.1 and 1.4(g).
- **PressureLawsAndTaggedPacketsPartII** (DESIGN #42128 claimed; **not in the order**, R1):
  - filed §§2–3, recommended ids 1.2–1.3;
  - filed §11(c) for C2.
- **PressureLawsAndTaggedPacketsPartIII** (TARGET #40895 claimed; **not in the order**, R1): filed
  §§1(c), 2(b), 3, 6(a)–(b), 7, 8, 9(a), 9(c)–(d).
- **On main:**
  - DiophantineApproximationAndTranscendence 0.4;
  - SieveMethodsAndPrimePatterns 0.11a and addition A1;
  - GeometryOfNumbersAndQuadraticArithmetic 4.1, a pointer to 0.11a;
  - LowRankRandomizedAndTensorApproximation 3.1 and addition A2;
  - StandardDistributions 10.4 and 11.1;
  - AnalyticNumberTheoryPartI 0.8, the second route of §4(b);
  - ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups 1.1, through Part III §6(a).
- **Compared only:** ConvexAnalysisAndDuality 1.4 and ExplicitPrimeCounting Layer 7.
- **Mathlib and Tau Ceti:** the names under Scope; Tau Ceti `TauCeti.simultaneous_dirichlet`,
  which DAT 0.4 records.

## Consumers

**PressureLawsAndTaggedPackets parts.**
- *Part V* (#40909): §1(a)–(f). It also restates "additive" and "bounded", which G9 asks it to cite
  instead.
- *Part III* (#40895): its arenas (§2) and prisms (§7) name §§2(b), 6 and 7 as their consumers.
- *Parts X–XII* (#40992, #40995, #40999): §§1, 2–3, 6–9 and 8(c).

**Other families.**
- *ActivationOfProjectedProducts:*
  - I (#41530): §§1–3(a);
  - II (#41536): §§1, 2, 3(a), 10, 11;
  - IV (#41538): §§2, 10(a), (c), (f).
- *SimultaneousArithmeticRealization I–V* (#41546, #41548–#41551):
  - §§2–3 (kits, reels, estates, the flow laws of a kit);
  - §§6(b) and 7;
  - §§10–11.

  SAR II should take traffic from here (G5).
- *SimultaneousFeasibilityOfPrices I* (#41540): §1(o), the order on tests.
- *RestrictionSpacesOfStations IV–V* (#41563, #41564): §7.
- *GlobalAndLocalRegisters I, III, IV* (#41566, #41568, #41569): Notation, §1 and §1(e).
- *ObstructionToMixing II* (#41707): §10.
- *InterpolationAtRetainedPlaces I–V* (#41808–#41812): §§1, 1(f), 2, 3(a), 6, 7, 8(b)–(c), 10, 11.

**Elsewhere.**
- *The library's own consumers:* `Analytic/Step.lean` (analyticStep), the ANG sector calculus, and
  `EllipticRank/Apex`.
- *Possible future citers:* through A1 and A2, any roadmap counting lattice points by a fundamental
  domain or computing Gaussian widths of sets pushed to infinity.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`, the key Parts I
    and II use.
  - Machine-written and not refereed.
  - Printed pages equal page positions; checked against the running heads.
  - Locators, checked in the PDF text:
    - Theorem 3.24, p. 122;
    - 3.4.18, p. 200, to 3.4.34, p. 228;
    - 3.4.24, p. 209; 3.4.30, p. 222; 3.4.31, p. 223;
    - §3.5, p. 231;
    - §3.9 with 3.9.2.1 and Definition 3.141, p. 288;
    - 3.9.2.4 and Definition 3.144, p. 290;
    - Definition 3.145, p. 291;
    - 3.9.2.5, p. 293; 3.9.2.6, p. 295; 3.9.2.7, p. 297;
    - 3.9.2.8, p. 300.
  - 3.4.24 counts places by Chebotarev's density theorem, whereas the library uses a pigeonhole
    over the Galois group. That is a comparison only; no density theorem is needed.
- **OAI26lib.** The formal library in the same repository at 25d68c0.
  - Licence: Apache-2.0; author-page; certified, keyed by `DeskTheory/Laws.lean`.
  - Read through the sources service at the same commit:
    - `DeskTheory/`: Bloom, Estate, Traffic, Grading, Probing, Crown, Sensors and Sweep;
    - `Flow/Motion.lean`, `Rectangle/Probe/Rebate.lean`;
    - `Analytic/Gaussian.lean`, `Analytic/Step.lean`;
    - `EllipticRank/Apex/Wind/Fresh.lean`.
  - The declarations I checked are where the filing puts them: exists_laws, exists_estate,
    Traffic, Traffic.grading, probing, Estate.angular, sensors, harvest, bloom, rebates,
    gaussian_of_place, analyticStep, weight_eq_mass, sectorChamber, sectorWall, and the Sweep
    lemmas recur, Source, next, dense_fin, monochrome, cover and prime.
  - The design reads the other files that the routes name in the same way.
- **The tree.** The roadmaps under Suppliers, read on main or at the heads named. No book or paper
  is needed: the standard facts are those roadmaps' sections or Mathlib.
- **No references request was filed;** every text was readable.

## Risks

- **R1. Sequencing.** Parts II and III are neither in the merge order nor in a pull request:
  - Part II is a claimed design, which waits for ArithmeticTensorProductFormulaPartX (its R1);
  - Part III is a claimed target with no triage yet.

  The section gate refuses citations of such roadmaps. So this design waits until both designs are
  accepted and in the order, then maps the filed Part II §§2–3, 11(c) and Part III §§1–9 citations
  to their README ids. Re-planning their objects here would duplicate ownership, so it is not an
  option.

  ArithmeticTensorProductFormulaPartII is a board package with no content pull request. Its ids
  give UNRESOLVED at the section check until it is ported; keep them, and report the lines.
- **R2. Part I's forward pointers are stale.** Part I's README (#7656) still describes a three-part
  plan in its Downstream consumers and Scope: Part II proves the instances, Part III the engines and
  packets. Under the filed twelve-part plan:
  - the instances are this part;
  - WAPI is Part III §9;
  - engines and packets are Parts V–XII.

  A revision of #7656 should re-point those sentences. That is outside this job; Part II's R2
  records the same issue.
- **R3. The acceptance test.** Part I's `Suggested.lean` declares the carriers of its Layers 1–2
  (signal models, worlds, tests, flows, setups, the interfaces) "not statable at the pins". The
  same holds here for §§2–3, 6–7, 9, 11 and C1–C2.
  - Priority for `Suggested.lean`:
    1. §§4, 5 and 8, which need Mathlib only;
    2. §10 and A2, with Λ, the width and the angular measure defined locally;
    3. A1;
    4. §1, if the flow carriers of Part I 1.6–1.8 can be written locally at reasonable size.
  - The rest is recorded as not statable, as Part I does.
  - No sorry'd data, no `set_option`, and no `.choose` in a definition. For example, `r_K` and
    `cap` are defined through existence statements or infima.
- **R4. Part I's `r_F` presupposes §8(c).** Part I 2.12 defines `r_F` as the radius of "the
  library's chosen tiling, within 1 of the least radius". That definition needs tilings to exist,
  which §8(c) proves. The design checks that Part I's definition is well posed without this part,
  for instance by an infimum, or by existence from the Mathlib facts its 2.13 already cites. If it
  is not, the existence clause of §8(c) belongs in Part I 2.12, which is still an open pull
  request, and §8(c) cites it. Otherwise the supply would run backwards.
- **R5. Unrefereed source; T2 statuses.** Everything rests on a machine-written, unrefereed
  manuscript and library, and nothing was built.
  - §§2–3, 6–7, 9 and 11 are outlines over large import closures. The filing counts 78 files for
    the rebates and 47 for the Gaussian coupons.
  - Only §§1, 4, 5, 8(a)–(c) and 10 have complete routes.
- **R6. Additions to main roadmaps.** A1 and A2 are gap units at the design stage. On *Needs:*
  lines they are cited in the layer form ("SieveMethodsAndPrimePatterns Layer 0, the section this
  roadmap adds after §0.11a"); elsewhere by exact id. Until the units are on main, the section
  check reports them.
- **R7. Ownership notes for other open targets.** Neither is a merge; each is one class or one set
  of definitions:
  - traffic is owned here, so SAR II cites it (G5);
  - Part V's "additive" and "bounded" are owned here (G9).
- **R8. Open suppliers may move.** Part I (#7656), ATPF (#7719), MUNR (#7675) and SPPT (#6836) are
  open pull requests. The design re-checks every cited id against their heads.
