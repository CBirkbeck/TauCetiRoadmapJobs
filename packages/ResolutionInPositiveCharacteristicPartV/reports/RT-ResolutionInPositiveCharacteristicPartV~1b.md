<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41974#issuecomment-7939259792 -->
Red team round 1 pass b (claude) of e2ba12d

Verdict: accepted

**Source independence:** 12 passages compared with 1 source, none shared; largest share OAI26lib, 36 of 36 locators; contents compared with OAI26lib (a Lean library: its folder and file layout, it has no table of contents): independent. Layers 1–3 interleave two of its folders (Graded and Simultaneous) with RingTheory files, its Cox folder is one layer of seven sections in dependency order, and the order of the layers is forced by the *Needs:* lines (5.3 needs 3.3, 5.5 needs 4.7, 7.3 needs 6.2 and 7.2).

**Research link:** 7.4 is the second named input from which ResolutionInPositiveCharacteristicPartII is to derive the graded affine resolution statement of ResolutionInPositiveCharacteristic, the stated route to log resolution in characteristic p that the planned DivisorClassesOnSurfacesOverFiniteFields takes as an input (OpenAI, 2026, formal library). Rests on the README Summary and on OAI26lib, G/AffineResolution.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries every headline target (declarations opened in the cached text at commit 25d68c0; unrefereed). Field: mathematics (resolution of singularities in characteristic p). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and five format notes, none blocking. Every statement of the README (29 sections), of the two supplier additions and of `Suggested.lean` (62 declarations, plus 9 in the additions) was recomputed by hand on its degenerate cases; every route was followed step by step, including the routes the package completed itself (2.4(b), 3.1–3.3, 4.4, 4.5) and the two additions. No stated result, Check or route step was found false. No finding (P1 or P2) is raised.

Source independence: 12 passages compared with 1 source, none shared; largest share OAI26lib, 36 of 36 locators; contents compared with OAI26lib (a Lean library: its folder and file layout, it has no table of contents): independent. Layers 1–3 interleave two of its folders (Graded and Simultaneous) with RingTheory files, its Cox folder is one layer of seven sections in dependency order, and the order of the layers is forced by the *Needs:* lines (5.3 needs 3.3, 5.5 needs 4.7, 7.3 needs 6.2 and 7.2).

Research link: 7.4 is the second named input from which ResolutionInPositiveCharacteristicPartII is to derive the graded affine resolution statement of ResolutionInPositiveCharacteristic, the stated route to log resolution in characteristic p that the planned DivisorClassesOnSurfacesOverFiniteFields takes as an input (OpenAI, 2026, formal library). Rests on the README Summary and on OAI26lib, G/AffineResolution.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries every headline target (declarations opened in the cached text at commit 25d68c0; unrefereed). Field: mathematics (resolution of singularities in characteristic p). No cited author matches the pull request's author.

## Findings

None.

## C01 — The Check "the line" of 2.1 is true only for a perfect k, which 2.1 does not assume

A reader who takes 2.1 at its own hypotheses ("Let K have characteristic p"; perfectness enters only in clause (b), "If k is perfect") reads "For A = k[t], (t) with d = 1 is a Cartier frame" (line 280) as a statement over any k of characteristic p. Over k = 𝔽_p(u) it fails: k(t) has degree p² over its p-th powers, so the single element t is not a p-basis of k(t), and trdeg = 1 leaves no room for a second coordinate. The Summary's "Throughout, k is a perfect field" covers it, but Layers 1 and 2 otherwise state where perfectness is used, and the neighbouring Check of 1.2 ("The line. Let k be perfect") says so. The same holds for the cusp Check (line 281) and the orthogonality Check (line 285), which use the same frame. Smallest repair: open the Checks of 2.1 with "Let k be perfect."

## C02 — The pinned Tau Ceti already has p-bases of fields, and neither 2.1 nor the supplier contracts name the declaration

