<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46627#issuecomment-8099264764 -->
Red team round 2 pass a (claude) of ad6b828

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (the eight Comparisons, the introductions of Layers 4 and 5, the entry on "sector" in the Conventions, the Summary and 1.1(a) with OAI26TSF pp. 352 and 361–365; the route of 6.20 with OAI26lib Fields.lean), none shared beyond a formula-bound phrase of six words; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26TSF §13.2.5, whose four paragraphs meet Layers 2–5 in an order the needs force (3.10 takes the board of 2.7, 4.14 the grounding of 3.10, 5.16 the pivot of 4.14), with Layer 1 drawn out of the second paragraph and Layers 0 and 6 without counterpart: independent; of OAI26lib only Fields.lean was read, so its file tree was not compared.

**Research link:** 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the Summary says feeds the collection's assemblies on Tate–Shafarevich groups and elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2); one format note and two questions for the author, none blocking. Every remark of round 1 that was applied is repaired at this head, and no repair introduced an error. The full pass was run again: the two Lean theorems, the unit added to ProjectiveConfigurationTheorems and the 22 sections were recomputed, all 313 citations of supplier sections were resolved against the suppliers as they stand now, the package was compared with the filed text section by section, and the eight Comparisons were read against the manuscript at their locators.

## The remarks of round 1, one by one

| remark of round 1 | state at this head | witness |
| --- | --- | --- |
| pass a, F01 (P2): "small at a scale" used throughout and its defining section cited nowhere | repaired | (S3), line 51: "A type small at locTier (HyperfiniteLengthCategoriesPartII §2.7(d): an internally finite type I with \|I\|ₕ locTier-moderate)". §2.7 now stands in the Dependencies of 2.2, 2.7 (line 344), 3.8, 3.9 (line 420), 5.17, 5.18, 5.19 (line 658); in the contracts, line 735: "§2.7 (small types, §2.7(d))"; in the Scope list, line 707: "small types". The cited clause exists and says this: `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, 2.7(d). |
| pass a, C01, and pass b, N03: the docstring named clauses (a)–(b) of the real case | repaired | `Suggested.lean`, lines 65–67: "ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c), without its clauses on the metric and on completeness". Clause (c) of that section, at the head of its open pull request, is the descent of val to a positive valuation; the signature is unchanged. |
| pass a, C02, and pass b, C01: the *Needs:* line of 4.11 cites the added unit by its layer and a description | not changed; settled as not actionable in the package | Line 441 still reads "ProjectiveConfigurationTheorems Layer 1 (its section on the lattice form of Fano's theorem)". The reason given holds: Layer 1 of that roadmap on main ends with `### 1.3`, so a signed `§1.4` on a *Needs:* line cannot resolve before the unit is applied. The route (line 435), the Dependencies (line 538), the Scope (line 699) and the contracts (line 759) cite §1.4. Not raised again. |
| pass a, N01: the *Needs:* lines name eight suppliers without ids | not changed; settled as not actionable in the package | The eight suppliers have no text on main or in an open pull request; their ids stand, signed, in the Dependencies paragraphs, and I resolved every one of them (below). Not raised again. |
| pass a, N02, and pass b, N01: two sentences described the addition as an act | repaired | Summary, line 12: "ProjectiveConfigurationTheorems states the lattice form of Fano's theorem"; module docstring, lines 34–36: "is ProjectiveConfigurationTheorems §1.4, whose companion file carries its signature". |
| pass b, C02, and pass a, N03: four *Needs:* lines and the unit's omitted a section they use | repaired | *Needs:* of 5.15 (line 556) has 4.12; of 4.14 (line 521) has 4.11; of 5.19 (line 642) has 4.13; of 2.7 (line 328) names ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII, with §§2.4, 2.5 and §4.15 in the Dependencies; 3.9 (line 385) has 3.8; 3.10 (line 404) names ExtractionOfGaussianFlags; the unit's line reads "Mathlib `AddSubgroup`, `AddSubgroup.mem_sup`; 1.3 (for the Checks only)". None of the added needs points forward: 4.12 < 5.15, 4.11 < 4.14, 4.13 < 5.19, 3.8 < 3.9. |
| pass a, N04: the contract for ProjectiveConfigurationTheorems repeated the whole unit | repaired | Line 759 keeps the statement, its use in 4.11(b) and the shape of its Lean statement; the route and Checks are gone. Standing data (line 34) cites HyperfiniteLengthCategoriesPartIII §2.4, which is "Length categories at a scale" there. |
| pass b, C03: the example of Layer 5 exists only for \|U\|ₕ locPrice-moderate | repaired, recomputed | Line 654. For dim 1 and X(S, x) = const_(λ·\|S\|ₕ): the quadrilateral gap of constants x, y, z, w is (x − y + z − w)², and the rectangles of HyperfiniteLengthCategoriesPartVI §4.13(d) have 1_a − 1_b + 1_c − 1_e = 0 at every point under either alternative of the definition, so flatness is 0; the signal is λ²; growth at S = U asks λ⁴\|U\|⁴ ≼_v(locPrice) (\|U\| + 1)³, true exactly for \|U\|ₕ locPrice-moderate; the tails vanish, \|λ\|·\|S\|ₕ < Q_102. |
| pass b, N02: the leakage of subobjects cited at the section for zones | repaired | Line 34: "the leakage of subobjects of HyperfiniteLengthCategoriesPartIII §3.9(c), equal to that of their zones (its §2.7)". §3.9(c) there: "D(U, V) = dim U − dim(U ⊓ V), which equals D of the zones"; §2.7 there defines D for zones. See N01 for the shorthand this repair wrote. |

