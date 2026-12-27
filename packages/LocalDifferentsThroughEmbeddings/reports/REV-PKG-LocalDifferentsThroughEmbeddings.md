<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47545#issuecomment-8113360750 -->
Review (claude) of 2e52dd2

Verdict: accepted

**Source independence:** 18 passages compared with 3 sources, none shared beyond formulas and standard names; largest share OAI26lib, about 275 of about 290 locators; contents compared with OAI26lib (its folders and files): independent, the sections run through Green, Twist, ShaAV/Twist, Pad, RankCircuits/Place, RankCircuits/EC and Green again, following no folder's order.

**Research link:** The embedding-normalised product formula, adelic approximation and adelic sum are the arithmetic that the formal proofs of OpenAI (2026) on Tate–Shafarevich groups, ranks and zeros of elliptic L-functions import (README Summary; OAI26lib, read). Classically they are the product formula and strong approximation (Milne 2020, Theorems 7.13 and 8.8).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib, where places as embeddings, psum, PlaceAPI, pads and asum were read at commit 25d68c0 (unrefereed). Field: algebraic number theory, passes. Authors: OpenAI and Milne; none matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the twelve sections and of the unit added to GlobalFields was recomputed on instances and none failed; `Suggested.lean` elaborates with `sorry` as its only warning, states every headline theorem of the Summary, and none of its eight theorems closes in one tactic; every supplier citation resolves and states what is used; all cited declarations of the formal library and all locators into Milne's notes and the manuscript were read at their places. There are four small corrections (one Mathlib name that does not exist under the namespace given, the word "sharp" for a cost that is not optimal, three `*Needs:*` lines that cite a layer where one section is meant, one misleading parenthesis in a supplier contract) and two format notes, none blocking.

## C01 — The Mathlib lemma cited as `IntermediateField.normalClosure_le_iff` is `normalClosure_le_iff`, in the root namespace

A reader who looks the name up finds nothing, and cannot tell a slip from a missing lemma. At the pin, `#check @IntermediateField.normalClosure_le_iff` fails with "Unknown constant", while `#check @normalClosure_le_iff` gives `IntermediateField.normalClosure F K L ≤ K' ↔ ∀ f : K →ₐ[F] L, f.fieldRange ≤ K'` (Mathlib, FieldTheory/Normal/Closure.lean; the definition `IntermediateField.normalClosure` is namespaced, the lemma is not). The statement is the one the route of 1.2(e) uses, so nothing mathematical changes. Write `normalClosure_le_iff` in the route of 1.2(e) (README line 117), on the `*Needs:*` line of 1.2 (line 122) and under "From Mathlib" (line 558). Every other backticked library name of the README, the unit and the Lean file (about 125 names) was checked by `#check` at the pins or, for the five Tau Ceti names whose modules have no object file, read in the source: all exist under the names given.

## C02 — The cost `log[K : ℚ] + R_K + log 2` of 3.8(f) is called "the sharp cost", but it is not optimal

"Sharp" tells a reader the threshold cannot be lowered. For `K = ℚ` it can: the threshold of (f) is `log 2`, and the statement already holds at degree `0`. Indeed a divisor is `r` at the real place and `−k_p·log p` at `p`, the finite conditions cut out a coset `c + Nℤ` with `N = Π p^(k_p)`, `deg a ≥ 0` says `e^r ≥ N`, and a closed interval of length `2e^r ≥ 2N` holds at least two points of the coset, so a nonzero one. The Remark of 3.8 says correctly that (f) "improves the cost". Would "the sharper cost" or "the cost `log[K : ℚ] + R_K + log 2`" do, in the title of 3.8(f) (line 348), the Check on ℚ(i) (line 385), the Scope list (line 536) and the three docstrings of `Suggested.lean` (lines 19, 102, 182)? No statement changes.

## C03 — Three `*Needs:*` lines cite "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)" where the section used is GlobalFields §0.5