Section 2.1 defines a p-basis of K afresh as bijectivity of `pSum` and cites only DerivedDeRhamCohomology §0.23; the contract list "From Tau Ceti" (line 1263) names centres of valuations and the regular–smooth comparison, and nothing about p-bases. At the pin, `TauCeti.IsPBasis` (file `TauCeti/FieldTheory/Frobenius/PBasis.lean`) is the p-basis of a field of characteristic p for an arbitrary index type, with `TauCeti.isPBasis_iff_fintype` for finite families, `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.IsPBasis.derivationEquiv` (file `TauCeti/RingTheory/Kaehler/PBasis.lean`) for the differentials and the free prescription of derivations that the route of §0.27(b) uses over a field. An implementer who reads 2.1 would build the notion a second time. Smallest repair: in 2.1 say that "x is a p-basis" is `TauCeti.IsPBasis` for the finite family x and that bijectivity of `pSum` is its reformulation, and add the declaration to the contract list "From Tau Ceti"; the new section §0.27 can say the same where it writes "this is the p-basis of §0.23".

## C03 — The route of §0.27(c) rests on four standard facts that its *Needs:* line does not name, each provided at the pins

The *Needs:* line of the new section of DerivedDeRhamCohomology lists the carriers (`Algebra.FormallySmooth`, `IsRegularLocalRing`, `Ideal.toCotangent`, `Algebra.EssFiniteType`, `Derivation`, `KaehlerDifferential`, `Algebra.trdeg`), but the route of (c) uses four results stated only in prose, and an implementer cannot tell whether they are owned. All four are at the pins: left exactness of the conormal sequence for a formally smooth residue field is `KaehlerDifferential.kerCotangentToTensor_injective_of_formallySmooth` (Tau Ceti, `TauCeti/RingTheory/Kaehler/Conormal.lean`) with Mathlib `Algebra.FormallySmooth.of_perfectField`; "trdeg_k R = dim R + trdeg_k κ" is the local dimension formula of `TauCeti/RingTheory/KrullDimension/FiniteType.lean` (`Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField` and the local form after it); the separating transcendence basis of κ over the perfect k is Mathlib `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`; and "R regular, so its differentials are free of rank trdeg_k R" (used silently in "the differentials of the family form a basis of Ω_(R/k)") is `TauCeti.formallySmooth_of_isRegularLocalRing`, which this README already lists for 7.3. Smallest repair: add these names to the *Needs:* line of §0.27, and one clause in the route of (c) saying that a regular R is formally smooth over k, hence has free differentials of rank trdeg_k R.

## C04 — "Parts III, IV, VI and VII" gives ownership to two roadmaps that do not exist

Under *Scope and ownership* (line 1242) the simultaneous refinement is said to be owned by "ResolutionInPositiveCharacteristicPartIII and its successors", headed "Parts III, IV, VI and VII". Parts III and IV are packages on the board; no Part VI or Part VII is on main, in an open pull request or on the board (they are named only inside the filing of Part IV). A reader looking for the owner of the simultaneous refinement's later steps finds nothing. Smallest repair: "Parts III and IV own the simultaneous refinement, the first named input of Part II; the steps their filings leave to later parts are outside this roadmap and planned."

## N01 — Process words in the README

Thirty lines speak of "the filing" or "as filed" (each `*Status (as filed):*` line, "§2(a) of the filing (here 3.3)", "The filing assumes K essentially of finite type", the *Statuses* convention). A reader of the roadmap repository has no filing to consult. The statuses themselves stay; "*Status:* T1 given 3.3" says the same without the process reference.

## N02 — "the six operations" in 2.2(a) are five

The definition lists sums, maxima, nonnegative rational multiples, negation of coincident pairs and weakening (lines 297–301), and the Lean inductive has those five closure constructors beside three generators. Write "the five operations".

## N03 — Two slips of wording in routes

