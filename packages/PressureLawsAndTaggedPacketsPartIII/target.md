Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartIII
Base: PressureLawsAndTaggedPackets
Owner: none

## Scope

This is Part III of the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets.

- **Part I** is roadmap pull request #7656 (head 4300cfd), ported from the accepted board package. Its
  README numbers its sections 1.1–5.8.
- **Part II** is the claimed design #42128 (triage verdict part-ii).
- **Parts IV–XII** are filed board targets: #40900, #40909, #40971, #40973, #40984, #40990, #40992,
  #40995 and #40999.

Part I *states* the world rules, the tag rule and WAPI (2.1, on the worlds of 1.5) and the pressure
laws (2.2–2.5) as hypotheses. It proves no instance, and neither does the library file it cites (`WAPI.lean`).
This part supplies four interfaces that Part I and the later parts take as inputs. It restates them
from the formal library OAI26lib (`lean/OAI/NumberTheory/RankCircuits`):

1. **An arena at every finite place** (Arena, Arenas), built from chip agreement.
2. **WAPI**, proved on Part I's ring `W(A)` of two-sided ghost sequences.
3. **Witt prisms and the prism statement PrismAPI**, stated and proved.
4. **The local layer statement Local at the prime 2**, stated and proved.

Part I does not state the last two.

It owns four layers (filed numbering; G1 gives the README ids):

1. **Realizable profiles and arenas** (filed §§1–3).
   - §1: realizable profiles over a normed field, with least upper bounds along filters and
     compactness.
   - §2: tests of an arena, `Valid`, `Meets`, `Slabs`, `Stable`, tents, and the structure *arena*
     with its 21 clauses.
   - §3: pools, quotes, the arena of a pool, and arenas from chip agreement.
2. **The ghost ring and the world rules** (filed §§4–5).
   - §4: the adic structure of `W(A)`, heads, depth ideals, divisibility by `ξ` and by
     Teichmüller-type elements, units of `A_inf`.
   - §5: the world rules (i)–(ix) of Part I 2.1, at every scene and prime.
3. **Places and Witt prisms** (filed §§6–8).
   - §6: Frobenius elements at an embedding into `ℂ_p`, primes of degree one, integral weak
     approximation, uniformizing elements, the discriminant bound.
   - §7: prisms at `(v, J)`, PrismAPI and its consequences.
   - §8: PrismAPI holds.
4. **Branch kernels, the tag rule and layer structures** (filed §§9–10).
   - §9: kernels of the branch maps of `W(A) ⊗ 𝒪_K`; the tag rule and WAPI.
   - §10: layer structures; Local holds (and its form at every prime, G8).

**Imported by name and section, never restated** (ids at the heads named in Suppliers):

- *PressureLawsAndTaggedPackets (Part I).* G2 maps the filing's citations.
  - 1.1: scenes, frames, `M_F`, `q₁`, cells, slabs.
  - 1.2: Λ, mass, moment.
  - 1.3: signal models over `ℂ_p`, symbols, words, evaluation.
  - 1.4: `W(A)`, `ghost_j`, `D`, Teichmüller elements, `Deep_k`, `A_inf`, `ξ`, lifted projections,
    `wval`, `branch(v, j)`, `signal`.
  - 1.5: worlds, `Hit`, forward, `QuietThrough`, `Quiet`, `Tag`, `Carries`.
  - 1.6: Part I's reads and tests (§2 says that its tests are other objects).
  - 2.1: `Shift`, the world rules (i)–(ix), the tag rule, WAPI.
- *PressureLawsAndTaggedPacketsPartII*, filed §§1–5 (G1 of its triage gives ids 1.1–1.5):
  - §1: sites, `core`, `shift`, `Step`, `Mix_t`. Part II only cites these from
    ArithmeticTensorProductFormulaPartX filed §5, and this part cites the owner through it.
  - §2: configurations, validity, holding, `rangeLog`, and the operations of the Notation.
  - §3: the class Costs.
  - §4: means.
  - §5: engines, tapes, chip agreement.
- *MetricUltraproductsOfNormedRings* (MUNR): reduced products, the limsup seminorm and compactness
  of norm profiles (G6 maps the filed §§1(a), 2(a), 2(c), 4(a), 5(a)–(c)).
- *ArithmeticTensorProductFormula* 1.1: the Gaussian width `w` (clause copy of §2).
- *The tree, for §6.*
  - ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups (IRC) 1.1, 1.2(e), 8.1(c);
  - ArithmeticGaloisRepresentations 2.1;
  - AdelicAlgebraicGroups 4.1;
  - IrreducibilityCriteriaAndPrimeDivisors 6.2 and RamificationOfCompleteDiscretelyValuedFields
    §3a.1, for comparison only.
- *The tree, for the comparison of §4 and the additions (G7).*
  - PerfectoidSpaces P1.7, P1.16, P1.18, P1.33;
  - PerfectoidQuotients §0.2; PrismaticCohomology §0.65;
  - AInfCohomology AI.0.1–AI.0.2; RelativeFarguesFontaine §3.1;
  - VectorBundlesAndIsocrystals Layer 0;
  - PrismaticCohomologyPartIII §7.12, as the nearest counterpart of §§7–8, compared only.

