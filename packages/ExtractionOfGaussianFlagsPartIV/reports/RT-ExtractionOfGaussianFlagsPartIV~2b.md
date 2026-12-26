<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46627#issuecomment-8099580585 -->
Red team round 2 pass b (claude) of ad6b828

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (the eight Comparison paragraphs with OAI26TSF pp. 352 and 361–365; the statements of 0.22, 2.2, 3.8, 4.11, 4.12, 5.15, 5.19 and 6.20 with the library files named at their locators), none shared beyond a run of seven words in the description of Definition 13.13 and what a definition forces; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26lib (a tree of 34 files, no chapters) and with OAI26TSF §13.2.5: independent. Sections 1.1–6.20 meet the library's file groups one to one, as the filed text fixes them, in the order the needs force (1.1 → 3.8 → 3.9 → 3.10; 2.2, 2.3 → 2.4 → 2.5 → 2.7; 4.11 → 4.12 → 4.14; 5.15 → 5.16; 5.17 → 5.18 → 5.19 → 6.20); the six layers and Layer 0 are the roadmap's own.

**Research link:** Layers 1–6 prove the first half of the extraction theorem for Gaussian flags (OpenAI, 2026, OAI26TSF Theorem 13.5), which that collection's formal proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups apply; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README's Summary and OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for 5.19(b) and 6.20, carried by the OpenAI collection (Reef/Produce.lean, Fields.lean, read; unrefereed). Field: mathematics. No cited author is the pull request's author. 0.21, 0.22 and the Fano unit generalise cases that development proves, by routes written here.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 16 passages compared with 2 sources (the eight Comparison paragraphs with OAI26TSF pp. 352 and 361–365; the statements of 0.22, 2.2, 3.8, 4.11, 4.12, 5.15, 5.19 and 6.20 with the library files named at their locators), none shared beyond a run of seven words in the description of Definition 13.13 and what a definition forces; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26lib (a tree of 34 files, no chapters) and with OAI26TSF §13.2.5: independent. Sections 1.1–6.20 meet the library's file groups one to one, as the filed text fixes them, in the order the needs force (1.1 → 3.8 → 3.9 → 3.10; 2.2, 2.3 → 2.4 → 2.5 → 2.7; 4.11 → 4.12 → 4.14; 5.15 → 5.16; 5.17 → 5.18 → 5.19 → 6.20); the six layers and Layer 0 are the roadmap's own.

Research link: Layers 1–6 prove the first half of the extraction theorem for Gaussian flags (OpenAI, 2026, OAI26TSF Theorem 13.5), which that collection's formal proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups apply; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README's Summary and OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for 5.19(b) and 6.20, carried by the OpenAI collection (Reef/Produce.lean, Fields.lean, read; unrefereed). Field: mathematics. No cited author is the pull request's author. 0.21, 0.22 and the Fano unit generalise cases that development proves, by routes written here.

No finding (P1 or P2). Two small corrections and two format notes, none blocking. Every finding
and correction of round 1 is repaired at this head or settled with a reason that holds. This round
read all 34 library files behind the locators (round 1 had read 1 and 8 of them), and compared the
README's statements with the declarations there; the one difference found is C01.

## Earlier findings at this head

