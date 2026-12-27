<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47575#issuecomment-8114264975 -->
Review (claude) of bece377

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources, none shared (longest common run four words, OAI26TSF line 22605–22606); largest share OAI26lib, 17 of 31 locators; contents compared with OAI26lib (modules, no table of contents) and with OAI26TSF: independent

**Research link:** 1.9(d), 1.11(d), 2.15(e) and 2.16(d) are the formal counterparts, in OpenAI's 2026 library, of steps of the proof of Theorem 16.13 of OpenAI (2026), Finiteness of Tate–Shafarevich groups, §16.4; 1.4(a′) is the commutative case of a criterion of Vaserstein (1990). Rests on the README's comparison section and the sources opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests for the four binding headlines and suffix saturation, carried by openai/math (files opened at commit 25d68c0). Field: number theory and algebra. The semilocal theorem: Vaserstein, Compositio Mathematica 74 (1990), read on Numdam. No author of a source matches the git author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. All fifteen sampled targets agree with the declarations of the formal library at their locators, each of the 180 supplier citations on the Needs lines resolves to a section that states what is used, the Lean file elaborates with `sorry` as its only warning, and every finite count in the Checks was recomputed and reproduced. There are two small corrections and two format notes, none blocking.

## C01 — The route of 1.11 cites the definition of the load where the supplier states its additivity elsewhere

A reader who follows the pointer finds a definition and no law. In the route of 1.11, the step for Seat (line 369) reads "load is additive (RestrictionSpacesOfStationsPartII §1.2(a))". At the head of that roadmap's open pull request, §1.2(a) only defines load(e) = e/n; the sentence "load(0) = 0 and load is additive" is in §1.6(b), which is also where the filed text points (board issue 42332, §11, route: "RSS-II §6(b)"). Nothing is wrong mathematically, since additivity is immediate from the definition, and the Needs line of 1.11 lists both §1.2 and §1.6, so no edge changes.

Write "(RestrictionSpacesOfStationsPartII §1.6(b))" there.

## C02 — The second Lean theorem is a corollary of the first, by the README's own account

`Suggested.lean` states the semilocal theorem and then the finite case with 2 a unit (lines 60–67). Statement 1.4(a′) of the README (line 169) says that (a) follows from (a′), and the Summary names only the semilocal form among the statements that are mathematics in their own right; no route of this roadmap uses 1.4(a). So as an acceptance test the second declaration asks an implementer for a few lines after the first (a finite ring is Artinian, and a residue field in which 2 is a unit has more than two elements). It does not close by one tactic: `simp`, `aesop`, `rfl`, `infer_instance` and `exact?` all fail on it against the whole of Mathlib at the pin.

It is the form the filed text has and the formal library proves, so keeping it is defensible. If the file is to hold headline statements only, it would be the one to drop from `Suggested.lean`; the README then keeps statement 1.4(a) and writes its name in prose. Either choice is sound; the docstring already says which follows from which.

## N01 — Seven suppliers are cited on the Needs lines and in the Dependencies paragraphs by name and number with no section sign

The house style writes `Name §2.6`. The Conventions say why the sign is left out (line 35), and nothing is lost: I ran the content repository's reader of dependency statements on the README with every name of the merge order known, and it read 360 citations in the Needs lines and Dependencies paragraphs and dropped none, each number having its roadmap's full name directly before it. The signs can come back when these seven roadmaps are in the content repository.

## N02 — In 1.4(a′) (line 169) the two conditions attributed to Vaserstein stand in quotation marks but are paraphrases

The article has "factor rings of two elements" and "the sum of two units". Drop the quotation marks, or quote exactly.

## Verified sound

### Principles

No route-specific shortcut (the general statements 1.4(a′), 1.6(a)–(b), 1.8(a), (c), 2.12, 2.13(a), 2.14(a), 2.15(c), 2.16(a), 2.17(a) are stated for every length category and every bar length, and the clauses that name fly₂ for every air with its page); no roadmap is planned again; supply runs one way (dependency check below); no copied passage; no algorithm (the interpolation tree of 1.8(a) is a mathematical construction and its recursion is the proof); `Suggested.lean` has no `set_option`, no `def`, no sorry'd data and no `example`. `additions.json` is `{"additions": []}` and the accepted plan declares no gap; the README has no "must provide" line and no `gap:` token.

### Sources: the seeded sample

Read at the locator, in the cached texts of the formal library at commit 25d68c0 (one file per module, 21 files): every declaration name of every Locator line of 1.1–2.17 exists in the file named (147 names, none missing), and none of the 21 files contains `sorry`, `admit` or an axiom. For the fifteen sampled targets I set the README statement beside the declaration's signature:

- 1.2: Shadow.lean, `MM_push` and `shadow_push` (OAI26lib line 31–49 of that file): ColdPage, SectionPage, live s, Pass(x, x′, 1), Pass(y, y′, P), CheapB A; TrayPage and p in the menu for the second. Same.
- 1.3: Wind.lean (lines 21–82): `flies_cleared` for every s and OkLocal A; `air_vertical` for OK A; `wind₂_deep` under bar² ≤ fare(p, e); `exists_stop` with a G-moderate k. Same.
- 1.4: Units.lean (lines 22–94) and SplitKit.lean (lines 22–26): `two_units` for a finite commutative ring with 2 a unit; `trunc_lift` with 0 < N and the bound log n_K + cost + log N; `trunc_entry` with exponents n, d. Same. Vas90, Introduction, printed p. 158 (Vas90 lines 74–79): for a semilocal ring, "no factor ring of two elements" and "every element a sum of two units" are in one list of equivalent conditions. Supports (a′) as written.
- 1.5: SplitKit.lean (lines 39–103): `fieldCost`, `peelCost`, `Peels`, `peel_chain`, `cheap_peel` (rooted, p in the menu, load moderate at d, OkB, htB ≤ peelCost). Same.
- 1.6: Global.lean (lines 27–124): `leak_pad`, `winddown` (n G-moderate, g(V) ≤ V, p(0) = id, p(i+1) = p(i)∘g, p(n) = 0, digits, legality), `Sync.branch₂` (OkB and FliesB), `Sync.ver₂` (OK). Same.
- 1.7: Count.lean (lines 24–90): the two flight facts for every s, p, m; additivity; stability and injectivity under G-moderation. Same.
- 1.8: Arbor.lean (lines 24–124) and TreeZero.lean (lines 22–108): `grow` for an additive commutative group, W finite and nonempty, |W| ≤ 2^l, with exactly the alternative of (a); `size_leaf` for r > 0; `tree_zero` with 0 < w, w + 1 < res|J| and the step; `room`, `modest`, `small`, `Arbor.zero`. Same.
- 1.9: Worlds.lean (lines 42–77) and Approx.lean (lines 18–54): `cleared_line`, `cleared_branch`, `cleared_worlds`, `approximate_digit` (|v(x)| ≤ 1, e ∈ ℕ), `Params.approximate`, `Sync.cleared` (OkLocal g only). Same.
- 1.10: Fly.lean (lines 29–179): HotPage with live s, p in the menu and valid modes; FlightPage for the laws at 0, the negatives and powY; `dim_powY` under load moderate at d with the formula of (d). Same.
- 2.12: BarSaturation.lean (lines 24–101): `suffix_index`, `ker_suffix`, `preimage_suffix`, `tiling` (no c < B), `saturation` and `saturated_preimage` (c < B). Same.
- 2.13: Spread.lean (lines 22–104): `spread_anti`, `spread_roll` (u ≤ v, d ≤ B), `empty_sync` for plain plates without Rooted, `split_spread` (live s, p in the menu, valid m), `Sync.exact_if_spread` (no hypothesis on s, p, m). Same.
- 2.14: Joint.lean (lines 25–114): `free_projected`, `sub_saturation`, `half_joint`, `Sync.arc_free` (Slim x, SliceOK), `Sync.joint` at x = (s.t + t.t)·log p. Same.
- 2.15: Layer.lean (lines 24–103), Slope.lean (lines 18–50), Glaze.lean (lines 23–94): the five clauses with the same quantities, in particular `layer_gap`, `slope_interval`, `low_slope`, `angle_bound`, `Sync.dim_glaze`. Same.
- 2.16: Ratio.lean (lines 26–117): `tilt` with the three half-bar conditions; `pow_half` (Seat e); `change_half` (Sub(m, n)); `Span.ratio_bound` (ratio mode); `Sync.pow_cost`. Same.
- 2.17: CropGap.lean (lines 23–65): `crop_gap` (S = Im_d(X), X and U free, L ≤ U), `Span.wind_gap`. Same.

Also read, outside the sample: Toll.lean and Sky.lean for 1.1 and 1.11 (same), and in OAI26TSF the printed pages of Theorem 16.13 (p. 443), §16.4 (p. 451), §§16.4.2–16.4.5 (pp. 451–455), Theorem 17.15 (p. 467) and §18 (p. 476), and in OAI26BSD Theorem 3.80 (p. 102) and §3.7.5 (p. 103): each number and page of the comparison section is where the README says. The author flagged no locator as unverified.

### Adversarial pass

