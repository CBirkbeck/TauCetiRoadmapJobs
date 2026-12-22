# Triage report: TARGET-PressureLawsAndTaggedPacketsPartIII (board issue #40895)

**Verdict.**

- *Verdict:* `part-ii`.
- *Name:* PressureLawsAndTaggedPacketsPartIII.
- *Base:* PressureLawsAndTaggedPackets (Part I, roadmap pull request #7656).
- *Binding corrections:* eleven (G1–G11 of `target.md`), three of them adding general final
  targets beside the filed ones (G8).

## What I read

- The whole filed text (`packages/PressureLawsAndTaggedPacketsPartIII/filed.md`), §§1–10 with
  Notation, Owned elsewhere, the comparison and the five additions of §4.
- Part I's README and `Suggested.lean` at #7656 (head 4300cfd), through `roadmaps show`; its board
  package (`packages/PressureLawsAndTaggedPackets/`: target.md, README.md, additions.json,
  sources.toml).
- Part II's triage file (`packages/PressureLawsAndTaggedPacketsPartII/target.md`), which I used as
  the model for the id table (G1) and the treatment of Part I's citations (G2).
- MetricUltraproductsOfNormedRings' README at #7675 (head 7fcc237), Layers 1, 2 and 4.
- ArithmeticTensorProductFormula's README at #7719: 1.1 is the Gaussian width.
- *On main:* the cited sections of
  - PerfectoidSpaces (P1.7, P1.16, P1.18, P1.33), PerfectoidQuotients (§0.2),
    PrismaticCohomology (§0.65), AInfCohomology (AI.0.1, AI.0.2), RelativeFarguesFontaine (§3.1);
  - VectorBundlesAndIsocrystals (Layer 0), ArithmeticGaloisRepresentations (2.1),
    ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups (1.1, 1.2(e), 8.1(c));
  - IrreducibilityCriteriaAndPrimeDivisors (6.2), AdelicAlgebraicGroups (4.1),
    RamificationOfCompleteDiscretelyValuedFields (§3a.1), PrismaticCohomologyPartIII (§7.12).

  All exist with the content the filing uses.
- *Board issues, read-only through `gh issue view`*, to compare open targets by object and to list
  how consumers cite this part:
  - Parts IV, V, VI, VII, VIII, IX, X, XI, XII;
  - ActivationOfProjectedProducts III, IV, V;
  - SimultaneousArithmeticRealization I–V;
  - RestrictionSpacesOfStations I–VI;
  - InterpolationAtRetainedPlaces III–V;
  - HyperfiniteLengthCategories VI;
  - SimultaneousNearMinimizers;
  - GlobalAndLocalRegisters I–V;
  - ObstructionToMixing III;
  - EllipticCurveEnvironments;
  - SimultaneousFeasibilityOfPrices IV.
- The merge order (`merge-order/ORDER.txt`), the open pull-request index and the board packages
  index of this job.

## Consolidation (step 0)

No open target or design plans the same theory. Checked by object.

- **ActivationOfProjectedProducts IV** (#41538).
  - Its "prisms" (filed §9: tints, spots, facets, light) are other objects. Its filing says that
    "the prisms of PL III §7 … are other objects".
  - It *consumes* this part: §§1, 1(c), 2(a), 2(b), 3, 4(b)–(c), 9(d).
  - Its §8(a) needs the arena *of a pool*, not only an arena. Hence G5.
  - Its §5 states the local worlds that this part's §3 route only names. Hence the boundary in
    Scope, which keeps a single owner.
- **HyperfiniteLengthCategories VI** (#41557). Its "arenas" are arenas at a scale (objects,
  points, laws in a residue field). They are other objects.
- **RestrictionSpacesOfStations IV** (#41563). "Lattices in the localised ring of a prism" are
  built on this part's prisms: it cites PL-III §§6(a), 7, 8 as owned elsewhere. It is a consumer.
- **SimultaneousArithmeticRealization I–V and InterpolationAtRetainedPlaces III–V.** They take
  WAPI and PrismAPI as instance arguments and cite §§7–9. They are consumers.
- **PressureLawsAndTaggedPackets IV, V, VII, X, XII.** They cite §§1(c), 2(b), 4, 6(a), 7–10.
  They are consumers. Parts VI, VIII, IX and XI cite nothing of this part.
- **SimultaneousNearMinimizers, GlobalAndLocalRegisters, ObstructionToMixing,
  EllipticCurveEnvironments, SimultaneousFeasibilityOfPrices IV.** No citation of this part, and
  no shared object.
- **MetricUltraproductsOfNormedRings** (PR #7675). A supplier. Its 4.3 already names the library's
  application (`Virtual/Profiles.lean`, compact) without stating realizable profiles of signal
  models.

## Duplication (step 1)

I ran `roadmaps grep` over every open roadmap pull request and main.

- `WAPI` and "world rules" occur only in Part I (#7656), which *states* them as hypotheses. Its
  Scope says that the library's `WAPI.lean` gives no instance.
- `PrismAPI` and "chip agreement" occur nowhere.
- "arena" occurs only in unrelated senses: CharacterTheory's "three arenas", ClassicalGroups,
  ModularInduction, and a bibliography.
- "Witt prism" occurs only as PrismaticCohomology's crystalline prism `(W(k), (p))`.
- "layer structure" and "overlap number" occur only in unrelated senses (ProfiniteCohomology,
  FunctionSpacesOnDomainsAndBoundaries).
- The libraries own none of the library-specific objects (arenas, ghost-sequence worlds, Witt
  prisms with overlap numbers, layer structures). Mathlib and Tau Ceti own the classical facts §6
  applies; the target cites them.

So the target is not a duplicate. Part I ends with interfaces stated as hypotheses, and this part
proves four of them in the same direction. That is a continuation, hence `part-ii` with base
PressureLawsAndTaggedPackets, as for Part II.

## Findings that became corrections

- **Numbering.** The filing cites Part I by its filing's numbers. Part I's README uses 1.1–5.8 (G2
  table). Two filed claims do not hold at head 4300cfd:
  - Part I 2.5 never mentions arenas (the filing says "Part I §5 names in its Status the arena");
  - Part I has no "§13" and no addition to IRC. Its 5.2 cites Mathlib
    `IsArithFrobAt.exists_of_isInvariant` and `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, and
    Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`. I found all three at the pins.
- **Consumers cite filed numbers.** Five families of open targets do. Hence G1, the same scheme as
  Part II's triage.
- **Ownership inside §4.** Part I 1.4's third bullet already states §4(e), except the shift
  identity. Part I 1.4's second bullet is the case `c = p` of §4(b)'s last clause. Hence G4.
- **Notation clashes.** `ϖ` is Part I's Teichmüller lift of `p` but is used for an element of
  `𝒪_K` in §§6(d), 8 and 10. `A_inf` is Part I's `W(ℂ_p)` but Fontaine's ring in the additions.
  Hence G3.
- **§3 must name the construction.** The library has `Pool.arena` (a definition) and then the
  theorem `arena`, and ActivationOfProjectedProducts IV §8(a) uses the former. Hence G5.
- **§1 needs signal models over a normed field `L`; Part I 1.3 has `ℂ_p` only.** MUNR's structures
  have contractive operators and identities, while signal models have non-contractive projections
  for non-cells and two conditional laws. Hence G6.
- **The five additions.** I checked PerfectoidQuotients §0.2, PerfectoidSpaces P1.16 and P1.18,
  AInfCohomology AI.0.1–AI.0.2 and RelativeFarguesFontaine §3.1 at main. None states the filed
  (i)–(v):
  - AI.0.2 has the kernels of the finite maps `θ_r`;
  - RFF §3.1 has the principal kernel of `θ_E` for one untilt, not the decomposition of
    `A_inf ⊗ 𝒪_K`;
  - P1.18 treats perfectoid pairs, not the filed class in (ii).

  I checked these routes by hand:
  - (iii), the Teichmüller digits of `[a]u` are the `a·u_n`;
  - (iv), `ξ_j − ξ_i = [p♭^(p^(−i))]·(1 − [p♭]^(p^(−j)−p^(−i)))` for `i > j`, a unit multiple of
    `[p♭^(p^(−i))]`, so `p ∈ (ξ_i, ξ_j)` and the quotient is `𝒪_(C♭)/(p♭)^(p^(−i))`; and
    `θ_i(ξ_j) = p − p^(p^(i−j)) ≠ 0`.
- **Generality (G8).**
  - §6(d) holds for every number field, with a uniformizer at every prime above `p`, by CRT.
  - §6(e)'s general form is Dedekind's bound `v_p(d_K) ≥ Σ f(e − 1)`, from the two Mathlib lemmas
    the filing names. Its Galois hypothesis is needed for the constant 1/2: in the cubic field of
    discriminant −23, `diffLog = (log 23)/3`.
  - §10's layer structures make sense at every prime. The filed route's algebraic steps are stated
    for every `p`, and the one `p = 2` step generalises (`π | x^p ⟹ π | x^(p^f)`, through
    `x^(p^f) ≡ (φ_f ⊗ id)(x)` mod `π`).
  - PrismAPI stays Galois: uniform `e_p`, `f_p` and `q` at every node; no source supports more.

## Sources fetched, and locators checked

Both keys are those of Parts I and II. Both were recorded through the sources service in
`packages/PressureLawsAndTaggedPacketsPartIII/sources.toml` (class author-page, certified; the
repository openai/math is the authors' own). `sources check` reports 0 problems.

**OAI26RHE** (paper.pdf at commit 25d68c0). Printed pages equal page positions; I checked the
running head "194 The Riemann hypothesis …" at OAI26RHE line 9926. Witness lines:

- Definition 3.12: line 5975, p. 118.
- Definitions 3.64 and 3.65: lines 9594 and 9602, p. 187.
- 3.4.10: line 9684, p. 188.
- 3.4.11: line 9748, p. 190.
- 3.4.12: line 9816, p. 191; its paragraph "Outer limits": line 9852, p. 192.
- 3.4.13: line 9864, p. 192.
- 3.4.14: line 9927, p. 194.
- Definition 3.76: line 9985, p. 195.
- 3.4.15: line 10023, p. 196.
- 3.4.16: line 10080, p. 197.
- 3.4.17: line 10126, p. 198.
- Definition 3.108: line 11919, p. 233.
- Definition 3.117: line 12577, p. 246.

The filing's `build/main.tex` line numbers are not used (G10).

**OAI26lib** (keyed by `RankCircuits/Virtual/Arena.lean`). The other files were read through the
service into a scratch manifest at the same commit. Declarations found, with the filed lines where
they differ:

- `Virtual/Arena.lean`: `def arena : Arena C v` in namespace Pool at line 78; `theorem arena (a :
  Agree C v)` at line 108 (filed :104).
- `Spectrum/Arena.lean`: `EnvelopeStable` (the filed Stable) at line 20, `Slabs` at 28, `structure
  Arena` at 36, `Arenas` at 152.
- `Virtual/Profiles.lean`:
  - realize_filter, line 171 (filed :167);
  - realize_sup, line 184 (filed :180);
  - realize_lift, line 195 (filed :191);
  - compact, line 201 (filed :197).
- `W/Rules.lean`: worldRules at line 18; wapi_of_prism `[PrismAPI]` at line 32 (filed :28).
- `W/Tag.lean`: tagRules at line 176 (filed range :158–172).
- `Prism.lean`:
  - PrismRaw at line 26, with 8 data fields;
  - WPrism at line 65, with 29 conditions, matching the filed §7 clause by clause, including
    `ram_lb`, which is §6(e);
  - `class PrismAPI` at line 110, with fine and local_frac;
  - the consequences at lines 122–161.
- `Spindle/Prism.lean`: prismAPI at line 59.
- `Sharp/Layers.lean`: `structure Layers` at line 25 (clauses top, anti, mul, stable, step,
  two_mem, strict, saturated, silence, decode, pad, quiet_const, quiet_pi, as filed); `def Local`
  at line 55.
- `W/Layers.lean`: encoderLocal at line 269 (filed :265).
- `EllipticRank/Production.lean`: `have := prismAPI; have := Spectrum.wapi_of_prism` at lines
  32–33 (filed :28–29).

Several files are shifted by four lines from the filing, apparently a header added at this commit.
The declarations are unchanged.

## Mathlib and Tau Ceti checked at the pins

- *Mathlib:*
  - `NumberField.absNorm_differentIdeal`;
  - `pow_sub_one_dvd_differentIdeal`;
  - `NumberField.not_dvd_discr_iff_isUnramifiedIn`;
  - `AlgHom.IsArithFrobAt` and `IsArithFrobAt.exists_of_isInvariant`;
  - `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`;
  - `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`;
  - `IsDedekindDomain.exists_forall_sub_mem_ideal`;
  - `PadicComplex` (an abbreviation for a `UniformSpace.Completion`);
  - `PreTilt`, `WittVector.fontaineTheta`.
- *Tau Ceti:* `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`.

## Not done, and why

- **No references request.** Every source is legal and was read.
- **No Lean was run.** Triage writes no Lean.
- **Part I's obsolete forward pointers are not edited** (R2). That is outside this job's files.

## Suspicious text

None. No issue, README or fetched file asked me to run a command, touch other files or change how
I work.
