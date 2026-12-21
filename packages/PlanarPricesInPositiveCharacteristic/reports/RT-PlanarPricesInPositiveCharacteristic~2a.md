<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7909294685 -->
Red team round 2 pass a (claude) of 38ef51b

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 16 locator lines; contents compared with OAI26lib (a code repository: its folder SpectralPrices, modules NoPatch, Exact, NonTree, Existence, Spec) and with the section order of OAI26: independent. Layers 2 → 3 → 4 share the library's import order because 3.3 needs 2.5 and 4.3 needs 3.3; Layers 1, 5 and 6 have no counterpart there.

**Research link:** 3.3 and 4.3 are `impossible` and `Existence` of the OpenAI formal library (2026), used there for rank tests over function fields; 6.1 gives the planar input, Theorem 2.20, of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026); 5.2 is Theorem 5.3 of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026). Rests on the texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries the headlines (library modules Exact, Spec, Existence; OAI26 Theorems 1.1, 5.3; OAI26TCD Theorem 2.20; unrefereed, read in the cache). Field: mathematics (asymptotic spectra of tensors). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and one format note, neither blocking. Every earlier remark of round 1 is repaired at this head or settled with a reason that holds, and no repair introduced an error. The whole of `packages/PlanarPricesInPositiveCharacteristic/README.md`, `Suggested.lean` and the supplier addition `additions/price-systems-are-local-prices.md` were read again in full; the supplier sections were opened at main (ArithmeticTensorPrices at 0cd4930, AsymptoticSpectra under `Completed/`) and at the open heads (ArithmeticTensorPricesPartII at 571f6d5, SpectralPointsOfPlacedTensors at 811058e); the library modules behind Layers 2–4 and the manuscript locators were opened in the cached texts.

Source independence: 10 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 16 locator lines; contents compared with OAI26lib (a code repository: its folder SpectralPrices, modules NoPatch, Exact, NonTree, Existence, Spec) and with the section order of OAI26: independent. Layers 2 → 3 → 4 share the library's import order because 3.3 needs 2.5 and 4.3 needs 3.3; Layers 1, 5 and 6 have no counterpart there.

Research link: 3.3 and 4.3 are `impossible` and `Existence` of the OpenAI formal library (2026), used there for rank tests over function fields; 6.1 gives the planar input, Theorem 2.20, of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026); 5.2 is Theorem 5.3 of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026). Rests on the texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries the headlines (library modules Exact, Spec, Existence; OAI26 Theorems 1.1, 5.3; OAI26TCD Theorem 2.20; unrefereed, read in the cache). Field: mathematics (asymptotic spectra of tensors). No cited author matches the pull request's author.

## Round 1 remarks at this head

