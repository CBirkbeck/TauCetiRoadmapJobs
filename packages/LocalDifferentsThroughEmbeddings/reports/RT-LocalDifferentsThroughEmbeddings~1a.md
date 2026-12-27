<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47545#issuecomment-8114046256 -->
Red team round 1 pass a (claude) of 2e52dd2

Verdict: accepted

**Source independence:** 17 passages compared with 3 sources (8 Milne locators, 4 manuscript locators, the one file of the formal library in the cache against 3.8(a)–(e), and 4 further prose passages: the routes of 2.3(e), 3.5(e), 3.8(g) statements 4–5, and the docstring of `psum_log_abs_eq_zero`), none shared beyond formulas and lists of hypotheses the mathematics forces; largest share OAI26lib, 43 of about 56 locators; contents compared with OAI26lib through the README's own lists of its files: independent (12 sections against 27 files of seven directories; 1.2, 3.8, 4.11 and 4.12 each draw on several directories, and no layer is one directory). Only one of those 27 files could be read here; see the human reviewers' section.

**Research link:** it fixes the normalisations (places as embeddings, psum, pads, the class of place data, the adelic sum) imported by the formal proofs accompanying OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint); README Summary and OAI26TSF Definitions 2.3, 2.7. Classical core: product formula, adelic Minkowski, strong approximation.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for OAI26lib (an unrefereed repository; adelicCost, PlaceAPI, exists_num_den read there). Field: algebraic number theory. No cited author matches the pull request's author. Fit: rests directly on pinned Mathlib and Tau Ceti. 3.8(f) sharpens the collection's constant through ArithmeticTensorPrices §§2.3, 2.5.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding: every statement I instantiated holds, every supplier citation resolves to a section that states what is used, every library name is at the pins, and the filed text is carried. Three small corrections and two format notes, none blocking. The whole README (632 lines), the whole `Suggested.lean` (261 lines), the supplier addition and the filed text were read line by line. No Lean was run in this pass: each declaration was read against its README statement.

Source independence: 17 passages compared with 3 sources (8 Milne locators, 4 manuscript locators, the one file of the formal library in the cache against 3.8(a)–(e), and 4 further prose passages: the routes of 2.3(e), 3.5(e), 3.8(g) statements 4–5, and the docstring of `psum_log_abs_eq_zero`), none shared beyond formulas and lists of hypotheses the mathematics forces; largest share OAI26lib, 43 of about 56 locators; contents compared with OAI26lib through the README's own lists of its files: independent (12 sections against 27 files of seven directories; 1.2, 3.8, 4.11 and 4.12 each draw on several directories, and no layer is one directory). Only one of those 27 files could be read here; see the human reviewers' section.

Research link: it fixes the normalisations (places as embeddings, psum, pads, the class of place data, the adelic sum) imported by the formal proofs accompanying OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint); README Summary and OAI26TSF Definitions 2.3, 2.7. Classical core: product formula, adelic Minkowski, strong approximation.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for OAI26lib (an unrefereed repository; adelicCost, PlaceAPI, exists_num_den read there). Field: algebraic number theory. No cited author matches the pull request's author. Fit: rests directly on pinned Mathlib and Tau Ceti. 3.8(f) sharpens the collection's constant through ArithmeticTensorPrices §§2.3, 2.5.

## C01 — The Needs lines of 3.5, 3.6 and 3.8 cite the new supplier section by its layer and a description, not as GlobalFields §0.5

A reader of those three lines (README lines 248, 276 and 374) sees "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)", while the Status lines of 3.5 and 3.6, the route of 3.5(e), the Dependencies paragraph of Layer 3, the Scope section and the supplier contracts all say `GlobalFields §0.5`. The unit the package adds carries the id 0.5 (`additions.json`; GlobalFields on main ends Layer 0 at `### 0.4`, and its only "§0.5" stands under the heading for AlgebraicCurves, so the id is free). A citation by description is the one form that does not follow the unit if main takes the id first, and it reads as a citation of a whole layer where one section is used. The edge to GlobalFields is present either way, so no supplier edge is lost. Write `GlobalFields §0.5` on the three lines once the unit is applied.