**Boundaries.**

- *The comparison with Witt vectors of a tilt is not on any route.*
  - The comparison of §4 identifies `W(A)` with `W(R♭)`, `R` the unit ball, and the library's
    `A_inf` with Fontaine's `W(𝒪_(ℂ_p♭))`. No statement of this roadmap uses it.
  - Part I 1.4 says that neither it nor the library makes this comparison; this part adds it as a
    remark.
  - The five general statements it rests on are filed *additions* to roadmaps on main (G7). They
    are not targets of this roadmap's `Suggested.lean`.
- *Local worlds and evaluation algebras are not stated here.* The route of §3 is T2 and names them
  only by locator (`Virtual/Acquire.lean`, `Virtual/Evaluation.lean`). ActivationOfProjectedProducts
  Part IV filed §5 states them. What §3 does state is the pool, the quote and the arena of a pool
  (G5).
- *Later parts own the rest.*
  - Part IV builds the setup with the pressure laws from arenas (filed Part IV §2(b)), with
    harvest, rebates and coupons.
  - Part V and Part X own the gate step that consumes Local.
  - The prisms of ActivationOfProjectedProducts IV (filed §9) and the arenas of
    HyperfiniteLengthCategories VI are other objects with the same words. Each README says so once.
- *Part I's forward pointers are obsolete.*
  - Part I's *Downstream consumers* and *Scope* still describe a three-part plan: Part II proves
    WAPI, the laws, harvest, rebates and coupons, and Part III proves engines, the coarse input and
    packets.
  - This part follows the filed twelve-part plan and does not adopt those sentences (R2).

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** Many open targets cite this part by its filed numbers
(Consumers):

- §1(c), §2(a), §2(b), §3;
- §4(b)–(c), §4(e);
- §6, §6(a);
- §7 (with its Consequences), §8;
- §9(a)–(d), §10.

The tree's READMEs use `layer.section` ids, so a bare §n cannot be an id. Keep the filed number
recoverable:

- *Recommended:* the minor id is the filed number.
  - §§1–3 become 1.1–1.3;
  - §§4–5 become 2.4–2.5;
  - §§6–8 become 3.6–3.8;
  - §§9–10 become 4.9–4.10.
- *If a check refuses ids that are not contiguous:* use 1.1–1.3, 2.1–2.2, 3.1–3.3 and 4.1–4.2
  instead.
- *Either way:*
  - Conventions carries a table from every filed § to its README id;
  - the filed clause labels (a), (b), (i)… and the clause names of the arena (compact, stable,
    base, …, copy_bit) are kept.

The same rule as PressureLawsAndTaggedPacketsPartII's G1, for the same reason.

**G2. Citations of Part I.** The filing cites Part I by the numbering of Part I's own filing, not by
its README. These are the ids at head 4300cfd of #7656:

