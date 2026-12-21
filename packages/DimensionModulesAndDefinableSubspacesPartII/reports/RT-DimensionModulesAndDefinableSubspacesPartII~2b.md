<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40768#issuecomment-7903460447 -->
Red team round 2 pass b (claude) of e672151

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: mathematics (algebra: lattices of submodules with a real value, completions, rank functions). The headlines (9.2, 10.2 with 10.5, 11.1, 12.3–12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c (2026, unrefereed, machine-written by its own README; seven files read). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it, so I do not apply it. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 1 source (the statements of 9.3, 11.1, 12.1, 12.2, 13.1(a)–(d) and 13.5, the routes of 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c) and 13.3 (P3), (P4), the Summary bullets on subquotients and log volumes, the heading of Layer 11 and the docstrings of `CalculusData.IsSubquotient` and `LogVolumeFunction`, against Completion.lean, GeneratedHom.lean, Subquotient.lean and LogVolume.lean of LSABC26); none shared beyond formulas and runs of at most five words ("A matrix without rows has", LSABC26 LogVolume.lean line 214; the heading of Layer 11 is the bold title of the docstring at GeneratedHom.lean line 34); largest share LSABC26, 20 of 20 source notes; contents compared with LSABC26's folder New/Foundations/RankModule, which has no table of contents: independent (Layers 9 and 10 split Completion.lean in the opposite order, 10.3–10.6 and 9.1 have no counterpart, and the order 9 → 10 → 13 is forced by the needs of 10.5, 13.4 and 13.5).

**Research link:** the README presents log-volume functions as extending the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (13.1, Checks; Scope); the docstrings of LSABC26 (Sernau, with Alpöge et al., 2026) present completion, subquotients and log volumes as the foundations of its Gaussian-model and reduction steps. No refereed result that uses the headlines was found; the line rests on both texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The supplier citations on the needs lines are written without a section sign, and in that form the section check reads none of them, although those of three of the four suppliers resolve today when signed

   Every `*Needs:*` line and Dependencies paragraph cites the other roadmaps as a name followed by a bare number: "ContinuousRankLatticesAndFiltrations 9.3; ContinuousRankLatticesAndFiltrations 10.1; ContinuousRankLatticesAndFiltrations 11.6" (10.6, line 262), "RealisationOfMatrixRankFunctionals 1.1" (13.1 and 13.2, lines 474 and 502), and the citations of LatticeSystemsWithRealScalingAndPlaces in the Dependencies of Layer 12 (line 442). The consequence is that the supplier edges of 10.6, 13.1 and 13.2 are invisible to the tools that build the order of sections and of roadmaps from these lines, and that a cited section which is renumbered or removed in a supplier is not noticed: two of the bare numbers, 9.3 and 10.1, are also sections of this roadmap. I tested it on a copy of the README. With the citation on line 262 changed to the non-existent "ContinuousRankLatticesAndFiltrations 99.9", the section check still reports `0 finding(s)`; with the same citation written "ContinuousRankLatticesAndFiltrations §99.9" it reports `UNRESOLVED: … ContinuousRankLatticesAndFiltrations §99.9: not in the README`. So in the bare form nothing is checked.

   The smallest repair, tested: write the citations of ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces with the sign, on the needs lines of 10.6, 13.1 and 13.2 and in the Dependencies paragraphs of Layers 10, 12 and 13 ("ContinuousRankLatticesAndFiltrations §9.3; ContinuousRankLatticesAndFiltrations §10.1; ContinuousRankLatticesAndFiltrations §11.6", "RealisationOfMatrixRankFunctionals §1.1", and so on). With exactly that change the section check reads them against the open heads of those roadmaps and reports `0 finding(s)`. The citations of the base roadmap are the subject of C01.

**Summary.** Possibly out of scope: every headline rests on one unrefereed Lean repository, a rewriting of the release the maintainers' decision names, not that release. One finding (S01, P2), two small corrections and one format note. All nine remarks of round 1 are repaired at this head, and no repair introduced an error. I read every line of `packages/DimensionModulesAndDefinableSubspacesPartII/README.md` and `Suggested.lean`, recomputed the 21 sections with their routes and Checks, opened every cited section of the four supplier roadmaps, every Mathlib name at the pin and seven files of the source. No statement, route or Check is false, vacuous or unowned; the one finding is about how the supplier citations are written, which hides them from the section check.