## C02 — The comparison with the manuscript locates the constant O(1 + δ(H)) in "the paragraph after display (2.2)", but it stands in the display itself

In difference 2 of "Relation to the manuscript" (README line 516) a reader holding the preprint looks after display (2.2) and finds the justification by Minkowski's second theorem, not the bound. The bound O(1 + δ(H)) + log I/(N_H r) is display (2.2), introduced by the sentence before it, in the paragraph that follows Definition 2.8 on p. 21 (OAI26TSF lines 1019–1024); it bounds the log house of a nonzero tuple in a sublattice of index I, which is the manuscript's counterpart of the small element of 3.8(d), with no centres. The References entry already says "display (2.2) with the paragraph after it". Write "display (2.2), in the paragraph after Definition 2.8 (p. 21)" in the comparison.

## C03 — The route of 4.12(c) uses 1.2(a), which the Needs line of 4.12 does not list

The route of 4.12(c) (README line 489) takes the number field ℚ(x) from 1.2(a), and the build guide says that Layer 4 uses 1.2, but the Needs line of 4.12 lists 3.5, 3.6 and 4.11 only. The dependency is reached through 4.11, so the order is unaffected; add 1.2 to the line so that it lists what the route cites. In the same way the Remark of 2.4 uses the two Tau Ceti declarations on the different of a completion, which the Dependencies paragraph of Layer 2 names and the Needs line of 2.4 does not.

## N01 — "Dedekind's criterion" for Milne's Theorem 3.35

In the route of 3.8(g), statement 2 (README line 364), the theorem that p ramifies exactly when it divides the discriminant is called "Dedekind's criterion". Milne's Theorem 3.35 carries no name (it stands under "The primes that ramify", MilneANT lines 2665–2667), and the name usually denotes the criterion for the factorisation of p through a generator of the ring of integers. "Dedekind's theorem on ramification" would be unambiguous.

## N02 — A Check of the supplier addition that cannot fail in its third clause

In the unit for GlobalFields §0.5, the Check "L = K and w = v" says of the third statement that it "is the definition of c"; only its count (one embedding, n_w = 1) tests anything. It may stay as a boundary case; the sentence could say that the count is what is tested.

## Verified sound

Counts: 26 declarations read (18 definitions and structures, 8 theorems); 12 README sections with 56 lettered clauses and the nine statements of the class read; 12 source locators verified (8 Milne, 4 manuscript) and one library file read against 3.8; 47 Checks recomputed (44 in the README, 3 in the addition); 21 supplier citations checked; about 135 library names resolved at the pins.

**Headline theorems and the Lean file.** Headlines of the README: the two product formulas (3.6), approximation at the sharp cost (3.8(f)), the class of place data and that it holds (3.8(b), (g)), numerator and denominator (3.8(h)), the adelic sum with monotonicity, invariance and the product formula at worlds (4.12). Each statable one is stated; the first formula of 3.6(a) is Mathlib's `Algebra.norm_eq_prod_embeddings` (`Mathlib/RingTheory/Norm/Transitivity.lean`, for a separable extension and an algebraically closed target) and is named in the module docstring as not restated. No padding: no declaration follows from one library lemma, restates a definition or mirrors a Check. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; imports are three Mathlib modules.