No repair changed a statement, a section id or the Lean signatures; the two docstring edits and the README edits above are the whole change of the round, and each was checked against the supplier it names.

## N01 — Two shorthand citations of a supplier carry the number of one of this roadmap's own sections

"its §2.7" in Standing data (line 34, the zones of HyperfiniteLengthCategoriesPartIII) and "§3.10 there" in the route of 2.2(c) (line 199, HyperfiniteLengthCategoriesPartVI) read, out of their sentence, as this roadmap's 2.7 (the bundle theorem) and 3.10 (the grounding theorem). Neither stands on a *Needs:* line or in a Dependencies paragraph, and the section check reports no edge from them, so nothing is wrong today; writing "HyperfiniteLengthCategoriesPartIII §2.7" and "HyperfiniteLengthCategoriesPartVI §3.10" removes the ambiguity. The other shorthands ("§5.14(b)–(c) there", "its §3.3", "its §1.4") meet no section of this roadmap.

## Questions for the author

- The locator lines of 0.21, 1.1, 4.11 and 4.12 name declarations of OAI26lib that the filed text (board issue 42166, §§1, 11, 12) does not list: `Fish.plus_mono`, `Fish.meet_mono` and the instance names (line 95), `bend_nonneg`, `loss_nonneg` (line 161), `Two.mono` (line 443), `mark_antitone`, `mark_le`, `mark_disjoint`, `mark_bot` (line 470). I hold only Fields.lean of that library, so I could not open them. Are they the library's names at commit 25d68c0?
- The unit added to ProjectiveConfigurationTheorems is placed in "Layer 1: configuration theorems over a division ring", and is stated for subgroups of an abelian group. The design review accepted the layer; I note only that a reader of that layer meets a statement with no division ring in it, and the unit's sentence on subspaces over a division ring with 2 ≠ 0 is what ties it to the layer. Is a half-sentence to that effect at the head of the unit wanted? Offered, not required.

## Declarations and targets: the running table

