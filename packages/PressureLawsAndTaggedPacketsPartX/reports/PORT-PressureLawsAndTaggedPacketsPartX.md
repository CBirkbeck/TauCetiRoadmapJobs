# PORT-PressureLawsAndTaggedPacketsPartX

Port of the accepted package of PressureLawsAndTaggedPacketsPartX into `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartX/{README.md,Suggested.lean,metadata.toml}`.

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-x`, from main at `057a6a6`.
- Head commit: `95d3644` ("PressureLawsAndTaggedPacketsPartX: roadmap (README, Suggested.lean, metadata)"). It touches only the three files of the folder.
- Build: `lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartX.Suggested` ended with `Build completed successfully (4768 jobs).` It gave 3 warnings, all `declaration uses 'sorry'` (lines 108, 117 and 128: `digitizes_focus`, `digitizes_wide`, `digitSupply`). There were no other warnings and no errors.
- Gate: `gate PressureLawsAndTaggedPacketsPartX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

PressureLawsAndTaggedPacketsPartX is a supplier roadmap. Its end goal is three results that the formal assemblies of the OpenAI collection reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It reaches them through two roadmaps. PressureLawsAndTaggedPackets defines the condition Engines(P, C), and this roadmap proves that condition for every setup with the pressure laws. PressureLawsAndTaggedPacketsPartXII takes Engines(P, C) as the hypothesis of its packet estimates. This roadmap is the tenth of twelve parts restating the formal library behind the pressure chapter of the machine-written manuscript. It makes three contributions:
- **Tests at a radio.** These are ports of the germ stage of a forward world at a prime: channels, slots and frozen maps, tags, read depths, and decoders at 2 and at every prime. They come with the transfer of tags and depths along routes, seeds and chords, and with the purchase of free reads.
- **Their use on desks.** The tests are read at the stations of desks. This gives proofs that steps are upgrades, that barriers give slopes and that consoles exist, and it gives the seed gate and the perturbation gate.
- **The premises and the gate step.** It proves for every number field the two arithmetic premises of the gate step. The first, the digit supply, holds with the explicit constant 1 + (H + 1)(H + 2)N for any chip system. The second, the layout supply, holds with C = 10⁶A². Their routes use Dirichlet's unit theorem, dyadic mixing weights, signed binary cells, residues modulo 2^k and approximation in Hartley coordinates. It then composes the prism statement, Local, DigitSupply and Layouts into the gate step, in the form for every number field, with the constant 10⁶·e^(2·10⁶) for the grid of 81 buckets.

`Suggested.lean` states the digit supply in three forms: for every focus mode, for the wide mode, and DigitSupply for every number field. The layout supply, the gate step and the theorems on tests need the carriers of the earlier parts, which the pinned libraries do not have.

## Roadmaps this one depends on that are still pull requests

PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartXI.

All other cited roadmaps are on main: Isoperimetry (Layer 2, on the Needs lines of 3.9), GlobalFields §§3.3 and 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.4 and IrreducibilityCriteriaAndPrimeDivisors §2.1 (all three compared only), and TateShafarevichFiniteness (named in the Summary).

Some roadmaps are named but are not suppliers:
- ZerosOfEllipticLFunctions and PressureLawsAndTaggedPacketsPartXII are open pull requests. The Summary names them as the end goal and the chain.
- RankAndOrderOfVanishing is an open pull request. The Summary names it, and the Conventions name its §4.1 only to say that no section here uses that section's statement P.

## Changes from the package

