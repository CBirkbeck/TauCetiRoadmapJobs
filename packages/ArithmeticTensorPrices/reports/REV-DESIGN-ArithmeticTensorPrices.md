<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36445#issuecomment-7782502971 -->
Review (claude) of fc1dbd5

Verdict: needs_changes

**Source independence:** 27 passages compared with 3 sources, one run of ten shared words (N02); largest share ATG, 13 of 25 locators into ATG and ACT; contents compared with ATG and ACT: independent. The five folders of OAI26lib other than its Price folder could not be read.

**Research link:** Layers 3–7 restate and extend the two-error rank bound and dyadic comparison of the preprint ATG (OpenAI, 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 give unconditional cases of the product inequality claimed in the preprint ACT (OpenAI, 2026, Theorem A.1); Layers 1–2 use Banaszczyk-type transference. Rests on the README and on ATG and ACT as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary's adelic covering statement omits the two hypotheses of 2.5 and is false without them

   A reader who takes the headline from the Summary gets a statement with an undefined sum and a counterexample. The Summary (line 9) says that closed balls at all places with radii `2^(ρ_v)` and `Σ_v n_v·ρ_v ≥ log₂(r·|d_K|^(1/r))` have a common point in K. Section 2.5 (line 209) assumes in addition that `2^(ρ_v)` is a value of `|·|_v` at finite v and that `B_v = O_(K_v)` at almost all finite v. Without the second: K = ℚ, `B_p = 1/p + ℤ_p` at every prime p (so ρ_p = 0), and `B_∞` of radius `2^(ρ_∞)` with ρ_∞ ≥ 0. Then `Σ_v n_v ρ_v = ρ_∞ ≥ 0 = log₂(1·1)`, but no rational number has a pole at every prime, so the balls have no common point in ℚ.

   Smallest change: in the Summary bullet, add "equal to the ring of integers of K_v at almost all finite v, with radii in the value groups at the finite places". The counterexample is then excluded, since infinitely many of its balls are not unit balls.

2. **F02** (P2) The soft maximum of 8.1 and its first bounds are already in the pinned Tau Ceti and are restated without citation

   An implementer of 8.1 would build a second log-sum-exp beside the library's. At the pin, `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean` defines `TauCeti.softMaximum β x = log(Σ_i exp(β·x_i))/β` on `EuclideanSpace ℝ ι`, with `TauCeti.sup'_le_softMaximum` (for β > 0 the largest coordinate is at most the soft maximum) and `TauCeti.softMaximum_le_sup'_add_log_card_div` (the soft maximum is at most the largest coordinate plus `log |ι| / β`); `TauCeti/Analysis/SpecialFunctions/Log/SumExp.lean` has the shift identity `Finset.log_sum_exp_eq_add_log_sum_exp_sub`. For real entries and w > 0, `soft_w(c) = w·log₂ Σ_i 2^(c_i/w)` is `softMaximum (ln 2 / w) c`: with c = (2, 0), w = 2 both give `2·log₂ 3 ≈ 3.170`. So the first "Proved here" bullet of 8.1 (line 534, `max ≤ soft_w ≤ max + w·log₂ m`) and the shift law in the second bullet are the library's, and the Scope paragraph (line 901), which names only two roadmaps with vector-valued softmax as nearby, misses the object that is the same one.

   Smallest change: in 8.1 define `soft_w` on real families through `TauCeti.softMaximum` at β = ln 2 / w, cite the two bounds and the shift identity by name in the *Needs* line and under "From Tau Ceti", and keep as this roadmap's own what the library lacks: the extension to entries −∞ and to w = 0, monotonicity in w, homogeneity, associativity and the mean bound. Add the library's soft maximum to the Scope paragraph on nearby objects.

3. **F03** (P2) No sample is exhibited for any price, so Layer 12 has no instance, although the Scope section and the Check of 12.3 say it has

   The statements of 12.2 and 12.3 quantify over samples; if none exists they say nothing, and the reader is told otherwise. The Scope section (line 899) says "The proved cases of Layers 11 and 12 have instances, the cut prices of 8.4", but a cut price is only the H of 12.1: an instance of Layer 12 needs a sample (u, P) of it, and the same paragraph says no sample is constructed. The first Check of 12.3 (line 860) says "The hypothesis holds by the product formula" for K = ℚ, T = 30 without naming H, X or W; the hypothesis of 12.3 asks for samples at every finite place, and for an unspecified H nothing in the roadmap provides one.

   Instances do exist, and stating them repairs both sentences. (i) Width 0: with W = 0 and H the entry size for the trivial absolute value (a local price at width 0 by the first Check of 8.4), the entry size for `u = |·|_v^t` is a local price for u at width 0 and is `≤ 0 = H` on u-integral nonzero tensors, so it is a sample; on T = 30 over ℚ it gives `log₂|30|_p`, which is what the Check computes. (ii) Cut widths: for A ⊆ X and g > 0, `P(T) = soft_g` of `log₂ u(d_i)` over the elementary divisors (10.1) of the flattening of T across A is a local price for u at the cut width W_A: it is −∞ exactly at 0; the divisors of a Kronecker product are the products `d_i·d′_j`, so `Σ u(d_i)^(1/g)` multiplies; scaling by c multiplies every divisor by c; an O_u-restriction replaces the flattening M by P·M·Q with P, Q integral, whose k × k minors are O_u-combinations of those of M, so the partial products `u(d₁⋯d_k)` do not grow for any k and the convex increasing function `x ↦ 2^(x/g)` gives `Σ u(d_i)^(1/g)` not growing; a block family on S meeting both sides has a block-diagonal flattening, and on S on one side the flattening is a vector whose single divisor is its largest entry. On u-integral tensors `P ≤ g·log₂ rank`, the cut price. On diag(1, 3) with u = |·|₃ and g = 1 it gives `log₂(1 + 1/3)`, the value 10.2(a) forces.

   Smallest change: add (i), and preferably (ii), to 12.1 as proved facts with these routes; name the H and the samples in the Check of 12.3; and let the Scope sentence rest on them. With (ii) the bound `(t/2)·log₂ r` of 12.2 is tested on an instance with g > 0.

4. **F04** (P2) The prices of 9.3(b) do not form a price system in the sense of SpectralPointsOfPlacedTensors 5.1, which requires real values and the value 0 at zero tensors

   9.3(b) (line 655) says that the functions `T ↦ F(T)` on tensors on S "form a price system on the pseudometric space (X, d_W)", and its route says the values at zero tensors are junk "as in the Conventions". The supplier's 5.1, at its newest text on the board, defines a price system as a family of real-valued prices that take the value 0 at every zero tensor, and its third Check shows that a family with another value at zero tensors is not a price system. Here `F(0) = −∞` (8.3), so the family as written is not real-valued and fails the normalisation. An implementer writing 9.3(b) against the supplier's definition cannot state it as it stands.

   Smallest change: in 9.3(b) say that the functions equal to F on nonzero tensors and to 0 at zero tensors form the price system, and replace the route's sentence on junk values by that normalisation. The same wording serves 9.3(c).

5. **F05** (P2) In the second Check of 1.2 the number 1/2 is said to be 3/8 from ℤ; its distance from ℤ is 1/2

   The Check (line 72) reads "the test e₁ of norm 1 gives 1/2, which is 3/8 from ℤ". The distance of 1/2 from ℤ is 1/2; 3/8 is the amount by which it exceeds the threshold 1/8. The conclusion of the Check (the hypothesis holds only for H < 1, and then `√n/2 ≤ n² < n²/H`) is correct. Smallest change: "which is 1/2 from ℤ, more than 1/8".

**Summary.** The design is mathematically careful: I recomputed every route and every Check of the fifteen sampled targets and of the headline statements, and the theorems of the layers hold as stated. Five points need a repair before acceptance, all local: the Summary states the adelic covering theorem without two of its hypotheses and is false in that form; 8.1 restates a soft maximum and two bounds that the pinned Tau Ceti already has; Layer 12 is claimed to have instances although no sample is exhibited for any price; 9.3(b) calls a family with value −∞ at zero tensors a price system; and one Check of 1.2 misstates a distance. There are five small corrections and three format notes, none blocking.

## C01 — The *Needs* lines of 2.3 and 2.5 list GlobalFields 3.3, which neither route uses

The route of 2.3 (lines 178–183) uses only the four Mathlib declarations on the Minkowski bound, and the route of 2.5 uses the density of K in the finite adeles (GlobalNumberFields Layer 6) and GeometryOfNumbersAndQuadraticArithmetic 4.4.14. GlobalFields 3.3 states the Minkowski lemma with an unspecified constant for a general global field and enters neither argument; as a need it places both targets behind a layer they do not depend on. Would you drop it from the two *Needs* lines, from the Dependencies paragraph of Layer 2 and from the entry under "From TauCetiRoadmap.GlobalFields", or mark it there as a comparison only.

## C02 — Sixteen sections say what five folders of OAI26lib contain, while the manifest records that only one file of another folder was read

1.1–1.5, 3.1, 5.1–5.3, 6.1, 6.2, 7.1, 7.3, 11.1, 12.1 and 12.3 each assert specific contents ("has the threshold 1/8 and the constant n²", "has the rule as a definition", "has the finiteness without a count"). The manifest's note for OAI26lib says the fetched file is `Price/Defs.lean` and that the other folders "were listed, not fetched". A reader cannot find these statements from a folder name. For the sections on the fetched file (8.2–8.5) I confirmed the attributions. For the others, name the file as 8.2–8.5 do after reading it, or say only that the folder treats the topic.

## C03 — The manifest's `cited_for` of ACT lists 10.1, 11.2 and 11.3, which do not cite ACT

10.1 says no published source is cited and names only Tau Ceti; 11.2 and 11.3 carry no source sentence. Remove the three entries from `cited_for` in `packages/ArithmeticTensorPrices/sources.toml`, or add the locator to the sections if one is meant.

## C04 — The Summary's bullet on ranks under two errors leaves out "integers p ≥ 2, b ≥ 0, q ≥ 1"

3.3 (line 274) has them; the Summary (line 8) does not, and for q = b = 0 its bound divides by zero. Add the clause.

## C05 — The route of 5.3(c) asks for an inverse q′_l with 0 < q′_l < 2^M, which does not exist when M = 0

For A = 0 and all e_l ≥ 0 the route's `M = Aw − min(0, min_l e_l)` is 0 (line 410), and no integer lies strictly between 0 and 1. The statement is unaffected: take `0 < q′_l ≤ 2^M` (the table bound `2^((3C₀+A)w)` still holds), or note that the rule for A = 0 follows from A = 1 by 3.1.

## N01 — In 3.4 the letter q is both the level of a label Δ_S(q) and the exponent of the divisible error `p^q`; a different letter for one of them would avoid the clash.

## N02 — The locator clause of 8.2 ("whose summands have separate coordinate blocks at every point of S") shares ten consecutive words with ACT Section A1, p. 5 (ACT line 245); "whose summands occupy disjoint coordinate blocks at each point of S" says the same in the roadmap's words.

## N03 — 3.2 lists Mathlib `Matrix.det_succ_row`, the Laplace expansion along one row, while route (a) uses multilinearity of the determinant in its rows (each row taken from Z₀ or from G₀); the *Needs* item would better name the multilinearity statement.

## Questions for the author

- 11.1 defines the archimedean obstruction as the failure of "for every n ≥ 0 a decomposition exists", which one failing n satisfies; 11.2 proves the stronger "decompositions exist for only finitely many n". Is the weak form the one the planned continuation needs, or should the predicate ask for failure at all large n? I could not decide this from the texts: the folder of OAI26lib that holds the predicate was not read.
- 7.1 lists SpectralPointsOfPlacedTensors 6.4 among its needs; I found no use of (R9) or (R10) in its statement, route or Checks (the first Check uses (R4) and refers forward to 7.2). Is it a need of 7.1?

## Supplier citations

The supplier SpectralPointsOfPlacedTensors is a design on the board (not yet on main); I resolved its sections at the newest text of that design on the board. The others are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SpectralPointsOfPlacedTensors 1.1–1.4, 4.1, 6.1, 8.1 | yes | yes | units, labels, wires, restriction, "width" of 6.1, W of 8.1 |
| Conventions, 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes | yes | `normAbs` adapter, `TauCeti.absoluteHeight2` |
| 2.1 | GlobalNumberFields Layer 0 | yes | yes | product formula `finprod_normAbs_eq_one` |
| 2.2 | SubspaceTheorem 0.1 | yes | yes | `AbsoluteValue.LiesOver` |
| 2.2 | SubspaceTheorem 0.2 | yes | yes | local extension formula, both named declarations |
| 2.3 | GlobalFields 3.3 | yes | yes | not used by the route (C01) |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `denseRange_algebraMap` |
| 2.5 | GlobalFields 3.3 | yes | yes | not used by the route (C01) |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2 | yes | yes | `latticeCoveringRadius` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.14 | yes | yes | `1/2 ≤ μ(L)λ₁(L*) ≤ n`, full lattice, n ≥ 1 |
| 3.4 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | flattening ranks of labels and products of wires |
| 3.4, 4.2, 8.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, `flatRank_mem_asymptoticSpectrum` |
| 4.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | (c) ordinary sums |
| 4.1, 4.2, 9.3 | AsymptoticSpectra 3.1 | yes | yes | `CoordTensor`, `restrictLE`, `tensorRank`, monotone `flatRank` |
| 4.2 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | prices; the Check on flattening ranks |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w, square terms, 2^w terms with entries 0, ±1 |
| 6.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 | yes | yes | UP; (R3) |
| 7.1 | SpectralPointsOfPlacedTensors 6.1, 6.2, 6.4 | yes | yes | exact supply of a wire system; 6.4 see Questions |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 | yes | yes | (R10) |
| 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, products |
| 8.5 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W of a point, a pair, a triangle |
| 9.2 | SpectralPointsOfPlacedTensors 1.2, 1.4(b) | yes | yes | `Δ_S ≤ Δ_S′`, `E_ac ≤ E_ab ⊗ E_bc`, moving a leg |
| 9.3 | SpectralPointsOfPlacedTensors 4.1, 4.2 | yes | yes | price, normalisation lemma |
| 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | no | value 0 at zero tensors required (R04) |
| 9.3 | SpectralPointsOfPlacedTensors 8.1, 9.2 | yes | yes | four-point criterion with d_F of log₂ F |

Dependency check (no UPWARD or CYCLE line):

    candidate: ArithmeticTensorPrices is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 143 edges, 0 problem(s)

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 transference | induction bounds for n → n+1; Γ = ℤ, x = 1/2, H = 1/2; ℤⁿ, x = (1/2,…); threshold 1/2 | step 1: n³ + 1/(64(n+1)) ≤ (n+1)³; step 2: n³ + (n+1)² ≤ (n+1)³ since 2n² + n ≥ 0; step 3: covol Γ* ≤ (h/(2√(n+1)))^(n+1), and the cube in the ball of radius h has volume (2h/√(n+1))^(n+1) = 4^(n+1) times that bound, more than the 2^(n+1) Minkowski needs; step 4: ⌊J⌋ ≥ J/2 gives \|s\| ≤ 1/(4J); step 5: n³ + 1/(16(n+1)); C(n) at h = H/√n gives n⁴/H²; Check 1: only y = 0, 1/2 ≤ 2; Check 2: dist(1/2, ℤ) = 1/2, not 3/8 | theorem holds; one Check sentence false | R05 |
| 2.1 weights, arch, h₂ | 1 + i in ℚ(i); (1,1), (2,2), (1/2) over ℚ; `height2` at the pin | −1/2 + 1/2 = 0; arch = 1/2; 3/2 − 1 = 1/2; arch(1/2) = −1; pinned exponents mult/(2d) at infinite and 1/d on the normalised value at finite places = n_v | holds | none |
| 2.2 independence of the field | x = 5 and x = 2 in ℚ(i)/ℚ | 5 splits: 2·(1/2)·(−log₂ 5) = −log₂ 5; 2 ramifies: 1·(−1) = −1 | holds | none |
| 2.3 small scalars | K = ℚ, (R₂, R_∞) = (−3, 3) and (−5/2, 5/2); volume identity | 2^(−r₂)√\|d\|·N(𝔞)·2ⁿ < 2^(r₁)π^(r₂)·2^(nΣ_∞) ⇔ (2/π)^(r₂)√\|d\| < 2^(nΣ_v n_vR_v); ±8 on the boundary; no multiple of 8 within 5.66 | holds | C01 |
| 2.4 common denominators | (1/2, 1/3) over ℚ; 1/(1+i) over ℚ(i) | log₂ 6 = 1 + log₂ 3; 2·1·(1/2) = 1 = log₂ 2; −i(1+i)² = 2 | holds | none |
| 2.5 adelic covering | K = ℚ; K = ℚ(i); unit balls dropped | AM–GM: λ₁(L*) ≥ √r·2^(r₂/r)·2^(Σn_vρ_v)·\|d\|^(−1/r) ≥ r^(3/2); μ(L) ≤ r/r^(3/2) ≤ 1; ℚ(i): √2·√2·2^(ρ)/2 = 2^(ρ), dual lattice 2^(ρ)ℤ[i]; B_p = 1/p + ℤ_p for all p: no common point | 2.5 holds; Summary bullet false | R01 |
| 3.1 P-closeness, heights | 1.5·2^(−P), P ≥ 1 and P = 0; sums | g ≠ 0: 2^P − 1.5·2^(−P) > 2^(−P) ⇔ 4^P > 2.5; P = 0: 1.5 = 1 + 0.5 is 0-close; sum error 2·2^(−P) = 2^(−(P−1)) | holds | none |
| 3.2 divisible minors, unit determinants | Z₀ = ((1, −1/2), (−2, 1)), G₀ = ((0,0),(2,0)); A = ((1,2),(2,1)); R ≥ s | det = 1 ∈ 2⁰ℤ; exponent monotone: (b+q)(R−j) ≥ 0; det A = −3, singular values 3, 1 | holds | N03 |
| 3.3 rank under two errors (headline) | N = 2, p = 2, q = b = 1; E = 0, b = 0; q = b = 0 | (2 − 0.7213)/2 = 0.639; N·q/q = N; denominator 0 | holds with its hypotheses | C04 |
| 3.4 flattenings | E₁₂(2) ⊗ E₂₃(2); trivial cut | ranks 2, 4, 2; one block carries ≤ ε²N of ε²·aa′N | holds | N01 |
| 4.1 the comparison ⪯₂ | I_N against (2^(cn(i−j))) | rank one, heights cn(Nⁿ − 1), not O(n) | holds | none |
| 4.2 modularity (headline) | scaling X by 2^a; s = 0; c > max(e, log₂ r) | rate c + a; entries of (B⁻¹)^⊗n G′ in 2^((c−e)n)ℤ_(2); (c − log₂ r)(N/k − 1) ≤ C″ with N/k = (r/(2^ε s))ⁿ → ∞ | holds | none |
| 5.2, 5.3 crossing-rule lemmas | (w, A) = (1, 1); bonds for odd w; A = 0 | tables ≤ 2³, e = −3; bonds 2⌈w/2⌉, 2⌊w/2⌋, w, w; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋; M = 0 leaves no q′ | statements hold | C05 |
| 6.2 trimming | three rows of 2^(−P−1), b = 0 and b = log₂ 3 | total 1.5·2^(−P), not P-close to 0; kept at b = 1.585 | holds | none |
| 7.2 no discount on two sites | one binary wire, p = 2, δ = 1/2, η = 1/4; N_𝒱 = 1; p = 0 | rank ≤ N·2^(−(δ/ℓ−η)k\|H\|) < N; ‖E‖ ≤ (N_𝒱 2^(−p))^(k\|H\|) < 1; (N−r)/r exponential against log‖A‖ linear; N = 1: 1 is not P-close to 0 for P ≥ 1; p = 0: empty sum is a discount | holds | none |
| 8.1 soft maxima | (0,0) at w = 1; (2,0) at w = 2; w = 0; pinned `softMaximum` | 1; 2·log₂ 3 = 3.170 against 2·log₂ 5 = 4.644; c + w at (c, c); equals `softMaximum (ln 2/w)` | true; restated | R02 |
| 8.3 flexible prices | entry size on (1,1) over ℚ with the usual and the 3-adic value | usual: 0 → 1 under the all-ones covector; 3-adic: e(diag(1,3)) = 0, e((3,9)) = −log₂ 3 | holds | none |
| 8.4 width functions, local prices | cut price on S meeting both sides, on one side, g = 0, A = ∅; entry size on Δ_S(q); block family on S′ ⊋ S | ranks add; rank ≤ 1 and max; W(S)·log₂ q = 0 forces W(S) = 0; not a block family on S′ (empty tuples coincide), so the law is asked once | consistent | none |
| 9.3 prices for the trivial value | unit square; value at the zero tensor | V₁ = 2, d_Φ = ‖i−j‖/2, √2 > 1 = 1; F(0) = −∞ against 0 required | (a), (c), (d) hold; (b) misstated | R04 |
| 10.1 elementary divisors | (3, 6) with \|·\|₃; diag(1,3) against diag(1,0), ε = 1/2 and 1/3; pinned theorem | (1)(3,0)((1,2),(0,1)) = (3,6); one divisor > 1/2; at ε = 1/3 the count with ≥ is 2 > rank 1; pinned statement is square with no divisibility chain | holds | none |
| 10.2 forced values (headline) | diag(1,3), \|·\|₃^0.7, W = 1; W = 0; M = 0; trivial value | log₂(1 + 3^(−0.7)) = log₂ 1.4635 = 0.549; log₂ v(d₁); −∞; g·log₂ r | holds | none |
| 11.1 predicates | s = ∅; a_v ≥ 0; n = 0 | arch(T) ≥ 0; Z_v = 0 works; at n = 0, E = 1, Z = 0 decomposes | well defined | question |
| 11.2 one and two sites | ((5,2),(2,1)); I_r; g = 0; 2I_r over ℚ with s = {2} | singular values 3 ± 2√2, 0.1716ⁿ < 4^(−n); arch(I_r) = (1/2)log₂ r; det(B^⊗n) = m^(n·r^(n−1)); −1 + log₂(2√r) = (1/2)log₂ r | holds | none |
| 12.1 samples, raw cost | ℚ, v = 3, t = 0.7, W = 1; W = 0 | R(diag(1,3)) = 1 against 0.549; raw cost = t·log₂\|d₁\|_v | holds; no sample shown | R03 |
| 12.2 lower bound (headline) | I_r; diag(1,3), t = 1, s = {3}; vector at one site | 0 + (t/2)log₂ r; log₂(2/3) + log₂ √10 = −0.585 + 1.661 = 1.076 ≥ 0.5; equality at (1,…,1) | holds for every sample | R03 |
| 12.3 places without a close sample | T = 30, t = ε = 1; arch = 0 | −1 at 2, −1.585 at 3, −2.322 at 5; 2 < log₂ 30 = 4.907 | holds; the Check names no H | R03 |

## Duplication audit

By object, against the pinned libraries and the roadmaps on main and open: the soft maximum (R02) is the one restatement found. Transference for arbitrary subgroups (1.2) is not in Tau Ceti, whose `ZLattice` files have the dual, the density criterion and Banaszczyk-type results for lattices only, and GeometryOfNumbersAndQuadraticArithmetic 4.4.13–4.4.14 is for full lattices. The pinned Smith normal form over valuation rings is for square matrices and asserts no ordering, as 10.1 says. Prices, block families, block discounts, tables, P-closeness and the comparison ⪯₂ occur in no roadmap on main and in no open one. 2.1 and 2.2 read pinned declarations through the adapter and cite them.

Overlap check: read BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields, GroupTheoreticMatrixMultiplication, AsymptoticSpectra; flattening ranks and tensor rank: AsymptoticSpectra (cited); the Eckart–Young theorem: the pinned Tau Ceti (cited); the adelic Minkowski lemma and strong approximation: GlobalFields and GlobalNumberFields (cited; 2.3 and 2.5 are the explicit number-field forms and are this roadmap's); nothing else shared.

## Copyright, licences and scope

Wording: 21 locators and 6 further passages (the routes of 2.5, 3.3(b), 3.5(b), 4.2, 10.2 and the definition of 8.3) were set beside ATG, ACT and the fetched file of OAI26lib. The routes follow the same arguments in the roadmap's own sentences; the longest shared run is ten words (N02). Arrangement: ATG's order is Section 2, Section 5, Section 6, Section 16; the layers citing it are 3, 4, 3.5 and 1–2, so the order is not the source's, and Layers 8–12 all draw on one section of ACT. No table, figure or list is taken over.

Source independence: 27 passages compared with 3 sources, one run of ten shared words (N02); largest share ATG, 13 of 25 locators into ATG and ACT; contents compared with ATG and ACT: independent. The five folders of OAI26lib other than its Price folder could not be read.

Research link: Layers 3–7 restate and extend the two-error rank bound and dyadic comparison of the preprint ATG (OpenAI, 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 give unconditional cases of the product inequality claimed in the preprint ACT (OpenAI, 2026, Theorem A.1); Layers 1–2 use Banaszczyk-type transference. Rests on the README and on ATG and ACT as read.

## Verified sound

- All 41 targets were recomputed; the table shows the fifteen sampled targets, the six headline statements and every target a remark touches. The routes of 1.1, 1.3–1.5, 3.5, 5.1, 6.1, 7.1, 7.3, 8.2, 8.5, 9.1, 9.2 and 11.3 were checked the same way and hold (for example 1.5: mesh (ℤ/17) × 3ℤ, dual 17ℤ × (1/3)ℤ, y·Y = 1/3, 16 < 17; 11.3: V₁ of the triangle (0,0), (1,0), (1/2,1/2) is 1.207 > 1).
- Library declarations: all 31 Tau Ceti and 27 Mathlib names of the README exist at the pins in the files the README gives, among them `ZLattice.dual` and its four lemmas (`TauCeti/Algebra/Module/ZLattice/Dual.lean`), `ZLattice.covolume_dual`, `AddSubgroup.dense_iff_forall_dual_eq_zero`, `AbsoluteValue.valuationSubring` (which takes `IsNonarchimedean`), `ValuationSubring.exists_eq_mul_diagonal_mul` (square matrices), `Matrix.isLeast_rankApproximation_l2`, `Matrix.norm_det_eq_prod_singularValues`, `Matrix.abv_det_le_prod_of_le`, `TauCeti.absoluteHeight2` (Euclidean at infinite places), `TauCeti.GlobalNumberFields.normAbs`, and Mathlib's `exists_ne_zero_mem_ideal_lt`, `convexBodyLT_volume`, `Matrix.det_kronecker`, `Ideal.absNorm_mem`, `AbsoluteValue.LiesOver`.
- Sources at their locators: ATG Theorem 2.1 (p. 6), Definition 5.1 and Lemma 5.2 (p. 12, with the proof running to p. 13), the example after Theorem 6.1 (p. 19), Section 16 (p. 75), Section 16.2 with display (16.4) and Lemma 16.3 (pp. 78–79); ACT Section A1 (pp. 5–6), Theorem A.1 (1)–(3) (p. 6), the paragraphs before and after it (pp. 6–7), Lemma A.6 (p. 12). Printed page numbers agree with the README's. Hypotheses agree: Lemma 16.3 has the value-group and unit-ball conditions that 2.5 states.
- The plan file has the 12 layers and 41 targets of the README with the same ids, seven suppliers and no gap.
- Downstream use: the definition of a local price with its forced value on matrices (8.4, 10.2(a)), 6 clauses: valued field → Mathlib `AbsoluteValue` with `IsNonarchimedean`; valuation ring → Tau Ceti `AbsoluteValue.valuationSubring`; placed tensors and O_v-restrictions → SpectralPointsOfPlacedTensors 1.3 and the Conventions; block families → 8.2; soft_w → 8.1 (see R02); elementary divisors → 10.1.
- Downstream use: the lower bound of 12.2 for matrices, 8 clauses: number field and places → Tau Ceti `Place`; n_v and \|·\|_v → the Conventions' adapter to `normAbs`; embedding ι → hypothesis; H → 8.4; sample → 12.1 (existence: R03); arch → Conventions; rank at two sites → Conventions and SpectralPointsOfPlacedTensors 1.1; integrality → Conventions.
- Downstream use: adelic covering 2.5, 5 clauses: balls and radii → statement; n_v → Conventions; discriminant → Mathlib; density → GlobalNumberFields Layer 6; covering radius bound → GeometryOfNumbersAndQuadraticArithmetic 4.4.14.
- No `Suggested.lean` exists at the design stage, so the elaboration, the one-tactic probe and the `#check` comparison do not apply; this lane does not elaborate.

## Not verifiable

- The contents of the OAI26lib folders Arith, Tensor/Robust, Tensor/Dual, Tensor/Diagonal and ABC/Cost: only `Price/Defs.lean` is in the sources cache (C02).
- Ban93, Weil1974 and Cassels1967 are recorded as uncertified and cited as background by locator only; no statement rests on them.
- SpectralPointsOfPlacedTensors is a design still under review; its section numbers and statements were read at its newest text on the board and may move.
- Ownership against open pull requests was checked through the roadmap search only, by object; no further checkout was read.

## Source issues

- none

## For the human reviewers

- Scope: the main sources ATG and ACT are unrefereed preprints of December 2026 by one organisation, in its own repository; 21 of 41 sections cite no published source. I found no refereed text stating the price axioms or the two-error comparison.
- Scope: the roadmap states that no geometric price is constructed, so every statement about geometric prices (8.5, 9.3(c)–(d)) may be vacuous; the existence claims of ACT are excluded.
- Licence: the definitions of 8.3–8.5 agree field by field with `FlexPrice`, `Price` and `ColdPrice` of openai/math, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean` (Apache-2.0 according to the manifest's note).
- Scope: the supplier SpectralPointsOfPlacedTensors and the consumer ArithmeticTensorPricesPartII are not on main; the first is a board design under review, the second is only planned.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fc1dbd51fa124f0bfc4886c279bc586bafeb562d", "job": "REV-DESIGN-ArithmeticTensorPrices", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
