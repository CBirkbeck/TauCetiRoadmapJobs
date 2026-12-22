<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41974#issuecomment-7942003377 -->
Red team round 2 pass b (claude) of 4e174f1

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (docstrings and file headers of OAI26lib beside the README and the docstrings of `Suggested.lean` and of the additions), none shared; largest share OAI26lib, 33 of 33 locators; contents compared with OAI26lib (a Lean library: its folder and file layout, it has no table of contents): independent. Layers 2, 3 and 5 each draw on several of its folders, its Cox folder is one layer of seven sections, and the order is forced by the needs lines (4.5 needs 4.3, 4.6 needs 4.5, 4.7 needs 4.2–4.6, 5.3 needs 3.3, 5.5 needs 4.7, 7.3 needs 6.2 and 7.2).

**Research link:** 7.4 is the second named input from which ResolutionInPositiveCharacteristicPartII is to derive the graded affine resolution statement of ResolutionInPositiveCharacteristic, the stated route to log resolution in characteristic p that the planned DivisorClassesOnSurfacesOverFiniteFields takes as an input (OpenAI, 2026, formal library). Rests on the README Summary and on OAI26lib, G/AffineResolution.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries every headline target (declarations opened in the cached text at commit 25d68c0; unrefereed). Field: mathematics (resolution of singularities in characteristic p). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Round 2. The thirteen items of round 1 (no finding among them) were checked one by one at this head: twelve are repaired, one is settled as not actionable in the package, and no repair introduced an error. The full pass was then run again on the whole README (29 sections), the two supplier additions and `Suggested.lean` (62 declarations, plus 9 in the additions): every statement, Check and route step was recomputed on its degenerate cases, every supplier citation was opened, every library name was looked up at the pins, and the source's declarations were opened in the cached text. No stated result, Check or route step was found false, and no new finding (S-numbered, P1 or P2) is raised.

Source independence: 11 passages compared with 1 source (docstrings and file headers of OAI26lib beside the README and the docstrings of `Suggested.lean` and of the additions), none shared; largest share OAI26lib, 33 of 33 locators; contents compared with OAI26lib (a Lean library: its folder and file layout, it has no table of contents): independent. Layers 2, 3 and 5 each draw on several of its folders, its Cox folder is one layer of seven sections, and the order is forced by the needs lines (4.5 needs 4.3, 4.6 needs 4.5, 4.7 needs 4.2–4.6, 5.3 needs 3.3, 5.5 needs 4.7, 7.3 needs 6.2 and 7.2).

Research link: 7.4 is the second named input from which ResolutionInPositiveCharacteristicPartII is to derive the graded affine resolution statement of ResolutionInPositiveCharacteristic, the stated route to log resolution in characteristic p that the planned DivisorClassesOnSurfacesOverFiniteFields takes as an input (OpenAI, 2026, formal library). Rests on the README Summary and on OAI26lib, G/AffineResolution.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries every headline target (declarations opened in the cached text at commit 25d68c0; unrefereed). Field: mathematics (resolution of singularities in characteristic p). No cited author matches the pull request's author.

## Round 1, item by item

Round 1 raised no finding; pass a listed seven small corrections and three format notes, pass b four small corrections and five format notes (five of pass b's repeat pass a's). Each is checked against the head.