In 4.5, route step 3 (line 714) opens "Let a′ have height ≤ 0. Shift a′ by a multiple of e_∗ until its height is ≤ 0": the first sentence should introduce an arbitrary a′ of the finite set. In 3.1 (line 453) the API item is labelled "Levels are monotone" and states multiplicativity V^N·V^M = V^(N+M).

## N04 — `IsInfinitesimal` beside Mathlib's notion

The README defines `IsInfinitesimal` by |a| < r for every real r > 0, while the pinned Mathlib measures the same thing by `0 < ArchimedeanClass.mk a` (file `Mathlib/Analysis/Real/Hyperreal.lean`), the language of `Hyperreal.archimedeanClassMk_epsilon_pos`, which 1.3 cites. One sentence in the Conventions saying the two agree would let an implementer use the library lemma without a detour.

## N05 — Two *Needs:* lines omit a section their text uses

The route of 6.2 (steps 4 and 5) uses domination of local algebras, ResolutionInPositiveCharacteristic §3.2, which its *Needs:* line does not list (it lists §§3.1 and 3.3). The Checks of 1.2 use blow-up points and monomial ideals, which its *Needs:* line does not list; these could be marked as used by the Checks only.

## Verified sound

Counts: 62 declarations of `Suggested.lean` read against their recorded elaborated types, and 9 declarations of the two additions read; 29 README sections and the two addition units read whole; 36 source locators, naming 103 declarations in 37 files of OAI26lib, each found in its file; 29 Checks blocks recomputed; 15 supplier citations opened.

Filed text: 7 sections compared (with the scope, conventions, ownership and notation paragraphs); departures: none. The two rows `corrected: F03` (the last clause of a subdivision) and `corrected: F05` (the vector-bound step of 5.5) were checked: the corrected clause of 4.3 is the one OAI26lib states (G/Cox/Ray.lean, `Subdivision`, field `active_of_star_mem_active`, which quantifies over old indices), and the corrected step of 5.5 is the one the computation below confirms. The citations of Part II §§1(a), 2, 3, 8 are carried as Layers 1 and 2 of this roadmap, as the accepted plan records (Part II is later in the merge order, so the notions move down); the filed addition to PurityForFlatCohomology §5.6 is carried as §5.11 at the end of that layer; the filed clauses of the p-basis addition used in §6 are carried as §0.27(a)–(c). "K essentially of finite type" is kept in 7.4 as filed and derived in 6.2 (it follows from 1.2(b)), which changes no statement.

Headline theorems (README Summary and Conventions): 1.3(c), 2.4(b), 3.3, 4.7, 5.4, 5.5, 7.3, 7.4. All eight are stated in `Suggested.lean`; none is forced through a stand-in. One-tactic probe: no declaration restates a definition, mirrors a Check or follows from one library lemma; every `def` and `structure` is used by a headline statement (the nine restated supplier notions by 7.3 and 7.4 through `Resolves`). No `lemma`, `set_option`, `#eval`, sorry'd data or machine path in the package. The restated supplier notions agree symbol for symbol with those of ResolutionInPositiveCharacteristic at its open head (`IsMonomialIdeal`, `IsLocalizationOf`, `IsDominatedBy`, `IsPrincipalOver`, `IsUnitFor`, `IsSmoothOff`, `IsBlowupPoint`, `cutIdeal`, `Resolves`), under another namespace, so no fully qualified name is declared twice.

Ownership against open work was checked against main, the board's packages and the one sibling head given (ResolutionInPositiveCharacteristic): no second owner of weights, marked algebras, centred valuations, Cartier frames, valuation families, frames of characters or presentations. Parts II, III and IV are board packages at the target stage with no README. The new ids 0.27 and 5.11 are free in their suppliers on main and cited nowhere there.