Source independence: 21 passages compared with 1 source (the statements of 9.3, 11.1, 12.1, 12.2, 13.1(a)–(d) and 13.5, the routes of 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c) and 13.3 (P3), (P4), the Summary bullets on subquotients and log volumes, the heading of Layer 11 and the docstrings of `CalculusData.IsSubquotient` and `LogVolumeFunction`, against Completion.lean, GeneratedHom.lean, Subquotient.lean and LogVolume.lean of LSABC26); none shared beyond formulas and runs of at most five words ("A matrix without rows has", LSABC26 LogVolume.lean line 214; the heading of Layer 11 is the bold title of the docstring at GeneratedHom.lean line 34); largest share LSABC26, 20 of 20 source notes; contents compared with LSABC26's folder New/Foundations/RankModule, which has no table of contents: independent (Layers 9 and 10 split Completion.lean in the opposite order, 10.3–10.6 and 9.1 have no counterpart, and the order 9 → 10 → 13 is forced by the needs of 10.5, 13.4 and 13.5).

Research link: the README presents log-volume functions as extending the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (13.1, Checks; Scope); the docstrings of LSABC26 (Sernau, with Alpöge et al., 2026) present completion, subquotients and log volumes as the foundations of its Gaussian-model and reduction steps. No refereed result that uses the headlines was found; the line rests on both texts.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: mathematics (algebra: lattices of submodules with a real value, completions, rank functions). The headlines (9.2, 10.2 with 10.5, 11.1, 12.3–12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c (2026, unrefereed, machine-written by its own README; seven files read). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it, so I do not apply it. No source author matches the pull request's author.

## Earlier remarks, verified at this head

Round 1 raised no finding; its small corrections and format notes are checked here one by one.

- **Pass a, C01 (Summary overstated the two comparisons): repaired.** Line 12 now reads "for strict calculi whose arity one has a least and a greatest subspace, the completion here is that of measured systems of ContinuousRankLatticesAndFiltrations, and the sub-quotients there of finite-mass systems, in one coordinate, are subquotients here". This is what 10.6 and the second Check of 12.4 show.
- **Pass a, C02 and pass b, N01 (three route steps close to the source's comments): repaired.** 13.1(d), line 471, now argues from "map onto R^∅ = 0 and kill every vector"; 13.2(c), line 499, from "The stacked matrix of tw + w′ is the equation matrix of w ∩ t⁻¹w′"; 13.3 (P3), line 516, by "Restricting to x′ = 0 … and restricting to x = 0". Against LSABC26 LogVolume.lean lines 216–218, 269 and 105–106 no run of more than three words is shared. The three arguments were recomputed and hold (table below).
- **Pass a, C03 (12.3(a) not stated in Lean): repaired.** `CalculusData.IsSubquotient.isStrict_subquotientCalculus` is declared (line 437 of `Suggested.lean`), named at 12.3 (line 388), in the Conventions (line 37) and in the module docstring. It is true as typed: the lifted identity, sums and products differ from the identity, sums and products of lifts by matrices with entries in 𝔞, and 12.2 applies because every object of the new calculus is a member.
- **Pass a, N01 (lines over 100 characters): repaired.** No line of `Suggested.lean` exceeds 100 characters.
- **Pass a, N02 (11.1 missing from the Summary): repaired.** The Extension bullet (line 7) now carries the form for generators with all hypotheses of 11.1; taking 𝒰 to be all the U_a loses nothing, since density passes to the larger family.
- **Pass a, N03 (Checks' sections missing from Dependencies): repaired.** Layer 9: "those of 9.2 use DimensionModulesAndDefinableSubspaces 7.2 and DimensionModulesAndDefinableSubspaces 7.3"; Layer 10: "those of 10.3 use DimensionModulesAndDefinableSubspaces 1.2"; Layer 13: "those of 13.2 and 13.4 use DimensionModulesAndDefinableSubspaces 8.2".
- **Pass b, C01 (scalar condition at a prime not located): repaired.** The Check of 12.4 cites "LatticeSystemsWithRealScalingAndPlaces §4.2", as do the Dependencies of Layer 12, the supplier entry (line 658) and the Scope (line 595). §4.2 at that roadmap's open head defines the v-scalar condition, its case at a prime and the trivial case.
- **Pass b, C02 (unused hypothesis on C in 10.5): repaired.** `CalculusData.IsCompletion.existsUnique_isReduction` no longer takes `C.IsSubmoduleCalculus`, and 10.5(c) says "C need satisfy none of the axioms (P0)–(P6)". The statement stays true: jA = jA′ forces fA = fA′ because d(fA, fA′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = d(jA, jA′), computed in N and in Ĉ from the hypotheses on f and the fields of `IsCompletion` alone; the rest is 9.2 on the range of j.
- **Pass b, N02 ("the spans of the U_a"): repaired.** Line 307 now names the images v(∏_i U_(a_i)) and σ(v)(∏_i V_(a_i)).

## C01 — The citations of the base roadmap are unsigned as well, and cannot be signed before that roadmap is in the roadmap repository

The fifty-odd citations of the form "DimensionModulesAndDefinableSubspaces 3.1" on the needs lines are unread by the section check for the same reason as in S01. Here the signed form does not pass yet: on a copy with "DimensionModulesAndDefinableSubspaces §3.1" the check reports `UNRESOLVED: … no roadmap has that name`, because the base roadmap is neither on main nor an open pull request of the roadmap repository. I checked each of these citations by hand against the base roadmap's package (table below), and all hold. When this roadmap is ported after its base, the sign should be put on each of them, so that the check reads them from then on; nothing else changes.

## C02 — The Scope says that log-volume functions "are realised here in calculi without least or greatest subspaces", which reads as a property of the realisation and is not one

In the paragraph on RealisationOfMatrixRankFunctionals (line 594) the contrast meant is that the realisation of 13.4 does not need least or greatest subspaces, while that roadmap realises its functionals in finite-mass systems. Read literally, the sentence says the realising calculus has none, and the Checks of 13.4 refute that: for the rank of the columns labelled 1 over 𝔽₂ the completion is the field calculus of 𝔽₂, with ⊥ = 0 and ⊤ = 𝔽₂^ι, and for vol = C·#κ it has one subspace in each arity, which is both. "… are realised here in calculi that need not have least or greatest subspaces" says what is meant.

## N01 — Two Checks on the lattices between (π^n·O)^ι and O^ι need n ≥ 1

The Check of 12.1 (line 361) holds for every n ≥ 0, with length 0 and 𝔞 = O for n = 0. The Checks that reuse it in 12.3 (line 397, S = O/π^n·O) and 12.4 (line 417, "their 𝒲_ℓ are dimension modules") need m = n > 0, as 12.3 assumes; the Check of 12.5 already says "For n ≥ 1". Add "for n ≥ 1" in the two places.

## The adversarial pass

`Suggested.lean` has no `variable` or `include` line: every declaration carries its binders in its own signature, so the context of each is its signature. One row per statement; "✓" means both sides were computed and agree.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1(a), (b) | g ≡ ⊤ on the normalised field calculus of K; identity to val = dim + 5·#ι; S the zero ring | ⊤ ∩ t⁻¹⊤ = ⊤ so (i) holds, d(g0, gK) = 0 against d(0, K) = 1; both differences equal; S = 0 leaves one object per arity in N, and (ii) with density then leaves one in M | true; (ii) needed | none |
| 9.2(a)–(c) | D = {A × A} in K²; reduction mod π at A = K, t = (π), B = 0 | arity one of D is {0, K²}, d(ℓ, 0) = d(ℓ, K²) = 1/2, identity and swap differ at K·(1, 0); r(A ∩ t⁻¹B) = r(0) = 0 against k ∩ 0⁻¹0 = k | true; density needed | none |
| 9.3 | trivial calculus, T nonempty; T = ∅, O ≠ 0 | all distances 0, so all ψ(w) of one arity equal; V = ∅ forces O^(E⊔ι) = 0, so E = ι = ∅ | true | none |
| 10.1(a)–(d) | val = 0 field calculus; lattice calculus; (d) at objects | one point per arity, K̂ = 0̂ with 1 ∉ hom(K, 0); d = abs(a − b); E above s(tA + B) + D iff st ∈ hom(A, E), s ∈ hom(B, E), D ≤ E, and the same for (st)A + (sB + D) | true | none |
| 10.2 (P0)–(P6), strictness | (P2), (P3), (P4) from 10.1(d); 1X + X′ = X′; dyadic sequence | (st)X + Z = s(tX + Y) + Z = sY + Z = Z; s ∈ hom(D, (sD + A) ∩ t⁻¹((ts)D + B)) at objects; d(X, X′) = v(X′) − v(X) ≥ 0; limit of value 1/3 | true | none |
| 10.3 | finite strict calculi; lattice calculus | finite metric spaces and integer distances are complete; tÂ + B̂ = B̂ gives tA + B = B | true | none |
| 10.4(a)–(d) | empty arity; non-strict C; c_ι = (0, 0, 1, …); val = 0 | identity = zero matrix; all products of copies of ⊥₁ are equivalent, so val ⊥_ι is well defined; val ⊥ = 1 in arity two; ⊥̂ = ⊤̂ of value 0 | true; (R3) in every arity needed | none |
| 10.5(a)–(c) | C = N dyadic, f = id; C with empty hom sets and a strict complete Ĉ = C | value 0 + 1/3 needed, values are dyadic; d(fA, fA′) = val A + val A′ − 2·val(A ⊓ A′) = d(jA, jA′) with no axiom of C | true; completeness of N needed | none |
| 10.6(a), (b) | dimension module; dyadic calculus | both completions C; both the mass-1 system; χ keeps rel with c = 1, its image is complete, hence closed, and contains a dense set | true | none |
| 11.1 | doubling over 𝔽₂; V_u a line; T = ∅ | val₀(A × A) = dim(A × A)/2 = dim A; 1/2 against 1 at v = (1), a = (u); (ii) fails | true; (iii) needed | none |
| 11.2 | f, b identities, c the swap | the swap fixes every A × A, so r = c∘r | true | none |
| 12.1(a)–(c) | ℤ/4 above 2·(ℤ/4)^ι; all subgroups; lattices between π^n and 1; {(K^n)^ι} | m = 1 − 1/2, 𝔞 = 2ℤ, 1, 2, 5 members of 1, 3, 15 subgroups; m = 1, 𝔞 = 4ℤ; m = 0 − (−n) = n, 𝔞 = π^n·O; m = 0, 𝔞 = K | true | none |
| 12.2 | even matrices on ℤ/4; (2) on the non-member 0 | (ℤ/4)^ι goes into 2·(ℤ/4)^κ; 2·(ℤ/4) ≠ 0 | true; members only | none |
| 12.3(a), (b) | ℤ/4 to 𝔽₂; O/π^n·O; S = 0 | (length/2 − #ι/2)/(1/2) = dim over 𝔽₂; length/n; S = 0 forces 𝔞 = R and m = 0, excluded | true | N01 |
| 12.4 | dyadic, all subspaces; finite-mass B ⊊ A; closed system at P | fails (R2); length rel(A, B) > 0, rank = rel(A, B)·val_ℓ; ind(o) − ind(scale_1 o) = 0 − (−1) = 1, c·o ⊆ scale_1(o) iff P divides c | true; completeness needed | none |
| 12.5 | stabiliser of a line L of K²; A ↦ π·A | m = 1 − 1/2, action on K²/L by scalars, trivial on subspaces; (π^(n+1)·O)^ι is not a member | true | none |
| 13.1 (V1)–(V3), (a)–(e) | C·#κ; κ′ = ∅ with C = −1; rank of columns labelled 1; zero ring; no rows; N(a, v) | equalities; 0 ≤ −1 fails; a column of vθ labelled 1 is a combination of columns of v labelled 1; vol depends on #κ only and is additive; 2·vol(v) = vol(v); (col) then (row) | true; row count and direction needed | none |
| 13.2(a)–(d) | box(1), t = (1) over 𝔽₂; Δ, D, Q of the route | 1 + (2 − 1) = 1 + 1; DQ(x, x′) = (kx, k′(θx + x′), p′(θx + x′)) = 0 gives Δ(x, x′) = (kx, px + p′x′, k′x′) = 0; Q label-increasing from (λ, λ′) to itself | true | none |
| 13.3 | (P3), (P4) by blocks; box(a) against box(a) ∩ 1⁻¹box(a); C·#κ; T = ∅ | (θ ∣ θ′) serves s iff θ serves st and θ′ serves s; [θ; θ′] gives tpθx″ + p′θ′x″ = tsp″x″ − tsp″x″ = 0; equal values, one and two variables; d = 0; (P0) fails | true | none |
| 13.4(a)–(e) | columns labelled 1 over 𝔽₂; C·#κ; ι = ∅ in (d) | Ĉ = field calculus of 𝔽₂; one point, both sides C·#κ; (d) with no columns gives val ∏U(b_j) = vol(1, b), which is (c) | true | C02 |
| 13.5 | translations of ℤ, largest label sum of a basis; d(g) = −g; an action not preserving ≤ | val ψ_g(w) = vol(w) + (#E + #ι)·d − #E·d; #(B′ ∩ {≥ s}) ≤ #(B ∩ {≥ s}) for every s with #B = #B′; a + g ≠ a − g; exact maps are monotone, so U(g·a) ≤ U(g·a′) follows | true; sign pinned | none |
| `existsUnique_isReduction_of_dense` | against 9.2; uniqueness as equality of families | every hypothesis of 9.1 and 9.2 present; `Fintype` is a subsingleton, so `r' = r` is the equality of 9.2(c) | as README | none |
| `IsCompletion`, `exists_isCompletion` | against 10.2; objects at an infinite type | the six fields are the definition of a completion; the axioms speak of finite arities only, so any type serves elsewhere | as README | none |
| `IsCompletion.existsUnique_isReduction` | against 10.5(c); C.Object ι empty | `dense` and (P0) of Ĉ give an object of C; range of j stable by `relPreimage_eq` | as README | none |
| `existsUnique_isReduction_of_generators` | against 11.1; box formula of one variable | values of formulas exist and are unique in M and N (boxes and least objects exist and are unique in a strict calculus with ⊥₁); third conjunct follows from the second | as README | none |
| `IsSubquotient`, `subquotientCalculus`, the two theorems of Layer 12 | against 12.1–12.4; `lift` not additive; empty arity; value of ⊤_ι | (s + t).map lift − s.map lift − t.map lift has entries in 𝔞; (0 − 0)/m = 0; m·#ι/m = #ι | as README | none |
| `LogVolumeFunction`, `exists_realisation` | against 13.1, 13.4(b), (d), (e), 13.5; direction of `IsLabelIncreasing a' a θ` | θ : Matrix ι ι′ with a′ on its columns, as (V1); `g • a` is pointwise; objects in `Type (max u v 1)`, the universe of `LabelledFormula R T ι`; C is chosen before G | as README | none |

## Supplier citations

DMDS = DimensionModulesAndDefinableSubspaces, read in its package on the board at the head of its own round-1 repair (it is earlier in the merge order and not yet in the roadmap repository); CRLF = ContinuousRankLatticesAndFiltrations and RMRF = RealisationOfMatrixRankFunctionals, each at the head of its open pull request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DMDS 3.1 | yes | yes | (a): A ⊓ A′ = A ∩ 1⁻¹A′ |
| 9.1 | DMDS 4.1 | yes | yes | (b), (c): rel = 0 iff ≤; d = rel + rel, a metric |
| 9.2 | DMDS 1.2 | yes | yes | (c): uniform continuity, val 1-Lipschitz |
| 9.2 | DMDS 4.1 | yes | yes | (c) |
| 9.2 | DMDS 7.1 | yes | yes | (c): laxness from the inclusion for preimages |
| 9.2 | DMDS 7.2 | yes | yes | definition; (a) 1-Lipschitz |
| 9.3 | DMDS 3.1 | yes | yes | (a) |
| 9.3 | DMDS 4.1 | yes | yes | (c) |
| 9.3 | DMDS 8.1 | yes | yes | w ∩ t⁻¹w′ is a formula; box formulas |
| 10.1 | DMDS 1.1 | yes | yes | (a)–(c), (P3), (P5) |
| 10.1 | DMDS 1.2 | yes | yes | (a), (c) |
| 10.2 | DMDS 1.1 | yes | yes | axioms; (a), (c) |
| 10.2 | DMDS 1.2 | yes | yes | d, completeness in an arity |
| 10.2 | DMDS 2.1 | yes | yes | strict calculi |
| 10.3 | DMDS 3.3 | yes | yes | (a) |
| 10.3 | DMDS 4.1 | yes | yes | (c) |
| 10.3 | DMDS 7.3 | yes | yes | definition of exact maps |
| 10.4 | DMDS 1.1 | yes | yes | (c) |
| 10.4 | DMDS 1.3 | yes | yes | products exist in every calculus |
| 10.4 | DMDS 6.1 | yes | yes | (a): (R4) from arity one given (R1), (R3) |
| 10.5 | DMDS 1.2 | yes | yes | (a): d = val(A + A′) − val(A ∩ 1⁻¹A′) |
| 10.5 | DMDS 3.1 | yes | yes | (a) |
| 10.5 | DMDS 4.1 | yes | yes | (c) |
| 10.5 | DMDS 7.2 | yes | yes | definition |
| 10.6 | DMDS 3.4 | yes | yes | (b): images tA + ⊥, preimages ⊤ ∩ t⁻¹B |
| 10.6 | DMDS 5.1 | yes | yes | the system of points |
| 10.6 | DMDS 5.2 | yes | yes | (a), (b): strict measured system, δ = d, completeness |
| 10.6 | CRLF 9.3 | yes | yes | morphisms: bounded-lattice maps commuting with images and preimages |
| 10.6 | CRLF 10.1 | yes | yes | δ complete in a strict complete measured system |
| 10.6 | CRLF 11.6 | yes | yes | completion, universal property with a constant c ≥ 0 |
| 11.1 | DMDS 3.2 | yes | yes | (b) |
| 11.1 | DMDS 4.6 | yes | yes | val₀; (d) needs only ⊥ |
| 11.1 | DMDS 8.2 | yes | yes | (a), (b), for a calculus with ⊥ in arity one |
| 11.1 | DMDS 8.3 | yes | yes | definable subspaces |
| 11.1 | DMDS 8.5 | yes | yes | over a localisation, ⊥ and ⊤ among the U_a |
| 11.2 | DMDS 7.2 | yes | yes | (a) |
| 11.2 | DMDS 7.3 | yes | yes | (b) |
| 11.2 | DMDS 8.2 | yes | yes | (a): relabelling |
| 11.2 | DMDS 8.4 | yes | yes | (a), no condition on φ⊥ |
| 12.1 | DMDS 1.1 | yes | yes | axioms |
| 12.1 | DMDS 2.1 | yes | yes | strictness |
| 12.1 | DMDS 3.4 | yes | yes | (a), applied to the calculus of members |
| 12.1 | DMDS 4.6 | yes | yes | (a): mass formula, m ≥ 0, m = 0 |
| 12.2 | DMDS 1.1 | yes | yes | (c) |
| 12.2 | DMDS 3.3 | yes | yes | (c) |
| 12.3 | DMDS 1.1 | yes | yes | axioms |
| 12.3 | DMDS 2.1 | yes | yes | strictness |
| 12.3 | DMDS 3.1 | yes | yes | joins and meets at t = 1 |
| 12.3 | DMDS 4.1 | yes | yes | (b), (c) |
| 12.4 | DMDS 1.2 | yes | yes | completeness |
| 12.4 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 12.5 | DMDS 7.3 | yes | yes | definition, (c) |
| 13.1 | RMRF 1.1 | yes | yes | definition; the identity from a′ to a when a′ ≤ a |
| 13.2 | DMDS 8.1 | yes | yes | the two formulas; stacked matrix of tw + w′ = equations of w ∩ t⁻¹w′ |
| 13.2 | RMRF 1.1 | yes | yes | zero matrix, products |
| 13.3 | DMDS 1.1 | yes | yes | axioms |
| 13.3 | DMDS 8.1 | yes | yes | the two formulas, box formulas |
| 13.4 | DMDS 3.2 | yes | yes | (b) |
| 13.4 | DMDS 8.1 | yes | yes | v·box(a) + box(b) |
| 13.5 | DMDS 7.3 | yes | yes | exact maps |
| 13.5 | DMDS 8.1 | yes | yes | relabelling commutes with w ∩ t⁻¹w′ |

The citations made in Checks and in the Scope were opened too and state what is used: CRLF §12.3; RMRF §§6.1, 6.2 and 6.6; LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.1, 4.2, 9.1 and 9.3 (ind(scale_1 o) = −1; closed subspaces between scale_1(o^ι) and o^ι are their own truncation at 1, hence lattices; t·scale_1(o^ι) ⊆ scale_1(o^κ) by (L7)); DMDS §§2.1, 5.3, 6.2 and the Checks of §§1.2, 4.1, 4.6, 6.1, 7.2, 7.3, 8.3.

Dependency check:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Needs of the sections (on the README as it stands; see S01 for what this run does not read):

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

Counts: 26 declarations read and compared with their elaborated types (the worker's listing; I ran no Lean, and nothing changed); 21 targets read with their routes; 55 Checks recomputed; the declaration names of all 20 source notes (about sixty) found in the seven files of LSABC26 named in the References, each stating what its note says (Subbundle.lean, which round 1 did not open, completes a calculus of families with constant families ⊥ and ⊤, as the note of 10.4 says); 61 supplier citations on needs lines and those of the Checks opened; every Mathlib declaration that the contracts name with a file (32) found at the pin in that file, with the hypotheses the contracts state.

- **Headline theorems.** The extension theorem (9.2), the completion (10.2) with its universal property (10.5), reductions from generators (11.1), the strict calculus of a subquotient (12.3(a)) and the dimension module of a complete one (12.4), and the realisation (13.4) with the action (13.5). Each is stated in `Suggested.lean`. The uniqueness clause of 13.5 is not a clause of the Summary's headline and is named in the module docstring as stated by the README alone.
- **Padding.** None: every definition is used by a stated theorem, and no theorem follows from another or from the library in one step (12.3(a) has weaker hypotheses than 12.4; 10.5 needs the well-definedness argument before 9.2 applies).
- **Restated definitions.** The twelve definitions restated from the base roadmap agree token for token, docstrings aside, with its `Suggested.lean`; `IsLabelIncreasing` agrees with RealisationOfMatrixRankFunctionals. The namespaces differ, so no fully qualified name is shared.
- **Ownership.** No roadmap on main, open roadmap pull request or board package states a completion of a submodule calculus, a subquotient of a calculus or a log-volume function; LogVolumesOfLabelledMatricesAndTheirModels, later in the merge order, cites §§13.1–13.5 here. The pinned Tau Ceti has none of these objects.
- **Policy.** The pull request changes only this package's folder; no supplier addition and no gap. No `lemma`, `set_option`, process word, pull-request number or machine path in the README or the Lean file; every section has a source note or says that the statement is this roadmap's.

## Not verifiable

- The base roadmap is a package on the board under its own red-team round. Its citations were checked against its text as repaired in round 1; a later repair there that renumbers a section or changes a restated definition has to be followed here.
- The elaborated types were read from the worker's listing; this pass ran no Lean.
- That the closed subspaces between scale_1(o^ι) and o^ι are complete for d (Check of 12.4) was read off the route of LatticeSystemsWithRealScalingAndPlaces §9.1, which cites its §5.1, not derived again.
- Whether the release of Alpöge et al. contains the notions of this roadmap under other names was not searched again in this round.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline cites only LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c; unrefereed, written by an AI by its own README, line 10). Decision 1 names the Alpöge release, of which it is a rewriting (README line 12): does the decision extend to it?
- **Scope.** Marked as the roadmap's own, with no source: 9.1 for sets D_ι, 10.3(b), 10.4, 10.5, 10.6, 12.1(c), 13.1(e), the uniqueness clauses of 9.2, 9.3, 11.1 and 13.5, and real lengths in Layer 12.
- **Licence.** `LogVolumeFunction` and `CalculusData.subquotientCalculus` have the laws and binder letters of `LogVolume` (LogVolume.lean) and `Subquotient.valuedModule` (Subquotient.lean) of LSABC26 under other names; the manifest records that repository as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e672151f80bdea87af21d33d1766f12f2d6026cb", "job": "RT-DimensionModulesAndDefinableSubspacesPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
