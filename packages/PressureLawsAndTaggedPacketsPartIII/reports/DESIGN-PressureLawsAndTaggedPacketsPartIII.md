# Design report: DESIGN-PressureLawsAndTaggedPacketsPartIII

## What the design covers

`packages/PressureLawsAndTaggedPacketsPartIII/design/README.md` and `design/plan.json`: a Part II-type continuation of PressureLawsAndTaggedPackets (parent), four layers, 11 sections, 34 plan targets, 33 Checks in the plan (more in the README), 4 planned supplier additions. In `plan.json` a clause's target id drops the parentheses (`2.4a` is the README's 2.4(a); `3.6d_prime` and `3.6e_prime` are 3.6(d′) and 3.6(e′)), as plan ids and their `target:` prerequisites take word characters only.

- **Layer 1, realizable profiles and arenas.** 1.1 signal models over every normed field, realizable functions, limsups along filters (a), suprema and the universe lift (b), compactness (c), with a route through MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1–2.3, 2.5, 4.2–4.3. 1.2 windows, tests, Valid, Meets, Slabs, Stable, tents and the 21 clauses of an arena; Arenas. 1.3 pools, implementing tapes and quotes (by locator, as the library has them), the arena of a pool; (a) it is an arena (T2), (b) the filed statement, chip agreement gives an arena (T1 from (a)), (c) scenes with modular prices carry costs with Arenas (T1 from PressureLawsAndTaggedPacketsPartII 3.11(c)).
- **Layer 2, the ghost ring and the world rules.** 2.4(a)–(e) as filed, (e) citing PressureLawsAndTaggedPackets §1.4 for everything but the shift identity φ_i∘e^W_(F,U) = e^W_(F,p^iU)∘φ_i. 2.5 the world rules at every scene and prime. 2.11 (new id) the filed comparison stated as a target: the ghost map W(R♭) → W(A) is an isomorphism, R the unit ball, T1 given the filed addition to PerfectoidQuotients.
- **Layer 3, places and Witt prisms.** 3.6(a)–(e) as filed, with added (d′) (uniformizing element above p for every number field) and (e′) (v_p(disc K) ≥ Σ f(e − 1) for every number field). 3.7 prisms at (v, J) with all 29 conditions, PrismAPI, consequences. 3.8 PrismAPI holds (T2).
- **Layer 4, branch kernels, the tag rule and layer structures.** 4.9(a)–(d) as filed. 4.10 the filed layer structure at 2 and Local, (a) Local holds; added layer structures at every prime p and (b) Local_p.

Ids: the minor id is the filed number (1.1–1.3, 2.4–2.5, 3.6–3.8, 4.9–4.10), as in PressureLawsAndTaggedPacketsPartII; the new comparison section is 2.11, after the last filed number. The Conventions carry the table.

## Corrections to the triage (target.md), each checked