Library declarations opened at the pins: `LocalSubring.exists_le_valuationSubring`, `hahnEmbedding_isOrderedAddMonoid` (stated for a linearly ordered abelian group, values in `Lex ℝ⟦FiniteArchimedeanClass M⟧`, as 1.3 uses it), `Hyperreal.epsilon`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `WithZero.log` (junk value 0 at 0; every use in the Lean file is at a nonzero element), `WithZero.exp`, `Valuation.IsTrivialOn`, `Algebra.FiniteType.isNoetherianRing`, `Algebra.EssFiniteType`, `frobeniusEquiv`, `Polynomial.card_roots'`, `IsOrderedModule`, `Submodule.pow_succ`, `Module.finBasis`, `AddCommGroup.equiv_directSum_zmod_of_finite'`, `IsRegularLocalRing`, Tau Ceti `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal` (hypothesis and conclusion as the contract describes), `TauCeti.formallySmooth_of_isRegularLocalRing`, `TauCeti.IsRegularLocalRing.of_formallySmooth`.

A *Needs:* line citing the four not-yet-merged supplier sections by id (`PurityForFlatCohomology §5.11`, `DerivedDeRhamCohomology §0.27`, `LocalUniformization §2.6`, `SchemeAndStackFoundations §4.26`) was tried on a scratch copy and is refused by the section check until those sections are on main; the form the README uses (the layer, with the section's title) is the one that passes, so no remark is made on it.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | yes, at its open head | yes | units for R, principal spans, the argument of (a) |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | yes, at its open head | yes | "smooth off", "resolves" |
| 1.3 | LocalFieldsRamificationPartII §5.3 | yes, on main | yes | rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K); used with the trivial valuation on k |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-monomials form a basis over the p-th powers; see C02 |
| 3.2 | PurityForFlatCohomology Layer 5, section on semilinear systems (the addition §5.11) | yes, in the package's additions | yes | clause (c), ι finite, finite fixed field |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | yes | yes | (a), applied to a finite generating set |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | blow-up points of a subspace |
| 6.2 | LocalUniformization Layer 2, section on points of the blow-up (its §2.6) | yes, at the head of the pull request that adds ResolutionInPositiveCharacteristic | yes | minimality in the definition |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | "resolves" |
| 7.3 | LocalUniformization Layer 2, the same section | yes, same head | yes | (d): blow-up points essentially of finite type |
| 7.3 | SchemeAndStackFoundations Layer 4, section on monomial ideal sheaves (its §4.26) | yes, same head | yes | part of a regular system of parameters, monomial ideals, n = 0 the unit ideal |
| 7.3 | DerivedDeRhamCohomology Layer 0, section on p-bases of local rings (the addition §0.27) | yes, in the package's additions | yes | (a), (b), (c) |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | "resolves" |
| 4.6 (comparison, not used) | ConeComplexesAndSubdivisions §§3.1–3.2 | yes, on main | yes | multiplicity, box points, index a_j·mult; the cone ⟨(1,0),(1,2)⟩ and the box point (1,1) are in its Checks |
| §0.27 (addition) | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-basis ⇔ differentials form a basis |

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a)–(c) | trivial weight; degree weight, f = 1 + t, g = lead f | (lead f)_d ≠ 0 only at d = W(f) forces W(lead f) = W(f); (f − lead f)_d = 0 for d ≥ W(f); (t(1+t))_2 = t² = t·(1+t)_1 | true | none |
| 1.2 (a), (b), three Checks | M = {1}; k[t], M = {t}; M = {t, 1 − t} | boundary A, (t), A; t + (1 − t) = 1 with neither a unit of k[t] | true | none |
| 1.3 (a), (b), (c) | n = 0; K = k(t), R = k[t]_(t); rank two in k(s,t) | x = 0 and R a field; x(t) = −ε; x(s) = −ε, x(t) = −ε², x(s/t^m) = −ε + mε² < 0 | true | none |
| 1.4 (a)–(d) | W(f) = W(g) > W(f+g); f = 1/t with degree weight | tilt(f+g) = d + infinitesimal < W(f) + infinitesimal; tilt(1/t) = −(1−δ) > −1 | true | none |
| 2.1 (a)–(d) | p = 2 in (d); cusp, p = 3; imperfect k | d^(2p) = d^p·d^(p−2)·d² with p − 2 = 0; m = 0,2,3,4,5,6,7 give j = 0,0,1,0,1,2,1 ≥ 0, m = 1 would give j = −1; [𝔽_p(u)(t) : p-th powers] = p² | true for perfect k | C01 |
| 2.2 (a), (b) | negation of a non-coincident pair | not allowed; (b) preserved by each of the five operations | true | N02 |
| 2.3 (a)–(c), Checks | the line, δ = 0 and δ > 0; x centred at t = 1 | x(t^m u) = −mδ + x(u) ≤ −mδ; g = 0 at depth 0; x(t − 1) < 0 = W | true | none |
| 2.4 (a), (b) | pair (depth, depth); u = 0 in the ℚ≥0 step; the line | (depth, depth) is not boundable (a > 0 breaks the lower bound, a = 0 the upper), (−depth, −depth) is, d = −2·depth via the list M·M; u = 0 gives (0,0); N = 1, b = {t^m}, b′ = {1} | true; route complete | none |
| 3.1 (a)–(c) | p = 2; s = ∅; cusp with s = {t} | ⌊B/p⌋ + C ≤ B since B ≥ 2C; d²V^(p^l) ⊆ V^(D+p^l); t⁵, t⁷ ∈ A | true | N03 |
| 3.2 | f = 0; U = span{1,t}; h_c = −ord_(t−c) | φ_i(⊥) = ⊥ from h(0) = ⊥; pieces closed under the defining rule; h_c(t − c) = −1 < 0 | true | none |
| 3.3 | N = 0, 1, 2 for p = 2, 3; l = 1 and l ≥ 2 | q = 2, 2, 4 ≤ 2, 4, 6; q = 3 ≤ 3, 6, 9; exponents pe′ + e ≤ p^l − 1 | true | none |
| 4.1 Check | one point, one axis | active set {j₀, m}, anchored with m = 1 | true | none |
| 4.2 (a), (b), Checks | halved radii; two axes swapped | weight −2 → −1; active sets {j,2} and {j,1} | true | none |
| 4.3 (a), (b) | q = 1; ρ(x) = 0; J = ∅; r = (1,1), q = 2 | new weight w − s·rem; s = 0 when ρ = 0; radii (0,0,2), characters (−1,−1,−1), (1,−1,0); q·δ′_∗ > −q and divisible by q | true | none |
| 4.4 | δ = (−1, 2), ρ = (1,1) | r = (2,1), s = 1/2, radii (0, 1/2, 1/2), ⟨δ,r⟩ = 0, count 1 → 0 | true | none |
| 4.5 (a)–(d) | T = ∅; index-2 frame; anchored one-axis frame | θ − ma = Σ(M + a_t)(−m e_t); monoid {u + v even, \|u\| ≤ −v}; π + e_i − (char_i)λ = e_m + e_(j₀), e_m, 2e_m + e_τ; (b) completed with N′ = N·q·Π | true | N03 |
| 4.6 | index-2 frame; axes with r_t ∈ [0,q) | heights in (0,q); injection of classes; pair (2,1) → (1,1); matrix [[1,1],[1,0]] sends (2,−1), (0,1) to (1,2), (1,0) | true | none |
| 4.7 | T = ∅; X = ∅; D = ∅ | θ = (), π = 0; vacuous; F = F₀ | true | none |
| 5.1 | the line; index both base and mark | weight ⟨β,ρ⟩ = −depth; forces depth 0 | true | none |
| 5.2 Check | Y = {m} and Y = {j₁} | ⟨e_m,w⟩ = −depth ≤ 0; with Y = {j₁} the only monomial equal to t has a_(j₁) = 1 − pc < 0 or weight 0 > −depth | true | none |
| 5.3 | the line; lead d coinciding with a coordinate | exponent −3q at an active index; p ∣ q; ⟨a,w⟩ = r_x(m) ≤ r_x(z_j) ≤ w | true | none |
| 5.4 | b_f = b′_f; the line | weight (N/N_f)(b_f − b′_f)/N = r_x(f); radii depth on M and b_t, 0 on {1} | true | none |
| 5.5 | scalar expansion with a_i < 0 at an F₀-active index | still admissible: only inactive indices are constrained | true | none |
| 6.1 | T = ∅; the line | ⟨θ,ρ⟩ = 0 and depth = 0 always; x(t²) = −2·depth < −depth | true | none |
| 6.2 | the line; U of clause (iii) | C = (t); u = (t, 1, t); z^(a−π) has character 0 and is ≥ 0 off I_x | true | N05 |
| 7.1 | the line at the origin | P = {m, τ}, z_(j₁) = z^(e_m + e_τ) | true | none |
| 7.2 | the line; minimality of B | B = {m}, Q = {τ}, u′_τ = t; surjection ℤ^B → (ℤ/p)^T gives \|B\| ≥ \|T\| | true | none |
| 7.3 | the line; k = 𝔽_p(s); inactive axis | z_j = u′_j·∏u′_t^(−β_t); s ∉ 𝔽_p(s^p)(t); x(u′_t) < 0 strictly | true | none |
| 7.4 | A = K = k; M = {1} | C = A, P = Q = ∅, unit boundary | true | none |
| §5.11 (a)–(c) | ι = ∅; σ = id; 𝔽̄_p² with Frobenius | only E saturated; every subspace saturated; p + 3 saturated subspaces (5 for p = 2, 6 for p = 3); a_l = c_l − σ⁻¹(c_l) gives σ(a_l) = σ(c_l) − c_l | true | none |
| §0.27 (a)–(c) | zero ring; k[η]/(η²); cusp; non-domain R in (c); empty family | (b + i)^p = b^p as p = 0 and i² = 0; η^p = 0; dimension 2 > 1; trdeg_k R = max over minimal primes = dim R + trdeg κ; perfect R is a field | true | C03 |