| declaration or target | section, variables, instances | README side | Lean side | result |
| --- | --- | --- | --- | --- |
| `exists_valuationQuotient` (0.21) | no `variable`; `{L : Type u} {Λ : Type v} [Lattice L] [AddCommGroup Λ] [LinearOrder Λ] [IsOrderedAddMonoid Λ]`; `val`, `hV1`, `hV2 : Monotone val`, `N : AddSubgroup Λ`, `hN : (N : Set Λ).OrdConnected` | L a lattice, Λ a linearly ordered abelian group, N convex, val with (V1), (V2); (ii), the strict increase of (iii) read in Λ, modularity | `∃ (Q : Type u) (_ : Lattice Q) (q : LatticeHom L Q)`, surjective; `q a ≤ q b ↔ val a - val (a ⊓ b) ∈ N`; `q a = q b ↔ val (a ⊔ b) - val (a ⊓ b) ∈ N`; `q a < q b → 0 < val b - val a ∧ val b - val a ∉ N`; `IsModularLattice Q`. The elaborated type carries every binder. | agree; true as typed (table below) |
| `Trio` | none | Bool³ | `abbrev Trio : Type := Bool × Bool × Bool` | agree; real body |
| `IsFormBasis` | none | p ↦ (x p, y p, z p) injective on Trio | `Function.Injective fun p : Trio => (x p, y p, z p)` | agree; real body |
| `stop_of_fano` (0.22) | `{K : Type u} {L : Type v} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Lattice L] [IsModularLattice L] [OrderBot L]` | K a linearly ordered field, L modular with ⊥, Fano for all quadruples, Φ antitone in t, (xor), (ind); conclusion at e₁₂₃ and 8/10 | the same; `⊓` binds tighter than `⊔`, so the Fano hypothesis is the README's; `z` occurs only in `IsFormBasis x y z`, as in the README; conclusion `Φ (fun p => xor (xor p.1 p.2.1) p.2.2) (8 / 10) ≤ ⊥` | agree |
| `TauCetiRoadmap.ProjectiveConfigurationTheorems.fano_le_of_halving` (the addition) | full name, after the supplier's namespace; `{M : Type*} [AddCommGroup M]`, `𝓛 : Set (AddSubgroup M)`, closure under `⊓`, `⊔`, `2 • x ∈ S → x ∈ S` | a set of subgroups closed under ∩, + and halving; the two inclusions | conjunction of the two inequalities for `X A B D ∈ 𝓛` | agree with the unit and with the contract at line 759 |
| 1.1–6.20 (20 sections) | README only | — | named in the module docstring as not statable, with the missing carriers | no such carrier at the pins: neither library has internal types at a scale, R_G, length categories or flags |

