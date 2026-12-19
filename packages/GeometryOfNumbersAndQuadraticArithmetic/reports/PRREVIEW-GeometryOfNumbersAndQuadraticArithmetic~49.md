# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #7217 at 6c9c035)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 95 changed lines since `f50dae0`. Checked were the compact-return paragraph of 4.2 with its six permanence statements, the arithmetic case, the two new targets (compact return in real rank one, Margulis's arithmeticity theorem), the reduction in `generalUnipotentNoEscape`, the Tonelli step of `unipotentPropertyD`, 4.2.5 for discrete Γ with its Lean form, every supplier citation the change adds, the new locators into Shah's thesis, Morris's book and Benoist's notes, and the description. The three findings of the previous review are repaired and no finding remains: accepted, with four small corrections (one in untouched text) and no format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The route of `unipotentPropertyD` proves property D for a one-parameter subgroup, while `finiteVolumeOrbitEnvelope` applies it to the group U=WN of any dimension

An implementer who follows the route and the *Needs* line (line 1307–1308) obtains property D for one-parameter Ad-unipotent subgroups only; the next sentences apply it to "the single unipotent subgroup U=WN", and a partition invariant under one one-parameter subgroup of U need not be U-invariant. The compact-return property defined at line 1259 is for one-parameter subgroups, whereas Shah1994, Theorem 1.12 (printed p.9), is stated for polynomial maps `Θ:ℝ^m→G` and convex sets B⊂ℝ^m, and its proof passes through the polynomial curves `t↦Θ(tc+t₀)`, which are not one-parameter subgroups. The statement itself is sourced (Shah1994, Proposition 2.6, p.18) and true, so no result changes.

A sentence saying how the general case follows would close this. One way that uses only the property as defined: every element of the connected unipotent group U lies on an Ad-unipotent one-parameter subgroup, so for y∈C the radial lines of `Lie(U)` give, in polar coordinates, that `exp(X)y∈K` for a proportion at least `(1−ε)^(dim U)` of X in a ball; the Tonelli argument of the one-parameter case then runs on U with Haar measure and boxes adapted to the lower central series, whose products `B_R·B_R` lie in `B_(cR)`. Another is to state the multi-parameter estimate of Shah's Theorem 1.12 as part of the target.

## C02 — Compact return in real rank one owns the cusp structure of every rank-one lattice without saying that the case `PU(n,1)` is BallQuotientsAndComplexHyperbolicLattices §6.1

The paragraph at line 1273 makes the Garland–Raghunathan structure of cusps "part of this target", and the scope paragraph (line 3021) says only that LatticesInLieGroups leaves it out. BallQuotientsAndComplexHyperbolicLattices §6.1, on `main`, already states and proves Garland–Raghunathan's reduction theory for lattices of `PU(n,1)` (finitely many cusp classes, precisely invariant horoballs, compact complement), so a reader is not told that the complex hyperbolic case has an owner. One clause in the scope paragraph, that for `Ḡ=PU(n,1)` the cusp input is BallQuotientsAndComplexHyperbolicLattices §6.1 in another form and that the statement here is the one for every group of real rank one, would record how the two differ.

## C03 — In the `SL_d(ℤ)` statement the exterior covolumes are called polynomials in t; they are suprema of absolute values of polynomials

At line 1269, "the exterior covolumes are polynomials in t of degree at most d²". By the definition at line 1101, `primitiveExteriorCovolume` is a supremum of `|det|` over index tuples; each minor of `u_t g` is a polynomial of degree at most k(d−1)≤d², and goodness of the supremum needs the `GoodOn_abs` and `GoodOn_sup` statements of the same paragraph besides `polynomial_good`. The bound that follows is unaffected. Would read: "the exterior covolumes are suprema of absolute values of polynomials in t of degree at most d², hence `(C_d,1/d²)`-good by `polynomial_good`, `GoodOn_abs` and `GoodOn_sup`".

## C04 — Untouched text: README lines 64, 2627, 2646, 2648, 3041, 3181 and 3216 still consume the `𝔽₂` Arf algebra under `gap:finite-quadratic-arf`

This supplier gap is inherited from `main`. GeometricTopology §4.3.1 (*Quadratic refinements and proper links*) is on `main`; citing that section and dropping the gap token and the contract wording would close the gap, in a separate pull request.

## Verified sound