- **G8, Local_p.** The triage asked for strictness in the form "x^p ∈ L_(pn+1)", on the ground that the step "π | x² ⟹ π | x^(p^f)" is special to p = 2. It is not: x² divides x^(p^f) for every p and f ≥ 1 (p^f ≥ 2), and the library proves the x² form at every prime (W/Tint.lean, Uniform.dvd_of_sq and Uniform.strict, variable p). The design states strictness at p for every m ≥ 2 ("x ∈ L_n and x^m ∈ L_(mn+1) imply x ∈ L_(n+1)"), which contains the filed x² form (m = 2) and the triage's x^p form (m = p); the route iterates x^(p^f) ≡ (φ_f ⊗ id)(x) modulo π. The library also states silence, decoding, padding (with p·a_b ≤ b_b) and products at every p (W/Layers.lean, Uniform.silence, Uniform.decode, Uniform.pad, hush_shell, quiet_pi); only the assembly (layers, encoderLocal) is at p = 2, because its structure Layers is written for worlds at 2. So the risk R6 of the triage does not materialise: no clause fails at odd p.
- **G10, line drift.** The triage reports filed library lines "shifted by four lines". They are not: the extraction of a .lean file has a four-line header (three comment lines and the page marker), so extraction line N + 4 is file line N. Checked: prismAPI at file line 55 (filed SD/Prism.lean:55), wapi_of_prism at 28, tagRules at 172, encoderLocal at 265, realize_filter at 167, the theorem arena at 104, ram_lb at 188 (OAI26lib extractions at lines 59, 32, 176, 269, 171, 108, 192). The README cites by path and declaration only.
- **G5.** Followed: 1.3 names the pool, the quote and the arena of a pool. The implementing tapes are the library's own construction (V/Implement.lean, Impl, through prepared probe tapes of V/Probe.lean); the README defines the quote through them and states the three facts used of them (well defined, bounded, a held test paid by its fee), as PressureLawsAndTaggedPacketsPartII 3.11 does with its meshes and tickets.
- **G6.** Followed, with one improvement of the route: the reduced product of complete factors is already complete (MetricUltraproductsOfNormedRings §1.4), so the route does not need Mathlib's completion; the conditional laws pass by replacing representatives by their projections, which are fixed exactly. The filed citations of MUNR are mapped to its README ids (§1(a) → 1.2 with 1.1; §2(a) → 2.1–2.2; §2(c) → 2.3 with 1.5; §4(a) → 2.5; §5(a), §5(c) → 4.2; §5(b) → 4.3).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) limsup characterisation | l improper; l principal at i₀; point model at even i and zero algebra at odd i, word 1, cofinite filter and ultrafilters | improper: n(w) ≤ c ⟺ c ≥ 0, n = 0; principal: n = N_(i₀); alternating: n(1) = 1 (cofinite), liminf would be 0; ultrafilter ∋ odds: 0 | holds; limsup not liminf | Checks added |
| 1.1 signal models over L | L = ℝ or ℂ (|2| > 1) | ‖2a‖ = |2|‖a‖ > ‖a‖ ≥ ‖a + a‖ unless a = 0 | only the zero algebra; realizable = {0} | Check added |
| 1.1 API bound b(w) | leaf, sum, product, cut | ‖val f‖ ≤ max|f|; ultrametric sum ≤ max ≤ sum; submultiplicative; cut by cell contracts | holds; "‖1‖ ≤ 1" not needed for it | wording fixed |
| 1.2 tents | band (1, 2), centre 0, size 1, h = 0; r = 0.5, 1, 1.5, 2, 2.5 | tent = −0.5, 0, 0.5, 0, −0.5; lo = 1, hi = 2; sign-reversed variant at h = 0: −r − 2 < 0 | tent ≥ 0 exactly on [lo, hi] | Convention witness and Check |
| 1.2 add_shift_sensor | δ = 1/2, x = 0 | plus′ = 1.5, minus′ = −0.5, lo′ = 2/3, hi′ = 4, charge (1/2)log 6 ≈ 0.895880 | x ∈ (minus′, plus′) holds | Check |
| 1.2 add_test fee | slab (1, 2), (a, b) = (1, 0), (0, 1) | mass 1/2, moment log 2 ≈ 0.693147 | holds (PressureLawsAndTaggedPackets §1.2) | Check |
| 1.2 empty configuration | α of 1 and 2 elements | valid iff #α = 1 | as filed | filed Check kept |
| 1.2 API "N ≥ 0 by model" (draft) | c without records at core(x), f = id | c does not hold id at core(x), so model says nothing about N at id | the draft bullet was false for a general arena | bullet replaced by "holding passes along extend" |
| 1.3 pools | single engine; constant engines +∞ and 0 | +∞ not real at empty tape; 0 gives mean 0 ≠ log 2 = C_v(record(core 0, id) + record(core 1, id)) on 2 labels | no pool of trivial engines | Check |
| 1.3 worst family | the set of families satisfying transport, wall, test, sensor | the zero family satisfies all four; suprema preserve each (transport: sup_i N_i(y) ≤ e^d sup_i N_i(x)) | the largest family exists by 1.1(b) | stated in the definition |
| 2.4 D convention | integer 2 at p = 2, 3, 5; ϖ | D(2) = −1, −2, −6; D(p) = −1, −8, −624; ghost_0(φ_1ϖ) = p^p | Teichmüller elements not closed under sums | Convention witness, Check |
| 2.4(c) | k = 0; t = ϖ, h = log p, k = 1, x = ξ (p odd) | Deep_0 always; (t, 1) = unit ideal; head(ξ) = −ϖ, |ghost_0| = 1/p = e^(−log p) | holds | Check (k = 0) |
| 2.4(d) | ξ at j = 0, 1; 1 + ϖ; ϖ at i = 0, −1; ghost_0(ϖ) = 1 variant | ghost_1(ξ) = p − p^p, norm 1/p; |1 + p| = |1 + p^p| = 1; |p| = 1/p, |p^(1/p)| = p^(−1/p); variant ξ = p − 1 a unit dividing 1 | holds; variant refuted | Checks |
| 2.4(e) shift identity | ghost_j of both sides | e_(F,p^(i+j)U)(ghost_(i+j)x) on both | holds (WAction.lean, phi_e) | stated as the one new clause |
| 2.5 rule (iii) | h + q₁d ≤ 0 | |ghost_j(y)| ≤ 1 ≤ exp(−p^j c), c ≤ 0 | holds | Check |
| 2.11 comparison | A = 0; Frobenius direction; ‖pa‖ | both rings 0; θ_j(φx) = θ_(j+1)(x), ghost_0 of image of [p♭^p] = p^p = ghost_0(φ_1ϖ); ‖pa‖ = ‖a‖/p (p invertible, |p| = 1/p) | holds; φ ↦ φ_1 not φ_(−1) | Checks; A ≠ 0 kept to match the addition |
| Addition (i) | R = 0; injectivity step; surjectivity step | for R = 0 both sides 0 (the hypothesis R ≠ 0 is not needed for (i) but kept as filed); θ_(−n)(x) mod p = n-th component of x_0 | route checked line by line | none |
| Addition (ii) | generator criterion; p♭-division | t = ξs, t_0 = −p♭s_0, |θ([t_0])| = |p||s_0♯|; u_(n+1)^p = u_n exactly (♯ multiplicative) | holds | none |
| Addition (iv) | i = 1, j = 0, p = 2, 3 | |θ_1(ξ_0)| = |p − p^p| = 1/p (0.5, 0.333); |θ_0(ξ_1)| = |p − p^(1/p)| = p^(−1/p) (0.7071, 0.6934); (ξ_1, ξ_0) = (p, [p♭]^(1/p)) | holds | none |
| Addition (v) | product of kernels on a factor | Π(T − c_κ) ≡ E(T) mod ξ_j; ξ_j ∈ ∩(T − c_κ), distinct primes, ev_(κ′)(T − c_κ) = κ′(T) − κ(T) ≠ 0 | associates | none |
| 3.6(a) uniqueness | ℚ(i), p = 2 | residue field 𝔽_2; id and conjugation both satisfy x ≡ x² mod (1 + i) | Unram needed | Check |
| 3.6(d), (d′) | ℚ(i) at 2 and 5; ℚ; variant |w(π)| = 1/p | 1 + i: 2^(−1/2) = ρ_2; 5: 1/5 = ρ_5; ℚ: π = p; π = 2 has |w(2)| = 1/2 but valuation 2 | variant gives no uniformizing element | (d′) added (G8); Check |
| 3.6(e), (e′) | ℚ(α), α³ = α + 1 (disc −23); ℚ(√−3) at 3; ℚ(i) at 2; ℚ(√2) at 2 | x³ − x − 1 ≡ (x − 3)(x − 10)² mod 23 (roots 3, 10; derivative 3, 0); 23 = 𝔭₁𝔭₂²; diffLog = 1.045165 < 1.567747; ℚ(√−3): 0.549306 = (log 3)/2; ℚ(i): 0.693147 > 0.346574; ℚ(√2): 1.039721 | (e) false without Galois, sharp with Galois; (e′) equality for the cubic | (e′) added (G8); Checks |
| 3.7 mesh | p = 3, e = 2, D = 4; j = 4, 2, 0, −1 | e_j = 2, 18, 162, 486; e_jμ = 0.013563, 0.122068, 1.098612, 3.295837 = 3^(−j)log 3 | consistent; e_(j−1) = p·e_j forced | Check |
| 3.7 overlaps | j = 0, j′ = 1 and j = 1, j′ = 0 in that prism | |ζ_0(u)|^(e_1) = 3^(−1/3) = 0.693361 > 1/3 ⇒ c = e_1; |ζ_1(u)|^(e_0) = 1/27 < 1/3 ⇒ |ζ_1(Ξ_0)| = 1/3 = |ζ_1(u)|^(e_1) ⇒ c = e_1; variant e_(min) = e_0 = 162 would give 1/3 ≠ 0.693361 | e_(max(j,j′)) is the index max, the smaller value | notation e_(max(j,j′)) made explicit; the draft Check ("e_min contradicts symmetry") was wrong and was replaced |
| 3.7 K = ℚ, unramified | Gal trivial; Unram ⇒ diffLog = 0 | c(j, j) = 0; Σ_τ c((j,σ),(j,τ))μ = 0 ⇒ all 0 | agrees with consequences | filed Check kept |
| 3.8 | μ = (log 3/2)3^(−4) | 0.006782; e_jμ as above | consistent with 3.7 | Check |
| 4.9(a) | K = ℚ, one node per shift | ghost_j(map Ξ_j) = 0; |ghost_j(head(−map Ξ_j))| = |ζ_j(u)|^(e_j) = 1/p | is 2.4(d) | Check |
| 4.9(b) | order 0 | (ideal)^0 = unit ideal | trivially transported | Check |
| 4.10 layers | ℚ at 2; ℚ(i) at 2; 𝔽_2[ε]/(ε²) | π = 2, r = 1, 2 ∈ L_1; 2 = −i(1 + i)² ∈ L_2, ∉ L_3 for A ≠ 0 (head(1 − 2y) = 1 has no positive depth); ε ∈ L_1, ε² = 0 ∈ L_3, ε ∉ L_2 | strictness is a real condition; r = e_2 makes L_(kr) the preimage of 2^k | Checks; a draft Check on r = 1 that rested on an unproved world was replaced |
| 4.10 strictness at p | m = 2, m = p, general m | π | y^m ⇒ y^m | y^(p^(fk)) once p^(fk) ≥ m ⇒ π | (φ_f⊗id)^k(y) ⇒ π | y | holds at every p | clause stated for every m ≥ 2 |
| 4.10 padding band | 2a < b (filed) vs p·a ≤ b (library, every p) | the general clause asks less of the band | at 2 the general structure is a filed structure | stated |
| Context | every statement's standing hypotheses (Galois K for 3.6(a),(d),(e), PrismAPI fine, 4.9(a); A complete ultrametric power-multiplicative ‖1‖ ≤ 1 for 2.4; α finite for 1.1(a)–(c); Valid in every arena clause; finite α in 4.10) | checked against the library's variable blocks (W/Adic.lean `[WBase A]`, W/Branch.lean `[IsGalois ℚ K]` before overMap_beta_dvd, Prism.lean PrismAPI.fine `[IsGalois ℚ K]`, Profiles.lean `[Finite α]`) | in scope | none |
| Duplication by object | Mathlib/Tau Ceti for Frobenius, discriminant, different, CRT, θ | the five Mathlib lemmas and one Tau Ceti lemma are cited, not restated; `#check` of 47 names at the pins elaborated without error | — | listed under "Already in the library" |

