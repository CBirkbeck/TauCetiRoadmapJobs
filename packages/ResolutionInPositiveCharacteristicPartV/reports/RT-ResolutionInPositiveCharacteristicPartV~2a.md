<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41974#issuecomment-7941789062 -->
Red team round 2 pass a (claude) of 4e174f1

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (eight definitions and four docstrings of OAI26lib beside the README and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, 29 of 29 locator blocks (it is the only source); contents compared with OAI26lib's module tree (a Lean library, it has no table of contents): independent. Layers 1–3 and 5 each draw on several folders; Layer 4 covers the folder G/Cox in an order its needs lines force (4.3 needs 4.1–4.2, 4.5 needs 4.3, 4.6 needs 4.3 and 4.5, 4.7 needs 4.2–4.6).

**Research link:** The headline 7.4 is the step that OpenAI (2026), OAI26lib G/AffineResolution.lean, composes from the anchored presentation, the ample presentation and the resolving centre inside its graded affine resolution; the README's Summary places it under log resolution in positive characteristic and the named arithmetic goals. Rests on the source read and the README.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance: every headline and central notion is a declaration of github.com/openai/math, read at commit 25d68c0 (unrefereed). Field: algebraic geometry and commutative algebra. Lowest rung: Mathlib valuations, hyperreals and Hahn embedding, Tau Ceti p-bases and centres of valuations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every item of round 1 is repaired at this head except the one the repair marked not actionable, whose reason holds; no repair introduced an error. In the second full pass every target of the README (29 sections), both supplier units and the 62 declarations of `Suggested.lean` were read line by line and the routes recomputed (table below); no statement, Check or route step was found false. One small correction and three format notes, none blocking. I ran no Lean.

Source independence: 12 passages compared with 1 source (eight definitions and four docstrings of OAI26lib beside the README and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, 29 of 29 locator blocks (it is the only source); contents compared with OAI26lib's module tree (a Lean library, it has no table of contents): independent. Layers 1–3 and 5 each draw on several folders; Layer 4 covers the folder G/Cox in an order its needs lines force (4.3 needs 4.1–4.2, 4.5 needs 4.3, 4.6 needs 4.3 and 4.5, 4.7 needs 4.2–4.6).

Research link: The headline 7.4 is the step that OpenAI (2026), OAI26lib G/AffineResolution.lean, composes from the anchored presentation, the ample presentation and the resolving centre inside its graded affine resolution; the README's Summary places it under log resolution in positive characteristic and the named arithmetic goals. Rests on the source read and the README.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance: every headline and central notion is a declaration of github.com/openai/math, read at commit 25d68c0 (unrefereed). Field: algebraic geometry and commutative algebra. Lowest rung: Mathlib valuations, hyperreals and Hahn embedding, Tau Ceti p-bases and centres of valuations.

## Round 1, item by item

Neither pass of round 1 raised a finding; the items below are its small corrections and format notes.

| round-1 item | state at this head | witness |
|---|---|---|
| pass a C01, pass b C02: Tau Ceti's p-bases of fields unnamed | repaired | 2.1 (line 245): "This is Tau Ceti `TauCeti.IsPBasis` for the finite tuple x (in the form `TauCeti.isPBasis_iff_fintype`)"; the names are on the needs line of 2.1, in the Tau Ceti contracts and in the unit §0.27. At the pin, `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`) is p-independence together with spanning over `(frobenius k p).fieldRange`, and `isPBasis_iff_fintype` rewrites it, for a finite family, as linear independence and spanning of the p-monomials indexed by `ι → Fin p`: what the sentence says. |
| pass a C02, pass b N02: "six operations" | repaired | 2.2(a) (line 307): "closed under the five operations"; the inductive `TropicalBound` has three generators and five closure constructors. |
| pass a C03, pass b N03: step 3 of the route of 4.5(b) | repaired | line 714: "Let E′ ⊆ ℤ^(T ⊔ {∗}) be finite and a′ ∈ E′. Shift a′ by k·e_∗, with one k ≥ 0 for all of E′ …". Recomputed: e_∗ has height −q; with a″ of height h ≤ 0, b an old index active for F′ of height η > 0 and H the product of the positive heights, c = H·a″ + (−hH/η)·char′_b has height 0, so q·c = L(π(c)); (θ′ − N′k·e_∗) − N′a′ = θ′ − N′a″. |
| pass a C04, pass b C04: Parts VI and VII | repaired | line 1242: "*Parts III and IV.* … own the statement of the simultaneous refinement, the first named input of Part II, and the first layers of the argument behind it. The rest of that argument is outside this roadmap." Parts II, III and IV are packages on the board. |
| pass a C05, pass b C03: inputs of the route of §0.27(c) | repaired | the unit's needs line names `Algebra.FormallySmooth.of_perfectField`, `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`, `KaehlerDifferential.kerCotangentToTensor_injective_of_formallySmooth`, `Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField`, `PrimeSpectrum.topologicalKrullDimAt_eq_ringKrullDim_localization_add_toNat_trdeg_residueField`, `TauCeti.formallySmooth_of_isRegularLocalRing`; each was found at the pins. The added reduction to minimal primes was recomputed: on k[x, y]/(xy) at the origin, 1 = max(1, 1) = 1 + 0. |
| pass a C06, pass b C01: Checks of 2.1 need k perfect | repaired | line 278: "**Checks.** Let k be perfect: over an imperfect k, such as 𝔽_p(s), k(t) has degree p² over its p-th powers, so no single element is a p-basis of k(t)." |
| pass a C07: four needs lines cite a layer where one section is used | not repaired, settled | marked not actionable in the package. The reason holds: PurityForFlatCohomology §5.11 and DerivedDeRhamCohomology §0.27 exist only as this package's units, and LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 only at the head of the open pull request that adds ResolutionInPositiveCharacteristic; the Route and Dependencies paragraphs cite all four by id. Not re-raised. |
| pass a N01: "since k is perfect" in 3.3, step 2 | repaired | line 521: "since K has characteristic p". |
| pass a N02, pass b N03: "Levels are monotone" | repaired | line 453: "Levels are monotone, V^N ⊆ V^M for N ≤ M, since 1 ∈ V; and they multiply, V^N·V^M = V^(N+M)." |
| pass a N03: remainder of an axis | repaired | line 657, last sentence; with J = ∅, T = {τ}, r = 1, q = 1 the reduced remainder would be 0 and the fourth clause of a subdivision could not hold. |
| pass b N01: "the filing" | repaired | no "filing" or "as filed" is left in the README, the units or `Suggested.lean`; every `*Status:*` carries the same status as before (compared with the filed text, below). |
| pass b N04: `IsInfinitesimal` beside Mathlib | repaired | Conventions, line 25; `Hyperreal.archimedeanClassMk_epsilon_pos` is at the pin (`Mathlib/Analysis/Real/Hyperreal.lean`). The value 0 has class ⊤ > 0 and satisfies both forms. |
| pass b N05: needs of 6.2 and 1.2 | repaired | line 1056 lists "ResolutionInPositiveCharacteristic §3.2 (domination)"; line 125 reads "(smoothness off a subspace, blow-up points, resolving)". |

No new error from the repairs: the changed sentences were each recomputed (rows 2.1, 2.2, 3.1, 3.3, 4.3, 4.5 and §0.27 of the table below).

## C01 — The consumer sentence on ResolutionInPositiveCharacteristicPartIII says it uses the stable subspace of 3.1(c), while the text filed for that part states that subspace itself

Under `## Downstream consumers` (line 1220), Part III "uses, in its simultaneous refinement, the C_e-stable finite-dimensional subspace of 3.1(c)". The text filed for Part III (board issue 40707, the closing paragraph "Not in this entry") says that of the two filtration files it keeps the stable subspace, in its own §11(i), and leaves the rest to this part. A reader of the two would find the stable subspace with two prospective owners. Part III has no roadmap text yet, so nothing is duplicated today. The smallest change here is to say that 3.1(c) states the C_e-stable subspace and that Part III's simultaneous refinement needs it, without saying how Part III will cite it; the choice of owner is made when Part III is written.

## N01 — A bare "§3.2 there" in the second Check of 4.6 reads as this roadmap's own 3.2

In the Check "Beside the cone complex" of 4.6 (line 767), "as in §3.2 there" means ConeComplexesAndSubdivisions §3.2, but this roadmap has a section 3.2 (uniform spanning sets). Write "as in ConeComplexesAndSubdivisions §3.2".

## N02 — Two needs lines omit a section the definition in their own text uses

5.5 defines an ample presentation through "an ample monomial of degree θ" (4.5), and its needs line lists 4.2, 4.7, 5.1 and 5.2; 2.3 opens "Fix a marked algebra" (1.2) and lists 1.1, 1.3, 1.4, 2.1 and 2.2. Both are reached through the sections listed (4.7 needs 4.5; 1.3 needs 1.2), so no order changes; adding 4.5 and 1.2 makes the lines complete.

## N03 — The manifest's locator still says "the design"

`sources.toml` ends its locator with "cited by file and declaration in each section of the design"; the text it describes is now the roadmap. Write "of the roadmap".

## Questions for the author

- 5.4, Check "The line": the route takes as axes "the lists M, b_f and b′_f", and here M = b_t = {t} as sets. Is the axis set the set of distinct lists (two axes, {t} and {1}) or one axis per role (four)? The frame is compatible and anchored on either reading (I checked both: the mark and the member of b_t then share or do not share the character −e), so nothing is wrong; one word would settle how an implementer indexes T.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a)–(c), `Weight` | trivial weight; degree weight on k(t), f = 1 + t; h = lead f | (lead f)_d ≠ 0 only at d = W(f), and h_(W(h)) = lead h ≠ 0, so W(h) = W(f); (f − lead f)_d = 0 for d ≥ W(f); (t(1 + t))_2 = t² = t·(1 + t)_1 | hold | none |
| 1.1, Lean `sum_comp` against the source's `exists_sum_coeff` | f = Σ_(d ∈ s) f_d | f_e = Σ_(d ∈ s) (f_d)_e is f_e for e ∈ s and 0 otherwise | the added clause follows from `comp_comp` | none |
| 1.2 (a), (b), Checks | M = {1}; k[t], M = {t}; M = {t, 1 − t}; R = k(t) | blow-up points of span{1} over A are the A_𝔭 (a local S ⊇ A dominated by A_𝔭 contains A ∖ 𝔭 as units); cut ideal (t) at the origin, unit elsewhere; k(t) formally smooth over perfect k | hold | none |
| 1.3 (a)–(c), `exists_dominating_valuation` | K = k(t), R = k[t]_(t); k(s, t) lexicographic; K algebraic; R = K; f = 0 | x(t) = −ε; class of (1, 0) is the smaller class, so x(s) = −ε, x(t) = −ε², x(s/t^m) = −ε + mε² < 0; trivial valuation; x(0) = 0 ≠ 1 in the multiplicative carrier, so the unit clause is not asked of 0 | hold | none |
| 1.4 (a)–(d), `tilt` | W(f) = W(g) = W(f + g); W(f + g) < max; f, g ∈ K ∖ A; f = 1/t | (f + g)_d = f_d + g_d with f_d = lead f if W(f) = d, 0 if W(f) < d (only linearity of the components and the conditions for f ≠ 0 are used, so (a) holds on K); tilt(1/t) = −(1 − δ) > −1 | hold | none |
| 2.1 (a)–(d), `CartierFrame`, Checks | cusp, p = 3, m = 0, 2, …, 7; p = 2 in (d); g = −ord_(t−1); k = 𝔽_p(s) | m = 3j + 2e gives (e, j) = (0,0), (1,0), (0,1), (2,0), (1,1), (0,2), (2,1), all j ≥ 0, m = 1 gives j = −1; d²C_e(f) = d·C_e(d^(p−2)·d²f) with d⁰ = 1; g(1 − t) = −1 < 0; [k(t) : k(t)^p] = p² | hold for perfect k, as the Checks now say | none |
| 2.1: bijectivity of `pSum` is `TauCeti.IsPBasis` | K = 𝔽_p(t), x = (t), x = (t^p), r = 0 | basis 1, …, t^(p−1) over 𝔽_p(t^p); image of `pSum` in K^p; c ↦ c^p bijective iff K perfect | equivalent | none |
| 2.2 (a), (b), `TropicalBound` | (depth, depth); weakening to a coincident pair | −m·depth from `neg` then `smul`; h ≤ f ≤ f′ ≤ h forces equality on Y | hold | none |
| 2.3 (a)–(c), `ValuationFamily`, `HasFiniteCover` | line, g(x) = −depth(x)·ord_t; δ = 0; x centred at t = 1; S containing 0 | x(t^m·u) = −mδ + x(u) ≤ −mδ; trivial valuation orthogonal for (t); x(t − 1) < 0 = W(t − 1); lead 0 = 0 | hold | none |
| 2.4 (a), (b), `hasIdealValues_of_hasCommonMaxFormulas` | generators (0, 0), constants W(f), depth, entries; sums with (N, d), (N′, d′); maxima; u/v with u = 0; negation | (depth, depth) is scaled with N = 1, d = −2·depth; common pair (NN′, N′d + Nd′); u(Nf + d) for the rational multiple; −Nf + (Nf + 2d) = 2d; coincident boundable pair gives u ≤ a + b(x) ≤ a + max_b r_x ≤ u; at the zero valuation a = N·W(f) + a′ | the route proves the statement; the Lean form (g/W)^N·sup b′ = sup b is N·r_x + b′ = b | none |
| 3.1 (b), (c) | q = 1; p = 2; cusp, s = {t}; V without 1 in its basis | monomials of degree N are a^q·m with deg a ≤ ⌊N/q⌋; ⌊(B + p^(l+1))/p⌋ + C ≤ B + p^l iff C ≤ B(1 − 1/p), and B ≥ 2C; d²t = t⁵, d³t = t⁷ | hold | none |
| 3.2 and its form with Γ fixed | f = 0; U = span{1, t}; h_c = −ord_(t−c); lower sets s ∋ ⊥ | φ_i(⊥) = ⊥; max_i φ_i(h(C_i f)) ∈ s iff every term is, so each piece is {f : C_i f ∈ piece(φ_i⁻¹ s)}; only multiples of t − c have h_c ≤ −1 | hold | none |
| 3.3, `CartierFrame.exists_monomial_expansion` | p = 2, 3 with N = 0, 1, 2; r = 0 (K finite over perfect k); l = 1, l ≥ 2 | q = 2, 2, 4 and 3, 3, 3; exponents pe′ + e ≤ p^l − 1; p^(l−1) ≤ N gives p^l ≤ pN; for r = 0 every valuation trivial on k is trivial on K | holds; the source's statement (S/CartierFrame/Expansion.lean, `exists_monomial_expansion`) has the same bounds | none |
| 4.1–4.2 | anchored one-axis frame; halved radii; ρ = (1, 0), ρ′ = (0, 1) | I_x = {j₀, m}; −2 against −1; active sets {j, 2} and {j, 1} | hold | none |
| 4.3 (a), (b) | r = (1, 1), q = 2; J = ∅, r = 1, q = 1; ρ(x) = 0; ray outside the unit box | new weight w − s·rem; s = 1, radii (0, 0, 2); s = 0 where ρ = 0; q·δ′_∗ = ⟨δ, r⟩ − Σ d_i·rem_i > −q, where only remainders of J occur and those are < q for every ray | hold | none |
| 4.4 | δ = (−1, 2), ρ = (1, 1) | r = 2e_1 + e_2, s = min(1/2, 1) = 1/2, radii (0, 1/2, 1/2), ⟨δ, r⟩ = 0; for q = 1 the only indices of positive remainder are the two axes | holds | none |
| 4.5 (a)–(d) | index-2 frame; anchored frame; T = ∅; (d) with reserve R | (β − α, −(α + β)) describes the monoid; π + e_i − (char_i)_τ·λ_τ = e_m + e_(j₀), e_m, 2e_m + e_τ; pivot N·R·𝟙_S plus a monoid element, entries ≥ −R on S and 1 off S | hold | none |
| 4.6 | index-2 frame; step 4 with h_c ∈ [0, η) | c − char′_b has height in [−η, −1], nonzero and of absolute value < q, so ∗ is active; new active sets attaining the maximum inject into the old ones other than x's; (2, −1) ↦ (1, 2), (0, 1) ↦ (1, 0), box point (1, 1) | holds; agrees with ConeComplexesAndSubdivisions §§3.1–3.2, Checks | none |
| 4.7, `Frame.exists_ample_refinement` | D = ∅; T = ∅; X = ∅; J = ∅ with T, X nonempty | F₀ itself; pivot 0; vacuous; not anchored, so no instance | holds | none |
| 5.1–5.2 | line, J = {j₀, j₁, m}; Y = {j₁}; T = ∅ | weights 0, 0, −depth; a_(j₁) = 1 − pc ≥ 0 forces weight −pc·depth ≥ 0 > −depth; T = ∅ forces depth 0 everywhere | hold | none |
| 5.3 | line; lead d equal to a lead x_i | x(lead d) = tilt_x(d) − W(d) = r_x(d) = weight; exponent e_i − 3q, negative only at the active denominator; ⟨a, w⟩ = r_x(m) ≤ r_x(z_j) ≤ w(x, j) | holds | none |
| 5.4, `exists_presentation_admitsAnchoredFrame` | line, Z = {1, t}; b_f = b′_f | weight (N/N_f)(b_f − b′_f)/N = r_x(f); list members have weight b(x) and r_x ≤ b(x) by the shared maximum | holds | none |
| 5.5, `exists_ample_of_admitsAnchoredFrame` | line; comparison e_j − a; p = 0 | −a_i ≤ 0 at inactive i; ⟨e_j − a, w₀⟩ ≥ 0; the statement does not read p beyond divisibility | holds | none |
| 6.1 | line, t and t²; T = ∅ | −depth and −2·depth; ⟨θ, ρ⟩ = 0 and depth = 0 always | holds | none |
| 6.2 | line at the origin; S a proper subset of the generating monomials; U of (iii) | z^π = Σ a_s·s gives x(z^π) ≤ max_S x(s) ≤ ⟨θ, ρ⟩; u = (1, t, 1, t) on (j₀, j₁, m, τ); z^(a−π) has character 0 and is ≥ 0 off I_x | holds | none |
| 7.1–7.2 | line at the origin; minimality of B; i ∉ P | P = {m, τ}, B = {m}, Q = {τ}, u′_τ = t, u′_m = 1; a″ = a′ + m·a removes b from B; factors u′_l with l ∉ P occur only as p-th powers | hold | none |
| 7.3, `Presentation.resolves_centre` | line; k = 𝔽_p(s); β_t = 0 at an inactive axis; T = ∅ | z_j = u′_j·∏ u′_t^(−β_t); {Σ c_e^p u^e} is a subring containing R^p ⊇ k; −depth = ⟨β, ρ⟩ < 0 forces some inactive t with β_t < 0; centre contains 1 | holds | none |
| 7.4, `hasResolvingCenter_of_hasFiniteCover` | line; marks {1}; A = K = k | S = {t}; depth 0 everywhere; P = Q = ∅, `pSum` is c ↦ c^p | holds | none |
| §5.11 (a)–(c) of PurityForFlatCohomology (unit) | E = k², C = σ ⊕ σ; ι = ∅; E = 0; W = E in (b) | a line is saturated iff its slope is fixed by σ; only E; Σ(σc_l − c_l)·f_l∘C_i = 0 gives D_i(Σ a_l f_l(v)) = 0 with a_l = c_l − σ⁻¹c_l; E maps to U/U = 0 | hold | none |
| §0.27 (a)–(c) of DerivedDeRhamCohomology (unit) | k[t]_(t); cusp; 𝔽_p(s^(1/p)) over 𝔽_p(s); k[η]/(η²); infinite family in (b) | R = R^p[X_i]/(X_i^p − x_i^p), so derivations over R^p are free on the X_i; derivation space of dimension 2 > 1; η^p = 0; dim Der ≤ number of members ≤ trdeg_k R | hold | none |

## The supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ResolutionInPositiveCharacteristic §§3.1, 3.2, 3.3 | yes, at the head of the open pull request that adds it | yes | the nine restated definitions of `Suggested.lean` agree symbol for symbol with that roadmap's, in another namespace |
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | yes | yes: units for R, principal spans, clause (a) | |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | yes | yes: "smooth off", blow-up points, "resolves" | |
| 1.3 | LocalFieldsRamificationPartII §5.3 | yes, on main | yes: rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K) | used over a trivially valued k |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes: p-monomials form a basis over the p-th powers | |
| 3.2 | PurityForFlatCohomology Layer 5 (the unit §5.11) | Layer 5 ends at §5.10 on main; 5.11 is free and unmentioned there | yes: clause (c) | the unit is a `###` heading, as §5.10 is |
| 4.6 | ConeComplexesAndSubdivisions §§3.1–3.2 | yes, on main | yes: multiplicity, box points, index a_j·mult | comparison only |
| 6.2 | ResolutionInPositiveCharacteristic §§3.1, 3.2, 3.3 | yes | yes: §3.2 defines domination as the route uses it | |
| 6.2 | LocalUniformization Layer 2 (§2.6) | yes, in LocalUniformization at the head of the same open pull request | yes: minimality in the definition | |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | |
| 7.3 | LocalUniformization Layer 2 (§2.6) | yes, same head | yes: clause (d), A finitely generated and the module finitely generated | |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | yes, same head | yes: monomial ideals, part of a regular system of parameters | |
| 7.3 | DerivedDeRhamCohomology Layer 0 (the unit §0.27) | Layer 0 ends at §0.26 on main; 0.27 is free and unmentioned there | yes: clauses (a), (b), (c) | the unit is a `###` heading, as §0.26 is |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | |
| unit §0.27 | DerivedDeRhamCohomology §0.23 | yes, on main | yes: a family is a p-basis exactly when its differentials form a basis | |

