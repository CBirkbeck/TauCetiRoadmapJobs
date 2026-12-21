<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40768#issuecomment-7902096511 -->
Red team round 1 pass a (claude) of d27abb8

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: mathematics (algebra: lattices of submodules, completions, rank functions). All headlines (9.2, 10.2 with 10.5, 11.1, 12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c (2026, unrefereed, machine-written by its own README; seven files read). It is a rewriting of the Alpöge et al. release, not that repository; 776 files of the release that I could search contain no log volume, premodule, valued module or subquotient, so decision 1 is not applied. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the statements of 13.1(a)–(d), 12.1, 12.4, 11.1 and 13.5, the routes of 10.1, 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c), 13.3 and 13.5, the four Summary bullets and three docstrings of `Suggested.lean`, against the docstrings and proof comments of four files of LSABC26); none shared beyond a dozen words, three one-clause proof steps stand close to the source's comments (C02); largest share LSABC26, 21 of 21 source notes; contents compared with LSABC26's folder New/Foundations/RankModule: independent (that folder has no table of contents; Completion.lean ↔ Layers 10 and 9 in the opposite order, GeneratedHom.lean ↔ Layer 11, Subquotient.lean ↔ Layer 12, LogVolume.lean ↔ Layer 13; the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5, Layer 12 depends on none of them, and 9.1, 10.3–10.6, 12.1(c) and 13.1(e) have no counterpart).

**Research link:** log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (README 13.1, Checks, and Scope), whose one-label case is Sylvester rank functions; LSABC26's docstrings present completion, subquotients and log volumes as the foundations of its Lean proofs (Sernau, with Alpöge et al., 2026). No refereed result using the headlines was found.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed Lean repository, which is a rewriting of, and not, a development the maintainers' decision names. No finding. I read every line of `packages/DimensionModulesAndDefinableSubspacesPartII/README.md` and `Suggested.lean`, recomputed all 21 sections with their routes and 55 Checks, compared the 25 declarations with the README, resolved every supplier citation and library name, and opened every source locator. Nothing false, vacuous or unowned was found. Three small corrections and three format notes, none blocking.

Source independence: 24 passages compared with 1 source (the statements of 13.1(a)–(d), 12.1, 12.4, 11.1 and 13.5, the routes of 10.1, 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c), 13.3 and 13.5, the four Summary bullets and three docstrings of `Suggested.lean`, against the docstrings and proof comments of four files of LSABC26); none shared beyond a dozen words, three one-clause proof steps stand close to the source's comments (C02); largest share LSABC26, 21 of 21 source notes; contents compared with LSABC26's folder New/Foundations/RankModule: independent (that folder has no table of contents; Completion.lean ↔ Layers 10 and 9 in the opposite order, GeneratedHom.lean ↔ Layer 11, Subquotient.lean ↔ Layer 12, LogVolume.lean ↔ Layer 13; the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5, Layer 12 depends on none of them, and 9.1, 10.3–10.6, 12.1(c) and 13.1(e) have no counterpart).

Research link: log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (README 13.1, Checks, and Scope), whose one-label case is Sylvester rank functions; LSABC26's docstrings present completion, subquotients and log volumes as the foundations of its Lean proofs (Sernau, with Alpöge et al., 2026). No refereed result using the headlines was found.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: mathematics (algebra: lattices of submodules, completions, rank functions). All headlines (9.2, 10.2 with 10.5, 11.1, 12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c (2026, unrefereed, machine-written by its own README; seven files read). It is a rewriting of the Alpöge et al. release, not that repository; 776 files of the release that I could search contain no log volume, premodule, valued module or subquotient, so decision 1 is not applied. No source author matches the pull request's author.

## C01 — The Summary identifies the completion and the sub-quotients of measured systems with those here without the hypotheses under which the README shows it

