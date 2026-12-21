<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7925796127 -->
Red team round 1 pass b (claude) of 19366ec

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (OAI26RHE at Definitions 3.4, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154 and Section 3.10; OAI26lib docstrings and statements of T/Defs.lean, ExtendedRiemannHypothesis/Price/Defs.lean, Prism/KernelAPI.lean, Prism/Wire.lean), no prose shared (longest run 4 words); one Lean signature line coincides (see the human reviewers' section); largest share OAI26lib, 48 of the 68 section locators; contents compared with OAI26lib's module layout: Layers 1, 4, 6, 7, 8, 9, 10, 11, 13 have the scope of its interface classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI/SaleAPI, MaskAPI, WireAPI, the library has no order of these files other than its imports, and the README's order is the one its needs lines force (2.3←1.3, 3.1←2.2, 4.1←3.3, 5.3←3.3, 6.1←5.2, 7.2←6.2, 8.2←7.1, 10.3←4.1–4.5, 11.2←9.1 and 11.1, 12.1←9.1, 13.1←11.7 and 12.1); the manuscript's arrangement (Definition 3.4 in its Section 3.1, masks at Definitions 3.55–3.61, scores in Sections 3.10–3.11) is different: independent.

**Research link:** the layers restate, statement by statement, the Lean development behind the tensor chapter of OpenAI, "The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers" (2026 preprint, unrefereed), whose assemblies reach the Riemann hypothesis for elliptic L-functions, rank equals order of vanishing, and finiteness of Ш; this rests on the README's Summary and on OAI26RHE Theorem 3.5 and Sections 3.10–3.11.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for OAI26lib (openai/math, read at commit 25d68c0), which carries every headline (WidthAPI, T/Defs.lean, KernelAPI, Root/Unique.lean, Wire/Radial.lean, WireAPI); no refereed source carries them. Field: mathematics (tensor prices in number theory). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary's first headline says that adding the far point J·e raises W(S) by J + W(S)/2 + o(1); the increase is J − W(S)/2 + o(1)

   A reader who takes the headline from the Summary gets the far-point law with the wrong sign on W(S)/2, and the Summary is what the pull request's description and the human approvers read first. Section 1.2(c) states W(S ∪ {J·e}) − J → W(S)/2, so the new value is J + W(S)/2 + o(1) and the increase over W(S) is J − W(S)/2 + o(1). On the README's own Check of 1.2 (S = {(0, 0), (1, 0)}, e = (0, 1)): W(S) = 1 and W(S ∪ {J·e}) = (1 + J + √(1 + J²))/2, which is 10.524938 at J = 10; the increase is 9.524938 = J − 1/2 + o(1), while the Summary's wording gives J + 1/2 = 10.5 for the increase. The Lean statement `tendsto_firstIntrinsicVolume_insert_smul_sub` and section 1.2 are right; only the Summary is wrong. The smallest repair, in the first bullet under "Its headline theorems" (README line 6): replace "raises it by J + W(S)/2 + o(1)" by "gives the value J + W(S)/2 + o(1)" (on the instance at J = 10: 10.5 against the true value 10.524938, and the difference tends to 0).

**Summary.** One finding (P2): a headline in the README's Summary states the far-point law with the wrong sign. Six small corrections and two format notes, none blocking. The whole README (49 numbered sections, 13 layers), the whole `Suggested.lean` (59 declarations), the four supplier units under `additions/` and the filed text were read; every numerical Check was recomputed.

Source independence: 12 passages compared with 2 sources (OAI26RHE at Definitions 3.4, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154 and Section 3.10; OAI26lib docstrings and statements of T/Defs.lean, ExtendedRiemannHypothesis/Price/Defs.lean, Prism/KernelAPI.lean, Prism/Wire.lean), no prose shared (longest run 4 words); one Lean signature line coincides (see the human reviewers' section); largest share OAI26lib, 48 of the 68 section locators; contents compared with OAI26lib's module layout: Layers 1, 4, 6, 7, 8, 9, 10, 11, 13 have the scope of its interface classes WidthAPI, ScoreAPI, GetsAPI, VolAPI, FeeAPI, KernelAPI, FeatureAPI/SaleAPI, MaskAPI, WireAPI, the library has no order of these files other than its imports, and the README's order is the one its needs lines force (2.3←1.3, 3.1←2.2, 4.1←3.3, 5.3←3.3, 6.1←5.2, 7.2←6.2, 8.2←7.1, 10.3←4.1–4.5, 11.2←9.1 and 11.1, 12.1←9.1, 13.1←11.7 and 12.1); the manuscript's arrangement (Definition 3.4 in its Section 3.1, masks at Definitions 3.55–3.61, scores in Sections 3.10–3.11) is different: independent.

Research link: the layers restate, statement by statement, the Lean development behind the tensor chapter of OpenAI, "The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers" (2026 preprint, unrefereed), whose assemblies reach the Riemann hypothesis for elliptic L-functions, rank equals order of vanishing, and finiteness of Ш; this rests on the README's Summary and on OAI26RHE Theorem 3.5 and Sections 3.10–3.11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for OAI26lib (openai/math, read at commit 25d68c0), which carries every headline (WidthAPI, T/Defs.lean, KernelAPI, Root/Unique.lean, Wire/Radial.lean, WireAPI); no refereed source carries them. Field: mathematics (tensor prices in number theory). No cited author matches the pull request's author.

## C01 — The Conventions and the Scope say that every statement of Layers 4–13 is an implication about prices on Site at the Gaussian width; many are not

The paragraph "Implications" of the Conventions (line 53) and "Status of the statements" of the Scope (line 1850) tell a reader that everything from Layer 4 on quantifies over a class of prices whose non-emptiness is proved only in later parts, so that he may take all of it for possibly vacuous. That is not what the layers say. Layer 4 and 10.3(1)–(3) are stated at every set of sites and every width function (the README says so at line 497 and line 1397), where prices exist within this roadmap (the entry size and the ℓ² size at the zero width, the cut prices); and 7.4, 9.1–9.5, 11.5 and 12.1 mention no price at all (9.5(f), 11.5(6) and 12.1 are three of the Lean headlines, and none of them is conditional on anything). The two sentences would be true as: "The statements of Layers 5–8, 10.3(4), 10.4 (its last clause), 11.6, 11.7 and 13.1 quantify over all prices at a tariff on Site at w, or over all laws of such prices"; Layer 4 and 10.3(1)–(3) hold at every (S, W), and Layers 9 and 12 with 7.4 and 11.5 are unconditional.

## C02 — The Summary names the three end-goal roadmaps by names that no roadmap of the repository carries

The Summary (line 3) names TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses. The filed text (board issue 40657, "Why it matters for the library") names them ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, and those are the folder names at the heads of the three open pull requests that add them (`TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md`, whose Summary is the statement on zeros on Re s = 1, and likewise the other two); the long names are the board's package names and occur in the merge order only. A reader of the roadmap repository who searches for the Summary's names finds nothing. Use the names the roadmaps have at their open heads, as the filed text does, or say that both names denote the same text.

## C03 — In 4.4(h) the translation clause is stated for a view on an arbitrary set S′, where (· + e)_*V is not defined

The paragraph before the two bullets (line 601) fixes "V a separating view on any set S′, f, g : S′ → E′", and the second bullet (line 603) then reads P((· + e)_*V, s; T) = P(V, s; T): the push-forward along x ↦ x + e and the price P(V, …) only make sense for a view on E′ itself. The route (lines 610–612) uses "the view's own placement", so V on E′ is meant; the library's `score_transl` and ArithmeticTensorPricesPartII §1.2(a) are stated that way. Say in the second bullet "for a separating view V on E′", or state it as P((f + e)_*V, s; T) = P(f_*V, s; T). In the same route, "apply the joint clause with s = t" uses t for the second score and, in the same sentence, for the number in (0, 1]; "with the same score s in both places" would remove the clash.

## C04 — The needs line of 13.1 omits 10.3, whose atom and product rules step 1 of the route uses

Step 1 of the route (line 1733) rests on "the atom, GHZ and product rules of Layer 10". The GHZ value is 10.4; the atom and product rules are 10.3(1). The needs line (line 1751) and the Dependencies line (line 1768) list 10.4 but not 10.3. Add 10.3 to both (no cycle arises: 10.3 needs only 4.1–4.5 and 10.2).

## C05 — The Scope gives ownership to Parts III–X, which exist only as filed targets

"Parts III–X own: flats over ℚ, …" and "The family's two theorems are stated there" (lines 1838–1846). ArithmeticTensorProductFormulaPartII is a package on the board with an accepted design, and it does state what the README hands to it (the relation of ν_t and Λ to B_0 through §§9.3, 9.5 and 11.5 here). Parts III–X are neither on main, nor open pull requests, nor packages on the board. The Downstream section already calls them "the planned parts"; the Scope should say the same ("are planned to own", "are planned to state"), so that a reader does not look for text that is not there.

## C06 — The unit added to InfinitelyDivisibleLawsAndTriangularArrays (3.8) is that roadmap's only statement off the real line

The supplier's Conventions fix laws as probability measures on ℝ, and every unit of its Layer 3 is about ℝ; the new unit is stated for s-finite measures on a separable real Hilbert space, which is what the consumer (Site = ℝ³) needs, with the case of ℝ as a remark. The statement, its route (layer cake, second moments, second differences of ψ, Mathlib's `MeasureTheory.Measure.ext_of_charFun`, a countable cover by the sets {1 − cos⟨z, ·⟩ > 0}) and its two Checks are correct (I recomputed e⁻¹ − E₁(1) ≈ 0.148496 and ∫ x²/2 dν = 1/2). Two things would make it read as part of the supplier: a sentence in the unit saying that it is stated beyond the line because the argument is the same in every separable Hilbert space; and its needs line, which says "nothing from this roadmap" while the statement refers to §3.4 and the route to the uniqueness argument of §3.2, would name §3.2. If the authors of that roadmap prefer to keep it on ℝ, the alternative is to state the unit in 11.5 of this roadmap with the sentence saying where it belongs, as 1.2 does.

## N01 — The needs and Dependencies lines cite the four added units as "Layer 8 (its section on …)" while the Conventions, the Scope and the supplier contracts cite them as §8.6, §8.7, §3.4 and §3.8

This is the form that passes while the additions are not yet on main. At the port, once the units are in their suppliers, the needs lines of 2.5, 7.4, 9.2 and 11.5 and the four Dependencies paragraphs should read `ArithmeticTensorPrices §8.6`, `ArithmeticTensorPrices §8.7`, `MeanWidthAndCauchyFormulas §3.4` and `InfinitelyDivisibleLawsAndTriangularArrays §3.8`.

## N02 — The Check of 11.2 ends "This is the tap of 11.2", inside 11.2

Write "the tap defined above".

## Verified sound

Counts: 59 declarations of `Suggested.lean` read (9 theorems, the rest definitions, structures and their fields); 49 README sections read; 18 printed locators of OAI26RHE verified with their pages; about 150 declaration names of OAI26lib verified in 12 of its files, and four of its files read for statements; 44 Checks and worked values recomputed; 34 supplier citations opened; 4 added units reviewed.

**Declarations of `Suggested.lean`** (context: no `variable` carries a hypothesis; the three definitions `pad`, `groupAlong`, `toBits` do not mention `[Field K]`, and need none; every theorem carries its binders in its own signature).

| declaration | README | instances tried, values on each side | result |
| --- | --- | --- | --- |
| `width` | 1.1 | S = ∅: 0. S = {0, e}: √(2π)·(1/√(2π)) = 1 = ‖e‖. S = {x}: 0 | agrees |
| `firstIntrinsicVolume` | 1.2 | S = {0}: span of dimension 0, index 1 > 0, value 0 (`TauCeti.intrinsicVolume` is 0 for j above the dimension); same body as SpectralPointsOfPlacedTensors §8.1 gives | agrees |
| `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` | 1.2(c) | V = 0, S = {0}: 0 = 0. d = 1, 2, 3: c_d = 2, π, 4 = √(2π)·(0.797885, 1.253314, 1.595769). S = {0, e} in dimension 3: 4·(1/4) = 1 | true as typed |
| `tendsto_firstIntrinsicVolume_insert_smul_sub` | 1.2(c) | S = {(0,0), (1,0)}, e = (0,1): (1 + J + √(1+J²))/2 − J → 1/2 = W(S)/2; S = {0}: J − J → 0 | true as typed |
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm` | 2.1 | X empty: `vecNorm` = 0 (empty supremum), `opNorm` = 0 (0/0 = 0); `charge 0` = ⊥; flag on with any absolute value: ratio bounded by the Frobenius size, so the supremum is real; cold tariff: `opNorm` = 1 for A ≠ 0 | agrees |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily` | 2.2, 2.3 | X = ∅ is a layout; {00, 01, 10}: separates, (1,1) not glued, no layout; X = {0,1} on ℕ with equality everywhere: not glued; a factor at a site outside both supports is constant and is absorbed in c, so `u` need not contain the supports | agrees |
| `soft` | Conventions | empty family ⊥; w > 0 with all entries ⊥: ⊥; soft₁(0, 0) = ln 2; w ≤ 0: maximum | agrees |
| `PriceFn`, `IsPrice` | 2.3 | entry size at W = 0 satisfies the six fields; law (5) with I empty: ⊥ = ⊥; law (6) with X′ empty: both sides ⊥; with c_C = 0 and the flag on the fields (3), (4), (5) contradict each other on e₁ + e₂ (p + λ·ln √2 against p) | agrees |
| `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` | 2.4 | compared field by field with `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean` on main (`softMax`, `IsBlockFamily` there): identical bodies under this roadmap's namespace | restatement of the owner |
| `groupAlong`, `l2OpNorm`, `IsArchLocalPrice` | 2.5 | ℓ² size λ·log₂‖T‖₂: T = (3, 4): soft_(λ/2) in bits of (λ log₂ 3, λ log₂ 4) = λ log₂ 5; move field with T.dim none = 0: both sides ⊥; permutation matrices have `l2OpNorm` 1 | agrees with the unit 8.6 |
| `coordData`, `toBits` | 2.2, 2.4 | `coordData S d` separates and glues for every S (S = ∅: one index); a zero dimension gives the empty layout | agrees |
| `isPrice_iff_isLocalPrice` | 2.4(d) | clause 1: each field of `IsLocalPrice` from laws (1)–(5) (O-restriction has `opNorm` ≤ 1; e^(P/w) = 2^(F/w)); clause 2: A = 3·diag(1, 3) at \|·\|₃ has `opNorm` 1/3 = \|μ\|; law (6) from ArithmeticTensorPrices §9.2(c); flag on with trivial absolute value on 𝔽₂: P/ln 2 = 1/2 at e₁ + e₂ against 0, so `hC` is needed and is there | true as typed |
| `isPrice_iff_isArchLocalPrice` | 2.5(e) | grouped index at b ↔ X′ × Fin(d_b) is a data-preserving bijection; the wire route would give only (W + λ)·log₂ q, so `move` must be a field, and it is | true as typed |
| `mapData`, `powData`, `IsBox`, `ClassTuple`, `denseData`, `expand`, `viewPrice`, `scoredPriceReal` | 3.1–3.3 | X = ∅ with one site: no class tuple, expansion 0; X finite nonempty on Site: the tuples over all sites are finite (one class off the support), and `denseData` is a layout, so the laws of `IsPrice` apply; no real member: sSup ∅ = 0 = real value of ⊥ | agrees |
| `Site`, `Plane`, `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow` | 5.3 | wire_a, \|R\| = 2, r‖a‖ = 1, J = 100: (√(J² + 1) − J)·ln 2 ≈ 0.003466 → 0; R empty: 0 | agrees |
| `boseDensity`, `cappedBoseDensity`, `boseMeasure`, `occupationPartition` | 9.1 | β(1) = 0.317084 = Σ n² e^(−n)/(2π); β(0) = 0 by division by zero; q = 0: β − 0; β₂(0.01) = 0.019894 against 15/(240π) = 0.019894; Z₀(1) = 1.581977, Z₃(0) = 3, Z₀(0) = 0 (divergent `tsum`) | agrees |
| `integral_hinge_boseMeasure` | 9.5(f) | u = 0: 0 = 0·ln(junk); q = 1: 0 = ln 1; q ≥ 1 from q = 0 by B_q = B_0 − F_(0,q): ln[(1 − e^(−qa))/(1 − e^(−a))] = ln Σ_(n<q) e^(−na); a = 1, q = 0: 0.458675 both sides | true as typed |
| `integral_boseMeasure_of_homogeneous` | 9.5(h) | f = ⟨e, x⟩⁺: ln q = √(2π)·(1/√(2π))·ln q; f = x₁²/‖x‖, q = 2: (4/3) ln 2 = 0.924196 = √(2π)·0.531923·ln 2; q = 1: 0 = 0 | true as typed |
| `eq_boseMeasure_zero_of_integral_hinge_eq` | 11.5(6) | μ = B_0 + δ₀ has the same hinge integrals and is excluded by `h0`; ∫₀^∞ ln Z₀(a) da = π²/6 | true as typed |
| `boseDensity_bound` | 12.1 | route recomputed step by step (2δ(U − u) = u² − p₁²; τ(1/4) = 80/27; (1+4ν)(1+8ν) ≤ 1 + 20ν); d = 1, p = 0: 0.651011; d = 10³: 0.022863, 0.739185, 9.278506; grid maxima 8.62, 28.10, 39.10; bound 189666.05; p = (−δ, 0), d = 10³: 3.98·10¹⁰ (hypothesis `hp₁` needed and present) | true as typed |
| `switchTags`, `switchData`, `switchScore`, `switchMatrix` | 13.1 | \|R\| = 1: tags {0}, the origin sees the branch; a = b: one point sees both rows and the branch; the concatenation within ∅ of wire_a and wire_b − s has exactly these data (5.2) | agrees |
| `exists_abs_volumePerRow_switch_sub_le` | 13.1 | a = b = 0: block family of the rows, each of value max(0, −s), so v = (−s)⁺ and the bound is 0; \|R\| = 1: L = 0, both sides (−s)⁺; constant: ρ = 16e²·7! = 595853.48, C = 2383470.95, ∫_(p₁>0)(1 + ‖p‖)⁻⁴ dp = 3π·(1/3) = π; same quantifiers as the library's `WireAPI.vol_sub_call` | true as typed |

One-tactic probe (by reading): none of the 9 theorems follows from one library lemma or restates a definition; no `example`, no `set_option`, no sorry'd data, `theorem` throughout. Headlines of the Summary (far point and Gaussian formula; nonarchimedean dictionary; hinge, homogeneous and uniqueness statements for B_q; two-wire estimate with its density bound) are all stated; the docstring's sentence that every headline is statable holds.

**README targets** (statements whose instances I computed beyond the Lean rows).

| statement | instances tried | values | result |
| --- | --- | --- | --- |
| 1.3 laws, 1.4 bounds | triangle (0,0), (3,0), (0,4); {x, −x}; ball of radius R | 6 ≤ 7; 2‖x‖; √(2π)·2√(2/π)·R = 4R ≤ 10R; r = 0 in the far hub: J − J → 0 | sound |
| 2.1 Check (c_C forced) | K = ℂ, T = e₁ + e₂ | soft_c(p, p) = p + c ln 2 against p + λ ln √2, so c = λ/2 | sound |
| 2.3 Checks | entry size; wire on q letters; cut price | unit entries have price 0 (P = 2P on the one-point layout), so the wire costs W({a,b})·ln q | sound |
| 3.3 Check | cold tariff, s = (0, 3) | T = (1,1): 3; T = (1,0): 0 | sound |
| 4.1(b), 4.3(f) | ℓ² size on one atom; T₁ = T₂ = e₁ with the flag on | soft_(λ/2) of single entries = (λ/2) ln Σ e^(2s/λ)\|T\|²; p + λ ln 2 = soft + (λ/2) ln 2 (equality in the sum bound) | sound |
| 4.4(g), (h) | wire moved from (a, a) to (a, b); cut price across {p₁ < 0} translated by (2, 0) | cost W ln q, equality; ln 2 against 0 | sound |
| 4.6 | cut price, copies, s = (0, 1), T = (1, 1) | a₁ = 1, a₂ = 2, a₃ = 3.098612, a₁₀/10 = 1.180666, a₁₀₀₀/1000 = 1.309702 ↑ ln(1 + e) = 1.313262 | sound |
| 5.3, 7.1, 7.3(j), 7.5 | wire_a; A = diag(1, 3) at \|·\|₃ and at the modulus; two one-row wires tagged at {a} | v = 0; t = −ln 3 and λ ln 3; collapse bound 0 ≤ 0 and (λ/2) ln 3 ≤ (λ/2) ln 5; expansion of the soft sum gives δ·(N ln N − Σ dᵢ ln dᵢ) with δ = \|r\|w/2 and no c_C term; \|r\|‖a‖ ln 2 | sound |
| 7.4 | q = (1/2, 1/2), c = (0, 2); cᵢ = −i | 1.005000, 1.000500; 0.458675 and 0.458630 | sound |
| 8.1, 8.2 | wire_0 + 1 with one row; one class | 1 ≤ 1 at J = 1; M = v, error 0 | sound |
| 9.3, 9.4 | q = 1; s = 0, τ; f(x) = x at τ = 1 | β₁ = 0; density s·β_q after x ↦ s·x; mass 1/τ² both ways; v₀(1) = 0.920674; asinh(M) − M/√(1+M²) = 0.174267, 4.298392 | sound |
| 10.3, 10.4 | atoms at the cold tariff; GHZ on two words; tag ∅ against tag u | sup = 0 not attained; ln 2; e⁰ = 1 ≠ 2 | sound |
| 11.7 Check | pairs c = (0,0), (e, −1), (e, 0) | ln Z₀(1) = 0.458675; ∞; not integrable | sound |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes, main | yes | `gaussianWidth K` = E sup⟨g, u⟩ on ℝⁿ |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes, open head | yes | W = c_d·∫ h_S dσ in a subspace of dimension d ≥ 1 containing S; that section does not use the Gaussian formula |
| 1.2 | StandardDistributions §10.4 | yes, main | yes | chi mean, `integral_id_chiMeasure`, `stdGaussian_map_norm` |
| 1.2 | StandardDistributions §12.1 | yes, main | yes | uniform sphere and `stdGaussian_map_sphereDirection_prod_norm` |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | monotone, isometry-invariant, homogeneous, pair and triangle values |
| 1.4 | StandardDistributions §10.4 | yes | yes | mean 2√(2/π) in dimension 3 |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors and their grouped tensors |
| 2.3 | ArithmeticTensorPrices §8.1 | yes, main | yes | soft maxima in bits |
| 2.3 | ArithmeticTensorPrices §8.4 | yes | yes | width functions; cut prices; entry size only at width 0 |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 | yes | yes | flexible, local and geometric prices |
| 2.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) moving a leg, proved from the local-price laws |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes, open head | yes | (a) translation invariance when W({a, b}) = ‖a − b‖ |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | yes | yes | |
| 2.5 | ArithmeticTensorPrices Layer 8 (the added unit 8.6) | unit in the package; 8.6 is free on main and at the three open revisions | yes | six laws as the README restates them |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes | yes | grouping along a map, `Fintype.equivFin` on fibres |
| 8.6 (the unit added to ArithmeticTensorPrices) | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | yes, open head | yes | §1.1: grouping along a map and padding, which the unit's grouped tensor, its Euclidean norm and "padding does not change it" use; §1.3: placed tensors, their grouped tensors T_x, products and ordinary sums of one format, which the six laws use. ArithmeticTensorPrices on main already cites these two sections in its Conventions |
| 4.1 | ArithmeticTensorPrices §9.1 | yes | yes | value at one site is the entry size |
| 4.3 | ArithmeticTensorPrices §§8.4 and 9.2 | yes | yes | (a) sum bound, (b) labels |
| 4.3 | LargeDeviations §6.1 | yes, main | yes | method of types on a finite alphabet; the exact identity for soft sums is written in the route itself |
| 4.4 | ArithmeticTensorPrices §9.2 | yes | yes | (c) |
| 4.4 | ArithmeticTensorPricesPartII §§1.1 and 1.2 | yes | yes | joint convexity under the two identities for W; translation |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes, main | yes | Fekete; the bounded case used is Mathlib's `Subadditive.tendsto_lim` |
| 7.4 | ArithmeticTensorPrices §8.1 | yes | yes | |
| 7.4 | ArithmeticTensorPrices Layer 8 (the added unit 8.7) | unit in the package; 8.7 free | yes | (a), (b) in bits; conversion checked at q = (1/2, 1/2), c = (0, 2), w = 100: 1.003466 in bits for the unit's own example, 1.005000 in nats for the README's |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | yes, main | yes | minimum of the entropic objective is −log Σ exp(−c); at zero losses −log\|I\| |
| 9.1, 9.5 | StandardDistributions §1.3 | yes | yes | geometric law: mean, variance, cumulant generating function |
| 9.2 | MeanWidthAndCauchyFormulas Layer 3 (the added unit 3.4) | unit in the package; 3.4 free | yes | |
| 9.2 | StandardDistributions §12.1 | yes | yes | |
| 9.5 | StandardDistributions §10.4 | yes | yes | |
| 11.5 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3 (the added unit 3.8) | unit in the package; 3.8 free | yes | C06 |
| 9.4 (route, a comparison, no need) | RadonTransform §6.1 | yes, at the head of the open pull request that adds it | yes | radial formula; n = 3 gives 2π·∫ r f₀(r) dr |
| 12.1 (remark, no need) | AsymptoticExpansions §§5.2 and 5.9 | yes, main | yes | endpoint in one variable; interior minimum in several |
| Scope | PressureLawsAndTaggedPackets | yes, open head | — | named as owner of scenes and packets, not used |
| Downstream | ArithmeticTensorProductFormulaPartII | board package, accepted design | — | it cites §§2.3, 9.1, 9.3, 9.5, 11.5 here, all present |