Direction of supply:

```text
depcheck: 77 roadmaps, 275 edges, 0 problem(s)
```

Needs of the sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
sections: 0 finding(s) against ec2220105bbf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line for this roadmap.

## Verified sound

- Declarations read: all 62 of `Suggested.lean` (8 theorems; the rest definitions and structure fields) and the 9 of the two units. The elaborated types recorded for the 62 were compared with the README statements: no binder is missing and no generality differs (3.3 quantifies the value group after Y and the monomials; 4.7 returns axes in the universe of T; 5.5 carries no hypothesis on k or p; 7.4 keeps `[Algebra.EssFiniteType k K]` as filed).
- Headline theorems: the README's are 1.3(c), 2.4(b), 3.3, 4.7, 5.4, 5.5, 7.3 and 7.4; all eight are stated, none through a stand-in. No declaration follows in one tactic from the pins, restates a definition or mirrors a Check; every definition is used by a headline. No `set_option`, `lemma`, sorry'd data, `#eval`, or import outside Mathlib.
- Targets read: all 29 sections of the README and the two units, every line; every Check of Layers 1–7 and of the two units recomputed (table above), none false, none vacuous.
- Locators verified: in nine files of OAI26lib opened at commit 25d68c0 (G/Weight/Basic, G/MarkedAlgebra/Basic, G/ValuationFamily/Basic, G/Presentation, G/Cox/Ray, G/Cox/Frame, G/Center/CharacterLift, G/Center/FrobeniusGenerators, S/CartierFrame/Expansion) and in G/AffineResolution, 38 named declarations were found where the README cites them, and the definitions `Weight`, `MarkedAlgebra`, `CenteredValuation`, `ValuationFamily`, `HasFiniteCover`, `Presentation`, `Compatible`, `CartierExpansion`, `Subdivision`, `Refines`, `AmpleMonomial`, `AdmissibleComparison`, `RefinesComparisons`, `Saturated` and the statements `exists_monomial_expansion` and `exists_frobenius_generators` were read against 1.1, 1.2, 1.3, 2.3, 5.1, 5.2, 4.3, 4.2, 4.5, 6.2, 3.3 and 7.2 and agree. The locator of 7.4 is exact: the proof of `affine_resolution` applies the three declarations in turn and no single declaration states 7.4.
- Library names: `hahnEmbedding_isOrderedAddMonoid`, `LocalSubring.exists_le_valuationSubring`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `Algebra.FiniteType.isNoetherianRing`, `AddCommGroup.equiv_directSum_zmod_of_finite'`, `IsRegularLocalRing`, `Valuation.IsTrivialOn`, `Valuation.centerIdeal`, `TauCeti.IsPBasis`, `TauCeti.pMonomial`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.formallySmooth_of_isRegularLocalRing` and the six names added to the unit §0.27 were found at the pins.
- Sibling citations checked: 15 (table above). The two units take ids their layers have free on main, in the form of the last unit there, with a needs line, no record line, no source line and no gap; their routes derive each clause (recomputed above). Both suppliers' `Suggested.lean` import all of Mathlib, which holds every carrier the units' declarations use. No other package on the board and no open pull request adds to either supplier.
- Ownership: searched by object on main and in the open pull requests (Cartier frames of this kind, marked algebras, centred valuations, common-maximum formulas, the ample refinement, semilinear systems, p-spanning families, hyperreal-valued valuations): no second owner. The pinned Tau Ceti has no hyperreal-valued valuation and no ring-level p-basis. DivisorClassesOnSurfacesOverFiniteFields and Parts II, III and IV are packages on the board.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative or machine path in the README, the Lean file, the manifest or the units.
- Filed text: 7 sections compared (with the scope, conventions, ownership and notation paragraphs); departures: none. The rows `corrected: F03` (§3(a), the last clause of a subdivision read on old indices; the source's `Subdivision` quantifies it over old indices) and `corrected: F05` (§4(b)–(c)) stand. Every status is the filed one (§1 definitions T1; §2 (a′), (a) T2, (b) T1 given (a), (c) T1 given the ideal values and (b); §3 (b), (e), (g) T1 and (c), (d), (f) T2; §4 T1 given §3; §5 (a) T1, (b) T1 given (a); §6 T1; §7 T1 given its three inputs). The filed forms of §2(a′) and §2(a) with Γ fixed stand as targets beside the uniform ones. In 6.2 and Layer 7 the filed hypothesis "K essentially of finite type" follows from the marked algebra (1.2(b)), so the statements are the filed ones; 7.4 keeps it. The filed citations of Part II §§1(a), 2, 3 and 8 are Layers 1 and 2 here, and the filed additions are the units §5.11 and §0.27, as the accepted plan has them.

## Not verifiable

- I ran no Lean. That `Suggested.lean` elaborates, and its elaborated types, are the worker's record; the nine declarations of the two units were read, not elaborated.
- The statuses T1 and T2 say how far the source's Lean goes. The source was read as text and nothing in it was built, so they rest on the routes recomputed here. (The source's `exists_monomial_expansion` carries a proof term; the filed status of 3.3 is T2 and is kept.)
- The docstring search of the libraries failed for all 61 declarations; ownership at the pins rests on my search by object.
- Whether a text on perfectoid rings and Dieudonné modules would state the semilinear systems of §5.11: the filed text places the addition beside §5.6 of that roadmap, and the unit is stated for any field with an automorphism of finite fixed field.

## Source issues

- none

## For the human reviewers

- **Licence.** `Weight`, `MarkedAlgebra`, `ValuationFamily`, `Presentation`, `Frame`, `Frame.Refines`, `Frame.RefinesComparisons` and `TropicalBound` of `Suggested.lean` agree in shape and statement with openai/math, `lean/OAI/AlgebraicGeometry/Resolution/Graded` and `Simultaneous/CommonMax.lean` (Apache-2.0, copyright line unfilled).
- **Licence.** `sources.toml` records the copy read from GitHub's raw host under the licence class `author-page`; whether the publisher's repository counts as an author's page is for a human.
- **Not tested.** The only source is a machine-written, unrefereed Lean library, read as text and not built; the routes the package completed itself (2.4(b), 3.1–3.3, 4.4, 4.5) were checked by hand only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4e174f1b763961706da4f6e0975a63c1091c66d3", "job": "RT-ResolutionInPositiveCharacteristicPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