A reader of the last Summary paragraph (line 12) takes away that the completion of every calculus is the completion of measured systems of ContinuousRankLatticesAndFiltrations and that every sub-quotient there is a subquotient here. The README shows less. Section 10.6 makes the first comparison for strict calculi whose arity one has a least and a greatest subspace (Layer 5 of DimensionModulesAndDefinableSubspaces assumes strictness, and the lattice calculus, which has no least subspace, has no measured system: §5.1, Checks, there). The Check of 12.4 makes the second for finite-mass systems and B ⊊ A in one coordinate, while ContinuousRankLatticesAndFiltrations §12.3 allows B ⊆ A in Sub(κ) for any κ and an ambient system of infinite mass (its own Check: K[x] with A = K[x]_(≤ 3), B = K[x]_(≤ 1)), where DimensionModulesAndDefinableSubspaces §5.3 gives no strict calculus to take a subquotient of. The Scope paragraph on ContinuousRankLatticesAndFiltrations already says both correctly.

The smallest change: in line 12, "for strict calculi with least and greatest subspaces, the completion here is that of measured systems of ContinuousRankLatticesAndFiltrations (10.6), whose sub-quotients of finite-mass systems in one coordinate are subquotients here (12.4, Checks)".

## C02 — Three one-clause steps of the routes of Layer 13 follow the proof comments of the source, and the verb "serves" is the source's

The principle is that routes are in the roadmap's own words; these three sentences stay within a dozen words each and state one step each, so they are not a finding, but a reader who puts the two texts side by side sees the source's comment behind each.

- Route of 13.1(d), line 471: "compare … in both directions by (b) with θ = 0: without rows, every hypothesis holds" against LSABC26, RM/LogVolume.lean, line 218 of its extraction (compare both ways by θ = 0, then a sentence opening with the same two words "Without rows"); longest common run 3 tokens.
- Route of 13.2(c), line 499: "The rows of tw + w′ are the equations of w ∩ t⁻¹w′ … the sum telescopes" against line 269 there (the same sentence with the two formulas named in words); common runs "The rows of" and "are the equations of".
- Route of 13.3, (P3), line 516: "on the solutions (x, 0) and (0, x′), θ serves st and θ′ serves s" against lines 105–106 there; common run "θ serves s t", 4 tokens.

"Such a θ serves t" (13.2, line 488) defines the verb, so it is not undefined vocabulary; it occurs in the source only in that comment. Rewritings that say the same: for 13.1(d), "A matrix without rows is surjective and its kernel is everything, so (b) applies with θ = 0 from diag(v, v) to v and back"; for 13.2(c), "The stacked matrix of tw + w′ is the equation matrix of w ∩ t⁻¹w′, so two of the four terms cancel"; for (P3), "restricting to x′ = 0 and to x = 0 shows that the block θ serves st and the block θ′ serves s".

## C03 — The first clause of the Summary's headline on subquotients has no statement in the Lean file

The Summary (line 9) states two things about a subquotient of positive length: its members form a strict calculus over S for every ring map ℓ : S → R/𝔞 (12.3(a)), and a dimension module when every family is complete (12.4). `CalculusData.IsSubquotient.isDimensionModule_subquotientCalculus` states the second, and its conclusion contains strictness only under the completeness hypothesis `hcomplete`. So for an incomplete subquotient (the dyadic calculus of 12.4, Checks) the acceptance test asks for nothing, although `CalculusData.subquotientCalculus` is defined for it. The Conventions (line 37) name only 12.4 as the headline, so the two lists of headlines disagree on this clause.

Either would do: state 12.3(a) as well, as `(subquotientCalculus hW bot (N.value top − N.value (bot Unit)) lift).IsStrict` under the hypotheses of the present theorem without `hcomplete`; or say in the module docstring and in line 37 that the strict calculus of 12.3 is stated only inside 12.4.

## N01 — Three lines of `Suggested.lean` are longer than 100 characters

Lines 288, 346 and 386 (the clause on relative preimages in the three extension theorems); break after `=`.

## N02 — The Summary lists four headline theorems and the Conventions six

The Summary (lines 7–10) does not name 11.1 (reductions from generators), which line 37 and the module docstring count as a headline. Add a bullet for it to the Summary, or say in line 37 that 11.1 is stated as the form of the extension theorem that the consumers use.

## N03 — Two Dependencies paragraphs omit a section that a Check uses

