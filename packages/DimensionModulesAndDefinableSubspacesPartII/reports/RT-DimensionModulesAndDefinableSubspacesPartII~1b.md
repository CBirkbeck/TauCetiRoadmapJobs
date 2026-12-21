<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40768#issuecomment-7902144687 -->
Red team round 1 pass b (claude) of d27abb8

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra (lattices of submodules with a value, completions, rank functions). All four headlines and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026, unrefereed; seven files read at its commit). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it with notions of its own, so I do not apply it. No refereed source is cited. No author of the source matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 1 source (the routes of 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c) and 13.3, the definition of 10.2, and the docstrings of `CalculusData.IsSubquotient` and `LogVolumeFunction`, against four files of LSABC26); none shared beyond formulas and runs of at most 9 words (N01); largest share LSABC26, 20 of 20 source parentheticals; contents compared with LSABC26's folder New/Foundations/RankModule, which has no table of contents: independent. The pairs are Layers 9 and 10 ↔ the two halves of Completion.lean in the opposite order, Layer 11 ↔ GeneratedHom.lean, Layer 12 ↔ Subquotient.lean, Layer 13 ↔ LogVolume.lean; 10.3–10.6, 9.1, the uniqueness statements and the real length are not in the source, and the order inside Layers 12 and 13 is forced by the needs lines of 12.2–12.4 and 13.2–13.5.

**Research link:** log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals, whose one-label case is Sylvester rank functions; the source (Sernau, with Alpöge et al., 2026) uses completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems. No published result using the headlines is named. Rests on the Check of 13.1 and the source's module docstrings.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed Lean repository, which is a rewriting of the release the maintainers' decision names, not that release. Accepted; two small corrections and two format notes, none blocking. I read every line of `packages/DimensionModulesAndDefinableSubspacesPartII/README.md` and `Suggested.lean`, recomputed every statement, route and Check of Layers 9–13 on the instances tabulated below, opened every cited section of the four supplier roadmaps and every cited declaration of the source, and found no false, vacuous or unowned statement, no padding in the Lean file and no statable headline missing from it.

Source independence: 10 passages compared with 1 source (the routes of 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c) and 13.3, the definition of 10.2, and the docstrings of `CalculusData.IsSubquotient` and `LogVolumeFunction`, against four files of LSABC26); none shared beyond formulas and runs of at most 9 words (N01); largest share LSABC26, 20 of 20 source parentheticals; contents compared with LSABC26's folder New/Foundations/RankModule, which has no table of contents: independent. The pairs are Layers 9 and 10 ↔ the two halves of Completion.lean in the opposite order, Layer 11 ↔ GeneratedHom.lean, Layer 12 ↔ Subquotient.lean, Layer 13 ↔ LogVolume.lean; 10.3–10.6, 9.1, the uniqueness statements and the real length are not in the source, and the order inside Layers 12 and 13 is forced by the needs lines of 12.2–12.4 and 13.2–13.5.

Research link: log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals, whose one-label case is Sylvester rank functions; the source (Sernau, with Alpöge et al., 2026) uses completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems. No published result using the headlines is named. Rests on the Check of 13.1 and the source's module docstrings.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra (lattices of submodules with a value, completions, rank functions). All four headlines and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026, unrefereed; seven files read at its commit). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it with notions of its own, so I do not apply it. No refereed source is cited. No author of the source matches the pull request's author.

## C01 — The Check of 12.4 on closed systems uses the scalar condition at a prime, which the cited sections of LatticeSystemsWithRealScalingAndPlaces do not define

A reader who follows the citations of the Check "Closed systems modulo a prime" (line 416) to §§3.2, 4.1, 9.1 and 9.3 of LatticeSystemsWithRealScalingAndPlaces finds the phrase "under the scalar condition at a prime P" used in §9.3(a) but defined in none of the four: the v-scalar condition is defined in §4.2 of that roadmap ("Pure subspaces, local rank, rate, saturation and scalar conditions"). The Check itself is correct: with P·o = scale_1(o) and length 1, an integer c prime to P with c·o ⊆ P·o would give o = P·o, so 𝔞 = Pℤ as stated. The smallest change is to add §4.2 to the Check ("under the scalar condition at a prime P (§4.2 there)"), to the last sentence of the Dependencies paragraph of Layer 12, and to the entry under "From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces".