Headline theorems, from the Summary: producing located cubes (5.19(b)) and the first half (6.20), not statable and named so in the module docstring with what is missing; the quotient by a valuation (0.21) and the stop lemma (0.22), stated; the lattice form of Fano's theorem, stated in the supplier's companion file by the addition and not restated. No statable headline is absent and none is forced through a stand-in. Padding probe: neither theorem follows from one tactic or one library lemma (0.22 needs seven instances of (xor), the Fano inequality and four of (ind); 0.21 needs the construction of the quotient); the one statement that is a single library lemma, 4.13(a) (`IsModularLattice.sup_inf_le_assoc_of_le`), is kept out of the Lean file. No `set_option`, no `lemma`, no sorry'd data, no machine path, no pull-request number in the README, the Lean file or the unit.

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.21, third Lean clause | general; Λ = ℝ × ℝ lexicographic, N = 0 × ℝ, chain with val (0,0), (0,1), (1,0) | q a < q b means rel(a, b) ∈ N, rel(b, a) ∉ N; rel(b, a) ≥ 0 lies above every element of N (convexity), so val b − val a = rel(b, a) − rel(a, b) > 0 and ∉ N. Instance: rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N; (1, −1) > 0 | holds | none |
| 0.21, modularity of Q | x ≤ z in a lattice with (V1) and a strictly increasing value | v((x ⊔ y) ⊓ z) = v(x) + v(y) + v(z) − v(x ⊓ y) − v(y ⊔ z) = v(x ⊔ (y ⊓ z)), using x ⊔ y ⊔ z = y ⊔ z and x ⊓ y ⊓ z = x ⊓ y; the two elements are comparable, hence equal | holds | none |
| 0.21, degenerate | L empty; N = Λ; N = 0 and val constant; two lines of K² with dim | Q empty; Q a point, third clause vacuous; Q a point; rel(ℓ₁, ℓ₂) = 1 ∉ 0, q injective | holds | none |
| 0.21, convexity Check | Λ = ℤ, N = 2ℤ, values 0, 1, 2, 3 | rel(c, a) = 2 ∈ N, rel(a, b) = 0, rel(c, b) = 1 ∉ N | not transitive, as the Check says | none |
| 0.21, uniqueness sentence (line 87) | two pairs (Q, q), (Q′, q′) with the clause on ≤ | q a ≤ q b ⟺ q′ a ≤ q′ b, both surjective: one order isomorphism commuting with the maps | holds | none |
| 0.22, route | the seven bases named; l = 1/10, μ = 3/10, h = 8/10 | e₁ ⊕ e₂₃ = e₁₂₃; e₂₃ ⊕ e₁₃ = e₁₂; 2μ + 1/20 = 13/20 ≤ 8/10; 2l + 1/20 = 1/4 ≤ 3/10; first step with A = Φ(e₁, l), D′ = Φ(e₂₃, μ), S = Φ(e₂, l) ⊔ Φ(e₃, l): D′ ≤ S by (xor), A ⊓ S ≤ ⊥ by (ind); last step (ind) at (e₁₂₃, e₂₃, e₁₃) | each step holds | none |
| 0.22 without Fano | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂·w | (xor): x ⊕ y in the span; (ind): x, y, z independent for a bijection; Φ(e₁₂₃, 8/10) ≠ 0 | the hypothesis is needed | none |
| 0.22 non-vacuous | ℚ^256, independent lines for t < 1/4 | t ≥ 2s + 1/20 ≥ 1/4 makes the left of (xor) 0; Φ(e₁, 1/10) ≠ 0 | a model with Φ ≠ ⊥ | none |
| the unit 1.4, first inclusion | x = a + b + d ∈ X | (x − a) + (x − b) + (x − d) = 3x − x = 2x | holds after halving | none |
| the unit 1.4, dual | x = a + v = b + w = d + z | y = 2x − a − b − d = w + z − a ∈ A, = v + z − b ∈ B, = v + w − d ∈ D | 2x ∈ X + A ∩ B ∩ D | none |
| the unit 1.4, controls | 𝔽₂³ and ℤ³, coordinate lines and (1,1,1); coordinate planes over 𝔽₂ and ℚ; finite group of odd order n | meets spanned by (0,1,1), (1,0,1), (1,1,0), sum = even coordinate sum, 3 odd; X ∩ A + B ∩ D = {x₂ = x₃} over 𝔽₂ and {x₂ + x₃ = 0} over ℚ; x = ((n + 1)/2)·2x | fail without halving; hold over ℚ; odd order gives halving | none |
| 1.1(a), 4·bend ≤ quadGap | three lines in a plane; general | bend = 1/2, d(mid, Z)² = 1/2, 1/2 + 1 = 3/2 = (2 + 2)/2 − 2/4; quadGap = 8 − 2 − 0 = 6 ≥ 2. General: the identity for d(Z, M)², CN for d(W, M)² and 0 ≤ d(mid(Z, W), M)² give the bound. The manuscript's G(Z) (p. 362) is 2·bend: the same identity | holds | none |
| 2.2(c) | u = 1, r = 1/2; r < 0 | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); a₊² + (−a)₊² = a² gives the identity for every sign of r; for r = −ρ < 0 the bound u² ≤ 2(…) + 2r² holds in both cases \|u\| ≤ ρ and \|u\| > ρ | holds | none |
| 2.2(d), 2.7 sizes | constants | 2^60·β^1500·Slack_700000001·β² ≤ β^1504 ≤ Slack_695000000; Slack_700000001·β²·\|A\| ≤ β³; (extent + 1)·\|f\| ≤ 2β³ ≤ β^100 | hold | none |
| 2.3 | exponent 2 at n = 4; 4^9, 4^10 | 10^6 > 16; 262144 < 10^6 ≤ 1048576 | as the Check says | none |
| 2.4(c) | i in the deck; n = 0 | echo({i}, 1) ≥ r·dim V/(2·10^6) − r·dim V/Q_0² ≥ r·dim V/(4·10^6); share ≥ 1/8; c₀ = 8·16·10^12; growth of a raw cube (ExtractionOfGaussianFlagsPartIII §2.17) gives \|S\| + 1 ≤ c₀·2^200·(n + 1/Q_0)², < 1 at n = 0 | holds | none |
| 2.5(b) | m = ⌊n/4⌋ = 0 and ≥ 1; n′ = n·Q_(i+1) | (4m + 3 + ε)/(m + ε) ≤ 4 + 3/(m + ε) ≤ 4 + 3Q_0; (n + 1/Q_0)/(n·Q_(i+1)) ≤ 2/Q_(i+1) | holds | none |
| 3.8(c) | err·dragFee/m with k = ⌈c₁⌉ | b·c/(k·m) ≤ b/v(ledgerD), using c/(1 + c) ≤ 1 and 1/((1 + 1/m)·m) ≤ 1 | holds | none |
| 3.10, Loud | the identity of 2.2(c) at radius 1 for Y and X | ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(2D_X − 2B + 2 dim V − ex_X(−1)) = prints·(ex_X(1) − 2B) | holds | none |
| 4.12(b), four mark relations | atoms of a joint frame, both components of Pool | x ≥ t, y < s with s + strip ≤ t: (x − y)² ≥ strip²; x + y ≥ t ≥ 2s: x ≥ s or y ≥ s, and x, y ≥ −s give x + y ≥ −t; x ≥ t, x + y < s: x ≥ strip, y < −strip (the first component of mark(X, strip) ≤ mark(Y, −strip)); x + y ≥ −s, x < −t: y > strip, x < −strip (its second component) | hold; the Check at const_(3/8) fails at s = 1/2 as stated | none |
| 4.14(b) | thresholds; the loud contradiction | 2(s + strip) + 2 strip ≤ t − 5 strip ⟺ 2s + 9 strip ≤ t, and 0.009 ≤ 1/20; 0.1 − 0.004 = 0.096 ≥ 0.001; 9/10 − strip ≥ 8/10; (x − 1 − y)₊² ≤ 2(r − 1)² + 2(x − r − y)₊²; r² = Q_2²/4 is pebble-moderate; pebble-tiny implies QS_0-tiny | holds | none |
| 5.15(a) | plus and minus sides in the object of the slice | plus: dim(x_strip ⊓ y_l) ≥ dim(x_strip ⊓ y_strip) and lk(y_l, x_(−strip)) ≥ lk(y_strip, x_(−strip)), lk(U, W) = dim(U ⊔ W) − dim W being monotone in U; minus: lk(x_strip, y_l) ≥ lk(x_strip, y_(−strip)) as y_l ≤ y_(−strip); (0.000999)² ≥ 10^(−8); (0.000098)² ≥ 10^(−10); topHit ≤ dim y_strip ≤ dim y_l | holds | none |
| 5.15(b) | s = ∅; s any | (y, x) ↦ (splice(s, y, x), splice(s, x, y)) is a bijection of pairs, so splice(s, y, x) is uniform over tapes | holds | none |
| 5.18 | the change; the signal | \|D(X(a), X(∅)) − D(X(a), 0)\| ≤ 3D(X(a), X(∅))/t + (2/t + t)·D(X(∅), 0); v(wave)/Q_509999970² is wave-tiny; not pebble-tiny means ≥ v(pebble)^(−n) > v(locPrice)^(−1) | holds | none |
| 5.18(c) against the definition of a located cube | the eight clauses of ExtractionOfGaussianFlags §2.7(a) | size of dim W; reading of masks and X(∅) = 0; gate; perm; flatness (Rect of blocks, blocks disjoint from s); signal at every i (block {i} a singleton); growth at v(locPrice); tails for LocStep (100 ≤ i ≤ 509999900): each is a clause of 5.18(a)–(b) carried through 2.6 | all eight met | none |
| 5.19(b) against Produces | ExtractionOfGaussianFlags §2.7(b) | U internally finite with \|U\|ₕ locTier-moderate is "U small at locTier"; rows Reed with \|Reed\|ₕ ≤ rowCap; \|f\|ₕ ≤ \|l\|ₕ + 1 is locTier-moderate, so the bundle theorem applies to f on A | holds | none |
| 6.20 against Fields | ExtractionOfGaussianFlags §2.7(f); OAI26lib line 26 | Fields asks G ≤ H; equipment gives G < H; the library's term is the tuple (coarse, fine.le, produces, writes, carries) | holds | none |
| the Summary's reading of "no port" | ExtractionOfGaussianFlags §2.5(c) | dim O = 1, id + id injective, a clock with q equivalent to v(ledgerD) at which Port fails | as the Summary says | none |