| statement | instances tried | README value | computed value | result | change |
|---|---|---|---|---|---|
| compact return, definition (line 1259) | Γ trivial in SL₂(ℝ); C={x}, a=0; u trivial | interval alternative; all-T bound | Γ=1: unipotent orbit leaves every compact, proportion→0, so it discriminates; trivial u: x∈C⊂K | holds | none |
| proper maps | φ=id, Γ₁=Γ∩Γ′, Γ₂=Γ; A⊂SL₂(ℝ) | pull back K; φ∘u condition needed | finite cover is proper; (A,1): translations of ℝ leave compacts, φ∘u diagonal, not unipotent | holds | none |
| surjections (previous R02) | id: (G,Γ₀(2))→(G,SL₂(ℤ)) | hypothesis φ(Γ₁)⊆Γ₂ | Γ₀(2)⊆SL₂(ℤ), index 3; φ̄ surjective, image of K serves C | repaired | none |
| commensurability | Γ=Γ₀(2), Γ′=SL₂(ℤ) | both directions via id | Γ⇒Γ∩Γ′ by proper maps; Γ∩Γ′⇒Γ′ by surjections with ⊆ | holds | none |
| products | C⊆C₁×C₂, ε/2 each | K₁×K₂ serves ε | lost time ≤2·(ε/2)(b−a); ad on 𝔤₁⊕𝔤₂ block diagonal | holds | none |
| `(SL_d(ℝ),SL_d(ℤ))` | d=1; d=2; s=1 | bound `dC_d(3N_1)^d(ε′/ρ)^(1/d²)` | minors degree ≤k(d−1)≤d²; `3^sN_s=3N_1`; sup over B ≥ value at t₀ ≥ ρ; covolume is sup of abs minors | holds; wording loose | C03 |
| arithmetic lattices | 𝐇=SL₂, p:SL₂(ℝ)→PSL₂(ℝ); X=0 | lift X̃∈𝔥′; proper maps | ι(𝐇)⊂SL_d (no characters); 𝔥=ker dp⊕𝔥′, ad X̃=0⊕ad X; Tau Ceti lemma needs e≠0, X=0 trivial | holds | none |
| rank-one cusp structure, Check | PSL₂(ℝ), PSL₂(ℤ), `p_U=E₁₂` | `d(g)=‖ge₁‖⁴`, F={1}, η₀=1 | `gE₁₂g⁻¹=(a,c)ᵀ(−c,a)`, norm² `(a²+c²)²`; two independent vectors <1 give covolume <1; γe₁=±e₁ ⇒ γ∈U | holds | none |
| rank-one route | J=[a,b]; J with an endpoint outside; uniform Γ | sup on J ≥η₁; bad time ≤`2D(D+1)^(1/D)δ^(1/D)`·length of J | endpoint: p=η₀/2≥η₁; J=[a,b]: p(t₀)≥η₁; valid λ differ by MU, same polynomial; F=∅ when uniform | holds | none |
| neighbourhood step of the route | y inside and outside `S_(η₀)FΓ/Γ` | some η with a disjoint neighbourhood | inside: d constant d₀ on representations, η=d₀/2; outside: η<η₀/‖h⁻¹‖² | holds | none |
| arithmeticity theorem and Check | Hecke (2,5,∞) | not arithmetic; tr²=(3+√5)/2 | 4cos²(π/5)=2+2cos(2π/5)=(3+√5)/2; commensurator of PSL₂(ℤ) is PGL₂(ℚ), tr²/det∈ℚ | holds | none |
| `generalUnipotentNoEscape` (previous R01) | Hecke (2,5,∞); SL₂(ℤ)×Δ; SL₂(ℝ)⋉ℝ²; solvable G | every lattice | rank one case; PSL₂(ℤ) arithmetic, Δ uniform; fibres ({±1}⋉ℝ²)/({±1}⋉ℤ²) tori; Ḡ=1, r=0: G/Γ compact | holds | none |
| `unipotentPropertyD`, one-parameter step (previous R03) | σ infinite, ε=1/2 | σ(u·C)≤2σ(K) | x=u_s c, |s|≤T: time −s∈[−T,T] in C, so ≥T in K; Tonelli: Tσ(A_T)≤2Tσ(K) | holds for one parameter | C01 |
| `unipotentPropertyD` for U=WN | U=ℝ² abelian | applied to U of any dimension | saturating twice gives 2σ(K(A_T)), unbounded in T; radial Tonelli on U closes it | route incomplete | C01 |
| 4.2.5 for discrete Γ, Lean `ν.support` | Γ=1; SL₂(ℤ)×1 in SL₂(ℝ)² | vacuous; Haar or periodic | Γ=1 forces L compact, no unipotents; Λ⁰-orbits open and countable; Mathlib `Measure.support` is the topological support | holds | none |
| 4.2.4, 4.2.6 | Hecke (2,5,∞) | every lattice, as on `main` | compact return now supplied through the rank-one target; Lean statements unchanged from `main` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 (arithmetic case) | AdelicAlgebraicGroups §3.4 | yes, `main` | yes | *Arithmetic lattices in a real Lie group*: 𝐇, p with compact kernel, commensurable image, model independence |
| 4.2 (arithmetic case) | LatticesInLieGroups §1.2 | yes, this pull request | yes | `isClosed_mul_of_isLattice_inf`: Γ discrete, proper injective map |
| 4.2 (rank one) | RealSemisimpleLieGroups §3.1 | yes, `main` | yes | P=MAN, M compact, G=KP, finite centre; Ḡ has trivial centre |
| 4.2 (arithmeticity) | LatticesInLieGroups §4.3 | yes | yes | irreducible: ΓN dense for connected closed normal N≠1 (Morris 4.3.1) |
| 4.2 (arithmeticity) | AdelicAlgebraicGroups §3.4 | yes, `main` | yes | same predicate; compact kernel allows the compact factors of 𝐇(ℝ) |
| 4.2 (`generalUnipotentNoEscape`) | LatticesInLieGroups §1.1 | yes | yes | finite index, products, compact kernels |
| 4.2 (`generalUnipotentNoEscape`) | LatticesInLieGroups §4.3 | yes | yes | `exists_irreducible_decomposition`: Γ_i=Γ⊓G_i irreducible, product of finite index |
| 4.2 (`generalUnipotentNoEscape`) | LatticesInLieGroups §5.1 | yes | yes | Ḡ connected semisimple, trivial centre, no compact factors |
| 4.2 (`generalUnipotentNoEscape`) | LatticesInLieGroups §5.4 | yes | yes | q(Γ) lattice; G/Γ→Ḡ/q(Γ) proper with compact fibres |
| 4.2 (`generalUnipotentNoEscape`) | ProbabilisticAndMetricNumberTheory §4.9b | yes, `main` | yes | `mahler_relativelyCompact_iff`, every n |
| 4.2 | LieGroups Layer 9 | yes, `main` (`TauCetiRoadmap/RepresentationTheory/LieGroups`) | yes | `generalUnipotentNoEscape`: Cartan/KAK, restricted roots and root subgroups; as before the change |
| 4.2 (`finiteVolumeOrbitEnvelope`, `unipotentPropertyD`) | LatticesInLieGroups §1.2 | yes | yes | `exists_smallest_closed_orbit_subgroup`, `isClosed_orbit_inf` |
| 4.2 (`unipotentPropertyD`) | ProbabilisticAndMetricNumberTheory §4.9a | yes, `main` | yes | Mautner and Howe–Moore inputs, as before the change |
| supplier contracts | LatticesInLieGroups §§1.1, 1.2, 4.3, 5.1, 5.4; RealSemisimpleLieGroups §3.1; AdelicAlgebraicGroups §3.4 | yes | yes | descriptions match the sections |