## C02 — The hypothesis that C is a submodule calculus is not used by the universal property as the Lean file states it

`CalculusData.IsCompletion.existsUnique_isReduction` takes `hC : C.IsSubmoduleCalculus`, but neither the statement nor the route of 10.5(c) needs an axiom of C once a completion (Ĉ, j) is given: jA = jA′ forces fA = fA′ because d(fA, fA′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = v(jA) + v(jA′) − 2·v(jA ⊓ jA′) = d(jA, jA′), computed in the strict calculus Ĉ from `relPreimage_eq` and `value_eq` alone, and the rest is 9.2 applied to the range of j. The README's own sentence for (c) says the same ("uses only that Ĉ is strict and complete … and that A ↦ Â has dense range, commutes with both operations and keeps values"). The hypothesis is harmless and matches the prose of 10.5, which begins with "C a calculus"; it would be cleaner to drop it from the signature, or to keep it and say in the docstring that it is there only to match 10.2.

## N01 — The first sentence of the route of 13.2(c) stays close to a one-line proof comment of the source

"The rows of tw + w′ are the equations of w ∩ t⁻¹w′ … the sum telescopes" (line 499) shares its shape and about nine words with the comment at LSABC26 line 269 of RM/LogVolume.lean. The content is forced, the wording is not; for example "The stacked matrix of tw + w′ is the equation matrix of w ∩ t⁻¹w′ (as in the route of 8.1 of the base roadmap), so vol of it cancels in the sum."

## N02 — The Check "Fraction fields" of 11.1 says "the spans of the U_a and of the V_a", which names no object of the section

Hypothesis (iii) compares, for each matrix v over O and labelling a, the images v(∏_i U_(a_i)) and σ(v)(∏_i V_(a_i)); "the spans of the U_a" (line 307) reads as one span per side. Say "for every v and a, the images v(∏_i U_(a_i)) and σ(v)(∏_i V_(a_i)) have equal dimensions".

## The adversarial pass

One row per statement; "=" means the two sides were computed and agree.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1(a),(b) isometry | normalised field calculus of K, g ≡ ⊤; field calculus with val = dim + 5·#ι | g ≡ ⊤: (i) ⊤ ∩ t⁻¹⊤ = ⊤ holds, d(g0, gK) = 0 against d(0, K) = 1; shifted values: both differences equal, d unchanged | true; (ii) is needed | none |
| 9.2(a)–(c) extension | K² with D = {A × A}; reduction mod π with A = K, t = (π), B = 0; zero ring; empty arity | arity one of D is {0, K²}, d(ℓ, 0) = d(ℓ, K²) = 1/2, identity and swap agree on D and differ at K·(1, 0); r(A ∩ t⁻¹B) = 0 against rA ∩ σ(t)⁻¹rB = k | true; density needed | none |
| 9.3 families of formulas | trivial calculus, T nonempty; T = ∅ with O ≠ 0 | all d(φ(w), φ(w′)) = 0 so all ψ(w) of one arity coincide; T = ∅: V = ∅ forces E = ι = ∅ | true | none |
| 10.1(a)–(d) | field calculus with val = 0; lattice calculus; associativity on objects | d ≡ 0, K̂ = 0̂ with 1 ∉ hom(K, 0); d(π^a·O, π^b·O) = abs(a − b); E above s(tA + B) + D iff st ∈ hom(A, E), s ∈ hom(B, E), D ≤ E, the same for (st)A + (sB + D) | true | none |
| 10.2 Ĉ is a strict calculus | (P3), (P4), (P5) recomputed from 10.1(d); dyadic sequence | s ∈ hom(D, (sD + A) ∩ t⁻¹((ts)D + B)) by (P4) of C; if 1X + X′ = X′ then d(X, X′) = v(X′) − v(X) ≥ 0; limit of value 1/3 | true | none |
| 10.3 strict and complete | finite strict calculi; lattice calculus | finite metric spaces complete; integer distances | true | none |
| 10.4 least and greatest | empty arity; c_ι = 0 for #ι ≤ 1 and 1 otherwise; val = 0 | identity = 0 matrix, every object both; val ⊥ = 1 in arity two so not a dimension module; ⊥̂ = ⊤̂ of value 0 | true; (R3) in every arity needed | none |
| 10.5 universal property | C = N dyadic, f = id; C strict, f = (A ↦ Â) | a subspace of value val r(0̂) + 1/3 = 1/3 would be needed, values are dyadic; r = id | true; completeness of N needed | C02 |
| 10.6 comparison | dimension module; dyadic calculus | both completions are C; both are the mass-1 system of the completed dyadic calculus | true (morphisms of ContinuousRankLatticesAndFiltrations §9.3 are lattice maps, no module map) | none |
| 11.1 generators | 𝔽₂ doubling; V_u a line | val₀ σ(v)(∏V) = dim(A × A)/2 = dim A; line: 1/2 against 1 at v = (1), a = (u) | true; (iii) needed | N02 |
| 11.2 equivariance | doubling with c the swap | swap fixes every A × A, r = c∘r | true | none |
| 12.1 subquotients | ℤ/4 above 2·(ℤ/4)^ι; all subgroups; lattices between (π^n·O)^ι and O^ι; {(K^n)^ι} | m = 1 − 1/2 = 1/2, 𝔞 = 2ℤ, members 1, 2, 5 of 1, 3, 15 subgroups; m = 1, 𝔞 = 4ℤ; m = 0 − (−n) = n, 𝔞 = π^n·O; m = 0, 𝔞 = K | true | none |
| 12.2 entries in 𝔞 | even matrices on ℤ/4; (2) on the non-member 0 | (ℤ/4)^ι goes into 2·(ℤ/4)^κ; 2·(ℤ/4) ≠ 0 | true; members only | none |
| 12.3 change of scalars | ℤ/4 to 𝔽₂; O/π^n; S = R | val_ℓ A = (length(A)/2 − #ι/2)/(1/2) = dim(A/2·(ℤ/4)^ι); length/n | true | none |
| 12.4 dimension module | dyadic calculus (not complete); finite-mass sub-quotient; closed system at a prime | fails (R2); length rel(A, B), rank = rel(A, B)·val_ℓ; length ind(o) − ind(scale_1 o) = 1, 𝔞 = Pℤ | true; completeness needed | C01 |
| 12.5 restriction | stabiliser of a line L in GL₂(K); A ↦ π·A | m = 1 − 1/2 = 1/2, acts on K²/L by a scalar so trivially on subspaces; (π^(n+1)·O)^ι is not a member | true | none |
| 13.1 (V1)–(V3), (a)–(e) | C·#κ; κ′ = ∅ without the row count; rank of columns labelled 1; one-sided functionals; zero ring; matrix without rows | equality throughout; 0 ≤ −1 fails; (V1): columns of vθ labelled 1 are combinations of columns of v labelled 1; (col) then (row), (tri), (diag); f(n + n′) = f(n) + f(n′); vol(diag(v, v)) = vol(v) = 2·vol(v) | true; row count needed | none |
| 13.2 log volume of formulas | box(1), t = (1) over 𝔽₂; box(0), box(1); (b) with Δ, D, Q recomputed | 1 + (2 − 1) = 1 + 1; 0 ≤ 1 and (1) ∉ hom(box(1), box(0)); DQ(x, x′) = 0 gives kx = 0, k′x′ = 0, px + p′x′ = 0 | true | N01 |
| 13.3 calculus C_vol | (P3), (P4) recomputed; vol = C·#κ; T = ∅ | (θ ∣ θ′) serves s iff θ serves st and θ′ serves s; (0 ∣ 1) serves −t; vol(w) = C·#ι and d ≡ 0; (P0) fails | true | none |
| 13.4 realisation | columns labelled 1 over 𝔽₂; C·#κ; zero ring | Ĉ = field calculus of 𝔽₂, (d) = rank of the columns of (v ∣ 1) labelled 1; both sides C·#κ | true | none |
| 13.5 symmetries | translations of ℤ with the largest label sum of a basis; d(g) = −g; swap of {0 < 1} | val ψ_g(w) = vol(w) + (#E + #ι)·d − #E·d = vol(w) + #ι·d; vol((1), (a + g)) = a + g; a swap forces vol to ignore labels, consistent with U(0) = U(1) | true; sign of d pinned | none |
| `existsUnique_isReduction_of_dense` | against 9.2; zero ring; D only in finite arities | binders: σ, strictness of M and N, completeness of N, stability, density, (i), (ii) all present; uniqueness as equality of families | as README | none |
| `IsCompletion`, `exists_isCompletion` | against 10.2; universe of the completion | completion of `C.Object ι : Type w` stays in `Type w`; hom-preservation follows from the fields | as README | none |
| `IsCompletion.existsUnique_isReduction` | against 10.5(c) | `(1 : Matrix ι ι O).map (algebraMap O R) = 1` gives well-definedness | as README | C02 |
| `existsUnique_isReduction_of_generators` | against 11.1; doubling | least objects of N in every arity exist from arity one; boxes and least objects unique by strictness | as README | none |
| `IsSubquotient`, `subquotientCalculus`, `isDimensionModule_subquotientCalculus` | against 12.1–12.4; S = 0; empty arity; `(1 : Matrix ι ι S).map lift` | S = 0 forces 𝔞 = R and m = 0, excluded by `hm`; value 0 = card ∅; lifted identity differs from 1 by entries in 𝔞, so same operations by 12.2 | as README | none |
| `LogVolumeFunction`, `exists_realisation` | against 13.1, 13.4(b),(d),(e), 13.5; direction of `IsLabelIncreasing a' a θ` | θ : Matrix ι ι′ with a′ on columns, as (V1); object universe `max u v 1` is that of `LabelledFormula R T ι`; C chosen before G | as README | none |

## Supplier citations

DMDS = DimensionModulesAndDefinableSubspaces (read in its package on the board, the roadmap being earlier in the merge order and not yet a pull request); CRLF = ContinuousRankLatticesAndFiltrations, RMRF = RealisationOfMatrixRankFunctionals (each at the head of its open pull request).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DMDS 3.1 | yes | yes | A ⊓ A′ = A ∩ 1⁻¹A′ |
| 9.1 | DMDS 4.1 | yes | yes | rel, d = rel + rel, rel = 0 iff ≤ |
| 9.2 | DMDS 1.2 | yes | yes | uniform continuity, val 1-Lipschitz |
| 9.2 | DMDS 4.1 | yes | yes | d a metric |
| 9.2 | DMDS 7.1 | yes | yes | (c): laxness from the inclusion for preimages |
| 9.2 | DMDS 7.2 | yes | yes | definition; (a) 1-Lipschitz |
| 9.3 | DMDS 3.1 | yes | yes | meets |
| 9.3 | DMDS 4.1 | yes | yes | metric |
| 9.3 | DMDS 8.1 | yes | yes | w ∩ t⁻¹w′ is a formula |
| 10.1 | DMDS 1.1 | yes | yes | (a)–(c) |
| 10.1 | DMDS 1.2 | yes | yes | (a), (c) |
| 10.2 | DMDS 1.1 | yes | yes | axioms, (a), (c) |
| 10.2 | DMDS 1.2 | yes | yes | distance, completeness |
| 10.2 | DMDS 2.1 | yes | yes | strict calculi |
| 10.3 | DMDS 3.3 | yes | yes | (a) |
| 10.3 | DMDS 4.1 | yes | yes | (c) |
| 10.3 | DMDS 7.3 | yes | yes | definition of exact maps |
| 10.4 | DMDS 1.1 | yes | yes | (c) |
| 10.4 | DMDS 1.3 | yes | yes | products exist in every calculus |
| 10.4 | DMDS 6.1 | yes | yes | (a): (R4) from arity one given (R1), (R3) |
| 10.5 | DMDS 1.2 | yes | yes | (a) |
| 10.5 | DMDS 3.1 | yes | yes | (a) |
| 10.5 | DMDS 4.1 | yes | yes | (a), (c) |
| 10.5 | DMDS 7.2 | yes | yes | definition |
| 10.6 | DMDS 3.4 | yes | yes | (b) |
| 10.6 | DMDS 5.1 | yes | yes | the system of points |
| 10.6 | DMDS 5.2 | yes | yes | (a), (b) |
| 10.6 | CRLF 9.3 | yes | yes | morphisms are families of bounded-lattice maps commuting with images and preimages |
| 10.6 | CRLF 10.1 | yes | yes | δ complete in a strict complete system |
| 10.6 | CRLF 11.6 | yes | yes | completion and its universal property with a constant c |
| 11.1 | DMDS 3.2 | yes | yes | boxes |
| 11.1 | DMDS 4.6 | yes | yes | val₀; (b), (d) need only ⊥ |
| 11.1 | DMDS 8.2 | yes | yes | (a), (b), for N with a least subspace |
| 11.1 | DMDS 8.3 | yes | yes | definable subspaces |
| 11.1 | DMDS 8.5 | yes | yes | over a localisation, with ⊥ and ⊤ among the U_a |
| 11.2 | DMDS 7.2 | yes | yes | (a) |
| 11.2 | DMDS 7.3 | yes | yes | (b) |
| 11.2 | DMDS 8.2 | yes | yes | relabelling |
| 11.2 | DMDS 8.4 | yes | yes | (a), no condition on φ⊥ |
| 12.1 | DMDS 1.1 | yes | yes | axioms |
| 12.1 | DMDS 2.1 | yes | yes | strictness |
| 12.1 | DMDS 3.4 | yes | yes | (a), applied to the calculus of members |
| 12.1 | DMDS 4.6 | yes | yes | (a) |
| 12.2 | DMDS 1.1 | yes | yes | (c) |
| 12.2 | DMDS 3.3 | yes | yes | (c) |
| 12.3 | DMDS 1.1 | yes | yes | axioms |
| 12.3 | DMDS 2.1 | yes | yes | strictness |
| 12.3 | DMDS 3.1 | yes | yes | joins and meets |
| 12.3 | DMDS 4.1 | yes | yes | (b), (c) |
| 12.4 | DMDS 1.2 | yes | yes | completeness |
| 12.4 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 12.5 | DMDS 7.3 | yes | yes | definition, (c) |
| 13.1 | RMRF 1.1 | yes | yes | definition; identity rule for a′ ≤ a |
| 13.2 | DMDS 8.1 | yes | yes | the two formulas |
| 13.2 | RMRF 1.1 | yes | yes | zero, product |
| 13.3 | DMDS 1.1 | yes | yes | axioms |
| 13.3 | DMDS 8.1 | yes | yes | the two formulas, box formulas |
| 13.4 | DMDS 3.2 | yes | yes | (b) |
| 13.4 | DMDS 8.1 | yes | yes | v·box(a) + box(b) |
| 13.5 | DMDS 7.3 | yes | yes | exact maps |
| 13.5 | DMDS 8.1 | yes | yes | relabelling |

The citations made in Checks only (ContinuousRankLatticesAndFiltrations §12.3; RealisationOfMatrixRankFunctionals §§6.1, 6.2 and 6.6; LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.1, 9.1 and 9.3; DMDS §§2.1, 4.6, 5.3, 6.2, 7.2, 7.3 and 8.3) were opened as well and state what the Checks use, with the one missing pointer of C01.

Dependency check:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Needs of the sections:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 25 of 25 in `Suggested.lean` (6 theorems, 19 definitions and structures). The 12 definitions restated from DimensionModulesAndDefinableSubspaces agree with that roadmap's Lean file token for token after removing docstrings, and `IsLabelIncreasing` agrees with that of RealisationOfMatrixRankFunctionals. No declaration name occurs in the 129 cached files of LSABC26. No `set_option`, no `lemma`, no sorry'd data, no import of all of Mathlib. Each elaborated type the worker recorded was compared with its README statement; no binder is lost.
- Headlines: extension (9.2), completion (10.2) with its universal property (10.5), reductions from generators (11.1), complete subquotients (12.4), realisation with the action of symmetries (13.4, 13.5). All are stated; the one clause not stated (uniqueness in 13.5) is named in the module docstring with its reason, which holds: the operations of the calculus of formulas carry a surjectivity proof, so that calculus is not a simple definition. Padding: none; every definition is used by a headline.
- Targets read: 21 of 21 sections, with every Check (55 Check items recomputed; none false, none vacuous).
- Locators verified: all 20 source parentheticals that cite LSABC26 (10.6 cites none), against RM/Completion.lean, RM/GeneratedHom.lean, RM/Subquotient.lean, RM/LogVolume.lean, Lib/LinearAlgebra/Rank/Sylvester.lean, Lib/ValuedLattice/Basic.lean and New/Foundations/Sections/Subbundle.lean of LSABC26; every named declaration exists there, and each "this roadmap's" remark (real length, arity one, uniqueness, localisation, formula for values) is accurate.
- Sibling citations checked: 61 on needs lines (table above) and 14 in Checks and the scope section.
- Library names: all 35 Mathlib names of the supplier contracts exist at the pin in the files named, with the stated side conditions (`uniformly_extend_of_ind` and `extension_coe` ask a T0 target, `completeEquivSelf` a complete T0 space, `isClosed_eq` and `Continuous.ext_on` a T2 target). The pinned Tau Ceti has no declaration of these objects; the only same-name hit, Mathlib's root `IsComplete`, is a different notion in another namespace.
- Ownership: no roadmap on main or open pull request states a completion of a calculus, a subquotient of a family of subspaces or a log-volume function; the two board designs that mention them cite this roadmap.
- Policy: no pull-request number, process word, machine path or worker's line locator in the README or the Lean file; no gap; `additions.json` is empty and nothing outside the folder changes.

## Not verifiable

- Elaboration was not run in this pass (the checkout is read-only and no Lean command is allowed here); the comparison of types rests on the elaborated signatures recorded by the worker.
- DimensionModulesAndDefinableSubspaces is neither on main nor an open pull request; the 21 sections of it cited on needs lines (56 citations) were checked against its package on the board. A repair of that package that renumbers a section would break citations here without notice.
- Subbundle.lean is cited "located only"; I confirmed that it completes a calculus and takes the germs of ⊥ and ⊤ as least and greatest elements (LSABC26, that file, lines 95–138), not the rest of the file.
- The completeness of the family of 12.4's third Check rests on §5.1 of LatticeSystemsWithRealScalingAndPlaces through its §9.1; §5.1 was not opened.

## Source issues

- none

## For the human reviewers

- Scope: every headline and both new notions (subquotient, log-volume function) come from LSABC26 alone, an unrefereed GitHub repository of 2026. The README of the Alpöge release says that this repository supersedes it as the place to read the proofs; decision 1 names the release.
- Licence: LSABC26 is Apache-2.0 with a NOTICE file. `LogVolumeFunction` and `CalculusData.subquotientCalculus` have the mathematical content of its `LogVolume` structure (RM/LogVolume.lean) and `Subquotient.valuedModule` (RM/Subquotient.lean), under other names and binders.
- Supplier: the base roadmap DimensionModulesAndDefinableSubspaces is a board package, not yet a pull request; this package cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d27abb8be9693a2d58aed0b276e6719f8a735e07", "job": "RT-DimensionModulesAndDefinableSubspacesPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
