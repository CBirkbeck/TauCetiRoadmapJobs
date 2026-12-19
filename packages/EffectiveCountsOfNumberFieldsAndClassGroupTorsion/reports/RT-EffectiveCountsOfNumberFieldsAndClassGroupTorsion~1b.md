<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39679#issuecomment-7871301696 -->
Red team round 1 pass b (claude) of 2ed640f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean, one commit of 18 December 2026, Apache-2.0), unrefereed by its own README; no refereed source found. Maintainers' decision 1 names another repository, the release this one rewrites, so it is not applied. No cited author matches the pull request's author. Lowest rung: Mathlib heights and Tau Ceti places.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 1 source (LSABC26, 10 of its files), none shared beyond five result titles of at most seven words; largest share LSABC26, 19 of 19 sections (the only source); contents compared with LSABC26's file layout: independent (Layers 1–4 draw on some twenty files in an order of the roadmap's own; 5.1–6.3 follow the five theorems of one file in order, an order the needs 5.2→5.1, 6.1→5.2, 6.2→6.1, 6.3→6.2 force).

**Research link:** Layer 6 is the count of rigid points from which LSABC26 (Sernau's rewriting of the Lean proofs of Alpöge et al., 2026) deduces its bounds for l-torsion in class groups, which it attributes to Brumer–Silverman, Duke, Zhang and Ellenberg–Venkatesh, and the upper bound in Malle's conjecture; this rests on LSABC26 src/Theorems/NumberFields.lean and the README summary.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository that rewrites the release a maintainers' decision names, and the decision names another repository. No finding: every statement, route, Check and example of the 19 sections was recomputed and holds, the three Lean statements say what the README says, every supplier citation and every library name resolves, and every source locator was opened. Accepted; one small correction and two format notes, none blocking. Six questions for the human reviewers are at the end.

## C01 — The route of 4.1 is called this roadmap's, but it is the source's argument with one count replaced

The sentence that closes the route of 4.1 ("This route is this roadmap's; it gives the constant 5", line 435) tells a reader that the source proves the lemma differently, and so sends anyone who wants the source's constant 49 explained to look for a second argument that does not exist. The source's proof (LSABC26, src/Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation`, lines 83–108 of the extraction of that file) has the same four steps in the same order: a finite set S of candidate polynomials, the nonzero product of its members of degree at most #S·κ, vanishing of the product on the grid U^k, and κ ≤ exp(T·H) with T = (κ+1)^k. The one difference is the first step: the source bounds #S by exp(48·T·H) from a general count of polynomials with coefficients of bounded height, and the README counts the rationals of height at most H directly, which gives (3e^(2H))^T and hence 5 in place of 49.

The smallest repair is the sentence itself: "The route is the source's, except that the polynomials are counted directly over ℚ; this gives the constant 5, and the statement keeps the source's 49, which is what Layer 6 uses."

## N01 — The needs line of 4.2 omits `Real.log_zero`, which its route uses

The route of 4.2 places r = 0 in the class (0, 0) "since log 0 = 0" (line 451); the needs line (line 453) lists `Real.log`, `Real.add_one_le_exp`, `Int.floor` and `SignType.sign`. Add `Real.log_zero`, which the Conventions and the supplier contracts already name.

## N02 — "A(d, n) increases with d" is monotone, not strict

In 1.2(iii) (line 80) the same sentence says that A(d, n) increases with d and that A(d, 0) = 65536 for every d. "Is nondecreasing in d and in n" would say what the route proves.

## Verified sound

Counts: 16 declarations of `Suggested.lean` read and compared with their elaborated types (the worker's elaboration of the file as it stands; no Lean was run in this pass and nothing was changed); 19 sections read (1.1, 1.2, 2.1–2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1–6.3); 61 source locators verified in 24 files of LSABC26 (each declaration found in the file the README names; the file src/Lib/Elimination/Polynomial/Combination.lean is cited without a declaration and exists); 49 Checks and 6 Examples recomputed; 74 library names opened at the pins; 5 supplier citations checked.

### Headline theorems and padding

Headlines from the README summary: the proposition 𝒮 (3.1, a hypothesis), "small hypersurfaces cover no large grid" (4.1), "rigid points are few" (6.3). All three are stated (`ShortTangentStatement`, `finite_and_ncard_le_of_small_hypersurfaces`, `finite_and_ncard_rigidPoints_le`). The other 13 declarations are the definitions these three need, each with a real body: `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily` (all used by 𝒮), `IsSlowVector`, `rigidPoints`, `GrowthScale` (used by 6.3). No declaration follows from one tactic or one library lemma, restates a definition or mirrors a Check; no `sorry` in data, no `set_option`, `theorem` throughout, imports are individual modules.

### Declarations of `Suggested.lean` against the README

| declaration | section | context that matters | compared with README | result |
|---|---|---|---|---|
| `placeOrd` | 2.1 | `[Field F] [NumberField F]`, by cases on the sum type | −`WithZero.log` of the valuation: a uniformiser has valuation exp(−1), so order 1; `WithZero.log 0 = 0`, so ord(0) = 0; 0 at infinite places | agrees |
| `placeStep` | 2.1 | same | log(`ringChar` of the residue field)/`ramificationIdx ℤ`; at (1+i) of ℚ(i): (log 2)/2 | agrees |
| `placeAbs` | 2.1 | same | `(FinitePlace.mk v).relativeAbsValue ℚ`, which is `w x ^ (localDegree)⁻¹` at the pin; (1+i) ↦ 2^(−1/2), 3 ↦ 1/3 at the inert prime; `w x` at infinity | agrees |
| `HasSizeOver` | 2.2 | any commutative ring | degree ≤ g, Σ natAbs ≤ 2^g, variables indexed by S; equivalent to the README's form by the renaming rule | agrees |
| `IsRelationOfSize` | 2.2 | F a number field | size g over `C '' S ∪ range X`, vanishing at y; the zero polynomial is a relation, as in the README | agrees |
| `tangentSpaceOfRelations` | 2.3 | `[Fintype ι]` in the signature | infimum of kernels of Σ_l (∂P/∂X_l)(y)·proj_l over all relations | agrees |
| `HasRelationOfDegreeHeight` | 2.4 | F a number field | P ≠ 0, degree ≤ κ, heights of coefficients on the support ≤ H; for H < 0 false on both sides | agrees |
| `logTangentNorm` | 2.5 | `[Fintype ι]`, classical | real suprema over finite types; over an empty ι both are 0 | agrees |
| `IsShortAt` | 2.6 | | ≤ 1 at `Sum.inl`, ≤ exp t at `Sum.inr`, quotient `u / x` with 0 where x_l = 0 | agrees |
| `HasShortFamily` | 2.6 | `(τ : Type*) [Fintype τ]` explicit | independence of the quotients, membership, Σ len ≤ ℓ | agrees |
| `IsSlowVector` | 2.7 | over ℚ | tangent, lattice at every prime of 𝓞 ℚ, box | agrees |
| `rigidPoints` | 2.7 | over ℚ | heights ≤ H, only slow vector 0, C ⊆ range y | agrees |
| `GrowthScale` | 2.9 | structure, 2 data fields, 4 proofs | the four inequalities of 2.9 | agrees |
| `ShortTangentStatement` | 3.1 | F, ι, τ in `Type`; all hypotheses explicit | hypotheses 1–6 in order; `(Q:ℝ)^κ·(Λ + (1+log d)^κ + log abs(disc)/d) ≤ B·ℓ`; conclusion (i) ∨ (ii) | agrees |
| `finite_and_ncard_le_of_small_hypersurfaces` | 4.1 | `hH : 1 ≤ H`; no k ≠ 0 | at k = 0 the hypothesis fails at the empty tuple, so the statement is vacuous there and true | agrees |
| `finite_and_ncard_rigidPoints_le` | 6.3 | `hS`, `hι`, `hg`, `hη`, `hH` all explicit | bound `Nat.tower 4 (σ.size (s+26)) · exp(H/σ.size s) · exp(Σ η)`; `Nat.tower c h` has c twos, `tower 0 h = h` | agrees |

### The adversarial pass, with the values computed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (i)–(iii) | S₃ on ℚ(∛2); C₃ on ℚ(ζ₇+ζ₇⁻¹); ℚ(√2); K = ℚ; a = 0 | transposition 3−2 = 1, 3-cycle 3−1 = 2; cyclic cubic: indices {0, 2}, so Ind(2) holds and Ind(3) fails; ℚ: one embedding, index 0; Ind(0) holds for all K | true | none |
| 1.2 (i)–(iii) | m = 0, 1, 2; d = 0, 1, 2; n = 0, 1 | U(2,2) = {ℚ, ℚ(i), ℚ(√2), ℚ(√−2)} (disc 1, −4, 8, −8); U(d,1) = {ℚ}; U(2,0) infinite; T₄(1) = 2^16 = 65536; (d·l+1)+40 = d·l+41; 40² = 1600, 41² = 1681 | true | N02 |
| 2.1 formula and API | (1+i) in ℚ(i); inert 3 in ℚ(i); 12 in ℚ; x = 0; n = 0 | N(𝔭)^(−ord/(e·f)) = p^(−ord/e); 2^(−1/2), 1/2; 9^(−1/2) = 1/3; (1/4)(1/3)(12) = 1; abs(0) = 0 < 1 and p ∣ 0 | true | none |
| 2.2 sizes | 2X²+2X+2; X−12; X²−2; 3a²−b; S = ∅ | sums 6, 13, 3, 4 against 2^g = 4, 8, 16; a·b: 2^g·2^g′; a+b: 2^g+2^g′ ≤ 2^(max+1) | true | none |
| 2.3 (i)–(v) | y = 12; y = (12, 144); d = a in (iv); P′ = 0 in (v) | lowest coefficient of a multiple of X−12 is ≥ 12 > 8; P(X₁, X₁²) has norm ≤ 8 and root 12, so is 0; derivative of X₂−X₁² along u is −24u₁+u₂; X_d−X_a+X_b has norm 3 ≤ 4 | true | none |
| 2.4 | empty tuple; H < 0; (t, t²); 12 | a nonzero constant has no zero; X/4 − 3: heights log 4, log 3 | true | none |
| 2.5 (i)–(v) | (3,9) at 3; (2,4) at 2; x = 12; x = 0; ι empty; infinite place | ξ = (1/3, 2/3): coordinates 3·(1/3) = 1, minor 0, norm 1; ξ = (1/3, 0): minor 2/3 of absolute value 3; Λ_12 = (1/3)ℤ; Λ_0 = ℤ; norm 0 on the empty tuple | true | none |
| 2.6 | x_l·e_l; x = 12, u = 4; τ empty | minors of e_l are the o_m, of absolute value ≤ 1; least nonzero element of (1/3)ℤ is 1/3, length −log 3 | true | none |
| 2.7 (i)–(iii) | y = 12; y = 0; ι empty; C ≠ ∅ with ι empty | slow iff v ∈ 4ℤ and abs(v) ≤ 12e^(−η), so rigid iff e^η > 3; the box at 0 forces v = 0 | true | none |
| Layer 2 example | y = (12, 144), g ∈ {2, 3} | v = q(1, 24), v/y = (q/12, q/6); at 2: v₂(q) ≥ 2; at 3: 3ξ₁ = q/4 and 2ξ₁−ξ₂ = 0; rigid iff min(12e^(−η₁), 6e^(−η₂)) < 4 | true | none |
| 2.8 (i)–(v) | X = 0, 1, 2; s = 0, 1, 2; k = 0, 1 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s+2; σ₁(0) = 3 > 1; 2·T₂(0) = 4 = T₂(1) | true | none |
| 2.9 (i)–(iv) and Checks | σ = 2; s ↦ 2^(s+1) | 8σ ≤ σ⁴ and σ+1 ≤ σ², so (8σ)^20(σ+1) ≤ σ^82; σ(s+8) ≥ σ^256; 3σ² ≤ σ⁴ ≤ σ(s+2); 4² = 16 > 8; s(s+1)+s+1 = (s+1)² ≤ (s+1)(s+2) | true | none |
| 3.1 (a)–(d) | F = ℚ; F = ℚ(i); τ = ∅; x = 0; x = 2; x = 2^N with N log 2 = ℓ, B = 1, Q ≥ 3 | bracket 1 over ℚ; λ + (1+log 2)^κ + log 2 over ℚ(i); x = 2^N: two terms of equal 2-adic valuation would need (j−i)·N ≤ 2N/Q, so (i) fails, and no relation of size g < N exists, so 𝒯 = ℚ and u = x gives (ii) with length 0 | consistent | none |
| 4.1 | k = 0; κ = 0; k = κ = 1; U = ∅ | #S ≤ (3e^(2H))^T; #S·κ ≤ exp(T(2H+log 3) + T·H) ≤ exp(5TH); k = κ = 1: 3e^(4H) ≤ e^(98H) | true | C01 |
| 4.2 | R = Y = 1; r = 0; r = 2, s = −2; R = 4 | 2(4RY+2)+1 ≤ 13RY; eleven classes; e^(1/2)−1 ≈ 0.65; ⌊8 log 1.1⌋ = 0, ⌊8 log 1.2⌋ = 1 | true | N01 |
| 5.1 | α empty; n = 3; x_c(a) = 12; x_c(a) = 0 | hypothesis 4: (8σ)^20(σ+1) ≤ σ(s+8); #M ≥ e^((n−1)L)(2n)^(−n); values ≤ (2e^((2b+1)L))^#α; n−1−#α(2b+1) ≥ 2 and (2n)^n·2^#α ≤ (4n)^n < e^(2L); abs(v_l) ≤ e^L/2 | true | none |
| 5.2 | all y_j equal; η = 0, L = log 2 | M₀ ≤ (σ(s+4)+1)σ(s) ≤ σ(s+4)²; M₀+M₀² ≤ σ(s+8); heights ≤ (2σ(s)+1)L; σ(s)(2σ(s)+1)+2 < σ(s+4)+1; 2·abs(2−1) ≤ 2 but 2·abs(1−2) > 1 | true | none |
| 6.1 | one point; ι empty | log₂(Q^κ) ≤ κ(6+κ²) ≤ κ⁴ = T₂(σ(s+16)+2); T₃(σ(s+16)+2) ≤ T₃(σ(s+22)); 49(κ+1)^(k+1)·L/Q = L | true | none |
| 6.2 | ι empty; η = 0 | 18σL ≤ L²/2 ≤ e^L for L ≥ 36σ; classes ≤ ∏ e^(η_l+2L); total e^(3#ιL+Ση) | true | none |
| 6.3 | y = 0 with η very negative; ι empty; y = 12 | 3σ(s)·H/(3σ(s)²) = H/σ(s); e^(3σL₀) ≤ 2^(6σL₀) ≤ 2^(T₃(σ(s+26))) by 2.9(iii) with x = 6σ(s); bound < 1 once η < −log T₄ − H/σ(s) while 0 is rigid | true | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticStatisticsPartI §0.7 | yes, on main ("0.7 Discriminant-ordered fields", item *Number fields ordered by discriminant*) | yes: embedded fields are the finite-dimensional intermediate fields of a field A of characteristic 0 | the count n/#Aut of representatives is stated there for A algebraically closed, as the contract says |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main (item *Malle invariants of a permutation group*) | yes: ind(g) = n − orbits, and "ind(g) = #support(g) − #cycles(g) for g ∈ S_n" | the definition there is for g in a transitive G ≠ 1; the formula for every g ∈ S_n is the bullet used |
| 1.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | same section |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: the convention with `Algebra.IsUnramifiedIn` and *Hermite: finitely many extensions of bounded degree unramified outside a finite set*, naming the Tau Ceti declaration the route uses | the pinned `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` is stated for the intermediate fields of an arbitrary Ω, as the route says |
| Conventions (class-group torsion) | ArithmeticStatisticsPartIV §3.1 | yes, on main (item *Torsion count of class groups*) | yes: h_m(K), 1 ≤ h_m(K), h₁(K) = 1, invariance under isomorphism | used by no route |

All four suppliers are on main; in the merge order they stand before this roadmap. The record of the planned supplier statement on step-normalised places is a section of this roadmap (2.1), with the sentence saying that it belongs with the layer on places, completions and the product formula of the completed roadmap GlobalNumberFields; that layer exists under that title. No gap, no "must provide" line.

### Ownership against open work

Searched the roadmaps on main and the open roadmap pull requests at their heads, by object: log tangent norm, short tangent statement, short family, relation of size, growth scale, tower of twos, step of the value group, rigid points in this sense, relations of bounded degree and height: no other owner. The absolute value at a prime normalised on ℚ is in the pinned Tau Ceti (`NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.toPlace`), and the README cites those declarations and plans only the order and the step. ExplicitConsequencesOfAbc and its Part II (open) state none of these objects. The pinned Tau Ceti has no order, step, log tangent norm or growth scale.

### Mechanical checks

    depcheck: 51 roadmaps, 178 edges, 0 problem(s)
    sections: 0 finding(s) against a50cc425bf18 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Sources

The statement 𝒮 was compared clause by clause with LSABC26, src/New/Vojta/TangentVectors/Main.lean, `LogTangent.hasBoundedHeightRelation_or_hasShortFamily` (lines 295–300 of the extraction of that file) and the `variable` line before it (lines 234–235): an embedding of τ in ι, #ι ≤ B, heights ≤ B·ℓ, 0 < g ≤ 2^2^L, κ ≥ 2^2^((8B)^20(L+1)), R ≥ 2, R^κ(Λ + degreeDiscrError) ≤ B·ℓ, with degreeDiscrError = (1+log d)^κ + log of the root discriminant (src/Lib/NumberField/Discriminant/Basic.lean, line 103); the class hypothesis has an instance for every number field (src/New/WittVanishing/Range.lean, line 79). The definitions 𝒮 rests on agree with the source's: the absolute value with base exp(step) and step (log p)/e (src/Lib/NumberField/Place/Basic.lean, lines 59–78), ord(0) = 0 (src/Lib/NumberField/Place/TorusLocalHeight.lean, lines 31–37), the norm with its sides and minors (src/New/Vojta/TangentVectors/Defs.lean, lines 114–116), short vectors and families (lines 265, 276–278), the tangent space of all relations of size g that vanish (src/Lib/Elimination/Derivation/Tangent.lean, line 51; src/Lib/Polynomial/Derivative/Jacobian.lean, line 28), relations of bounded height (src/Lib/Height/Hypersurface.lean, lines 32–34). The statements 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 6.3 carry the hypotheses and constants of the source's theorems (49; 18; T₂(σ(s+8)); T₂(σ(s+16)) and σ(s+4)+1 points; T₃(σ(s+22)); e^(3·#ι·L); T₄(σ(s+26))). The constants A and B are those of the five statements of Statements.lean (lines 733–795 of its extraction).

Source independence: 12 passages compared with 1 source (LSABC26, 10 of its files), none shared beyond five result titles of at most seven words; largest share LSABC26, 19 of 19 sections (the only source); contents compared with LSABC26's file layout: independent (Layers 1–4 draw on some twenty files in an order of the roadmap's own; 5.1–6.3 follow the five theorems of one file in order, an order the needs 5.2→5.1, 6.1→5.2, 6.2→6.1, 6.3→6.2 force).

Research link: Layer 6 is the count of rigid points from which LSABC26 (Sernau's rewriting of the Lean proofs of Alpöge et al., 2026) deduces its bounds for l-torsion in class groups, which it attributes to Brumer–Silverman, Duke, Zhang and Ellenberg–Venkatesh, and the upper bound in Malle's conjecture; this rests on LSABC26 src/Theorems/NumberFields.lean and the README summary.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean, one commit of 18 December 2026, Apache-2.0), unrefereed by its own README; no refereed source found. Maintainers' decision 1 names another repository, the release this one rewrites, so it is not applied. No cited author matches the pull request's author. Lowest rung: Mathlib heights and Tau Ceti places.

## Not verifiable

- The truth of 𝒮. It is a hypothesis here; the source's proof (its Witt-vanishing development) was not read, and its README says no person has read it in full. What was checked is that 𝒮 is the source's stated theorem and that it survives the degenerate instances of the table.
- Whether `Subring.logHouseBall ⊤ Λ` of the source is exactly "algebraic integers of house at most exp Λ": its definition lies in a file the README does not cite; the source's docstring (Main.lean, line 286 of the extraction) says so.
- Elaboration: no Lean was run in this pass; the comparison used the elaborated types of the file as it stands.

## Source issues

- none

## For the human reviewers

- Scope: the sole source LSABC26 is an unrefereed Lean repository (lsernau/abc-lean) rewriting the release decision 1 names; the decision names AndrewVSutherland/alpoge-anon-claude, whose README lists a class-groups-and-fields statement; rigid points there were not verified.
- Scope: every theorem of Layers 5 and 6 assumes the proposition 𝒮 of 3.1; the README plans no proof of it and says no other roadmap does (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`, line 604).
- Scope: the title names counts of number fields and class-group torsion; no target states either, and Layer 1 is used by no later section (README lines 3 and 44).
- Licence: LSABC26's README gives Apache-2.0, copyright Anthropic PBC; `Suggested.lean`'s `GrowthScale`, `rigidPoints`, `IsSlowVector`, `HasShortFamily`, `HasRelationOfDegreeHeight` and `ShortTangentStatement` follow its src/Lib/Growth/Scale.lean, src/New/Corollaries/FieldCount/RigidPoints.lean, src/New/Vojta/TangentVectors/Defs.lean and Main.lean, src/Lib/Height/Hypersurface.lean.
- Licence: the titles of 4.1, 5.2, 6.1, 6.3 and 2.3(v), and the worked examples 12, (t, t²) and x_l·e_l, are those of the source's docstrings (RigidPoints.lean, Defs.lean, Tangent.lean).
- Personal mathematics: the pull request's git author is CBirkbeck; the source names Luke Sernau and Alpöge et al.; no name matches.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2ed640fd68dbd624add800b06580e4be1fff9517", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