| Declaration | Context | README | Elaborated type against README |
| --- | --- | --- | --- |
| `Place`, `Place.abs` | `(K : Type u) [Field K]` | 3.5(a) | every field, as the README says; two constructors, norm of `ℂ` and of `ℂ_[p]` |
| `psum` | `[NumberField K]` | 3.5(b) | finsum divided by `finrank ℚ K` |
| `rootDiscrLog`, `adelicCost` | `[NumberField K]` | Conventions, 3.8(a) | log\|disc\|/n; 100(1 + log n)² + R_K |
| `IsDivisor` | `[NumberField K]` | 3.7(a) | finite support, equal values at equal absolute values, realised at every `fin p w` |
| `psum_log_abs_eq_zero` | any universe | 3.6(b) | all x, x = 0 included |
| `exists_ne_zero_abs_sub_le` | any universe | 3.8(f) | cost log n + R_K + log 2; centres of finite support, equal at equal absolute values |
| `Unram`, `diffLog`, `IsFrobeniusAt`, `frobeniusAt` | as in the supplier | Conventions | bodies equal to those of PressureLawsAndTaggedPacketsPartIII's `Suggested.lean` at its head, character for character up to `Module.` |
| `IsInertialAt` | as in the supplier | Conventions | body equal to that of RestrictionSpacesOfStationsPartIII's `Suggested.lean` at its head |
| `PlaceAPI` (9 fields) | `K : Type`; `[IsGalois ℚ K]` on fields 2–8 | 3.8(b) | each field equals its statement; field 9 binds the prime under the existential and reads ρ(x) through `ZMod.val` |
| `placeAPI`, `exists_num_den` | — ; any universe | 3.8(g), (h) | a, b in `𝓞 K`, b ≠ 0, a = b·x, both bounds at every `σ : K →+* ℂ` |
| `World`, `World.abs` | — | 4.10 | same shape as `ComplexPlace` and `ComplexPlace.absVal` of EllipticCurveEnvironments at its head |
| `World.act`, `World.place` | — | 4.11(a) | `g.trans h` is h∘g, so \|z\|_(w·g) = \|g z\|_w; restriction through `algebraMap F ℂ` |
| `World.IsFieldFinite` | — | 4.11(b) | some number field F ⊆ ℂ; cofinitely many p with f = 0 at every world over p |
| `IsAdelicSum`, `exists_isAdelicSum` | `F : IntermediateField ℚ ℂ`, `[NumberField F]` | 4.12(a)–(b) | finite support asked of f |
| `IsAdelicSum.mono`, `.map_comp_act`, `.map_log_abs_eq_zero` | field-finite hypotheses on every function | 4.12(b)–(c) | as stated; x algebraic over ℚ |

