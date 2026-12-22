<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41974#issuecomment-7938507466 -->
Red team round 1 pass a (claude) of e2ba12d

Verdict: accepted

**Source independence:** 10 passages compared with 1 source (six docstrings and four definitions of OAI26lib beside the README and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, 33 of 33 locators; contents compared with OAI26lib's module tree: independent (Layers 2, 3 and 5 each draw on several folders; Layer 4 covers the folder G/Cox in an order its needs lines force: 4.3 needs 4.1–4.2, 4.5 needs 4.3, 4.6 needs 4.3 and 4.5, 4.7 needs 4.2–4.6).

**Research link:** The headline 7.4 is the step that OpenAI (2026), OAI26lib G/AffineResolution.lean, composes from the anchored presentation, the ample presentation and the resolving centre inside its graded affine resolution; the README's Summary places it under log resolution in positive characteristic and the named arithmetic goals. Rests on the source read and the README.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance: every headline and central notion is a declaration of github.com/openai/math, read at commit 25d68c0 (unrefereed). Field: algebraic geometry and commutative algebra. Lowest rung: Mathlib valuations, hyperreals and Hahn embedding, Tau Ceti p-bases and centres of valuations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Seven small corrections and three format notes, none blocking. Every target of the README, every declaration of `Suggested.lean` and both supplier units were read in full and recomputed by hand (table below); no statement, Check or route step was found false. I ran no Lean: the elaborated types are those the worker recorded for the 62 declarations, compared here with the README statements.

Findings: none.

## C01 — The pinned Tau Ceti already has p-bases of fields, and neither the README nor the unit for DerivedDeRhamCohomology names it

Section 2.1 defines a p-basis of K through the bijectivity of `pSum` and cites DerivedDeRhamCohomology §0.23 for the notion; `### From Tau Ceti` lists only the centre of a valuation and the regular/smooth comparison; the unit §0.27 says "for a field and a finite family this is the p-basis of §0.23". At the pin the notion is a library definition: `TauCeti.IsPBasis` and `TauCeti.pMonomial` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`, `TauCeti/FieldTheory/Frobenius/PIndependent.lean`), with `TauCeti.isPBasis_iff_fintype` for a finite family and `TauCeti.IsPBasis.derivationEquiv` (`TauCeti/RingTheory/Kaehler/PBasis.lean`) for derivations prescribed on a p-basis. An implementer who reads the contracts would rebuild what exists. None of these is a ring-level notion, so §0.27 and its three clauses are not duplicated; only the field notion is. Add one bullet to `### From Tau Ceti` naming `TauCeti.IsPBasis`, `TauCeti.pMonomial` and `TauCeti.isPBasis_iff_fintype`, saying that "`pSum p x` is bijective" is `TauCeti.IsPBasis p x` for a finite tuple (Frobenius being injective on a field), and one clause to the first paragraph of the unit §0.27 to the same effect.

## C02 — The induction principle of 2.2(a) counts six operations where the definition lists five

Section 2.2 gives three kinds of generators ((0, 0), the parameters, the entries) and five closure operations: sums, maxima, multiplication by nonnegative rationals, negation of coincident pairs, weakening. The inductive type of `Suggested.lean` has the same eight constructors (`zero`, `param`, `entry`, `add`, `max`, `smul`, `neg`, `weaken`), as has the source (OAI26lib, S/CommonMax.lean, `TropicalBounds`). Clause (a), "closed under the six operations", and the route's "every operation" leave a reader looking for a sixth. Write "the five operations".

## C03 — Step 3 of the route of 4.5(b) opens with a sentence that assumes what the next sentence produces

"Let a′ have height ≤ 0. Shift a′ by a multiple of e_∗ until its height is ≤ 0" cannot be followed as written. The argument that works, and that I checked, is: for a′ in the finite set E′, replace a′ by a″ = a′ + k·e_∗ with one k ≥ 0 for all of E′ so that every height is ≤ 0 (e_∗ has height −q), and replace θ′ by θ′ − N·k·e_∗ at the end, which keeps all entries negative; then, with H the product of the positive heights of old indices and b an old index active for F′ of positive height η, −H·a″ − (−h·H/η)·char′_b has height 0 (h the height of a″), its projection ranges over a finite set, and q times it is L of its projection. Replace the first sentence by "Let a′ ∈ E′." and say that the shift is undone on θ′.

## C04 — The ownership paragraph names Parts VI and VII, which are neither on main, nor open pull requests, nor packages on the board

Under `## Scope and ownership`, "Parts III, IV, VI and VII. ResolutionInPositiveCharacteristicPartIII and its successors own the simultaneous refinement". Parts II, III and IV are packages on the board (at the stage of their targets); no package, pull request or roadmap on main carries Part VI or Part VII. Say that the simultaneous refinement is outside this roadmap and planned (ResolutionInPositiveCharacteristicPartIII and PartIV, with further parts not yet on the board), without giving ownership to the two that do not exist.

## C05 — The route of §0.27(c) uses the dimension formula of a local algebra essentially of finite type without naming what provides it, and states it without the hypothesis "domain" under which it is usually quoted

In `additions/p-bases-of-local-rings.md`, clause (c) rests on "trdeg_k R = dim R + trdeg_k κ"; the `*Needs:*` line cites §0.23 and Mathlib names only. The pinned Tau Ceti has the formula for a finitely generated algebra localised at a prime: `Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField` and `topologicalKrullDimAt_eq_ringKrullDim_localization_add_toNat_trdeg_residueField` (`TauCeti/RingTheory/KrullDimension/FiniteType.lean`). The statement is true as the unit has it, with Mathlib's `Algebra.trdeg` and R not assumed a domain: an algebraically independent family stays independent modulo some minimal prime (the product of the relations modulo each minimal prime is nilpotent on the family), so trdeg_k R is the largest trdeg_k(R/𝔮) over the minimal primes 𝔮, which is dim R + trdeg_k κ. Add the two Tau Ceti names to the `*Needs:*` line of the unit and one sentence for the reduction to a minimal prime.

## C06 — The Checks of 2.1 and 2.3 on the line and the cusp need k perfect, and the README gives two standing conventions on perfectness

The second paragraph of the Summary says "Throughout, k is a perfect field of prime characteristic p"; the Conventions say "k is perfect wherever a statement says so", and Layers 1 and 2 are announced as free of that hypothesis ("p-bases occur only in 2.1"). Under the second reading the Checks of 2.1 ("for A = k[t], (t) with d = 1 is a Cartier frame"; "t² is a p-basis of k(t)") fail for k = 𝔽_p(s), where [k(t) : k(t)^p] = p². They are true for perfect k, which the Summary's sentence supplies. Add "k perfect" to the Checks of 2.1 (the Check of 2.3 inherits it from "the line of 1.2", which says so), or drop one of the two conventions.

## C07 — Four `*Needs:*` lines cite a supplier's whole layer where one section is used

The `*Needs:*` lines of 3.2, 6.2 and 7.3 read "PurityForFlatCohomology Layer 5 (its section on …)", "LocalUniformization Layer 2 (its section on …)", "SchemeAndStackFoundations Layer 4 (…)", "DerivedDeRhamCohomology Layer 0 (…)", while the routes, the Dependencies paragraphs and the contracts cite the sections exactly (PurityForFlatCohomology §5.11, LocalUniformization §2.6, SchemeAndStackFoundations §4.26, DerivedDeRhamCohomology §0.27). The roadmap-level edges are the same, so no supplier edge is lost; the section-level record is coarser than the text. When the package is ported and the four sections exist where they are cited, write the exact ids on these four lines.

## N01 — In the route of 3.3, step 2, "since k is perfect" is not the reason

(Σ c_m·m)^p = Σ c_m^p·m^p holds in characteristic p for any k; perfectness of k is used in 3.1(b) and 3.2, not here. Write "since K has characteristic p".

## N02 — In the API of 3.1, the bullet "Levels are monotone" states multiplicativity

"V^N·V^M = V^(N+M)" is the product rule; monotonicity (V^N ⊆ V^M for N ≤ M, from 1 ∈ V) is what the route uses. Label the bullet for what it states, or state both.

## N03 — A Check that would pin the remainder of an axis

In 4.3 the remainder of an index of J is reduced modulo q and that of an axis is r_t, not reduced; the plausible wrong variant reduces both. The Check "the last clause reads only old indices" has r = 1, q = 1, where r_t mod q = 0 would make no old index of positive remainder exist and clause four of the definition unsatisfiable: one sentence there would say so.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a)–(c), `Weight` | trivial weight; degree weight on k(t), f = 1 + t, g = 1 + t, f = t | lead(1 + t) = t, f_1 = t, f_0 = 1; W(f − lead f) = 0 < 1; (t·g)_2 = t² = t·g_1; h = lead f has h_d ≠ 0 only at d = W(f), so W(h) = W(f) | hold | none |
| 1.1, Lean `sum_comp` against the source's `exists_sum_coeff` | f = Σ_{d ∈ s} f_d | f_e = Σ_{d ∈ s} (f_d)_e = f_e for e ∈ s, 0 otherwise | the extra clause follows from idempotence | none |
| 1.2 Checks | marks {1}; line with M = {t}; M = {t, 1 − t} | blow-up points of A over A and of (t) over k[t] are the local localisations (LocalUniformization §2.6(b), (f)); cut ideal at the origin (t); t + (1 − t) = 1 | hold | none |
| 1.3(a)–(c), `exists_dominating_valuation` | K = k(t), R = k[t]_(t); K = k(s, t), lexicographic rank 2; K algebraic over k; f = 0 | x(t) = −ε; x(s/t^m) = −ε + m·ε² < 0; trivial valuation and R a field; x(0) = ⊥ ≠ 0 so the unit clause is not asked of 0 | hold; classes ≤ rational rank ≤ n by LocalFieldsRamificationPartII §5.3 | none |
| 1.4(a)–(d), `tilt` | degree weight, x(t) = −δ; f = 1/t; W(f) = W(g) > W(f + g) | tilt = (1 − δ)·deg; tilt(1/t) = −1 + δ > −1; (f + g)_d = f_d + g_d with f_d ∈ {lead f, 0} | hold | none |
| 2.1(a)–(d), `CartierFrame` | k[t], d = 1; k[t², t³], p = 3, d = t²; p = 2 in (d); g = −ord_(t−1) | C_e(t^m) = t^⌊m/p⌋ for e ≡ m; C_0(t³) = t ∉ A; exponents (m − 2e)/3 = 0, 1, 0, 1, 2, 1 for m = 2, …, 7; d·C_e(d^(p−2)·d²f) = d²·C_e(f), d⁰ = 1 at p = 2; g(1 − t) = −1 < 0 | hold for k perfect (C06) | none |
| 2.2(a), (b), `TropicalBound` | pair (depth, depth); coincident pair from weakening | −m·depth from `neg` then `smul`; h ≤ f ≤ f′ ≤ h forces equality on Y | hold; eight constructors (C02) | none |
| 2.3(a)–(c), `ValuationFamily`, `HasFiniteCover` | line, g(x) = −depth(x)·ord_t; depth 0; valuation centred at t = 1 | x(t^m·u) = −m·δ + x(u) ≤ −m·δ; trivial valuation orthogonal for (t); x(t − 1) < 0 = W(t − 1) | hold | none |
| 2.4(a), (b), `hasIdealValues_of_hasCommonMaxFormulas` | parameter depth; sums, maxima, u/v with u = 0, negation | (depth, depth) is not boundable (a = 0 would need depth ≤ b(x) ≤ 0), and is scaled with N = 1, d = −2·depth; d′ = N·f + 2d gives −N·f + d′ = 2d; at the zero valuation a = N·W(f) + a′ | the route proves the statement | none |
| 3.1(b), (c) | q = 1; p = 2; cusp with s = {t} | ⌊(B + p^(l+1))/p⌋ + C ≤ B + p^l iff 2C ≤ B, and B = 2C + D + E; d²·t = t⁵, d³·t = t⁷ ∈ A | hold | none |
| 3.2 and its form with Γ fixed | U = span{1, t}; h_c = −ord_(t−c), k infinite; ι empty | φ_i(⊥) = ⊥ from h(0) = ⊥; pieces are a chain closed under the rule of §5.11(c); only multiples of t − c have h_c ≤ −1 | hold | none |
| 3.3, `CartierFrame.exists_monomial_expansion` | p = 2, 3 with N = 0, 1, 2; r = 0 | q = 2, 2, 4 and 3, 3, 3; exponents p·e′ + e < p^l; Y = d³·t ⊆ A nonzero | holds; Lean binders `[Fact p.Prime] [CharP k p] [PerfectField k] [IsFractionRing A K]` as the README | none |
| 4.1–4.2, `Refines`, `IsAdmissible`, `RefinesComparisons` | one-axis anchored frame; halved radii; ρ = (1, 0), ρ′ = (0, 1) | weights 0, −δ; −2 against −1; active sets {j, 2} and {j, 1} | hold | none |
| 4.3(a), (b) | r = (1, 1), q = 2; J = ∅, r = 1, q = 1; ρ(x) = 0 | s = 1, radii (0, 0, 2), characters (−1, −1, −1), (1, −1, 0); s = 0; q·δ′_∗ = ⟨δ, r⟩ − Σ d_i·rem_i ≥ −rem_j > −q | hold; (b) uses only the six clauses | none |
| 4.4 | δ = (−1, 2), ρ = (1, 1) | r = (2, 1), s = 1/2, radii (0, 1/2, 1/2), ∗-entry ⟨δ, r⟩ = 0, count 1 → 0 | holds | none |
| 4.5(a)–(d), `IsAmpleMonomial`, `IsAmpleDegree` | index-2 frame; anchored frame; T = ∅ | θ − 2a = (−2 − 2a₁, −2M − 2a₂) in the monoid {u + v even, \|u\| ≤ −v}; π + e_i − (char_i)_τ·λ_τ = e_m + e_(j₀), e_m, 2e_m + e_τ | hold; step 3 of (b) reworded (C03) | none |
| 4.6 | index-2 frame, r = (1, 1), q = 2; dual lattice | characters (−1, −1, −1), (1, −1, 0), e₁, e₂ generate ℤ³; (2, −1) ↦ (1, 2), (0, 1) ↦ (1, 0), box point (1, 1), ½·2 = 1 | holds; agrees with ConeComplexesAndSubdivisions §§3.1–3.2, Checks | none |
| 4.7, `Frame.exists_ample_refinement` | D = ∅; T = ∅; X = ∅ | F₀ itself; pivot 0; vacuous points | holds; `IsOrderedAddMonoid` with `Module ℚ` gives the ordered module | none |
| 5.1–5.2 | line, J = {j₀, j₁, m}; Y = {j₁} | weights 0, 0, −depth; a_m ≥ p forces a_(j₁) < 0 at an inactive index | hold | none |
| 5.3 | line; lead d equal to a lead x_i | r_x(lead d) = tilt_x(d) − W(d) = x(lead d); exponents q, −3q divisible by p; ⟨a, w⟩ = r_x(m) ≤ r_x(z_j) | holds | none |
| 5.4, `exists_presentation_admitsAnchoredFrame` | line, Z = {1, t}; b_f = b′_f | weight of f ∈ Z is (b_f − b′_f)/N_f = r_x(f); list members: −N·(−b(x)/N) = b(x) | holds | none |
| 5.5, `exists_ample_of_admitsAnchoredFrame` | line; comparison e_j − a | −a_i ≤ 0 at inactive i; ⟨e_j − a, w₀⟩ ≥ 0 | holds with no hypothesis on p | none |
| 6.1 | line, t and t² | −depth and −2·depth; strict at inactive j₁ | holds | none |
| 6.2 | line at the origin; a general local R ⊇ A, C not principal | u = (t, 1, t); R·C = R iff some generator has value 0 iff depth 0 | holds without the principal detour | none |
| 7.1–7.2 | line at the origin; p = 2, 3 | P = {m, τ}, B = {m}, Q = {τ}, u′_τ = t; minimality of B: a″ = a′ + m·a removes b | hold | none |
| 7.3, `Presentation.resolves_centre` | line; k = 𝔽_p(s); β_t = 0 for some t | ideal (t); R^p[t] ⊆ 𝔽_p(s^p)(t); factors with exponent 0 are dropped | holds | none |
| 7.4, `hasResolvingCenter_of_hasFiniteCover` | line; marks {1}; A = K = k | S = {t}; depth 0 everywhere; P = Q = ∅ | holds; `[Algebra.EssFiniteType k K]` is implied and kept as filed | none |
| §5.11 (a)–(c) of PurityForFlatCohomology (unit) | Frobenius on 𝔽̄_p², C(x, y) = (x^p, y^p); σ = id; ι = ∅; E = 0 | saturated: 0, E and p + 1 lines, p + 3 in all (5, 6); every subspace; only E; D_i(Σ a_l·f_l(v)) = 0 with a_l = c_l − σ⁻¹(c_l) | hold | none |
| §0.27 (a)–(c) of DerivedDeRhamCohomology (unit) | k[t]_(t); cusp; 𝔽_p(s^(1/p)) over 𝔽_p(s); k[η]/(η²); R not a domain | (b + i)^p = b^p for i² = 0; dimension 2 > 1; η^p = 0; trdeg through minimal primes (C05) | hold | none |