Layer 9: the first Check of 9.2 uses the exact map induced by the coordinate swap (DimensionModulesAndDefinableSubspaces 7.3), and the paragraph names only 7.2 for the Checks of 9.2. Layer 13: the first Check of 13.4 uses values of formulas (DimensionModulesAndDefinableSubspaces 8.2), named only for the Checks of 13.2.

## Verified sound

Counts: 25 declarations read and compared with their elaborated types as the worker's tools give them (no Lean was run in this pass; no binder is lost, and nothing changed); 21 targets read with their routes; 55 Checks recomputed; 70 declaration locators of LSABC26 opened in seven files, all present and stating what the notes say; 61 supplier citations on needs lines resolved (table below), and those of the Checks and of the Scope besides; 31 Mathlib names found at the pin in the files the contracts give.

**Headline theorems and padding.** Headlines: the extension theorem (9.2), the completion (10.2) with its universal property (10.5), reductions from generators (11.1), complete subquotients as dimension modules (12.4), and the realisation (13.4) with the action (13.5). Each is stated; the uniqueness clause of 13.5 is named in the module docstring as not stated, with the reason (the calculus of formulas is a construction). Every definition of the file is used by a stated theorem; none follows by one tactic or restates a Check. No padding. See C03 for the one clause of a Summary bullet that is not stated.

**Restated definitions.** The twelve definitions said to be restated from DimensionModulesAndDefinableSubspaces (`CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsLeastObject`, `IsGreatestObject`, `IsDimensionModule`, `IsBox`, `LabelledFormula`, `IsFormulaValue`, `IsDefinableSubspace`) agree token for token, docstrings aside, with that roadmap's `Suggested.lean` in its package on the board; `IsLabelIncreasing` agrees with RealisationOfMatrixRankFunctionals at its open head. The namespaces differ, so no fully qualified name is shared. `IsReduction` and `IsExactMap` say what §§7.2 and 7.3 there say.

**Ownership.** No roadmap on main, open roadmap pull request or board package states a completion of a submodule calculus, a subquotient of a calculus or a log-volume function; LogVolumesOfLabelledMatricesAndTheirModels (later in the merge order, a design on the board) cites §§13.1–13.5 here and restates nothing. The pinned Tau Ceti has none of these objects (its "subquotient" is a quotient of a submodule, in `TauCeti/Algebra/Module/Submodule/Quotient.lean` and the grid homology files).

**Policy.** The pull request changes only this package's folder; `additions.json` is empty and no supplier gap is declared or left. No `lemma`, `set_option`, process word, pull-request number or machine path in the README or the Lean file; every section has a source note or says that the statement is this roadmap's.

**Dependency check.**

```
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
```