**The adversarial pass.**

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Normalisation witness (Conventions) | ℚ(i), x = 1 + i | \|σx\| = 2^(1/2) twice, ‖wx‖ = 2^(−1/2) twice; psum = (log 2 − log 2)/2 = 0; ht = (log 2)/2; unweighted count gives (½ log 2 + 0)/2 = (log 2)/4 | holds | none |
| 1.1(b) | κ = trdeg(ℂ/K) finite; infinite | trdeg over K(z) and K(z′): κ − 1 both; κ both | holds for K of any cardinality | none |
| 1.1(d), (c) | K = ℝ; K = ℚ, z = π, z = √2 | ℂ^(conj) = ℝ; orbit of π ⊇ {π + n}; orbit of √2 = {±√2} | holds | none |
| 1.2(c), (d) | ℚ(i); ℚ(2^(1/3)); H = AutC; H = Aut(ℂ/K); H between, K not Galois | index 2; index 3, hull of degree 6; ℂ^H = ℚ; ℂ^H = K; through the hull N, H/Aut(ℂ/N) = Gal(N/ℂ^H) | holds | none |
| 1.2(h), (i) | X = ℂ, F = ℚ, x = 2^(1/3), K = ℚ; F a number field in (i) | [ℚ(x) : ℚ] = 3 = #orb·1; orb_alg under Aut(ℂ/F) is the orbit under Aut(ℂ/alg) because F ⊆ alg | holds; F a number field is used | none |
| 2.3(c) | ℚ(i) at 5 and at 3 | \|v(2 + i)\| = 1/5 against \|w(2 + i)\| = 1, no isometry; at 3 equal absolute values, the unramified conjugation | hypothesis needed, as stated | none |
| 2.4(a) contact, localDiff | ℚ(i) at 2; ℚ(√2) at 2; ℚ(i) at 3, 5; v = w | sup\|2b\| = 1/2, contact log 2, d = 2/2 = 1; sup = \|2√2\| = 2^(−3/2), contact (3/2) log 2 = 1.0397, d = 3/2; \|2v(i)\| = 1, contact 0; −log 0 = 0 | holds; sign ≥ 0 | none |
| 2.4(b) ur e | p = 2: ζ₃, i; m = 0 | ζ₃ unramified, i ramified; 0 excluded since 2 ∣ 0 | holds | none |
| 3.5(c), (e) | ℚ, x = 3/2; ℚ(i), f = log\|2\|_v | log(3/2) + log 2 + 0 = log 3; 2·psum f = 2 log 2 − 2 log 2 = mult·f_v + n_𝔭·f_𝔭 | holds | none |
| 3.5(b) monotone | f = 1, g = indicator of the archimedean places | psum 1 = 0 (infinite support), psum g = 1, g ≤ 1 | finite support needed, as stated | none |
| 3.6(a), (b) | ℚ(i), 1 + i; x = 0; ℚ(i), x = 2 at (1 + i) | log 2 − log 2 + 0 = 0; all terms log 0 = 0, N(0) = 0; 2·(−log 2) = log(1/4) = log N(𝔭)^(−2) | holds | none |
| 3.7(b)–(e) | ℚ, x = 2; x = 0, n = 0; s = ∅ | prin 2 + bill(1/2) = (log 2, −log 2) + (0, log 2) = bill 2; prin(0⁰) = prin 1 = 0 = 0·prin 0; sum 0 covered, log 0 = 0 | holds | none |
| 3.7(f) | ℚ, prin 2; arch 1 over ℚ and ℚ(i) | (2ℤ, −log 2), deg^ = 0; (ℤ, −1), deg^ = −1; (O_K, −2), deg^ = −2 = −2·deg(arch 1); O(−D) has module Π𝔭^(k) and metric e^(−a(v))\|x\|_v by the conventions of ArakelovGeometryAndAbelianHeights §1.7 | holds; sign and factor pinned | none |
| 3.8(d), (f) | K = ℚ, a = (a_∞, −k_p log p), N = Πp^(k_p) | x ∈ b_fin + Nℤ, \|x − b_∞\| ≤ e^(a_∞) with e^(a_∞) ≥ 2N: an interval of length 4N holds a nonzero point; thresholds (r₂ log(2/π) + ½ log\|d\|)/n ≤ R_K/2 and log n + R_K, in the units of ArithmeticTensorPrices §§2.3, 2.5 | holds; the case x₁ = 0 of the route gives \|y − b\| ≤ e^a/2 + e^a/2 | none |
| 3.8(g) 1 | L = log n ≥ 0 | 100(1 + L)² ≥ L + log 2 since 100 + 200L ≥ L + 0.694 | holds | none |
| Statements 2–6 | ℚ; ℚ(i) at 2, 3, 5 | ℚ: disc 1, group trivial; at 2 conjugation inertial and 2 ∣ 4; \|v(1 + i)\| = 2^(−1/2) ∈ (1/2, 1); at 5 Frob = 1 and \|v(c(2 + i))\| = 1 ≠ 1/5; a σ outside the decomposition group fails at an x ∈ 𝔭 with σx ∉ 𝔭 | hold; Galois and Unram used where stated | none |
| Statements 7, 8 | ℚ; ℚ(i) at 2; ℚ(ζ₈) at 2; ℚ(√5), s = {5}; s = ∅, K = ℚ | 0 ≤ log p; log 2 ≤ 2 log 2 (route: 1.5 log 2); 2 log 2 ≤ 3 log 2; (log 5)/2 ≤ log 2 + log 5; 0 ≤ 0; in general δ/e ≤ 1 − 1/e + v_p(e) ≤ 1 + v_p(n) | hold | none |
| Statement 9 | ℚ(i): p = 5; p = 3 | ρ(i) = 3, 3² = 9 ≡ −1; no square root of −1 modulo 3 | holds | none |
| 3.8(e), (h) | ℚ, x = 3/2; x = 0 | r = log 3 + 100, a = 3, b = 2; a = 0, b = 1 ≤ e^100; bx covered by (arch r − bill x) + bill x | holds | none |
| 3.8(i) | n = 12, s = {2, 3}; n = 1, s = {2} | 2 log 2 + log 3 = log 12; 0 ≤ 0 | holds | none |
| 3.9(b), (c) | ℚ(i) at 3; n = p, w = v | same centre (3), equal absolute values, different residue maps; red(z)^p = red(z) exactly on ℤ/p | holds | none |
| 4.10 | world over 2, 3; s = ∅ | \|2\|_w = 1/2 ≤ 1; 1/12 ≤ 1/3 ≤ 12; 0 ≤ loss_w(0)·r | holds | none |
| 4.11(a) action | h∘g against g∘h | w·(gh) = w∘g∘h = (w·g)·h; ℚ(i), pad at 5, conjugation: \|2 + i\|_(w·g) = 1 | right action, as stated | none |
| 4.12 existence | f∘place_F = f′∘place_F′ | both pull back to Place(F ⊔ F′), psum unchanged by 4.11(c); place onto gives f = f′ when F = F′ | consistent; the functional is well defined on the field-finite functions | none |
| 4.12(b)–(c) | constant 1; winf 1; x = 2; x = 0 | not field-finite, value free; 1; log 2 − log 2 = 0; function 0 | hold | none |
| GlobalFields §0.5 | ℚ(i)/ℚ into ℂ_2, ℂ_3, ℂ_5, ℂ; 𝔽_2(s)/𝔽_2(t); Ω with the trivial absolute value; K_v = ℝ into ℂ_p | counts 2, 2, 1 + 1, 2 with n_w = 2, 2, 1 and 1, 2; one embedding against n_w = 2, and \|τ(P(s))\|² = 2^(−d) = ‖P(s)‖_w; no continuous embedding of a nondiscrete field into a discrete one; none of the connected ℝ into ℂ_p | holds; separability needed for the count only | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BelyiMaps §10.5 | yes, on main | yes | statement 1, the fixed field of Aut(ℂ/K) |
| 1.2 | BelyiMaps §10.5 | yes, on main | yes | statements 2 and 3, with the hypotheses "finite over the fixed field" and "closed" that 1.2(c)–(d) meet |
| 1.2 | DeligneWeightsAndPurity §0.5 | yes, on main | yes | (ii) for pads, with #ℂ_p = 𝔠 from the pinned declarations; (iv) for comparison |
| 2.3 | PadicPeriodRings §1.1 | yes, on main | yes | isometric, unique continuous extension of Galois automorphisms |
| 2.4 | PadicPeriodRings §§0.5 and 1.1 | yes, on main | yes | inertia as the residue-trivial automorphisms of an algebraic closure |
| 2.4 | SmallRamificationAndAbelianVarietyBaseCases §1.1 | yes, on main | yes | the normalised different with the values 1 and 3/2 |
| 3.5 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | Arch K, finite places, R_K |
| 3.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main under ShortGRH | yes | clause (e) |
| 3.5 | GlobalFields Layer 0 (the section the package adds, §0.5) | yes, the unit of the package | yes | C01 on the form of the citation |
| 3.6 | GlobalFields Layer 0 (§0.5) | yes, the unit | yes | used in (c) |
| 3.7 | ArakelovGeometryAndAbelianHeights §1.7 | yes, on main | yes | (𝔞, λ), deg^, (f) with −mult(v)·log\|f\|_v, O(D) |
| 3.8 | ArithmeticTensorPrices §§2.3 and 2.5 | yes, on main | yes | closed bounds, value-group hypothesis, O_(K_v) at almost all places: all met by a divisor and centres of finite support |
| 3.8 | GlobalFields Layer 0 (§0.5) | yes, the unit | yes | the weights n_v |
| 3.8 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | — |
| 3.8 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (a) existence, uniqueness, Unram ⟺ e_p = 1; (b) first clause |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, open head | yes | (a)(iii) and (b); s any finite set containing the primes dividing disc K |
| 3.9 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main under ShortGRH | yes | — |
| 3.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (c), with the embeddings inducing the absolute value of v |
| 4.10 | EllipticCurveEnvironments §4.11 | yes, open head | yes | (a) |
| GlobalFields §0.5 | GlobalFields §§0.2–0.4 | yes, on main | yes | density, the exponent c of §0.3, the norm formula and the unique topology of §0.4 |
| Remark of 3.8 (comparison) | ExplicitNumberFields §0.7; EllipticCurveEnvironments §4.13(a) | yes | yes | at K = ℚ Serre's bound reads R_E ≤ (1 − 1/n) Σ log p + log n, as the Remark says |