## The supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ResolutionInPositiveCharacteristic §§3.1, 3.2, 3.3 | yes, at the head of the open pull request that adds it | yes | the eight restated definitions of `Suggested.lean` agree with that roadmap's, in another namespace |
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | yes | yes: units for R, principal spans, clause (a) | |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | yes | yes: "smooth off", "resolves" | |
| 1.3 | LocalFieldsRamificationPartII §5.3 | yes, on main | yes: rr + trdeg of residue fields ≤ trdeg, any valuation | used over a trivially valued k |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes: p-bases of fields | see C01 |
| 3.2 | PurityForFlatCohomology Layer 5 (§5.11, the unit of this package) | Layer 5 ends at §5.10 on main; §5.11 free | yes: clause (c) | see C07 |
| 4.6 | ConeComplexesAndSubdivisions §§3.1–3.2 | yes, on main | yes: multiplicity, box points, index a_j·mult; the cone ⟨(1, 0), (1, 2)⟩ and box point (1, 1) are its Checks | comparison only |
| 6.2 | ResolutionInPositiveCharacteristic §§3.1, 3.3 | yes | yes | |
| 6.2 | LocalUniformization Layer 2 (§2.6) | yes, in LocalUniformization at the head of the same open pull request | yes: minimality in the definition | see C07 |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | |
| 7.3 | LocalUniformization Layer 2 (§2.6) | yes | yes: clause (d), for A finitely generated and the module finitely generated | |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | yes, at the same head | yes: monomial ideals, part of a regular system of parameters | |
| 7.3 | DerivedDeRhamCohomology Layer 0 (§0.27, the unit of this package) | Layer 0 ends at §0.26 on main; §0.27 free and unmentioned | yes: clauses (a), (b), (c) | see C05, C07 |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | yes | yes | |

