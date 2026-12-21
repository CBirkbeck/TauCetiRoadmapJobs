<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7907688487 -->
Red team round 1 pass a (claude) of 0614ba5

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 14 locator lines (OAI26TCD shares one of them); contents compared with OAI26lib (its folder SpectralPrices: Spec, Existence, NonTree, Exact, NoPatch): independent. Layers 2 → 3 → 4 share the library's import order because 3.3 needs 2.5 and 4.3 needs 3.3; Layers 1, 5 and 6 have no counterpart in its file order.

**Research link:** Layer 6 gives the planar input (Definition 2.18, Theorem 2.20) of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), and the planar characteristic-p case of Theorems 1.1–1.2 of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026 preprint); rests on the two texts read at those locators and on the README's Scope and ownership.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries the headlines (library modules SpectralPrices/Exact, Spec, Existence at commit 25d68c0; OAI26 Theorems 1.1 and 5.3; OAI26TCD Theorem 2.20; all unrefereed, read in the cache). Field: mathematics (asymptotic spectra of tensors). No cited author or owner matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Three small corrections and four format notes, none blocking. Every statement of `packages/PlanarPricesInPositiveCharacteristic/README.md`, every declaration of `Suggested.lean` and the supplier addition `additions/price-systems-are-local-prices.md` were read in full; the supplier citations were opened at main (ArithmeticTensorPrices, AsymptoticSpectra) and at the open heads (ArithmeticTensorPricesPartII at 571f6d5, SpectralPointsOfPlacedTensors at 811058e); the library and manuscript locators were opened in the cached texts.

Source independence: 10 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 14 locator lines (OAI26TCD shares one of them); contents compared with OAI26lib (its folder SpectralPrices: Spec, Existence, NonTree, Exact, NoPatch): independent. Layers 2 → 3 → 4 share the library's import order because 3.3 needs 2.5 and 4.3 needs 3.3; Layers 1, 5 and 6 have no counterpart in its file order.

Research link: Layer 6 gives the planar input (Definition 2.18, Theorem 2.20) of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), and the planar characteristic-p case of Theorems 1.1–1.2 of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026 preprint); rests on the two texts read at those locators and on the README's Scope and ownership.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries the headlines (library modules SpectralPrices/Exact, Spec, Existence at commit 25d68c0; OAI26 Theorems 1.1 and 5.3; OAI26TCD Theorem 2.20; all unrefereed, read in the cache). Field: mathematics (asymptotic spectra of tensors). No cited author or owner matches the pull request's author.

## C01 — The Lean statement of (P′)_p is the case K = 𝔽̄_p, a = V₁(S) of the Lean statement of 6.4(d)

`exists_spectralPoint_scale_mul_logb_eq_dist` (`Suggested.lean`, line 336) asks for a spectral point F over `AlgebraicClosure (ZMod p)` and some a > 0 with a·log₂ F(E_xy(2)) = ‖x − y‖. `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` (line 365) gives, over every field, the same F with a = V₁(S), and V₁(S) ≥ diam S > 0 for a set of at least two points (the README says so itself: 6.2(c), route, and the Downstream consumers entry "with a = V₁(S)"). So as an acceptance test the first declaration asks for nothing the second does not. Would you delete it from `Suggested.lean` and let the module docstring say that (P′)_p is 6.4(d) at the algebraic closure of 𝔽_p, as it already says of (P)_p, (S)_p and (N)_p? The README keeps (P′)_p as the form of 6.1; the sentence "Lean: … states (P′)_p" in 6.3 (line 555) and the list in Conventions, "Formal statements" (line 26) then name the 6.4(d) declaration instead.

## C02 — The route of 6.4 uses 6.3, which its needs line does not list

In characteristic p the route of 6.4 (line 584) reads "(b)–(f) are 6.2 by 6.3": 6.2 is conditional on the forms of 6.1 holding at p, and 6.3 is what discharges that. The needs line of 6.4 (line 582) lists 4.3, 5.2, 5.4 and 6.2 but not 6.3, and the Layer 6 Dependencies sentence for 6.4 (line 600) omits it too, so the section graph lacks the edge the proof takes. No cycle arises (6.3 needs only 4.3 and 6.1). Add 6.3 to both.

## C03 — Joint convexity (5.1) and the shared-bit formula (5.2) appear in OAI26 and carry no locator