| round-1 item | state at this head | witness (the repaired passage) |
|---|---|---|
| pass a C01, pass b C02: 2.1 does not name Tau Ceti's p-bases | repaired | 2.1, line 245: "This is Tau Ceti `TauCeti.IsPBasis` for the finite tuple x (in the form `TauCeti.isPBasis_iff_fintype`)"; both names on the needs line of 2.1 and under *From Tau Ceti*. Opened at the pin: `TauCeti/FieldTheory/Frobenius/PBasis.lean` defines `IsPBasis` as p-independence plus spanning over the Frobenius range, and `isPBasis_iff_fintype` gives the form over `ι → Fin p`. Recomputed: K = 𝔽_p(t), x = (t): both hold; x = (t^p): the image of `pSum` lies in K^p, both fail; r = 0: both say K perfect. |
| pass a C02, pass b N02: "six operations" | repaired | 2.2(a), line 307: "closed under the five operations". The definition lists three generators and five closures; `TropicalBound` has eight constructors (zero, param, entry; add, max, smul, neg, weaken). |
| pass a C03, pass b N03 (first slip): 4.5 step 3 | repaired | line 714: "Shift a′ by k·e_∗, with one k ≥ 0 for all of E′ … The shift is undone at the end". Recomputed: e_∗ has height −q; (θ′ − N′k·e_∗) − N′a′ = θ′ − N′(a′ + k·e_∗); for a″ of height h ≤ 0 and b active of height η > 0, c = H·a″ + m·char′_b with m = −hH/η ≥ 0 has height 0, q·c = L(π(c)), and θ′ = L(θ), N′ = NqH serve. T = {τ}, r = 1, q = 1, a′ = (2, 0): height 2, k = 2 gives (2, 2) of height 0. |
| pass a C04, pass b C04: ownership given to Parts VI and VII | repaired | Scope, line 1242: "*Parts III and IV.* … own the statement of the simultaneous refinement … The rest of that argument is outside this roadmap." Parts III and IV are packages on the board; no other line names a Part VI or VII. |
| pass a C05, pass b C03: route of §0.27(c) | repaired | the unit's route now reduces `trdeg_k R = dim R + trdeg_k κ` to the minimal primes and its needs line names six declarations; all six found at the pins (`Algebra.FormallySmooth.of_perfectField` in Mathlib `RingTheory/Smooth/Field.lean`; `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`; the four Tau Ceti names). Recomputed: k[x, y]/(xy) at 0: 1 = 1 + 0; k[x, y, z]/(xy, xz) at 0: 2 = 2 + 0; k[η]/(η²): 0 = 0 + 0. |
| pass a C06, pass b C01: Checks of 2.1 need k perfect | repaired | line 278: "**Checks.** Let k be perfect: over an imperfect k, such as 𝔽_p(s), k(t) has degree p² over its p-th powers". [𝔽_p(s, t) : 𝔽_p(s^p, t^p)] = p², so one element is no p-basis. |
| pass a C07: needs lines of 3.2, 6.2, 7.3 cite a layer with a title, not the id | settled (not actionable in the package; reason holds) | the four sections (PurityForFlatCohomology §5.11, DerivedDeRhamCohomology §0.27, LocalUniformization §2.6, SchemeAndStackFoundations §4.26) are not on main, where the section check reads those roadmaps; the Route and Dependencies paragraphs cite them by id (lines 494, 1074, 1177–1179, 1215). Not re-raised. |
| pass a N01: 3.3 step 2 "since k is perfect" | repaired | line 521: "since K has characteristic p". p = 2, k = 𝔽_2(s): (s + t)² = s² + t². |
| pass a N02, pass b N03 (second slip): 3.1 API | repaired | line 453: "Levels are monotone, V^N ⊆ V^M for N ≤ M, since 1 ∈ V; and they multiply". V = span{t}: V ⊄ V², so 1 ∈ V is needed and is given. |
| pass a N03: 4.3, second Check | repaired | line 657, last sentence: "The remainder of τ is r_τ = 1, not reduced modulo q". J = ∅, T = {τ}, r = 1, q = 1: reduced, no old index has positive remainder and the fourth clause fails. |
| pass b N01: "the filing", "Status (as filed)" | repaired | no occurrence of "filed" or "filing" in the README, the units or the Lean file; 29 `*Status:*` lines, one per section; 5.5 reads "T1 given 4.3–4.6, through 4.7" (the filed §4(c) is "T1 given §3", and filed §3 is 4.3–4.6). |
| pass b N04: `IsInfinitesimal` beside Mathlib | repaired | Conventions, line 25, and the docstring of `IsInfinitesimal`. ε: class positive, infinitesimal; 1: class 0, not; 0: top class, infinitesimal. |
| pass b N05: needs lines of 6.2 and 1.2 | repaired | 6.2, line 1056: "ResolutionInPositiveCharacteristic §3.2 (domination)"; 1.2, line 125: "(smoothness off a subspace, blow-up points, resolving)". |