- **Accepted review, C01, applied.** In the review of c225919, C01 is the clause label of 4.11(b); no earlier repair had applied it. The old label "Theorem (PressureLawsAndTaggedPacketsPartV §4.9(b))" is now "Theorem (PressureLawsAndTaggedPacketsPartV §4.9(b) and (c))". A sentence was added after the statement: the conclusion GateStep is the named statement of PressureLawsAndTaggedPacketsPartV §4.9(b), and the conclusion GateStepAll is the composition of PressureLawsAndTaggedPacketsPartV §4.9(c). I checked this at the head of PressureLawsAndTaggedPacketsPartV. Its 4.9(b) reads "The prism statement, Local, DigitSupply and Layouts give GateStep" together with Transmission. Its 4.9(c) reads "… give GateStepAll, and hence GateStep". The statement of 4.11(b) is unchanged.
- **Accepted review, N01, and the Neukirch question.** Both were applied in the earlier repairs and are kept. The Summary bullet ends "the grid of 81 buckets, a chip system, makes its constants explicit". The reference entry reads "Chapter I, (7.3): the logarithms of the units form a full lattice …".
- **Red-team remarks.** The repair rounds after the review applied every remark of rounds 1 and 2. They disputed one, RT~1a/C03, and that dispute was upheld. Nothing remained open.
- **Summary, wording only.** No claim was added or removed:
  - The paragraph on objects is shorter.
  - The neighbours paragraph names four neighbours, the last being the group PressureLawsAndTaggedPacketsPartVI, VII, IX and XI read as one area. It had listed seven parts one by one.
  - The guide to the layers is one sentence per layer.
  - The Summary is still 611 words, above the 500 the brief suggests. Cutting further would drop the hypotheses of the four headline statements or the end goal, so I stopped there.
- **Order.** The package README was already in the required order: Summary, Conventions, Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the form:
- It has one module docstring that lists the headlines that cannot be stated and what each lacks.
- It has six simple definitions with real bodies, needed to state the digit supply: `charge`, `IsChipSystem`, `Mode`, `Mode.Admissible`, `Mode.active` and `Digitizes`.
- It has three headline theorems: `digitizes_focus`, `digitizes_wide` and `digitSupply`.
- It has no padding, no `set_option` and no sorry'd data.

The file is byte-identical to the package's. `#min_imports`, appended for one build and then removed, printed "Imports are minimal."