| round 1 item | state | witness at this head |
| --- | --- | --- |
| pass a F01 (P2): "small at a scale" had no citation | repaired | (S3), line 51: "A type small at locTier (HyperfiniteLengthCategoriesPartII §2.7(d): an internally finite type I with \|I\|ₕ locTier-moderate)"; §2.7 is in the Dependencies of 2.2, 2.7, 3.8, 3.9, 5.17, 5.18 and 5.19, in the contract list ("§2.7 (small types, §2.7(d))", line 735) and in the Scope line ("small types", line 707). The cited clause reads, in the design of that roadmap, "I is small at G if I is internally finite and \|I\|ₕ is moderate". |
| pass a C01, pass b N03: docstring named §3.3(a)–(b) | repaired | `Suggested.lean` lines 65–67: "§3.3(a)–(c), without its clauses on the metric and on completeness", as 0.21 (line 89) says. §3.3(c) at the head of that roadmap's pull request holds the descent to a positive valuation. |
| pass a C02, pass b C01: the *Needs:* line of 4.11 cites a layer | settled, reason holds | line 441 is unchanged. ProjectiveConfigurationTheorems on main ends its Layer 1 with `### 1.3` (its README, line 181), so a signed §1.4 on that line resolves only once the unit is applied; the route, the Dependencies (line 538), the Scope (line 699) and the contracts (line 759) cite §1.4. |
| pass a N01: *Needs:* lines name eight suppliers without ids | settled, reason holds | the eight roadmaps are neither on main nor open pull requests; the Dependencies paragraphs carry every id with a sign, and each *Needs:* line names exactly the roadmaps its Dependencies entry lists (checked for all 22 sections). |
| pass a N02, pass b N01: two sentences described the addition as an act | repaired | Summary, line 12: "ProjectiveConfigurationTheorems states the lattice form of Fano's theorem"; module docstring, lines 34–36: "is ProjectiveConfigurationTheorems §1.4, whose companion file carries its signature". |
| pass b C02, pass a N03: sections missing from four *Needs:* lines and from the unit | repaired | 5.15 lists 4.12 (line 556), 4.14 lists 4.11 (line 521), 5.19 lists 4.13 (line 642), 2.7 names ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII (line 328) with §§2.4, 2.5 and 4.15 in the Dependencies; 3.9 lists 3.8, 3.10 cites ExtractionOfGaussianFlags §2.4; the unit: "1.3 (for the Checks only)". No new line points forward. |
| pass a N04: the contract repeated the whole unit | repaired | line 759 keeps the statement, its use in 4.11(b) and its Lean form; Standing data cites HyperfiniteLengthCategoriesPartIII §2.4. |
| pass b C03: the Layer 5 example | repaired | line 654: "on a type U with \|U\|ₕ locPrice-moderate: X(S, x) = const_(λ·\|S\|ₕ)". Recomputed: quadGap of constants x, y, z, w is (x − y + z − w)², 0 on rectangles; signal λ²; growth at S = U is λ⁴\|U\|⁴ against (\|U\| + 1)³; tails 0 since \|λ\|\|S\| < Q_101. |
| pass b N02: leakage cited at the section on zones | repaired | line 34: "the leakage of subobjects of HyperfiniteLengthCategoriesPartIII §3.9(c), equal to that of their zones (its §2.7)"; §3.9(c) there: "D(U, V) = dim U − dim(U ⊓ V), which equals D of the zones". See N01 for the shorthand this sentence introduced. |

No repair introduced an error: the statements of 1.1–6.20, 0.21, 0.22 and of the unit are unchanged,
and the two docstrings changed agree with the README.

## C01 — The menu of 5.19(a) is stated more sharply than the declaration at its locator states it

A reader who opens the locator of 5.19 to find 5.19(a) meets a weaker conclusion, although the
Conventions (line 72) say that every numbered statement of 1.1–6.20 has a declaration with a closed
term there. 5.19(a) (line 635) gives the menu as f = {braid} ∪ push(w, l) with |f|ₕ ≤ |l|ₕ + 1. The
declaration augment of Reef/Produce.lean concludes the existence of a menu f with |f|ₕ
locTier-moderate, braid ∈ f and push(w, σ) ∈ f for every σ ∈ l (OAI26lib, Reef/Produce.lean, the
statement of augment); the set {braid} ∪ push(w, l) and the bound |l|ₕ + 1 occur inside its proof,
as the witness it builds. The sharper form is true (it is that witness) and 5.19(b) uses only the
weaker one, so nothing stated is wrong. The README already marks such a difference once, in 1.1(a)
("the library states the case trim Z of (b)"). The same half sentence here would do: "the library
states that f is of locTier-moderate size and contains braid and every push(w, σ); its proof builds
this f". The other statements I compared with their declarations agree clause by clause (list under
Verified sound).

## C02 — The sections of ExtractionOfGaussianFlagsPartVI that the filed text names are cited by the roadmap's name alone

The filed text (board issue 42166, Layer 1 in its scope paragraph, and §20) says where the
consumer uses this roadmap: Part VI §4 applies the grading cost of §1, Part VI §17 composes the
first half with the second half, Part VI §16(c). The README names ExtractionOfGaussianFlagsPartVI
in the same three places without a section (1.1, Classification, line 157; 6.20, line 668;
Downstream consumers, line 688), so a reader cannot go from 6.20 to the statement that completes
it. That roadmap has no text with layer numbers yet, which is why the L.k form is not available;
ExtractionOfGaussianFlags solves the same problem in its 2.8 with the phrase "the section the
family cites as §16(c) of ExtractionOfGaussianFlagsPartVI". The same phrase would carry the filed
locators here: §4 in 1.1 and in the first consumer line, §§16(c) and 17 in 6.20. These are consumer
notes, on no *Needs:* line, so no dependency arises.

## N01 — Three citations of another roadmap are written as a bare section sign

Standing data (line 34) writes "(its §2.7)" for HyperfiniteLengthCategoriesPartIII §2.7, and this roadmap has a section 2.7 of its own (the bundle theorem); (S1) and (S2) (lines 49–50) write "§5.14(b)–(c) there" and "§5.14(d) there". Writing the roadmap's name before each sign removes the ambiguity.

