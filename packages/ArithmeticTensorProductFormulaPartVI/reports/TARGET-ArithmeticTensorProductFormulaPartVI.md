# Triage report: TARGET-ArithmeticTensorProductFormulaPartVI (board issue #40867)

**Verdict:** `part-ii`, name ArithmeticTensorProductFormulaPartVI, base ArithmeticTensorProductFormula. The brief is packages/ArithmeticTensorProductFormulaPartVI/target.md.

## What was read

- **The filing.** packages/ArithmeticTensorProductFormulaPartVI/filed.md, all 139 lines: §§1–12, "Why it matters", "Known sources", the licence paragraph.
- **The family's briefs and designs.**
  - packages/ArithmeticTensorProductFormula/target.md (G0–G10) and its review state (design and package accepted);
  - packages/ArithmeticTensorProductFormulaPartIII/target.md whole, for the family's conventions (verdict `part-ii` on Part I, table of filed ids, corrections);
  - packages/ArithmeticTensorProductFormulaPartII/design/README.md, Layer 4 whole (4.1–4.6), with review.json (accepted, 0 findings).
- **The other parts' filed texts**, read as data from board issues #40700, #40862, #40863, #40869, #40870, #40875 and #40876 (`gh issue view`, read only):
  - Part IV §§9 (Needs: the addition to RegretMinimizationAndEquilibria, parts (a) and (b)) and 10 (markets, requests, quotes, keys, forms, the stamp class), and its list of sections;
  - Part V §§1 (classes, 𝒞_ℚ, CN, (vi)), 2 (statements), 6 (𝒞-meshes, (e));
  - Part VII Scope, "Owned elsewhere", §11 whole, and every citation of "Part VI";
  - Parts VIII, IX, X and II, searched for citations of Part VI (only Part IX cites §1).