The lines of 3.5, 3.6 and 3.8 (README lines 248, 276, 374) name the whole layer and describe the section in words, while the Status lines, the Dependencies paragraph of Layer 3, the Scope and the supplier contract all name §0.5, the id the added unit carries. A scheduler reading the `*Needs:*` lines sees a dependency on all of Layer 0 of GlobalFields; the statements use only the count and the norm formula of §0.5 (with §§0.2–0.4 behind it). Write `GlobalFields §0.5` on the three lines, as the rest of the text does.

## C04 — In the contract for GlobalFields §0.5, "c = 1 at a real place, c = 2 at a complex one" is said of the base ℚ, which has no complex place

The sentence (README line 591) describes the use "at the base ℚ with Ω = ℂ". The exponent `c` of the unit belongs to the place `v` of the base field: at the one archimedean place of ℚ, `ℚ_v = ℝ` and `c = 1`, always. What is 1 or 2 is the product `c·n_w`, through `n_w = [K_w : ℝ]`; the unit's own Check on ℚ(i) says so (`c = 1`, `n_w = 2`, `‖x‖_w = |τ(x)|²`). As written, a reader takes `c` to depend on the place `w` of `K`. Smallest change: "(c = 1; the exponent c·n_w is 1 at a real place of K and 2 at a complex one)".

## N01 — Two phrases refer to how the text was made

"cited where the filed text has them" in Scope and ownership (README line 552) and "the filing" in two `version_note` fields of `sources.toml` mean nothing to a later reader; "cited, not restated" and "the target" would do.

## N02 — The Remark of 2.4 uses two Tau Ceti declarations that the `*Needs:*` line of 2.4 does not list

`IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal` appear in the Remark, the Dependencies paragraph and the contracts; adding them to the line would make it complete.

## Verified sound

**Elaboration.** `lake env lean` on `packages/LocalDifferentsThroughEmbeddings/Suggested.lean`: eight warnings, all "declaration uses `sorry`" (lines 98, 106, 183, 189, 240, 244, 250, 257); no error, no `set_option`, no sorried data, `theorem` throughout, three Mathlib imports. The 26 elaborated types were compared with the README statements: no binder lost; the class quantifies over `K : Type`, the other theorems over `Type u`, as the README says.

**Headline theorems and padding.** Summary headlines: the norm as a product of embeddings (Mathlib `Algebra.norm_eq_prod_embeddings`, cited and named in the docstring as not restated); `psum_log_abs_eq_zero`; `exists_ne_zero_abs_sub_le`; `PlaceAPI` with `placeAPI`; `exists_num_den`; `exists_isAdelicSum`, `IsAdelicSum.mono`, `IsAdelicSum.map_comp_act`, `IsAdelicSum.map_log_abs_eq_zero`. All stated. One-tactic probe on all eight theorems with `rfl`, `simp`, `infer_instance` and `aesop`: each fails on each. No padding.

**Adversarial table** (values computed by me).