## N02 — ExtractionOfGaussianFlagsPartV and PartVI are spoken of as texts that state and cite

"Stated by other roadmaps and not restated here: … the second half and the composition" (line 706) and "ExtractionOfGaussianFlagsPartV cites it here" (line 697) describe roadmaps that exist on the board as filed targets only, with no design; "planned" (as in "the planned ExtractionOfGaussianFlagsPartVI states …") would say what is the case.

## Declarations and targets: the running table

No declaration lies in a section with variables; every binder is in its own signature. The
elaborated types the worker lists were compared with the README; this pass ran no Lean.

| declaration or target | context and binders | README side | Lean side | result |
| --- | --- | --- | --- | --- |
| `exists_valuationQuotient` (0.21) | `{L : Type u} {Λ : Type v} [Lattice L] [AddCommGroup Λ] [LinearOrder Λ] [IsOrderedAddMonoid Λ]`, `val`, `hV1`, `hV2 : Monotone val`, `N : AddSubgroup Λ`, `hN : (↑N).OrdConnected` | any lattice L, linearly ordered abelian group Λ, convex N (N = 0 allowed), (V1), (V2); (ii), strictness of (iii) in Λ, modularity | `∃ Q : Type u`, a `LatticeHom L Q`, surjective; `q a ≤ q b ↔ val a - val (a ⊓ b) ∈ N`; `q a = q b ↔ val (a ⊔ b) - val (a ⊓ b) ∈ N`; `q a < q b → 0 < val b - val a ∧ val b - val a ∉ N`; `IsModularLattice Q` | same generality; true as typed (rows below) |
| `Trio` | none | Bool³ | `Bool × Bool × Bool` | agree |
| `IsFormBasis` | none | (x, y, z) injective on Trio | `Function.Injective fun p => (x p, y p, z p)` | agree; equals the library's basis (two points with equal values are equal) |
| `stop_of_fano` (0.22) | `{K : Type u} {L : Type v} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Lattice L] [IsModularLattice L] [OrderBot L]` | K a linearly ordered field, L modular with ⊥, Fano on all quadruples, Φ antitone, (xor), (ind) | the same; `1 / 10 ≤ s`, `2 * s + 1 / 20 ≤ t`; conclusion at `fun p => p.1 ^^ p.2.1 ^^ p.2.2` and `8 / 10` | agree; the library's stop is the case K = ℝˢ with the same thresholds 1/10, 3/10, 8/10 |
| `fano_le_of_halving` (the unit added to ProjectiveConfigurationTheorems) | full name after the supplier's namespace; `{M : Type*} [AddCommGroup M]`, `𝓛 : Set (AddSubgroup M)`, closure under `⊓`, `⊔` and `2 • x ∈ S → x ∈ S` | unit 1.4: both inclusions | one conjunction; `X ⊔ A ⊓ B ⊓ D` parses as X ⊔ (A ⊓ B ⊓ D) | agree; true (rows below) |
| 1.1–6.20, 20 sections | README only | — | named in the module docstring as not statable, with the carriers that are missing | consistent with the pins |