## Notions moved down, proposed Part IIs

- **Moved down:** none from a later roadmap. Signal models over an arbitrary normed field (1.1) generalise PressureLawsAndTaggedPackets §1.3, which is still an open pull request; they are stated here with a sentence saying they belong in that section.
- **Proposed Part IIs:** none.

## Gaps (planned supplier additions)

Four, all filed additions to roadmaps on main, recorded in `plan.json` `gaps` and stated in full (statement and route) in the README's Exact supplier contracts:

1. `ghost-map-of-witt-vectors-of-a-tilt` — PerfectoidQuotients, end of Layer 0 (filed (i)). On the route of 2.11; cited on its Needs line in the layer form "PerfectoidQuotients Layer 0 (its section on the ghost map of Witt vectors of a tilt)".
2. `teichmuller-digits-ideal` — PerfectoidSpaces, end of Layer P1 (filed (iii)).
3. `kernels-of-frobenius-twists-of-theta` — PerfectoidSpaces, end of Layer P1 (filed (ii) and (iv)).
4. `branch-kernels-of-ainf-tensor-ok` — RelativeFarguesFontaine, end of Layer 3 (filed (v)).

Gaps 2–4 are read only by the comparison paragraph of 2.11 (and gap 3 by the route of gap 4); no route of Layers 1–4 needs them, so 2.11's `*Needs:*` line names gap 1 only, while `plan.json` lists all four among 2.11's prerequisites, since the paragraph reads 2.4(c)–(d) and 4.9(a) through them.