The supplier addition was reviewed as a statement: it belongs to GlobalFields Layer 0, is stated for every finite extension and every locally compact place, takes the form of `### 0.4` (bullets after "Prove:", a route, Checks, a needs line), carries the free id 0.5, cites no source and derives each clause from §§0.2–0.4, and has no record line and no gap. Nothing at the pins counts the embeddings above a prime (the Tau Ceti files on the prime of a p-adic embedding have no cardinality statement), and no roadmap on main or open head states it. GlobalFields' `Suggested.lean` has no declaration for §0.4, so the unit needs none.

**Ownership.** A search of the open heads and of main for the adelic cost, the class of place data, the normalised sum, pads and field-finite functions finds only RestrictionSpacesOfStationsPartIII, which names this roadmap as their owner. What LocalDifferentsThroughEmbeddingsPartII is said to state (the sum of contacts, the sharp extension bound) is in that package's filed text. The four cited roadmaps that are not on main are earlier in the merge order.

**Library.** Every backticked library name of the README resolves at the pins; the statements of the Tau Ceti theorems on fixed fields, closed subgroups and indices, of `RingHom.norm_pow_localDegree`, of `NumberField.absLogHeight₁_eq_div`, of `TauCeti.mk_le_continuum_of_secondCountableTopology` and of `TauCeti.localRootDiscrExp` were opened and cover the uses. No target of the README is proved at the pins beyond the two groups the README already cites.