Direction of supply:

```text
depcheck: 75 roadmaps, 269 edges, 0 problem(s)
```

Needs of the sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
sections: 0 finding(s) against bda3c4da1bbf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: all 62 of `Suggested.lean` (8 theorems, the rest definitions and structure fields) and the 9 of the two units. Each elaborated type the worker recorded was compared with its README statement; no binder is missing and no generality differs. The eight theorems are the roadmap's headline theorems (1.3(c), 2.4(b), 3.3, 4.7, 5.4, 5.5, 7.3, 7.4); none follows in one tactic from the pins, none restates a definition, and every definition in the file is used by a headline. No `set_option`, no `lemma`, no sorry'd data, no import outside Mathlib.
- Targets read: all 29 sections of the README and the two units, every line.
- Checks tested: 50 in the README and 8 in the units, each recomputed; none false, none vacuous.
- Locators verified: all 91 file-and-declaration locators into OAI26lib resolve to a declaration of that name in the named file at commit 25d68c0 (36 files). The definitions of `Weight`, `Frame`, `Refines`, `Subdivision` and `TropicalBounds` were read against 1.1, 4.1, 4.2, 4.3 and 2.2 and agree.
- Library names: 22 Mathlib and Tau Ceti declarations the README names were searched at the pins and exist (among them `hahnEmbedding_isOrderedAddMonoid`, `LocalSubring.exists_le_valuationSubring`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Algebra.FiniteType.isNoetherianRing`, `AddCommGroup.equiv_directSum_zmod_of_finite'`).
- Sibling citations checked: 14 (table above). The two units take ids their layers have free on main (§5.11 after §5.10, §0.27 after §0.26), in the form of the last unit there, with a needs line and no record line; no other package on the board and no open pull request adds to either supplier.
- Ownership: the vocabulary of Layers 1 and 2 agrees, statement by statement and status by status, with what the filed text of ResolutionInPositiveCharacteristicPartII (a package on the board with no README yet) gives in its §§1(a), 2, 3 and 8; no roadmap on main or open states marked algebras, valuation families, frames of characters or the ample refinement.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative or machine path in the README, the Lean file or the units.
- Filed text: 7 sections compared (with the scope, conventions and needs paragraphs); departures: none. The rows `corrected: F03` (§3(a), the last clause of a subdivision read on old indices) and `corrected: F05` (§4(b)–(c), admissibility taken for F₀) of the package's report were checked against the mathematics and stand: the Check of 4.3 with J = ∅ shows the filed wording of §3(a) would leave a frame without subdivision. The filed forms of §2(a′) and §2(a) with Γ fixed stand as targets beside the uniform ones. In 6.2 and Layer 7 the filed hypothesis "K essentially of finite type" is not written and is a consequence of the marked algebra (1.2(b)), so the statements are the filed ones; 7.4 keeps it. The filed citations of Part II and of its addition to DerivedDeRhamCohomology follow the accepted design to Layers 1–2 and to §0.27; the filed addition "to PurityForFlatCohomology §5.6" is the new section §5.11.

Source independence: 10 passages compared with 1 source (six docstrings and four definitions of OAI26lib beside the README and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, 33 of 33 locators; contents compared with OAI26lib's module tree: independent (Layers 2, 3 and 5 each draw on several folders; Layer 4 covers the folder G/Cox in an order its needs lines force: 4.3 needs 4.1–4.2, 4.5 needs 4.3, 4.6 needs 4.3 and 4.5, 4.7 needs 4.2–4.6).

Research link: The headline 7.4 is the step that OpenAI (2026), OAI26lib G/AffineResolution.lean, composes from the anchored presentation, the ample presentation and the resolving centre inside its graded affine resolution; the README's Summary places it under log resolution in positive characteristic and the named arithmetic goals. Rests on the source read and the README.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance: every headline and central notion is a declaration of github.com/openai/math, read at commit 25d68c0 (unrefereed). Field: algebraic geometry and commutative algebra. Lowest rung: Mathlib valuations, hyperreals and Hahn embedding, Tau Ceti p-bases and centres of valuations.

## Not verifiable

- The statuses T1 and T2 say how far the source's Lean goes. The source was read as text; nothing in it was built here or by the package, so "complete along OAI26lib" is checked only by the routes recomputed above.
- I ran no Lean. That the file elaborates, and the elaborated types, are the worker's record; the declarations of the two units were read, not elaborated.
- The search of the libraries by statement was cut short after 48 of the 61 declarations and the docstring search failed; ownership at the pins rests on my own search by object (p-bases, semilinear maps, centres of valuations, dimension formula, hyperreal infinitesimals).
- Whether a text on perfectoid rings and Dieudonné modules would state the semilinear systems of §5.11 was not judged: the filed text places the addition there, and the unit is stated for any field with an automorphism of finite fixed field.

## Source issues

- none

## For the human reviewers

- **Licence.** `Weight`, `Frame`, `Frame.Refines`, `Frame.RefinesComparisons`, `Frame.IsAmpleMonomial` and `TropicalBound` of `Suggested.lean` agree in shape, field or constructor names and statements with openai/math, `lean/OAI/AlgebraicGeometry/Resolution/Graded/Weight/Basic.lean`, `Graded/Cox/Frame.lean` and `Simultaneous/CommonMax.lean` (Apache-2.0, copyright line unfilled).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e2ba12d4e7bbf4ced9981a0abe15764eaef96fb3", "job": "RT-ResolutionInPositiveCharacteristicPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
