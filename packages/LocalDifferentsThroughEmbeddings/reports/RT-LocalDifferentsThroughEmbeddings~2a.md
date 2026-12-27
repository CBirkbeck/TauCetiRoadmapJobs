<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47545#issuecomment-8115641782 -->
Red team round 2 pass a (claude) of d42cfa4

Verdict: accepted

**Source independence:** 18 passages compared with 3 sources (8 Milne locators, 4 manuscript locators, 3 passages of the one cached file of the formal library against 3.8(a)–(e), and 3 docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists the mathematics forces; largest share OAI26lib, about 43 of 56 locators; contents compared with OAI26lib through the README's own lists of its files: independent (the order of 3.5–3.8 is forced by their needs lines, and no layer is one directory except Layer 2). Only one of its 27 files could be read.

**Research link:** the roadmap fixes the normalisations (places as embeddings, the normalised sum, pads, the class of place data, the adelic sum) that the formal proofs accompanying OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint) import; README Summary and OAI26TSF Definitions 2.3 and 2.7. Its classical core is the product formula, the adelic Minkowski lemma and covering by adelic balls.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for OAI26lib, an unrefereed repository (adelicCost, PlaceAPI and exists_num_den read there). Field: algebraic number theory. No cited author matches the pull request's author. Fit: every section rests directly on pinned Mathlib and Tau Ceti; classical inputs are cited to Milne's notes (author's page, 2020).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. The one finding of round 1 is repaired, and no repair introduced an error. Every statement I instantiated holds; every supplier citation resolves, on main or at the open head, to a section that states what is used; the library declarations the routes rest on were opened at the pins; the filed text is carried. Two small corrections, neither blocking. The whole README (632 lines), the whole `Suggested.lean` (261 lines), the supplier addition and the filed text were read line by line. No Lean was run in this pass.

Source independence: 18 passages compared with 3 sources (8 Milne locators, 4 manuscript locators, 3 passages of the one cached file of the formal library against 3.8(a)–(e), and 3 docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists the mathematics forces; largest share OAI26lib, about 43 of 56 locators; contents compared with OAI26lib through the README's own lists of its files: independent (the order of 3.5–3.8 is forced by their needs lines, and no layer is one directory except Layer 2). Only one of its 27 files could be read.

Research link: the roadmap fixes the normalisations (places as embeddings, the normalised sum, pads, the class of place data, the adelic sum) that the formal proofs accompanying OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint) import; README Summary and OAI26TSF Definitions 2.3 and 2.7. Its classical core is the product formula, the adelic Minkowski lemma and covering by adelic balls.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for OAI26lib, an unrefereed repository (adelicCost, PlaceAPI and exists_num_den read there). Field: algebraic number theory. No cited author matches the pull request's author. Fit: every section rests directly on pinned Mathlib and Tau Ceti; classical inputs are cited to Milne's notes (author's page, 2020).

## The findings of round 1 at this head

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| Pass b, F01 (P2): the contract for GlobalFields §0.5 gave c = 2 at a complex place of the number field | repaired | The contract now reads "at the base ℚ with Ω = ℂ or Ω = ℂ_p, where c = 1 (the completions of ℚ being ℝ and ℚ_p, each with its own absolute value inside Ω), a complex place w of the number field enters through n_w = 2 and a real one through n_w = 1" (README line 591). Recomputed: ℚ(i), x = 1 + i, Ω = ℂ: \|τ(x)\|^(1·2) = 2 = \|N(1 + i)\|, the value ‖1 + i‖ = 2 of GlobalFields §0.3's Check; the old exponent gave 4. |
| Pass a, C01 and pass b, N01: the needs lines of 3.5, 3.6 and 3.8 name the added section by its title | settled by the repair's reason | The three lines are unchanged (lines 248, 276, 374). The reason given holds: GlobalFields on main ends Layer 0 at §0.4, so the id cannot be resolved there before the unit is applied. The edge to GlobalFields is present, and the id stands in the status lines, the Dependencies paragraph, the Scope and the contract. Not raised again. |
| Pass a, C02: the place of the constant O(1 + δ(H)) in the manuscript | repaired | "display (2.2), in the paragraph after Definition 2.8, and the paragraphs after it on rounding and on scaling by one element, p. 21" (line 516). Definition 2.8 and display (2.2) are on the page whose running head is 21 (OAI26TSF lines 1016 and 1021). |
| Pass a, C03 and pass b, C03: 4.12 uses 1.2(a); the Remark of 2.4 uses two Tau Ceti declarations | repaired | "*Needs:* 1.2, 3.5, 3.6, 4.11" (line 491), "4.12 needs 1.2, 3.5, 3.6 and 4.11" (line 509), and the two declarations on the needs line of 2.4 (line 197); both are at the pin (`RingTheory/DedekindDomain/Different/Completion.lean`, `NumberTheory/NumberField/LocalGlobal/Different/Exponent.lean`). |
| Pass a, N01: "Dedekind's criterion" | repaired | "the theorem that p ramifies in K exactly when it divides disc K (Milne, *Algebraic Number Theory*, Theorem 3.35, p. 60)" (line 364). |
| Pass a, N02: the Check L = K of the unit | repaired | The Check now says "this count is what the case tests, as the extension of the second statement is ι itself and the third statement reduces to the definition of c". |
| Pass b, C01: the manuscript is cited in the Conventions too | repaired | "serves only the comparison after Layer 4 and the last row of the table of words with other meanings above" (line 52); the reference entry adds Definition 2.17 (p. 37), which is on the page with running head 37 (OAI26TSF line 1800). |
| Pass b, C02: the clauses (v)–(vii) of GlobalAndLocalRegisters | repaired | "the clauses (v)–(vii) that GlobalAndLocalRegisters adds to DeligneWeightsAndPurity as a section of their own at the end of that roadmap's Layer DWP.0" (line 541). At that roadmap's open head the section is there, after §0.19 and before Layer DWP.1, with the three clauses. |
| Pass b, N02: a declaration on the needs line of 3.6 that its route does not use | repaired | The needs line of 3.6 (line 276) no longer names it; the route of 3.6(c) takes an embedding at each prime from the count n_𝔭 ≥ 1 of 3.5(e). |

No repair changed a statement, an id or a Lean name. The rewritten contract sentence, the rewritten locator and the rewritten Check were each recomputed (rows above and in the table below) and are true.

## C01 — The comparison with Arakelov divisors says where bill x goes only for x ≠ 0

In 3.7(f) (README line 302) the last clause reads "for x ≠ 0, D(bill x) is the coefficientwise minimum of (x) and 0", and nothing is said of x = 0, where (x) is not defined. The filed Remark of §7 (board issue 42586) closes that case with a sentence of its own: the image of bill 0 is 0. It follows from bill 0 = 0 (3.7(d)) and the formula for D, since every k_𝔭 and every a(v) is 0, so nothing stated is wrong; but a reader who applies the clause to every x has no value at 0. Add "and D(bill 0) = 0" to the clause.

## C02 — In 3.5(e) the symbol f_𝔭 stands for two things in one formula

The comparison 3.5(e) (README lines 235–239) writes f_𝔭 for the value of the function f at the embeddings inducing 𝔭, and in the next line defines n_𝔭 = e_𝔭f_𝔭 with f_𝔭 the residue degree; the displayed sum Σ n_𝔭·f_𝔭 then reads, with the second meaning, as Σ e_𝔭f_𝔭². The intended reading is clear from the Check (n_𝔭 = 2 and f_𝔭 = −log 2 at the prime (1 + i) of ℚ(i), where the residue degree is 1). Writing the value as f(𝔭), and f(v) at an infinite place, would remove the clash; 3.7(f) and the route of 3.8(g), which use f_𝔭 for the residue degree only, need no change.

## Verified sound

Counts: 26 declarations read (18 definitions and structures, 8 theorems); 12 README sections with their lettered clauses and the nine statements of the class read; 12 source locators verified (8 Milne, 4 manuscript) and one library file read against 3.8; 47 Checks recomputed (44 in the README, 3 in the addition); 21 supplier citations checked; 30 library declarations opened at the pins, the rest resolved by name.

**Headline theorems.** From the README's Summary: the two product formulas (3.6(a), (b)); approximation at the sharp cost (3.8(f)); the class of place data and that it holds (3.8(b), (g)); numerator and denominator (3.8(h)); the adelic sum, with monotonicity, invariance and the product formula at the worlds (4.12). Each is stated in `Suggested.lean`, except the first formula of 3.6(a), which is Mathlib's `Algebra.norm_eq_prod_embeddings` (`Mathlib/RingTheory/Norm/Transitivity.lean`: a separable extension, an algebraically closed target) and is named in the module docstring as not restated. No padding: none of the eight theorems follows from one library lemma, restates a definition or mirrors a Check. No `set_option`, no `lemma`, no sorry'd data; three Mathlib imports.

**Declarations.**

| Declaration | Section, binders | README | Lean type against the README |
| --- | --- | --- | --- |
| `Place`, `Place.abs` | Layer 3; `(K : Type u) [Field K]` | 3.5(a) | every field, as the README says; `arch σ` with ‖σ x‖, `fin p w` with ‖w x‖ in `ℂ_[p]` |
| `psum` | `[NumberField K]` | 3.5(b) | `(∑ᶠ v, f v) / finrank ℚ K`; value 0 on an infinite support, as the Check on the constant 1 uses |
| `rootDiscrLog`, `adelicCost` | `[NumberField K]` | Conventions, 3.8(a) | log\|disc\|/n; 100(1 + log n)² + R_K: 100 for ℚ, 287.3679 for ℚ(i) |
| `IsDivisor` | `[NumberField K]` | 3.7(a) | finite support; equal values at equal absolute values; realised at every `fin p w` |
| `psum_log_abs_eq_zero` | universe u | 3.6(b) | every x, 0 included (all terms log 0 = 0) |
| `exists_ne_zero_abs_sub_le` | universe u | 3.8(f) | `log n + R_K + log 2 ≤ psum K a`; centres of finite support, equal at equal absolute values; x ≠ 0 |
| `Unram`, `diffLog`, `IsFrobeniusAt`, `frobeniusAt` | every field for the last two | Conventions | p ∤ disc; −log‖disc‖/n in `ℂ_[p]`; \|v(σx) − v(x)^p\| < 1 on \|v(x)\| ≤ 1; `Classical.epsilon`, the type of automorphisms being inhabited |
| `IsInertialAt` | every field | Conventions | \|v(σx) − v(x)\| < 1 on \|v(x)\| ≤ 1, the predicate of RestrictionSpacesOfStationsPartIII §0.14 |
| `PlaceAPI` | `K : Type`; `[IsGalois ℚ K]` on fields 2–8 | 3.8(b) | each field is its statement; field 8 asks that s consist of primes and that every prime outside s be unramified; field 9 binds the prime under the existential and reads ρ(x) through `ZMod.val` |
| `placeAPI` | — | 3.8(g) | the structure, no hypothesis |
| `exists_num_den` | universe u | 3.8(h) | a, b in `𝓞 K`, b ≠ 0, a = b·x, both bounds at every `σ : K →+* ℂ`; `absLogHeight₁` is Mathlib's, defined through ℚ(x) |
| `World`, `World.abs` | Layer 4 | 4.10 | an automorphism of ℂ or an isomorphism ℂ ≃ `ℂ_[p]`; ‖g z‖ |
| `World.act` | — | 4.11(a) | `g.trans h` is h∘g, so \|z\|_(w·g) = \|g z\|_w: a right action |
| `World.place` | `F : IntermediateField ℚ ℂ` | 4.11(a) | restriction through `algebraMap F ℂ` |
| `World.IsFieldFinite` | — | 4.11(b) | some number field F ⊆ ℂ; for cofinitely many p, f = 0 at every world over p |
| `IsAdelicSum`, `exists_isAdelicSum` | `[NumberField F]` | 4.12(a)–(b) | finite support asked of f |
| `IsAdelicSum.mono`, `.map_comp_act`, `.map_log_abs_eq_zero` | field-finite hypotheses on every function | 4.12(b)–(c) | as stated; x algebraic over ℚ, x = 0 included |

**The adversarial pass.**

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Normalisation witness | ℚ(i), x = 1 + i | \|σx\| = 2^(1/2) twice, ‖wx‖ = 2^(−1/2) twice: psum = (log 2 − log 2)/2 = 0; ht = (log 2)/2; one place counted once gives (log 2)/4 | holds | none |
| 1.1(a)–(c) | K = ℝ; K = ℚ, z = π; κ finite and infinite | conjugation exchanges ±i; orbit of π ⊇ {π + n}; trdeg over K(z) and K(z′): κ − 1 both, κ both | holds for K of any cardinality | none |
| 1.2(c), (d) | ℚ(i); ℚ(2^(1/3)); H = AutC; H = Aut(ℂ/K); H between, K not Galois | index 2; index 3, hull of degree 6; ℂ^H = ℚ; ℂ^H = K; through the hull N, H/Aut(ℂ/N) = Gal(N/ℂ^H), so Aut(ℂ/ℂ^H) = H | holds; the Tau Ceti theorem asks K finite over ℂ^H, which holds | none |
| 1.2(g)–(i) | X = ℂ, F = ℚ, x = 2^(1/3); g∗x and g(K); F ⊄ alg in (i) | [ℚ(x) : ℚ] = 3 = #orb·1; h fixes g(K) iff g⁻¹hg fixes K; the orbit under Aut(ℂ/alg) needs F ⊆ alg, which "F a number field" gives | holds | none |
| 2.3(c), (d) | ℚ(i) at 5 and 3; two pads equal in absolute value on ℂ | \|v(2 + i)\| = 1/5 against \|w(2 + i)\| = 1: no isometry; at 3 the unramified conjugation; e′∘e⁻¹ isometric, so the identity on ℚ_p | hypothesis needed, as stated | none |
| 2.4(a) | ℚ(i) at 2; ℚ(√2) at 2; ℚ(i) at 3, 5; v = w | sup\|2b\| = 1/2, contact log 2, d = 2/2 = 1; sup = 2^(−3/2), contact (3/2)·log 2 = 1.0397, d = 3/2; \|2v(i)\| = 1, contact 0; −log 0 = 0 | holds; contact ≥ 0 | none |
| 2.4(b) | p = 2: ζ₃, i; m = 0 | ℚ₂(ζ₃) unramified, ℚ₂(i) ramified; 2 ∣ 0 excludes m = 0 | holds | none |
| 3.5(b), (c), (e) | constant 1 against the archimedean indicator; ℚ, 3/2; ℚ(i), log\|2\|_v | 0 against 1; log(3/2) + log 2 = log 3 = log max(3, 2); 2·log 2 − 2·log 2 = mult·f_v + n_𝔭·f_𝔭 | holds; finite support needed, as stated | none |
| 3.6(a)–(c) | ℚ(i), 1 + i; x = 0; x = 2 at (1 + i) | log 2 − log 2 + 0; every term log 0 = 0 and N(0) = 0; 2·(−log 2) = log(1/4) = log N(𝔭)^(−2) | holds | none |
| 3.7(b)–(e) | x = 0, y = 2 in prin(xy); n = 0; s = ∅; ℚ, x = 2 | prin 0 = 0 ≠ prin 0 + prin 2, so x, y ≠ 0 is needed and stated; prin(0⁰) = 0 = 0·prin 0; the sum 0 is covered; prin 2 + bill(1/2) = bill 2 | holds | none |
| 3.7(f) | ℚ, prin 2; arch 1 over ℚ and ℚ(i); the metric of O(−D) | (2ℤ, −log 2), deg^ = 0; (ℤ, −1) and (O_K, −2), deg^ = −[K : ℚ]·1; module 𝔞_D and e^(λ_v/mult(v))·\|x\|_v = e^(−a(v))·\|x\|_v by ArakelovGeometryAndAbelianHeights §1.7 | holds for x ≠ 0 | C01 |
| 3.8(d), (f) | K = ℚ, N = Π p^(k_p); the general threshold | deg a ≥ log 2 means e^(a_∞) ≥ 2N: an interval of length 4N holds a nonzero point of b + Nℤ; Minkowski: n·deg a ≥ r₂·log(2/π) + (1/2)·log\|d\|, at most n·R_K/2; covering: ArithmeticTensorPrices §2.5 states the threshold log₂(n·\|d\|^(1/n)), which is (log n + R_K)/log 2; its route (dual vectors of norm at least r^(3/2), covering radius at most r/r^(3/2)) was reread and gives it | holds; when x₁ = 0 the route gives \|y − b\| ≤ e^a/2 + e^a/2 | none |
| Statements 1–6 | L = log n ≥ 0; ℚ; ℚ(i) at 2, 3, 5 | 100(1 + L)² ≥ L + log 2; trivial group and disc 1; conjugation inertial at 2 and 2 ∣ 4; \|v(1 + i)\| = 2^(−1/2) ∈ (1/2, 1); \|v(c(2 + i))\| = 1 ≠ 1/5 | hold; Galois and Unram used where stated | none |
| Statements 7–9, (i) | ℚ(i) at 2; ℚ(ζ₈); ℚ(√5); s = ∅ and K = ℚ; ℚ(i) at 5 and 3; n = 12 | log 2 ≤ 1.5·log 2 ≤ 2·log 2; 2·log 2 ≤ 3·log 2 and ≤ log 4 + log 2; (log 5)/2 ≤ log 2 + log 5; 0 ≤ 0; ρ(i) = 3 with 3² ≡ −1, no such map modulo 3; 2·log 2 + log 3 = log 12 | hold | none |
| 3.8(e), (h) | ℚ, 3/2; x = 0 | r = log 3 + 100, a = 3, b = 2; a = 0 and any b covered by arch r − 0 | holds | none |
| 3.9(b), (c) | ℚ(i) at 3; n = p, w = v | one centre, equal absolute values, two residue maps; red(z)^p = red(z) exactly on ℤ/p | holds | none |
| 4.10, 4.11 | worlds over 2 and 3; s = ∅; h∘g against g∘h | 1/2 ≤ 1; 1/12 ≤ 1/3 ≤ 12; 0 ≤ loss_w(0)·r; w·(gh) = (w·g)·h | hold; right action | none |
| 4.12 | two fields for one function; constant 1; winf 1; x = 2; x = 0; translation by g | both pull back to Place(F ⊔ F′) with psum unchanged; not field-finite, value free; 1; log 2 − log 2 = 0; the zero function; f(·g) is Over g(K) with the same psum | holds; well defined on the field-finite functions | none |
| GlobalFields §0.5 (the unit) | ℚ(i)/ℚ into ℂ_2, ℂ_3, ℂ_5, ℂ; ℚ(i) over itself at 3 into ℂ_3; 𝔽_2(s)/𝔽_2(t); trivially valued Ω | counts 2, 2, 1 + 1, 2 with n_w = 2, 2, 1, 2; c = 2 and ‖3‖_v = 1/9 = \|3\|²; one embedding against n_w = 2, and \|τ(P(s))\|² = 2^(−d) = ‖P(s)‖_w; no continuous map from a nondiscrete field to a discrete one | holds; separability needed for the count only | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BelyiMaps §10.5 | yes, on main | yes | statement 1, the fixed field of Aut(ℂ/K) |
| 1.2 | BelyiMaps §10.5 | yes, on main | yes | statements 2 and 3 with their hypotheses (finite over the fixed field; closed) |
| 1.2 | DeligneWeightsAndPurity §0.5 | yes, on main | yes | (ii) for pads; (iv) for comparison |
| 2.3 | PadicPeriodRings §1.1 | yes, on main | yes | isometric, unique continuous extension |
| 2.4 | PadicPeriodRings §§0.5 and 1.1 | yes, on main | yes | inertia of an algebraic closure as the residue-trivial automorphisms |
| 2.4 | SmallRamificationAndAbelianVarietyBaseCases §1.1 | yes, on main | yes | d(E)/e(E), a rational number |
| 3.5 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | Arch K, n_K, R_K |
| 3.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main under ShortGRH | yes | clause (e) |
| 3.5 | GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field) | yes, the unit of the package, §0.5 | yes | the count and the norm formula |
| 3.6 | GlobalFields Layer 0 (the same section) | yes, the unit | yes | used in (c) |
| 3.7 | ArakelovGeometryAndAbelianHeights §1.7 | yes, on main | yes | (𝔞, λ), deg^, (f), O(D) with ‖x‖_v = e^(−λ_v/mult(v))·\|x\|_v |
| 3.8 | ArithmeticTensorPrices §§2.3 and 2.5 | yes, on main | yes | closed bounds, the value-group hypothesis, O_(K_v) at almost all places, arbitrary centres |
| 3.8 | GlobalFields Layer 0 (the same section) | yes, the unit | yes | the weights n_v |
| 3.8 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | — |
| 3.8 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (a) existence, uniqueness, Unram ⟺ e_p = 1; (b) first clause |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, open head | yes | (a)(iii); (b) for every finite s containing the primes dividing disc K |
| 3.9 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main under ShortGRH | yes | — |
| 3.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (c) |
| 4.10 | EllipticCurveEnvironments §4.11 | yes, open head | yes | (a) |
| GlobalFields §0.5 | GlobalFields §§0.2–0.4 | yes, on main | yes | density (§0.2), the exponent c (§0.3), the norm formula and the unique topology (§0.4) |
| Remark of 3.8 (comparison) | ExplicitNumberFields §0.7; EllipticCurveEnvironments §4.13(a) | yes | yes | at the base ℚ Serre's bound reads R_E ≤ (1 − 1/n)·Σ log p + log n |

**The supplier addition.** The unit belongs to GlobalFields Layer 0, whose §0.4 it continues; it is stated for every finite extension and every locally compact place, in the form of §0.4 (bullets after "Prove:", a route, Checks, a needs line); the id 0.5 is free there (the README's one "§0.5" stands under its heading for AlgebraicCurves); it cites no source and each clause is derived in its route from §§0.2–0.4; it carries no record line and no gap. GlobalFields' Lean file has no declaration for §0.4 and none of the carriers the unit would need, so the unit adds none. A search of main and of the open heads for the count of embeddings above a place finds no other statement of it, and the two Tau Ceti files on the prime of a p-adic embedding (`NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean` and `AlgClEmbedding.lean`) have the norm formula and the existence of an embedding for number fields, and no cardinality statement.

**Ownership.** The consumers the README names (LocalDifferentsThroughEmbeddingsPartII and the six others) are packages on the board; what the README says Part II states (the sum of contacts, the sharp extension bound, the sum formula) is in that package's filed text. RestrictionSpacesOfStationsPartIII names this roadmap as a consumer and as the owner of the class of place data, and takes nothing from it. The four cited roadmaps that are not on main are earlier in the merge order.

**Library.** Opened at the pins and found to cover their use: `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (a countable ring, two injective maps, equal uncountable cardinalities), `Transcendental.exists_algEquiv_apply_eq_add_one`, `TauCeti.IsAlgClosed.fixedField_top_eq_bot`, `IntermediateField.fixingSubgroup_fixedField_of_fixingSubgroup_le`, `IntermediateField.relfinrank_fixedField_eq_relIndex` (for U the whole group and V = Aut(ℂ/K) it gives the index [K : ℚ]), `RingHom.norm_pow_localDegree`, `NumberField.FinitePlace.localDegree`, `NumberField.absLogHeight₁_eq_div` and the six laws of the absolute height, `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex`, `TauCeti.mk_le_continuum_of_secondCountableTopology`, `UniformSpace.Completion.algEquiv_smul_coe`; Mathlib `NumberField.absLogHeight₁`, `NumberField.logHeight₁_eq`, `Algebra.norm_eq_prod_embeddings`, `NumberField.Embeddings.card`, `NumberField.InfinitePlace.card_filter_mk_eq`, `IntermediateField.fixingSubgroup_le`, `IntermediateField.fixingSubgroup_sup`, `IntermediateField.fixingSubgroup_bot`, `IntermediateField.normalClosure_le_iff`, `LinearMap.exists_extend`. No target of the README is proved at the pins beyond the two groups it already cites.

**Sources.** Milne: Proposition 2.19 (p. 31), Theorem 3.35 (p. 60, for B free over A, which holds over ℤ), Theorem 7.13 (p. 111), Theorem 7.38 (p. 123, a separable extension, as in characteristic 0), Proposition 8.2 (p. 136), Lemma 8.6 (p. 137), Theorem 8.8 (p. 138) and the Frobenius element (p. 141): each is at the printed page given and supports the use. Manuscript: Definitions 2.3 (p. 18), 2.7 (p. 20), 2.17 (p. 37) and display (2.2) (p. 21).

**Dependency check.**

```
depcheck: 173 roadmaps, 1009 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder: the README, the Lean file, the manifest, the metadata, the record and the unit of the addition, and two reports. No pull-request number, process narrative, machine path or extraction line number in the README, the docstrings or the unit; every section has a locator, a status and a needs line; no gap in any wording.

Filed text: 13 sections and the preamble paragraphs compared (board issue 42586); departures: none. Checked again and carried: the items (v)–(vii) filed from GlobalAndLocalRegisters are cited as the pinned Tau Ceti and Mathlib declarations that state them; the filed citation of RestrictionSpacesOfStationsPartIII §2(c) follows that text to its §0.14(a)(iii); the filed citation of RestrictionToSynchronizedIntervalsPartII §8 is recorded as not carried in the package's report (that roadmap is later than this one and cites it, and the two statements are proved in 3.8(g)); the addition (A1) is the unit GlobalFields §0.5 with the filed hypotheses. One filed sentence of the Remark of §7 is left implicit (C01).

## Not verifiable

- The 26 files of OAI26lib other than `RankCircuits/Place/API.lean` are not in the sources cache, so the declaration names in the Locators lines of 1.1–3.7, 3.9 and 4.10–4.12, and the filed statuses resting on them, were not opened. The file read bears out 3.8(a)–(e), their statuses, and the instance argument of (d) and (e).
- That `Suggested.lean` elaborates: no Lean was run in this pass; the supplied elaborated signatures were read against the README instead.
- What the Summary says the collection's three formal proofs reach: taken from the filed text.

## Source issues

- none

## For the human reviewers

- **Licence.** `PlaceAPI`, its field names, `adelicCost` and `exists_num_den` in `Suggested.lean` agree in name and statement with lean/OAI/NumberTheory/RankCircuits/Place/API.lean of openai/math (Apache-2.0 by the filed text; the file carries no copyright line).
- **Not tested.** OAI26lib has the largest share of the locators (about 43 of 56); one of its 27 cited files was readable, so wording and arrangement were compared against that file and the README's own file lists only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d42cfa4cc1ae72a683388765077e4552950f7441", "job": "RT-LocalDifferentsThroughEmbeddings~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