Headline theorems: producing located cubes (5.19(b)) and the first half (6.20), not statable and
named with their missing carriers; the valuation quotient (0.21) and the stop lemma (0.22), stated;
the lattice form of Fano's theorem, stated in the unit's file. No statable headline is absent.
Neither theorem follows by one tactic or one library lemma (0.21 needs the congruence argument and
the modular law of the quotient; 0.22 twelve uses of its hypotheses and the Fano inequality); the
two definitions are used by `stop_of_fano`. No padding, no `set_option`, no sorry'd data, `theorem`
throughout.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.21(i), transitivity in a lattice that is not modular | any L with (V1), (V2) | (a ⊓ b) ⊔ (b ⊓ c) ≤ b gives val(a ⊓ b) + val(b ⊓ c) − val(a ⊓ b ⊓ c) ≤ val b, so rel(a, c) ≤ rel(a, b) + rel(b, c) | holds | none |
| 0.21, the third Lean clause | q a < q b | rel(a, b) ∈ N, rel(b, a) ∉ N and ≥ 0, so rel(b, a) exceeds every element of N; val b − val a = rel(b, a) − rel(a, b) > 0, and it is not in N since rel(a, b) is | holds | none |
| 0.21, degenerate | L empty; N = Λ; val constant | Q empty; Q a point and the third clause vacuous; Q a point | holds in each | none |
| 0.21, Check 1 | Λ = ℝ × ℝ lexicographic, N = 0 × ℝ, values (0,0), (0,1), (1,0) | rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N | two classes, v̄ = 0, 1 | none |
| 0.21, Check 2 | Λ = ℤ, N = 2ℤ, values 0, 1, 2, 3 | rel(c, a) = 2, rel(a, b) = 0, rel(c, b) = 1 | not transitive, as stated | none |
| 0.21, the real case | ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c) | (b) there: q(a) ≤ q(b) iff rel(a, b) = 0, q(a) = q(b) iff val(a ⊓ b) = val(a ⊔ b) | 0.21(ii) at N = 0 | none |
| convex subgroup as typed | `TauCeti.ConvexSubgroup` | its one field is `carrier.OrdConnected` | the Lean hypothesis is its additive form | none |
| 0.22, route | l = 1/10, μ = 3/10, h = 8/10 | 2μ + 1/20 = 13/20 ≤ 16/20; 2l + 1/20 = 5/20 ≤ 6/20; e₁ ⊕ e₂₃ = e₁₂₃, e₂₃ ⊕ e₁₃ = e₁₂; the first step at (X, A, D′, S) = (Φ(e₁₂₃, h), Φ(e₁, l), Φ(e₂₃, μ), Φ(e₂, l) ⊔ Φ(e₃, l)) and its two rotations | conclusion from (ind) at (e₁₂₃, e₂₃, e₁₃) | none |
| 0.22, Check 1 | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂·w | x ∉ {0, y, z, y ⊕ z} for a basis; Φ(e₁₂₃, 8/10) ≠ 0 | Fano is needed | none |
| 0.22, Check 3 | ℚ^256, lines for t < 1/4 | 2s + 1/20 ≥ 1/4; 2⁸ = 256 forms | hypotheses hold with Φ ≠ ⊥ | none |
| unit 1.4, both inclusions | x = a + b + d; x = a + v = b + w = d + z | (x − a) + (x − b) + (x − d) = 2x; y = 2x − a − b − d = w + z − a = v + z − b = v + w − d | hold after halving | none |
| unit 1.4, Check 1 | coordinate lines and (1,1,1) in ℤ³ | meets spanned by (0,1,1), (1,0,1), (1,1,0), determinant 2, all of even sum | index 2, contains 2·(1,1,1) only | none |
| 4.11, Check 2 | coordinate planes and x₁ + x₂ + x₃ = 0 | X ⊓ A = ⟨(0,1,1)⟩ over 𝔽₂, ⟨(0,1,−1)⟩ over ℚ; joins x₂ = x₃ and x₂ + x₃ = 0 | meet ⟨(1,1,1)⟩ ⊄ X over 𝔽₂; 0 over ℚ | none |
| 1.1(a), 4·bend ≤ quadGap(X, Z, Y, W) | general | 0 ≤ ½[S/2 − d(X,Y)²/2 − 2·bend] − d(Z,W)²/4, S the four sides | holds | none |
| 1.1(a), clamp | Z = 1_ℓ₃ | bend = ∫ fat(X, Y, Z_t) dt, fat ≥ 0 and 0 at ⊥, ⊤; the cuts of clamp(Z, a, b) are Z_t on (a, b] only; fat(ℓ₃)·1 = 1/2 | holds | none |
| 1.1(b), first bound | the moment estimate for mid, X, Y | left side ≤ bend(X, Y, trim Z) + err·(d₁(mid, 0) + (d₁X + d₁Y)/2) | ≤ bill | none |
| 2.2(c) | u = 1, r = ±1/2; r < 0 in general | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); for r < 0, (u − r)² ≥ u² when u ≥ 0 | holds for both signs of r | none |
| 2.2(d) | sizes | 2^60·β^1500·Slack_700000001·β² ≤ β^1504 ≤ Slack_695000000 | holds by (S2) | none |
| 2.3 | i = 0; n < 4 | Qbits_1/Qbits_0 = 2^(idx(idx − 1)) ≥ 4·idx^800000000; flex(0) = 0 | holds | none |
| 2.4(c) | i in the deck; n = 0 | toe(r)² ≤ val r/Q_0²; echo({i}, 1) ≥ r·dim V/(4·10⁶); share ≥ 1/8; c₀ = 8·16·10¹²; \|S\| + 1 ≤ c₀·2²⁰⁰/Q_0² < 1 | holds; n ≥ 1 | none |
| 2.4(c), last clause | x/dim V ≤ μ | x/echo ≤ √c₀·(β + 1)/β³⁷ ≤ β⁻³⁵ | water-tiny | none |
| 2.5(b) | n = 3; n′ = n·Q_(i+1) | (3Q_0 + 1) ≤ 4 + 3Q_0; κ·radius ≤ flex(Q_(i+1)) ≤ Q_(i+2)/2; ((n + 1)/(nQ_(i+1)))² ≤ 4/Q_(i+1)² | holds | none |
| 2.5(c), loud | \|S′\| = \|S\| | ϖ ≤ 2D + 2ex(zoom(S′), zoom(∅), 1), first term water-small hence QS_0-small | second term not QS_0-small | none |
| 2.7(b), Surf of the bundled board | raw cubes | val dim W ledgerD-moderate and 1 ≤ dim W are clauses of "raw" in ExtractionOfGaussianFlagsPartIII §2.17 | every clause of Surf is met | none |
| 3.8(c) | c₁ = v(ledgerD)(1 + val c)(1 + 1/val m) | (c/m)/c₁ ≤ 1/v(ledgerD) since c ≤ (1 + c)(1 + m); b/v(ledgerD) is T-tiny for b T-moderate, T < ledgerD | brake applies | none |
| 3.8, Ridge | (water, 509999960), (water, 509999990), (wave, 509999930) | Q_509999962 water-moderate; Q_509999992 not; Q_509999932 wave-moderate | holds, fails, holds | none |
| 3.9(a) | each clause of Surf for F∘X, c·m | energies and D are excess at 0, so ≤ c times those of X | Surf(L, f, F∘X, c·m); Smooth and Loud are not claimed and are proved apart in 3.10 | none |
| 3.10, loud | r = 1 | ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(ex_X(1) − 2B) | holds | none |
| 4.12(b), the four mark inequalities | atoms of a joint frame, both components | x ≥ t, y < s ⇒ x − y > strip; x + y ≥ t ≥ 2s ⇒ x ≥ s or y ≥ s, and x, y ≥ −s ⇒ x + y ≥ −t; x ≥ t, x + y < s ⇒ y < −strip; x + y ≥ −s, x < −t ⇒ y > strip | hold, for s of either sign | none |
| 4.12(c) | Quiet ⇒ two mark relations | lk(X_strip, Y_(−strip)) is in bottomHit, lk(Y_strip, X_(−strip)) in topHit; dim(X_strip ⊓ Y_strip) in topHit, lk(⊤, ·) in bottomHit | holds | none |
| 4.14(b) | s = 1/10, t = 1/4; the atom bound | 2(s + strip) + 2·strip ≤ t − 5·strip iff 2s + 9·strip ≤ t; 0.209 ≤ 0.25; 0.099 − 0.003 = 0.096 ≥ 0.001; x − 1 − y ≤ max(x − r − y, 0) + r; 1 − strip > 9/10 | holds | none |
| 5.15(a) | n = 1 | posts ⊤, y_l, ⊥: slice 0 = (y_l, ⊤), slice 1 = (⊥, y_l); 0.000999² ≥ 10⁻⁸; 0.000098² ≥ 10⁻¹⁰; lk(Y_strip, X_(−strip)) ≤ lk(Y_l, X_(−strip)) as lk increases in its first argument | holds | none |
| 5.15(c) | one row against all rows | Σ_i quadGap(see_i) = quadGap + loss(a, c) + loss(b, d) − four losses, each term ≥ 0 | holds | none |
| 5.18(a) | t = res v(wave) | change ≤ 3D₁/t + (2/t + t)·D₀; D₀/dim V ≤ 1/Q_509999970² | beach-small | none |
| 5.19(b) | the chain | A small at locTier, \|f\| ≤ \|l\| + 1, braid ∈ f, s ⊆ duo, block(a) ∩ duo = ∅ | every hypothesis of 2.7(b), 3.10, 4.14(c), 5.16(c), 5.17, 5.18(c) is met; the clauses of a located cube (ExtractionOfGaussianFlags §2.7(a)) match 5.18(b) one by one | none |
| 6.20 | Fields | equipment gives ledgerD ≤ G and G < H; the library's term is the five-component tuple | holds | none |