**Binder check.** For the same build I appended `#check @name` for all nine declarations, then removed the lines. Each elaborated type matches its README statement:
- `digitizes_focus`: chip system on `Fintype 𝒞`, `NumberField K`, `0 < H`, `σ : K →+* ℂ`, constant `charge H (4 * Fintype.card 𝒞)`. This is 3.9(e)/(f′).
- `digitizes_wide`: constant `charge H (4 * Fintype.card 𝒞 ^ Module.finrank ℚ K)`, read as 4·(#𝒞)^(n_K).
- `digitSupply`: `1 ≤ H`, some `1 ≤ D` for every `K : Type` with `NumberField K`, and some `1 ≤ D'` for the wide mode. This is 3.9(f).

No binder was lost and nothing changed. The types equal those in the worker's signatures file.

## Supplier replacements and duplication removals

None.
- Every Mathlib and Tau Ceti declaration the README names exists at the pins, with the statement the supplier contracts give. I opened each one: `IsCompact.finite_cover_balls` (an alias in Topology/MetricSpace/Pseudo/Basic.lean), `NumberField.Embeddings.card`, `Real.add_one_le_exp`, `NumberField.Units.dirichletUnitTheorem.exists_unit`, `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Ideal.absNorm_span_natCast`, `NumberField.RingOfIntegers.basis`, `IsLocalization.mem_map_algebraMap_iff`, `Finite.exists_infinite_fiber`, `Nat.nth`, and Tau Ceti `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean, line 82).
- **Sweep by object** over main and the open roadmap pull requests, with the roadmaps tool:
  - Chip systems, DigitSupply, Layouts, GateStep, signed binary cells, units small at all infinite places but one, and the density of O_K[1/2] in K ⊗ ℝ.
  - DigitSupply, GateStep and Layouts occur only in PressureLawsAndTaggedPacketsPartV, which states them as premises and named statements and leaves their proofs here, and in PressureLawsAndTaggedPacketsPartVI, which consumes DigitSupply through fuel.
  - "Signed binary" occurs only in ArithmeticTensorProductFormulaPartIV §4.4(i) and ArithmeticTensorProductFormulaPartVII. Those are signed binary digits of integers in circuits, not the real signed binary cells of 3.10(c).
  - Nothing matched "chip system", the unit statement or the density statement.
- **Approximation in Hartley coordinates (3.10(e), (e′)).** This follows in one line from the definition of a tiling in PressureLawsAndTaggedPacketsPartIV §4.8, but that section does not state it, so it stays here.
- **Ownership against open work.** The open roadmap pull requests listed with paths were checked. The tool lists no overlaps, no dropped ids and no other pull request that changes this roadmap. The only shared ownership is with PressureLawsAndTaggedPacketsPartV: it states 3.6(a)(v)–(vii), the upgrade claim of 3.6(c), 3.7(a), 3.7(b), ConsoleSupply and Transmission, and leaves their proofs to this roadmap. That arrangement is the accepted design and is recorded in "Scope and ownership". No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap. All of them live in `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartX`, and PressureLawsAndTaggedPacketsPartV's `Suggested.lean` declares no modes or digits.

## Dependency check

    depcheck: 125 roadmaps, 572 edges, 0 problem(s)

No UPWARD, CYCLE or moved: line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartVII (#8434 at 5d7b690); PressureLawsAndTaggedPacketsPartIX (#8339 at 43f7e75); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 057a6a62aebe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The head of PressureLawsAndTaggedPacketsPartIII moved from bc161b8, where the last repair read it, to 2c122f3. The commit in between changes only RelativeFarguesFontaine/README.md, so every cited section of PressureLawsAndTaggedPacketsPartIII is unchanged.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.9 | yes (head aa68aba) | yes | (b) the named statement "… give GateStep" and Transmission; (c) the composition "… give GateStepAll, and hence GateStep"; (a) GateStep and GateStepAll |

No Needs line changed.

## Adversarial pass

Every Check and every constant was recomputed, and the routes were checked against the definitions of the suppliers at their heads. The suppliers' definitions used are:
- Fit(a, b): a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b (PressureLawsAndTaggedPackets §2.9).
- r_F ≥ 1 (PressureLawsAndTaggedPackets §2.12).
- Tilings (PressureLawsAndTaggedPacketsPartIV §4.8).
- Digits (PressureLawsAndTaggedPacketsPartV §4.8(b)).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, witnesses | step(0, 0, +), step(0, 1, −); tint(π, 2, ·); charge(1, 324) | 1/4; −e^(−log 2)/4 = −1/8; inside (0, (+)) iff abs(x − 1/4) < 1/4 iff 0 < x < 1/2; tint(π, 2, 1) = 1 (1 < 2), tint(π, 2, 2) = π; 1 + 2·324·3 = 1945 | hold | none |
| 1.1(a), (a′) | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2 | rational(2ℤ) = ℚ ∋ 1 = ι(1) while 1 ∉ 2ℤ (2ℤ not saturated: 2·1 ∈ 2ℤ); K ⊗ ℤ/2 = 0, 𝔹_M = (ℤ/2)^(n_K), 2y = 0 for all y, so 𝔹_M is the only saturated ideal and both sides of the last claim are true | saturation needed, injectivity not | none |
| 1.1(b) | I = 𝔹; I = 0 (saturated as 𝔹 is ℤ-torsion-free, ι injective) | port(𝔹) everything (rational(𝔹) = 𝒬); port(0) = germs 𝒰-most 0; emb(x) ∈ port(0) iff x = 0 | holds | none |
| 1.1(c) | E = ℝ; U a slab | E = ℝ gives "slices in Π ⇒ e_(F,U)x ∈ Π"; slab_F(b) = {q₁ < b_b} ∩ {−q₁ < −a_b}, positive when a_b > 0 | holds | none |
| 1.1(d)(i)–(v) | α = {a, b}, line spanned by 1_{a}; α = β = ∅, Z = ∅; trivial hue | the line separates a, b and misses 1; Hom(O_K, ∅) = ∅ as 0 ∈ O_K, so (iii) needs Z nonempty; A_inf ∋ 0 is nonempty where (iii) is used (1.1(d)(v), 1.4(d)); for the trivial hue a still function has tune = 0 | hold with the stated hypotheses | none |
| 1.2(a)–(c) | n = 0; n = 1 | tags(v, 0) = branch⁰ = 𝔹, port everything, Tagged(v, b, 0, x) always, as Tag of order 0; branch^j·branch^k = branch^(j+k) gives T(j, a)·T(k, b) ⊆ T(j + k, a + b) | holds | none |
| 1.3(a)–(d) | d ≤ 0; d = 0; c < a + b | bound exp(−p^j·d) ≥ 1, so gauge(d) = 𝕎, digit(d) = 𝔹, depth(0) everything, Paid(0, x) always, as Hit(l, 0, 0, ·); e with c − b < e < a gives digit(e)·digit(c − e) ⊆ digit(c) | holds | none |
| 1.4(a)–(d), at every prime | ℚ at 2 (π = 2, r = 1); ℚ(i) at 2 (π = 1 + i, r = 2); ℚ at 3 (π = 3, r = 1) | 2y ∈ port_(n+1) iff y ∈ port_n; (1 + i)² = 2i, −i·2i = 2, so 2y ∈ port_(n+2), and 4·hear x has level 4 = 2·2; at 3 with integer levels: v(y) ≥ n and m·v(y) ≥ mn + 1 give v(y) ≥ n + 1/m, so v(y) ≥ n + 1 for every m ≥ 2 | holds; the third Check (1 on the hue, not in it) separates "lies on" from membership | none |
| 1.5(d) | L = 1, t = 1, δ = 0; t = 0 | w = 1, r_s = r_o, "r_o ∈ b ⇒ r_o ∈ k" since b lies inside k; with Mathlib's log 0 = 0 the hypothesis reads abs(log w) ≤ δ, and the proof still holds | holds | none |
| 1.5(e) | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1; x_i = p_i = q not frozen, y = 0 | δ = 10⁻⁴e^(−128) ≤ 1/1000; Fit: 0.5 ≤ 0.9, 1.1 ≤ 2, 1.1 ≤ 1.53 and 0.5 ≤ 0.8, 1.3 ≤ 2, 1.3 ≤ 1.36; 0.9 ≤ 0.9, 1.2 ≤ 1.3; w·b ⊆ (0.8775, 1.1275) ⊂ (0.8, 1.3); at ε = 1, b_c ≥ a_c + 2a ≥ 5a/2 > 2a, against Fit; route: a_b < 2a < 4a, so (ε/4)a_b < εa; aμ_c < a/a_c ≤ 2; the collapse needs Seeded | holds | none |
| 1.5(g) | L = 0 | the sum is empty, 2^(kL) = 1, hear(boost) lies on hue(𝔇), so boost is quiet, hence frozen (1.4(a), (d)) | holds | none |
| 1.6(a)–(d) | q = 0 | Q_z(v, 0, t + t′ + 0) = Q_z(v, 0, t + t′) | holds | none |
| 2.7(f) split bound | g = 1, t = 0 | δ = e^(−32); price(e⁸) = log(2·2980 + 1) = log 5961 = 8.692994, price(e + e⁸) = log 5967 = 8.694000; bound 10e^(−32) + 4e^(−7) = 0.003648 (4e^(−7) = 0.0036475); e^(31) ≥ 20 and e⁶ = 403.4 ≥ 8; price(r + s) − price(s) ≤ 2(⌊r + s⌋ − ⌊s⌋)/(2⌊s⌋ + 1) ≤ 4r/s for r, s ≥ 1 | 0.000503 ≤ 0.003648 ≤ e^(−1) = 0.367879 | none |
| 2.7(g) sizes | g = 1 | log(e + e⁸) = 8.000335 ≤ 8 + log 2 = 8.693147 ≤ 32 | holds | none |
| 2.8(a) | C_f = 1, W = 0 | B_f = 1000·17 = 17000 ≥ 1 | holds | none |
| 3.9(a), (a′), (a″) | grid; coarser grid; constant bucket on one point | nearest integers of 4·Re z in {−4, …, 4} for abs(z) ≤ 1; diameter ≤ √2/4 = 0.353553 < e^(−1) = 0.367879; coarser grid: 0.24 ± 0.24i share (0, 0) and lie 0.48√2 = 0.678823 apart; constant bucket fails at w = 0, x = 1, y = −1 (distance 2 > e^(−1)); #𝒞 ≥ 4e² = 29.556, so ≥ 30 (25 < 30 < 81) | holds; the definition excludes the trivial and the coarse bucket maps | none |
| 3.9(b), (c) | n = 0; q = 0 | no layers, error(x) = x with Bound_w; the zero flag gives coef(tag 0) = 0 | holds | none |
| 3.9(d) | n = 0; n = 1, h = 1/2 | 0 ≤ (1 + h)e^b; e^b ≤ 1.5e^b, while the variant h·e^b gives e^b ≤ 0.5e^b (false); in general 1 + 1/h ≤ e^(1/h) gives 1/(1 − e^(−1/h)) ≤ 1 + h | holds | none |
| 3.9(e), (f), (f′) | S = ∅; H = 1, N = 324; ℚ(i) wide | sums 0 ≤ 1 and 0 ≤ e^(D+w); Σe^(−κ) ≤ N(H + 2)e^(−N(H+2)) = 972e^(−972) ≤ 1; (H + 1)κ − i = (H + 1)N(H + 2) = D − 1, so each term ≤ e^(D+w−1)e^(−κ); charge(1, 4·81²) = 1 + 2·26244·3 = 157465 | holds | none |
| 3.10(a), (a′) | K = ℚ, N = 2 | u = 2^(j+1), c = 2^(−j−1), w = (j + 1)log 2 − h > W once 2^j > e^(W+h); no embedding off v | holds | none |
| 3.10(b) | K = ℚ | one place, h_v = 1, Σ h_v x = x ∈ ℤ[1/2], so 2^k x ∈ ℤ for large k | holds | none |
| 3.10(c) | n = 0; n = 1, W = 0 | n = 0: axis 0, abs(x) < e^W/2 and no sign to compare; n = 1: inside iff 0 < x < 1/2; abs(axis) < (e^W/2)(1 − 2^(−n)), so abs(x) < e^W/2 | holds | none |
| 3.10(d), (d′) | K = ℚ, k = 0, 1 | 2^0 = 1 class with representative 0; 2 classes, representatives 0 and ±1 ≤ 2·r_ℚ, r_ℚ ≥ 1 | holds | none |
| 3.10(e), (e′) and Comparison | ℚ(i), z = 1 + i | har_σ(z) = 2, har_σ̄(z) = 0, max = 2 = abs(Re) + abs(Im), and √2 ≤ 2 ≤ √2·√2 = 2, so abs(z) ≤ ‖z‖_H ≤ √2·abs(z) | holds | none |
| 3.10(f), thin call | A = 1, g = 1; general A, g ≥ 1 | 14400 + 960 = 15360 ≤ 250000 = 10⁶/4; 14400Ag² + 960g ≤ 15360Ag² ≤ 250000Ag² = Cg²/(4A) at C = 10⁶A² | holds | none |
| 4.11(a), (b) | ℚ(2^(1/3)) (not Galois); F = ℚ | GateStepAll covers it and GateStep does not; Engines over ℚ quantify only over K with a map to ℚ, that is K = ℚ, which is not totally complex, so the condition holds vacuously | holds; the label now matches PressureLawsAndTaggedPacketsPartV §4.9(b) and (c) | label |
| 4.11(c), (c′) | grid, #𝒞 = 81; #𝒞 = e^(10⁶)/10^53 | (10⁶ + 1)(10⁶ + 2) = 1000003000002; ×324 = 324000972000648; C₀ = 324000973000649 < 10^15; 10⁴⁰C₀ < 10^55 < e^(10⁶) ≈ 10^434294; 4·1000003000002 = 4000012000008 < 4.00002·10^12, so 10⁴⁰C₀ < 10^47 + 0.400002·e^(10⁶) < e^(10⁶) | A = e^(10⁶), C = 10⁶e^(2·10⁶) | none |
| Lean: binder scope | the 9 `#check @name` outputs | every hypothesis of the README statement (`Fintype 𝒞`, `IsChipSystem`, `NumberField K`, `0 < H` or `1 ≤ H`) appears in the elaborated type | holds | none |
| Lean: generality | README 3.9(e)/(f′) against `digitizes_focus` and `digitizes_wide`; 3.9(f) against `digitSupply` | README: any chip system, any number field, H > 0, the constant charge(H, #Chip(z)). Lean: the same, with 4·#𝒞 and 4·(#𝒞)^(finrank ℚ K). README (f): for H ≥ 1, D = charge(H, 4#𝒞). Lean: some D ≥ 1, which is implied | agree | none |

## Unresolved

- 3.10(f) states Layouts with D = 1 + 3·10⁶A²H³ + H for every real H meeting the stated lower bounds. The filed text says H is "chosen by the library". This rests on the T2 outline using H only through those bounds, which the red-team passes checked against the library's `high_exists`. I did not rederive the thirteen clauses of Valid.
- Neukirch99, Chapter I, (7.3) is paywalled and uncertified, and was not read. The route of 3.10(a) rests on the two Mathlib declarations, which I opened.
- The import-closure counts 125 and 54 in the Conventions are the filer's. A red-team pass reached 122 and 53, with 7 files unreadable, and found no contradiction.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope, analytic input, statuses, notation | Summary, Conventions ("Sources and status", "The analytic input", "The standing radio of Layer 1", "Points, ports and tracks", "Numbering") | reworded; the import-closure remark of §11 is in "The analytic input" |
| §1 | 1.1(a)–(c) | reworded (ϖ, ε, U-most written π, emb, 𝒰-most); (a′) and (d) are additions |
| §2 | 1.2 | reworded (branch(v) written branch(v, 0), the supplier's notation) |
| §3 | 1.3 | same; (b′) and "gauge(d) = 𝕎 for d ≤ 0" are additions |
| §4 | 1.4 | reworded ("a layer structure of the stage" written "a family of layers on R", as PressureLawsAndTaggedPacketsPartVII §2.5(a) names them); the clauses at every prime are additions |
| §5 | 1.5 | reworded. In (e), RT-PressureLawsAndTaggedPacketsPartX~2a/C01 reworded the collapse sentence. Filed: "For a decoder d at 2, if every x_i − p_i and y are frozen for hue(d), then every p_i and x_i is." Now: "If Seeded(π, m, ε; x, p; y) holds with the element π of a decoder 𝔇 = (π, r) at 2, …". The repair report records this as reworded, not `corrected:`, and it is carried so |
| §6 | 1.6 | same (the scale σ written λ) |
| §7 | 2.7(a)–(c) | same; (d)–(g) are additions |
| §8 | 2.8 | same |
| §9 | 3.9 | reworded: (b) names its chip system; "the library fixes one" is in the Locators. (a′), (a″) and (f′) are additions |
| §10 | 3.10 | reworded: (f) names the chip system of #Chip(wide), and "H, chosen by the library" is carried as "every real H …", of which the library's H is one. (a′), (b′), (d′) and (e′) are additions |
| §11 | 4.11, and the bound on #𝒞 | (a) same. (b) reworded: the filed "give GateStep" stands as "give GateStepAll, and hence GateStep", and the label now names PressureLawsAndTaggedPacketsPartV §4.9(b) for GateStep and §4.9(c) for GateStepAll. (c) reworded: "for a chip system 𝒞; the library's form takes the chip system it fixes". (c′) is an addition. The filed lower bound #𝒞 ≥ 30 is moved to 3.9(a″), cited from the route of 4.11 |
| Why it matters | Summary, first two sentences; Downstream consumers | The end goal and the chain are carried in the Summary's own words. The filed remark that PressureLawsAndTaggedPacketsPartXI uses the seed gate is not listed among the consumers. PressureLawsAndTaggedPacketsPartXI takes seed gates only through SeedGate of PressureLawsAndTaggedPackets §2.9 and is a supplier here (§1.2), as the accepted red-team pass recorded. "Instances of SeedGate come from 2.8(a)" stands in Scope and ownership |
| Known sources | References, Locators, Compared only | GlobalFields §§3.3, 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.4, IrreducibilityCriteriaAndPrimeDivisors §2.1 and RankAndOrderOfVanishing §4.1 are carried as filed: compared, or named. Isoperimetry Layer 2 is carried on the Needs line of 3.9 |

No row reads `corrected:`.

## Beyond the filed text

Added by the package and kept:
- 1.1(a′) and 1.1(d); 1.3(b′); the clauses of 1.4 at every prime; 2.7(d)–(g).
- 3.9(a′), (a″) and (f′); 3.10(a′), (b′), (d′) and (e′); GateStepAll in 4.11(b) and 4.11(c′).
- The Checks, the comparisons of covering radii, the Lean declarations of `Suggested.lean`, and the Summary's statement of the end goal.

Added by this port:
- The sentence in 4.11(b) on which clause of PressureLawsAndTaggedPacketsPartV §4.9 gives which conclusion.

## Doubts about the filed text

- none


Pull request: #8814 (roadmap/pressure-laws-and-tagged-packets-part-x at 95d3644)
