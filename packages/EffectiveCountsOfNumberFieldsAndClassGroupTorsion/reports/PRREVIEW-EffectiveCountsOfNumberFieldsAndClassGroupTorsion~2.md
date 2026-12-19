# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsion (pull request #7301 at 475656a)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every definition, theorem, route, Check and example of the six layers was recomputed and agrees with itself, with the source at its locators and with the libraries at the pins; the two headline theorems and the hypothesis 𝒮 are stated in `Suggested.lean` as the README states them. There is one small correction (the summary block of the description drops a factor of the bound) and one format note, neither blocking. Three points are left for the human reviewers: the ground on which the roadmap is in scope, the licence of the source the Lean definitions are shaped after, and that the headline count assumes a proposition whose proof no roadmap plans.

## C01 — The summary block of the description states the rigid-point bound without the factor e^(Σ η_l)

A reader of the description alone takes away a bound that is false. The summary block says the roadmap "bounds the rigid rationals of height at most H, those with no small first-order deformation, by a tower constant times e^(H/σ(s))". Section 6.3 and `finite_and_ncard_rigidPoints_le` give `T₄(σ(s+26))·e^(H/σ(s))·e^(Σ_l η_l)`, and the last factor cannot be dropped: for ι = {1}, C = ∅ and η large against H, every rational of height at most H is rigid (a slow vector v has v/y in the discrete group Λ_y and abs(v) ≤ e^(−η)·abs(y), so v = 0), and there are about e^(2H) of them, more than a constant times e^(H/σ(s)). The paragraph under the block has the bound right.

The smallest change: in the summary block write "by a tower constant times e^(H/σ(s))·e^(Σ η_l), for exponents η_l ≥ 0 of the box", and "rigid points of ℚ^ι" for "rigid rationals".

## N01 — The description's sentence on dependencies names no roadmap

"Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." is a heading with nothing under it. The four suppliers, all on main, are ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartV §3.9, ArithmeticGaloisDuality §R02.3.1 and ArithmeticStatisticsPartIV §3.1 (the last for a convention only); naming them there would let a reader see the supply without opening the README.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 index on embeddings, Ind(a) | ℚ(∛2), ℚ(ζ₇+ζ₇⁻¹), ℚ(√2), ℚ | transposition 3−2 = 1, 3-cycle 3−1 = 2; cubic cyclic: only 0 and 2; ℚ: 0 | Ind(1) not Ind(2); Ind(2) not Ind(3); matches (iii) | none |
| 1.2 U(d, m), A, B | U(2,2), U(2,1), U(2,0), A(d,0), B(0,l,1) | discs 1, −4, 8, −8: four fields; {ℚ}; infinite; T₄(1) = 2^16 = 65536; A(1,1) = T₄(2^(2^1681)) | as stated; (d·l+1)+40 = d·l+41 | none |
| 2.1 step normalisation | (1+i) and (3) in ℚ(i); 12 in ℚ | N^(−1/(ef)): 2^(−1/2), 1/2 = abs(2)₂; 9^(−1/2) = 1/3; 1/4·1/3·12 = 1 | equals exp(−ord·step); restricts to p-adic | none |
| 2.1 restriction law | tower k ⊆ F, w over q over p | step_q = log p/e(q) = e(w/q)·log p/(e(w/q)e(q)) = e(w/q)·step_w | consistent with ord_w = e·ord_q | none |
| 2.2 size | 2X²+2X+2; X−12; X²−2; 3a²−b | sums 6 (>4, ≤8); 13 (>8, ≤16); 3 ≤ 4; 4 ≤ 4 | sizes 3, 4, 2, 2 as stated | none |
| 2.3 tangent spaces | y = 12; y = (12,144), g = 1, 2, 3, 4 | lowest coefficient ≥ 12 > 8; g=1: 12a+144b+c = 0 with sum ≤ 2 only 0; line (1,24); u₁ = 0 then u₂ = 0 | ℚ, ℚ², line, 0 as stated | none |
| 2.3(iv), (v) | X_d − X_a + X_b; constants to variables | degree 1, sum 3 ≤ 4; renaming keeps size, chain rule terms carry u_(c(a)) = 0 | hold for g ≥ 2, g ≤ g′ | none |
| 2.4 relations of bounded height | empty tuple; H < 0; X/4 − 3 at 12 | nonzero constant never vanishes; support coefficient has h ≥ 0 > H; heights log 4, log 3 | no relation; none; height log 4 | none |
| 2.5 log tangent norm | x=(3,9) at 3, ξ=(1/3,2/3), (1/3,0); x=(2,4) at 2; ι=∅ | coordinates 3·(1/3) = 1, minor 0; minor abs(2/3)₃ = 3; ξ₁ ∈ (1/2)ℤ₂, ξ₂ ∈ ℤ₂; sup over ∅ = 0 | norms 1 and 3; lattice as stated | none |
| 2.5(i) simple poles | c = ξ_(l₀)/o_(l₀), c = 0; infinite place | abs(ξ_l − c·o_l) = abs(o_(l₀)ξ_l − o_lξ_(l₀)) ≤ ρ; o = 0, step 0 | both directions hold for ρ ≥ 0 | none |
| 2.5(v) Λ_x, one coordinate | x = 12, x = 0 | ord₂ = 2 not a 2-adic unit, ord₃ = 1 unit: r = 3; r = 1 | Λ_12 = (1/3)ℤ, Λ_0 = ℤ | none |
| 2.6 short families | x_l·b_l; x = 12, u = 4; τ = ∅ | norms ≤ 1 at primes, 1 at ∞, total 0; 4/12 = 1/3, abs(4) ≤ e^t·12 iff t ≥ −log 3; sum 0 ≤ ℓ | as stated; negative lengths occur | none |
| 2.7 slow vectors, rigid points | y=12; y=0; ι=∅; y=(12,144) | v ∈ 4ℤ, abs(v) ≤ 12e^(−η): rigid iff e^η > 3; box forces 0; {()}; q ∈ 4ℤ, abs(q) ≤ min(12e^(−η₁), 6e^(−η₂)) | as stated | none |
| 2.8 σ_X | X=0, s=0,1,2; X=1; k=1,y=0,t=1 | 2, 2⁴ = 16, 2^64; σ₁(0) = 3 > 1; 2·T₂(0) = 4 = T₂(1) | (i)–(v) hold; (iii) needs X ≥ 2 | none |
| 2.9 growth scales | σ = 2; s ↦ 2^(s+1); σ_X | 16^20·3 = 3·2^80 ≤ 2^82; 4² = 16 > 8; exponent s²+2s+1 ≤ s²+3s+2 | constants hold; non-example fails; σ_X is a scale | none |
| 3.1 𝒮 | ι=τ=∅; F=ℚ(i); F=ℚ, B=1, r=0; x=(2) | bracket ≥ 1 so B·ℓ ≥ 1, ℓ > 0; λ+(1+log 2)^κ+log 2; κ ≥ 2^(2^(8^20)); heights 0, log 2 | (a)–(d) and Checks hold; equals the source's theorem | none |
| 4.1 small hypersurfaces | k=0; κ=0; k=κ=1; H<log 2, U={0,1,−1} | vacuous; U=∅; ≤ 3e^(4H) ≤ e^(98H); 3 > e^0.98 ≈ 2.66 | bound 5·T·H ≤ 49·T·H; H ≥ 1 needed | none |
| 4.2 classes | R=Y=1; R=4,Y=1; r=2, s=−2; r=0 | 2·5+1 = 11 ≤ 18; ⌊8 log 1.1⌋ = 0, ⌊8 log 1.2⌋ = 1; 4R > 2; (0,0) | 8RY+5 ≤ 13RY; closeness ≤ abs(r)/R | none |
| 5.1 slow vector fixing coordinates | α=∅; pigeonhole count; q_a at 12 | #τ ≥ 3; #M ≥ e^((n−1)L)(2n)^(−n) against (2e^((2b+1)L))^(#α), margin e^(2L) > (4n)^n; q = 6 ≤ 144 | route complete; 𝒮 hypotheses 1–6 met with B=g=r=σ(s) | none |
| 5.2 close rigid points | η=0, L=log 2, points 1, 2; all y_j equal | 2·1 ≤ 2 but 2·1 > 1; M₀+M₀² ≤ σ(s+4)²+σ(s+4)⁴ ≤ σ(s+8); 2σ²+σ+2 ≤ σ(s+4) | asymmetric closeness; level arithmetic holds; X₀−X₁ | none |
| 6.1, 6.2 | single point; ι=∅; Y=σ(s)L | log₂(Q^κ) ≤ κ(6+κ²) ≤ κ⁴ = T₂(σ(s+16)+2); 18σL ≤ L²/2 ≤ e^L; 2L+L = 3L | bounds e^(#ι·L), e^(3#ι·L)·e^(Σ η) | none |
| 6.3 rigid points are few | η<0 at y=0; ι=∅; exponent | bound < 1 against one point; 1 ≤ T₄; 3σ·L = 3σ·L₀ + H/σ, e^(3σL₀) ≤ 2^(6σT₃(σ(s+25))) ≤ T₄(σ(s+26)) | holds; η ≥ 0 needed | none |
| `ShortTangentStatement` against 3.1 | binder by binder; source theorem | F, ι, τ in Type; house ≤ exp Λ; log abs(disc)/finrank | same statement as README and as the source's theorem | none |
| `finite_and_ncard_le_of_small_hypersurfaces`, `finite_and_ncard_rigidPoints_le` | elaborated types; one-tactic probe | H ≥ 1, Fin k tuples; `Nat.tower 4 (σ.size (s+26))`, hι, hg, hη, hH present | match 4.1 and 6.3; neither closes by simp, rfl or infer_instance | none |
| description, summary block (C01) | ι={1}, C=∅, η large | about e^(2H) rigid rationals against constant·e^(H/σ(s)) | sentence false without e^(Σ η_l) | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes: embedded fields are the finite-dimensional intermediate fields of A | A of characteristic 0 |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main | yes: ind(g) = n − orbits, and "ind(g) = # support (g) − # cycles (g) for g ∈ S_n" | the formula is stated for every g ∈ S_n |
| 1.2 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes | as above |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: the unramified-outside-S convention by `Algebra.IsUnramifiedIn`, and Hermite's finiteness | used through the Tau Ceti theorem for any Ω |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes: h_m(K), 1 ≤ h_m, h₁ = 1 | named only; no section needs it |

- Downstream use: the rigid-point count at σ = σ_X (Downstream consumers, 6.3 Check 1), 9 clauses: σ_X a growth scale → 2.9(iv); #ι, g ≤ σ(s) → 2.9; C, η ≥ 0, H ≥ 0 → hypotheses of 6.3; R(g, C, η, H) → 2.7 (with 2.3, 2.5, Mathlib heights); T₄ → Tau Ceti `Nat.tower`; 𝒮 → 3.1; bound → 6.3.
- Downstream use: the hypothesis 𝒮 that Part II assumes, 8 clauses: places and absolute values → 2.1; relations of size g and 𝒯_g(x; C) → 2.2, 2.3; relation of degree κ and height ℓ/Q → 2.4; short family → 2.5, 2.6; house, discriminant, degree → Mathlib; hypotheses 1–6 → 3.1.
- Downstream use: the counted objects of Layer 1 (index, Ind(a), U(d, m), A, B), 5 clauses: embedded fields → ArithmeticStatisticsPartI §0.7; index → 1.1 on ArithmeticStatisticsPartV §3.9; unramified outside m → 1.2 on Mathlib `Algebra.IsUnramifiedIn`; finiteness → Tau Ceti `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`; constants → Tau Ceti `Nat.tower`.
- Source locators: all 19 locator groups of the README opened in LSABC26 (24 files); the 15 sampled sections agree with the declarations named, hypotheses included (1.1, 1.2, 2.1, 2.3, 2.4, 2.6, 2.7, 2.8, 2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.3).
- Library declarations opened at the pins with their statements: 42, each saying what the README attributes to it; the 83 library names in code font all resolve by name.
- Cross-roadmap citations resolved on main: 5 of 5 (table above); GlobalFields §§0.1 and 0.4 and the completed GlobalNumberFields Layer 0, named in the scope section, exist and say what is attributed to them.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The other automatic checks passed at this head. No change outside the folder.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; `#check @name` of the declarations against the README: no binder lost; the rigid points of the empty index set with C = ∅ were proved to be everything, as 2.7 says.
- Duplication by object: no declaration of the pinned Mathlib or Tau Ceti and no other roadmap, on main or open, states the log tangent norm, short families, rigid points, growth scales, the short-tangent statement, or the counts 4.1 and 6.3.

Overlap check: read SubspaceTheorem, GlobalFields, NumberFieldArithmetic (completed), DiophantineApproximationAndTranscendence, ExplicitConsequencesOfAbcPartII; nothing shared. The order at a discrete place and its scaling under restriction are stated in GlobalFields §§0.1 and 0.4 for classes of absolute values, and 2.1 says how its form on prime ideals differs; the absolute value at a prime is Tau Ceti's.

Source independence: 26 passages compared with 1 source (LSABC26, 24 files read and all 99 cached files compared word by word), none copied: the longest shared run is 8 words, each a forced phrase; largest share LSABC26, 19 of 19 locators; contents compared with LSABC26's file tree: independent (Layers 5 and 6 keep the order of the five theorems of RigidPoints.lean, which the needs 5.2 on 5.1, 6.1 on 5.2, 6.2 on 6.1 and 6.3 on 6.2 force).

Research link: the count of rigid points is the step on which the Lean developments of Alpöge et al. with Claude (2026) and its rewriting by Sernau with Claude (2026) rest their bounds for number fields unramified outside m, fields of bounded discriminant, Malle's upper bound and class-group torsion; README consumers section and LSABC26 lines 14, 56 and 118.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, since the Alpöge–Anonymous–Claude release (project 11, ExplicitFieldCounting; unrefereed) carries, in its own form over ℚ, the short-vector dichotomy, grid count and rigid-point count that LSABC26 (lsernau/abc-lean, unrefereed) restates. Field: number theory. No cited author matches the pull request's author. Lowest rung: Mathlib heights, Tau Ceti places.

## Not verifiable

- That the release carries each headline in a form equivalent to the roadmap's: I read six of its files (the chain of steps and their definitions), not their proofs, and the forms differ (below, for the human reviewers).
- That no file of the release beyond those read states the number-field form of 𝒮: the release has more than 60,000 files and was not searched in full.

## Source issues

- none

## For the human reviewers

- Scope: decision 1 was applied because the release (ExplicitFieldCounting/BirationalData.lean, ExpConditionCondition.lean) states the dichotomy and both counts over ℚ for families of integer polynomials; the roadmap's forms are those of the rewriting lsernau/abc-lean.
- Licence: `HasShortFamily`, `GrowthScale`, `rigidPoints`, `logTangentNorm` and both theorems of `Suggested.lean` agree in statement and field order with lsernau/abc-lean (Defs.lean, Scale.lean, RigidPoints.lean, Hypersurface.lean), which is Apache-2.0, copyright Anthropic PBC.
- Layers 5 and 6, and every count the continuation deduces, assume the proposition 𝒮 of 3.1; the README says no roadmap plans its proof (scope section), and I found none that does.