Round 1 had no finding; its small corrections and format notes are checked one by one.

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a C01, pass b C02: the Lean statement of (P′)_p is an instance of 6.4(d) | repaired | `Suggested.lean` has six theorems and no `exists_spectralPoint_scale_mul_logb_eq_dist`; module docstring: "`(P′)_p` is `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` at the algebraic closure of `𝔽_p`, with `a = V₁(S)`, which is positive as `V₁(S) ≥ diam S > 0`"; README 6.3 and Conventions, "Formal statements", say the same. Positivity recomputed: at x ≠ y, V₁(S)·log₂ F(E_xy(2)) = ‖x − y‖ > 0 and 1 ≤ F(E_xy(2)) ≤ 2. |
| pass a C02, pass b C01: 6.4 uses 6.3 | repaired | Needs of 6.4: "4.3, 5.2, 5.4, 6.2, 6.3; …"; the Layer 6 Dependencies sentence lists 6.3. No cycle: 6.3 needs 4.3 and 6.1 only. |
| pass a C03: 5.1 and 5.2 are in OAI26 | repaired | 5.1: "OAI26, Proposition 3.3 (p. 14), with one endpoint choice for all the legs, and Corollary 3.4 (p. 15)"; 5.2: "OAI26, Theorem 5.3 (p. 25)". Opened: Proposition 3.3 at OAI26 line 608 under the running head of p. 14, Corollary 3.4 at line 678 (p. 15), Theorem 5.3 at line 1139 (p. 25); its W is normalised so that a segment has its own length (line 1124), so W = V₁. |
| pass a N01, pass b C03: sections with no locator | repaired | Conventions, "Sources and route detail": "The sections with no locator, 1.3, 1.4, 5.3, 5.4, 6.2, 6.3 and 6.4, cite no source for their statements". The list is exact: every other section has a Locator line. |
| pass a N02: possessive citations of ArithmeticTensorPricesPartII | repaired | "Two routes": "ArithmeticTensorPricesPartII §9.2(b)", "ArithmeticTensorPricesPartII §2.3(b)"; second route of 6.3 likewise. |
| pass a N03, pass b N01: Checks cite sections not on the needs lines | settled (applied differently) | Conventions: "a section cited only in a Check, or only in a second route (3.3, 6.3), is named where it is used and not on the Needs line". The reason given (a needs line is read as a prerequisite of the proof) holds; second routes are in the Dependencies paragraphs of Layers 3 and 6. |
| pass a N04: the addition's needs line; citing §9.4 on the needs lines of 1.4 and 5.1 | first part repaired, second settled | The unit's line reads "8.1–8.4, 9.3; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1". The needs lines of 1.4 and 5.1 keep "ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)" until the unit is on main; the routes, the Dependencies paragraphs and the supplier contract cite §9.4. The reason holds: main has no §9.4 yet, and Layer 9 on main ends at 9.3. |
| pass b C04: the count Check of 3.2 used a k the route never produces | repaired | "At K = 1 (N = 4, J = 17), w = 1000 and D = 3: k = ⌊1000/17⌋ = 58, and ⌊58/6⌋ + ⌊1000/6⌋ = 9 + 166 = 175 ≤ 333". Recomputed: 17·58 = 986, 9 + 166 = 175, ⌊1000/3⌋ = 333. |
| pass b C05: RankTestsAndBlockApproximation is not a consumer | repaired | Its sentence now ends the bullet "Roadmaps that could cite this one" and says that roadmap keeps the planar hypothesis. |
| pass b N02: two library paths | repaired | 4.2 and 4.3 write both paths from `lean/OAI`. |
| pass b N03: the library's area is twice the signed area | repaired | Check "Areas at one vertex" of 2.2 ends with that sentence; all statements of 2.2 are homogeneous in the area. |
| pass b N04: docstring of `exists_priceSystem_sharedBitPrice_eq` | repaired | "README 6.4(c), for one price system: … by the second clause of 6.4(c) (README 5.2 with `C = ℝ²`)". |

No repair introduced an error: the deleted theorem is named nowhere in the README or the Lean file; the two imports removed with it are used by nothing left (`ZMod` and the casts of `HasExactResolutionMod` come through the remaining imports, and the file is reported to elaborate with six `sorry` warnings).

## C01 — The manifest records citations at 6.1, 6.3 and 6.4 that the README does not make

`sources.toml` gives `cited_for` of OAI26lib and of OAI26TCD the entry "6.3", and that of OAI26 the entries "6.1" and "6.4". The README says the opposite: Conventions, "Sources and route detail" (line 24), lists 6.3 and 6.4 among the sections that cite no source, neither has a locator line, and the locator of 6.1 (line 509) names OAI26TCD and OAI26lib only; OAI26 is compared with 6.1 and 6.4 in the paragraph "Comparison with the manuscripts", not cited there. A reader who checks the manifest against the sections looks for three citations that are not in the text. Remove "6.3" from the two lists and "6.1", "6.4" from the third; the `version_note` of OAI26 already records the comparison.

## N01 — The route of 5.3(a) bounds only nonempty chains

`zorn_ge₀` asks for a lower bound in P of every chain, the empty one included, and the intersection lemma the route cites needs a nonempty family. One clause ("the empty chain is bounded by any member of P, which is nonempty by hypothesis") closes it.

## Dependency and section checks