A reader of Layer 5 finds no locator on 5.1 or 5.2 and cannot tell that the manuscript the README already cites states both: OAI26 Corollary 3.4 (p. 15) says that prices are convex along simultaneous geodesics in a spectral space (OAI26 line 678–681), and OAI26 Theorem 5.3 (p. 25) says that when ℝ^D embeds isometrically in a spectral space the binary diagonal of every nonempty finite V costs W(V) (OAI26 line 1139–1141). SpectralPointsOfPlacedTensors §8.3 already cites Theorem 5.3 for its five-law step. The paragraph "Comparison with the manuscripts" (line 638) names only Theorems 1.1 and 1.2 and Section 2.2. Add to 5.1 and 5.2 a locator line in the form the README uses for 6.1 (the statement here is for price systems on any pseudometric space, respectively on convex subsets, with the route written here), and extend the `sources.toml` locator of OAI26 accordingly.

## N01 — Seven sections have no locator line and the Conventions do not say why

1.3, 1.4, 5.3, 5.4, 6.2, 6.3 and 6.4 carry "Route detail: in full" and no locator. One sentence in Conventions, "Sources and route detail", saying that these sections cite no source and are proved here from the cited sections (as ArithmeticTensorPrices says of its own), would tell a reader the omission is intended.

## N02 — "its 9.2(b)" and "its 2.3(b)" in Conventions, "Two routes"

Line 25 cites ArithmeticTensorPricesPartII by a possessive; this roadmap has a 2.3 of its own. Write `ArithmeticTensorPricesPartII §9.2(b)` and `ArithmeticTensorPricesPartII §2.3(b)`, as 3.3 does.

## N03 — Five Checks cite supplier sections that the section's needs line does not list

The Checks of 1.3 (AsymptoticSpectra §3.2, SpectralPointsOfPlacedTensors §5.2), 4.2 (SpectralPointsOfPlacedTensors §9.3), 5.1 (SpectralPointsOfPlacedTensors §5.1) and 5.4 (ArithmeticTensorPrices §8.4). Either list them, or mark each as used by the Check only.

## N04 — The supplier addition: its needs line, and what the port still owes

The unit `additions/price-systems-are-local-prices.md` calls itself "the converse of 9.3(b)" in its statement and uses 9.3(b) in its third Check; its needs line lists 8.1–8.4 and not 9.3. Add "9.3 (for the comparison only)" or drop the cross-reference from the statement. At the port, ArithmeticTensorPrices' Layer 9 Dependencies paragraph and its Downstream consumers list take one sentence each for 9.4, and the needs lines of 1.4 and 5.1 here, which now read "ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)", become `ArithmeticTensorPrices §9.4`.

## Dependency and section checks