| Filed citation | Part I README id |
| --- | --- |
| §1 (scenes … `Carries`) | 1.1–1.5 |
| §1(b) (signal models, laws of the projections, symbols, words) | 1.3 |
| §1(c) (`W(A)`, ghosts, `D`, `Deep`, `A_inf`, `ξ`, `branch`, `signal`) | 1.4 |
| §1(d) (worlds, Hit, Quiet, Tag, Carries; worlds at 2 in §10) | 1.5 |
| §2(a) (Part I's tests) | 1.6 |
| §4 (`Shift`, world rules (i)–(ix), tag rule, WAPI) | 2.1 |
| §5 (the pressure laws) | 2.5, with 2.2–2.4 for `Laws` |
| §13 (an addition to IRC §1.1) | none: see below |

Two filed claims do not hold at that head. The design states what is true.

- *"Part I §5 names in its Status the arena as the input of its pressure laws."* Part I 2.5 states
  `Laws` without mentioning arenas. Arenas enter the pressure laws only through Part IV's
  construction of a setup with `Laws` (filed Part IV §2(b); library `DeskTheory/Laws.lean`).
- *"Uniqueness and order at an unramified prime are the addition to IRC §1.1 that Part I §13
  carries."* Part I has no such section and no addition (its `additions.json` is empty). Its 5.2
  cites three declarations, and §6(a) cites the same ones:
  - Mathlib `IsArithFrobAt.exists_of_isInvariant`;
  - Mathlib `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`;
  - Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`.

  No addition to IRC is needed.

**G3. Notation clashes with Part I.**

- *`ϖ`.* Part I 1.4 and its Conventions ("the Teichmüller parameter") use `ϖ` for a Teichmüller
  lift of `p` in `A_inf`, with `ξ = p − ϖ`. The filing uses:
  - `[p♭]` for that element (§4(b), (d));
  - `ϖ ∈ 𝒪_K` for an element with `|w(ϖ)| = ρ_p` (§6(d), §8, §10).

  Keep Part I's `ϖ` for the Teichmüller lift, say once that `[p♭]` denotes it, and rename the
  element of `𝒪_K`. For instance, call it `π`, a *uniformizing element above `p`*.
- *`A_inf`.* Part I's `A_inf` is `W(ℂ_p)`, the ring of ghost sequences. In the comparison and in
  the additions, `A_inf` is Fontaine's `W(𝒪_(C♭))` (PerfectoidSpaces P1.33).
  - Distinguish them in the README.
  - Write the comparison as an isomorphism between the two, by additions (i) and (ii) with
    `R = 𝒪_(ℂ_p)`.

**G4. §4(e) is Part I's; §4(b) generalises a bullet of Part I.**

- *§4(e).* Part I 1.4 (third bullet) already states most of §4(e):
  - the lifted projections preserve `W(A)`;
  - they satisfy the laws of 1.3 over `A_inf`;
  - they commute with ghosts;
  - they preserve `D`-fixedness.

  So §4(e) is a pointer to Part I 1.4, with no target, and keeps its label so that Part X's
  citation of "§4(e)" resolves. Its one new clause is the shift identity
  `φ_i ∘ e^W_(F,U) = e^W_(F,p^iU) ∘ φ_i`. State it in §4(e), T1 from Part I 1.4 (the shift moves
  ghost indices). Alternatively, ask Part I to add it while #7656 is open. The library route
  (`WAction.lean`, by induction on digits and cuts) is recorded as the route of Part I's bullet,
  not as a new target.
- *§4(b).* Its last clause (every `c ∈ ℂ_p` with `|c| ≤ 1` is `ghost_0` of a Teichmüller element of
  `A_inf`) generalises Part I 1.4's bullet "Teichmüller lifts of `p` exist". The README says that
  the bullet is the case `c = p`.

**G5. §3 states the arena of a pool, not only its existence.** ActivationOfProjectedProducts IV
filed §8(a) proves that *the arena of a pool* is a bank: the arena whose cost is the mean of the
quotes. So it needs the construction named, as the library has it: `Virtual/Arena.lean`,
`Pool.arena` (a definition) and then the theorem `arena`. State §3 in three clauses:

- **Definitions.**
  - A *pool* at `v`: an index set `I` (in the universe of the algebras), engines `E_i` over a set
    `R` of row names at `v`, and a mean `m` on `I`. For every finite nonempty `α` and valid `c`,
    `i ↦ E_i(c, empty tape)` is real and bounded, with mean `C_v(c)`.
  - The *quote* `quote_E(c, ts)`: the cost of `E` at `c` with an implementing tape of `ts`
    (`Virtual/Implement.lean`, `Virtual/Quote.lean`). Its independence of the tape and its two
    bounds are clauses of the definition's lemma.
  - The *arena of the pool* has:
    - `cost(c, ts)`, the `m`-mean of `i ↦ quote_(E_i)(c, ts)`;
    - `N(c, ts, ·)`, the largest family that is realizable at every centre and satisfies
      transport, wall, test and sensor (it exists by §1(b)).
- **(a)** The arena of a pool is an arena for `C` at `v`. T2, by the filed route (2)–(4).
- **(b)** The filed statement: chip agreement of `C` and `v` gives a pool, with `R` the row names
  of the scene over `ℂ_p`, hence an arena. T1 from (a).
- **(c)** The composite (as in PressureLawsAndTaggedPacketsPartII G6).
  - *Statement:* for every scene with modular prices and every number field `K` there are costs
    over `(S, K)` with Arenas, that is, an arena at every prime and every `v : K → ℂ_p`.
  - *Route:* T1 from PressureLawsAndTaggedPacketsPartII filed §11(c) and (b).
  - *Library:* `Spectrum/Arena.lean` (Arenas) and `EllipticRank/Apex/Bank/FromScene.lean`.

The local worlds, evaluation algebras, taps and fences of the route stay named by locator (Scope,
Boundaries). The README lists the files whose proofs the filer did not follow, as filed.

**G6. §1 over a normed field `L`, and the use of MUNR.**

- *The definition over `L`.* Part I 1.3 defines signal models over `ℂ_p` only. §1 needs them over
  every normed field `L` (clauses (c) and stable).
  - §1 states that definition locally; the case `L = ℂ_p` is Part I 1.3. It notes that the
    definition belongs in Part I 1.3 if #7656 is revised.
  - A Check: over an archimedean `L` only the zero algebra has an ultrametric norm, since
    `‖2a‖ = 2‖a‖` and `‖a + a‖ ≤ ‖a‖`.
  - Realizability is stated with the algebra in a fixed universe, with clause (b)'s lift. In the
    README: "an algebra of the size of the index sets"; the Lean universe goes to `Suggested.lean`.
- *Map the filed MUNR citations* to the README of #7675 (head 7fcc237):

  | Filed citation | MUNR README id |
  | --- | --- |
  | §1(a) (bounded families, the limsup seminorm) | 1.1 |
  | §2(a) (algebra structure) | 2.1–2.2 |
  | §2(c) (coordinatewise contractive maps) | 2.3, with 1.5 |
  | §4(a) (ultrametric, power-multiplicative, `‖1‖ ≤ 1` along filters) | 2.5 |
  | §5(c), last sentence (profile of a reduced product) | 4.2 |
  | §5(a) (profile of an ultraproduct) | 4.2 |
  | §5(b) (compactness) | 4.3, with 4.4 |

- *Two differences from MUNR's structures* (4.1, 4.4). The route must handle both, and says so.
  - *Contractive operators.* MUNR's operators are all contractive. A signal model has `e_(F,U)` for
    every `U ⊆ M_F`, contractive only for cells. Every law of Part I 1.3 and every word uses cells
    only (`M_F` and `∅` are cells). So the reduced product carries the projections of cells, and
    the others are fixed in any way the laws allow, for instance as `0`.
  - *Conditional laws.* The products law and the tandem law are not identities in MUNR 4.4's sense.
    The filed argument passes them through the completion: replace a fixed element's
    representatives by their projections.

**G7. The comparison and the five filed additions.** A design may not withdraw a filed addition.
Each addition is a general statement, absent from the roadmap it extends. I checked PerfectoidQuotients
§0.2, PerfectoidSpaces P1.16 and P1.18, AInfCohomology AI.0.1–AI.0.2 and RelativeFarguesFontaine
§3.1 at main. Each has a route written in the filing. The design records them in the package's
`additions.json` and in the README's comparison paragraph, with the filed labels:

- **A1 (PerfectoidQuotients §0.2, after its maps `θ_r`) = filed (i).** For `R ≠ 0` p-torsion-free
  and p-adically complete:
  - `x ↦ (θ_j(x))_(j∈ℤ)` is an injective ring map `W(R♭) → ∏_ℤ R` that carries `φ` to the shift;
  - its image is the set of sequences all of whose `Δ`-iterates lie in `R`.
- **A2 (PerfectoidSpaces P1.16, after *witt-vectors-of-perfect-plus-ring* (c)) = filed (iii).**
  In `W(P)`, `P` a perfect `𝔽_p`-algebra, the Witt vectors whose first `k` Teichmüller digits lie
  in `aP` form the ideal `([a], p^k)`.
- **A3 (PerfectoidSpaces P1.18, after Fontaine's θ) = filed (ii) and (iv).**
  - (ii) `ker θ_j = ξ_j W(R♭)` for the filed class of `𝒪_C`-algebras `R` (p-root-closed in
    `R[1/p]`), whether or not `θ_j` is onto; `ξ_j` is a nonzerodivisor; and the generator criterion
    holds.
  - (iv) In `A_inf`, distinct `ξ_i` generate distinct primes, products of their powers divide
    exactly when each power does, and `A_inf/(ξ_i, ξ_j) ≅ 𝒪_(C♭)/(p♭)^(p^(−max(i,j)))`.
- **A4 (RelativeFarguesFontaine §3.1, after its principal regular kernel) = filed (v).**
  - `A_inf ⊗_ℤ 𝒪_K` decomposes into ramified Witt vectors over the primes above `p` and the
    residue embeddings.
  - The kernels of the evaluations `ev_(j,κ)` are principal and regular.
  - Their product is generated by `ξ_j ⊗ 1`.

I checked the filed routes of (iii), (iv) and of the step "(ξ_i, ξ_j) contains `[p♭]^(p^(−i))`
times a unit" by hand. The design checks the rest. All five carry the status "T1, written here; not
in the collection's Lean". None is used on a route of this roadmap, as filed.

**G8. Generality: final targets beside the filed ones.**

- *§6(d), every number field.* For every number field `K` and prime `p` some `π ∈ 𝒪_K` has
  valuation 1 at every prime above `p` (CRT, Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`).
  The filed (d) is the Galois case, where `|w(π)| = ρ_p` for every `w`.