D(A, B) = dim A − dim(A ⊓ B). "Model" is the integer-time model of 2.12 (finite abelian 2-groups, length as dim). All counts are my own computations.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4(a), README and Lean | ℤ/N for 1 ≤ N < 80; ℤ/4; zero ring; the route in ℤ/45 | every element is a sum of two units for exactly the 40 odd N; in ℤ/4 the sums of two units are {0, 2}; in the zero ring 0 = 0 + 0 with 0 a unit; the route's u and a − u are units for 45 of 45 residues | holds; IsUnit 2 needed | none |
| 1.4(a′), README and Lean | 𝔽₂; 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X]; zero ring; a local ring with infinite residue field | 𝔽₂: 1 + 1 = 0 ≠ 1, excluded by card = 2; 𝔽₄: 0 = 1 + 1, 1 = ω + ω², ω = 1 + ω²; product ring: 135 of 135 elements; 𝔽₃[X]: units ±1, X not a sum, infinitely many maximal ideals; zero ring: no maximal ideal, 0 = 0 + 0; infinite residue field: `Nat.card` is 0 ≠ 2 and the route's choice exists | holds; both hypotheses needed; the junk value of `Nat.card` is harmless | none |
| 1.4(b)–(c) | K = ℚ, kit (1) of cost 0, N = 10, class of 37; N = 1 | b = 7, log 7 ≈ 1.946 ≤ log 10 ≈ 2.303; at N = 1 the bound is log n_K + C₀ ≥ 0 and b = 0 works; in (c), x − a ∈ p^(i+j)·O_K factors as p^i·(p^j·b) | holds | none |
| 1.5 | A = 0; the split of peelCost | Peels(p, e, 0, 0) with C = F = 0 and 0 ≤ peelCost; (n + e)·log p/n = log p + load(e)·log p with load(e) = e/n | consistent with RestrictionSpacesOfStationsPartII §1.2(a) | none |
| 1.6(a) | V ≤ W ⊔ U | D(V, U) = dim(V ⊔ U) − dim U ≤ dim(W ⊔ U) − dim U = D(W, U) | holds | none |
| 1.6(b) | K² with g(e₁) = e₂, g(e₂) = 0, V = K·e₁, k = 2 | all hypotheses but g(V) ≤ V hold and f(0)(U) = K·e₂ ⊄ V; with g(V) ≤ V, f(0) = Σ_(i<k) g^i∘t_i maps U into V | hypothesis needed; Check true | none |
| 1.3(c)–(d) | e = 0; e = k·n with bar³ ≤ k ≤ bar³ + 1 | at e = 0 the hypothesis bar² ≤ 0 fails and wind₂ = id; fare(p, k·n) = k·log p ≥ bar³/2 ≥ bar² for bar ≥ 2; the stop is 2k, G-moderate | holds | none |
| 1.7 | i = 0, 1; i = p^(k·n) | count₂(0) = 0, count₂(1) = id; count₂(p^(k·n)) = wind₂(k·n) = 0 with log of the argument ≥ n/2, above every standard power of v(G) | moderation needed; no contradiction with (b) | none |
| 1.8(a) | W of two points, λ = 1, κ = 2; κ = 0; λ = 0; Card(2, 3) | root: b = (x₁, x₁), m = (x₂ − x₁, x₂ − x₁), children x₁ and x₂; κ = 0: only the root, with an empty family of children; λ = 0: |W| = 1 and g constant; 1 + 3 + 9 = 13 ≤ 27; the child (d + 1, t + κc) has ⌊(t + κc)/κ⌋ = c and residue t | holds, degenerate cases included | none |
| 1.8(c) | I = {i₀, i₁}, ω = (1, 2), J = [1], f = (1, 0) | step at i₀: 0·1 ≤ 0; ω(i₀) + 1 = 2 > 1 = res|J|; f(i₀) = 1 > 0. In general (ω + 1)(N − 1) ≤ Nω forces N ≤ ω + 1 | lower bound on |J| needed | none |
| 1.9(c) | K = ℚ, p = 3, x = 1/2, e = 1 | 1/2 = 2 + 3·(−1/2), |−1/2|₃ = 1; real rounding gives 1/2 = 1 + 3·(−1/6), |−1/6|₃ = 3 | holds; Check true | none |
| 1.9(d), headline | g = 0; g integral | cleared(0) = 0 keeps K₂(U); for OKs g the tree of 1.8 with Fork children against weight res|Fork| − 1 gives leakage 0; a general OkLocal g differs from an OKs family by a multiple of p^(k·n), killed by wind₂(k·n) = 0 | route closes from 1.3, 1.6–1.8 and the cited pencil inequality | none |
| 1.10(d) | e = 0; the sign | at e = 0: dim Y = unit·B·res μ_s, the hot page's value; with + the range would exceed its target; the formula is HotPage (23) with (22): B·unit·res μ_s − unit·res(fare·ν_s) | holds; sign pinned | none |
| 1.11(d), headline | e = 0 in (c); m′ = m | (c) at e = 0 reads id(K_m) = K_m; liftBill(s, p, m, m) ≥ sepBill = 2·ord(s)·⌈diff(p)/log p⌉ (supplier §3.10) | holds | none |
| 2.12(a) | 40 homomorphisms between ℤ/4 ⊕ ℤ/2, ℤ/4, (ℤ/2)², ℤ/8, at t = 0, …, 3; c < 0 and c > β | 160 of 160 cases; for c < 0 the hypothesis says f onto and the conclusion ker f = ⊥; for c > β both are trivial | holds for every c | none |
| 2.12(b), headline | (ℤ/4)², all 256 endomorphisms, c = 0, 1, 2, U, V ≅ (ℤ/4)^m | kernel 526 of 526; preimage 5156 of 5156; tiling 22196 of 22196; saturation with f⁻¹(V) = ker f ⊔ U at c < 2: 2340 of 2340; at c = 2 = β: 252 of 2816 fail | holds; c < β needed | none |
| 2.13(a) | subspaces of 𝔽₂³ (16); (ℤ/4)² rolled, δ = 0, 1, 2; X = K, U = R = ⊥, V = Q = X | 8641 of 8641 with V ⊓ Q ≤ R; 3214 of the other 8255 fail; rolled form 621 of 621; the line: 1 > 0 | holds; hypothesis needed | none |
| 2.13(d) | U = ⊥; U the largest cut | 0 = mass(⊥)·k; at the largest cut K_m = ⊤ and the conclusion is the hypothesis D(⊤, E) = unit·k; the two spans (⊥, U), (U, V) give both inequalities | holds | none |
| 2.14(a) | 26 idempotents of (ℤ/4)²; U = ⟨(1, 2)⟩ with P the second projection | 112 of 112 with P(U) ≤ U and even length; the control has P(U) = ⟨(0, 2)⟩ of length 1 with 2·P(U) = 0 | P(U) ≤ U needed | none |
| 2.15(c) | f(x) = (γ − C)·x, C > 0 | linear slack satisfied, f(a′) − f(a) = (γ − C)(a′ − a) < γ(a′ − a) | quadratic error needed; Check true | none |
| 2.15(e), headline | the largest cut | dim Lens = unit·res(s.t·ν_t·log p), LensPage (3); the identity (t.t − δ)(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b behind (d) checked by expansion with μ_t = t.t·ℓ_t | holds | none |
| 2.16(a) | (ℤ/4)², f = id, g = 2, h = 0, U = V ≅ ℤ/4 | D(V, range g) = 2 − 1 = 1, D(U, range f) = 0; in general both sides equal D(V, g(range h)) − D(V, range h) by tiling twice | third half-bar condition needed | none |
| 2.16(d), headline | e = 0; the largest cut | 0 = 0; at the largest cut the statement is 1.10(d) | holds | none |
| 2.17 | e = 0; A′ ≤ A in D(A, A′ ⊔ C) | both sides of (b) vanish; D(A, A′ ⊔ C) = D(A, C) − D(A′, C) from D(P, Q) = dim(P ⊔ Q) − dim Q | holds | none |

Context and generality: the two Lean theorems carry every binder in their own signatures (the elaborated type of each agrees with the README: `[CommRing R] [Finite (MaximalSpectrum R)]`, the hypothesis on `Nat.card (R ⧸ m.asIdeal)`, and `[CommRing R] [Finite R]`, `IsUnit 2`); no section variable is used. The README's generality equals the Lean's.

### Duplication audit

Pinned Mathlib and Tau Ceti, searched by object ("sum of two units", `IsUnit u ∧ IsUnit v ∧ u + v`): only `Int.isUnit_add_isUnit_eq_isUnit_add_isUnit` (Mathlib/Algebra/Group/Int/Units.lean), a statement about ℤ; `exact?` finds nothing for either theorem. No plates, length categories or rolls exist at the pins, so the docstring's reasons for the five headlines it does not state are right. Roadmaps on main and at the open heads: the phrase occurs once, as a step inside a proof of HodgeTateLatticesAndLubinTateLogarithms, not as a statement; suffix saturation, winding maps, graph defects and interpolation trees occur nowhere else. On the board, RestrictionToSynchronizedIntervalsPartVII states in its §§0.27 and 0.28 what it uses of this part, and each of those sections says that it belongs here, as the README's consumer paragraph reports. The two repeated facts (the zero cut of 2.13(b), changeY(s, p, m, m) = id) are filed statements and the Scope section says where the suppliers record them. No open pull request changes this roadmap, drops an id it cites, or adds an id it adds.

Mathlib names opened at the pin, each in the file the README names: `Finite.exists_ne_map_eq_of_infinite` (Mathlib/Data/Fintype/Pigeonhole.lean), `exists_max_ideal_of_mem_nonunits` (Mathlib/RingTheory/Ideal/Nonunits.lean), `isArtinian_of_finite` (Mathlib/RingTheory/Artinian/Module.lean), `Ideal.IsMaximal.coprime_of_ne` (Mathlib/RingTheory/Ideal/Maximal.lean), `Ideal.isCoprime_iff_sup_eq` (Mathlib/RingTheory/Ideal/Operations.lean), `Ideal.quotientInfToPiQuotient_surj` (Mathlib/RingTheory/Ideal/Quotient/Operations.lean), `Ideal.finiteQuotientOfFreeOfNeBot` (Mathlib/LinearAlgebra/FreeModule/IdealQuotient.lean, with `[IsDomain S]`), `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean); the instance `Finite (MaximalSpectrum R)` is found for Artinian and for finite commutative rings.

Overlap check: read RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartV, RestrictionSpacesOfStationsPartVI; nothing shared

### Supplier-order audit

```text
depcheck: 169 roadmaps, 962 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. All eleven suppliers stand before this roadmap in the merge order; none is on the list of roadmaps never to cite. Inside the roadmap the needs are acyclic: 1.5 ← 1.4; 1.6 ← 1.1, 1.3, 1.5; 1.7 ← 1.3, 1.6; 1.9 ← 1.3, 1.6, 1.7, 1.8; 1.11 ← 1.3, 1.6, 1.9, 1.10; 2.14 ← 2.12; 2.15 ← 2.13, 2.14; 2.16 ← 1.10, 1.11, 2.12, 2.13; 2.17 ← 1.3, 2.16.

Each citation was opened where the supplier is now: RestrictionSpacesOfStations, its Parts II and III and PressureLawsAndTaggedPacketsPartIII at the heads of their open pull requests; HyperfiniteLengthCategories, its Parts II and III, RestrictionToSynchronizedIntervals and its Parts III, IV and V in their accepted designs on the board (`packages/<Name>/design/README.md`), which is the only place they exist. One row per section and cited section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §5.17 | yes | yes | red_p(U) free of length 2B and mass dim U; arrows carried (5.17(a)) |
| 1.1 | RestrictionSpacesOfStations §5.18 | yes | yes | reduction of products 5.18(c) |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots, widths, the gaps of the scales (1.1(b)–(c)) |
| 1.1 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | the zone MM(s, x, y, A) |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | air; AirPage (2)–(9) |
| 1.1 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | br(s, 0) = 0, ver(s, 1) = id (1.4(a)) |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes | yes | red_p(U) free of length 2B and mass dim U; arrows carried (5.17(a)) |
| 1.2 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (6), (7) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (5), (7) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, Mounts; TrayPage (1), (2), (4), (9), (12) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | the zone MM(s, x, y, A) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.3 | yes | yes | section maps on views 1.3(a); injectivity 1.3(e) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | br(s, 0) = 0, ver(s, 1) = id (1.4(a)) |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes | yes | dg ≥ 1, kitCost ≥ 0 (1.5(a)); log p ≥ 1/2 (1.5(b)) |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes | yes | n > 0, |L|ₕ ≥ 1, log p and bar (1.7(c)); the fits (1.7(d)) |
| 1.3 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, ρ_t = id for t ≤ 0, 2.8(c)–(e) |
| 1.3 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars 2.9(a); Nakayama 2.9(c) |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots, widths, the gaps of the scales (1.1(b)–(c)) |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.3 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors; bar moderate at G (route of 1.4(c)) |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 1.3 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 1.3 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, Mounts; TrayPage (1), (2), (4), (9), (12) |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | air; AirPage (2)–(9) |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | 1.2(a); diff(p) ≤ rd, moderate at u (1.2(d)) |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.4 | RestrictionSpacesOfStations §1.1 | yes | yes | logHouse ≥ 0 and the criterion logHouse(x) ≤ r (1.1(a)) |
| 1.4 | RestrictionSpacesOfStations §1.4 | yes | yes | kits; |σ(x)| ≤ n_K·e^cost·B from coordinates (1.4(a)); the kit of ℚ (Checks) |
| 1.5 | RestrictionSpacesOfStations §1.1 | yes | yes | logHouse ≥ 0 and the criterion logHouse(x) ≤ r (1.1(a)) |
| 1.5 | RestrictionSpacesOfStations §1.5 | yes | yes | dg ≥ 1, kitCost ≥ 0 (1.5(a)); log p ≥ 1/2 (1.5(b)) |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes | yes | n > 0, |L|ₕ ≥ 1, log p and bar (1.7(c)); the fits (1.7(d)) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots, widths, the gaps of the scales (1.1(b)–(c)) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes | yes | dg ≥ 1, kitCost ≥ 0 (1.5(a)); log p ≥ 1/2 (1.5(b)) |
| 1.6 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.6 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 1.6 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | air; AirPage (2)–(9) |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | 1.2(a); diff(p) ≤ rd, moderate at u (1.2(d)) |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.7 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.7 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 1.7 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, Mounts; TrayPage (1), (2), (4), (9), (12) |
| 1.7 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | air; AirPage (2)–(9) |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes | yes | section maps on views 1.3(a); injectivity 1.3(e) |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 1.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.8 | RestrictionSpacesOfStations §1.5 | yes | yes | dg ≥ 1, kitCost ≥ 0 (1.5(a)); log p ≥ 1/2 (1.5(b)) |
| 1.8 | RestrictionSpacesOfStations §1.7 | yes | yes | n > 0, |L|ₕ ≥ 1, log p and bar (1.7(c)); the fits (1.7(d)) |
| 1.8 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.9 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 1.9 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | air; AirPage (2)–(9) |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | 1.2(a); diff(p) ≤ rd, moderate at u (1.2(d)) |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | 3.6(c), second sentence, with radii at every embedding |
| 1.10 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.10 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, validity, twists (1.6(a)–(b)) |
| 1.10 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | the printing, derived operations, Pairing |
| 1.10 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 1.10 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | 1.2(a); diff(p) ≤ rd, moderate at u (1.2(d)) |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 1.11 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | families, sizes, fare(p, e) = e·log p/n, closure laws (1.2(a)–(c)) |
| 1.11 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, validity, twists (1.6(a)–(b)) |
| 1.11 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 1.11 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 1.11 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | air; AirPage (2)–(9) |
| 1.11 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | drips and mounts 5.20(a) |
| 1.11 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 2.12 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, ρ_t = id for t ≤ 0, 2.8(c)–(e) |
| 2.12 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars 2.9(a); Nakayama 2.9(c) |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes | yes | 2.10(c) third clause, 2.10(d), 2.10(e) |
| 2.13 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars 2.9(a); Nakayama 2.9(c) |
| 2.13 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (6), (7) |
| 2.13 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 2.14 | RestrictionSpacesOfStations §1.6 | yes | yes | μ = tℓ and ν = t(1/a − 1/b) |
| 2.14 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, ρ_t = id for t ≤ 0, 2.8(c)–(e) |
| 2.14 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars 2.9(a); Nakayama 2.9(c) |
| 2.14 | RestrictionSpacesOfStations §2.10 | yes | yes | 2.10(c) third clause, 2.10(d), 2.10(e) |
| 2.14 | RestrictionSpacesOfStations §3.11 | yes | yes | projectors 3.11(a); radial views 3.11(c) |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots, widths, the gaps of the scales (1.1(b)–(c)) |
| 2.14 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | the printing, derived operations, Pairing |
| 2.14 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (3), (6) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes | yes | LensPage (1), (3)–(6), (10), (11) |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 2.15 | RestrictionSpacesOfStations §1.6 | yes | yes | μ = tℓ and ν = t(1/a − 1/b) |
| 2.15 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, ρ_t = id for t ≤ 0, 2.8(c)–(e) |
| 2.15 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars 2.9(a); Nakayama 2.9(c) |
| 2.15 | RestrictionSpacesOfStations §2.10 | yes | yes | 2.10(c) third clause, 2.10(d), 2.10(e) |
| 2.15 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots, widths, the gaps of the scales (1.1(b)–(c)) |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.15 | RestrictionSpacesOfStationsPartII §3.15 | yes | yes | LensPage (1), (3)–(6), (10), (11) |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots, widths, the gaps of the scales (1.1(b)–(c)) |
| 2.16 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, validity, twists (1.6(a)–(b)) |
| 2.16 | RestrictionSpacesOfStationsPartII §3.10 | yes | yes | FlightPage (1)–(11); sepBill |
| 2.16 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.16 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | flight calculus 1.6(a)–(c); bills 1.6(d)–(f) |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 2.17 | RestrictionSpacesOfStations §2.8 | yes | yes | rolls, ρ_t = id for t ≤ 0, 2.8(c)–(e) |
| 2.17 | RestrictionSpacesOfStations §2.9 | yes | yes | free bars 2.9(a); Nakayama 2.9(c) |
| 2.17 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, Mounts; TrayPage (1), (2), (4), (9), (12) |
| 2.17 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | drips and mounts 5.20(a) |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut (Checks) |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (1)–(10), mesh parameters, spans and amount |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.6 | yes | yes | the lattice of zones |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | modularity; D(U, V) = dim(U ⊔ V) − dim V (2.7(d)) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | leakage rules 2.8(a)–(c) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | hulls 3.9(d); equality from dimension 3.9(c) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | images, kernels, rank–nullity 3.12(c), D(f(U), V) = D(U, f⁻¹V) 3.12(d) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective and bijective maps 3.13(a); isomorphisms 3.13(c) |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV §3.7 | yes | yes | membership in MM 3.7(a); MM at the zero family 3.7(b) |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes | yes | bindings and their freeness 2.7(a); zones of restrict and onDouble |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | hulls 3.9(d); equality from dimension 3.9(c) |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV §3.7 | yes | yes | membership in MM 3.7(a); MM at the zero family 3.7(b) |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes | yes | drips under mounts, crop form 1.4(c) |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer of propositions and quantifiers |
| 1.5 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | the relations ≺ and ≼ (1.1(a)–(b)) |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | 4.13(e), increasing and non-increasing halves |
| 1.6 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | leakage rules 2.8(a)–(c) |
| 1.6 | HyperfiniteLengthCategoriesPartIII §2.22 | yes | yes | finite-dimensional vector spaces 2.22(c); used by the Check |
| 1.6 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | subobjects as objects 3.14(a); the comparison of leakages 3.14(b) |
| 1.6 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 1.7 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | 4.13(e), increasing and non-increasing halves |
| 1.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective and bijective maps 3.13(a); isomorphisms 3.13(c) |
| 1.8 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer of propositions and quantifiers |
| 1.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | the relations ≺ and ≼ (1.1(a)–(b)) |
| 1.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | scales, moderate and tiny, testability 1.2(e), v(of(x)) 1.2(b) |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | R_G, res and the strict order of residues |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | small types 2.7(d) |
| 1.8 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | maxima of legal families on testable types 3.8(e) |
| 1.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | residue sums 4.12(b) |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | Slack_i, Cloud_i, Ej_j, log 2 ≥ 1/2 (5.14(a), (d), (e)) |
| 1.9 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer of propositions and quantifiers |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes | yes | pencils 1.2(c)–(d) |
| 1.11 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | hulls 3.9(d); equality from dimension 3.9(c) |
| 1.11 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | injective and bijective maps 3.13(a); isomorphisms 3.13(c) |
| 1.11 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 2.12 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | leakage rules 2.8(a)–(c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | images, kernels, rank–nullity 3.12(c), D(f(U), V) = D(U, f⁻¹V) 3.12(d) |
| 2.12 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | subobjects as objects 3.14(a); the comparison of leakages 3.14(b) |
| 2.13 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | leakage rules 2.8(a)–(c) |
| 2.13 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | images, kernels, rank–nullity 3.12(c), D(f(U), V) = D(U, f⁻¹V) 3.12(d) |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes | yes | bindings and their freeness 2.7(a); zones of restrict and onDouble |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes | yes | carving, SplitCell, 2.10(a)–(d) |
| 2.14 | RestrictionToSynchronizedIntervals §4.11 | yes | yes | products of free bars 4.11(b) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes | yes | SliceOK, share, Slim (2.6(a), (c)) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes | yes | bindings and their freeness 2.7(a); zones of restrict and onDouble |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes | yes | exact balance; arcs keep bindings (2.8(f)) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 2.15 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes | leakage rules 2.8(a)–(c) |
| 2.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | images, kernels, rank–nullity 3.12(c), D(f(U), V) = D(U, f⁻¹V) 3.12(d) |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes | yes | carving, SplitCell, 2.10(a)–(d) |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes | yes | carving, SplitCell, 2.10(a)–(d) |
| 2.17 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | modularity; D(U, V) = dim(U ⊔ V) − dim V (2.7(d)) |
| 2.17 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | hulls 3.9(d); equality from dimension 3.9(c) |
| 2.17 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | subobjects as objects 3.14(a); the comparison of leakages 3.14(b) |
| 2.17 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | knot₂, knot, 2.9(c)–(d); ver₂(s, p, 1) = id, the tray at 0, Seat 0 |
### Completeness, the Lean form and padding

Every section has its statement with hypotheses, a Locator, a Needs line and a status; both layers end with Examples and Dependencies. Every Check I evaluated is true and can fail for a wrong variant (the table above gives the values). The organisation is by the mathematics: stability of the bindings, then lengths; within each layer the order is the one the needs listed above force, except for the places of 1.2 and 1.10, which nothing depends on before 1.11.

`lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartVI/Suggested.lean` from the content checkout: two warnings, both "declaration uses `sorry`" (lines 53 and 63), nothing else. One-tactic probe on both theorems, with all of Mathlib imported: `simp`, `aesop`, `rfl`, `infer_instance` and `exact?` each fail on each. Neither restates a definition, mirrors a Check or computes a value (C02 is about the corollary). The three imports exist at the pin and are Mathlib modules.

Headline theorems of the Summary: integral local families keep K₂(U) (1.9(d)), local covariance (1.11(d)), the lens binding (2.15(e)), the power cost (2.16(d)), suffix saturation (2.12(b)): each is named in the module docstring as not statable, with the carrier it lacks; sums of two units in semilocal rings (1.4(a′)): stated. The two backticked names the README gives as its own are declared; every other backticked name is a Mathlib declaration, opened above.

The statements taken for the downstream-use check are the four binding headlines, from the Summary and from the consumer paragraph on RestrictionToSynchronizedIntervalsPartVII.

Downstream use: 1.9(d), 8 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); live s, p in the menu → RestrictionSpacesOfStationsPartII §1.1 and RestrictionSpacesOfStations §1.7; Sync(z, U) → RestrictionSpacesOfStationsPartIII §2.10; K₂(U) → RestrictionToSynchronizedIntervalsPartV §2.9; the air and fly₂ → RestrictionSpacesOfStationsPartII §5.19(c); local family and OkLocal → RestrictionSpacesOfStationsPartII §1.2; the separating power (vertical, powMat, sepBill) → RestrictionSpacesOfStationsPartII §§1.2 and 3.10; inclusion of subobjects → HyperfiniteLengthCategoriesPartIII §3.9.

Downstream use: 1.11(d), 5 clauses: Sync(z, U) → RestrictionSpacesOfStationsPartIII §2.10; valid modes → RestrictionSpacesOfStationsPartII §1.6; Flies and fly → RestrictionSpacesOfStationsPartII §2.7; K_m(U) → RestrictionToSynchronizedIntervalsPartV §2.9; inclusion → HyperfiniteLengthCategoriesPartIII §3.9.

Downstream use: 2.15(e), 6 clauses: Pairing, lo, hi and Lens → RestrictionSpacesOfStationsPartII §2.7; glaze → 2.15; mass(U) → RestrictionSpacesOfStationsPartIII §2.10; res → HyperfiniteLengthCategoriesPartII §2.6; the slope ν_t → RestrictionSpacesOfStations §1.6; dim → HyperfiniteLengthCategoriesPartIII §3.9(c).

Downstream use: 2.16(d), 6 clauses: valid m → RestrictionSpacesOfStationsPartII §1.6; Seat e → RestrictionSpacesOfStationsPartII §3.12; powY and its range → RestrictionSpacesOfStationsPartII §2.7 and HyperfiniteLengthCategoriesPartIII §3.12; the leakage D → HyperfiniteLengthCategoriesPartIII §§2.8 and 3.14(b); fare → RestrictionSpacesOfStationsPartII §1.2; mass(U) and ν_s → as above.

In Lean, none of the four can be written: their carriers are in no library at the pins. For the one statable headline the trial statement is the file's own first theorem, which elaborates as it stands and needs no instance or hypothesis beyond those the README names.

Other points checked explicitly: no pull-request number, date of work, hand-off note or machine path in the README, the Lean file or the manifest; no LaTeX delimiters; every cited work (OAI26TSF, OAI26BSD, OAI26lib, Vas90) is in the manifest with its locator; `metadata.toml` has `core = true` for a number-theory roadmap.

### Copyright, licences and scope

Wording: the README's statements were set beside the declarations and docstrings of the 21 library files (formal statements and one-line docstrings; the README's sentences are its own, and the names it keeps are listed in its table of names), beside Vas90 p. 158, and beside OAI26TSF pp. 453 and 468 for comparisons 1 and 5. Arrangement: the library is a set of modules with no table of contents. The sections correspond to its files (1.1 to Toll, …, 2.17 to CropGap, with three files from another directory at 1.4, 1.10 and 2.12), as the filed text assigns them, and the order is the order of the needs listed above; set beside the contents of OAI26TSF the correspondence is neither in order nor one to one (its §16.4.2 ↔ 1.11, §16.4.3 ↔ 1.1–1.9, §16.4.4 ↔ 2.12–2.15, §16.4.5 ↔ 2.16–2.17, §17.3.2 ↔ 1.8–1.9). Reuse: no table, figure or list is taken over.