| statement | instances | computed | result |
| --- | --- | --- | --- |
| 1.1(c),(d) | π; √2; K = ℝ | orbit of π ∋ π + n (infinite); orbit of √2 = {±√2}; ℂ^(conj) = ℝ | holds |
| 1.2(c),(d),(h) | ℚ(i); ℚ(2^(1/3)); H = AutC; X = ℂ, x = 2^(1/3) | index 2; index 3, hull of degree 6; ℂ^H = ℚ; [ℚ(x):ℚ] = 3 = #orb | holds |
| 1.2(h) for K ⊉ F | fld_K(x) = K ⊔ ℂ^(Stab x) | Aut(ℂ/(K ⊔ P)) = Aut(ℂ/K) ∩ Stab(x) by (b),(d) | holds |
| 2.3(c) | ℚ(i) at 5, x = 2 + i; at 3 | \|v(x)\| = 1/5, \|w(x)\| = 1, no isometry; at 3 equal absolute values | hypothesis needed, holds |
| 2.3(d) | g = e′⁻¹∘f∘e | g(x) = e′⁻¹(e′(x)) = x on K; \|e′(g z)\| = \|f(e z)\| = \|e z\| | holds |
| 2.4(a) contact, localDiff | ℚ(i) at 2; ℚ(√2) at 2; ℚ; v = w | sup = \|2i\| = 1/2, contact log 2, d = 2/2 = 1; sup = 2^(−3/2), d = 3/2, (3/2)·log 2 = 1.039721; d = 0; −log 0 = 0 | holds |
| 2.4(a) against the collection's sum of contacts | Σ_(τ≠1) −log\|θ − τθ\| = −log\|f′(θ)\| | equals (δ/e)·log p; contact 0 across primes | the two definitions agree |
| 2.4(b) | p = 2: ζ₃, i; m = 0 | ℚ₂(ζ₃) unramified, ℚ₂(i) ramified; x⁰ = 1 for all x | holds |
| 3.5(c),(e) | 3/2 over ℚ; 1 + i; x = 2 in ℚ(i) | ht = log(3/2) + log 2 = log 3; ht = (log 2)/2, unweighted (log 2)/4; 2·log 2 − 2·log 2 = 0 | holds |
| 3.5(b) junk | constant 1; indicator of arch places | psum 1 = 0 (infinite support), psum g = 1, g ≤ 1 | finite support needed, as stated |
| 3.6(b) `psum_log_abs_eq_zero` | 1 + i; x = 0; 2 at (1 + i) | log 2 − log 2 + 0 = 0; all terms log 0 = 0; 2·(−log 2) = log(1/4) | holds |
| 3.7(b)–(d) | prin(0·2); x = 0, n = 0; bill(1/2) | prin 0 = 0 ≠ prin 2 (x, y ≠ 0 needed, stated); 0⁰ = 1, prin 1 = 0 = 0·prin 0; (log 2, 0) = bill 2 | holds |
| 3.7(f) | prin 2 over ℚ; arch 1 over ℚ(i) | (2ℤ, −log 2), deg^ = 0; (O_K, −2), deg^ = −2 = −2·1; O(−D) has metric e^(−a(v))\|x\|_v against the supplier's O(D) | holds |
| 3.8(d),(h) `exists_num_den` | ℚ, x = 3/2; x = 0 | r = log 3 + 100, a = 3, b = 2; a = 0, b = 1; Minkowski threshold ≤ R_K/2 ≤ adelicCost | holds |
| 3.8(f) `exists_ne_zero_abs_sub_le` | ℚ, a = arch(log 2), b = 0 and b(∞) = 1/2; route when x₁ = 0 | x = 1 in both; \|y − b\| ≤ e^a/2 + e^a/2 at arch, max at finite | holds (not optimal: C02) |
| 3.8(g).1 | 100(1 + L)² ≥ L + log 2 | at L = 0: 100 ≥ 0.693; derivative 200(1 + L) ≥ 1 | holds |
| 3.8(b).3,6,9 | ℚ(i) at 2, 5; p = 3 | \|v(1 + i)\| = 2^(−1/2) ∈ (1/2, 1); conj moves (2 + i), 1 ≠ 1/5; ρ(i) = 3 at 5, none at 3 | hypotheses needed, hold |
| 3.8(b).7,8 | ℚ(i) at 2; ℚ(ζ₈); ℚ(√5) | log 2 ≤ 1.5·log 2 ≤ 2·log 2; 2·log 2 ≤ 3·log 2, R = 2·log 2 ≤ log 4 + log 2; (log 5)/2 ≤ log 2 + log 5 | holds |
| 3.8(a) | ℚ; ℚ(i) | 100; 100·(1.693147)² + 0.693147 = 287.367885; 3·log 2 = 2.079442 | as stated |
| 3.8(i) | n = 12, s = {2, 3}; n = 1, s = {2} | 2·log 2 + log 3 = log 12; 0 ≤ 0 | holds |
| 3.9(b),(c) | ℚ(i) at 3; n = p, w = v | same centre (3), different residue maps; holds iff residue field ℤ/p | holds |
| 4.10 | world over 2, 3; arch | \|2\| = 1/2 ≤ 1; 1/12 ≤ 1/3 ≤ 12; \|1 + 1\| = 2 = loss(2) | holds |
| 4.11(a),(b) | pad at 5, g = conj; translation | \|2 + i\|_(w·g) = \|e(2 − i)\| = 1; (e∘g) on K determined by e on g(K) | holds |
| 4.12 `exists_isAdelicSum` | F ⊆ F′ with f∘place_F = f′∘place_F′ | f′ = f∘res, psum(f∘res) = psum f ([F′:F] places above each) | well defined |
| 4.12 `mono`, `map_comp_act`, `map_log_abs_eq_zero` | winf 1; x = 2; constant 1 | 1; log 2 − log 2 = 0; not field-finite, value free | hold |
| GlobalFields §0.5 | ℚ(i) at 2, 3, 5, ∞ into ℂ_p, ℂ; 𝔽₂(s)/𝔽₂(t) | counts 2, 2, 1 + 1, 2 = n_w; ‖1 + i‖_w = 1/2 = (2^(−1/2))²; one embedding, n_w = 2, \|τ(P(s))\|² = 2^(−d) | holds; separability needed for the count only |