No repair changed a statement, a section id or a Lean signature (the 62 elaborated types on record agree with the file as read), and none introduced an error.

## Findings

None.

## C01 — The status of 1.3(c) says its route is complete along OAI26lib, but the route written in 1.3 is not the library's

A reader who takes "T1" as the Conventions define it ("the route is complete along OAI26lib") will look for the Hahn-embedding argument of steps 3–5 of 1.3 in the library and not find it. The library's proof of domination (OAI26lib, RingTheory/LogValuation/Center.lean, `exists_infinitesimal_of_subring` at lines 39–46 and `exists_dominating` at line 95) shows that the value group is countable and embeds it into its own ultrapower by countable saturation (RingTheory/ValueField/Embedding.lean, `realizes_countable_cut` at line 46 and `exists_infinitesimal_embedding` at line 230). The README replaces this, correctly, by finitely many Archimedean classes, Mathlib's `hahnEmbedding_isOrderedAddMonoid` and the powers of ε in Mathlib's ℝ* (I recomputed it: at most n classes by the rational rank, the lexicographic order reads the smallest class first, and ε^(i+1)/ε^i is infinitesimal). So the statement is proved in the library, and the route here is the roadmap's own. The status line of 1.3 (line 190) would say so, as 2.4, 3.1, 3.3, 4.4 and 4.5 do: for example "(c) T1 in OAI26lib, by a countable-saturation embedding into its own value field; the route here replaces it by Mathlib's Hahn embedding". No statement changes.

## N01 — "as in §3.2 there" in the second Check of 4.6

The Check "Beside the cone complex" (line 767) ends "as in §3.2 there", meaning ConeComplexesAndSubdivisions §3.2, while this roadmap has its own section 3.2. Write "ConeComplexesAndSubdivisions §3.2".

## N02 — The short name VF is defined and never used

The Conventions (line 51) define "VF = RingTheory/ValueField", and no locator of the README uses it. Either drop it or use it in the status line of 1.3 (C01), which is where that folder is relevant.

## Verified sound