**Needs of the sections.**

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier citations of the needs lines.** DMDS = DimensionModulesAndDefinableSubspaces (its package on the board: the roadmap is neither on main nor an open pull request of the roadmap repository yet, and is earlier in the merge order); CRLF = ContinuousRankLatticesAndFiltrations and RMRF = RealisationOfMatrixRankFunctionals, at their open heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DMDS 3.1 | yes | yes | (a): A ⊓ A′ = A ∩ 1⁻¹A′ |
| 9.1 | DMDS 4.1 | yes | yes | (b), (c): rel = 0 iff ≤, d = rel + rel, d a metric |
| 9.2 | DMDS 1.2 | yes | yes | (c): operations uniformly continuous, val 1-Lipschitz |
| 9.2 | DMDS 4.1 | yes | yes | (c): d a metric on subspaces |
| 9.2 | DMDS 7.1 | yes | yes | (c): the converse criterion for laxness |
| 9.2 | DMDS 7.2 | yes | yes | definition; (a): 1-Lipschitz |
| 9.3 | DMDS 3.1 | yes | yes | (a) |
| 9.3 | DMDS 4.1 | yes | yes | (c) |
| 9.3 | DMDS 8.1 | yes | yes | w ∩ t⁻¹w′ is a formula; box formulas |
| 10.1 | DMDS 1.1 | yes | yes | (a)–(c), (P3), (P5) |
| 10.1 | DMDS 1.2 | yes | yes | (a), (c) |
| 10.2 | DMDS 1.1 | yes | yes | (a), (c), (P0)–(P6) |
| 10.2 | DMDS 1.2 | yes | yes | d and completeness in an arity |
| 10.2 | DMDS 2.1 | yes | yes | strict calculi |
| 10.3 | DMDS 3.3 | yes | yes | (a) |
| 10.3 | DMDS 4.1 | yes | yes | (c) |
| 10.3 | DMDS 7.3 | yes | yes | exact maps between strict calculi |
| 10.4 | DMDS 1.1 | yes | yes | (c) |
| 10.4 | DMDS 1.3 | yes | yes | products exist in every calculus |
| 10.4 | DMDS 6.1 | yes | yes | (R1)–(R4); (a): (R4) from arity one given (R1), (R3) |
| 10.5 | DMDS 1.2 | yes | yes | (a): d = val(A + A′) − val(A ∩ 1⁻¹A′) |
| 10.5 | DMDS 3.1 | yes | yes | (a) |
| 10.5 | DMDS 4.1 | yes | yes | (c) |
| 10.5 | DMDS 7.2 | yes | yes | reductions |
| 10.6 | DMDS 3.4 | yes | yes | (b): images tA + ⊥, preimages ⊤ ∩ t⁻¹B |
| 10.6 | DMDS 5.1 | yes | yes | the submodule system of points |
| 10.6 | DMDS 5.2 | yes | yes | (a), (b): strict measured system, δ = d, completeness |
| 10.6 | CRLF 9.3 | yes | yes | morphisms: bounded-lattice homomorphisms commuting with images and preimages |
| 10.6 | CRLF 10.1 | yes | yes | δ complete in a strict complete measured system |
| 10.6 | CRLF 11.6 | yes | yes | completion with the universal property, constant c = 1 |
| 11.1 | DMDS 3.2 | yes | yes | (b): the box criterion |
| 11.1 | DMDS 4.6 | yes | yes | val₀; (b), (d) need only ⊥ |
| 11.1 | DMDS 8.2 | yes | yes | (a), (b), for N with a least subspace |
| 11.1 | DMDS 8.3 | yes | yes | definable subspaces |
| 11.1 | DMDS 8.5 | yes | yes | over a localisation, strict calculus with ⊥ and ⊤ |
| 11.2 | DMDS 7.2 | yes | yes | (a) |
| 11.2 | DMDS 7.3 | yes | yes | (b) |
| 11.2 | DMDS 8.2 | yes | yes | (a): relabelling |
| 11.2 | DMDS 8.4 | yes | yes | (a): no condition on φ⊥ |
| 12.1 | DMDS 1.1 | yes | yes | axioms |
| 12.1 | DMDS 2.1 | yes | yes | strictness |
| 12.1 | DMDS 3.4 | yes | yes | (a): ⊥ and ⊤ from arity one |
| 12.1 | DMDS 4.6 | yes | yes | (a): the mass formula, m ≥ 0, m = 0 |
| 12.2 | DMDS 1.1 | yes | yes | (c) |
| 12.2 | DMDS 3.3 | yes | yes | (c) |
| 12.3 | DMDS 1.1 | yes | yes | axioms |
| 12.3 | DMDS 2.1 | yes | yes | strictness |
| 12.3 | DMDS 3.1 | yes | yes | joins and meets at t = 1 |
| 12.3 | DMDS 4.1 | yes | yes | (b), (c) |
| 12.4 | DMDS 1.2 | yes | yes | completeness |
| 12.4 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 12.5 | DMDS 7.3 | yes | yes | (c): the monoid of exact maps |
| 13.1 | RMRF 1.1 | yes | yes | definition; the identity from a′ to a for a′ ≤ a |
| 13.2 | DMDS 8.1 | yes | yes | formulas tw + w′ and w ∩ t⁻¹w′ |
| 13.2 | RMRF 1.1 | yes | yes | zero matrix and products |
| 13.3 | DMDS 1.1 | yes | yes | the definition of a submodule calculus |
| 13.3 | DMDS 8.1 | yes | yes | box formulas |
| 13.4 | DMDS 3.2 | yes | yes | (b) |
| 13.4 | DMDS 8.1 | yes | yes | the formula v·box(a) + box(b) |
| 13.5 | DMDS 7.3 | yes | yes | exact maps |
| 13.5 | DMDS 8.1 | yes | yes | relabelling commutes with w ∩ t⁻¹w′ |