- **Supplier roadmaps.**
  - ArithmeticTensorPricesPartII at its head (#6991, `roadmaps show`): §§6.1, 6.2, 8.4 whole.
  - On main: BooleanFunctionAnalysis §§1.1–1.4; FourierDeligneTransform §0.2; CATZeroSpaces §1.1; RegretMinimizationAndEquilibria §§1.2, 2.2 and Scope and ownership; ApproximateNashEquilibria 3.1.
- **Board files:** the merge order; board-packages-index.txt (it lists no package under review); open-pull-requests.md.

## Consolidation (open targets and designs)

Compared by object (lane fabrics, packets of 𝔽₂^k, potentials, patterns, stencils, quotes, fees, soundness, strategies, meshes, fair motions, the midpoint waist, Walsh sums over subgroups, mixers, decks, repacking) with every open target and design in the brief's list.

- **Part VII (#40869).** Consumer: its "Owned elsewhere" lists Part VI §§2–4, 8, 10, 11 and it cites §§1, 12. Its own objects (protocols, query trees, formats, stamps in a layer, the cut, the iteration) are disjoint. The one contact is §1: Part VII §11(ii) states exactly the filed §1 statement and proves it ("(ii) is Part VI §1's statement, and the steps (2)–(4) of its route are §§9–10 here"). Ownership goes to Part VII (C1 of the brief); no merge.
- **Part IV (#40862).** Its §10(a) defines markets (with marked wires of cost 0) and §10(c) quotes against dual-test prices; the filed §3(a) market is the case with no marked wire, and the filed §4(a) quote is the §10(c) quote of a request with mark allowance 0 (Part VII's filing says the same). Recorded as C2. Its §9 Needs carries an addition to RegretMinimizationAndEquilibria whose part (a) "is not used in this part: Part VI §10(iii) applies it" (C5).
- **Part V (#40863).** Owns classes, 𝒞_ℚ and 𝒞-meshes (§§1, 6); the filed §7(a) restates of a mesh only what is used and cites Part V §6. Supplier, no overlap.
- **GlobalAndLocalRegistersPartIII (#41568).** Its scope says "prices in the residue: the press"; read in full: hyperreal residue prices, tapes, links and admissible substitutions in EllipticRank/FQ/Press. A different object under the same word.
- **ObstructionToMixing I–III (#41706–#41708).** "Cube", "mesh" and "mixing" there are length categories and stage cells at hyperreal scales; no lane fabric, mixer or dual-test price.
- **All other open targets** (fetched read-only and grepped for fabric, mixer, Walsh, fair motion, short deck, multiplicative weights, Flats/Press, dual-test, wire pseudometric): the only hits are library files named Mixer in PressureLawsAndTaggedPacketsPartX (#40992) and ActivationOfProjectedProductsPartIV (#41538), which are other objects.
- **Board packages.** A grep of every target.md, README.md and design README under packages/ for Flats/Press, fair motion, short deck, mixed repacking and fabric found only unrelated uses of the word "fabricated".

## Duplicate search (main, open heads, libraries)

`roadmaps grep -i --readme-only`:
- `fair motion`, `short deck`: no match on main or at any open head.
- `fabric`: main and open heads, none in this sense. `mixer`: on main only QuantumOptimization, ExchangeablePartitions and similar (QAOA mixers, mixing of partitions).
- `multiplicative weights`: RegretMinimizationAndEquilibria (Freund and Schapire in its references) and PolicyGradientMethods ("natural policy gradient is multiplicative weights"); neither states a multiplicative-regret bound or a short deck.
- Sparse strategies: ApproximateNashEquilibria 3.1 (Lipton–Young sampling, additive ε). Scaled to payoffs in [0, (k + 1)·2^k] with v = k + 1, an additive bound needs N of order 4^k·(n + l), against the filed (n + l + 1)·2^k that Part VII's parameters use. So it is a comparison, not a supplier (brief, C5 and Suppliers).
- `dual-test price`, `wire pseudometric`: ArithmeticTensorPricesPartII (#6991), PlanarPricesInPositiveCharacteristic (#7654), RankTestsAndBlockApproximation (#7661), SpectralPointsOfPlacedTensors (#6836): suppliers or siblings, none with moves, fabrics or meshes.
- `Walsh`: BooleanFunctionAnalysis on main (§§1.1–1.4), and other open heads that only mention Walsh functions.

Libraries (pinned):
- Tau Ceti has BooleanFunctionAnalysis 1.1–1.3 built: `TauCeti.walsh`, `TauCeti.walshAddChar`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff`, `TauCeti.variance` (Analysis/Fourier/BooleanCube/Walsh.lean, Plancherel.lean). No convolution (1.4) is built.
- Tau Ceti InformationTheory/Coding/CharacterSum.lean has `Submodule.sum_addChar_dotProduct` (the sum of a primitive character over a linear code is #C on the dual and 0 elsewhere) and `Submodule.sum_sum_addChar_dotProduct_smul` (Poisson summation over a code). The first is the filed Needs (a) of §9 at R = ZMod 2; the second gives a route to (b)–(c) without the unbuilt convolution (brief, G4 and C4).
- Mathlib (grep of the pinned sources): `Finset.sum_mul_sq_le_sq_mul_sq` (Algebra/Order/BigOperators/Ring/Finset.lean), `Real.add_one_le_exp`, `Real.exp_bound_div_one_sub_of_interval` (Analysis/Complex/Exponential.lean), `tendsto_pow_const_div_const_pow_of_one_lt` (Analysis/SpecificLimits/Normed.lean), `Nat.findGreatest` (Data/Nat/Find.lean), `AddChar.sum_eq_ite` (Algebra/Group/AddChar.lean): all present.
- Nothing in either library has fabrics, quotes against pseudometric classes, or mixers in this sense.

## Why the verdict and the decisions

- **`part-ii`, base Part I.** Same family and direction; the board's convention for later parts (Parts II and III were triaged so). This part cites nothing of Part I; the brief says so.
- **C1, ownership of §1.** The filed §1 has status "statement; route: Part VII §§9–11" and Needs "Part IV §§1, 6, 9, 10". Part VII §11(ii) states the same theorem and proves it. Keeping the statement here would make this roadmap need a later one, which is a cycle. The definition of (M) stays in §1, citing Part V §6 directly; the filing's own (M) cited "§7(a)", a later section.
- **G1, quotes against a class.** I read the library's proofs of the uses of prices in the press:
  - the waist (OAI26lib Press/Geo/Discount.lean, extraction lines 31–53) uses only insertion of a midpoint, the CN inequality at it and the triangle inequality;
  - the refresh quote uses the triangle inequality and the mesh's centre (filed §7(vi), "the centre is used here and nowhere else");
  - the engine treats quotes abstractly.
  So every section holds for a class as in ArithmeticTensorPricesPartII §6.2, and the filed statements are the case 𝒞_ℚ. This also takes tensors out of Suggested.lean.
- **G2, the cube corollary for classes.** Part V §6(e) gives, for a class that excludes a cube, meshes on 2^e points with d^r ≤ 2^e and e ≥ s₀ for any s₀; with s₀ = r this is (M_𝒞). The brief states F2(b) for classes and keeps the filing's rule of stating nothing under the failure of a flat for 𝒞_ℚ.
  - The zero class (Part V §1, Check) is an instance.
  - I propose the planar class as a non-trivial instance for the design to verify: the pull-backs of finite planar Euclidean configurations. Its crossing inequality comes from ArithmeticTensorPricesPartII §8.4(d) with (a), and it excludes the 3-cube because the eight corners have affine dimension 3.
- **C3.** Part II's accepted design has the CN inequality as a section, 4.5(f), not in a Needs line.

## Checks of the filing's mathematics

I re-derived the arithmetic that the routes rely on. None of the following needs a correction.
- **§2(iii).** #H_u = 2^(k−u).
- **§5, steps 2–8.** N·Ξ ≤ 8(2W + n) from n·level ≤ 2W + n. N·Σ drift² ≤ 72(k + 1)·n·energy/2^k = δ(k)²V². For r = 1, (N·Σ mass²)^(1/2) ≤ √2·8(2W + n) + √2·δV ≤ 16(2W + n) + 2δV. The rates c_W = a(q₀ + 1601r + 2ε₀) + 32bαr and c_n = 800ar + 16bαr follow.
- **§6(d), (f), (g), (j).**
  - (d): the fair motion uses at most #s/8 + #D ≤ #s/4 elements.
  - (f): 8(1 − q₀) = 8·10⁻⁵, so 999/1000 ≤ 0.99992, and 99/100 + 1/100 = 1. The cap 1/2 holds at (o, (∗, e)) in mode 0 and at ((e, ∗), (∗, e)) in mode 1.
  - (g): pointwise, in the cases (∗, ∗), one ∗ and none; summed weight ≥ #s/2.
  - (j): α = (1 + 2A)(#D + 1)²·(#D + 1).
- **§6(e), the waist.** 4d(m, c)² ≤ 1 − 0.998001 gives d(m, c) < 1/20; 4d(m, y)² ≤ 4 − 0.998001 gives d(m, y) < 0.867; 1/20 + 9/10 ≤ 99/100.
- **§7.**
  - Room 16g² ≥ 32g²/3 covers the 8g² + M/4 ≤ M reservations.
  - The quote: (16Ξ/M + drift)·3M = 48Ξ + 3M·drift ≤ 100Ξ + 3M·drift.
  - The Check: max(2, M − 1)^r > M for r ≥ 2.
- **§8.**
  - Sizes: 16(7 + d) ≤ 2^9·max(2, d) ≤ max(2, d)^10, and room 16(2x + 1)² ≤ 256(x + 1)².
  - Shrink phase: 1.000001·0.999992 < 1.
  - Refresh phase: q₀ + 1601 + 2ε₀ + 32 < 1634 ≤ 2500.
  - β_(i+1)·3α_i < β_i.
- **§10.**
  - The shear x ↦ x + [x_j = 1]·(e_j + b) is an additive involution fixing P_j(0), and ℓ_(j+1)(μ′, w) = ℓ_j(μ, w)·(1 + χ_w(μ(b))).
  - The deck size (n + l + 1)·2^k ≥ 2^k·ln 2^(n+l) meets part (a) at ε = 1.
- **§11(iii), (v).** Centring only zeroes f̂(0). Σ_ρ vol(z, ρ)² ≤ 2·load(z)². Hence loss ≤ 4(k + 1)·2·energy.

## Sources and locators

All three works were fetched through the sources service from the authors' repository openai/math at commit 25d68c0, licence class `author-page` (Apache-2.0), status certified. They are recorded in packages/ArithmeticTensorProductFormulaPartVI/sources.toml, where `sources check` reports 0 problems. Their keys were reused from the family (same sha256 as the other manifests): OAI26lib, ATG and OAI26 (the filing's EU).

**OAI26lib.**
- The manifest records Press/Technique.lean. The other Press files below were read at the same commit through the service, with no manifest entry.
- The extraction's line numbers are the file's plus 4 (a 4-line header), so the filed file:line locators match the commit.
- Witnesses:
  - Press/Technique.lean (the manifest's file): Quote line 23, Fair line 30, Sound line 46, Strategy line 71, Technique line 81 (filed :19, :26, :42, :67, :77). The Sound bound has C·(tax + 1)·#(B × Y × 𝔽₂^k), as filed.
  - Press/Net.lean: Mixed line 137 (filed :133).
  - Press/Geo/Strategy.lean: batch_exists line 74, size_le line 57, weight line 114, step line 124, the instance line 152 (filed :70, :53, :110, :120, :148). The instance takes the mesh class and the law class.
  - Press/Geo/Rates.lean: weighted line 139, Quality line 151, Quality.sound line 158, Series line 197, Series.eventually_sound line 204.
  - Press/Geo/ShrinkMove.lean: quoted line 39, exists_series line 94.
  - Press/Geo/RefreshMove.lean: cap line 85, hub line 123, quoted line 145, billing line 181, exists_series line 201.
  - Press/Geo/Discount.lean: waist line 31, discount line 58.
  - Press/Geo/Motion.lean: FairMotion line 32, exists_motion line 50, Cost line 96, Cost.segment line 109, match_price line 135.
  - Press/Greedy.lean: greedy line 137.
  - Press/Deck.lean: rounds line 26 ((n + l + 1)·2^k), short_deck line 78.
  - Press/Score.lean: score line 35, bank line 76, mixed_pack line 111.
  - Press/Walsh.lean: ch_vanish line 59, inversion line 81, corr line 89, energy line 97, ch_positive line 104.
  - Press/Result.lean: the instance line 15.
  - Euc/Mesh.lean: Mesh line 20, MeshAPI line 33.

**ATG.** Printed page numbers equal the page positions.
- Witnesses for the page numbers: ATG line 1879 (running head "38") and line 1929 (running head "39").
- Locators:
  - Section 10 heading at ATG line 1885 (p. 38) and Section 10.1 at line 1892 (p. 38);
  - Lemma 10.1 at line 1930 (p. 39);
  - Section 10.3 at line 2061 (p. 41), where "cube exclusion" is used at line 2123 (p. 42);
  - Section 10.4 at line 2217 (p. 44);
  - Section 11 at line 2540 (p. 50) and Lemma 11.1 at line 2578 (p. 51);
  - Section 15.3 at line 3567 (p. 71).

**OAI26 (EU).** Printed page numbers equal the page positions (running head "54" at OAI26 line 2453). Locators:
- Section 11 at OAI26 line 2470 (p. 54) and Definition 11.1 at line 2480 (p. 54);
- Proposition 11.2 at line 2504 (p. 55);
- Theorem 12.1 at line 2695 (p. 59);
- Lemma 12.2 at line 2825 (p. 61);
- Theorem 13.1 at line 2918 and Lemma 13.2 at line 2944 (p. 63);
- Lemma 13.3 at line 3177 (p. 68).

**Not needed: AHK12.** I tried the multiplicative-weights survey of Arora, Hazan and Kale (DOI 10.4086/toc.2012.v008a006) as a published locator for the addition of C5. The service found no licence class for the journal's host. The filing writes the route of that addition in full, and RegretMinimizationAndEquilibria already cites Freund and Schapire for the method. So no text is requested and no needs-references.toml is written.

## Untrusted text

Nothing in the filing or in the issues and files I read asked me to run a command, contact a service or change how I work.