## Supplier citations

Suppliers that are neither on main nor in an open pull request were read in the designs the board
holds (`packages/<Name>/design/README.md`); ContinuousRankLatticesAndFiltrationsPartIII and
SamplingFromExpandingNets at the heads of their open pull requests; ProjectiveConfigurationTheorems
and CATZeroSpaces on main. The *Needs:* lines name the roadmaps; the sections are those of the
Dependencies paragraphs. "Clause" means I read the cited clause in this round; "heading" that I
confirmed the section and its subject in this round, the clause having been compared in round 1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1 and 3.2 | yes | yes (clause: 2.1(b)–(d), (h) for any lattice with an isotone valuation; 3.1(a); 3.2) | real values there, read in Λ by the next row |
| 0.21 | HyperfiniteLengthCategoriesPartIII (§0.21) | yes | yes (clause: reads §§2.1, 3.1(a)–(b), 3.2 in a linearly ordered abelian group and says it does not cover 3.3) | — |
| 1.1 | HyperfiniteLengthCategoriesPartII (§4.12) | yes | heading | — |
| 1.1 | HyperfiniteLengthCategoriesPartIV (§§1.4, 2.5, 2.6, 2.7, 3.9, 3.10) | yes | heading | — |
| 1.1 | HyperfiniteLengthCategoriesPartVI (§§3.10, 4.13, 4.14, 4.15, 4.16) | yes | yes (clause: 4.13(b)–(c), 4.14(c)–(d), 4.15(b)–(d), 4.16(a), (c); 3.10 heading) | — |
| 2.2 | HyperfiniteLengthCategories (§§3.6, 3.8, 4.9) | yes | heading | — |
| 2.2 | HyperfiniteLengthCategoriesPartII (§§1.1, 1.2, 2.6, 2.7, 4.12, 5.14) | yes | yes (clause: 1.1(a), 2.7(d), 5.14(b)–(d); others heading) | — |
| 2.2 | HyperfiniteLengthCategoriesPartIV (§§1.2, 3.9) | yes | heading | — |
| 2.2 | HyperfiniteLengthCategoriesPartVI (§§2.5, 2.7, 3.10, 4.13) | yes | yes (clause: 4.13(d)–(e); others heading) | — |
| 2.2 | ExtractionOfGaussianFlags (§2.7) | yes | yes (clause: rowCap in 2.7(b)) | — |
| 2.2 | ExtractionOfGaussianFlagsPartIII (§§1.1, 2.9) | yes | heading | — |
| 2.3 | HyperfiniteLengthCategories (§2.5); HyperfiniteLengthCategoriesPartII (§5.14) | yes | yes (clause: Qbits_i = 2^(idx^(i+1)), Slackbits_i = ⌊Qbits_K/idx^i⌋) | — |
| 2.4 | HyperfiniteLengthCategoriesPartII (§§1.1, 3.8, 4.12, 5.14) | yes | heading (1.1, 5.14 clause) | — |
| 2.4 | ExtractionOfGaussianFlags (§§2.4, 2.5); ExtractionOfGaussianFlagsPartII (§4.15) | yes | yes (clause: 2.4, 2.5(c); 4.15 heading) | — |
| 2.4 | ExtractionOfGaussianFlagsPartIII (§§1.1, 2.11, 2.17) | yes | yes (clause: raw cubes with signal r/10⁶, growth 2^100, μ, and 2.17(c) with the hypotheses of 2.4(b)) | — |
| 2.5 | HyperfiniteLengthCategoriesPartII (§1.1); HyperfiniteLengthCategoriesPartIV (§1.4); HyperfiniteLengthCategoriesPartVI (§§2.7, 3.10, 4.13) | yes | yes (clause: 4.13(a) scaling of d; others heading) | — |
| 2.5 | ExtractionOfGaussianFlagsPartIII (§§1.4, 2.15, 2.17) | yes | yes (clause: focused and local in 2.17; others heading) | — |
| 2.6 | SamplingFromExpandingNets §1.2 | yes | yes (clause (a): balanced maps) | — |
| 2.6 | HyperfiniteLengthCategories (§§2.5, 3.6); HyperfiniteLengthCategoriesPartII (§4.12); HyperfiniteLengthCategoriesPartVI (§4.13); ExtractionOfGaussianFlagsPartIII (§2.17) | yes | yes (clause: pure in 4.13(e), focused in 2.17) | — |
| 2.7 | HyperfiniteLengthCategoriesPartII (§2.7); ExtractionOfGaussianFlags (§§2.4, 2.5); ExtractionOfGaussianFlagsPartII (§4.15); ExtractionOfGaussianFlagsPartIII (§§1.1, 1.8, 2.11, 2.17) | yes | yes (clause: 2.7(d), 2.4, 2.5(c), 2.17; others heading) | — |
| 3.8 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.6, 2.7, 5.14); HyperfiniteLengthCategoriesPartIV (§§2.7, 3.11); HyperfiniteLengthCategoriesPartVI (§§4.13, 4.16) | yes | yes (clause: 4.13(d) with Rect(a, b, ā, b̄), 4.16 with err = res(h/k)) | — |
| 3.9 | HyperfiniteLengthCategoriesPartII (§2.7); HyperfiniteLengthCategoriesPartIII (§4.17); HyperfiniteLengthCategoriesPartIV (§1.4); HyperfiniteLengthCategoriesPartVI (§§4.11, 4.13, 4.15, 4.16); ExtractionOfGaussianFlags (§2.4) | yes | yes (clause: 4.15(a)–(c), 4.16(a), 2.4(b); others heading) | — |
| 3.10 | ExtractionOfGaussianFlags (§2.4) | yes | yes (clause) | — |
| 4.11 | ProjectiveConfigurationTheorems Layer 1 (its section on the lattice form of Fano's theorem; §1.4 in the Dependencies) | the unit this package adds | yes | settled in round 1 |
| 4.11 | HyperfiniteLengthCategoriesPartIII (§§3.9, 3.13, 3.14, 4.15); ExtractionOfGaussianFlags (§2.4) | yes | yes (clause: 3.9(b), "their elements are the common elements, respectively the sums"; others heading) | — |
| 4.12 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.6, 4.12); HyperfiniteLengthCategoriesPartIII (§§2.8, 3.9, 3.14); HyperfiniteLengthCategoriesPartIV (§§1.2, 1.4, 3.9) | yes | yes (clause: 3.9(c); others heading) | — |
| 4.13 | HyperfiniteLengthCategories (§§2.5, 3.7); HyperfiniteLengthCategoriesPartVI (§4.13) | yes | yes (clause: 4.13(e); others heading) | — |
| 4.14 | HyperfiniteLengthCategoriesPartIV (§1.4); HyperfiniteLengthCategoriesPartVI (§4.13) | yes | yes (clause: 4.13(c)) | — |
| 5.15 | HyperfiniteLengthCategories (§2.5); HyperfiniteLengthCategoriesPartIV (§3.9); HyperfiniteLengthCategoriesPartVI (§§4.13, 4.14, 4.15, 4.16) | yes | yes (clause: posts and slices of 4.16, 4.15(b)–(c)) | — |
| 5.16 | HyperfiniteLengthCategoriesPartVI (§4.16) | yes | yes (clause) | — |
| 5.17 | HyperfiniteLengthCategoriesPartII (§2.7); HyperfiniteLengthCategoriesPartIII (§4.17); HyperfiniteLengthCategoriesPartVI (§§4.11, 4.13, 4.14); ExtractionOfGaussianFlags (§2.4); ExtractionOfGaussianFlagsPartIII (§§1.1, 2.16) | yes | yes (clause: 2.4(b); others heading) | — |
| 5.18 | HyperfiniteLengthCategoriesPartII (§2.7); ExtractionOfGaussianFlags (§2.7); ExtractionOfGaussianFlagsPartIII (§2.10) | yes | yes (clause: every clause of a located cube and LocStep in 2.7(a); 2.10 heading) | — |
| 5.19 | HyperfiniteLengthCategories (§2.5); HyperfiniteLengthCategoriesPartII (§2.7); ExtractionOfGaussianFlags (§§2.5, 2.7); ExtractionOfGaussianFlagsPartII (§4.15) | yes | yes (clause: Produces in 2.7(b), no port in 2.5(c)) | — |
| 6.20 | ExtractionOfGaussianFlags (§§2.4, 2.5, 2.7); ExtractionOfGaussianFlagsPartII (§§3.11, 4.15, 5.26) | yes | yes (clause: 2.5(a)–(c), 2.7(f), 2.8; the three of Part II heading) | — |
| unit 1.4 | 1.3 of ProjectiveConfigurationTheorems (for the Checks only) | yes, on main | yes: the diagonal points are collinear exactly when 2 = 0 | — |

