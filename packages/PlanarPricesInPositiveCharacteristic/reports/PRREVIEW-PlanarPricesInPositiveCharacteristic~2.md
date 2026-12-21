# Review of PlanarPricesInPositiveCharacteristic (pull request #7654 at 36ed10d)
**Verdict:** accepted

**Summary.** Accepted: the incorrect nearness threshold has been repaired, and the full review found no remaining blocking defect. The earlier downstream-ownership correction and supplier dependency note are also repaired; there are no new small corrections or format notes. Scope is covered by the maintainers' decision on the OpenAI formal development; no further scope or licence question is raised for human reviewers.

## Verified sound

Previous R01 — repaired. The Check of 2.1, line 138, now says “On integers, ε-nearness modulo m is congruence for every 0 ≤ ε < 1”. Its new boundary example has 7 − 2 − 3·2 = −1 at ε = 1, without congruence.

Previous C01 — repaired. The downstream paragraph, line 604, now says “With 6.1, 6.2(c) at K = 𝔽̄_p gives that roadmap the passage”; ownership of the passage remains here, rather than being attributed to an unavailable consumer section.

Previous N01 — repaired. ArithmeticTensorPrices Layer 9 now adds, at line 698, “9.4 uses 8.1–8.4, 9.3 and SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1.” Those are the inputs of the new section.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: bits and labels | two sites distance g; q = 1, 2 | g·log₂1 = 0; g·log₂2 = g | consistent | none |
| 1.1 dual tests | K = ℚ, c = 1, t = (1,0), Q = {(1,5)} | integral f, abs(fᵢ) ≤ 2 and f₁+5f₂=0 force f=0; t ∉ span Q | number-field exclusion needed | none |
| 1.1 exact spans | K = 𝔽₃, same t and Q; b < 0 | f=(1,1): f(Q)=0, f(t)=1; floor(2^b)=0, span(∅)={0} | consistent | none |
| 1.2 price systems and pull-backs | two sites distance ℓ; constant pull-back | summands e₀⊗e₀, e₁⊗e₁ cost 0; sum costs ℓ; constant pull-back costs 0 | consistent | none |
| 1.3 converse outside number fields | flattening cut {1,2} on four sites | pairing sums 0, 2, 2; maximum attained twice | consistent with tree-like price | none |
| 1.4 local-price conversion | two sites width g; width 0 | soft_g(0,0)=g=F(E_ab(2)); soft₀(0,0)=0 | zero-width branch retained | none |
| 2.1 residue reading | e=0, e=1; m=2,3 | cash values 1,0; host pins 0; kit equation a−a′=mz | matches Flavor, Soup, GrammarKnit | none |
| 2.1 nearness, repaired Check | 7,1 and 7,2 modulo 3; ε=3/4,1,−1/10 | residual minima 0,1; near pairs respectively yes/no, yes/yes, no/no | sharp threshold 1 | repaired R01 |
| 2.2 area convention | triangle (0,0),(1,0),(0,1), reversed | roadmap signed area 1,−1; source Disk.area 1,−1; ordinary area 1/2 | doubled-area convention agrees | none |
| 2.2(a)–(f) certificate budgets | M=0, b=1; Q=2a | naming 2^10; panel 3^1000; separator 1025^(32768a)(8a+1) on both sides | matches source specifications | none |
| 2.2(g) mesoscopic budgets | T=1, gap=10^900 | 2·10^900+1 ≤ 10^902; 10^902+2 ≤ 10^905; 45056·10^905+10^902+3 ≤ 10^950 | stated bounds hold | none |
| 2.3 polygon energy | N=5, cyclic sites 0,1,2,3, unit strand weights | diagonal potentials 6,6; side potentials 4,4,4,6; energy 36→18, drop 18≥3 | sign and uncrossing agree | none |
| 2.3 thinness and masks | C=100, w≥1; m=3; d=2 | (2C+100)w+2=300w+2≤302w; 3≤2²; two bits give four pieces | budget and residue expansion agree | none |
| 2.4 residue inputs | Phase A and Phase B at m=2 | respective errors 1/4 and 1/4; composed error 1/2 | source hypotheses resolve through 2.2 | none |
| 2.5 patch obstruction | m=1,2,3,6 | min_z abs(1−mz)=0,1,1,1; allowed error 1/2 | m≥2 essential | none |
| 3.1 exact and cheap resolutions | D=1; m=1; w=7,D=2 | binor has 2^w terms; empty sum works mod 1; floor bound 8 versus 2^3.5≈11.31 | eventual quantifiers retained | none |
| 3.1 prime reduction | one-bit crossing over ℤ, reduced modulo 2,3,5 | all 16 coordinates agree with binor: four ones, twelve zeros | reduction preserves coefficients | none |
| 3.2 exact implies patch | K=1,w=1000,D=3; w=17 | N=4,J=17,k=58; 9+166=175≤333; depth 278529; energy bound 139264 | source budgets agree | none |
| 3.3; not_hasExactResolutionMod | m=1 versus m=2,6 | m=1: empty resolution; m≥2: diagonal residual ≥1>1/2 | modulus hypothesis retained | none |
| 4.1 non-tree criterion | square; cut price | square pairing sums 2√2≈2.828,2,2; cut sums 0,2,2 | separates non-tree and tree cases | none |
| 4.2 passage to plane | S={(0,0),(1,0)}, x=(2,0), y=(0,3) | retraction distance 1≤2+√13+3≈8.606; square converse 2√2>2 | domination and converse agree | none |
| 4.3 positive-characteristic existence | 𝔽₂→𝔽₂(t), 𝔽₃→𝔽̄₃ | embeddings take 0↦0,1↦1; square pairing remains 2√2>2 | no good-prime restriction | none |
| 5.1 joint convexity | wire endpoints (2,0),(0,2), midpoint; t=0 | √2≤(2+2)/2=2; endpoint gives H(T;x)=H(T;x) | direction and endpoint agree | none |
| 5.2; sharedBitPrice_eq_firstIntrinsicVolume | unit square; equilateral triangle; regular tetrahedron | V₁=2,3/2,≈1.82452034; star-with-centre value 1+1/√3≈1.57735≠3/2 | wrong tree model excluded | none |
| 5.3 minimality and dilation | right triangle; a=1/2 and a=1 | V₁=(2+√2)/2≈1.7071→0.85355; a⁻¹ times dilated wire value equals original length | normalization agrees | none |
| 5.4 geometric prices | wire E_ab(q), unit square label, dilation 3 | prices ℓ·log₂q,2·log₂q; dilation triples each; entry-size width 0 fails at square | width and homogeneity both needed | none |
| 6.1 five forms | two sites length ℓ; unit-square diagonal | a=ℓ>0; square a=2 and F=2^(√2/2)≈1.63253; a·log₂F=√2 | scale matches (P′) | none |
| 6.2 prime-characteristic consequences | normalized unit square; right triangle | pairing sums √2,1,1; triangle V₁≈1.7071 lies between √2 and 2 | criterion and positive scale agree | none |
| 6.3 planar forms hold | p=2,3; square | both residue obstructions give residual ≥1>1/2; Euclidean pairing 2√2>2 | no exceptional prime | none |
| 6.4(b); exists_isGeometricPrice | K=ℚ,𝔽₂; two-site cut model | local law g=soft_g(0,0); scalar nonzero has trivial size 1 and log₂1=0 | characteristic split covers every field | none |
| 6.4(c); exists_priceSystem_sharedBitPrice_eq | ∅, singleton, unit square | δ=0,0,2; V₁=0,0,2; diameter-only candidate gives √2≠2 | universal shared-bit clause supplied by 5.2 | none |
| 6.4(d); exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist | two sites at distance ℓ; unit square | ℓ·log₂2=ℓ; 2·log₂(2^(√2/2))=√2 | nonempty scale, correct normalization | none |
| 6.4(f); not_hasCheapResolutions | K=ℚ,𝔽₂,𝔽₃; unit-square spectrum | normalized pairing √2>1=1 in every case | every-field conclusion matches README | none |
| Supplier ArithmeticTensorPrices 9.4 | E_ab(2),0 at g>0; distance 0; all-zero family | wrong extension g·log₂3≠g; correct soft_g(g,−∞)=g; soft₀(0,0)=0; all-zero value −∞ | zero and degenerate cases agree | none |
| Lean label, pad, moveSites | empty support, singleton, two-site q=2; identity reindexing | label values 1,1, diagonal (1,0,0,1); padding and reindexing preserve coefficients | definitions determine intended tensors | none |
| Lean softMax, block family | two zero-valued blocks; zero tensor; overlapping supports | soft₂(0,0)=2; soft₀(0,0)=0; all-bottom→bottom; shared nonzero index violates block condition | zero conventions agree | none |
| Lean integral/flexible/local price | trivial value on 0,1; rank-one matrix and I₂ | absolute values 0,1≤1; cut prices 0,g; tensor product I₂⊗I₂ costs 2g | native carriers and laws agree | none |
| Lean firstIntrinsicVolume | empty set, point, unit segment, unit square | ranks 0,0,1,2; V₁=0,0,1,2 | ambient span causes no boundary mismatch | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes (#6991) | yes | c-short entries, dual tests at precision c and entropy b |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | laws, transaction law, wire pseudometric |
| 1.2 | SpectralPointsOfPlacedTensors §§1.2–1.4, 4.1, 5.1 | yes (#6836 at ccb2323) | yes | labels, restriction calculus, prices, price systems |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | asymptotic spans, separation |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes | yes | sum law on subsets |
| 1.4 | ArithmeticTensorPrices §§8.4, 9.4 | yes (main; 9.4 added here) | yes | local price at a width, soft law |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | definitions read at m |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps, darts, area identity, slabs, derivability |
| 2.3 | ArithmeticTensorPrices §5.1 | yes | yes | square terms as contractions of four tables |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | patches, partition functions |
| 2.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | inputs (a), (c)–(e) in the dyadic reading |
| 2.5 | ArithmeticTensorPricesPartII §8.1 | yes | yes | the diagonal argument |
| 3.1 | ArithmeticTensorPrices §5.1 | yes | yes | tables and loads |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1, 9.2 | yes | yes | X_w, cheap resolutions |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | patch rule |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | yes | yes | resolution of X_w |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | separation 8.4(b) |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes | yes | four-point criterion |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | 6.2(a) tensor-free metric theorem; insertion and compactness 8.4(c) |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | change of field 8.4(c) |
| 5.1 | ArithmeticTensorPrices §9.4 | yes (added here) | yes | local price at width δ, δ({a, b}) = d(a, b) |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes | yes | nonarchimedean v at a width function; trivial v qualifies |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | yes | yes | consequence of 8.3 needs law (i), supplied by 5.1 |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | compactness 8.4(c), colocation 8.4(a) |
| 5.4 | ArithmeticTensorPrices §8.5 | yes | yes | geometric price |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | yes | yes | 9.3(b)–(d) |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | pull-back to corners |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | yes | yes | finite models 5.2 |
| 6.1 | AsymptoticSpectra §3.1 | yes (main) | yes | spectral points |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | yes | yes | 9.2(b) wire values; 9.3(b)–(d) |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes | yes | V₁(S) ≥ diam S from 8.1 |
| 6.3, second route | ArithmeticTensorPricesPartII §§2.3, 9.2 | yes | yes | residue transfer and arithmetic geometric price |
| 6.3, second route | ArithmeticTensorPrices §9.3 | yes | yes | geometric price excludes cheap resolutions |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | yes | yes | 8.4(d) and 9.3 in characteristic 0 only, as used |
| 6.4 | ArithmeticTensorPrices §9.3 | yes | yes | (b)–(d) |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | yes | yes | criterion |
| ArithmeticTensorPrices §9.4 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | yes | yes | Kronecker grouping, 1.4(c), normalisation, padding |

Headline coverage: the README's obstruction (3.3), convex shared-bit identity (5.2), geometric-price existence, planar price-system existence, finite planar spectral points and universal crossing obstruction (6.4) are the six Lean theorems. The dual-test existence and minimality results (4.3, 5.4), and five-form equivalence (6.1), are explicitly named in the module docstring with the missing grouping/dual-test carriers; no substitute proposition is inserted.

Downstream use: (P′)_p, named in the overview and downstream paragraph, 6 clauses: finite planar S, #S≥2 → Mathlib `Finset`, `EuclideanSpace`; spectral point over K → AsymptoticSpectra §3.1 and `TauCeti.asymptoticSpectrum`; wire → SpectralPointsOfPlacedTensors §1.2 and `label`; scale V₁ → SpectralPointsOfPlacedTensors §8.1 and `firstIntrinsicVolume`; positive scale → V₁≥diam>0 in that supplier section; existence → 6.2(c), 6.3, 6.4(d). The Lean theorem `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` elaborates with precisely these data.

Downstream use: the planar price system named for RankTestsAndBlockApproximation, 4 clauses: price-system carrier → SpectralPointsOfPlacedTensors §5.1; Euclidean wires → its wire field; universal shared-bit equality → 5.2; existence over every field → 6.4(c), using 6.2 in characteristic p and ArithmeticTensorPricesPartII §8.4(d) in characteristic zero. The Lean existential and `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` together state both clauses of 6.4(c).

Downstream use: the shared-bit identity named for GaussianModelsFromPlanarPrices, 5 clauses: real inner product space → Mathlib `InnerProductSpace`; convex subset → `Convex`; price system on its subtype → SpectralPointsOfPlacedTensors §5.1; joint convexity → 5.1 via ArithmeticTensorPrices §9.4 and ArithmeticTensorPricesPartII §1.1; equality with V₁ → 5.2 via SpectralPointsOfPlacedTensors §8.3. The subtype and its embedding into E occur explicitly in the elaborated Lean signature.

- Source sample: all 15 requested sections checked; the three without external locators, 5.4, 6.3 and 6.4, checked through their stated suppliers and routes. OAI26lib specifications and assembly statements, OAI26's six numbered locators, and OAI26TCD Definition 2.18/Theorem 2.20 were opened; the latter's algebraic-closure bar was verified on printed page 15.
- Pinned Mathlib declarations opened (6): `Mathlib/LinearAlgebra/Dual/Lemmas.lean:351`, `Mathlib/Topology/Compactness/Compact.lean:314`, `Mathlib/Order/Zorn.lean:112`, `Mathlib/Data/ZMod/Basic.lean:330`, `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127`, `Mathlib/NumberTheory/NumberField/Basic.lean:47`.
- Pinned Tau Ceti definitions opened (3): `TauCeti/LinearAlgebra/CoordTensor/Basic.lean:251`, `TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32`, `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109`; object searches found no existing price-system or headline theorem replacing a target here.
- Supplier citations: 37 rows above, including the added §9.4 and the alternative route; SpectralPointsOfPlacedTensors resolved at #6836, ccb2323, ArithmeticTensorPricesPartII at #6991, ArithmeticTensorPrices and AsymptoticSpectra on main.
- Lean signatures: all 24 checked with `#check @name`; the two omitted algebraic binders belong to coefficient reindexing definitions and are unnecessary. The six theorems retain their needed hypotheses; neither reported citation-name lead is missing from this namespace.
- Elaboration: the original `Suggested.lean` and the signature/probe copy both exit 0 with only six `sorry` warnings. None of the six headlines closes with `simp`, `rfl` or `infer_instance`; the library near-matches supply no one-lemma proof.
- Automatic checks: all passed, including targeted build, dependency, section and supplier-gap checks. No failed check was set aside. The PR adds this roadmap; no old section is removed or fingerprint classification required; its description includes §9.4 and the dependency sentence; no other folder changes.
- Ownership and form: the closest roadmaps and matching board designs were read; `core = true` is appropriate. The source-derived mathematical existence statements introduce no executable algorithm, copied source passage, sorry-filled data or option override.

Dependency check output:

```text
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #5447, #7134), GaussianModelsFromPlanarPricesPartII (#7258), ComparisonSortingAndSelection and BilinearComplexityAndBorderRank (main), and the matching board designs. Owners: dual-test prices and wire laws, ArithmeticTensorPricesPartII; price systems, V₁ characterisation and crossing criterion, SpectralPointsOfPlacedTensors; local/geometric prices and the new converse, ArithmeticTensorPrices §9.4. The unrelated sorting and bilinear-complexity roadmaps share no target. The later GaussianModelsFromPlanarPrices design contains the real-inner-product-space specialisations of 5.1–5.2 and plans the same supplier converse; ownership of the general statements is expressly placed here at README line 635, with the converse in ArithmeticTensorPrices, so those later specialisations can cite these owners. No dependency is taken on that later design.

Source independence: 18 passages compared across 3 sources, including five additional passages outside the seeded sample; no copied expression identified. Largest share: OAI26lib, 39 of 47 distinct module/numbered-text locators (counting a module once). Its module arrangement, and the manuscripts' contents, were compared with the layers: no one-to-one expository sequence. Layers 2–3 combine specifications and assembly modules; 2.5 → 3.3 → 4.3 is forced by the stated needs, while Layers 1, 5 and 6 supply comparisons and consequences.

Research link: OpenAI (2026), OAI26 Theorems 1.1–1.2, claims Euclidean spectral geometry over fields. OAI26TCD Theorem 2.20 uses its planar spectral input toward the Tate conjecture for divisors. This roadmap supplies the positive-characteristic planar input through the formal development, independently of those manuscript proofs; evidence is the README and both source texts.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers publication, personal-mathematics and importance/fit for openai/math's tensor geometry. Field: mathematics. FF/Exact and FF/Existence carry the targets; the sources are OpenAI's unrefereed development and preprints, not CBirkbeck's. The lowest rung uses pinned coordinate tensors, spectra and intrinsic volumes.

## Not verifiable

- OAI26lib was checked as source text, including specifications and assembly hypotheses, but was not rebuilt against its own toolchain; this review does not certify every imported proof.

## Source issues

- none

## For the human reviewers

- none