Counts: 62 declarations of `Suggested.lean` read (8 theorems, 54 definitions and structures) and 9 of the two additions; 29 README sections and 2 addition units read in full; 33 locators into OAI26lib checked (49 declaration names looked up in the cached files of the commit; the statements of `Frame.exists_ample_refinement`, `exists_monomial_expansion`, `exists_adapted_spanning_set`, the three theorems of LinearAlgebra/Semilinear.lean, `exists_ray_of_degree_neg`, `Subdivision` and the definitions of Graded/Cox/Frame.lean compared in full with the README's); 58 Checks recomputed (50 in the README, 8 in the additions); 16 supplier citations opened; 37 library names looked up at the pins.

Filed text: 7 sections compared (with the scope, conventions, ownership and notation paragraphs); departures: none. The rows `corrected: F03` (last clause of a subdivision: "every old index active for F′ was active for F"; OAI26lib, Graded/Cox/Ray.lean, field `active_of_star_mem_active` of `Subdivision`, line 125, quantifies over the embedded old indices) and `corrected: F05` (the vector-bound step of 5.5, taken for F₀) were checked against those findings and against the computation in the table below. The filed citations of board issue 40705's "Part II §§1(a), 2, 3, 8" are carried as Layers 1 and 2 here (Part II is later in the merge order and is a target without a README on the board, so the notions are stated here; their wording was compared with the filed §§1(a), 2, 3, 8 of Part II and agrees, and their statuses agree except as C01 says). The filed addition to PurityForFlatCohomology §5.6 is carried as §5.11 at the end of that layer; the filed clauses (e) and (g) of the p-basis addition used in the filed §6 are carried as DerivedDeRhamCohomology §0.27(a)–(c). The filed hypothesis "K essentially of finite type over k" of §5(b) is not repeated in 6.2 because 1.2(b) proves it for every marked algebra (the two statements are equivalent); it is kept in 7.4 as filed. Statuses: all 29 agree with the filed ones (§1 T1; §2 (a′), (a) T2, (b) T1 given (a), (c) T1 given Part II §8 and (b); §3 (b), (e), (g) T1, (c), (d), (f) T2; §4 T1 given §3; §5 (a) T1, (b) T1 given (a); §6 T1; §7 T1 given §§2(c), 4(c), 6(c)).

Headline theorems (README Summary): resolving centres 7.4, the ample refinement 4.7, regular centres 7.3, bounded Cartier expansions 3.3. All four are stated in `Suggested.lean`, with 1.3(c), 2.4(b), 5.4 and 5.5; the module docstring says every headline is statable, which is so. No padding: no declaration follows from a definition or a library lemma in one step, and none mirrors a Check. No `set_option`, no `lemma`, no sorry'd data (the 8 `sorry` are the bodies of the 8 theorems), imports by Mathlib module. No pull-request number, process word or machine path in the README, the units or the Lean file.

Ownership. Searched by object, on main and at the open heads: "marked algebra", "Cartier frame", "ample degree", "common-maximum", "p-spanning", "saturated subspaces", "finite fixed field" give no other owner (the hits are other subjects). The pinned Tau Ceti has no semilinear-system finiteness, no p-spanning families of rings, and no Cartier frames; it has `TauCeti.IsPBasis` and `Valuation.centerIdeal`, which the README cites. The nine supplier notions restated in `Suggested.lean` are word for word those of ResolutionInPositiveCharacteristic's Lean file at its open head, in this roadmap's namespace, so no fully qualified name is declared twice. Parts II, III and IV are targets on the board without a README: nothing of theirs can duplicate this text yet. No second adder of DerivedDeRhamCohomology §0.27 or PurityForFlatCohomology §5.11 (next free ids on main: Layer 0 of the first ends at 0.26, Layer 5 of the second at 5.10; neither README mentions the new id as a section of its own).

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | yes (open head) | yes | "a unit for R", "principal over R", the ideal cut by M, clause (a) for a local R |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | yes (open head) | yes | "smooth off", blow-up points, "resolves" with its two clauses |
| 1.3 | LocalFieldsRamificationPartII §5.3 | yes (main) | yes | rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K); used with K = k trivially valued |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-monomials with exponents below p form a k^p-basis |
| 3.2 | PurityForFlatCohomology Layer 5 (§5.11, the addition) | the unit of this package | yes | clause (c), for ι finite; 3.2 has ι finite and nonempty |
| 4.6 (comparison only) | ConeComplexesAndSubdivisions §§3.1–3.2 | yes (main) | yes | multiplicity, box points, index a_j·mult(σ); the Check's cone ⟨(1,0),(1,2)⟩ and box point (1,1) are §3.1's own Check |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | yes (open head) | yes | clause (a) |
| 6.2 | ResolutionInPositiveCharacteristic §3.2 | yes (open head) | yes | domination: S ⊆ R and units of R in S are units of S |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | yes (open head) | yes | blow-up points of a subspace |
| 6.2 | LocalUniformization Layer 2 (§2.6 at the open head of ResolutionInPositiveCharacteristic) | yes (open head) | yes | minimality in the definition: R ⊆ S for local S ⊇ A dominated by R with S·M principal |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | yes (open head) | yes | "resolves" |
| 7.3 | LocalUniformization Layer 2 (§2.6) | yes (open head) | yes | (d): A finitely generated over k and M finitely generated give blow-up points essentially of finite type |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26 at the open head) | yes (open head) | yes | part of a regular system of parameters as independent classes in m/m², monomial ideals with exponents ≥ 1 |
| 7.3 | DerivedDeRhamCohomology Layer 0 (§0.27, the addition) | the unit of this package | yes | (a), (b), (c) as used in steps 3 and 5 |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | yes (open head) | yes | "resolves" |
| §0.27 (addition) | DerivedDeRhamCohomology §0.23 | yes (main) | yes | a family is a p-basis exactly when its differentials are a basis |

Dependency check:

```text
depcheck: 75 roadmaps, 262 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
sections: 0 finding(s) against a81ea38127b4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### The adversarial pass, README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a)–(c) | trivial weight; degree weight on k[t], f = 1 + t, g = 1 + t | lead(lead f) from the two component laws: (lead f)_d ≠ 0 only at d = W(f), so W(lead f) = W(f); f_1 = t, f_0 = 1, W(f − lead f) = 0 < 1; (t·g)_2 = t² = t·g_1 | hold | none |
| 1.2 Checks | marks {1}; line with M = {t}; M = {t, 1 − t} | boundary A, blow-up points the local localisations; (t) cut at the origin; t + (1 − t) = 1 with neither a unit of k[t] | hold | none |
| 1.3(c) | R = K; K algebraic over k; R = k[t]_(t); R = k[s, t]_(s, t) with the lexicographic valuation | x = 0; x = 0 and R a field; x = −ε·ord_t, x(t) = −ε; x(s) = −ε, x(t) = −ε², x(s/t^m) = −ε + mε² < 0 | holds; classes ≤ rational rank ≤ n | none (C01 on the status) |
| 1.4 (a)–(d) | degree weight, x(t) = −δ; f = 1/t | tilt = (1 − δ)·deg; tilt(1/t) = −(1 − δ) > −1 = W; sum case: W(f) = W(g) > W(f + g) gives a real gap, else lead(f + g) = f_d + g_d | hold | none |
| 2.1 (a)–(d), Checks | line; cusp k[t², t³], p = 3; p = 2 in (d); −ord_(t−1) | C_e(t^m) = t^⌊m/p⌋; cusp: m ∈ {0, 2, 3, 4, …} gives j = (m − 2e)/3 ≥ 0 (m = 3: C_0 = t ∉ A; m = 1 ∉ A would give j = −1); d·C_e(d^(p−2)·d²f) = C_e(d^(2p)f) = d²C_e(f), d⁰ = 1 at p = 2; g(1 − t) = −1 < 0 | hold | none |
| 2.2 (a), (b) | −m·depth | negate (depth, depth), scale by m; every operation keeps f ≤ f′, negation only on coincident pairs | hold | none |
| 2.3 (a)–(c), Checks | line with g(x) = −depth·ord_t; x centred at t = 1 | x(t^m u) = −mδ + x(u) ≤ −mδ; depth 0 gives g = 0 = W; frame (t), d = 1 orthogonal also at δ = 0; g = x fails at t = 1 | hold | none |
| 2.4 (a), (b) | generators; max with a₁ > a₂; negation; line | (depth, depth) scaled by N = 1, d = −2·depth; a₂ + b₂ ≤ a₂ < a₁ − infinitesimal; N(−f) + (Nf + 2d) = 2d; at x = 0: a = N·W(f) + a′; line: N = 1, b = {t^m}, b′ = {1} | holds | none |
| 3.1 (a)–(c) | line, d = 1; cusp with s = {t}; q = 1 in (b) | φ(a^q m) = a·φ(m); (B + p^(l+1))/p + C ≤ B + p^l iff C ≤ B(1 − 1/p), true for B ≥ 2C; line: C = D = E = 0; cusp: d²t = t⁵ ∈ A, d³t = t⁷ ∈ A | hold | none |
| 3.2 | U = span{1, t}; h_c = −ord_(t−c) | φ_i(⊥) = ⊥ follows from f = 0; pieces of lower sets form a chain closed under the clause of §5.11(c); only multiples of t − c have h_c ≤ −1 | holds; orthogonality needed | none |
| 3.3 | line; p = 2, 3 and N = 0, 1, 2; n = 0 | exponents p·e′ + e ≤ p^l − 1; q = 2, 2, 4 ≤ 2, 4, 6 and 3, 3, 3 ≤ 3, 6, 9; n = 0: h trivial, S_l ⊆ span of p^l-th powers of a basis of S_0 | holds | none |
| 4.1, 4.2 | one-axis anchored frame; halved radii; axes (1, 0) and (0, 1) | I_x = {j₀, m}; weight −2 becomes −1; j stays active, axis 2 does not | hold | none |
| 4.3 (a), (b) | r = (1, 1), q = 2 on the index-2 frame; J = ∅ | remainders 0, 0, 1, 1; s = 1; radii (0, 0, 2); characters (−1, −1, −1), (1, −1, 0), weights −2, 0; q·δ′_∗ = ⟨δ, r⟩ − Σ d_i·rem_i > −q and divisible by q | hold | none |
| 4.4 | ρ = (1, 1), δ = (−1, 2) | r = (2, 1), ⟨δ, r⟩ = 0, s = 1/2, radii (0, 1/2, 1/2), count 1 to 0 | holds | none |
| 4.5 (a)–(d) | index-2 frame; anchored frame; T = ∅ | monoid {u + v even, abs(u) ≤ −v}; θ = (−2, −2M); π = e_m, λ_τ = −e_m gives e_m + e_(j₀), e_m, 2e_m + e_τ; (d): pivot N·R·𝟙_S + μ has entries ≥ R on S | hold | none |
| 4.6 | index-2 frame; X empty | pair (2, 1) to (1, 1): e_1, e_2, (−1, −1, −1) generate ℤ³; cone ⟨(2, −1), (0, 1)⟩ to ⟨(1, 0), (1, 2)⟩, box point (1, 1), index ½·2 = 1 | holds | none (N01) |
| 4.7 | anchored frame with D = ∅; T = ∅; J = ∅ | own refinement with θ = (−1); θ = (), π = 0; anchored forces X or T empty | holds | none |
| 5.1, 5.2 | line with z = (1, t, t); Y = {j₁} | marks have weight ⟨β, ρ⟩ = −depth; t = z^(e_m) with ⟨e_m, w⟩ = −depth ≤ 0; Y = {j₁} needs a_(j₁) = 1 − pb < 0 at an inactive index | hold | none |
| 5.3, 5.4 | line | Z = {1, t}; b_t = {t}, b′_t = {1}, N = 1; weight of t is 0 − depth = r_x(t); marks have character −N·e_M ≤ 0 | hold | none |
| 5.5 | line | d = e_j − a admissible for F₀ since a ≥ 0 off the F₀-active set; ⟨e_j − a, w₀⟩ ≥ 0 | holds | none |
| 6.1, 6.2 | line at the origin; T = ∅ | u_(j₁) = t, u_m = 1, u_τ = t; C = (t); max of x over S equals x(z^π) since z^π ∈ A·span(S); U inverse-closed in R is local and dominated by R | hold | none |
| 7.1, 7.2 | line at the origin | P = {m, τ}, z_(j₁) = z^(e_m + e_τ); ℤ^T = span of the characters of P ∩ I_x plus pℤ^T, so B is a basis modulo p, B = {m}, Q = {τ}, u′_τ = t | hold | none |
| 7.3, 7.4 | line; marks {1}; A = K = k; k = 𝔽_p(s) | boundary ideal (u′_τ^(−β_τ)) = (t); R^p[u′_Q] is the image of the p-monomial map and a k-algebra as k ⊆ R^p; n = 0: P = Q = ∅; R^p[t] ⊆ 𝔽_p(s^p)(t) ∌ s | hold; perfectness needed | none |
| §5.11 (a)–(c) | σ = Frobenius on 𝔽̄_p², C = (x^p, y^p); σ = id; ι empty | D_i(Σ a_l f_l(v)) = 0 with a_l = c_l − σ⁻¹(c_l); p + 3 saturated subspaces; every subspace saturated; only E | hold | none |
| §0.27 (a)–(c) | R = 0; k[t]_(t); cusp; 𝔽_p(s^(1/p)) over 𝔽_p(s); k[η]/(η²); a non-Noetherian local ring with a p-basis | R = R^p[X]/(X_i^p − x_i^p) gives the lift; derivation dual to x_j kills 𝔪² and separates x_j; cusp: 2 > 1; (b) is stated as independence in 𝔪/𝔪², which needs no Noetherian hypothesis | hold | none |

### The adversarial pass, `Suggested.lean`

All declarations are in `namespace TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV`. Unless noted, the context is `{k K : Type u} [Field k] [Field K] [Algebra k K]`; each elaborated type on record carries the binders listed.

| declaration | context beyond the default | README | compared on | result |
|---|---|---|---|---|
| `IsMonomialIdeal` | `{R} [CommRing R] [IsLocalRing R]` | SchemeAndStackFoundations §4.26 | n = 0 gives span{1} = ⊤; e_i ≥ 1 | agrees |
| `IsLocalizationOf`, `IsDominatedBy`, `IsPrincipalOver`, `IsUnitFor`, `IsSmoothOff`, `IsBlowupPoint`, `cutIdeal`, `Resolves` (8) | default | ResolutionInPositiveCharacteristic §§3.1–3.3, LocalUniformization §2.6 | identical to that roadmap's Lean file; M = 0 has no blow-up point; `IsDominatedBy S R` in the minimality | agree |
| `IsInfinitesimal` | none | Conventions | ε, 1, 0 | agrees |
| `Weight` (structure, 13 fields) | `A : Subalgebra k K` | 1.1 | trivial weight: val = 1, lead = id, comp 0 = id; each of the nine conditions has its field | agrees |
| `Weight.IsHomogeneous` | `{A}` explicit | 1.1 | lead f = f | agrees |
| `MarkedAlgebra` (structure) | `(k K)` explicit | 1.2 | 1 ∈ G, M ⊆ G nonempty, generators nonzero and homogeneous, `IsSmoothOff A M` | agrees |
| `MarkedAlgebra.HasResolvingCenter`, `IsCentred`, `Centred`, `depth`, `parameters`, `tilt`, `IsList` (7) | `(A : MarkedAlgebra k K)` | 1.2–1.4, 2.4 | depth as −sup′ over the nonempty marks; tilt 0 = 0; lists nonempty with nonzero members | agree |
| `exists_dominating_valuation` | `(k K)`, `hK : trdeg < ℵ₀`, `(R) [IsLocalRing R]` | 1.3(c) | R = K gives the trivial valuation | agrees, true as typed |
| `pSum`, `cartierCoeff` | `(p : ℕ) {r}` | 2.1 | r = 0: c ↦ c^p | agree |
| `CartierFrame` (structure) | `(k)` explicit, `(A) (p)` | 2.1 | `card_eq : r = trdeg`; denominator clause | agrees; characteristic and primality are hypotheses of the theorems that use it |
| `CartierFrame.IsOrthogonal`, `IsAdapted` | `{Γ₀} [LinearOrderedCommGroupWithZero Γ₀]` | 2.1 | −ord_(t−1) fails | agree |
| `TropicalBound` (inductive, 8 constructors) | `{X Γ} [AddCommGroup Γ] [LinearOrder Γ] [Module ℚ Γ]` | 2.2 | negation only on (f, f); weakening on Y | agrees |
| `ValuationFamily` (structure), `entries`, `HasCommonMaxFormulas`, `HasFiniteCover`, `HasSharedMaximum`, `HasIdealValues` (6) | `(A : MarkedAlgebra k K)`, `(p : ℕ)` for the cover | 2.3, 2.4 | Y = univ; the cover's index type finite, nonempty because the zero valuation is centred; (g/W)^N·b′ = b | agree |
| `ValuationFamily.hasIdealValues_of_hasCommonMaxFormulas` | `(g) (h)` | 2.4(b) | no characteristic hypothesis, as in the README | agrees, true as typed |
| `IsGeneratingSpace` | `(A) (V)` | 3.1 | 1 ∈ V, V ≤ A, adjoin = A | agrees |
| `CartierFrame.exists_monomial_expansion` | `(p) [Fact p.Prime] [CharP k p] [PerfectField k] [IsFractionRing A K]`, `Γ₀ : Type w` after `Y` and `mon` | 3.3 | quantifier order: Y, then N, then mon, then Γ₀ and h; f = 0 | agrees, true as typed |
| `Frame` (structure), `weight`, `char`, `IsActive`, `HasBounds`, `IsAnchored`, `Refines`, `IsAdmissible`, `RefinesComparisons`, `IsAmpleMonomial`, `IsAmpleDegree`, `HasAmpleDegree` (12) | `{X J T T′ Γ : Type*}`, each with the `Fintype`, `DecidableEq`, `AddCommGroup`, order instances it uses | 4.1, 4.2, 4.5 | axis: value 0, weight ρ_t; J empty: nothing admissible; five clauses of an ample monomial | agree |
| `Frame.exists_ample_refinement` | `{T : Type w} [Fintype J] [Fintype T] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [Module ℚ Γ]`, `D : Finset` | 4.7 | T′ in the universe of T; ordered additive group with a ℚ-action is an ordered ℚ-module | agrees, true as typed |
| `Presentation` (structure), `value`, `monomial`, `IsCompatible`, `HasCartierExpansion`, `HasScalarBounds`, `HasVectorBounds`, `AdmitsAnchoredFrame` (8) | `(A : MarkedAlgebra k K)`, `J : Type u`, `(p : ℕ)`, `{T} [Fintype T]` | 5.1, 5.2 | Y.card ≤ trdeg; conditions on (j, a); T : Type u | agree |
| `ValuationFamily.exists_presentation_admitsAnchoredFrame` | `(p) [Fact p.Prime] [CharP k p] [PerfectField k]` | 5.4 | line | agrees, true as typed |
| `Presentation.exists_ample_of_admitsAnchoredFrame` | `(p : ℕ)` only | 5.5 | no hypothesis on k or p, as the README says | agrees, true as typed |
| `Presentation.centre` | `{T} [Fintype T] [DecidableEq T]` | Layer 6 | a ∈ ℕ^(J ⊔ T) of character θ; line: (t) | agrees |
| `Presentation.resolves_centre` | `(p) [Fact p.Prime] [CharP k p] [PerfectField k] {T : Type u}` | 7.3 | span S = span centre ≠ ⊥ and resolves | agrees, true as typed |
| `hasResolvingCenter_of_hasFiniteCover` | the same, with `[Algebra.EssFiniteType k K]` | 7.4 | hypothesis kept as filed; A = K = k | agrees, true as typed |

The two addition files (9 declarations: `pMonomialSum`, three family predicates, three theorems for §0.27; two theorems for §5.11) state (a)–(c) and (b)–(c) of their units with every hypothesis in the declaration's own binders (fully qualified names, no `variable`); `finite_saturated_subspaces` has no finiteness of ι, as in the unit and in OAI26lib, LinearAlgebra/Semilinear.lean, line 93.

## Not verifiable

- No Lean was run in this pass. Elaboration of `Suggested.lean` and of the two addition files is taken from the recorded elaborated signatures (62 types, compared one by one with the file) and from the repair's report.
- OAI26lib was read as text. That its declarations are proved (the meaning of "T1") rests on the library's own claim: nothing in it was built here or by the authors of the roadmap.
- ResolutionInPositiveCharacteristicPartII, PartIII and PartIV are targets on the board without a README, and DivisorClassesOnSurfacesOverFiniteFields is named as planned: what the README says they own or consume was compared with their filed texts only.

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `Frame`, `Frame.Refines`, `Frame.RefinesComparisons`, `Frame.HasAmpleDegree`, `Frame.exists_ample_refinement`, `TropicalBound`, and `finite_saturated_subspaces`, `exists_finite_cover_of_chains` of the PurityForFlatCohomology addition keep names and statement shapes of openai/math, folder lean/OAI (Apache-2.0, copyright line unfilled).
- Licence: `sources.toml` records the copy read from GitHub's raw host under the licence class `author-page`; whether the publisher's repository counts as an author's page is for a human to settle.
- Not tested: the only source is a machine-written, unrefereed Lean library, read as text and not built. The routes the package completed itself (1.3(c), 1.4(a)–(c), 2.4(b), 3.1–3.3, 4.4, 4.5) were checked here by hand only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4e174f1b763961706da4f6e0975a63c1091c66d3", "job": "RT-ResolutionInPositiveCharacteristicPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