```
depcheck: 61 roadmaps, 219 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The merge order lists SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII before this roadmap; AsymptoticSpectra is on main.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | short elements, dual tests, asymptotic spans; every element short outside number fields |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes | laws, sum law of (a) with #J = 2, definition of "asymptotically below" over all maps of sites |
| 1.2 | SpectralPointsOfPlacedTensors §1.3 | open head 811058e | yes | grouped tensors; restriction read on them |
| 1.2 | SpectralPointsOfPlacedTensors §4.1 | open head | yes | price, sum constant, on at least two parties |
| 1.2 | SpectralPointsOfPlacedTensors §5.1 | open head | yes | price system, conditions (i), (ii), value 0 at zero tensors |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | transaction law |
| 1.3 | SpectralPointsOfPlacedTensors §1.3 | open head | yes | products group to Kronecker products up to ≈ |
| 1.3 | SpectralPointsOfPlacedTensors §4.1 | open head | yes | constant on ≈-classes |
| 1.3 | SpectralPointsOfPlacedTensors §4.4 | open head | yes | sum bound max + δ(S)·log₂ m, for δ(S) > 0 |
| 1.3 | SpectralPointsOfPlacedTensors §5.1 | open head | yes | independence of S, extensionality |
| 1.4 | ArithmeticTensorPrices §8.4 | main | yes | width functions, local prices, cut prices |
| 1.4 | ArithmeticTensorPrices Layer 9 (§9.4) | the addition of this package; 9.4 is free on main (Layer 9 ends at 9.3, no mention of 9.4) | yes | see N04 |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | open head | yes | hosts, soups, kits, nearness modulo 2, patch rule, compression |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | open head | yes | maps, darts, stubs, area identity, derivability, scales, slabs |
| 2.3 | ArithmeticTensorPrices §5.1 | main | yes | square term as contraction of four tables |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | open head | yes | patches, rules, partition functions |
| 2.4 | ArithmeticTensorPricesPartII §8.1 | open head | yes | inputs (a), (c), (d), (e) in the dyadic reading |
| 2.5 | ArithmeticTensorPricesPartII §8.1 | open head | yes | scales with large T (step 2 of its route) |
| 3.1 | ArithmeticTensorPrices §5.1 | main | yes | |
| 3.1 | SpectralPointsOfPlacedTensors §9.1 | open head | yes | X_w, Y₁, Y₂, square terms over every commutative ring, the 2^w-term resolution |
| 3.1 | SpectralPointsOfPlacedTensors §9.2 | open head | yes | cheap resolutions, real exponent w/D |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | open head | yes | patch rule, its windows for L, H > 2M |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | open head | yes | |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (b) for finite nonempty S and finite live sets |
| 4.1 | SpectralPointsOfPlacedTensors §4.2 | open head | yes | normalisation, δ > 0 |
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | open head | yes | diam ≤ δ |
| 4.1 | SpectralPointsOfPlacedTensors §9.1 | open head | yes | |
| 4.1 | SpectralPointsOfPlacedTensors §9.2 | open head | yes | criterion with relabelling |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | open head | yes | the two wire laws |
| 4.2 | ArithmeticTensorPricesPartII §6.2 | open head | yes | (a), four properties of the class |
| 4.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a) wire laws, (c) compactness and insertion with two left inverses |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (c) change of field along an embedding, any set of sites |
| 5.1 | ArithmeticTensorPrices Layer 9 (§9.4) | the addition | yes | |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | open head | yes | nonzero T, legs of dimension ≥ 2, any nonarchimedean absolute value |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2 | open head | yes | grouping, labels |
| 5.2 | SpectralPointsOfPlacedTensors §§7.2–7.4 | open head | yes | monotone, intersecting submodular, triangle bound |
| 5.2 | SpectralPointsOfPlacedTensors §8.1 | open head | yes | W, values on segments and triangles |
| 5.2 | SpectralPointsOfPlacedTensors §8.3 | open head | yes | five laws on a convex C; the consequence for price systems is stated there |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a) colocation, (c) compactness |
| 5.4 | ArithmeticTensorPrices §8.5 | main | yes | |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | main | yes | 9.3(b)–(c) |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes | |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | open head | yes | |
| 6.1 | AsymptoticSpectra §3.1 | main | yes | spectral points of restriction |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | main | yes | 9.2(b), 9.3(b)–(d) |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | open head | yes | |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | open head | yes | 8.4(d) and 9.3 in characteristic 0 only, as used |
| 6.4 | ArithmeticTensorPrices §9.3 | main | yes | |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | open head | yes | |
| addition 9.4 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | open head | yes | 1.4(c) for sums as restrictions of direct sums; 4.2 for δ·log₂ Φ |
| second routes of 3.3, 6.3 | ArithmeticTensorPricesPartII §§2.3(b), 9.2(b); ArithmeticTensorPrices §9.3(b)–(d) | open head, main | yes | 2.3(b) takes any surjection of O_K onto a field; 9.2(b) gives the product formula at the identity |

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 span criterion | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | integral f with abs ≤ 2 and f₁ + 5f₂ = 0 is 0; over 𝔽₃ f = (1, 1) gives 6 ≡ 0 and pairs to 1; 2^b < 1 forces Q = ∅ | hypothesis needed, statement holds | none |
| 1.2(b) sum constant | two sites, e₀⊗e₀ + e₁⊗e₁ | 0, 0 and ℓ: ℓ ≤ max(0, 0) + ℓ | attained | none |
| 1.2 API pull-back | constant map; c = 0 | all legs at one site: price 0; zero function satisfies all four laws | holds | none |
| 1.3 step 2 | x ≠ 0 without legs; X with one point; δ(S₀) = 0 | S₀ chosen with two points when X has them; else p = 0; scale 0 gives p(x) = 0 ≤ max | holds | none |
| 1.3 Check, cut of {1, 2} | pairing sums | 0, 2, 2 | tree-like | none |
| 1.4 / addition 9.4, direct-sum law | E_ab(2) with a zero member; distance 0; empty family; a site of S without legs | soft_g(g, −∞) = g, against g·log₂ 3 ≈ 1.585g with value 0; max(0, 0) = 0; both sides −∞; at most one member nonzero, soft(F, −∞, …) = F | holds only with −∞ at zero, as stated | none |
| addition 9.4, step 3 | block family with a zero member | 0/1 maps send Σ T_i to ⊕ T_i; converse is 1.4(c) | ≈ holds | none |
| 2.1 residue weights | pin counts (0, 1) | dyadic 1/2, residue 0 (library: `cash e` is 1 at e = 0, else 0) | readings differ, as the Check says | none |
| 2.2 Check, one vertex | loops 0–2, 1–3 with x = (1, 0), y = (0, 1) | library's doubled area 2; signed area 1 | Check uses signed area consistently | none |
| 2.2(e) constant | a = 0, a = 1 | Q = 2a, b = 8a: 1025^0·1 = 1; 9·1025^32768; 8a ≤ 2^(8a) | matches the library's choice | none |
| 2.2 Check, mesoscopic | T ≥ 1 | 2·10^900·T + 1 ≤ 10^902·T; 10^902·T + 2 ≤ 10^905·T; (11·4096·10^905 + 10^902)·T + 3 ≤ 10^950·T | holds | none |
| 2.3(e) energy drop | N = 5, sites 0 < 1 < 2 < 3; general gaps g₁, g₂, g₃ | 12 − 8 = 4 = 2g₂(N − g₁ − g₂ − g₃); 12 − 10 = 2 = 2g₁g₃; drop ≥ (k − u − v)·2 + 2u + 2v ≥ k | identity holds for all gaps | none |
| 2.3(b), (a) | N = 0, K = 0 | energy 0 ≤ 0; one state of weight 1 | holds | none |
| 2.5 last step | m = 1, 2, 3; z = 0, 1 | m = 1: abs(1 − 1) = 0 ≤ 1/2, no contradiction; m ≥ 2: abs(1 − mz) ≥ 1 | m ≥ 2 needed and assumed | none |
| 3.1(b) counts | w = 7, D = 2; w ≥ 2D in general | 2^⌊7/2⌋ = 8, 2^(7/4) ≈ 3.36; w/(2D) ≤ w/D − 1 < ⌊w/D⌋ once w ≥ 2D | holds | none |
| 3.1 modulus 1 | m = 1 | empty family resolves; Lean theorem assumes 2 ≤ m | consistent | none |
| 3.2 depth | K = 1 | N = 4, J = 17, 64·17·256 + 1 = 278529; 32·256·17 = 139264 | matches `straighten` in the library | none |
| 4.1(b) | ε = 1/D | at most 2^(n/D) words, each of load n | cheap resolutions | none |
| 4.2 insertion and bound D | t ∈ [0, 1]; o = 0, S = {o, (1, 0)}, x = (2, 0), y = (0, 3) | d(a, ∗) ≤ t·d, d(∗, b) ≤ (1 − t)·d and the triangle inequality give equalities; 1 ≤ 2 + √13 + 3 ≈ 8.606 | holds | none |
| 5.1 | t = 0; wire with ends (0,0)/(2,0) and (0,0)/(0,2), t = 1/2 | both sides H(T; x); √2 ≤ 2 | holds | none |
| 5.2 | S = {a}; S = ∅; unit square; star tree on a triangle and its centre | 0 = 0 (Tau Ceti `intrinsicVolume 1` is 0 in dimension 0 and on a point of a line); 2; 1 + 1/√3 ≈ 1.577 against 3/2 | consistent with SpectralPointsOfPlacedTensors §8.3 | none |
| 5.3(b), (c) | a = 1; a = 1/2 on a wire | fraction 1 − a between u and 0: (1 − a)‖u‖ and a‖u‖; D_a q on a wire is a⁻¹‖au − av‖ = ‖u − v‖ | holds in any normed space | none |
| 6.1 Checks | two points; unit square with a = 2; three points with the cut {x} | F = 2, a = ℓ; √2 and 2^(√2/2) ≈ 1.633 ≤ 2; values a, a, 0 | hold | none |
| 6.2(d) | unit square | √2 ≈ 1.414 > 1 = 1 | non-tree at the crossing pairing | none |
| `HasExactResolutionMod` against the library's `Resolution` | dimensions at each party | crossing 2^w, square tensor 2^(u+v); floor w/D; tables bounded by 2^w | same statement up to index encoding | none |
| `softMax`, `IsLocalPrice.map_sum` | m = 0; all entries ⊥; a site of dimension 0 | ⊥ on both sides | consistent | none |

Declarations of `Suggested.lean` (18 definitions and structures, 7 theorems), each compared with its elaborated type: `IsNonzero`, `label`, `pad`, `moveSites`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `firstIntrinsicVolume`, `IsGeometricPrice`, `HasCheapResolutions` agree with the bodies in the Lean files of ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors at their heads (`label` generalised to a type with 0 and 1, as the README says); `pad` and `moveSites` drop `[Field K]` (and `[DecidableEq X]`), which their bodies do not use. `crossingTensor`, `squareTensor`, `HasExactResolutionMod` are this roadmap's (3.1). The seven theorems carry every hypothesis of their README statements: `hm : 2 ≤ m` (3.3); `Convex ℝ C` and a price system on the subtype (5.2); `[Fact p.Prime]`, `2 ≤ S.card` (6.3); `[DecidableEq K]` for the trivial absolute value (6.4(b)); none lost a section binder. I ran no Lean.

## Verified sound

- Declarations read: 25 of 25. Targets read: 22 of 22 sections, and the one supplier addition.
- Headline theorems: no exact resolution modulo m (stated, `not_hasExactResolutionMod`); planar dual-test prices in characteristic p and over every field (not statable; named in the module docstring with the missing carrier, the grouping of legs); shared-bit price V₁ on convex sets (stated); minimal dual-test prices are geometric (not statable, named); the every-field statements 6.4(b), (c), (d), (f) (stated); the equivalence of the five forms (not statable, named). No statable headline is absent and none is forced through a stand-in.
- Locators verified: 27 library modules opened for the declarations the README names (Flavor, Near, Soup, Host, GrammarKnit, GrammarSpec, PatchSpec, PatchCrossing, Disk, DiskSpec, SeparatorSpec, SeparatorGraded, SeparatorConstruction, SeparatorMeso, MesoSpec, Scale, PatchPolygon, PatchDecoder, Final, Exact, NoPatch, NonTree, Spec, Existence, Cube/Geodesic, Shear, TensorPrice/Basic), and 5 manuscript locators (OAI26TCD Definition 2.18 and Theorem 2.20, printed p. 15; OAI26 Theorem 1.1, p. 2, Theorem 1.2, p. 3, the definition of a spectral space, p. 8). The route of 3.2 agrees step by step with `depth_lemma`, `straighten` and `impossible` (constants C + 8, 2D, J = N² + 1, depth 64·J·N⁴ + 1, M = 1).
- Checks tested: 56 (all of the README's and the three of the addition); none false, none vacuous.
- Sibling citations checked: 51 rows above; all exist and state what is used. Pinned declarations opened: `Submodule.exists_dual_map_eq_bot_of_notMem` (projective quotient, as the README says), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `zorn_ge₀` (generated as the dual of `zorn_le₀`), `ZMod.castHom`, `AbsoluteValue.trivial`, `TauCeti.intrinsicVolume`, `TauCeti.asymptoticSpectrum`, `TauCeti.CoordTensor.restrictLE`.
- The addition: 9.4 is the next free id of Layer 9 of ArithmeticTensorPrices on main and is named nowhere in that README; the statement is general (any field, any pseudometric space), is stated in no roadmap on main or at an open head, and follows from the sections its needs line cites; it carries no record line and no gap; the supplier's Layer 9 has no Lean statements, so none is owed.
- Ownership: searched the roadmaps on main and at the open heads for exact resolutions modulo m, the residue reading, the shared-bit formula on convex sets and the every-field statements; no other owner. ArithmeticTensorPricesPartII states 6.4(c) and (f) in characteristic 0 only and says it does not claim positive characteristic; its Lean names of those two statements live in its own namespace. The design of GaussianModelsFromPlanarPrices (later in the merge order, on the board) writes the route of 5.1 again for its valuations and cites ArithmeticTensorPrices §9.4: it should cite 5.1 and 5.2 here when it is packaged, and must not add 9.4 a second time.
- Policy: `theorem` only, no `set_option`, no `#eval` or `#check`, no machine path, no pull-request number or process word in the README, the Lean file or the addition.

## Not verifiable

- The library's proofs themselves (the assembly steps behind 2.2, 2.3 and 2.4): the cache holds text, nothing was built; the README says the library is machine-written and unrefereed.
- The route outlines of 2.2(a)–(d), (f) and of 2.3(c) against DiskRouting, SeparatorTree, DiskPanel, SeparatorNumeric, PatchCut and PatchDecoder beyond the declarations named: only the statements and the constants were compared.
- HostSimulate, GrammarStep, PhaseA and PhaseBOutput: the four `stepFlavor` declarations were confirmed by their use in NoPatch.lean (`no_patch`), not opened.

## Source issues

- none

## For the human reviewers

- Licence: `HasExactResolutionMod` in `Suggested.lean` has the quantifier shape of `Resolution` in openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/Exact.lean (Apache-2.0 per `sources.toml`); names, binders and carriers differ.
- Sections 1.3, 1.4, 5.3, 5.4 and 6.2–6.4 have routes written in the roadmap and no locator into either formal development; 5.1 and 5.2 are in OAI26 (Corollary 3.4, Theorem 5.3) though the README does not cite them there (C03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0614ba5486fdae0f2c80eeebd5c57707b780c41a", "job": "RT-PlanarPricesInPositiveCharacteristic~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