Pinned declarations: the 36 Mathlib and Tau Ceti names of the supplier contracts and of the added units that I searched were all found at the pins, or are used by the elaborated `Suggested.lean` (among them `ProbabilityTheory.stdGaussian_map`, `LinearIsometryEquiv.measurePreserving`, `Matrix.diagonal_transvection_induction_of_det_ne_zero`, `MeasureTheory.integral_fun_norm_addHaar`, `riesz_extension`, `RealRMK.rieszMeasure`, `integrable_one_add_norm`, `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`, `Matrix.kroneckerPi`, `TauCeti.CoordTensor`, `TauCeti.softMaximum`). No pinned declaration states the Gaussian formula of the first intrinsic volume, a Bose measure, or the large-width limit of the soft maximum; no other roadmap on main or at an open head states them (searched by object: Gaussian width with intrinsic volume, hinge integrals, the density cosh/sinh³).

**Added units** (`additions/`). 8.6: laws consistent (ℓ² size is a model; the forced width λ/2 recomputed over ℝ; contraction norm √2 over ℝ and 1 over 𝔽₂; the wire route gives (W + λ)·log₂ q as it says); cites no source beyond OAI26lib T/Defs.lean, which this README gives. 8.7: both routes checked; 1.003466, 1.000347, log₂(2 − 2⁻⁹) = 0.998590. 3.4 (mean width): d = 0 and d = 1 cases, the Gaussian calibration 1.595769/4 = 0.398942, the agreement with m₃ = 1/2, the two point-mass controls (1 = 2·1/2; 2 = 4·1/2 against 1); the Tau Ceti uniqueness theorem it rests on takes an s-finite invariant measure on the sphere, which the route supplies. 3.8: see C06. Ids 8.6, 8.7, 3.4 and 3.8 are the next free ids of their layers on main, and no sentence of the suppliers reserves them. Each unit is in the form of its layer's last unit. The Lean declarations of 3.4 and 3.8 were read, not elaborated.