Dependency check, whole output:

    depcheck: 158 roadmaps, 829 edges, 0 problem(s)

Section check, whole output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line. The roadmap stands in the merge order after all its suppliers.
VerticalFluxReduction, which is earlier in the order, mentions 0.21 only in a comparison (the
classification of one of its statements), not as a need.

## Verified sound

- Declarations read: 4 of `Suggested.lean` and 1 of the addition; each elaborated type compared with
  its README statement.
- Targets read: 22 sections (0.21, 0.22, 1.1, 2.2–2.7, 3.8–3.10, 4.11–4.14, 5.15–5.19, 6.20) and the
  added unit 1.4, every line; the Conventions, the Scope and the contracts.
- Checks tested: 42 Checks, 3 convention witnesses and 5 layer examples of the README and 3 Checks
  of the unit, recomputed; none false, none vacuous.
- Locators verified: 9 of 9 into OAI26TSF (Theorem 13.5 on p. 350; §13.2 on p. 352; §13.2.5 at
  OAI26TSF line 18018 on p. 361, its four paragraphs at lines 18019, 18069, 18136 and 18203;
  Definitions 13.11 and 13.13 at lines 18026 and 18214), with what each Comparison says of them;
  22 of 22 into OAI26lib by file, and in 19 files the declarations themselves compared with the
  README's statements: Trio (basis, slice, stop with 1/10, 3/10, 8/10), Two (Two, mono, epi, stack,
  half, Fano, fano, dual), Surf (the sizes, Board, ex, Small, Mild, Surf with its twelve fields,
  Smooth, Loud, Ground), Contest (toe, radius, share, echo, prize, contest), Ramp, Side (start,
  label, Pick, the constants 10⁸ and 10¹⁰), Mark, Overlap (topHit, bottomHit, Quiet), Brake (Near,
  bill_bound, Ridge, brake, Weir, arch), Roll, Dock, Locate, Pivot, Chime (ring_pivot, loud_bound),
  Float, Drop, Cool, Produce, Fields. They agree, C01 aside.