## Sources

- OAI26RHE and OAI26lib, both already in `sources.toml` (author-page, certified). Locators of OAI26RHE re-checked in the extraction (page markers equal printed pages): Definition 3.12 line 5975 p. 118; Definitions 3.64/3.65 lines 9594/9602 p. 187; 3.4.10 line 9684 p. 188; 3.4.11 line 9748 p. 190; 3.4.12 line 9816 p. 191, "Outer limits" line 9852 p. 192; 3.4.13 line 9864 p. 192; 3.4.14 line 9927 p. 194; Definition 3.76 line 9985 p. 195; 3.4.15 line 10023 p. 196; 3.4.16 line 10080 p. 197; 3.4.17 line 10126 p. 198; Definition 3.108 line 11919 p. 233; Definition 3.117 line 12577 p. 246.
- OAI26lib files read through the sources service into a scratch manifest (same commit 25d68c0, same work, no new key): Spectrum/{Model, Action, Test, Arena}, Virtual/{Profiles, Pool, Implement, Quote, Logic, Arena, Yard, Completion, Mesh}, WAction, W/{Adic, Depth, Xi, Rules, Tag, Branch, Tint, Layers, Quiet, Transport, Slope, Carry, Shell, Mesh}, Prism, Spindle/{Prism, Base, Surface, Marker, Strand, Loom, Nodes, Different}, Place/{Frobenius, Inertia, Split, Weak, Uniformizer}, Over/Embeddings, Sharp/{Layers, Gates}, WAPI, World, WTag, Chip/Interface, Mean, EllipticRank/Production.
- **Could not read:** the service refused `RankCircuits/WBase.lean` and `RankCircuits/W/Digit.lean` ("an unrecognised file, not a document"), as it refuses some other .lean files. They are cited only at declarations located through the files that use them (W/Adic.lean uses `Teich_exists_of_seq`, `pflat_spec`; WAction.lean the instance WBase). No `needs-references.toml` was written: no statement depends on reading them.
- `sources check`: 0 problems. `sources.toml`: cited_for moved to README ids; locator and version_note updated with the files read.
- **Statements new with the source.** The only entries of `## References` are the manuscript and its library. New with them: arenas and their clauses, pools and quotes, worlds and the world rules, the tag rule and WAPI, Witt prisms with overlap numbers and PrismAPI, layer structures and Local. The facts of 3.6, the Witt-ring facts of 2.4(a)–(b) and the additions are classical and are cited to Mathlib, Tau Ceti and the roadmaps that state them (PerfectoidSpaces, PerfectoidQuotients, PrismaticCohomology, AInfCohomology, RelativeFarguesFontaine, IdelicReciprocityCountsAndCyclotomicClassGroups); no new book or paper was cited.