Source independence: 24 passages compared with 3 sources, none shared (longest common run four words, OAI26TSF line 22605–22606); largest share OAI26lib, 17 of 31 locators; contents compared with OAI26lib (modules, no table of contents) and with OAI26TSF: independent

Research link: 1.9(d), 1.11(d), 2.15(e) and 2.16(d) are the formal counterparts, in OpenAI's 2026 library, of steps of the proof of Theorem 16.13 of OpenAI (2026), Finiteness of Tate–Shafarevich groups, §16.4; 1.4(a′) is the commutative case of a criterion of Vaserstein (1990). Rests on the README's comparison section and the sources opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests for the four binding headlines and suffix saturation, carried by openai/math (files opened at commit 25d68c0). Field: number theory and algebra. The semilocal theorem: Vaserstein, Compositio Mathematica 74 (1990), read on Numdam. No author of a source matches the git author.

### Filed text

Compared section by section with the filed text of board issue 42332: the preamble (scope, statuses, owned elsewhere, standing data), §§1–17 and §18. Every statement is carried with its hypotheses, quantifier order and constants; the renamings are those of the README's table of names; every status is T1 as filed, with the filed sentence on closed proof terms carried in the Conventions; the citations of other roadmaps follow the filed ones to the section ids those roadmaps now have (C01 is a slip of one clause inside the same roadmap, not a re-pointing to another). The form for every air with its page is added beside the filed form, which is said to be its case α = air(z); 1.4(a′) is added beside 1.4(a), which stays and is said to follow from it. The one corrected slip (the padding of the root table by 0 in §8(a)) was recorded at the design stage and is carried.

