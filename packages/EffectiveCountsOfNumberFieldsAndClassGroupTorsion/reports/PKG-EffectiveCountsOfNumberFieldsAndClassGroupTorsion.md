# PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsion

The package expands the accepted design (review REV-DESIGN~2: accepted, 0 findings, corrections C01, C02 and note N01) into `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`. The design's layers, numbering (Layer k with lettered headings), targets, Checks and worked examples are all kept. `design/plan.json` is unchanged. `sources.toml` is unchanged: no new source is cited and no text was requested (no `needs-references.toml`).

## Headline theorems

| headline | README | status | Lean |
|---|---|---|---|
| The short-tangent statement 𝒮 | 3.1 | stated as a proposition (a definition with a real body); the roadmap plans no proof of it, so no theorem asserts it | `ShortTangentStatement` |
| Small hypersurfaces cover no large grid | 4.1 | stated | `finite_and_ncard_le_of_small_hypersurfaces` |
| Rigid points are few (under 𝒮) | 6.3 | stated, with 𝒮 as hypothesis | `finite_and_ncard_rigidPoints_le` |

Every headline is statable at the pins; the module docstring says so. Considered and not taken as headlines: 5.1, 5.2, 6.1 and 6.2 (the steps toward 6.3), 1.2(ii) (its finiteness clause is a case of Tau Ceti's Hermite theorem), 3.1(a)–(d) (elementary properties of 𝒮). They stay in the README only.

Definitions that `Suggested.lean` adds only to make these statable, each with a real body on pinned carriers: `placeOrd`, `placeStep`, `placeAbs` (2.1, on `TauCeti.GlobalNumberFields.Place`), `HasSizeOver`, `IsRelationOfSize` (2.2), `tangentSpaceOfRelations` (2.3, an infimum of kernels), `HasRelationOfDegreeHeight` (2.4), `logTangentNorm` (2.5, a supremum over coordinates and minors), `IsShortAt`, `HasShortFamily` (2.6), `IsSlowVector`, `rigidPoints` (2.7), `GrowthScale` (2.9, a structure of two sequences and four inequalities). No sorry'd data, no `set_option`, no `lemma`, no example.

The first draft reused several identifiers of the source (`relationTangentSpace`, `HasBoundedHeightRelation`, `IsSlowLogTangent`, and all six field names of the source's growth-scale structure). They were renamed to the names above, and the bodies of `HasRelationOfDegreeHeight` and `rigidPoints` were reordered, so that the Lean file is written independently of the source's code.

## Review notes applied

- **C01 (Hermite through Tau Ceti): applied.** Route (ii) of 1.2 now reaches the finiteness of U(d, m) through `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (checked at the pin: TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean, line 214; variables `K Ω` with `[Field K] [NumberField K] [Field Ω] [Algebra K Ω]`), applied with K = ℚ, Ω = A and S the primes of 𝓞_ℚ over the primes dividing m, keeping ArithmeticGaloisDuality §R02.3.1 as the statement. The passage from primes of 𝓞_ℚ to prime numbers cites Mathlib `Rat.ringOfIntegersEquiv`. The detour through the relative algebraic closure is gone from that route, and with it `IsSepClosure.of_isAlgClosure_of_perfectField` from the Needs line and the Mathlib contract (no other section uses it). The Tau Ceti contract lists the declaration with its hypotheses; the ArithmeticGaloisDuality contract says it is used through that realisation; the Scope bullet says Tau Ceti already has the theorem.
- **C02 (6.3 gloss): applied.** "with a constant that depends only on the level s" is now "with the factor T₄(σ(s+26))·e^(Σ_l η_l) in front, which does not depend on H".
- **N01 (towers on Needs lines): applied.** 5.2 and 6.2 add Tau Ceti `Nat.tower`; 6.3 adds `Nat.tower` and `Nat.monotone_tower`.

## Corrections made in this package

- **6.2, first Check.** "For ι empty the set is {()} and the bound is 1" is false for C ≠ ∅: the empty tuple has no coordinates, so C ⊆ range fails and the set is empty. The Check now reads: the bound is 1, and the set is {()} when C = ∅ and empty otherwise. (The bound holds in both cases; the statement of 6.2 is unaffected.)
- **2.1, the carriers named.** The residue characteristic is Mathlib's `ringChar` of 𝓞_F/𝔭, the ramification index Mathlib's `Ideal.ramificationIdx` of 𝔭 over ℤ, and ord_𝔭 is minus Mathlib's `WithZero.log` of the 𝔭-adic valuation; the definition gives |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭) directly, and the identification with Mathlib's `adicAbv` for the base exp(step_𝔭) > 1 moved to the API list as a fact to prove. Same object; the Needs line and the Mathlib contract name the three carriers.
- **Wording.** Five sentences of the layers (2.2 definition, 2.2 monotonicity, 2.3(iii), 2.5(v), 4.1) and the two Summary bullets of 4.1 and 6.3 shared a run of 9 to 12 words with the source (notion names or formulas: "has size g over S if it is the value", "then U has at most exp(49(κ+1)^k H) elements", "where r is the product of the primes p", and so on) and were reworded, as were six docstrings of the Lean file. A scan of the README and `Suggested.lean` against the 64 cached files of the source now finds no shared run of 9 words other than the work's own title in References; at 8 words it finds standard phrases ("is an algebraic integer if and only if", "is a zero of a nonzero polynomial of") and notion names.
- **Conventions.** New bullet *Formal statements*: what `Suggested.lean` states, and that it quantifies over number fields and finite index sets in the lowest universe, which loses nothing.
- Each section with a declaration ends with a `Lean:` sentence naming it (2.1–2.7, 2.9, 3.1, 4.1, 6.3). One bare `normalizedAbsValue` in 2.1 is now fully qualified.

## What the README could not support

Nothing statable is missing. The proposition 𝒮 has no planned proof in this roadmap or any other (the scope paragraph says so, as the design did); Layers 5 and 6 assume it. The accepted review flags the roadmap as possibly out of scope for a human decision (its only source is an unrefereed Lean repository); that question is unchanged by this package.

## Notions moved down from later roadmaps

None. No section cites a roadmap later in the merge order.

## Supplier additions

None to another roadmap. The one `gaps` entry of the plan, `step-normalised-places`, is realised as this roadmap's own section 2.1, with the sentence saying it belongs with GlobalNumberFields' places: GlobalNumberFields is a completed roadmap (content `Completed/GlobalNumberFields`), and its one open pull request is a revision on regulator bounds and order Picard functoriality, which adds no step normalisation. `additions.json` has one own-section record (slug `step-normalised-places`, supplier this roadmap, layer 2, id 2.1, title "(a) Places with the step normalisation").

## Duplication sweep (by object)

| object | searched | result | action |
|---|---|---|---|
| Hermite finiteness for intermediate fields of any Ω | Tau Ceti RestrictedRamification | `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` | 1.2 route cites it (C01); 1.2(ii) stays as this roadmap's corollary for U(d, m) |
| absolute value p^(−ord/e) extending abs_p | Mathlib (`adicAbv` takes any base), Tau Ceti (`normalizedAbsValue`, `normAbs` are other normalisations), roadmaps (grep "ramification index.*absolute value", "1/e") | no owner; DiophantineApproximationAndTranscendence mentions the ℚ_p-normalised modulus p^(−ord/e) once inside a Yu adapter, without defining it as an object | 2.1 kept as own section |
| towers 2^t·T(y) ≤ T(y+t), growth scales | Tau Ceti Data/Nat/Tower.lean (only `tower`, `tower_zero`, `tower_succ`, `tower_succ'`, `monotone_tower`); grep "GrowthScale": Tau Ceti's module TauCeti/Analysis/SpecialFunctions/Log/GrowthScale.lean is about logarithmic growth bounds of entire functions, another notion | absent | 2.8(v), 2.9 kept |
| sizes of integer polynomials (ℓ¹ norm ≤ 2^g), relations of size g, tangent spaces to relations | Mathlib, Tau Ceti (`def .*Size`, `TangentSpace`), roadmaps ("relations of size", "log tangent", "short tangent") | absent | kept |
| relations of bounded degree and height | Tau Ceti (`absLogHeight₁ (… coeff …)`) | absent | kept |
| vanishing on a grid | Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` | cited, not restated | already a route input |
| index of a permutation | ArithmeticStatisticsPartV §3.9; Tau Ceti (cycle-type files) | §3.9 owns it; Tau Ceti has no Malle index | cited, as designed |
| unramified outside m | roadmaps grep "unramified outside m" | no match | kept (1.2) |
| rigid points, slow vectors | roadmaps grep "rigid point" (all hits are rigid analytic geometry) | no owner | kept |

Nothing was deleted: no target of the design exists elsewhere as stated. The closest roadmaps of the overlap list (ExplicitConsequencesOfAbcPartII, SubspaceTheorem, ExplicitConsequencesOfAbc, DiophantineApproximationAndTranscendence, GlobalFields; ArithmeticStatistics, EffectiveBoundsPartII on main) were read in the design rounds; the greps above confirm no shared object.

Ownership against open pull requests: checked through `roadmaps grep` over the 412 open heads (index 2026-12-19T14:38Z) and the 52 sibling folders listed. No open roadmap owns any object of this roadmap. No `Suggested.lean` declaration takes the fully qualified name of a declaration in another roadmap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | yes, on main (heading "0.7 Discriminant-ordered fields", label "Number fields ordered by discriminant"); unchanged at the head of the open revision that changes that roadmap | yes: embedded fields as the finite-dimensional intermediate fields of a characteristic-0 field; multiplicity n/#Aut(K) | none |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main (label "Torsion count of class groups") | yes: h_m(K), 1 ≤ h_m(K), h₁(K) = 1 | for the continuation |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main (subsection "Malle invariants of a permutation group") | yes: ind(g) = n − #orbits, and the bullet "ind(g) = #support(g) − #cycles(g) for g ∈ S_n" | none |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main; unchanged at the heads of the two open pull requests that change that roadmap | yes: the convention via `Algebra.IsUnramifiedIn`, and the Hermite label, realised by the Tau Ceti declaration it names | C01 |

## Elaboration

`lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/Suggested.lean`, run from the content checkout (after `lake build TauCeti.Data.Nat.Tower`, whose object file was missing): no errors; exactly 2 warnings, both `declaration uses 'sorry'` (lines 190 and 202, the two theorems). No other message. Imports: five Mathlib modules and two Tau Ceti modules, from `#min_imports` plus `Mathlib.Algebra.MvPolynomial.PDeriv` and `Mathlib.RingTheory.RamificationInertia.Ramification` named explicitly; the file elaborates with that header.

`#check @` comparison: the 13 definitions, the constructor of `GrowthScale` and both theorems, in one scratch file run on the final file. Every declaration carries its binders in its own signature (no section `variable`s), and each elaborated type matches its README statement: `[NumberField F]` on every number-field definition (matching "F a number field"), `HasSizeOver` over any commutative ring (as 2.2 says), `[Fintype ι]` where the README has a finite index set, `1 ≤ k` and `1 ≤ H` in 4.1, and `ShortTangentStatement`, `card ι ≤ σ.size s`, `g ≤ σ.size s`, `0 ≤ η l` and `0 ≤ H` in 6.3. Nothing changed. Two proved scratch tests (not in the file) confirmed that the log tangent norm on an empty index set is 0 and that the step-normalised absolute value of 1 at a prime is 1.

Library names: the 54 backticked Mathlib and Tau Ceti names of the README were `#check`ed at the pins (two scratch files, one importing Mathlib and one the Tau Ceti modules): all resolve. `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere (it does not check library names on this host, hence the manual check).

## Adversarial pass

Every statement, definition and Check was recomputed; rows marked "changed" are the ones this package wrote or altered.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `placeOrd` (2.1) | ℚ at 2, x = 12; x = 0; uniformiser | Mathlib intValuation r = exp(−count), so valuation of 12 at (2) is exp(−2), log = −2, ord = 2; x = 0: log 0 = 0, ord 0; π: ord 1 | sign correct | new Lean |
| `placeStep` (2.1) | ℚ at p; ℚ(i) at (1+i); infinite place | ringChar(ℤ/p) = p, e = 1: log p; ringChar 𝔽₂ = 2, e = 2: (log 2)/2; 0 | holds | new Lean |
| `placeAbs`, 2.1 API and Checks | ℚ(i): 1+i, 2; ℚ: 12; x = 0, 1 | exp(−(log 2)/2) = 2^(−1/2); exp(−2·(log 2)/2) = 1/2 = abs_2(2); product formula value N^(−2) = 1/4 ≠ 1/2; 12: 1/4, 1/3, 1 (p ≥ 5), 12, product 1; abs(0) = 0; abs(1) = 1 (proved in scratch); abs(x)^(e f) = exp(−ord·f·log p) = N^(−ord) | holds | rewritten carrier wording |
| 2.1 restriction | ℚ ⊆ ℚ(i) at 2 | step_2 = log 2 = 2·(log 2)/2 = e·step; ord_𝔭(2) = 2 = e·ord_2(2) | holds | none |
| `HasSizeOver`, `IsRelationOfSize`, 2.2 Checks | 2X²+2X+2; X−12; X²−2; 3a²−b; S = ∅; g = 0 | Σ abs(c) = 6 ≤ 8, > 4: size 3 not 2 (max-coefficient variant gives 2); 13: size 4 not 3; 3 ≤ 4; 4 ≤ 4; over ∅ the integers n with abs(n) ≤ 2^g; X_s has Σ = 1 ≤ 2^1; sum rule 2^g + 2^g′ ≤ 2^(max+1) | holds | monotonicity bullet reworded |
| `tangentSpaceOfRelations`, 2.3(i)–(v) and Checks | 12 ∈ ℚ¹; (12, 144); d = a in (iv) | lowest coefficient −12·q(0), abs ≥ 12 > 8, so 𝒯_g(12) = ℚ for g ≤ 3; X−12 size 4 gives 0; (12,144): 𝒯₁ = ℚ² (12a+144b+c = 0 with abs sum ≤ 2 impossible), 𝒯₂ = 𝒯₃ = line (1, 24) from −24u₁+u₂, 𝒯₄ = 0; X_d − X_a + X_b has Σ = 3 ≤ 4; d = a gives X_b, u_b = 0, consistent | holds | (iii) reworded |
| `HasRelationOfDegreeHeight`, 2.4 | 12 with X/4 − 3; (t, t²); H < 0; empty tuple | heights log 4, log 3, degree 1; X₂ − X₁², height 0; a nonzero P has a support coefficient of height ≥ 0 > H; constant nonzero never vanishes; `∀ m ∈ support` vs all coefficients agree for H ≥ 0 (zero coefficients have height 0) | holds | new Lean |
| `logTangentNorm`, 2.5 and Checks | (3, 9) at 3; (2, 4) at 2; 12; 0; ι = ∅ | ξ = (1/3, 2/3): coordinates (1/3)·3 = 1, minor 2/3 − 2/3 = 0, norm 1; ξ = (1/3, 0): minors ±2/3 of abs 3, norm 3 (independent-pole variant gives 1); at 2 only o₁ is a unit: ξ₁ ∈ ½ℤ₂, ξ₂ ∈ ℤ₂, minor 2ξ₁ − ξ₂ integral; Λ_12 = (1/3)ℤ; Λ_0 = ℤ; empty: both suprema over empty types are 0 (proved in scratch) | holds | (v) reworded |
| `IsShortAt`, `HasShortFamily`, 2.6 Checks | x = 12, u = 4; x_l·e_l; τ = ∅ | u/x = 1/3: at 3 (1/3)·3 = 1, at 2 abs = 1 with s = 0 (abs_2(2) = 1/2 ≠ 1), at ∞ 1/3 = e^(−log 3); e_l: coordinates 1, minors integers; empty family sum 0 ≤ ℓ iff ℓ ≥ 0 | holds | new Lean |
| `IsSlowVector`, `rigidPoints`, 2.7 and Layer 2 example | 12 with g ≤ 3; 0; ι = ∅; (12, 144) | v ∈ 4ℤ, abs(v) ≤ 12e^(−η): rigid iff e^η > 3; 0 rigid for all η, H ≥ 0; (12,144): q ∈ 4ℤ from q/12 ∈ ℤ₂, at 3 q/4 ∈ ℤ₃ and minor 2q/12 − q/6 = 0, box abs(q) ≤ 12e^(−η₁) and ≤ 6e^(−η₂) (24q ≤ 144e^(−η₂)) | holds | new Lean, body reordered |
| 2.8 | X = 0, 1, 2; s = 0, 1, 2 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s+2; σ₁(0) = 3 > 1^2; 2·T₂(0) = 4 = T₂(1); 2^a(2^t − 1) ≥ t | holds | none |
| `GrowthScale`, 2.9 and Checks | σ_X; s ↦ 2^(s+1) | 2^(s(s+1)) ≥ s+1 (s = 0, 1: 1 ≥ 1, 4 ≥ 2); s(s+1)+s+1 ≤ (s+1)(s+2); 8σ ≤ σ⁴ at σ = 2 (8 ≤ 16), (8σ)^20(σ+1) ≤ σ^82 ≤ σ^256; 3σ² ≤ σ⁴; 4² = 16 > 8 | holds | new Lean |
| `ShortTangentStatement`, 3.1(a)–(d), Checks | ℚ; ℚ(i); τ = ∅; B = 0 | bracket ≥ 0 + 1 + 0 since log d ≥ 0 and abs(disc) ≥ 1, Q^κ ≥ 1, so Bℓ ≥ 1: B ≥ 1, ℓ > 0; ℚ: bracket 1; ℚ(i): log 4 / 2 = log 2; B = 0 contradicts 6; x = (2): X − 2 heights 0, log 2 | holds; Lean matches the source theorem's hypotheses and conclusion | new Lean |
| 4.1 statement, route, Checks | κ = 0; k = κ = 1; k = 0 | (2e^H+1)e^H ≤ 3e^(2H); T = (κ+1)^k > κ; T ≤ e^(TH); log 3 < 2H; exp(2TH + TH + TH) ≤ exp(5TH) ≤ exp(49TH); κ = 0 forces U = ∅; root of aX + b has height ≤ 2H, ≤ 3e^(4H) ≤ e^(98H); U⁰ = {()} has no relation | holds | statement reworded; new Lean |
| 4.2 | R = Y = 1; R = 4; r = 2, s = −2 | 2(4RY+2)+1 = 8RY+5 ≤ 13RY; 11 values; e^(1/2) − 1 = 0.649; ⌊8 log 1.1⌋ = ⌊0.762⌋ = 0, ⌊8 log 1.2⌋ = ⌊1.459⌋ = 1; R·4 > 2 | holds | none |
| 5.1 route | α = ∅ (n ≥ 3); x_l = 0; 12 | #M ≥ e^((n−1)L)(2n)^(−n); values ≤ (2e^((2b+1)L))^#α; (n−1−#α(2b+1))L ≥ 2L > n log(4n) ≥ n log(2n) + #α log 2; abs(v_l) ≤ e^L/2; q = 6 ≤ e^(2 log 12) = 144 | holds | none |
| 5.2 route and Checks | σ = 2; η = 0, L = log 2 | (σ(s+4)+1)σ(s) ≤ σ(s+4)²; M₀ + M₀² ≤ σ(s+4)^5 ≤ σ(s+8); (2σ+1)L ≥ 2σL + log 2; 2σ² + σ + 2 = 12 ≤ 2^16; 2·abs(2−1) = 2 ≤ 2 but 2·abs(1−2) = 2 > 1 | holds | Needs line (N01) |
| 6.1 route | one point; ι = ∅ | log₂ 49 < 6; κ ≥ 16: 6 + κ² ≤ κ³; κ⁴ = 2^(2^(a+2)) = T₂(a+2); a+2 ≤ σ(s+22); 49(κ+1)^(k+1)·L/Q = L | holds | none |
| 6.2 route and Checks | ι = ∅ with C = ∅ and C ≠ ∅; y_l = 0 | 18σL ≤ L²/2 iff L ≥ 36σ; L²/2 ≤ e^L; product e^(3#ιL + Ση); ι = ∅, C = ∅: set {()}, 1 ≤ 1; C ≠ ∅: set empty, 0 ≤ 1 | statement holds; old Check false for C ≠ ∅ | Check corrected; Needs (N01) |
| 6.3 statement, route, Checks, Lean | η → −∞ at y = 0; ι = ∅, C = ∅; y = 12 | 3σ² ≤ σ⁴ ≤ σ(s+3); σ(s+3)L ≥ B₀·H/B₀ = H; 3σ·H/(3σ²) = H/σ; e^3 = 20.09 ≤ 2^6 = 64; 6σ(s) ≤ 2^(σ(s+25)); y = 0 count stays 1 while the bound falls below 1, so η ≥ 0 is needed; empty: 1 ≤ T₄(σ(s+26)) | holds | gloss (C02), Needs (N01), new Lean |
| 1.1 and Checks | ℚ(∛2) (S₃); cyclic cubic; ℚ(√2); n = 1 | transposition 3 − 2 = 1, 3-cycle 3 − 1 = 2; moved-points variant gives 3, nontrivial-cycles variant gives 1; n = 1: 0 | holds | none |
| 1.2(i)–(iii), route (ii), Checks | m = 0, 1, 2; d = 0, 1, 2 | discriminants −4, 8, −8: #U(2,2) = 4; "disc divides m" variant keeps only ℚ; U(2,0) infinite; T₄(1) = 65536; 40² = 1600, 41² = 1681; the Tau Ceti set with K = ℚ, Ω = A, n = d, S finite iff m ≥ 1 | holds | route rewritten (C01) |
| Formal statements bullet | universe | every number field is isomorphic to one in `Type` (a finite extension of ℚ), every finite set to some `Fin n`; 𝒮 and all counts are invariant under isomorphism | true | new |

## Dependency check

```
depcheck: 50 roadmaps, 175 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The roadmap stands in the merge order (line 128 of ORDER.txt).

## Section check

```
sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- Full gate on a scratch copy of the three files: every count 0 (set_option, latex, tex, sorry-data, statement-hygiene, imports, readme-ids-missing, layer-ids, target-ids, depcheck, metadata, source-material, …) except `git=1`, which is the scratch copy not being a git repository.
- The worker's own checks, run locally: citation signs on supplier lines `[]`; file checks of the README, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and this report `[]`; manifest check `[]`; the package's additions check (`package_problems`) `[]`.
- `metadata.toml`: `topic = "math.NT"` and `core = true` (number theory).
- Overlaps: no open pull request changes this roadmap; no id it cites is dropped at any open head (ArithmeticStatisticsPartI §0.7 at the head of its open revision, ArithmeticGaloisDuality §R02.3.1 at the heads of the two open pull requests that change it, all present).

## Untrusted text

Nothing in the sources, the roadmaps or the pull requests read for this job asked for any action.