**Sources.** OAI26RHE: Definition 3.4 and Theorem 3.5 (p. 114), Theorem 3.27 (p. 125), Definitions 3.55, 3.56 (p. 177), 3.57 (p. 178), 3.60 (p. 181), 3.61 (p. 182) and "Mask comparison" (p. 182), Section 3.10 (begins on p. 301), Definition 3.149 and Lemma 3.150 (p. 302), Definition 3.151, Lemma 3.152 and (3.26) (p. 304), Section 3.11, Definition 3.153 and Proposition 3.154 (p. 305): all at the pages the README gives, and each supports what it is cited for (the manuscript's sectors by letter counts, its J·ln d, its error C·\|y₁ − y₂\| with the sharpness clause). OAI26lib: the laws of `Price` in T/Defs.lean are the six laws of 2.3 at the Gaussian width; KernelAPI carries 9.3–9.5 with the domains the README names (for instance `bose_hinge` under 0 < a ∨ 0 < q ∧ 0 ≤ a, `bose_hom` for PL functions, which 9.5(h) generalises with a complete route); `WireAPI.vol_sub_call` is 13.1.

**Gates.** Dependency check: `depcheck: 69 roadmaps, 253 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors; ArithmeticTensorPricesPartII` and `sections: 0 finding(s)`.

**Filed text, section by section.**

| filed section (board issue 40657) | in the roadmap | status |
| --- | --- | --- |
| §1 | 1.1–1.4; the filed addition to SpectralPointsOfPlacedTensors §8.1 is 1.2(c) here, that roadmap being an open pull request | reworded; 4R added beside the filed 10R |
| §2(a)–(c) | 2.1–2.3, for every set of sites and width function, Euclidean prices named as the case S = E, W = w | reworded, generalised with the filed case named |
| §2(d), (e) | 2.4, 2.5; the filed addition to ArithmeticTensorPrices §8.4 is its unit 8.6 | same statements at (S, W); T1 as filed |
| §3 | 3.1–3.3 | reworded |
| §4 | 4.1–4.5; 4.6 added (the limit the filed text says only the manuscript states) | T2 as filed |
| §5 | 5.1–5.4 | reworded |
| §6 | 6.1, 6.2 | corrected: F01 (premise of the shift and product rules), checked: the control in the Checks of 6.2 refutes the unpremised form |
| §7 | 7.1–7.3, 7.5; 7.4 reads the filed addition to ArithmeticTensorPrices §8.1 (its unit 8.7) | T2 as filed |
| §8 | 8.1, 8.2 | T2 as filed |
| §9 | 9.1–9.5; (h) for Borel functions with the filed PL case said to follow; the filed addition to MeanWidthAndCauchyFormulas §3.1 is its unit 3.4; RadonTransform §6.1 kept in the route of 9.4; "Other copies" cited: ArithmeticTensorProductFormulaPartII, where the filed Scope puts it | T2 as filed |
| §10 | 10.1–10.4 | T2 as filed |
| §11 | 11.1–11.4, 11.6, 11.7; 11.5 added | T2 as filed |
| §12 | 12.1 | same; T1 as filed |
| §13 | 13.1 | same; T2 as filed |

The filed "nine parts" is "ten parts" in the README, a slip of the filed text against the ten filed targets. The end goal of the filed "Why it matters" is in the Summary (C02 on the names).

Filed text: 13 sections compared; departures: none

## Not verifiable

- The T2 routes of Layers 4, 6–8, 10, 11 and 13 below the statements: I compared statements and hypotheses with the library's interface classes and did not read the proofs in the instance files; the library was read as text and not built.
- The elaboration of the two Lean declarations under `additions/` in their suppliers' files: no Lean was run in this pass.
- The names of the three end-goal roadmaps at the moment of the port (C02): the heads I read carry the short names; a rename after the index was made would not show.

## Source issues

- none

## For the human reviewers

- Licence: `soft` in `packages/ArithmeticTensorProductFormula/Suggested.lean` (line 190) has the name and signature line of `soft` in openai/math, lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean (body differs); `width` and `IsBlockFamily` are close to `width` (HeckeWeil/T/Defs.lean) and `IsBlock` there. The manifest records Apache-2.0.
- Arrangement: nine of the thirteen layers have the scope of one interface class of OAI26lib each; the order is forced by the needs lines, and the filed text (board issue 40657) fixes these thirteen sections.
- Sources: both sources are machine-written and unrefereed (OpenAI, 2026); the `Scope:` line rests on the maintainers' decision 1. The dictionary 2.5(e) and the unit 8.6 cite no source and are derived in the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "19366ec7af389a1c894474f2a5ce43475b724a42", "job": "RT-ArithmeticTensorProductFormula~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