**Dependency check.**

```
depcheck: 169 roadmaps, 960 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 38638504ec72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder (README, Lean file, manifest, metadata, the additions record and unit, the package report). No pull-request number, process narrative, machine path or extraction line number in the README or the docstrings; every section has a locator and a needs line.

Filed text: 13 sections and the three preamble paragraphs compared (board issue 42586); departures: none. Three points checked and found carried: the items (v)–(vii) the filed text takes from GlobalAndLocalRegisters are cited as the pinned Tau Ceti and Mathlib declarations that state them; the filed citation of RestrictionSpacesOfStationsPartIII §2(c) follows its text to §0.14(a)(iii), where that roadmap now proves the inertia criterion; the filed citation of RestrictionToSynchronizedIntervalsPartII §8 is absent because that roadmap is later than this one and cites it, and the two statements it was cited for are proved here in 3.8(g). The addition (A1), filed for GlobalFields §0.4, is the new unit §0.5 with the filed hypotheses.

## Not verifiable

- The 26 files of OAI26lib other than `RankCircuits/Place/API.lean`: not in the cache, so the declaration names in the Locators lines of 1.1–3.7, 3.9 and 4.10–4.12, and the filed statuses that rest on them, were not opened. The one file read bears out 3.8(a)–(e) and their statuses, including the instance argument of (d) and (e).
- That `Suggested.lean` elaborates: no Lean was run in this pass; the supplied elaborated signatures were read instead.
- The claims of the Summary about what the collection's formal proofs reach: taken from the filed text.

## Source issues

- none

## For the human reviewers

- Licence: names and statement shapes of `adelicCost`, `PlaceAPI` (its nine field names), `placeAPI` and `exists_num_den` in `Suggested.lean` agree with `lean/OAI/NumberTheory/RankCircuits/Place/API.lean` of openai/math at 25d68c0, recorded as Apache-2.0 in `sources.toml`.
- Not tested: OAI26lib has the largest share of the locators (43 of about 56); only one of its 27 cited files was readable here, so wording and arrangement were compared against that file and the README's own file lists.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2e52dd28195f273c87e8ec612432334e85d960df", "job": "RT-LocalDifferentsThroughEmbeddings~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