- Library names at the pins: `IsModularLattice.sup_inf_le_assoc_of_le` and the `IsModularLattice`
  instance on the order dual (`Mathlib/Order/ModularLattice.lean`); `Prod.instLattice`
  (`Mathlib/Order/Lattice.lean`), and no modular instance on products, as the contract says;
  `Equiv.Perm.extendDomain` (`Mathlib/Logic/Equiv/Basic.lean`); `Antisymmetrization`,
  `toAntisymmetrization`; `AddSubgroup.mem_sup`; `Set.OrdConnected`; `TauCeti.ConvexSubgroup` with
  `quotientLinearOrder` and `quotientIsOrderedMonoid` (for a commutative linearly ordered group).
  Mathlib's `LatticeCon` (`Mathlib/Order/Lattice/Congruence.lean`) defines lattice congruences and
  the kernel of a homomorphism, with no lattice on the quotient: nothing at the pins states 0.21,
  0.22 or the Fano inequality.
- Ownership: the four Lean names, `fano_le_of_halving`, "closed under halving", "modulo a convex
  subgroup" and "Fano identity or inequality" occur in no roadmap on main or in an open pull
  request; ContinuousRankLatticesAndFiltrationsPartIII §3.3 at its open head is the real case with
  N = 0 only.
- The addition: ProjectiveConfigurationTheorems is on main under `TauCetiRoadmap/`; its Layer 1 ends
  with `### 1.3` before `### Examples`; its README mentions neither 1.4 nor lattices; the unit has
  the form of 1.3 (statement, Checks, *Needs:*, *Route.*), no source line and a route that derives
  it, no record line, no gap wording; its declaration carries its full name and needs no new import
  (that file imports all of Mathlib). 0.21 is stated here with the sentence saying where it belongs,
  its home being a roadmap that is still a pull request.