**Sources read.** MilneANT: Proposition 2.19 (p. 31), Theorem 3.35 (p. 60), Theorem 7.13 (p. 111), Theorem 7.38 (p. 123; complete, discrete, finite separable, as used over ℚ_p), Proposition 8.2 (p. 136), Lemma 8.6 (p. 137), Theorem 8.8 (p. 138), "The Frobenius element" (p. 141): each at the printed page given and supporting the use (MilneANT lines 1409, 2667, 4908, 5424, 5929, 5988, 6011, 6143). OAI26TSF: Definition 2.3 (p. 18), Definition 2.7 (p. 20), display (2.2) and the paragraphs after it (p. 21), Definition 2.17 (p. 37): as described (lines 853, 971, 1021–1043, 1800). OAI26lib: the 28 files named in the twelve Locators lines were opened at commit 25d68c0 and every declaration named (about 275) is in its file; the statements of `PlaceAPI` (nine fields), `adelicCost`, `psum`, `ht`, `Divisor`, `padContact`, `localDiffAt`, `ur`, `inertia`, `WFinite`, `asum`, `index_fixer`, `fixer_invariants`, `finrank_field`, `cp_transport`, `Pad.absTransport`, `padApprox`, `padCongr_norm`, `padCongr_ext`, `diff_bound`, `rd_bound`, `nat_log_sum`, `asum_mono`, `asum_wact`, `asum_log_v`, `asum_wbase`, `psum_expect`, `psum_restrict` were compared with the README: same hypotheses and conclusions.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BelyiMaps §10.5 | yes, main | yes | statement 1 (fixed field of Aut(ℂ/K)) |
| 1.2 | BelyiMaps §10.5 | yes, main | yes | statements 2 and 3 |
| 1.2 | DeligneWeightsAndPurity §0.5 | yes, main | yes | (ii), with E = ℂ_p |
| 2.3 | PadicPeriodRings §1.1 | yes, main | yes | isometric extension, any complete nonarchimedean K |
| 2.4 | PadicPeriodRings §§0.5 and 1.1 | yes, main | yes | inertia as residue-trivial automorphisms |
| 2.4 | SmallRamificationAndAbelianVarietyBaseCases §1.1 | yes, main | yes | values 1 and 3/2 there too |
| 3.5 | PressureLawsAndTaggedPackets (Conventions) | yes, open | yes | Arch K, finite places, R_K |
| 3.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main (ShortGRH) | yes | (e) |
| 3.5 | GlobalFields Layer 0 (§0.5) | the added unit | yes | id 0.5 is free on main; see C03 |
| 3.6 | GlobalFields Layer 0 (§0.5) | the added unit | yes | |
| 3.7 | ArakelovGeometryAndAbelianHeights §1.7 | yes, main | yes | (f), deg^, O(D) = (𝔞⁻¹, e^(−λ/mult)\|x\|) |
| 3.8 | ArithmeticTensorPrices §§2.3 and 2.5 | yes, main | yes | thresholds and value-group hypotheses as quoted |
| 3.8 | GlobalFields Layer 0 (§0.5) | the added unit | yes | |
| 3.8 | PressureLawsAndTaggedPackets (Conventions) | yes, open | yes | |
| 3.8 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open | yes | (a), (b) first clause |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, open | yes | (a)(iii), (b) |
| 3.9 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main | yes | |
| 3.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open | yes | (c), with the two radii |
| 4.10 | EllipticCurveEnvironments §4.11 | yes, open | yes | (a) |
| GlobalFields §0.5 | GlobalFields §§0.2–0.4 | yes, main | yes | completions, the exponent c, the norm formula |

