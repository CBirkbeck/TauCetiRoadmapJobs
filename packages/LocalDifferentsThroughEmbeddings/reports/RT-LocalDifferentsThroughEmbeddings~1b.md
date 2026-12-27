<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47545#issuecomment-8114042110 -->
Red team round 1 pass b (claude) of 2e52dd2

Verdict: needs_changes

**Source independence:** 17 passages compared with 3 sources, none shared; largest share OAI26lib, 294 of 306 locators; contents compared with OAI26lib: it is a tree of Lean files with no table of contents; Layers 1 and 4 each draw on several of its folders, Layer 2 on one, and in Layer 3 the sections 3.5–3.9 correspond to its files Place/Height/Basic, Product, Divisor, API, Residue in the order the needs lines force (3.6 needs 3.5, 3.7 needs 3.5–3.6, 3.8 needs 3.5–3.7): independent.

**Research link:** Layers 3 and 4 fix the places, heights, divisors and adelic sums in which the formal proofs of the OpenAI Math Release (OpenAI, 2026) state finiteness of Tate–Shafarevich groups, the zeros of elliptic L-functions and rank equal to order of vanishing; rests on the README Summary and on OAI26lib and OAI26TSF §2.2, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance for the class of place data, pads and the adelic sum, carried by OAI26lib (openai/math, unrefereed). Field: algebraic number theory. Personal mathematics: no cited author matches the pull request's author. Classical facts: Milne's course notes, v3.08, 2020 (author's page).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The contract for GlobalFields §0.5 says that the exponent c is 2 at a complex place when the base is ℚ; there c is 1, and with c = 2 the norm formula gives |τ(x)|⁴ in place of |τ(x)|².

   An implementer who reads the contract to apply the norm formula of the addition in 3.5(c), 3.5(e) and 3.6(c) gets the wrong normalised absolute value at every complex place. The sentence is in `## Exact supplier contracts`, under "From TauCetiRoadmap.GlobalFields", second bullet (line 591): "at the base ℚ with Ω = ℂ (c = 1 at a real place, c = 2 at a complex one)". In the addition, c is defined by the place v of the base field: ‖y‖_v = |ι(y)|^c on K_v. At the base ℚ the only archimedean v is the real place, ℚ_v = ℝ, and c = 1 whatever the place w of the number field above it; a complex w enters through n_w = 2, not through c. Computed on ℚ(i), x = 1 + i, w the complex place: the formula ‖x‖_w = |τ(x)|^(c·n_w) gives |1 + i|^(1·2) = 2 with c = 1, which is the value ‖1 + i‖ = 2 of GlobalFields §0.3 (its first Check), and |1 + i|^(2·2) = 4 with c = 2. The addition's own first Check says the same ("ℚ_v = ℝ at the real place and c = 1 … n_w = 2, and ‖x‖_w = |x|² = |τ(x)|²"), so the contract contradicts the unit it describes. The case c = 2 of the addition is a base field whose completion is ℂ, which does not occur at the base ℚ.

   Smallest repair: replace the parenthesis by "(c = 1; n_w = 1 at a real place of K and n_w = 2 at a complex one)". On ℚ(i) and 1 + i this gives 2 = 2.

**Summary.** One finding (P2): a sentence of the supplier contracts gives the wrong exponent for the norm formula at a complex place. Three small corrections and two format notes, none blocking. Every statement of the README and of `Suggested.lean`, the supplier addition, every supplier citation, every library name and every source locator was checked; nothing else was found false.

## C01 — The reference entry for the manuscript says it is cited in the comparison after Layer 4 only, but the Conventions cite it too.

The last row of the table "Words with other meanings" (line 50) cites OAI26TSF Definition 2.17 (p. 37) for the other notion of contact; the locator is right (OAI26TSF line 1790, on the page whose running head is 37). The Statuses bullet (line 52, "serves only the comparison after Layer 4") and the reference entry (line 630, "in the comparison after Layer 4 only", which lists Definitions 2.3 and 2.7 and display (2.2) but not 2.17) describe an earlier state of the text. Add Definition 2.17 (p. 37) to the entry and say "the comparison after Layer 4 and the Conventions" in both places.

## C02 — "The items that GlobalAndLocalRegisters adds there" points at DeligneWeightsAndPurity §0.5, but that roadmap adds them as a section of their own.

In `## Scope and ownership`, first bullet of "It leaves to named roadmaps" (line 541), "there" reads as §0.5. At the open head of GlobalAndLocalRegisters the three statements (the cardinality of ℂ_p, isomorphisms extending two embeddings, fixed fields of automorphism groups) are a new section at the end of Layer DWP.0 of DeligneWeightsAndPurity, with clauses labelled (v)–(vii) after the clauses (i)–(iv) of §0.5 (its README, "From TauCetiRoadmap.DeligneWeightsAndPurity", and the section it adds to that roadmap's README). A reader who opens §0.5 finds clauses (i)–(iv) only. Would "which is also the form of the clauses (v)–(vii) that GlobalAndLocalRegisters adds to that roadmap, in a section after §0.5" do? No route here depends on it: the routes use the Tau Ceti declarations.

## C03 — 4.12's needs line does not list 1.2, which its route uses.

Route (c) of 4.12 (line 489) takes "a number field K = ℚ(x) (1.2(a))", and the `*Needs:*` line (line 491) and the Dependencies paragraph of Layer 4 (line 509) give 3.5, 3.6 and 4.11 only. The order is unaffected (4.11 needs 1.2). Add 1.2 to both.

## N01 — The needs lines of 3.5, 3.6 and 3.8 cite the added unit as "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)", while the Dependencies paragraph of Layer 3, the status lines and the contracts cite it as GlobalFields §0.5. One form, the section id, would let a reader match them (lines 248, 276, 374 against 252, 280, 425, 544, 591).

## N02 — In 3.6 the needs line names Tau Ceti `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`, which the route of 3.6 does not use (it is named in the contract for GlobalFields §0.5 as a special case at the pin); a reader cannot tell from 3.6 where it enters.

## Verified sound

Counts: 26 declarations of `Suggested.lean` read (all lines), 12 numbered sections of the README and the added unit read (all lines), 47 Checks recomputed (44 in the README, 3 in the addition), 306 source locators verified (294 declaration names of OAI26lib in 29 cached files, 8 of MilneANT, 4 of OAI26TSF), 20 supplier citations checked against main or the open heads, 106 backticked library names found at the pins with their namespaces.

**The adversarial pass** (values computed by hand; no Lean was run).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(e) | K = ℝ, K = ℚ, K = ℂ, K with trdeg(ℂ/K) = 1 | conj is the only nontrivial element of Aut(ℂ/ℝ), fixed field ℝ; for K = ℂ no transcendental exists and (b), (c) are vacuous; trdeg 1: both sides of (b) are 0 = 1 − 1 | holds | none |
| 1.2(c), (d), (h) | ℚ(i); ℚ(2^(1/3)); H = AutC; X = ℂ, F = ℚ, x = 2^(1/3) | indices 2 and 3; hull of degree 6; ℂ^AutC = ℚ; [ℚ(x) : ℚ] = 3 = #orb_ℚ(x)·1 | holds | none |
| 1.2(g) "g∗x is defined over g(K)" | h fixing g(K) | g⁻¹hg fixes K and lies in Aut(ℂ/F), so h∗(g∗x) = g∗x | holds | none |
| 1.2(i) | F a number field; empty ι | every g fixing alg lies over F ⊆ alg; for ι empty X has at most one point | holds | none |
| 2.3(c) | ℚ(i) at 5 and at 3 | at 5: |v(2 + i)| = 1/5, |w(2 + i)| = 1, hypothesis fails and no f exists; at 3: |v| = |w| | holds | none |
| 2.4(a) contact, localDiff | ℚ; ℚ(i) at 2, 3, 5; ℚ(√2) at 2 | 0; sup |2b| = 1/2, contact log 2, d = 2/2 = 1; contact 0 at 3 and 5 (|2v(i)| = 1); |2√2| = 2^(−3/2), contact (3/2)·log 2 = d·log 2 with d = 3/2 | holds | none |
| 2.4(b) ur e | p = 2: ζ₃, i; m = 0 | ℚ₂(ζ₃) unramified, ℚ₂(i) ramified; m = 0 excluded since p divides 0 | holds | none |
| 3.5(b) psum | constant 1; indicator of the archimedean places | psum 1 = 0 (infinite support); psum = n_K/n_K = 1 | monotone only on finite supports, as stated | none |
| 3.5(c) ht | ℚ, 3/2; ℚ(i), 1 + i | log(3/2) + log 2 = log 3 = log max(3, 2); 2·(log 2)/2/2 = (log 2)/2, the absolute height of 1 + i | holds | none |
| 3.5(e) weights | ℚ(i) at ∞, 2, 3, 5, f = log|2|_v | 2·log 2 + 2·(−log 2) = 0 on both sides; embeddings 2, 2, 2, 1 + 1 | holds | none |
| 3.6(a), (b) | x = 0; ℚ(i), 1 + i; ℚ, 2 | N(0) = 0, both logarithmic sides 0; log 2 − log 2 + 0 = 0; log 2 − log 2 = 0 | holds | none |
| 3.6(c) | ℚ(i), x = 2, 𝔭 = (1 + i) | 2·(−log 2) = log(1/4) = log N(𝔭)^(−2) | holds | none |
| 3.7(b)–(e) | x = 0 with n = 0; s empty; bill(1/2) over ℚ; n = 0 in ht(n) | prin(0⁰) = prin 1 = 0 = 0·prin 0; arch(log 0) = 0 covers the empty sum 0; (log 2, −log 2) + (0, log 2) = bill 2; ht 0 = 0 = log 0 | holds | none |
| 3.7(f) | prin 2 over ℚ; arch 1 over ℚ and ℚ(i) | (2ℤ, −log 2), deg^ = 0; (ℤ, −1) and (O_K, −2), deg^ = −1 and −2 = −[K : ℚ]·1; metric of O(−D) is e^(λ/mult)·|x| = e^(−a)·|x| by ArakelovGeometryAndAbelianHeights §1.7 | holds | none |
| 3.8(d) threshold | any K | (r₂·log(2/π) + (1/2)·log|disc K|)/n ≤ R_K/2 ≤ adelicCost K since log(2/π) < 0 | holds | none |
| 3.8(f) | ℚ: a(∞) = r, a(p) = −k_p·log p, N = Πp^(k_p), deg a = r − log N ≥ log 2; ℚ(i), a = arch r | interval of length 2e^r ≥ 4N meets a class modulo N in at least 4 points, one nonzero; discs of radius e^r ≥ 8 about ℤ[i] cover ℂ; in the case x₁ = 0 of the route, |y − b| ≤ e^a/2 + e^a/2 | holds | none |
| 3.8(g)1 | L = 0, L = log 2 | 100 ≥ log 2; 286.67 ≥ 1.39 | holds | none |
| 3.8(b)3 | ℚ(i) at 2 and 5 | 2^(−1/2) ∈ (1/2, 1) at the ramified prime; 1/5 or 1 at 5 | Unram needed, as stated | none |
| 3.8(b)6 | ℚ(i) at 5, conj | Frob_v = 1; |v(2 − i)| = 1 ≠ 1/5 | holds for Frob_v only | none |
| 3.8(b)7 | ℚ(i) at 2; ℚ(ζ₈) at 2; a non-Galois field with e = p, n = p + 1 | log 2 ≤ 1.5·log 2 ≤ 2·log 2; 2·log 2 ≤ 3·log 2; without Galois v_p(e) need not be ≤ v_p(n) | Galois needed, as stated | none |
| 3.8(b)8, (i) | ℚ(ζ₈), s = {2}; ℚ(√5), s = {5}; n = 12, n = 1 | 2·log 2 ≤ 3·log 2; (log 5)/2 ≤ log 10; log 12 = log 12; 0 ≤ 0 | holds | none |
| 3.8(b)9 | ℚ(i), p = 5, ρ(i) = 3; p = 3 | (i − 3)/(2 + i) = −1 + i ∈ ℤ[i]; −1 is not a square modulo 3 | holds | none |
| 3.8(e), (h) | x = 0; ℚ, 3/2 | arch r − bill 0 = arch r, a = 0, b ≠ 0 small; a = 3, b = 2 ≤ 3·e^100 | holds | none |
| 3.9(c) | n = p, w = v | red(z)^p = red(z) on the residue field exactly when it is ℤ/p | holds | none |
| 4.10(b) | s empty; world over 2, x = y = 1 | 0 ≤ loss(0)·r; 1/2 ≤ 1 | holds | none |
| 4.11(a) act | (w·g)·h against w·(gh) | `g.trans h` is h∘g; w∘g∘h on both sides | right action, as stated | none |
| 4.12(a), (b) | f∘place_K = f′∘place_K′ | both are (f∘res)∘place_(K⊔K′); psum(f∘res) = psum f | well defined | none |
| 4.12(c) | x = 0; x = 2; wbase over ℚ | zero function; log 2 − log 2 = 0; (x + Σf(p))/1 | holds | none |
| GlobalFields §0.5 (addition) | ℚ(i)/ℚ at 2, 3, 5, ∞; L = K; 𝔽₂(s)/𝔽₂(t); base ℚ(i) with its complex place | ‖1 + i‖_w = 1/2 = (2^(−1/2))^(1·2); counts 2, 2, 1 + 1, 2; one embedding; one embedding against n_w = 2 with |τ(P(s))|² = 2^(−d); c = 2, n_w = 1 | holds; separability needed for the count, as stated | none |
| Contract for §0.5 | ℚ(i), complex place, 1 + i | 2 with c = 1, 4 with c = 2 | false | R01 |

**Lean against the README.** Each of the 26 elaborated types was compared with its README statement: binders, the Galois and number-field instances, the lowest universe in the nine fields of `PlaceAPI` and universe `u` elsewhere, `Function.support` for "all but finitely many", `v.abs = w.abs` for "equal absolute values", `(ρ x).val` for "read as an integer in [0, p)". They agree. No `def` lost a hypothesis its type needs. `IsInertialAt`, `IsFrobeniusAt`, `frobeniusAt`, `Unram`, `diffLog` have the bodies of the same-named definitions in the `Suggested.lean` of RestrictionSpacesOfStationsPartIII and PressureLawsAndTaggedPacketsPartIII at their open heads, and `World`, `World.abs` those of `ComplexPlace`, `ComplexPlace.absVal` of EllipticCurveEnvironments; the namespaces differ, so no fully qualified name is declared twice.

**Headline theorems and padding.** Headlines from the Summary: the norm as a product over embeddings (Mathlib `Algebra.norm_eq_prod_embeddings`, cited and not restated), the product formula over places (`psum_log_abs_eq_zero`), approximation at the sharp cost (`exists_ne_zero_abs_sub_le`), the class of place data (`placeAPI`), numerator and denominator (`exists_num_den`), the adelic sum (`exists_isAdelicSum`, `IsAdelicSum.mono`, `IsAdelicSum.map_comp_act`, `IsAdelicSum.map_log_abs_eq_zero`). All statable ones are stated. None follows in one tactic from a library lemma or from a definition; the small element of 3.8(d), which is the case b = 0 of approximation, is rightly left to the README.

**Ownership.** The class of place data, adelicCost, psum, the adelic sum, pads and local differents through a pad are stated by no roadmap on main and by none of the 171 open heads; RestrictionSpacesOfStationsPartIII names this roadmap as the owner of the class. The count of embeddings above a place is stated nowhere on main, in GlobalFields or at the pins (Tau Ceti has the norm formula `RingHom.norm_pow_localDegree` and existence, not the count).

**The supplier addition.** GlobalFields on main ends Layer 0 at §0.4; the unit takes §0.5 in the form of §0.4 (heading level, "Prove:" bullets, route, Checks, needs line). The supplier's only bare "§0.5" stands under its heading "From AlgebraicCurves". The statement is general (any finite extension, any locally compact place), its route rests on §§0.2–0.4 as its needs line says, and it carries no record line and no gap.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BelyiMaps §10.5 | main | yes | statement 1; Tau Ceti declarations named there exist |
| 1.2 | BelyiMaps §10.5 | main | yes | statements 2 and 3, with their hypotheses |
| 1.2 | DeligneWeightsAndPurity §0.5 | main | yes | clause (ii) at E = ℂ_p; clause (iv) compared in 1.1 |
| 2.3 | PadicPeriodRings §1.1 | main | yes | isometric unique extension, no finiteness hypothesis |
| 2.4 | PadicPeriodRings §§0.5 and 1.1 | main | yes | inertia as residue-trivial automorphisms |
| 2.4 | SmallRamificationAndAbelianVarietyBaseCases §1.1 | main | yes | values 1 and 3/2 are its Checks |
| 3.5 | PressureLawsAndTaggedPackets (Conventions) | open head | yes | Arch K, finite places, n_K, R_K |
| 3.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main (under ShortGRH) | yes | clause (e) |
| 3.5 | GlobalFields Layer 0 (the added §0.5) | the addition | yes | count and norm formula; see R01 for the contract's wording |
| 3.6 | GlobalFields Layer 0 (the added §0.5) | the addition | yes | |
| 3.7 | ArakelovGeometryAndAbelianHeights §1.7 | main | yes | deg^, (f), O(D) with the signs used |
| 3.8 | ArithmeticTensorPrices §§2.3 and 2.5 | main | yes | thresholds log₂((2/π)^(r₂)·|d_K|^(1/2))/[K : ℚ] and log₂(r·|d_K|^(1/r)), centres in K_v |
| 3.8 | GlobalFields Layer 0 (the added §0.5) | the addition | yes | weights n_v |
| 3.8 | PressureLawsAndTaggedPackets (Conventions) | open head | yes | |
| 3.8 | PressureLawsAndTaggedPacketsPartIII §3.6 | open head | yes | (a) for statements 3–5, (b) first clause for 9 |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | open head | yes | (a)(iii) for statement 2, (b) for 3.8(c) |
| 3.9 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main (under ShortGRH) | yes | |
| 3.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | open head | yes | (c), with radii at every w inducing |v(·)| |
| 4.10 | EllipticCurveEnvironments §4.11 | open head | yes | clause (a) |
| 3.8 (Remark) | ExplicitNumberFields §0.7; EllipticCurveEnvironments §4.13(a) | main; open head | yes | comparisons; the root-discriminant form at the base ℚ is as quoted |

**Dependency check.** Output: `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea); EllipticCurveEnvironments (pull request 9292 at 597216f)` (pull-request numbers written out) and `sections: 0 finding(s) against 38638504ec72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**Sources.** MilneANT: Proposition 2.19, Theorems 3.35, 7.13, 7.38, Proposition 8.2, Lemma 8.6, Theorem 8.8 and "The Frobenius element" stand on printed pages 31, 60, 111, 123, 136, 137, 138 and 141 (MilneANT lines 1409, 2667, 4908, 5424, 5929, 5988, 6011, 6143; printed page = page position − 2) and state what they are cited for. OAI26TSF: Definitions 2.3 (p. 18), 2.7 (p. 20), display (2.2) with the paragraphs after it (p. 21) and Definition 2.17 (p. 37) are where the README says. OAI26lib: every declaration name of the twelve Locators paragraphs is declared in the file named for it; the nine fields of the class, adelicCost, Divisor, Place, psum, ht, Unram, IsInertia, IsFrobenius, frobeniusAt, diffLog, wact, place, Over, WFinite and asum were compared with the README's statements and agree.

Filed text: 13 sections compared; departures: none. (The citation of RestrictionToSynchronizedIntervalsPartII §8 in the filed text, §8, board issue 42586, is not carried because that roadmap is not earlier in the merge order, and the two statements it was cited for are proved in 3.8(g); the items the filed §§1–2 take from GlobalAndLocalRegisters are carried as the Tau Ceti declarations that state them, which I opened: `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`. Both are recorded in the package's report.)

Source independence: 17 passages compared with 3 sources, none shared; largest share OAI26lib, 294 of 306 locators; contents compared with OAI26lib: it is a tree of Lean files with no table of contents; Layers 1 and 4 each draw on several of its folders, Layer 2 on one, and in Layer 3 the sections 3.5–3.9 correspond to its files Place/Height/Basic, Product, Divisor, API, Residue in the order the needs lines force (3.6 needs 3.5, 3.7 needs 3.5–3.6, 3.8 needs 3.5–3.7): independent.

Research link: Layers 3 and 4 fix the places, heights, divisors and adelic sums in which the formal proofs of the OpenAI Math Release (OpenAI, 2026) state finiteness of Tate–Shafarevich groups, the zeros of elliptic L-functions and rank equal to order of vanishing; rests on the README Summary and on OAI26lib and OAI26TSF §2.2, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance for the class of place data, pads and the adelic sum, carried by OAI26lib (openai/math, unrefereed). Field: algebraic number theory. Personal mathematics: no cited author matches the pull request's author. Classical facts: Milne's course notes, v3.08, 2020 (author's page).

## Not verifiable

- No Lean was elaborated in this pass (it is read-only): the declarations' types were read and compared by hand, not re-elaborated.
- The proofs inside the suppliers (ArithmeticTensorPrices §2.5's covering bound, PressureLawsAndTaggedPacketsPartIII §3.6) were read as statements with their hypotheses, not re-proved; 3.8(f) was recomputed over ℚ and ℚ(i) only.
- For OAI26lib, the 294 names were located in their files; statements were compared in full for Place/API, Place/Height, Place/Frobenius, Place/Divisor (the structure) and Green/Base, not for every lemma.
- That the valuation of e in K_𝔭 is e·v_p(e) in Tau Ceti `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` (route of 3.8(g)7) was checked as mathematics, not against the declaration's binders.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` keeps the names and statement shapes of openai/math, lean/OAI/NumberTheory/RankCircuits/Place/API.lean (`PlaceAPI` with fields `approx`, `unram_iff`, `unram_norm`, `frobeniusAt_spec`, `eq_frobeniusAt`, `frobeniusAt_norm`, `diffLog_le`, `exists_split`; `adelicCost`; `exists_num_den`); the manifest records Apache-2.0, which I did not read.
- **Licence.** `sources.toml` records OAI26TSF and OAI26lib with the class "author-page" for a company's repository; both texts are machine-written and unrefereed, as the README says.
- **Arrangement.** Sections 3.5–3.9 correspond one to one to files of OAI26lib's folder RankCircuits/Place; the filed text (board issue 42586) has the same division, and the needs lines force the order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2e52dd28195f273c87e8ec612432334e85d960df", "job": "RT-LocalDifferentsThroughEmbeddings~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