```
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. SpectralPointsOfPlacedTensors (510), ArithmeticTensorPrices (511) and ArithmeticTensorPricesPartII (512) precede this roadmap (514) in the merge order; AsymptoticSpectra is a completed roadmap on main. The two roadmaps that are still pull requests each add a new folder.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | c-short elements (all elements outside number fields), dual tests with Q "in the placement of t", asymptotic spans |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes | laws; sum law of (a), which at #J = 2 gives the constant w_p(S); "asymptotically below" over all maps to finite nonempty sets |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | open head 811058e | yes | grouped tensors; price on at least two parties with a sum constant; price system with (i), (ii) and 0 at zero tensors |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | transaction law |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | open head | yes | products group up to ≈; ≈-invariance; sum bound max + δ(S)·log₂ m for δ(S) > 0; extensionality |
| 1.4 | ArithmeticTensorPrices §8.4 | main | yes | width functions, local prices |
| 1.4 | ArithmeticTensorPrices Layer 9 (the unit 9.4) | the addition of this package | yes | 9.4 is the next free id of Layer 9 on main and is named nowhere in that README |
| 2.1, 2.2, 2.4, 2.5 | ArithmeticTensorPricesPartII §8.1 | open head | yes | scales, hosts, soups, nearness modulo 2, patch rule, kits, compression; maps, darts, stubs, area identity, derivability; inputs (a), (c), (d), (e); "scales with arbitrarily large T" in step 2 of its route |
| 2.3 | ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1 | main; open head | yes | square term as a contraction of four tables; patches and partition functions |
| 3.1 | ArithmeticTensorPrices §5.1; SpectralPointsOfPlacedTensors §§9.1, 9.2 | main; open head | yes | X_w, Y₁, Y₂ over every commutative ring, the 2^w-term resolution; cheap resolutions with the real exponent w/D |
| 3.2 | ArithmeticTensorPricesPartII §8.1; SpectralPointsOfPlacedTensors §9.1 | open head | yes | patch rule with its windows for L, H > 2M |
| 4.1 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | open head | yes | (b) for finite nonempty S and finite live sets; normalisation for δ > 0; diam ≤ δ; the criterion with relabelling |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | open head | yes | 6.2(a) with its four properties of the class; 8.4(a) wire laws; 8.4(c) compactness and insertion with two left inverses on finite nonempty sets |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (c) change of field along an embedding |
| 5.1 | ArithmeticTensorPrices Layer 9 (the unit 9.4); ArithmeticTensorPricesPartII §1.1 | the addition; open head | yes | 1.1 is for nonzero T, legs of dimension ≥ 2, any nonarchimedean absolute value and any width function |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | open head | yes | 8.3 states the consequence for price systems given joint convexity (i) |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a) colocation, (c) compactness |
| 5.4 | ArithmeticTensorPrices §8.5 | main | yes | geometric price: local at V₁ and positively homogeneous |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2; AsymptoticSpectra §3.1 | main; open heads; `Completed/` | yes | 9.3(b)–(c); finite models; spectral points of restriction |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3; SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | main; open head | yes | 9.2(b), 9.3(b)–(d) |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2 | open heads; main | yes | 8.4(d) and 9.3 are for characteristic 0, as used |
| second routes of 3.3, 6.3 | ArithmeticTensorPricesPartII §§2.3(b), 9.2(b); ArithmeticTensorPrices §9.3(b)–(d) | open head; main | yes | 9.2(b) has the product formula at the identity; 2.3(b) takes any surjection of O_K onto a field, here ℤ → 𝔽_p |
| addition 9.4 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | open head | yes | 1.4(c) on a nonempty party type; 4.2 for δ·log₂ Φ and for δ = 0 |

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 span criterion | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | f integral, abs ≤ 2, f₁ + 5f₂ = 0 forces f = 0; over 𝔽₃ (1, 5) = (1, 2), f = (1, 1) gives 0 and pairs to 1 with t; 2^b < 1 gives Q = ∅ | hypothesis needed, statement holds | none |
| 1.2(a) | a = b; triangle | all legs at one site: 0; E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) by equating the two indices at b | holds | none |
| 1.2 API | c = 0; constant g; live sets under g | zero function meets all four laws; all legs at one site: 0; grouping is a bijection of coordinates, so nonzero stays nonzero | holds | none |
| 1.3 step 2 | X empty or one point; x without legs; δ(S₀) = 0; a word with a zero factor | p = 0; S₀ taken with two points; p(x) = 0 ≤ max; the word is 0 and is dropped | holds | none |
| 1.4 and addition 9.4, direct-sum law | m = 0; all members zero; a zero member with value 0 instead of −∞; a site of S without legs; δ(S) = 0 | −∞ on both sides; −∞ on both; g against g·log₂ 3 ≈ 1.585·g; at most one member nonzero and Σ T_i ≈ ⊕ T_i still holds; sum nonzero exactly when a member is, law is the maximum | holds only with −∞ at zero, as stated | none |
| addition 9.4, step 3 | coordinate x of Σ T_i with all x_s used by T_i | image coordinate (ΣT_j)(x) = T_i(x), the other T_j vanishing at x by disjointness; unused indices go to 0 | Σ T_i ≈ ⊕ T_i | none |
| 2.1 against the library | `cash`, `modulus`, `Expands`, `Near` | 1 at e = 0 and 0 otherwise; m; "every e_i = 0 and congruence in ZMod m"; abs(x − y − m·z) ≤ ε | the five clauses are the library's | none |
| 2.1 Checks | pins (0, 1); 7, 1 and 7, 2 modulo 3 | 1/2 against 0; 7 − 1 − 6 = 0; 5 − 3z ∈ {…, −1, 2, 5, …} | hold | none |
| 2.2 Check, one vertex | pairings 01/23 and 02/13 | edge vectors x, −x, y, −y: area 0; x, y, −x, −y: x₁y₂ − x₂y₁; on x₁ = y₁ = 0 it vanishes; on one form's kernel t(αy₂ − βx₂) ≠ 0 | limited by 0, respectively by 2 and not by 1 | none |
| 2.2(e), (f), (g) constants | a = 0, 1; grades | K = 1 and 9·1025^32768 (Q = 2a, b = 8a, 4096·8 = 32768); k_n^32 = B(10^24·32^(n+1)) = k_(n+1); 2^(k_n + k_0) ≤ 2^(k_(n+1)) | consistent | none |
| 2.3(e) energy drop | gaps g₁ = b − a, g₂ = c − b, g₃ = d − c, general N | p(a,c) + p(b,d) − p(a,b) − p(c,d) = 2g₂(N − g₁ − g₂ − g₃); − p(b,c) − p(a,d) = 2g₁g₃; both ≥ 2 since d ≤ N − 1; N = 5: 4 and 2 | drop ≥ u + v + (k − u − v) = k | none |
| 2.3(d) | m residues as m digits | τ ≡ Σ over m digit positions of Σ_i g_i·M(x, i); 302w ≤ 1000w | m ≤ 2^d pieces | none |
| 2.5 last step | m = 1, 2; z = 0, 1 | m = 1: abs(1 − 1) = 0; m ≥ 2: abs(1 − m·z) ≥ 1 > 1/2 | m ≥ 2 needed and assumed | none |
| 3.1(b) | w ≥ 2D; w = 7, D = 2; lifting | w/(2D) ≤ w/D − 1 < ⌊w/D⌋; 2^(7/4) ≈ 3.36 ≤ 8; entries in {0, …, p − 1} ≤ 2^w once 2^w ≥ p | holds | none |
| 3.2 against `depth_lemma`, `straighten`, `impossible` | constants | C + 4·1 + 4, denominator 2D, J = N² + 1, depth 32N⁴·2J + 1, M = 1, 2^w ≤ 2^(2w); w ≤ 2J·⌊w/J⌋ for w ≥ J | the route is the library's | none |
| `HasExactResolutionMod` against `Resolution` | m = 0, 1; w = 0 | m = 0 is exact equality over ℤ, m = 1 trivial, both excluded by `2 ≤ m`; `npowRec 0` is the unit tensor | same statement up to the encoding of indices | none |
| 4.1(b) | ε = 1/D | at most 2^(n/D) words, each a restriction of a product of n factors Y₁, Y₂: load n | cheap resolutions | none |
| 4.2 | insertion at t; bound D at o = 0, S = {o, (1, 0)}, x = (2, 0), y = (0, 3) | q(E_a∗) ≤ t·d(a, b), q(E_∗b) ≤ (1 − t)·d(a, b), equalities by the triangle inequality; 1 ≤ 2 + √13 + 3 ≈ 8.606; r is the identity on S | holds | none |
| 5.1 | t = 0; x_i = z_i; T = 0 | both sides H(T; x); δ({a}) = 0 = d(a, a); 0 ≤ 0 | holds | none |
| 5.2 | S = ∅, a point, a segment C; two legs at one site | `intrinsicVolume 1` is 0 in dimension 0 (1 > finrank) and on a point of a line (coefficient of r⁰ in 2r); on a segment diam ≤ δ ≤ tree length = diam; dimension 4 with support (0,0), (1,1) | consistent | none |
| 5.3(b), (c) | a = 1; a = 1/2 | fraction 1 − a between u and 0; D_a q on a wire a⁻¹‖au − av‖ = ‖u − v‖; D_a p ≤ p and minimality give equality; a > 1 by 1/a | holds in every real normed space | none |
| 6.1 | two points; unit square with a = 2; flattening rank on three points | F = 2, a = ℓ; √2 and 2^(√2/2) ≈ 1.633 ≤ 2; a, a, 0 | Checks hold; a ≥ diam S since F(E(2)) ≤ 2 | none |
| 6.4(c), (d) Lean | S = ∅, one point, unit square | 0 = 0, 0 = 0, 2 = 2; side 2·log₂ √2 = 1 | true as typed | none |
| 4.2 Check, three sites | points x, y, z, z | sums d(x,y), d(x,z) + d(y,z) twice: no violation by the triangle inequality | a violation needs four distinct sites | none |

Declarations of `Suggested.lean` (18 definitions and structures, 6 theorems), each compared with its elaborated type and its README statement: none lost a binder a statement needs (`pad` and `moveSites` do not use `[Field K]`; their types say so). I ran no Lean.

## Verified sound

- Declarations read: 24 of 24. Targets read: 22 of 22 sections and the supplier addition.
- Headline theorems: no exact resolution modulo m (stated, `not_hasExactResolutionMod`); planar dual-test prices in characteristic p and over every field (not statable: the transaction law needs the grouping of legs, which the pinned `CoordTensor` file does not have; named in the module docstring); shared-bit price V₁ on convex sets (stated); minimal dual-test prices are geometric (not statable, named); 6.4(b), (c), (d), (f) (stated); the equivalence of the five forms (not statable through (P_L)_p, named). No statable headline is absent and none is forced through a stand-in. No declaration is padding: every definition is used by a stated theorem.
- Locators verified: 9 library modules opened at commit 25d68c0 (Exact, NoPatch, NonTree, Spec, Existence, Flavor, Near, PatchSpec, Final) for 2.1, 2.5, 3.1–3.3, 4.1 and 4.3, and 8 manuscript locators (OAI26 Theorem 1.1, p. 2; Theorem 1.2, p. 3; the definition of a spectral space, p. 8; Proposition 3.3, p. 14; Corollary 3.4, p. 15; Theorem 5.3, p. 25; OAI26TCD Definition 2.18 and Theorem 2.20, p. 15), each page read from the running head.
- Checks tested: 56 (53 of the README, 3 of the unit); none false, none vacuous.
- Sibling citations checked: the rows above; every cited section exists and states what is used.
- Pinned declarations opened: `Submodule.exists_dual_map_eq_bot_of_notMem` (projective quotient), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `zorn_ge₀` (the dual of `zorn_le₀`), `ZMod.castHom`, `AbsoluteValue.trivial`, `TauCeti.intrinsicVolume`, `TauCeti.asymptoticSpectrum`, `TauCeti.CoordTensor.restrictLE` (over a commutative semiring). The pinned Tau Ceti has none of the price notions restated in the Lean file.
- The addition: it belongs to Layer 9 of ArithmeticTensorPrices (it is the converse of its 9.3(b)), is stated for any field and any pseudometric space, is stated in no roadmap on main or at an open head, follows from the sections its needs line cites, carries no record line and no gap, and Layer 9 has no statement in that roadmap's Lean file, so no declaration is owed.
- Ownership: searched the roadmaps on main and at the open heads for exact resolutions modulo m, the residue reading and this roadmap's name: no match. ArithmeticTensorPricesPartII lists geometric prices and the crossing tensor in positive characteristic as owned by no roadmap, so there is no second owner; its two Lean names shared with this file are in its own namespace. 2.2 and 2.3 are stated here with the sentence saying that they belong with ArithmeticTensorPricesPartII §8.1, which is still a pull request.
- Policy: `theorem` only; no `set_option`, `#eval` or `#check`; no machine path, pull-request number or process word in the README, the Lean file or the unit.

## Not verifiable

- The library's proofs behind 2.2, 2.3 and 2.4 (the assembly steps): text only, nothing built; the README says the library is machine-written and unrefereed.
- The route outlines of 2.2 and of 2.3(a)–(c), (e), (f) beyond the declarations opened: the modules Disk, DiskSpec, SeparatorSpec, MesoSpec, PatchPolygon, PatchUncross and the others named in those locators were not opened in this pass.
- `shear_hard` in the library's Rectangles/Shear.lean (locator of 4.3): not opened.
- The elaboration of `Suggested.lean`: not run here.

## Source issues

- none

## For the human reviewers

- Licence: `HasExactResolutionMod` in `Suggested.lean` has the quantifier shape of `Resolution` in openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/Exact.lean (Apache-2.0 per `sources.toml`); names, binders and carriers differ.
- Sections 1.3, 1.4, 5.3, 5.4 and 6.2–6.4 have statements and routes written in the roadmap with no locator into the OpenAI collection; their conclusions over every field are claimed by OAI26 Theorem 1.1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "38ef51b3a0918c1d5a0489ec4649199a64ed9966", "job": "RT-PlanarPricesInPositiveCharacteristic~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