## Ownership and overlap

- `roadmaps grep` (main and the 442 open heads) for PrismAPI, chip agreement, realizable profiles, "two-sided ghost", ghost maps of tilts, Teichmüller digits, ([a], p^k), ker θ_j, layer structure: no second owner. "Two-sided ghost" occurs only in PressureLawsAndTaggedPackets (the supplier); "Teichmüller digits" in PerfectoidQuotients §0.3 concerns Witt torsion lemmas for ξ with a unit coordinate, not the ideal ([a], p^k); "layer structure" elsewhere is unrelated vocabulary.
- `roadmaps overlaps` (all): no open pull request drops an id this design cites (PerfectoidQuotients, PerfectoidSpaces, RelativeFarguesFontaine, IdelicReciprocityCountsAndCyclotomicClassGroups, ArithmeticGaloisRepresentations, AdelicAlgebraicGroups, AInfCohomology, PrismaticCohomology, VectorBundlesAndIsocrystals, PrismaticCohomologyPartIII, MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula). IdelicReciprocityCountsAndCyclotomicClassGroups is changed by #4629 and #6714; neither drops §§1.1, 1.2 or 8.1.
- `roadmaps resolve`: every cross-roadmap citation resolves except PressureLawsAndTaggedPacketsPartII (below). Library names: 47 `#check`s at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c) elaborate.