### Checks run

    depcheck: 75 roadmaps, 269 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
    sections: 0 finding(s) against 16c7d08e5847 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line for this roadmap.

## Not verifiable

- Elaboration. No Lean was run in this pass. The 62 declarations of `Suggested.lean` were read against their recorded elaborated types (no lost binder); the 9 declarations of the two additions have no recorded type here, and were read as text only.
- The proofs of OAI26lib. The library was read as text and nothing in it was built; a status T1 is the filed status, and each T1 statement was checked here by following the README's route, not the Lean proof.
- 1.3(c), the use of LocalFieldsRamificationPartII §5.3 over a trivially valued k: the section states the inequality for an extension of valued fields (`Valuation.HasExtension`); that the trivial valuation of k fits that carrier was not elaborated.

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `MarkedAlgebra`, `ValuationFamily`, `Frame`, `Presentation` in `Suggested.lean`, and `finite_saturated_subspaces`, `exists_finite_cover_of_chains` in the PurityForFlatCohomology addition, keep the names and statement shapes of openai/math, folder lean/OAI (Graded/Weight/Basic.lean, LinearAlgebra/Semilinear.lean); the filing reports Apache-2.0 with an unfilled copyright line.
- Licence: `sources.toml` records the copy read from GitHub's raw host under the licence class `author-page`; whether the publisher's repository counts as an author's page is not for this pass to settle.
- Not tested: the only source is a machine-written, unrefereed Lean library, read as text and not built (README, Conventions). The routes of the statements with status T2 (1.4(a)–(c), 2.4(b), 3.1–3.3, 4.4, 4.5) were completed by the package and checked here by hand only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e2ba12d4e7bbf4ced9981a0abe15764eaef96fb3", "job": "RT-ResolutionInPositiveCharacteristicPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