- *§6(e), every number field.* `v_p(disc K) ≥ Σ_(𝔭|p) f_𝔭(e_𝔭 − 1)`, by Mathlib
  `absNorm_differentIdeal` and `pow_sub_one_dvd_differentIdeal`. The filed (e),
  `diffLog(K, p) ≥ (log p)/2` for Galois `K` and `p | disc K`, follows when all `e_𝔭 = e_p ≥ 2`.
  It is false without Galois. In the cubic field of discriminant −23, `23 = 𝔭₁²𝔭₂`, and
  `diffLog = (log 23)/3`.
- *§10 at every prime.*
  - Define a *layer structure at `p`* by the filed clauses with:
    - `2` replaced by `p`;
    - `x² ∈ L_(2n+1)` replaced by `x^p ∈ L_(pn+1)`;
    - `2^k` replaced by `p^k`;
    - `ℂ_2` replaced by `ℂ_p`;
    - the band condition `2a_b < b_b` replaced by `p·a_b < b_b`.
  - Define *Local_p* accordingly.
  - State "Local_p holds, with `π` of §6(d) and `r = e_p`" as a final target beside the filed
    Local, which is its case `p = 2` and stays the target the consumers cite.
  - *Route:* the filed one. Its algebraic steps are written there for every `p`; the one
    `p = 2`-specific step, "`π | x²` gives `π | x^(p^f)`", reads "`π | x^p` gives `π | x^(p^f)`".
    The padding clause reads quietness on the shell `(a, pa)` of world rule (vi), which Part I 2.1
    states at every `p`.
  - *Status:* T2, written here; the library has `p = 2` only. Risk R6 covers a clause that might not
    carry over.