## Merge order and the citation of PressureLawsAndTaggedPacketsPartII

PressureLawsAndTaggedPacketsPartII is a board design (repaired in its second round, branch FIX-DESIGN-PressureLawsAndTaggedPacketsPartII_r2), not on main, not in an open pull request and not in the merge order. The filed text owns its §§1–5 there, and restating them here would duplicate it, so this design cites it. The signed form gave seven `UNRESOLVED … no roadmap has that name` lines; following the board's precedent for a supplier that is only a board package, the `*Needs:*` lines and the Dependencies paragraph of Layer 1 write it in the bare form (`PressureLawsAndTaggedPacketsPartII 1.2; PressureLawsAndTaggedPacketsPartII 1.3`, the name before every id), and prose keeps `§`. The section check then reports 0 findings. When Part II gets an open pull request, the signs go back.

Because the dependency check cannot see Part II, it places this roadmap after ArithmeticTensorProductFormula. **The intake should insert PressureLawsAndTaggedPacketsPartIII after PressureLawsAndTaggedPacketsPartII**, which must itself be accepted and placed first.

## Dependency-check output

```
candidate: PressureLawsAndTaggedPacketsPartIII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormula (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 353 edges, 0 problem(s)
```

## Section-check output

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against f0c02b16b7e8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Further scans with the worker's own gate functions on the README: process residue 0, private paths 0, dropped (never-cite) names 0, LaTeX 0, backticked identifiers missing 0; `signs`: 0 problems. A simulation of the content tool's "name followed by a locator word" rule found no citation read as a source key.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership | reworded; Part I citations mapped to its README ids (§1(b) → §1.3, §1(c) → §1.4, §1(d) → §1.5, §2(a) → §1.6, §4 → §2.1); notation clashes (ϖ, A_inf) resolved in the Conventions |
| §1 Realizable profiles | 1.1 | reworded (filed (a)–(c) as filed; MUNR citations mapped to its README ids) |
| §2 Arenas | 1.2 | reworded (all 21 clauses, validity hypotheses and the filed Checks kept) |
| §3 Arenas from chip agreement | 1.3(b) | reworded; the filed statement is (b); the arena of a pool (a) and the composite (c) added (G5) |
| §4 The ghost ring | 2.4 | reworded; (e) cited: PressureLawsAndTaggedPackets §1.4 for all but the shift identity, which is stated here |
| §4 Classical counterpart and the comparison | 2.11 | moved: stated as a target (the isomorphism W(R♭) ≅ W(A) and its compatibilities), T1 given addition (i) |
| §4 Needs, additions (i)–(v) | Exact supplier contracts, plan gaps 1–4 | same statements and routes, reworded; (i) → PerfectoidQuotients Layer 0, (ii)+(iv) and (iii) → PerfectoidSpaces Layer P1, (v) → RelativeFarguesFontaine Layer 3 |
| §5 The world rules | 2.5 | reworded |
| §6 Places | 3.6 | reworded; (a)–(e) as filed; "Part I §13 (its addition to IRC §1.1)" does not exist: cited instead the Mathlib and Tau Ceti declarations that PressureLawsAndTaggedPackets §5.2 cites for the same facts; AdelicAlgebraicGroups §4.1, IrreducibilityCriteriaAndPrimeDivisors §6.2 and RamificationOfCompleteDiscretelyValuedFields §3a.1 kept as comparisons in prose (not prerequisites); (d′), (e′) added |
| §7 Prisms | 3.7 | reworded (all conditions, PrismAPI, consequences and the filed Check) |
| §8 The prism statement holds | 3.8 | reworded (route steps (1)–(7) kept; the Breuil–Kisin counterpart kept as prose) |
| §9 Tags and WAPI | 4.9 | reworded ((a)–(d) as filed) |
| §10 Layers at 2 | 4.10(a) | reworded (definition and Local as filed, ϖ written π); Local_p added as 4.10(b) |
| Why it matters (end goal) | Summary, first two sentences | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, reached through PressureLawsAndTaggedPackets and Parts IV–XII |
| Known sources | References, sources.toml | same keys; manuscript cited by printed numbers, never by build/main.tex lines |