In Checks and Scope, also opened and found to state what is used: CRLF §12.3 (the sub-quotient is over R, of mass rel(A, B), rank rel(S, B^ι)); RMRF §§6.1, 6.2 and 6.6 ((zero), (row), (col), (tri), equality in (diag), N ≥ 0, realisation in finite-mass systems); LatticeSystemsWithRealScalingAndPlaces §§3.2(b), 4.1, 4.2, 9.1 and 9.3 (ind(shift_s A) = ind A + s·card ι gives length 1; under the scalar condition at P, c·o ⊆ scale_1(o) exactly for P | c, so 𝔞 = Pℤ; under the trivial one q·o = o, so 𝔞 = 0).

**The adversarial pass.** One row per statement; "✓" after the values means that the two sides agree.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1(a) isometry | g ≡ ⊤ on the normalised field calculus of K; identity to val + 5·#ι | d(⊤, ⊤) = 0 against d(0, K) = 1; shift cancels in differences | (ii) is needed; ✓ | none |
| 9.2 existence, uniqueness | D = {A × A} in K², arity one; reduction mod π at A = K, t = (π), B = 0; S the zero ring | d(ℓ, 0) = d(ℓ, K²) = 1/2, swap ≠ id at K·(1, 0); r(A ∩ t⁻¹B) = 0 against k; S = 0 forces d = 0 on M | density needed; ✓ | none |
| 9.2 Lean | r′ = r as functions of (ι, instance); `Fintype` a subsingleton | laws quantified over all instances | true as typed | none |
| 9.3 | trivial calculus; T = ∅ over O ≠ 0 | all ψ(w) of one arity equal; O^(E⊔ι) = 0 forces E = ι = ∅ | ✓ | none |
| 10.1(a), (d) | val = 0 field calculus; lattice calculus | one point per arity; d = abs(a − b); both sides of (d) lie below the same E | ✓ | none |
| 10.2 (P0)–(P6), strict | (P4) converse at objects; 1X + X′ = X′ | s ∈ hom(D, (sD + A) ∩ t⁻¹((ts)D + B)); d = v(X′) − v(X) ≥ 0 | ✓ | none |
| 10.2 Lean (existence) | objects at an infinite type ι | any type serves there: axioms are for finite arities | true as typed | none |
| 10.3 | finite strict calculi; lattice calculus | complete, bijective coercion | ✓ | none |
| 10.4 | empty arity; val + c_ι with c = (0, 0, 1, …); zero ring | 1 = 0 matrix; val ⊥ = 1 in arity two; 1 = val ⊤₁ ≤ val ⊥₁ = 0 impossible | ✓, (R3) in every arity needed | none |
| 10.5 | dyadic C = N, f = id | limit of value 0 + 1/3, not dyadic | completeness of N needed; ✓ | none |
| 10.6 | dimension module; dyadic calculus | both completions C; both the mass-1 system of 10.4 | ✓ | C01 (Summary wording) |
| 11.1 | doubling over 𝔽₂; V_u a line | halved dim(A × A) = dim A; 1/2 against 1 | ✓, (iii) needed | none |
| 11.1 Lean | box formula of one variable | value U a in M, V a in N | third conjunct follows from the second; true as typed | none |
| 11.2 | f, b identities, c the swap | swap fixes A × A | ✓ | none |
| 12.1 | ℤ/4 above 2·(ℤ/4)^ι; all subgroups; lattices between π^n and 1; {(K^n)^ι} | m = 1/2, 𝔞 = 2ℤ, members 1, 2, 5 of 1, 3, 15; m = 1, 𝔞 = 4ℤ; m = n, 𝔞 = π^n·O; m = 0, 𝔞 = K | ✓ | none |
| 12.2 | even matrices on ℤ/4; (2) on (ℤ/4, 0) | maps (ℤ/4)^ι into 2·(ℤ/4)^κ; 2·1 ≠ 0 | ✓, members only | none |
| 12.3 | ℤ/4 to 𝔽₂; O/π^n | (length/2 − #ι/2)/(1/2) = dim over 𝔽₂; length/n | ✓ | none |
| 12.3, 12.4 Lean | `lift` not additive; (1).map lift; value of `bot ι` and of ⊤_ι | differences have entries in 𝔞, so 12.2 applies; 0 and m·#ι/m = #ι | true as typed | C03 |
| 12.4 | dyadic, all subspaces; finite-mass B ⊊ A; closed system at P | fails (R2); length rel(A, B) > 0; length 1, 𝔞 = Pℤ | ✓ | none |
| 12.5 | stabiliser of L in K²; A ↦ π·A | acts on K²/L by scalars; value −n − 1 < −n | ✓ | none |
| 13.1 (V1)–(V3), (a)–(e) | C·#κ; κ′ = ∅ with C = −1; rank of columns labelled 1 on {0 < 1}; zero ring; N(a, v) | equalities; 0 ≤ −1 fails; (1) from (1) to (0) would give 1 ≤ 0; only C·#κ; (col) then (row) | ✓, row count and direction needed | none |
| 13.2(b), (c), (d) | Δ, D, Q as in the route; box(1), t = (1) over 𝔽₂ | DQ(x, x′) = 0 forces Δ(x, x′) = 0; 1 + (2 − 1) = 1 + 1 | ✓ | none |
| 13.3 | box(a) against box(a) ∩ 1⁻¹box(a); C·#κ; T = ∅ | one and two variables, equal value; vol(w) = C·#ι, d = 0; (P0) fails | ✓ | none |
| 13.4 | columns labelled 1 over 𝔽₂; C·#κ | completion is the field calculus of 𝔽₂; one point, both sides C·#κ | ✓ | none |
| 13.5 | T = ℤ, largest label sum of a basis; d(g) = −g; an action not preserving ≤ | val U(a) = a, shift by g; a + g ≠ a − g; the hypothesis at v = (1 1) forces U(g·a) ≤ U(g·a′) | ✓, sign pinned | none |
| 13.5 Lean | `g • a` on labellings; G in its own universe | pointwise action; C does not depend on G | true as typed | none |

## Not verifiable

- The base roadmap DimensionModulesAndDefinableSubspaces is a package on the board under its own red-team round, not yet a pull request of the roadmap repository. Every citation was checked against its package text as it stands; a repair there that renumbers a section or changes a restated definition would have to be followed here.
- New/Foundations/Sections/Subbundle.lean of LSABC26, which the note of 10.4 gives as "located only", was not opened; the module docstring of RM/Completion.lean names it as a user of that file, which is all the note claims.
- The elaborated types were read from the worker's listing; this pass ran no Lean.
- In the Check of 12.4 on closed systems, that the closed subspaces between scale_1(o^ι) and o^ι are stable under both operations was read off LatticeSystemsWithRealScalingAndPlaces §9.1 (its route says so by (C1)), not derived again.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline cites only LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c; unrefereed, written by an AI by its own README). Decision 1 names the Alpöge et al. release, of which it is a rewriting: does the decision extend to it?
- **Scope.** The README of LSABC26 lists among its theorems the Riemann hypothesis and the abc conjecture (lines 20 and 23 of its extraction). The roadmap uses only its foundations folder, not those statements.
- **Scope.** Marked as the roadmap's own, with no source: 9.1 for sets D_ι, 10.3(b), 10.4, 10.5, 10.6, 12.1(c), 13.1(e), the uniqueness clauses of 9.2, 9.3, 11.1 and 13.5, and real lengths in Layer 12. Their routes were checked in full.
- **Licence.** `LogVolumeFunction` and `CalculusData.subquotientCalculus` have the fields, laws and binder letters of `LogVolume` (RM/LogVolume.lean) and `Subquotient.valuedModule` (RM/Subquotient.lean) of LSABC26 under other names; the manifest records that repository as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d27abb8be9693a2d58aed0b276e6719f8a735e07", "job": "RT-DimensionModulesAndDefinableSubspacesPartII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