**The supplier addition.** The unit stands at the end of Layer 0 of GlobalFields, after §0.4, as `### 0.5`, in the form of §0.4 (statement, Route, Checks, `*Needs:*`); GlobalFields on main has no §0.5 and its only "§0.5" is AlgebraicCurves', under "From AlgebraicCurves". It is general (any finite extension, any locally compact place, any algebraically closed complete Ω; the count under separability), carries no record line and no source, and its route derives each clause from §§0.2–0.4. GlobalFields states no count of embeddings above a place; the pinned Tau Ceti has `RingHom.norm_pow_localDegree` and `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq` (number fields over ℚ_p only) and no count; no roadmap on main or open states it. GlobalFields' Lean file has no declaration for §0.4, on whose carriers the unit rests, so no declaration is owed.

**Duplication and ownership.** Loogle and LeanSearch leads for the 24 declarations: none is a match. `Unram`, `diffLog`, `IsFrobeniusAt`, `frobeniusAt` (PressureLawsAndTaggedPacketsPartIII), `IsInertialAt` (RestrictionSpacesOfStationsPartIII) and `World`, `World.abs` (EllipticCurveEnvironments, `ComplexPlace`, `ComplexPlace.absVal`) are restated with the same bodies, read side by side, under this roadmap's own namespace, and the README says whose they are. No other roadmap states the class of place data, the adelic cost or the adelic sum.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, EllipticCurveEnvironments, RestrictionSpacesOfStationsPartIII, PressureLawsAndTaggedPackets, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, NumberFieldArithmetic; Frobenius elements, Unram, diffLog, split primes: PressureLawsAndTaggedPacketsPartIII; inertia at an embedding and the laws of diffLog: RestrictionSpacesOfStationsPartIII; places of ℂ: EllipticCurveEnvironments; all cited here, nothing owned twice.

**Dependency check.** `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`. **Section check.** `sections: 0 finding(s)`, the three roadmaps not on main (PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII, EllipticCurveEnvironments) read at their open heads.