- Previous findings: R01 repaired (4.2.4 and 4.2.6 for every lattice; "if G is a connected real Lie group and Γ is a lattice in G, then (G,Γ) has compact return", with arithmeticity and rank one as targets). R02 repaired ("with φ(Γ₁)⊆Γ₂ and φ̄ proper"). R03 repaired ("Tonelli's theorem and invariance give `T·σ(A_T)≤…=2T·σ(K)`"). Previous C01 and C02 no longer apply: the predicate left `Suggested.lean` and 4.2.4 carries no extra hypothesis. C03 repaired in the description. C04 not repaired, untouched text (C04 here). N01 and N02 repaired. The previous question on the multi-parameter case is answered as C01.
- Source locators checked against the text: 9. Shah1994 Theorem 1.12 (line 461, printed p.9), proof of Theorem 1.14 (line 514, p.10), §1.2.2 and Proposition 1.21 (lines 712–738, p.15), Theorem 1.22 (line 742, p.16), Lemmas 2.1–2.2 (lines 766–772, p.17), Definition 2.5 and Proposition 2.6 (line 805, p.18); Morris2015v6 Theorem 5.2.1 (line 3822, printed p.92) and §16.3 (line 13634, p.327); Benoist2019 Fact 1.15 (line 312, printed p.10).
- Library declarations opened at the pins: Tau Ceti `TauCeti.exists_isSl2Triple_of_isNilpotent_ad` (`TauCeti/Algebra/Lie/Sl2/JacobsonMorozov.lean`, needs e≠0); Mathlib `MeasureTheory.Measure.support` (`Mathlib/MeasureTheory/Measure/Support.lean`).
- Cross-roadmap citations resolved: 14 (table above).
- Record kept: no heading, layer or Lean declaration removed against `f50dae0`; `generalUnipotentNoEscape` keeps its name and its three Checks, and its statement implies the former one (C={x}, a=0).
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and no error; only `ratner_measure_classification` and the module docstring differ from `main`.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 190 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`. No file changed outside this folder and LatticesInLieGroups.
- Seeded sample: none of the fifteen targets falls in changed or affected text (4.3 cites 4.2.4, whose statement is that of `main`). The README flags no locator as unverified.
- Downstream use: not repeated (a review of a change); 4.3.1 uses 4.2.4 for `SL₃(ℤ)`, covered by the `SL_d(ℤ)` statement.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory and GeometryOfNumbersAndQuadraticArithmeticPartII (closest on `main`) and HermitianFormsAndLattices (open); none touches 4.2. Closed orbits, irreducible lattices and the semisimple quotient: LatticesInLieGroups, cited. Cusps of `PU(n,1)` lattices: BallQuotientsAndComplexHyperbolicLattices §6.1 (C02). Margulis arithmeticity: no other owner (LatticesInLieGroups, LocalRigidityOfRepresentations and BallQuotientsAndComplexHyperbolicLattices list it as outside their scope). Open pull requests #3027, #4629 and #2772 also change this folder; the description's merge-order paragraph states the rule.

Source independence: changed passages only. 9 passages compared with 3 sources (Shah1994: Theorem 1.12, proof of Theorem 1.14, §1.2.2 with Proposition 1.21 and Theorem 1.22, Lemmas 2.1–2.2, Definition 2.5; Morris2015v6: Theorem 5.2.1, §16.3; Benoist2019: Fact 1.15), none shared beyond forced notation; largest share of the change's new locators Shah1994, 6 of 13. No layer added, removed or reordered, so the arrangement was not compared. Kleinbock–Shah–Starkov could not be read.

Research link: 4.2 builds Ratner's measure-classification, orbit-closure and equidistribution theorems (Ratner 1991; Margulis–Tomanov 1994; Morris 2005) on Dani–Margulis compact return (1993) as arranged by Shah (1994), with Margulis arithmeticity and Garland–Raghunathan (1970) as inputs; 4.3.1 uses them for Margulis's Oppenheim theorem. Rests on the README's 4.2–4.3 and Shah1994, Chapters 1–2.

Scope: mainstream mathematics — the added targets are repairs a review asked for: Margulis's arithmeticity theorem (Morris, Introduction to Arithmetic Groups, Deductive Press 2015, arXiv text read; Benoist's notes) and Garland–Raghunathan, Ann. of Math. 92 (1970), as cited in Shah's TIFR thesis (1994), read. No source is the pull request author's.

## Not verifiable

- Kleinbock–Shah–Starkov, Theorem 3.1.2, the paragraph after it, and Corollary 3.1.4: the sources service refused the Brandeis address (it names no author of the work) and found no other legal copy.
- Dani 1984, Theorem 4.3 (Ergodic Theory Dynam. Systems 4), for the clause "which rests on compact return": publisher's site only, not fetched.
- Margulis–Tomanov, Theorem 1, p.347, for discrete Γ, and Garland–Raghunathan 1970, Theorems 0.6–0.7: paywalled; read only as Shah1994 and Morris2005 quote them.

## Source issues

- **Misprint** in Shah1994 at proof of Theorem 1.22, printed p.16: the source says the contradiction is with part (2) of Proposition 1.21; it should be part (3), the uniqueness statement for η₀; affects nothing.

## For the human reviewers

- none
