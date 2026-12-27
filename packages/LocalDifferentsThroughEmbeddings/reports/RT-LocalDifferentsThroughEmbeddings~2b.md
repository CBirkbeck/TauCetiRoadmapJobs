<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47545#issuecomment-8115724776 -->
Red team round 2 pass b (claude) of d42cfa4

Verdict: accepted

**Source independence:** 18 passages compared with 3 sources (8 locators of MilneANT, 5 of OAI26TSF, the one cached file of OAI26lib against 3.8(a)–(e) and the nine fields of `PlaceAPI`, and 4 further prose passages: the route of 2.3(e), the route of 3.5(e), difference 1 of the comparison with the manuscript, the docstring of `psum_log_abs_eq_zero`), none shared beyond formulas and hypothesis lists the mathematics forces; largest share OAI26lib, about 300 of about 315 locators (declaration names in the twelve Locators paragraphs); contents compared with OAI26lib through the README's lists of its files, since it is a tree of Lean files with no table of contents: independent (12 sections against 27 files of seven folders; 1.2, 3.8, 4.11 and 4.12 each draw on several folders; in Layer 3 the order 3.5, 3.6, 3.7, 3.8 is forced by the needs lines). Only one of those 27 files could be read here; see the human reviewers' section.

**Research link:** Layers 3 and 4 fix the places, heights, divisors and adelic sums in which the formal proofs of the OpenAI Math Release (OpenAI, 2026) state finiteness of Tate–Shafarevich groups, the zeros of elliptic L-functions and rank equal to order of vanishing; rests on the README Summary and on OAI26lib and OAI26TSF §2.2, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance for the class of place data, pads and the adelic sum, carried by OAI26lib (openai/math, unrefereed). Field: algebraic number theory. Personal mathematics: no cited author matches the pull request's author. Classical facts: Milne's course notes, v3.08, 2020 (author's page).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. The one finding of round 1 (the exponent c in the contract for GlobalFields §0.5) is repaired, and so are the small corrections and format notes of both passes, except the form of three needs lines, which the repair disputed for a reason that holds. No repair introduced an error. The full pass was run again on the whole README (632 lines), the whole `Suggested.lean` (261 lines), the supplier addition and the filed text: every statement instantiated holds, every supplier citation resolves to a section that states what is used, every library name is at the pins, both checks pass. Three format notes, none blocking. No Lean was run in this pass.

Source independence: 18 passages compared with 3 sources (8 locators of MilneANT, 5 of OAI26TSF, the one cached file of OAI26lib against 3.8(a)–(e) and the nine fields of `PlaceAPI`, and 4 further prose passages: the route of 2.3(e), the route of 3.5(e), difference 1 of the comparison with the manuscript, the docstring of `psum_log_abs_eq_zero`), none shared beyond formulas and hypothesis lists the mathematics forces; largest share OAI26lib, about 300 of about 315 locators (declaration names in the twelve Locators paragraphs); contents compared with OAI26lib through the README's lists of its files, since it is a tree of Lean files with no table of contents: independent (12 sections against 27 files of seven folders; 1.2, 3.8, 4.11 and 4.12 each draw on several folders; in Layer 3 the order 3.5, 3.6, 3.7, 3.8 is forced by the needs lines). Only one of those 27 files could be read here; see the human reviewers' section.

Research link: Layers 3 and 4 fix the places, heights, divisors and adelic sums in which the formal proofs of the OpenAI Math Release (OpenAI, 2026) state finiteness of Tate–Shafarevich groups, the zeros of elliptic L-functions and rank equal to order of vanishing; rests on the README Summary and on OAI26lib and OAI26TSF §2.2, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance for the class of place data, pads and the adelic sum, carried by OAI26lib (openai/math, unrefereed). Field: algebraic number theory. Personal mathematics: no cited author matches the pull request's author. Classical facts: Milne's course notes, v3.08, 2020 (author's page).

## The findings of round 1, one by one

| Earlier remark | State at this head | Witness |
| --- | --- | --- |
| Pass b, F01 (P2): the contract for GlobalFields §0.5 gave c = 2 at a complex place over the base ℚ | repaired | Supplier contracts, "From TauCetiRoadmap.GlobalFields", second bullet (line 591): "at the base ℚ with Ω = ℂ or Ω = ℂ_p, where c = 1 (the completions of ℚ being ℝ and ℚ_p, each with its own absolute value inside Ω), a complex place w of the number field enters through n_w = 2 and a real one through n_w = 1". Recomputed: ℚ(i), x = 1 + i, complex w: \|1 + i\|^(1·2) = 2 = ‖1 + i‖_w (GlobalFields §0.3, first Check); ℚ(i) at 2: (2^(−1/2))^(1·2) = 1/2 = ‖2‖_2 = ‖N(1 + i)‖_2. The unit's own definition of c ("c = 2 when K_v is ℂ") concerns a base with a complex completion and is untouched. |
| Pass a, C01 and pass b, N01: the needs lines of 3.5, 3.6, 3.8 cite the added unit by layer and description | not changed; disputed in the repair, and the reason holds | Lines 248, 276, 374 still read "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)". GlobalFields on main ends Layer 0 at `### 0.4`, so a needs line `GlobalFields §0.5` cites a section main does not have until the unit is applied; the section check, run again at this head, passes with the present form (output below). The edge to GlobalFields is present (dependency check: 0 problems). Not raised again; the three lines take the id when the unit is on main. |
| Pass a, C02: the constant O(1 + δ(H)) located after display (2.2) | repaired | Difference 2 of "Relation to the manuscript" (line 516): "display (2.2), in the paragraph after Definition 2.8, and the paragraphs after it on rounding and on scaling by one element, p. 21". OAI26TSF line 1016 (Definition 2.8), line 1021 (display (2.2), which holds the constant), page markers 21 and 22 at lines 1003 and 1044. |
| Pass a, C03 and pass b, C03: 4.12 does not list 1.2; 2.4 does not list the two declarations of its Remark | repaired | Line 491: "*Needs:* 1.2, 3.5, 3.6, 4.11"; line 509 likewise; line 197 lists `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`, both found in Tau Ceti at the pin. |
| Pass a, N01: "Dedekind's criterion" | repaired | Line 364: "the theorem that p ramifies in K exactly when it divides disc K (Milne, *Algebraic Number Theory*, Theorem 3.35, p. 60)"; MilneANT line 2667 states it for B free over A, which holds over ℤ. |
| Pass a, N02: the Check L = K of the unit | repaired | The unit now says "this count is what the case tests, as the extension of the second statement is ι itself and the third statement reduces to the definition of c". |
| Pass b, C01: the manuscript is also cited in the Conventions | repaired | Line 52: "serves only the comparison after Layer 4 and the last row of the table of words with other meanings above"; line 630 adds "Definition 2.17 (p. 37), in the Conventions". OAI26TSF line 1800, on the page whose marker is 37 (line 1789). |
| Pass b, C02: where GlobalAndLocalRegisters adds its clauses | repaired | Line 541: "the clauses (v)–(vii) that GlobalAndLocalRegisters adds to DeligneWeightsAndPurity as a section of their own at the end of that roadmap's Layer DWP.0". At that roadmap's open head the new section stands after `### 0.19` and before `## Layer DWP.1`, with clauses (v)–(vii). |
| Pass b, N02: 3.6 names a declaration its route does not use | repaired | Line 276 no longer names `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`; it stays in the contracts (lines 572 and 591), where it is described as a special case at the pin. |

No repair introduced an error: the changed sentences were recomputed (the table of the adversarial pass, rows marked "repair").

## N01 — "Cited where the filed text has them" speaks of a text the reader of the roadmap does not have

In `## Scope and ownership`, the last paragraph (line 552) says that two groups of statements are "already in the library, and cited where the filed text has them". The filed text is the board's, not part of the roadmap. "Already in the library, and cited rather than restated" says the same.

## N02 — The manifest's locator for Milne names Proposition 8.7, which the README does not cite

`sources.toml`, entry MilneANT: "Proposition 8.7 and Theorem 8.8 (p. 138)". The README and its References cite Theorem 8.8 only (lines 267 and 632). Drop the proposition from the manifest, or cite it at 3.5(e), where the norm formula ∏_(w|v) ‖α‖_w = ‖Nm α‖_v it states (MilneANT line 6001, printed p. 138) is what the grouping uses.

## N03 — In the second Check of 2.3, "w(2 + i) is conjugate to v(2 − i)" where the two are equal

Line 182: with w = v∘c for complex conjugation c, w(2 + i) = v(2 − i), so "since w(2 + i) = v(2 − i)" is what gives |w(2 + i)| = 1. The value in the Check is right.

## Verified sound

Counts: 26 declarations of `Suggested.lean` read (18 definitions, structures and inductive types, 8 theorems); 12 numbered sections of the README with their clauses, the nine statements of the class and the added unit read; 13 source locators verified (8 MilneANT, 5 OAI26TSF) and one file of OAI26lib read; 47 Checks tested (44 in the README, 3 in the unit); 21 supplier citations checked; 106 backticked library names resolved at the pins.

**Declarations of `Suggested.lean` against the README.**

| Declaration | Context | README | What was compared |
| --- | --- | --- | --- |
| `Place`, `Place.abs` | `(K : Type u) [Field K]` | 3.5(a) | two constructors; `‖σ x‖` in ℂ and in `ℂ_[p]`; every field, as the README says |
| `psum` | `[NumberField K]` | 3.5(b) | `finsum` divided by `finrank ℚ K`; 0 on infinite supports |
| `rootDiscrLog`, `adelicCost` | `[NumberField K]` | Conventions, 3.8(a) | log\|disc\|/n; 100(1 + log n)² + R_K: ℚ gives 100, ℚ(i) gives 286.674738 + 0.693147 = 287.367885 |
| `IsDivisor` | `[NumberField K]` | 3.7(a) | finite support; equal values when `v.abs = w.abs`; realised at every `fin p w` |
| `psum_log_abs_eq_zero` | universe `u` | 3.6(b) | every x, x = 0 included (log 0 = 0) |
| `exists_ne_zero_abs_sub_le` | universe `u` | 3.8(f) | threshold log n + R_K + log 2; centres of finite support, equal at equal absolute values |
| `Unram`, `diffLog`, `IsFrobeniusAt`, `frobeniusAt` | as in the supplier | Conventions | bodies equal to those in the Lean file of PressureLawsAndTaggedPacketsPartIII at its open head |
| `IsInertialAt` | as in the supplier | Conventions | body equal to that in the Lean file of RestrictionSpacesOfStationsPartIII at its open head |
| `PlaceAPI` (9 fields) | `K : Type`; `[IsGalois ℚ K]` on fields 2–8 | 3.8(b) | each field against its statement, and against the nine fields of the class in OAI26lib RC/Place/API.lean (same hypotheses; the set of primes is a `Finset ℕ` of primes here) |
| `placeAPI`, `exists_num_den` | —; universe `u` | 3.8(g), (h) | a, b in `𝓞 K`, b ≠ 0, a = b·x, both bounds at every `σ : K →+* ℂ`, exponent `absLogHeight₁ x + adelicCost K` |
| `World`, `World.abs` | — | 4.10 | same shape as `ComplexPlace`, `ComplexPlace.absVal` of EllipticCurveEnvironments at its open head |
| `World.act`, `World.place` | — | 4.11(a) | `g.trans h` is h∘g, so \|z\|_(w·g) = \|g z\|_w; restriction through `algebraMap F ℂ` |
| `World.IsFieldFinite` | — | 4.11(b) | a number field F ⊆ ℂ; cofinitely many p with f = 0 at every world over p |
| `IsAdelicSum`, `exists_isAdelicSum` | `F : IntermediateField ℚ ℂ`, `[NumberField F]` | 4.12(a)–(b) | finite support asked of f |
| `IsAdelicSum.mono`, `.map_comp_act`, `.map_log_abs_eq_zero` | field-finite hypotheses carried in each signature | 4.12(b)–(c) | as stated; x algebraic over ℚ |

No declaration lost a hypothesis its statement needs: every binder stands in the declaration's own signature, and the file has no `variable` line. No `set_option`, no `lemma`, no sorry'd data, no placeholder; three Mathlib imports. No declaration of another roadmap's Lean file, on main or at an open head, carries one of these names in this namespace or defines `Place`, `psum`, `PlaceAPI`, `adelicCost`, `IsDivisor` or `IsAdelicSum`.

**Headline theorems and padding.** From the Summary: the norm as the product over the embeddings (Mathlib `Algebra.norm_eq_prod_embeddings`, for a separable extension and an algebraically closed target; named in the module docstring as not restated), the product formula over places, approximation at the sharp cost, the class of place data and that it holds, numerator and denominator, the adelic sum with monotonicity, invariance and the product formula at worlds. Each statable one is stated. None follows from one library lemma or by unfolding a definition; 3.8(d), the case b = 0 of approximation, is rightly left to the README.

**The adversarial pass** (values computed by hand).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract for GlobalFields §0.5 (repair) | ℚ(i), complex w, x = 1 + i; ℚ(i) at 2; ℚ(i) at 5, x = 2 + i | 2^(1/2·2) = 2 = ‖1 + i‖_w; (2^(−1/2))² = 1/2; 1/5 and 1 with n_w = 1 | holds | none |
| GlobalFields §0.5 (unit), all four clauses | ℝ → ℂ_p and ℚ_p → ℂ as ι; Ω with \|·\|^(1/2) on ℂ; L = K; 𝔽_2(s)/𝔽_2(t) at P of degree d | no continuous ι exists (ℝ connected, ℂ_p totally disconnected; no archimedean absolute value on ℚ_p equivalent to the p-adic one), so the clauses are vacuous there; c = 2 for K_v = ℝ and then ‖x‖_w = (\|x\|^(1/2))^(2·2) = \|x\|² at a complex w; one embedding, n_w = 1; P(s²) = P(s)², e = 2, f = 1, one embedding against n_w = 2, \|τ(P(s))\|² = 2^(−d) = ‖P(s)‖_w | holds; separability needed for the count only | none |
| Normalisation witness | ℚ(i), x = 1 + i | \|σx\| = 2^(1/2) twice, ‖wx‖ = 2^(−1/2) twice: psum = 0, ht = (log 2)/2; unweighted places give (log 2)/4 | holds | none |
| 1.1(a)–(d) | K = ℝ; K = ℚ, z = π and √2; trdeg(ℂ/K) = 1 | conj the only nontrivial element, fixed field ℝ; orbit ⊇ {π + n}; {±√2}; both degrees 1 − 1 = 0 in (b). The Tau Ceti theorem asks equal transcendence degrees over the ring L acting through i and through j, which the route supplies | holds | none |
| 1.2(c), (d) | ℚ(i); ℚ(2^(1/3)); H = AutC; H between Aut(ℂ/K) and AutC, K not Galois | index 2; index 3, hull of degree 6; ℂ^H = ℚ; through N = hull K, H is the preimage of a subgroup of Gal(N/ℚ), so Aut(ℂ/ℂ^H) = H. The Tau Ceti index theorem asks only V ≤ U and V closed, so finiteness of the index is not presupposed | holds | none |
| 1.2(g)–(i) | X = ℂ, F = ℚ, x = 2^(1/3); F = ℂ; h fixing g(K) | [ℚ(x) : ℚ] = 3 = #orb·1; trivial group, both sides of the stabiliser identity trivial; g⁻¹hg fixes K and lies in Aut(ℂ/F) | holds | none |
| 2.3(c), (e) | ℚ(i) at 5 and 3 | \|v(2 + i)\| = 1/5 against \|w(2 + i)\| = \|v(2 − i)\| = 1; at 3 equal absolute values | hypothesis needed, as stated | N03 on wording |
| 2.4(a) | ℚ; ℚ(i) at 2, 3, 5; ℚ(√2) at 2; v = w | d = 0; sup\|2b\| = 1/2, contact log 2 = d·log 2 with d = 2/2; \|2v(i)\| = 1, contact 0; \|2√2\| = 2^(−3/2), contact (3/2)·log 2, d = 3/2; −log 0 = 0 | holds; contact ≥ 0 | none |
| 2.4(b) | p = 2: ζ₃, i; m = 0 | unramified, ramified; excluded since 2 divides 0 | holds | none |
| 3.5(b)–(e) | constant 1 and the indicator of the archimedean places; ℚ, 3/2; ℚ(i), f = log\|2\|_v | 0 against 1; log(3/2) + log 2 = log 3 = log max(3, 2); 2·log 2 − 2·log 2 on both sides, embeddings 2 + 2 | holds; finite support needed for monotonicity | none |
| 3.6(a)–(c) | x = 0; ℚ(i), 1 + i; ℚ(i), x = 2 at (1 + i) | N(0) = 0, all logs 0; log 2 − log 2 = 0; 2·(−log 2) = log(1/4) = log N(𝔭)^(−2); for x = 0 in (c) both sides are 0 | holds | none |
| 3.7(b)–(e) | x = 0 with n = 0; s empty; bill(1/2) over ℚ; x/0 | prin 1 = 0 = 0·prin 0; arch(log 0) = 0 covers 0; (log 2, −log 2) + (0, log 2) = bill 2; ht 0 = 0 | holds | none |
| 3.7(f) | prin 2 over ℚ; arch 1 over ℚ and ℚ(i) | (2ℤ, −log 2), deg^ = 0; (ℤ, −1) and (O_K, −2), deg^ = −1 and −2 = −2·deg(arch 1); the metric of O(−D) is e^(λ_v/mult(v))·\|x\|_v = e^(−a(v))·\|x\|_v by the definition of O(D) in ArakelovGeometryAndAbelianHeights §1.7 | holds | none |
| 3.8(d) | any K; ℚ | (r₂·log(2/π) + (1/2)·log\|d\|)/n ≤ R_K/2 ≤ adelicCost K; the threshold and the units agree with ArithmeticTensorPrices §2.3 (base 2, weights n_v, unnormalised \|·\|_v) | holds | none |
| 3.8(f) | ℚ with a(∞) = r, a(p) = −k_p·log p, N = Πp^(k_p); ℚ(i), a = arch r; the case x₁ = 0 | r − log N ≥ log 2 gives an interval of length 2e^r ≥ 4N, which holds a nonzero point of a class modulo N; threshold 2·log 2 + log 2, e^r ≥ 8 against the covering radius 2^(−1/2) of ℤ[i]; \|y − b\| ≤ e^a/2 + e^a/2 at archimedean places, max at finite ones. The threshold log n + R_K of ArithmeticTensorPrices §2.5 is the one its transference route gives: dual vectors of length ≥ r^(3/2), covering radius ≤ 1 | holds | none |
| 3.8(g)1 | L = 0, log 2, large | 100(1 + L)² − L − log 2 ≥ 100 + 199L − 0.7 > 0 | holds | none |
| Statements 2–6 | ℚ(i) at 2, 3, 5; K Galois with p ramified | conjugation inertial at 2 and 2 ∣ 4; \|v(1 + i)\| = 2^(−1/2) ∈ (1/2, 1); at 5 Frob = 1 and \|v(c(2 + i))\| = 1 ≠ 1/5; at a ramified prime the decomposition group still maps onto the residue Galois group, so a Frobenius at v exists and statement 4 needs no Unram | hold | none |
| Statements 7, 8, (i) | ℚ(i) at 2; ℚ(ζ₈) at 2; ℚ(√5), s = {5}; K = ℚ, s empty; n = 12, n = 1 | log 2 ≤ 1.5·log 2 ≤ 2·log 2; 2·log 2 ≤ 3·log 2; (log 5)/2 ≤ log 10; 0 ≤ 0; log 12 = log 12, 0 ≤ 0. The Tau Ceti bound asks only that e is nonzero in L | hold | none |
| Statement 9 | ℚ(i), p = 5; p = 3 | 3 − i = (2 + i)(1 − i); −1 not a square modulo 3 | holds | none |
| 3.8(e), (h) | x = 0; ℚ, 3/2; K in a higher universe in (e) | a = 0, b small; 3, 2 ≤ 3·e^100; the route of (e) uses (d), which does not use the class | holds | none |
| 3.9(b), (c) | ℚ(i) at 3; n = p, w = v | one centre, different residue maps; red(z)^p = red(z) exactly on ℤ/p; in the route the two approximation conditions are one, v and w having equal absolute values | holds | none |
| 4.10, 4.11 | s empty; world over 2 and 3; (w·g)·h | 0 ≤ r; 1/2 ≤ 1, 1/12 ≤ 1/3 ≤ 12; w∘g∘h on both sides | holds | none |
| 4.12(a)–(c) | f∘place_F = f′∘place_F′; constant 1; indicator of the finite worlds; x = 0, 2; g(F) ≠ F in the invariance | both pull back to Place(F ⊔ F′) with equal psum; not field-finite; outside the span of the functions f∘place_F with f of finite support, so its value is free; 0 and log 2 − log 2; [g(F) : ℚ] = [F : ℚ] and the places correspond | holds | none |
| 4.12 Needs (repair) | x = √2, 2^(1/3) | ℚ(x) is a number field by 1.2(a) | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BelyiMaps §10.5 | yes, main | yes | statement 1 |
| 1.2 | BelyiMaps §10.5 | yes, main | yes | statements 2 and 3 |
| 1.2 | DeligneWeightsAndPurity §0.5 | yes, main | yes | (ii) with E = ℂ_p and the embedding inverse to w; (iv) compared in 1.1(b) |
| 2.3 | PadicPeriodRings §1.1 | yes, main | yes | every automorphism of the algebraic closure extends uniquely and isometrically to the completion; no finiteness hypothesis |
| 2.4 | PadicPeriodRings §§0.5 and 1.1 | yes, main | yes | §0.5: for an algebraic closure the residue-trivial automorphisms are the inertia group Gal(K̄/K^un) |
| 2.4 | SmallRamificationAndAbelianVarietyBaseCases §1.1 | yes, main | yes | the normalised different, with the values 1 for ℚ₂(i) and 3/2 for ℚ₂(√2) among its Checks |
| 3.5 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | Arch K ("embeddings, not places"), finite places (p, ι_v), R_K |
| 3.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main (under ShortGRH) | yes | clause (e) |
| 3.5 | GlobalFields Layer 0 (the added §0.5) | the unit of the package | yes | count and norm formula |
| 3.6 | GlobalFields Layer 0 (the added §0.5) | the unit | yes | used in (c) |
| 3.7 | ArakelovGeometryAndAbelianHeights §1.7 | yes, main | yes | (f) = Σ ord_𝔭(f)[𝔭] − Σ mult(v)·log\|f\|_v [v]; O(D) = (𝔞_D^(−1), e^(−λ_v/mult(v))\|x\|_v) |
| 3.8 | ArithmeticTensorPrices §§2.3 and 2.5 | yes, main | yes | closed bounds; value-group hypothesis at finite places; balls O_(K_v) at almost all v; centres in K_v; thresholds as quoted |
| 3.8 | GlobalFields Layer 0 (the added §0.5) | the unit | yes | the weights n_v |
| 3.8 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | — |
| 3.8 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (a) existence, uniqueness under Unram, Unram ⟺ e_p = 1; (b) first clause |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, open head | yes | (a)(iii); (b) for every finite s containing the primes dividing disc K |
| 3.9 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main (under ShortGRH) | yes | — |
| 3.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (c), radii at every w inducing the absolute value of v |
| 4.10 | EllipticCurveEnvironments §4.11 | yes, open head | yes | clause (a) |
| GlobalFields §0.5 (unit) | GlobalFields §§0.2–0.4 | yes, main | yes | density (§0.2), the exponent of `normAbs_eq_rpow` (§0.3), the norm formula and the one topology of a finite extension of K_v (§0.4) |
| 3.8, Remark (comparison) | ExplicitNumberFields §0.7; EllipticCurveEnvironments §4.13(a) | yes | yes | §0.7 at the base ℚ reads log ρ_E ≤ (1 − 1/[E : ℚ])·Σ log p + log[E : ℚ], as the Remark quotes; §4.13(a) identifies the automorphisms inertial at e with the inertia group for Galois number fields |

**The supplier addition.** GlobalFields on main ends Layer 0 with `### 0.4`; the unit is `### 0.5`, in the form of §0.4 (a "Prove:" list, a route, Checks, a needs line), and the supplier's only bare "§0.5" stands in a sentence and under a heading about AlgebraicCurves. It is general (any finite extension of any field, any locally compact place, separability asked for the count only). Each clause follows from §§0.2–0.4 as its route says: the uniqueness of the extended absolute value comes from the one vector-space topology of §0.4 and the agreement on K_v. The unit has no source line, no record line and no gap. GlobalFields' Lean file states nothing for §0.4, so the unit needs no declaration. Nothing on main, at an open head or at the pins counts the embeddings above a place: Tau Ceti has `RingHom.norm_pow_localDegree` and existence only.

**Library.** All 106 backticked library names are declared at the pins. Opened and compared with their uses: `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (countable ring, two injective maps, equal uncountable cardinalities), `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` and `TauCeti.IsAlgClosed.fixedField_top_eq_bot` (perfect base), `Transcendental.exists_algEquiv_apply_eq_add_one`, `IntermediateField.fixingSubgroup_fixedField_of_fixingSubgroup_le`, `IntermediateField.relfinrank_fixedField_eq_relIndex`, `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, `TauCeti.maximalUnramifiedExtension_eq_adjoin`, `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`, `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.place_eq_relativeAbsValue_padicPrime`, `RingHom.norm_pow_localDegree`, the six laws of `NumberField.absLogHeight₁` in Tau Ceti, and Mathlib's `Algebra.norm_eq_prod_embeddings`, `AlgHom.card`, `NumberField.logHeight₁_eq`, `NumberField.prod_abs_eq_one`, `Rat.logHeight₁_eq_log_max`. No target of the README is proved at the pins beyond the two groups it already cites.

**Ownership and the roadmaps named.** The seven roadmaps named as consumers and LocalDifferentsThroughEmbeddingsPartII, to which the laws of local differents are left, are filed on the board (each has its folder under `packages/`); the three end goals are on main or open. The four cited roadmaps that are not on main are earlier in the merge order.

**Dependency check.**

```
depcheck: 173 roadmaps, 1009 edges, 0 problem(s)
```

**Section check** (pull-request numbers written out).

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea); EllipticCurveEnvironments (pull request 9292 at 597216f)
sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** MilneANT: Proposition 2.19, Theorems 3.35, 7.13, 7.38, Proposition 8.2, Lemma 8.6, Theorem 8.8 and "The Frobenius element" stand at MilneANT lines 1409, 2667, 4908, 5424, 5929, 5988, 6011 and 6143, on printed pages 31, 60, 111, 123, 136, 137, 138 and 141 (the running heads; page position minus 2), and state what they are cited for. OAI26TSF: Definitions 2.3 (line 853, p. 18), 2.7 (line 971, p. 20), 2.8 with display (2.2) (lines 1016 and 1021, p. 21) and 2.17 (line 1800, p. 37). OAI26lib RC/Place/API.lean: adelicCost, the nine fields of the class, the four lemmas of (c), Divisor.small (which applies the field approx with centres 0) and exists_num_den are as 3.8(a)–(e) and their statuses say.

**Policy.** The pull request changes only the package folder (README, Lean file, manifest, metadata, the record and the unit of the addition, two reports). No pull-request number, machine path or extraction line number in the README, the docstrings or the unit; every section has a locator and a needs line; `theorem` throughout.

Filed text: 13 sections, the preamble paragraphs and the addition (A1) compared (board issue 42586); departures: none. Carried as the package's report records and as both passes of round 1 found: the items the filed §§1–2 take from GlobalAndLocalRegisters stand as the pinned declarations that state them; the filed citation of RestrictionSpacesOfStationsPartIII §2(c) follows that text to its §0.14; the filed citation of RestrictionToSynchronizedIntervalsPartII §8 is not carried, that roadmap being filed on the board only and citing this one, and the two statements it was cited for are proved in 3.8(g). The statuses are as filed ((d) unconditional, (e) given the class); (A1) is the unit, with the filed hypotheses and the filed case c = 2 for a base with completion ℂ.

## Not verifiable

- The 26 files of OAI26lib other than RC/Place/API.lean are not among the texts available to this pass, so the declaration names in the Locators paragraphs of 1.1–3.7, 3.9 and 4.10–4.12, and the filed statuses resting on them, were not opened here. Pass b of round 1 reports having located them.
- That `Suggested.lean` elaborates: no Lean was run in this pass; the elaborated signatures supplied with the review were read and agree with the file.
- The proof inside ArithmeticTensorPrices §2.5 was read as a statement with its route; its constant r was recomputed over ℚ and ℚ(i) only.
- What LocalDifferentsThroughEmbeddingsPartII will state (the sum of contacts, statement 7 from its extension bound) was read in its filed text on the board, which is not yet a roadmap text.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` keeps names and statement shapes of openai/math, lean/OAI/NumberTheory/RankCircuits/Place/API.lean (`PlaceAPI` and eight of its field names, `adelicCost`, `exists_num_den`, `placeAPI`); `sources.toml` records Apache-2.0, which I did not read.
- **Licence.** `sources.toml` records MilneANT (the author's own page) with the class "open-repository", and the two OpenAI texts (a company's repository) with "author-page".
- **Not tested.** OAI26lib has the largest share of the locators; one of its 27 cited files was readable here, so wording and arrangement were compared against that file and the README's own file lists.
- **Scope.** The Summary's three end goals (finite Tate–Shafarevich groups, zeros of elliptic L-functions on the central line, rank equal to order of vanishing) are stated "from named inputs" and rest on the unrefereed, machine-written collection alone (README lines 3 and 52).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d42cfa4cc1ae72a683388765077e4552950f7441", "job": "RT-LocalDifferentsThroughEmbeddings~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