## Supplier citations

Read at: `packages/<Name>/design/README.md` for the eight suppliers of the two families (no text on main or in an open pull request), the heads of their open pull requests for ContinuousRankLatticesAndFiltrationsPartIII and SamplingFromExpandingNets, main for ProjectiveConfigurationTheorems. Every cited id was resolved to a heading of the cited roadmap (313 citations of sections in the README; the only one without a heading today is ProjectiveConfigurationTheorems §1.4, the unit this package adds). "Clause" in the fourth column means I opened the clause in this round and compared it with the use; "heading" that the section exists under the subject the README gives it and that its clauses were compared in round 1 and not reopened.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1 and 3.2 | yes | yes (clause: 2.1(b), (c), (d), (h); 3.1(a)–(b); 3.2 with its route) | real values there; read in Λ by the next row |
| 0.21 | HyperfiniteLengthCategoriesPartIII §0.21 | yes | yes (clause: reads §§2.1, 3.1(a)–(b), 3.2 in an ordered abelian group and says it does not cover 3.3) | |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes | heading | |
| 1.1 | HyperfiniteLengthCategoriesPartIV §§1.4, 2.5, 2.6, 2.7, 3.9 and 3.10 | yes | heading | |
| 1.1 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.13, 4.14, 4.15 and 4.16 | yes | yes (clause: 4.16(a), the slices within [center(i) − h, center(i) + h]); the rest heading | |
| 2.2 | HyperfiniteLengthCategories §§3.6, 3.8 and 4.9 | yes | heading | |
| 2.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12 and 5.14 | yes | yes (clause: 2.7(d), small types); the rest heading | the citation round 1 asked for |
| 2.2 | HyperfiniteLengthCategoriesPartIV §§1.2 and 3.9 | yes | heading | |
| 2.2 | HyperfiniteLengthCategoriesPartVI §§2.5, 2.7, 3.10 and 4.13 | yes | yes (clause: 4.13(d), Rect and flatness) | |
| 2.2 | ExtractionOfGaussianFlagsPartIII §§1.1 and 2.9 | yes | yes (clause: 1.1(b), \|Row\|ₕ = 2^60·cols^15) | |
| 2.2 | ExtractionOfGaussianFlags §2.7 | yes | yes (clause: rowCap in 2.7(b)) | |
| 2.3 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §5.14 | yes | heading | |
| 2.4 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.12 and 5.14 | yes | heading | |
| 2.4 | ExtractionOfGaussianFlagsPartIII §§1.1, 2.11 and 2.17 | yes | yes (clause: 2.17, raw cubes with signal r/10⁶, growth 2^100·r·(\|S\|ₕ + 1), μ = r/res(β)^37; 1.1(a), types with air are testable) | |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15; ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes (clause: 4.15(c); 2.5(c)) | |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§2.7, 3.10 and 4.13 | yes | heading | |
| 2.5 | ExtractionOfGaussianFlagsPartIII §§1.4, 2.15 and 2.17 | yes | yes (clause: 2.15(a), a permutation mapping one mask onto another of the same size and fixing the rest; 2.17, focused and local) | |
| 2.6 | HyperfiniteLengthCategories §§2.5 and 3.6; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartVI §4.13 | yes | heading | |
| 2.6 | SamplingFromExpandingNets §1.2 | yes | yes (clause (a): balanced maps and avg_i f(p(i)) = avg_j f(j)) | |
| 2.6 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | yes (clause: focused implies pure) | |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlagsPartIII §§1.1, 1.8, 2.11 and 2.17; ExtractionOfGaussianFlagsPartII §4.15; ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes (clauses as in the rows above); 1.8 and 2.11 heading | |
| 3.8 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7 and 5.14; HyperfiniteLengthCategoriesPartIV §§2.7 and 3.11; HyperfiniteLengthCategoriesPartVI §§4.13 and 4.16 | yes | yes (clause: 4.13(d), Rect(a, b, ā, b̄)); the rest heading | |
| 3.9 | HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13, 4.15 and 4.16 | yes | heading | |
| 3.9 | ExtractionOfGaussianFlags §2.4 | yes | yes (clause (b): Π_j obj(s_j) over a type small at ledgerD and at G is a stack) | |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes (clause: stacks) | |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14 and 4.15 | yes | heading | |
| 4.11 | ExtractionOfGaussianFlags §2.4 | yes | yes (clause: a stack is obj(s) for a sector s of O^I) | |
| 4.11 | ProjectiveConfigurationTheorems Layer 1 (its section on the lattice form of Fano's theorem); §1.4 in the Dependencies | the unit this package adds, after 1.3, the last unit of that layer on main | yes | settled in round 1 |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 4.12; HyperfiniteLengthCategoriesPartIII §§2.8, 3.9 and 3.14; HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 and 3.9 | yes | yes (clause: 3.9(c), dim with (V1) and D(U, V) = dim(U ⊔ V) − dim V); the rest heading | |
| 4.13 | HyperfiniteLengthCategories §§2.5 and 3.7; HyperfiniteLengthCategoriesPartVI §4.13 | yes | heading | |
| 4.14 | HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.13 | yes | heading | |
| 5.15 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartIV §3.9; HyperfiniteLengthCategoriesPartVI §§4.13, 4.14, 4.15 and 4.16 | yes | heading | |
| 5.16 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | heading | |
| 5.17 | HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13 and 4.14 | yes | heading | |
| 5.17 | ExtractionOfGaussianFlagsPartIII §§1.1 and 2.16; ExtractionOfGaussianFlags §2.4 | yes | yes (clause: 2.16(a), with g = ledgerD, log\|I\|ₕ moderate for a type with air, 1/val η moderate, K nonempty and small at g and at G) | |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlagsPartIII §2.10; ExtractionOfGaussianFlags §2.7 | yes | yes (clause: 2.7(a), LocStep and the eight clauses of a located cube); 2.10 heading | |
| 5.19 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlags §§2.5 and 2.7; ExtractionOfGaussianFlagsPartII §4.15 | yes | yes (clause: 2.7(b), 2.5(c), 4.15(c)) | |
| 6.20 | ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7; ExtractionOfGaussianFlagsPartII §§3.11, 4.15 and 5.26 | yes | yes (clause: 2.4(b), O is a stack of O; 2.5(a)–(c); 2.7(f); 3.11(b), Writes; 4.15(d), gossip on every stack of an equipped object; 5.26(c), Carries) | |

Direction. The dependency check printed, whole:

    depcheck: 156 roadmaps, 816 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The section check printed, whole:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Every supplier named is on main (ProjectiveConfigurationTheorems; CATZeroSpaces, in the classification of 1.1 only) or earlier in the merge order. The consumers the README names are not suppliers: VerticalFluxReduction, earlier in the order, cites the quotient in a classification, as a comparison, and needs nothing from this roadmap; ExtractionOfGaussianFlagsPartV, PartVI, VerticalFluxReductionPartII and PartIII and RestrictionToSynchronizedIntervalsPartVIII are packages on the board.

Ownership. The quotient of a lattice by a valuation modulo a convex subgroup, the lattice Fano inequality and the stop lemma occur in no roadmap on main, in no open roadmap pull request and in no other package of the board (searched by object: "Fano inequality", "lattice form of Fano", "modulo a convex subgroup", and the four Lean names); ExtractionOfGaussianFlagsPartIII names the lattice form only as what it leaves to this roadmap. Neither pinned library has a Fano inequality for lattices, a lattice structure on `Antisymmetrization`, or isotone valuations of lattices.

## Verified sound

- Declarations read: 4 of `Suggested.lean` and 1 of the addition, each elaborated type set beside its README statement (the running table). I ran no Lean; the elaborated types were read as supplied with this pass, and the earlier reports record that both files elaborate.
- Targets read: 22 sections and the added unit, every line of the README (776 lines) and of the Lean file (108 lines).
- Checks tested: the 42 Checks and 3 convention witnesses of the README and the 3 Checks of the unit were recomputed; none is false or vacuous. Those recomputed in full are in the adversarial table.
- Locators verified: 9 of 9 into OAI26TSF, with the printed page read from the running heads: Theorem 13.5 on p. 350 (OAI26TSF line 17440); §13.2 on p. 352 (line 17534) with its five steps (lines 17540–17565); §13.2.5 on p. 361 (line 18018); the paragraphs at lines 18019 (p. 361, running to p. 362), 18069 (p. 362–363), 18136 (p. 364–365), 18203 (p. 365); Definition 13.11 (line 18026, p. 361) and Definition 13.13 (line 18214, p. 365). What each of the eight Comparisons says of the manuscript is there: the weak norm with p ∈ (2, 3) divided by a power of the number of columns; r columns as a unit with scores divided by a and masses by m; equal bins with a uniform offset and a midpoint concavity gap; the threshold θ ∈ (0.3, 0.7), the Serre quotient and the map (x, y, z) ↦ x + y − z; the threshold in [c/3, 2c/3] or [−2c/3, −c/3]; the sector with its weight and the normalisation to mass one. 1 of 22 into OAI26lib: Fields.lean, `Equipped.fields` (OAI26lib lines 23–26), whose term is the route of 6.20.
- Library names at the pins: `IsModularLattice.sup_inf_le_assoc_of_le` and the `IsModularLattice αᵒᵈ` instance (`Mathlib/Order/ModularLattice.lean`), `Prod.instLattice` (`Mathlib/Order/Lattice.lean`), `Equiv.Perm.extendDomain` (`Mathlib/Logic/Equiv/Basic.lean`), `Antisymmetrization` and `toAntisymmetrization` (`Mathlib/Order/Antisymmetrization.lean`), `TauCeti.ConvexSubgroup` (a subgroup of a partially ordered group with order-connected carrier), `TauCeti.ConvexSubgroup.quotientLinearOrder` and `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`).
- Sibling citations checked: 313 citations of sections resolved to headings, 39 rows above; the layout of the suppliers' layers in the Conventions (line 33) agrees with the headings of all nine suppliers; the constants agree with ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIII.
- The addition: 1.4 is the next free id of Layer 1 of ProjectiveConfigurationTheorems on main; the unit has that layer's form (statement with its Lean name, Checks, *Needs:*, *Route.*), cites no source and derives its statement in its route, has no record line and no gap wording; its declaration is whole, at the end of the file, under the supplier's namespace by full name. 0.21 is stated in this roadmap with the sentence saying where it belongs, its home being a roadmap that is still a pull request. No `gap:` token and no "must provide" anywhere in the package.
- The pull request changes the package folder only (README, Suggested.lean, additions, metadata, two reports).
- Filed text: 20 sections compared, with the paragraphs on scope, statuses, owners, sizes and the two additions (board issue 42166); departures: none. The statuses are carried as filed (every section T1, proved in the collection's Lean development at its locator); the filed addition to ContinuousRankLatticesAndFiltrationsPartIII is carried as 0.21 of this roadmap, as the rule for a supplier that is still a pull request asks; the filed citation "the addition written in HLC-III §8" follows that text to the id it has now, HyperfiniteLengthCategoriesPartIII §0.21; the end goal of the filed "Why it matters" is the Summary's first paragraph, in the README's words. No row `corrected:` exists in the reports of the earlier rounds.

## Beyond the filed text, as found

Layer 0 with 0.22 (the stop lemma over any linearly ordered field, 4.13(b) kept beside it as its case K = ℝˢ) and the Lean file; the Checks, Examples and convention witnesses; the equality \|f\| = \|l\| + 1 in the Check of 5.19; the supplier citations added in round 1. Each was checked above and is true.

## Not verifiable

- The declaration names given as locators in the files of OAI26lib other than Fields.lean, and with them the filed status "proved in the collection's Lean development" for 1.1–5.19: only Fields.lean is held. The status is carried as filed; the names beyond the filed list are the first question above.
- That the unit's declaration and `Suggested.lean` elaborate: I ran no Lean in this pass. The earlier reports record both elaborations; read by hand, the binders, the precedence of `⊓` over `⊔`, `2 • x` and the identifier `𝓛` type-check.
- The clauses marked "heading" in the table of supplier citations: resolved to their sections in this round, compared clause by clause in round 1.

## Source issues

- none

Source independence: 14 passages compared with 2 sources (the eight Comparisons, the introductions of Layers 4 and 5, the entry on "sector" in the Conventions, the Summary and 1.1(a) with OAI26TSF pp. 352 and 361–365; the route of 6.20 with OAI26lib Fields.lean), none shared beyond a formula-bound phrase of six words; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26TSF §13.2.5, whose four paragraphs meet Layers 2–5 in an order the needs force (3.10 takes the board of 2.7, 4.14 the grounding of 3.10, 5.16 the pivot of 4.14), with Layer 1 drawn out of the second paragraph and Layers 0 and 6 without counterpart: independent; of OAI26lib only Fields.lean was read, so its file tree was not compared.

Research link: 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the Summary says feeds the collection's assemblies on Tate–Shafarevich groups and elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

## For the human reviewers

- Licence: both sources are the repository openai/math at commit 25d68c0, recorded in `sources.toml` as an author's page; the filed text reports an Apache-2.0 licence file with an unfilled copyright placeholder and no copyright line in the Lean files.
- Licence: `Trio` and `stop_of_fano` in `Suggested.lean` restate, for any ordered field, what the README attributes to Trio and stop in OAI26lib Reef/Trio.lean; that file is not held, so names and binders were not compared.
- Not tested: OAI26lib has the largest share of the locators (22 of 31) and only Fields.lean of it was read; wording and arrangement were not compared with its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad6b828da12577908906c39db6b6844d2b6a6d87", "job": "RT-ExtractionOfGaussianFlagsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