## Beyond the filed text

- 1.1: the definition stated for every normed field with its API (nonnegativity and the bound b(w), maps of labels), and three Checks (limsup versus liminf, principal filters, archimedean fields).
- 1.2: API on holding along extend and on Mix_t; Checks on tents, the shifted sensor and slab fees.
- 1.3: the definitions of pool, quote and the arena of a pool with their API; clauses (a) and (c); Checks on single and trivial engines.
- 2.4: Checks (sums of Teichmüller elements, the normalisation of ϖ, units, depth 0).
- 2.11: the comparison as a target.
- 3.6: (d′), (e′) (G8) and Checks (the cubic field of discriminant −23, equality cases, uniformizing elements, non-uniqueness of Frobenius at a ramified prime).
- 3.7–3.8: Checks on the mesh and on the overlap index.
- 4.9: Checks (one node, order 0).
- 4.10: layer structures at every prime and Local_p (G8), with strictness for every m ≥ 2 and padding for p·a_b ≤ b_b; Checks (ℚ and ℚ(i) at 2, nilpotents).
- Downstream consumers (planned), Scope and ownership, Exact supplier contracts.

## Doubts about the filed text

- *"Part I §5 names in its Status the arena as the input of its pressure laws."* PressureLawsAndTaggedPackets §2.5 (its README at #7656) states the pressure laws without arenas; arenas enter through the construction of a setup in the planned PressureLawsAndTaggedPacketsPartIV. The README does not repeat the claim.
- *"Uniqueness and order at an unramified prime are the addition to IRC §1.1 that Part I §13 carries."* PressureLawsAndTaggedPackets has no §13 and no addition; its §5.2 cites Mathlib `IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` and Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`, which 3.6(a) cites (a plain slip of the filing, corrected as a citation).
- *Addition (i) asks R ≠ 0.* For R = 0 both sides are 0 and the statement holds; the hypothesis is kept as filed.
- *Statuses.* Every filed status is carried. The library's declarations named for (a)–(d) of §6, §§1, 3, 4, 5, 8, 9(a)–(c) and 10 exist at the filed lines (above); §9(d) has no declaration and is the composition in EllipticRank/Production.lean (file lines 28–29, OAI26lib extraction lines 32–33), as filed; §6(e) is the lemma ram_lb on prism data in SD/Different.lean, as filed.

## Suspicious text

None. No README, issue, filed text or fetched file asked me to run a command, touch other files or change how I work.
