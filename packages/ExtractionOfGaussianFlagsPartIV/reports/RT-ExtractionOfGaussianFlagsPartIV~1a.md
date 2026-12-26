<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46627#issuecomment-8096976625 -->
Red team round 1 pass a (claude) of c5d8d67

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources (the eight Comparisons and five routes with OAI26TSF pp. 352, 361–365; 6.20 with Fields.lean), none shared beyond forced formulas; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26TSF §13.2.5, whose paragraphs meet Layers 2–5 in an order the needs lines force (2.7 → 3.10 → 4.14 → 5.16): independent; the file tree of OAI26lib beyond Fields.lean was not read.

**Research link:** 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the Summary says feeds the collection's assemblies on Tate–Shafarevich groups and elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) "Small at a scale" is used in the hypotheses of the headline and in five sections, and the section that defines it, HyperfiniteLengthCategoriesPartII §2.7(d), is cited nowhere in the roadmap

   An implementer who meets "a type small at locTier" (the Summary; the hypothesis on A in 2.2, line 185; (S3), line 51; shifts × rows "small at ledgerD and at G" in the route of 3.9(c), line 383; K "small at ledgerD and at G" in 5.17(a), line 590; U in 5.18(c), line 613; U and A in 5.19(a), line 635) finds no section to open for the definition, and (S3) is the fact every size argument of Layers 2–5 rests on. The filed text names the owner: its paragraph "Owned elsewhere; notation" (board issue 42166) lists, under HyperfiniteLengthCategoriesPartII, "small types (§7(d))" beside the sections for ≼_g, scales, R_G, maxima, averages and the constants. The package carries the other six of these citations (§§1.1, 1.2, 2.6, 3.8, 4.12 and 5.14) and drops this one: the string "HyperfiniteLengthCategoriesPartII §2.7" occurs nowhere in `packages/ExtractionOfGaussianFlagsPartIV/README.md`, in no Dependencies paragraph, and not in the list "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII" (line 735) or in the Scope list (line 707). The section exists and states what is used: `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, 2.7 "Legal residue families; small types", clause (d): I is small at G if I is internally finite and |I|ₕ is moderate. With that definition (S3) reads as intended (|A|ₕ locTier-moderate is SlackS_700000000-moderate, hence G-moderate for ledgerD ≤ G), and Produces of ExtractionOfGaussianFlags §2.7(b), which says "internally finite U with |U|ₕ locTier-moderate", is the same hypothesis as "U small at locTier" in 5.19. ExtractionOfGaussianFlags cites the same clause for the same purpose (its Conventions, fact (C4)).

   Smallest repair: cite it. In (S3), after "A type small at locTier", add "(HyperfiniteLengthCategoriesPartII §2.7(d))"; add §2.7 to the entry of 2.2 in the Dependencies of Layer 2, of 3.9 in those of Layer 3, and of 5.17, 5.18 and 5.19 in those of Layer 5; add "§2.7 (small types, §2.7(d))" to the list under "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII" and "small types" to the Scope line for that roadmap.

One finding (P2), two small corrections, four format notes. The mathematics of all 22 sections, of the two Lean theorems and of the unit added to ProjectiveConfigurationTheorems was recomputed and stands; the finding is a notion used throughout whose owning section is cited nowhere, a citation the filed text has.

## C01 — The docstring of `exists_valuationQuotient` names clauses (a)–(b) of the real case where the README names (a)–(c)

The README (0.21, line 89, and 4.12, Classification) says that for Λ = ℝ and N = 0 the statement is ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c) without the clauses on the metric and on completeness; the docstring in `packages/ExtractionOfGaussianFlagsPartIV/Suggested.lean` (line 67) says §3.3(a)–(b). The Lean statement includes the strict increase of the induced valuation, which is part of §3.3(c) there (the descent of val to a positive valuation), so the README is right. Write "(a)–(c), without its clauses on the metric and on completeness" in the docstring.

## C02 — The *Needs:* line of 4.11 cites the added section by its layer and a description, while every other place cites it as §1.4

At line 441 a reader cannot tell which unit of Layer 1 of ProjectiveConfigurationTheorems is meant without the Dependencies paragraph (line 538), the route, the Scope and the contracts, which all say §1.4; and a later change of that id would be followed in those four places and not on the line that states the need. The unit carries the id 1.4 (`additions.json`; 1.3 is the last unit of that layer on main and no line of that README mentions 1.4). Write "ProjectiveConfigurationTheorems §1.4" on the *Needs:* line too.

## N01 — The *Needs:* lines name eight supplier roadmaps without section ids

Sections 1.1–6.20 say "the sections of … that the Dependencies of this layer list for this section"; the ids are in the Dependencies paragraphs, which I checked against each line (they cover every section a route or a statement cites, the item of R01 aside). When those suppliers have texts the section check can read, the ids belong on the *Needs:* lines, with the roadmap's full name and a section sign each.

## N02 — Two sentences describe the addition as an act

"ProjectiveConfigurationTheorems receives the lattice form of Fano's theorem" (Summary, line 12) and "the section ProjectiveConfigurationTheorems §1.4 that this roadmap adds to that roadmap" (module docstring of `Suggested.lean`, lines 35–36) will be out of date once both are on main. "ProjectiveConfigurationTheorems §1.4 states the lattice form …" says the same timelessly.

## N03 — The unit added to ProjectiveConfigurationTheorems uses 1.3 in a Check and does not list it

The third Check of `additions/lattice-form-of-fano.md` rests on 1.3 (the diagonal points are not collinear); its *Needs:* line lists Mathlib only. That roadmap's units list what they rest on; "1.3 (for the Checks only)" would match.

## N04 — The supplier contract for ProjectiveConfigurationTheorems repeats the whole unit

The entry at line 759 restates the statement, the route and the three Checks of §1.4, so the text exists twice and can drift. The statement and what 4.11 uses of it would suffice; offered, not required. Likewise "C is a length category at G" (Standing data, line 34) names its owner only in the Scope list, by roadmap; HyperfiniteLengthCategoriesPartIII §2.4 could be named there.

## Declarations and targets: the running table

| declaration or target | context | README side | Lean side | result |
| --- | --- | --- | --- | --- |
| `exists_valuationQuotient` (0.21) | no section variables; `{L : Type u} {Λ : Type v} [Lattice L] [AddCommGroup Λ] [LinearOrder Λ] [IsOrderedAddMonoid Λ]`, `N : AddSubgroup Λ`, `(N : Set Λ).OrdConnected` | lattice L, linearly ordered abelian group Λ, convex N, val with (V1), (V2); (ii), strict increase of (iii), modularity | same hypotheses; `∃ Q : Type u`, a `LatticeHom`, surjective, three clauses and `IsModularLattice Q`; elaborated type has every binder | agree; C01 on the docstring |
| `Trio` | none | Bool³ | `Bool × Bool × Bool`, real body | agree |
| `IsFormBasis` | none | (x, y, z) injective on Trio | `Function.Injective fun p => (x p, y p, z p)`, real body | agree |
| `stop_of_fano` (0.22) | `[Field K] [LinearOrder K] [IsStrictOrderedRing K] [Lattice L] [IsModularLattice L] [OrderBot L]` | K linearly ordered field, L modular with ⊥, Fano for all quadruples, Φ antitone, (xor), (ind) | same; ⊓ binds tighter than ⊔, so the Fano hypothesis parses as the README's; conclusion at `fun p => xor (xor p.1 p.2.1) p.2.2` and `8 / 10` | agree |
| `TauCetiRoadmap.ProjectiveConfigurationTheorems.fano_le_of_halving` (addition) | appended after the namespace of the supplier's file, full name, `{M : Type*} [AddCommGroup M]` | set 𝓛 of subgroups closed under ∩, + and halving; two inclusions | `Set (AddSubgroup M)` closed under ⊓, ⊔, `2 • x ∈ S → x ∈ S`; conjunction of the two inequalities | agree |
| 1.1–6.20 (20 sections) | README only | — | named in the module docstring as not statable (carriers of the HyperfiniteLengthCategories family) | consistent with the pins: no such carrier in Mathlib or Tau Ceti |

Headline theorems: 5.19(b) and 6.20 (not statable, named with the missing carriers), 0.21 and 0.22 (stated), the lattice form of Fano's theorem (stated in the supplier's file through the addition). No statable headline is absent; none of the four declarations is padding (none follows by one tactic or one library lemma: the modular step 4.13(a), which does, is kept out of the Lean file).

## The adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.21(i) transitivity, monotonicity of ⊔, ⊓ | Λ = ℤ, N = 2ℤ, chain with val 0, 1, 2, 3 | rel(c, a) = 2 ∈ N, rel(a, b) = 0, rel(c, b) = 1 ∉ N | fails without convexity, as the Check says; with convexity 0 ≤ rel(a, c) ≤ rel(a, b) + rel(b, c) ∈ N |
| 0.21(ii) q(a) = q(b) ⟺ val(a ⊔ b) − val(a ⊓ b) ∈ N | general | rel(a, b) + rel(b, a) = val a + val b − 2 val(a ⊓ b) = val(a ⊔ b) − val(a ⊓ b) by (V1) | holds |
| 0.21(iii) and the third Lean clause | Λ = ℝ × ℝ lexicographic, N = 0 × ℝ, val (0,0), (0,1), (1,0) | rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N; val b − val a = (1, −1) > 0, ∉ N | two-element chain, strict; general: val b − val a = rel(b, a) − rel(a, b) with rel(b, a) ∉ N above every element of N |
| 0.21 degenerate | L empty; N = Λ; N = 0 with val constant; lines of K² with dim | Q empty; Q a point, third clause vacuous; Q a point; rel(ℓ₁, ℓ₂) = 1, q injective | holds |
| `OrdConnected` = convex | subgroup N | x ≤ z ≤ y with x, y ∈ N gives 0 ≤ z − x ≤ y − x ∈ N | equivalent |
| 0.22 route | the seven bases named | (e₁, e₂₃, e₂): e₁ ⊕ e₂₃ = e₁₂₃; (e₂₃, e₁₃, e₁₂₃): e₂₃ ⊕ e₁₃ = e₁₂, and e₁ = e₁₂₃ ⊕ e₂₃, e₂ = e₁₂₃ ⊕ e₁₃; 2·3/10 + 1/20 = 13/20 ≤ 8/10; 2/10 + 1/20 = 1/4 ≤ 3/10 | each step holds; conclusion follows from (ind) at (e₁₂₃, e₂₃, e₁₃) |
| 0.22 without Fano | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂w | (xor): x ⊕ y ∈ span; (ind): x ∉ {0, y, z, y ⊕ z} for a bijection; Φ(e₁₂₃) ≠ 0 | hypothesis needed |
| 0.22 non-vacuous | ℚ^256, lines u_w for t < 1/4 | 2s + 1/20 ≥ 1/4 for s ≥ 1/10, so the left of (xor) is 0; Φ(e₁, 1/10) ≠ 0 | model with Φ ≠ ⊥ |
| bases | (e₁₂, e₁₃, e₂₃); count | sum 0, four values; 8! = 40320 | as stated |
| Fano addition, first inclusion | x = a + b + d | (x − a) + (x − b) + (x − d) = 3x − x = 2x | holds after halving |
| Fano addition, dual | x = a + v = b + w = d + z | y = 2x − a − b − d = w + z − a = v + z − b = v + w − d | y ∈ A ∩ B ∩ D, 2x ∈ X + A ∩ B ∩ D |
| Fano addition, controls | 𝔽₂³ and ℤ³, coordinate lines and (1,1,1); coordinate planes over 𝔽₂ and ℚ | meets spanned by (0,1,1), (1,0,1), (1,1,0), sum = even coordinate sum, 3 odd; planes x₂ = x₃ etc. meet in the line of (1,1,1), coordinate sum 3 = 1 in 𝔽₂; over ℚ they meet in 0 | both fail without halving, hold over ℚ |
| 1.1(a) | three lines in a plane | bend = 1/2 − 0 = 1/2; d(mid, Z)² = 1/2; 1/2 + 1 = 3/2 = (2 + 2)/2 − 2/4; quadGap = 8 − 2 − 0 = 6 ≥ 2 | holds; 4·bend ≤ quadGap rederived from the two CN inequalities |
| 2.2(c) | u = 1, r = 1/2; r < 0 | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); 1 ≤ 1/2 + 1/2; (u − r)² + (u + r)² = 2u² + 2r² for every sign of r | holds |
| 2.2(d) | sizes | 2^60·β^1500·Slack_700000001·β² ≤ β^1504 ≤ Slack_695000000 | holds; constants agree with the suppliers' tables |
| 2.3 | n ↦ n², n = 4; exponent idx^600000000 | 10^6 > 16; 4^10 = 1048576 ≥ 10^6 > 4^9; log₂ flex(β) ≈ Qbits_510000000/idx^100000000 | as the Checks say; Qbits_i = 2^(idx^(i+1)), Slackbits_i = ⌊Qbits_K/idx^i⌋ in the supplier |
| 2.4(c) | i in the deck, n = 0 | echo({i}, 1) ≥ r·dim V/(2·10^6) − r·dim V/Q_0² ≥ r·dim V/(4·10^6); share ≥ 1/8; c₀ = 8·16·10^12; n = 0 gives |S| + 1 ≤ c₀·2^200/Q_0² < 1 | holds |
| 2.5(b) | n = 5, n = 3, n′ = n·Q_(i+1) | ≤ 5; 3Q_0 + 1 ≤ 4 + 3Q_0; ((n + 1)/(n·Q_(i+1)))² ≤ 4/Q_(i+1)² | holds |
| 2.7 | sizes | Slack_700000001·β²·\|A\| ≤ β³; (extent + 1)·\|f\| ≤ 2β³ ≤ β^100 | holds |
| 3.8, 3.10, 5.16 | Ridge at (water, 509999960), (water, 509999990), (wave, 509999930) | Q_509999962 water-moderate; Q_509999992 not; Q_509999932 wave-moderate | as stated |
| 3.10 Loud | identity of 2.2(c) at r = 1 for Y and X | ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(ex_X(1) − 2B) | holds |
| 4.12(b) | const_(1/2) at 1 and 1/4; const_(3/8) twice at s = 3/8 and 1/2 | cuts ⊥/⊤; ⊤/⊤; join bound holds at 2s ≤ t, fails at 2s = 1 > 3/4 with Lk(⊤, ⊥) = 1 | as stated; the four atom arguments rechecked, both components |
| 4.12(c) | Quiet ⟹ the two mark relations | lk(X_strip, Y_(−strip)) in bottomHit, lk(Y_strip, X_(−strip)) in topHit; dim(X_strip ⊓ Y_strip) in topHit, lk(⊤, ·) in bottomHit | holds |
| 4.14 | thresholds | 2s + 9·strip = 0.209 ≤ 0.25 at s = 1/10; 0.1 − 0.004 = 0.096 ≥ 0.001; 9/10 − strip ≥ 8/10; 1 − strip > 9/10 | chains valid for all s ≥ 1/10, t ≥ 2s + 1/20 |
| 5.15(a) | constants | (0.000999)² ≈ 9.98·10^(−7) ≥ 10^(−8); (0.000098)² ≈ 9.6·10^(−9) ≥ 10^(−10); both hits lie where y ≥ l (plus) or y < l (minus) and \|x\| ≥ strip | holds |
| 5.18 | tails at i = 509999990; signal | grain² = 1/Q_509999970² is wave-tiny, not water-tiny; not pebble-tiny ⟹ not locPrice-tiny | as stated; every clause of a located cube (ExtractionOfGaussianFlags §2.7(a)) matched to a clause of 5.18(b) |
| 5.19 | \|f\| | push injective on l (one point of on), braid moves a bit at a new point | equality as the Check says |
| 6.20 | Fields | ledgerD ≤ G, G < H ⟹ G ≤ H; the library's term is the five-component tuple (OAI26lib line 26) | holds |

## Supplier citations

Suppliers that are packages on the board without a text on main or in an open pull request were read at `packages/<Name>/design/README.md`; ContinuousRankLatticesAndFiltrationsPartIII and SamplingFromExpandingNets at the heads of their open pull requests; ProjectiveConfigurationTheorems on main. "Clause" means the cited clause was opened and compared; "subject" that the section's heading and opening were read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1 and 3.2 | yes | yes (clause: 2.1(b)–(d), (h); 3.1(a); 3.2) | stated there for real values; read in Λ by the next row |
| 0.21 | HyperfiniteLengthCategoriesPartIII §0.21 | yes | yes (clause): reads §§2.1, 3.1(a)–(b), 3.2 in an ordered abelian group, and says it does not cover §3.3 | |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes (clause (d)) | |
| 1.1 | HyperfiniteLengthCategoriesPartIV §§1.4, 2.5, 2.6, 2.7, 3.9, 3.10 | yes | yes (clause: 1.4(d), 2.5(f), 2.6(b), 3.10(c)–(d); subject: 2.7, 3.9) | |
| 1.1 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.13, 4.14, 4.15, 4.16 | yes | yes (clause: 3.10(b), 4.13(b), 4.14(c)–(d), 4.15(b)–(d), 4.16(a), (c)) | |
| 2.2 | HyperfiniteLengthCategories §§3.6, 3.8, 4.9 | yes | subject | |
| 2.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12, 5.14 | yes | yes (clause: 1.1(a), 1.2(d), 2.6(a), 5.14(b)–(d)) | §2.7(d) is missing: R01 |
| 2.2 | HyperfiniteLengthCategoriesPartIV §§1.2 and 3.9 | yes | subject | |
| 2.2 | HyperfiniteLengthCategoriesPartVI §§2.5, 2.7, 3.10, 4.13 | yes | yes (clause: 2.5(d), 2.7(a) with the triangle inequality of tail, 4.13(d)–(e)) | |
| 2.2 | ExtractionOfGaussianFlagsPartIII §§1.1 and 2.9 | yes | yes (1.1(b): \|Row\|ₕ = 2^60·cols^15) | |
| 2.2 | ExtractionOfGaussianFlags §2.7 | yes | yes (rowCap in Produces) | |
| 2.3 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §5.14 | yes | yes (5.14(b), (d) clause; 2.5 subject) | |
| 2.4 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.12, 5.14 | yes | yes (3.8(e) clause) | |
| 2.4 | ExtractionOfGaussianFlagsPartIII §§1.1, 2.11, 2.17 | yes | yes (clause: 2.17 raw cubes, signal r/10⁶, growth 2^100, μ; 2.17(c) with the hypotheses of 2.4(b)) | |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15; ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes (clause: 4.15(c), 2.5(c)) | |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§2.7, 3.10, 4.13 | yes | yes (2.7(a) scaling of tail; 4.13(a)) | |
| 2.5 | ExtractionOfGaussianFlagsPartIII §§1.4, 2.15, 2.17 | yes | yes (clause: ren = align∘sew in 1.4; 2.15(a)) | |
| 2.6 | HyperfiniteLengthCategories §§2.5 and 3.6; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes (4.13(e): pure) | |
| 2.6 | SamplingFromExpandingNets §1.2 | yes | yes (clause (a), balanced maps) | |
| 2.6 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | yes (focused, local) | |
| 2.7 | ExtractionOfGaussianFlagsPartIII §§1.1, 1.8, 2.11, 2.17; ExtractionOfGaussianFlags §2.4 | yes | yes (2.11 the deck; 1.8 subject) | |
| 3.8 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 5.14; HyperfiniteLengthCategoriesPartIV §§2.7 and 3.11; HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes (clause: 2.6(b), 3.11(c), 4.13(d)) | |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13, 4.15, 4.16; ExtractionOfGaussianFlags §2.4 | yes | yes (clause: 4.17(d), 4.11(b), 4.15(a)–(c), 4.16(a), 2.4(b)) | |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14, 4.15 | yes | yes (clause: 3.9(b), 3.13(a); subject: 4.15) | |
| 4.11 | ExtractionOfGaussianFlags §2.4 | yes | yes | |
| 4.11 | ProjectiveConfigurationTheorems Layer 1 (the section on the lattice form of Fano's theorem), §1.4 in the Dependencies | the unit this package adds | yes | C02 |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 4.12; HyperfiniteLengthCategoriesPartIII §§2.8, 3.9, 3.14; HyperfiniteLengthCategoriesPartIV §§1.2, 1.4, 3.9 | yes | yes (clause: 1.2(d), 2.6(a), 3.9(c)) | |
| 4.13 | HyperfiniteLengthCategories §§2.5 and 3.7; HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes (3.7: ℝˢ an ordered subfield of germs with a linear order) | |
| 4.14 | HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes (clause 4.13(c)) | |
| 5.15 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartIV §3.9; HyperfiniteLengthCategoriesPartVI §§4.13, 4.14, 4.15, 4.16 | yes | yes (clause: 4.14(a), 4.15(b)–(c)) | |
| 5.17 | ExtractionOfGaussianFlagsPartIII §§1.1 and 2.16; HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13, 4.14; ExtractionOfGaussianFlags §2.4 | yes | yes (clause: 2.16(a), 1.1(a)) | |
| 5.18 | ExtractionOfGaussianFlagsPartIII §2.10; ExtractionOfGaussianFlags §2.7 | yes | yes (clause: the inequality with t > 0 in the opening of 2.10; 2.7(a)) | |
| 5.19 | HyperfiniteLengthCategories §2.5; ExtractionOfGaussianFlags §§2.5 and 2.7; ExtractionOfGaussianFlagsPartII §4.15 | yes | yes (clause: 2.7(b), 2.5(c)) | |
| 6.20 | ExtractionOfGaussianFlags §§2.4, 2.5, 2.7; ExtractionOfGaussianFlagsPartII §§3.11, 4.15, 5.26 | yes | yes (clause: 2.7(f), 3.11(b), 4.15(d), 5.26(c)) | |

Direction: the dependency check printed `depcheck: 152 roadmaps, 808 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The section check printed `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all empty), reading ContinuousRankLatticesAndFiltrationsPartIII and SamplingFromExpandingNets at the heads of their open pull requests.

## Verified sound

- Declarations read: 4 of `Suggested.lean` and 1 of the addition; each elaborated type compared with its README statement (table above).
- Targets read: 22 sections (0.21, 0.22, 1.1, 2.2–2.7, 3.8–3.10, 4.11–4.14, 5.15–5.19, 6.20) and the added unit 1.4, every line.
- Checks tested: 42 Checks and 3 convention witnesses of the README and 3 Checks of the added unit, each recomputed; none false, none vacuous.
- Locators verified: 9 of 9 into OAI26TSF (Theorem 13.5 at line 17455 on printed p. 350; §13.2 at line 17534, p. 352, with its five steps; §13.2.5 at line 18018, p. 361; the four paragraph titles at lines 18019, 18069, 18136, 18203 on pp. 361, 362, 364, 365; Definitions 13.11 and 13.13 at lines 18026 and 18214), and what each Comparison says of them; 1 of 22 into OAI26lib (Fields.lean, Equipped.fields, lines 23–26).
- Library names at the pins: `IsModularLattice.sup_inf_le_assoc_of_le` and the `OrderDual` instance (`Mathlib/Order/ModularLattice.lean`), `Prod.instLattice` (`Mathlib/Order/Lattice.lean`; no modular instance on products in Mathlib, as the contract says), `Equiv.Perm.extendDomain` (`Mathlib/Logic/Equiv/Basic.lean`), `Antisymmetrization` and `toAntisymmetrization`, `AddSubgroup.mem_sup` (commutative case), `TauCeti.ConvexSubgroup`, `TauCeti.ConvexSubgroup.quotientLinearOrder`, `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid` (multiplicative, for a commutative linearly ordered group). No Fano inequality, no quotient of a lattice by a valuation and no lattice structure on `Antisymmetrization` in either library; the four names and `fano_le_of_halving` occur in no roadmap on main or in an open pull request.
- Sibling citations checked: 34 rows above; the layout of the suppliers' sections in the Conventions (line 33) agrees with all nine suppliers' headings; the constants (ledgerD = QS_510000000, locPrice, locTier, rowCap = Slack_695000000, β = Slack_700000000, cols, short, μ) agree with the tables of ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIII.
- The addition: 1.4 is the next free id of Layer 1 of ProjectiveConfigurationTheorems on main, after its last unit 1.3; the unit has that layer's form (statement, Checks, *Needs:*, *Route.*), cites no source and derives its statement in its route; no gap wording; 0.21 is stated here with the sentence saying where it belongs, its home being a roadmap that is still a pull request.
- The change of the pull request is the package folder only (README, Suggested.lean, additions, metadata, report).
- Filed text: 20 sections compared, with the paragraphs on scope, statuses, owners and sizes; departures: R01.

## Beyond the filed text, as found

Layer 0 with 0.22 (the stop lemma over any linearly ordered field) and the Lean file; the filed addition to ContinuousRankLatticesAndFiltrationsPartIII stated here as 0.21; the Checks, Examples and convention witnesses; the equality |f| = |l| + 1 in the Check of 5.19. Each was checked above and is true.

## Not verifiable

- The declaration names given as locators in the files of OAI26lib other than Fields.lean, and with them the status "proved in the collection's Lean development" of 1.1–5.19: only Fields.lean is held; the status is carried as filed.
- That the unit's declaration elaborates when appended to the supplier's file: no Lean was run in this pass. Read by hand, its binders, the precedence of ⊓ over ⊔ and `2 • x` type-check, and the name is new.
- The clauses marked "subject" in the table.

## Source issues

- none

Source independence: 14 passages compared with 2 sources (the eight Comparisons and five routes with OAI26TSF pp. 352, 361–365; 6.20 with Fields.lean), none shared beyond forced formulas; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26TSF §13.2.5, whose paragraphs meet Layers 2–5 in an order the needs lines force (2.7 → 3.10 → 4.14 → 5.16): independent; the file tree of OAI26lib beyond Fields.lean was not read.

Research link: 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the Summary says feeds the collection's assemblies on Tate–Shafarevich groups and elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

## For the human reviewers

- Licence: both sources are the repository openai/math at commit 25d68c0, recorded in `sources.toml` as an author's page; the filed text reports an Apache-2.0 licence file with an unfilled copyright placeholder and no copyright line in the Lean files.
- Licence: `Trio` and `stop_of_fano` in `Suggested.lean` restate, for any ordered field, what the README attributes to Trio and stop in OAI26lib Reef/Trio.lean; that file was not held, so names and binders were not compared.
- Not tested: OAI26lib has the largest share of the locators (22 of 31) and only Fields.lean of it was read; wording and arrangement were not compared with its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5d8d67ff3134d7737bee26f5033736e50ffd68a", "job": "RT-ExtractionOfGaussianFlagsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