Filed text: 18 sections compared; departures: none

## Not verifiable

- The proofs of the formal library were read as text and not built; that every theorem there has a closed proof term rests on reading (no `sorry`, `admit` or axiom in the 21 files), not on a build.
- The seven suppliers that exist only on the board were read in their accepted designs, the only text of them there is; a later text of one of them that moved a cited section would have to be followed here.
- The 51600 seeded cases of the Check of 2.17(a) and the 194832 cases of the Check of 2.16(a) were not recomputed (the controls of both were); every other count in the Checks was.

Automatic checks set aside as false positives: the seven leads "no roadmap of that name on main or in an open pull request" for the board-only suppliers; they are in the merge order and on the board.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and both manuscripts are Apache-2.0 with the copyright placeholder unfilled (sources.toml, version notes); the 17 sections restate declarations of 21 of its Lean files, one to three files per section.
- Licence: the Lean theorem `exists_isUnit_add_eq_of_finite` has the hypotheses of `two_units` in openai/math, lean/OAI/NumberTheory/RankCircuits/SQ/Units.lean; name and conclusion form differ (`IsUnit` against elements of `Rˣ`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bece377f77dcb7545fedc542172c7f5b6c7817a4", "job": "REV-PKG-RestrictionToSynchronizedIntervalsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