- *Kept as filed.*
  - PrismAPI (fine) and §9(a) are for Galois `K`. The prism's colours are `Gal(K/ℚ)`, and the route
    uses the uniform `e_p`, `f_p` and residue count `q` at every node, which fail for non-Galois
    `K`. No source supports a general form, and every consumer takes `K` Galois.
  - §1, §5 and §6(a)–(c) are already general.

**G9. Statuses and what the library has.**

- *§6(e).* The library has §6(e) only inside `Spindle/Different.lean`, as a lemma on prism data. §6
  states it as its own theorem: T1 by the written route.
- *§9(d) (WAPI holds).* It has no declaration. It is the composition that `EllipticRank/Production.lean`
  (production) makes. T1 from §9(c) and §8.
- *T2 statements.* §§3(a), 4, 5, 8, 9(a)–(c) and 10 are T2: exact statements, outlines of the
  library's steps. The README must not upgrade them.

**G10. Locators.**

- *The manuscript* is cited only by printed numbers, never by `build/main.tex` lines (the filing
  uses such lines). The numbers checked in the PDF are under Sources.
- *The library* is cited by path and declaration name; line numbers go in the report only. Some
  filed lines have drifted at commit 25d68c0 (the report lists them). The declarations are:
  - realize_filter, realize_sup, realize_lift, compact;
  - Arena, Arenas, Pool.arena, arena;
  - worldRules, tagRules, wapi_of_prism;
  - WPrism, PrismAPI, prismAPI;
  - Layers, Local, encoderLocal.
- *Library identifiers* appear in plain type. Only the filed names Arena, WAPI, PrismAPI, Local,
  Hit, Tag and Quiet are kept as this roadmap's names.

**G11. Layer names.** Layers are named by their mathematics:

1. *realizable profiles and arenas*;
2. *the ghost ring and the world rules*;
3. *places and Witt prisms*;
4. *branch kernels, the tag rule and layer structures*.

The filed name of Layer 4 ("tags, WAPI, layers at 2") is replaced by the fourth name, because WAPI
is a library name and the layer is not only at 2 (G8).

## Final targets

Notation and status words are as filed: T1, a complete route; T2, an exact statement with an
outline of the library's steps; *definitions*. Library paths are under
`lean/OAI/NumberTheory/RankCircuits` (OAI26lib, commit 25d68c0). Each item restates every clause of
the filed section in the design's own words. The summaries below fix the objects and the
corrections, not the clause lists.

### Layer 1: realizable profiles and arenas

- **T1 (§1) Realizable profiles.**
  - *Definitions:* signal models over a normed field `L` (G6), with Part I 1.3 as the case
    `L = ℂ_p`. A function on words is *realizable* if it is the norm profile of the evaluation in
    some signal model with a symbol.
  - *(a)* For every family of realizable functions and every filter `l`: some realizable `n` has
    `n(w) ≤ c` iff `c ≥ 0` and `N_i(w) ≤ c′` for `l`-most `i`, for every `c′ > c`. Improper `l`
    gives `n = 0`.
  - *(b)* The supremum case. Realizability with a smaller universe lifts.
  - *(c)* For every scene and every normed field, the realizable functions on the words over a
    finite `α` form a compact set in the product topology.
  - *Status:* T1 by the filed route: reduced product, completion, idempotent argument, MUNR
    (G6).
  - *Library:* `Virtual/Profiles.lean` (realize_filter, realize_sup, realize_lift, compact),
    `Virtual/Yard.lean`, `Virtual/Completion.lean`, `Spectrum/Model.lean`.