- The change of the pull request is the package folder only.
- Sibling citations checked: 35 rows above; the placement of the suppliers' sections by layer in the
  Conventions (line 33) agrees with the headings of all nine suppliers; the constants agree with
  the suppliers' tables; SamplingFromExpandingNets §2.12, HyperfiniteLengthCategoriesPartIV §§1.1
  and 3.8 and HyperfiniteLengthCategoriesPartIII §2.22, named in the Conventions and an example, exist
  with the meanings given.
- Filed text: 20 sections compared, with the paragraphs on scope, statuses, owners and sizes and the two additions; departures: none (C01 and C02 are small corrections; both the sharper 5.19(a) and the consumer's section numbers are in the filed text).

## Beyond the filed text, as found

Layer 0 with 0.22 (the stop lemma over any linearly ordered field) and the Lean file; the filed
addition to ContinuousRankLatticesAndFiltrationsPartIII stated here as 0.21, with the strictness
read in Λ and the uniqueness of the pair (Q, q); the Checks, the examples and the convention
witnesses; the equality |f| = |l| + 1 in the Check of 5.19. Each was recomputed and is true.

## Not verifiable

- The proofs in the library were read as text for their statements and, in a few files (Trio, Two, Produce), their
  routes; nothing was built, so "closed term" rests on the text of the files.
- The clauses marked "heading" in the table of citations were not re-read in this round.
- HyperfiniteLengthCategories and its Parts II, III, IV and VI and ExtractionOfGaussianFlags and
  its Parts II and III exist as designs on the board only; their section ids can still move before
  they reach main, and this roadmap's citations follow them.
- ExtractionOfGaussianFlagsPartV and PartVI exist as filed targets only; what the Downstream
  consumers section says of them was checked against those filed texts, not against a roadmap.

## Source issues

- none

## For the human reviewers

- Licence: `abbrev Trio` equals the declaration of the same name in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Reef/Trio.lean, and `stop_of_fano` generalises its `stop` with other names; the repository is under Apache-2.0.
- Licence: `sources.toml` records both sources, fetched from the raw host of the openai/math repository, with the licence class of an author's page; whether that host counts as one is a human's call.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad6b828da12577908906c39db6b6844d2b6a6d87", "job": "RT-ExtractionOfGaussianFlagsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