Downstream use: approximation as the consumers apply it (statement 1 of the class), 6 clauses: divisor → 3.7(a); degree → 3.5(b); adelic cost → 3.8(a) with R_K of PressureLawsAndTaggedPackets; centres → 3.8(b).1; absolute value at a place → 3.5(a); truth → 3.8(f),(g) through ArithmeticTensorPrices §§2.3, 2.5 and GlobalFields §0.5. Written and elaborated against the Lean file (`h.approx K a ha hd (fun _ => 0) …` gives a nonzero covered element); it needs `K : Type`, as the README says.
Downstream use: the adelic sum (4.12), 5 clauses: world → 4.10 (EllipticCurveEnvironments §4.11(a)); induced place → 4.11(a); psum → 3.5(b); field-finite → 4.11(b); existence and laws → 4.12(b),(c). `hL F f hf` elaborates for `F` with `[NumberField F]`.
Downstream use: the local different localDiff(K, e) (2.4(a)), 4 clauses: pad → Conventions; K_v → 2.3(f); normalised different → Tau Ceti `TauCeti.localRootDiscrExp`; agreement with d_𝔭(K) → Remark of 2.4. A definition, not a headline theorem; its laws are LocalDifferentsThroughEmbeddingsPartII's, a package on the board.

Source independence: 18 passages compared with 3 sources, none shared beyond formulas and standard names; largest share OAI26lib, about 275 of about 290 locators; contents compared with OAI26lib (its folders and files): independent, the sections run through Green, Twist, ShaAV/Twist, Pad, RankCircuits/Place, RankCircuits/EC and Green again, following no folder's order.

Research link: The embedding-normalised product formula, adelic approximation and adelic sum are the arithmetic that the formal proofs of OpenAI (2026) on Tate–Shafarevich groups, ranks and zeros of elliptic L-functions import (README Summary; OAI26lib, read). Classically they are the product formula and strong approximation (Milne 2020, Theorems 7.13 and 8.8).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib, where places as embeddings, psum, PlaceAPI, pads and asum were read at commit 25d68c0 (unrefereed). Field: algebraic number theory, passes. Authors: OpenAI and Milne; none matches the pull request's author.

Filed text: 13 sections and the three opening paragraphs compared (board issue 42586); departures: none. Three citations follow their texts and were checked: the items (v)–(vii) filed from GlobalAndLocalRegisters are carried as the Tau Ceti declarations that state them (`TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, opened); RestrictionSpacesOfStationsPartIII §2(c) is its §0.14 at the open head; EllipticCurveEnvironments §§11, 13 are its §§4.11, 4.13. The filed citation of RestrictionToSynchronizedIntervalsPartII §8 (section 8 of the filed text) is not carried: that roadmap is a board package with a triage only, is absent from the merge order and cites this roadmap, so the edge would run upward; the two statements it was cited for are proved in 3.8(g). The filed (A1) is the unit GlobalFields §0.5. Statuses are as filed.

## Not verifiable

- The proofs behind ArithmeticTensorPrices §§2.3 and 2.5 (the constant `r` of the covering bound): the supplier's statements were read and match their use; their proofs are the supplier's.
- The clause lists under "Downstream consumers": the seven consumers are board packages at the triage stage (each names this roadmap), with no README to hold the lists against.
- The licence file of the openai/math repository was not opened; the manifest records Apache-2.0.
- Automatic checks set aside as false positives: three names reported as found nowhere (`IsAdelicSum.map_comp_act`, `IsAdelicSum.map_log_abs_eq_zero`, `World.IsFieldFinite`) are declarations of this package's own Lean file.

## Source issues

- none

## For the human reviewers

- Licence: `PlaceAPI` (its nine field names and statements), `adelicCost`, `psum`, `Place` and `exists_num_den` in `packages/LocalDifferentsThroughEmbeddings/Suggested.lean` agree with openai/math, lean/OAI/NumberTheory/RankCircuits/Place/API.lean and Height.lean.
- Scope: 3.8(f) (`exists_ne_zero_abs_sub_le`), a headline, is argued in the README from ArithmeticTensorPrices §§2.3 and 2.5; neither OAI26lib nor a refereed source states it with that cost.
- Scope: MilneANT is course notes on the author's page, not a refereed publication; it is cited for classical facts only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2e52dd28195f273c87e8ec612432334e85d960df", "job": "REV-PKG-LocalDifferentsThroughEmbeddings", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