- **T2 (§2) Tests and arenas.**
  - *Definitions, as filed:*
    - windows; tests `(F, U, x, w, h, d)` (distinct from Part I 1.6's tests);
    - holding, shift, pull and `Mix_t` of tests;
    - `Valid`, `Meets`, `Slabs`, `Stable(S, L)`;
    - `tent_z`, `lo_z`, `hi_z`;
    - the structure *arena for `C` at `v`*, with clauses compact, stable, base, prod, pull, mono,
      free, convex, move, copy, mask_zero, model, extend, transport, wall, test, add_test, sensor,
      add_sensor, add_shift_sensor and copy_bit, and the validity hypotheses as filed;
    - *Arenas for `C`*: an arena at every prime and every `v`.
  - *The filed Checks:* the empty configuration is valid only for one label; clauses on a test are
    vacuous for `ts = ∅` except add_test.
  - *Library:* `Spectrum/Test.lean`, `Spectrum/Arena.lean` (Arena, Arenas).
- **T3 (§3) Arenas from chip agreement.**
  - (a) the arena of a pool is an arena (T2);
  - (b) the filed statement, chip agreement gives an arena (T1 from (a));
  - (c) costs from modular prices carry Arenas (T1, composite).

  See G5. *Library:* `Virtual/Arena.lean` (Pool.arena, arena), `Virtual/Pool.lean`,
  `Virtual/Quote.lean`, `Virtual/Logic.lean`, `Virtual/Prices.lean`, and the files named by the
  filed route.

### Layer 2: the ghost ring and the world rules

- **T4 (§4) The ghost ring.** `A` is as filed: a complete ultrametric normed commutative
  `ℂ_p`-algebra with `‖1‖ ≤ 1` and power-multiplicative norm. `W(A)` is Part I 1.4's ring.
  - *(a)* `p` is regular; `⋂ p^n W(A) = 0`; p-adic completeness; `1 + px` is a unit.
  - *(b)* Teichmüller elements, heads, and every `c` with `|c| ≤ 1` as a Teichmüller `ghost_0`
    (G4).
  - *(c)* `Deep_k` by heads, and as the ideal `(t, p^k)`.
  - *(d)* Divisibility by `t` with `ghost_j(t) = 0`; `ξ`; units of `A_inf`.
  - *(e)* A pointer to Part I 1.4, plus the shift clause (G4).
  - *Status:* T2.
  - *The comparison paragraph* (G3, G7) is a remark, not a target.
  - *Library:* `WBase.lean`, `W/Adic.lean`, `W/Depth.lean`, `W/Xi.lean`, `WAction.lean`.
- **T5 (§5) The world rules hold.** For every scene and prime, rules (i)–(ix) of Part I 2.1. T2,
  with the library's lemma for each rule as filed. *Library:* `W/Rules.lean` (worldRules) and
  `W/{Transport, Slope, Carry, Digit, Shell, Mesh, Quiet}.lean`.

### Layer 3: places and Witt prisms

- **T6 (§6) Places.** Definitions as filed: `Unram`, Frobenius at `v`, `Frob_v`, `diffLog`, `e_p`,
  `f_p`, `ρ_p`.
  - *(a)* For Galois `K`: existence of a Frobenius at `v`; uniqueness and order `f_p` when
    unramified; `Unram ⟺ e_p = 1`. From AGR 2.1, IRC 1.1 and 1.2(e), and the Mathlib and Tau Ceti
    declarations of G2; Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`.
  - *(b)* Primes `p > n` of degree one with residue maps; for Galois `K`, `Frob_v = 1`. From IRC
    8.1(c) and 1.2(e). The library's elementary route is compared with ICPD 6.2.
  - *(c)* Integral denominators prime to `p`; integral weak approximation at the embeddings above
    `p`. From CRT and AAG 4.1.
  - *(d)* and *(d′)*: the uniformizing element, Galois case and every number field (G8).
  - *(e)* and *(e′)*: the discriminant bound, Galois case and every number field (G8).
    RamificationOfCompleteDiscretelyValuedFields §3a.1 is cited for the exact exponent, compared
    only.
  - *Status:* T1 throughout.
  - *Library:* `Place/{Frobenius, Inertia, Split, Weak, Uniformizer}.lean`,
    `Spindle/Different.lean`.
- **T7 (§7) Witt prisms.** Definitions as filed:
  - shifts `j ≤ J`, nodes `(j, σ)`;
  - the prism at `(v, J)`: `(R, u, μ, map, e_j, Ξ_j, β, c)`, with every filed condition;
  - PrismAPI, with its clauses *fine* (Galois `K`, `μ < ε`) and *local fractions*.

  The README says once that this prism is not a prism in the sense of PrismaticCohomologyPartIII
  §7.12.
  - *Consequences:* each `β(i)` is prime; `eval_i(β(k)) ≠ 0` for `i ≠ k`; integers prime to `p` are
    units of `R`; the unramified overlap formulas. T1.
  - *The filed Check:* `K = ℚ`.
  - *Library:* `Prism.lean` (WPrism, PrismAPI, and its lemmas beta_prime, eval_beta_ne_zero,
    nat_unit, c_unram, c_unram_lt).
- **T8 (§8) PrismAPI holds.** T2, by the filed route:
  - local fractions from §6(c);
  - fine from steps (1)–(7): the `φ_f`-fixed base, the localised polynomial ring, the marker, the
    loom, the strands, the nodes and the discriminant;
  - the comparison with Breuil–Kisin is a remark.

  *Library:* `Spindle/Prism.lean` (prismAPI) and `Spindle/{Base, Surface, Strand, Marker, Loom,
  Nodes, Different}.lean`.

### Layer 4: branch kernels, the tag rule and layer structures

- **T9 (§9) Branch kernels, the tag rule, WAPI.**
  - *(a)* For Galois `K`, a prism and a node `i`: the kernel of `W(A) ⊗ 𝒪_K → A` at `i` is
    generated by the image of `β(i)`, its powers by the powers, and products of powers of distinct
    images divide exactly when each power does.
  - *(b)* Under PrismAPI, the tag rule of Part I 2.1 holds at every scene and prime.
  - *(c)* Under PrismAPI, WAPI holds.
  - *(d)* WAPI holds (G9).
  - *Status:* T2 for (a)–(c); T1 for (d).
  - *Library:* `W/Branch.lean`, `Over/Embeddings.lean`, `W/Tag.lean` (tagRules), `W/Rules.lean`
    (wapi_of_prism), `EllipticRank/Production.lean` (production).
- **T10 (§10) Layer structures and Local.**
  - *Definitions as filed:* a layer structure `(π, r, w)` for a world at 2 (every filed clause);
    *Local*.
  - *Statement:* Local holds, with `π` from §6(d) at `p = 2` and `r = e_2`. T2, by the filed
    route: `Q = W(A)/N_w`, `L_n` the preimage of `π^n(Q ⊗ 𝒪_K)`, the elementary algebra, then
    silence, decode and padding.
  - *(T10′, G8)* Layer structures at `p` and Local_p, for every prime; Local is the case `p = 2`.
  - *Library:* `Sharp/Layers.lean` (Layers, Local), `W/Tint.lean`, `W/Layers.lean` (encoderLocal).

### Additions to suppliers (filed; not targets of this roadmap)

A1–A4 of G7: PerfectoidQuotients §0.2; PerfectoidSpaces P1.16 and P1.18; RelativeFarguesFontaine
§3.1. Each is T1 by the filed route. Each goes to `additions.json`.

## Suppliers

**On main**, in the merge order where open pull requests touch them. This part comes after all of
them.

- *For the comparison and the additions.*
  - PerfectoidQuotients (position 35): §0.2.
  - AInfCohomology (98): AI.0.1, AI.0.2.
  - PrismaticCohomology (99): §0.65.
  - PrismaticCohomologyPartIII (101): §7.12, compared only.
  - VectorBundlesAndIsocrystals (147): Layer 0, ramified Witt vectors.
  - RelativeFarguesFontaine (150): §3.1.
  - PerfectoidSpaces (main, untouched): P1.7, P1.16, P1.18, P1.33.
- *For §6.*
  - RamificationOfCompleteDiscretelyValuedFields (2): §3a.1, compared only.
  - AdelicAlgebraicGroups (65): 4.1.
  - ArithmeticGaloisRepresentations (72): 2.1.
  - ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups (main): 1.1, 1.2(e), 8.1(c).
  - IrreducibilityCriteriaAndPrimeDivisors (main): 6.2, compared only.

**Open pull requests and designs of this family:**

- **PressureLawsAndTaggedPackets** (Part I; #7656, head 4300cfd; merge-order position 61): 1.1–1.6,
  2.1, 2.5 (G2).
- **MetricUltraproductsOfNormedRings** (#7675, head 7fcc237; position 512): 1.1, 1.5, 2.1–2.3, 2.5,
  4.2–4.4 (G6).
- **ArithmeticTensorProductFormula** (#7719; position 522): 1.1.
- **PressureLawsAndTaggedPacketsPartII** (design #42128, claimed; not yet in the merge order):
  filed §§1–5, and §11(c) for T3(c). It must precede this part.
- **ArithmeticTensorProductFormulaPartX** (design #42130; not yet in the merge order): filed §5
  (sites, `core`, `shift`, `Step`, `Mix_t`), reached through Part II §1. It must precede Part II
  and this part (R1).

**Mathlib** (each checked at the pin):

- `PadicComplex`, `UniformSpace.Completion`, `Ultrafilter`;
- number fields and `𝓞 K`, `NumberField.discr`, `NumberField.absNorm_differentIdeal`,
  `pow_sub_one_dvd_differentIdeal`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`;
- `IsArithFrobAt`, `IsArithFrobAt.exists_of_isInvariant`,
  `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`;
- `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`,
  `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`;
- `IsDedekindDomain.exists_forall_sub_mem_ideal`, `IsLocalRing`, `TensorProduct`;
- for the comparison: `WittVector`, `PreTilt`, `WittVector.fontaineTheta`.

**Tau Ceti:** `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (§6(a)).

## Consumers

Each cites the filed numbers (G1).

- **PressureLawsAndTaggedPacketsPartIV** (#40900): §§1(c), 2(b), 6(a), 7 with its Consequences,
  9(a), 9(c). Its setup with the pressure laws is built from arenas.
- **PressureLawsAndTaggedPacketsPartV** (#40909): §§7, 8, 10. The gate step takes PrismAPI and Local.
- **PressureLawsAndTaggedPacketsPartVII** (#40973): §10.
- **PressureLawsAndTaggedPacketsPartX** (#40992): §§4(b)–(c), 4(e), 7, 8, 9(a), 9(b), 10.
- **PressureLawsAndTaggedPacketsPartXII** (#40999): §§7–8, 9.
- **ActivationOfProjectedProducts.**
  - III (#41537): §2(a), windows.
  - IV (#41538): §§1, 1(c), 2(a), 2(b), 3 (the arena of a pool and its quotes, G5), 4(b)–(c),
    9(d).
- **SimultaneousArithmeticRealization** I–V (#41546, #41548, #41549, #41550, #41551): §§7–8
  (PrismAPI), 9(a), 9(c), 9(d).
- **RestrictionSpacesOfStations** I–VI (#41560–#41565): §§6, 6(a), 7 with its Consequences, 8.
- **InterpolationAtRetainedPlaces** III–V (#41810, #41811, #41812): §§7, 8, 9(c), 9(d).
- **The library's own consumers:**
  - `EllipticRank/Production.lean` (production), which composes prismAPI and wapi_of_prism;
  - `DeskTheory/Laws.lean` (Part IV), which consumes arenas;
  - `Sharp/Gates.lean` (Part V), which consumes Local.
- **Possible future citers:**
  - roadmaps needing compactness of norm profiles of normed algebras with projections (§1);
  - the general places statements of §6;
  - the additions A1–A4, through the roadmaps they extend.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - *Where:* the authors' repository openai/math at commit 25d68c0, file `paper.pdf`.
  - *Licence:* Apache-2.0; class author-page; certified in `sources.toml`. Parts I and II use the
    same key.
  - *Caveats:* machine-written, not refereed. Printed page numbers equal page positions (checked on
    the running heads).
  - *Locators, checked in the PDF text:*
    - Definition 3.12, "Banach ultraproduct": p. 118;
    - Definitions 3.64–3.65: p. 187;
    - 3.4.10: p. 188;
    - 3.4.11: p. 190;
    - 3.4.12: p. 191, and its paragraph "Outer limits": p. 192;
    - 3.4.13: p. 192;
    - 3.4.14: p. 194;
    - Definition 3.76: p. 195;
    - 3.4.15: p. 196;
    - 3.4.16: p. 197;
    - 3.4.17: p. 198;
    - Definition 3.108, "Gaussian stock": p. 233;
    - Definition 3.117, "Level in the power lemma": p. 246.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory`.
  - *Licence:* Apache-2.0; author-page; certified, keyed by `RankCircuits/Virtual/Arena.lean`.
  - *Files read through the sources service, with the headline declarations found:*
    - `Spectrum/Arena.lean`, `Virtual/Profiles.lean`;
    - `W/Rules.lean`, `W/Tag.lean`, `W/Branch.lean`;
    - `Prism.lean`, `Spindle/Prism.lean`;
    - `Sharp/Layers.lean`, `W/Layers.lean`;
    - `EllipticRank/Production.lean`.
  - *For the design:* it reads the other files that the routes name in the same way.
- **Nothing else is needed.**
  - No book or paper is cited by the filing.
  - The classical facts of the comparison (tilts, θ, Witt vectors of perfect rings, primitive
    elements) are cited through the Tau Ceti roadmaps that state them, with those roadmaps' own
    references.
  - The routes of the additions and of §1 are the filer's own.
  - No references request was filed.

## Risks

- **R1. Sequencing.**
  - Part II (design #42128) must be accepted and in the merge order first.
  - Through Part II §1, this part needs ArithmeticTensorProductFormulaPartX filed §5, which is not
    in the merge order. Part II's triage R1 explains that wait; this part inherits it.
  - MUNR (#7675) and ArithmeticTensorProductFormula (#7719) are open pull requests. Their ids (G6)
    must be re-checked at the heads current when the design is written.
- **R2. Part I's README.**
  - Its forward pointers describe the old three-part plan (Scope, Boundaries).
  - Two filed claims about Part I do not match its README (G2).
  - A revision of #7656 should re-point the *Downstream consumers* and *Scope and ownership*
    sentences: WAPI, PrismAPI, arenas and Local are this part's; laws, harvest, rebates and coupons
    are Part IV's; engines, the coarse input and packets are Parts V–XII'. That is outside this job;
    the worker or a maintainer handles it. Part I may also take the general signal models of G6 and
    the shift clause of G4.
- **R3. Size of the acceptance test.** `Suggested.lean` must restate locally every supplier
  definition it uses:
  - Part I's scenes, cells, signal models, words, `W(A)` and worlds;
  - Part II's configurations, Costs, Engine, means and chip agreement;
  - the Gaussian width.

  The arena alone has 21 clauses, and a prism has eight data fields and 29 conditions. No sorry'd
  data, no `set_option`. The
  universes of §1 (an index set and algebras in one universe above `L`) must match how MUNR fixes
  its universe. Priority if not everything elaborates:
  1. T6, with (d′) and (e′): Mathlib only.
  2. T4(a)–(d), with a local `W(A)`.
  3. T7–T8 (PrismAPI) and T9(a).
  4. T1.
  5. T10 and T10′.
  6. T5 and T9(b)–(d), which need the world rules.
  7. T2–T3, which need Part II's classes.
- **R4. Unrefereed source; T2 statuses.**
  - Everything rests on a machine-written, unrefereed manuscript and library, consulted as text and
    not built.
  - The filer did not follow the proofs of `Virtual/{Acquire, Tap, Evaluation, Fence, Split, Band,
    Execute, Dominated, Probe}.lean`. The README keeps that sentence and the T2 statuses.
- **R5. Notation.** The `ϖ` and `A_inf` clashes of G3 would make citations ambiguous across Parts I,
  III, IV, V and X. The design fixes them once in Conventions.
- **R6. The general Local_p (G8).** If the design finds a clause whose route does not carry over to
  odd `p`, the most likely being the padding clause:
  - it states Local_p with the clauses that do;
  - it names the failing clause and the reason in the README;
  - it keeps the filed Local at 2, which the consumers need, unchanged.
- **R7. Additions to main.** A1–A4 extend four roadmaps on main. AInfCohomology,
  RelativeFarguesFontaine, VectorBundlesAndIsocrystals and PrismaticCohomology are touched by the
  open pull request #4629. The additions are written against their heads at the time and say where
  they go.
