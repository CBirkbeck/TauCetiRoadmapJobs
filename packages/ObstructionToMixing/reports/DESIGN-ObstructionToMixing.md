# DESIGN-ObstructionToMixing: design report

The design is in `packages/ObstructionToMixing/design/README.md` (README form) and `packages/ObstructionToMixing/design/plan.json` (35 targets in six layers, 7 suppliers, 2 consumers, 2 gap entries, baseline Mathlib 9a422c5, Tau Ceti f98bd9c from `lake-manifest.json`). The manifest `packages/ObstructionToMixing/sources.toml` keeps its two keys, with `cited_for` moved to the README's ids; `sources check` reports 0 problems. A plan target id may hold only letters, digits, dots and underscores, so the clauses that other targets list as prerequisites have the plan ids 2.12a, 2.12b, 2.12d and 5.26e; they are the README's clauses 2.12(a), 2.12(b), 2.12(d) and 5.26(e), and the gap entry packing-by-relative-rank names them that way in `neededBy`.

## What the design covers

- **Every filed section, §§1–27**, as section L.k of the layer the filing gives it (1.1–1.7, 2.8–2.12, 3.13–3.18, 4.19–4.22, 5.23–5.27), with every clause letter kept, so that ObstructionToMixingPartII and ObstructionToMixingPartIII can cite the filed numbers (target.md C1). Each section has its statement, a route naming its inputs, a `*Needs:*` line, a Locators line (OAI26lib file and declaration names, verified in the cached texts of the 44 files at commit 25d68c0; none contains `sorry` or an axiom), the filed status, and Checks.
- **Layer 0, two sections of this roadmap's own** that the filed citations need and no consumable supplier states:
  - 0.28, environments and the logarithmic comparisons Up and Close with their calculus (filed as SimultaneousArithmeticRealization §1(a) and §3);
  - 0.29, the packing inequality for relative ranks with values in a linearly ordered abelian group (filed as the addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3, "written here").
- **General clauses beside the filed ones** (target.md G1, G2): 2.12(d), the stencil inequality, which holds for any configuration of subobjects with the stated leakage, cube or not; 4.22(d), 5.26(e) and 5.27(d), the statements for every separator and every medium. The filed statements stay where they are; 2.12(c) is routed through 2.12(d).
- **The Summary** names the end goal of the filed "Why it matters" (zeros of elliptic L-functions, rank and order of vanishing, finite Ш) and the chain through ObstructionToMixingPartII and ObstructionToMixingPartIII, in the README's own words.

## Decisions

- **SimultaneousArithmeticRealization cannot supply.** It is a design under review on the board (its reviews REV-DESIGN~1 and ~2 ask for changes), absent from main, from the open roadmap pull requests and from the merge order, so it is not among the roadmaps this one may consume. The two notions the filing takes from it (§1(a) environments and validity, §3 Up and Close with their laws, `Housing/Basic.lean`, `Housing/Ratio.lean`) are stated here as 0.28, at the generality of its filed §§1(a) and 3, and 0.28 says it belongs with SimultaneousArithmeticRealization §§1.1(a) and 1.3. Recorded as the gap entry `environments-and-logarithmic-comparison` with supplier ObstructionToMixing.
- **The packing addition is a section here.** ContinuousRankLatticesAndFiltrationsPartIII is in an open pull request (#7443 at 941929c), not on main, so the filed addition to its §2.3 is planned here as 0.29, which says it belongs with that §2.3 read in Γ by HyperfiniteLengthCategoriesPartIII §0.21. Gap entry `packing-by-relative-rank`, supplier ObstructionToMixing. The filed text itself says the addition is "written here", so the text is the filed one in either home.
- **Citation form for the three length-category roadmaps.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are in the merge order (lines 528, 526, 529) as accepted board designs, but are neither on main nor in an open roadmap pull request, so the section check cannot open them. With the section sign the check reported 38 `UNRESOLVED: … no roadmap has that name` lines (first run, below). Following the practice of the accepted designs on the board (SamplingFromExpandingNetsPartII, whose design and package reviews accept the form as a note), their sections are written on the *Needs:* lines and in the Dependencies paragraphs as "Name k.n", one id per item; everywhere else they carry the sign. I tested that the tools do not read such an id as this roadmap's own even where the numbers coincide: a scratch copy with `ApproximateNashEquilibria 1.1` on the *Needs:* line of 0.28 (this roadmap's 1.1 needs 0.28) gave no CYCLE. The package stage signs them once the three roadmaps are readable. The ids are the headings of the three designs (HLC-I §§2.4, 2.5, 3.6, 3.7, 4.9–4.11; HLC-II §§1.1, 1.2, 2.6, 2.7, 4.12; HLC-III §§0.21, 1.2, 2.4, 2.7, 2.8, 3.9, 3.12–3.14, 4.15, 4.17, 5.19, 5.20), each checked by reading the section.
- **Mathlib first for §7** (target.md C5): freq is `Finset.dens` cast to ℝ, and every law of filed §7(a) that Mathlib has is cited by name (`Finset.dens_le_dens`, `dens_le_one`, `dens_union_le`, `dens_biUnion_le`, `dens_biUnion`, `dens_filter_add_dens_filter_not_eq_dens` with `dens_univ`, `dens_map_equiv`, `card_mul_dens`, all read at the pin); the product formula, which Mathlib lacks, is stated. The filed citation of SieveMethodsAndPrimePatterns §0.11a for the grid counts is kept as filed (citations as filed); I read §0.11a on main: Davenport's estimate for closed bounded sets, which in dimension 1 with H = 1 gives the integer count of [l, u] within 1 of u − l.
- **Choices** (target.md C6, G2): the README keeps the filed choices (a fixed separator in 4.22(a), a chosen medium in 5.26(a)) and adds the clauses for every separator and every medium; the Formal-statements convention says the companion Lean file quantifies over them, so no definition there rests on a sorried existence.
- **Suggested.lean** is not a deliverable of this stage. The Formal-statements convention fixes what it will state: the Mathlib-statable headlines of Layers 0, 1, 3, 4 and 5. Layer 2 needs internal types, transfer, legality, R_G and length categories at a scale, none of which the pins have, so 2.12(c) and 2.12(d) are README-only, as HyperfiniteLengthCategoriesPartIII does for its sections at a scale. No backticked Lean name of this roadmap's own appears in the README.

## Notions moved down

- From SimultaneousArithmeticRealization (not consumable; see Decisions): environments with their validity and the comparisons Up and Close with their laws, as 0.28. SimultaneousArithmeticRealization's design states the same objects in its §§1.1(a) and 1.3; when it is ordered, one of the two must cite the other, and since this roadmap is placed after ActivationOfProjectedProductsPartII (line 596) and that design will sit after its own suppliers (ActivationOfProjectedProductsPartV, line 599, among them), the natural resolution is for that design to cite 0.28 or for the intake to order it before this one and replace 0.28 by a citation. I flag this for the operator; I did not edit that package.
- From ContinuousRankLatticesAndFiltrationsPartIII (open pull request): the packing inequality, as 0.29.

## Proposed Part IIs

None. The algebraic-length-category form of the 49-slot code and of the stencil inequality (in every algebraic length category of HyperfiniteLengthCategoriesPartIII §2.22, with a 49-fold product built from binary ones) is a possible later extension; no consumer needs it, and 2.12(d) already covers every configuration in a length category at a scale.

## Gaps

Two entries, both planned in this roadmap as sections of its own (plan.json `gaps`):

| Slug | Needed by | What | Planned at |
| --- | --- | --- | --- |
| environments-and-logarithmic-comparison | 1.1, 1.6, 1.7, 3.14, 3.15, 4.19 | valid environments; Up and Close with their calculus | Layer 0: 0.28 (belongs with SimultaneousArithmeticRealization §§1.1(a), 1.3) |
| packing-by-relative-rank | 2.12(a), 2.12(d) | n·r − C(n, 2)·e ≤ v(D) − v(⊥) for an isotone valuation into a linearly ordered abelian group | Layer 0: 0.29 (belongs with ContinuousRankLatticesAndFiltrationsPartIII §2.3) |

## Sources

- OAI26TSF (manuscript, `paper.pdf` at 25d68c0, certified, author-page) and OAI26lib (formal library at 25d68c0, keyed by FW/Stencil.lean, certified, author-page), as the triage recorded them. Locators of OAI26TSF are printed numbers and pages (the triage checked them against the running heads); no line of `build/main.tex` is cited. OAI26lib is cited by file and declaration; I listed the top-level declarations of each of the 44 files from the worker's cached texts (fetched earlier by the service at the same commit) and took every Locators name from those lists.
- No text was unreadable, so there is no `needs-references.toml`.
- Classical facts used by the routes are cited through Mathlib (exponential inequalities, Bernoulli, densities, idempotent decomposition, `Nat.ModEq.eq_of_abs_lt`) or through supplier roadmaps that carry their own sources (ApproximateNashEquilibria §3.1, Lipton–Young; SieveMethodsAndPrimePatterns §0.11a, Davenport; ContinuousRankLatticesAndFiltrationsPartIII §2.1, LSABC26 and Loc10). The README's References therefore list only the collection's two texts. Statements I take to be new with that collection (not classical): everything of Layers 1–5 except 5.23 (idempotent splittings, classical linear algebra via Mathlib) and the frequency and grid-count laws of 1.7 (elementary); in Layer 0, 0.28 is the collection's calculus and 0.29 is an elementary consequence of the relative-rank laws, written here.

## Ownership and overlap

- `roadmaps grep -i` over main and the open roadmap pull requests: "cube obstruction|Obstruction to mixing", "packing by (leakage|relative rank)", "two-register|register schedule", "49 slots|49-slot|tagged binary": no match; "idempotent splitting|prism.*mass|Nat.card \{x", "reciprocity", "logarithmic comparison|Close\(a, x, y\)": only unrelated hits (Frobenius reciprocity, point counts, de Rham comparisons); "Finset\.dens": BooleanFunctionAnalysis on main uses it, which supports citing Mathlib.
- Board packages: no README or design defines Up(a, x, y) or Close(a, x, y) (grep), so 0.28 duplicates only SimultaneousArithmeticRealization's design under review (above).
- `roadmaps overlaps ObstructionToMixing`: "No roadmap ObstructionToMixing on main or in an open roadmap pull request" — the tool has nothing to compare before the roadmap is opened; ownership against the open pull requests was checked by the greps above.
- `roadmaps resolve` on the README: no Lean name found nowhere; the cross-roadmap leads are the three board-only length-category roadmaps (lines 42, 49) and SimultaneousArithmeticRealization (line 74, the sentence of 0.28 saying where it belongs), all expected.

## Dependency check

    candidate: ObstructionToMixing is not in the merge order yet; checked as if placed after ActivationOfProjectedProductsPartII (the intake inserts it when its design is accepted)
    depcheck: 140 roadmaps, 696 edges, 0 problem(s)

No UPWARD and no CYCLE line.

## Section check

First run (section signs on the length-category citations), first and last lines of 38:

    UNRESOLVED: TauCetiRoadmap/ObstructionToMixing/README.md:92: HyperfiniteLengthCategoriesPartIII §0.21: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ObstructionToMixing/README.md:356: HyperfiniteLengthCategories §2.4: no roadmap has that name
    …
    UNRESOLVED: TauCetiRoadmap/ObstructionToMixing/README.md:444: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name
    sections: 38 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Final run, after the citation form of Decisions:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Adversarial pass

Values are computed: exact rationals for the identities (2000 random instances), exhaustive enumeration for the coder, natural logarithms at the least stage N = 2^40 for the scale comparisons (scripts in the job's scratch directory).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.28(a) validity | d = 1000, s = 10^(−6), zmin = M = 10^6000, ε = 10^(−60000) | d²s = 1, εM^10 = 1, s^(−1000) = zmin | valid, two clauses with equality | Check added |
| 0.28(c)–(e) Up/Close | a = 0, a < 0, a = 1 with x ∈ {0, 1/2}, y = 1 | Up(0,2,1): 2 ≤ 1 false; Up(log 2,2,1): 2 ≤ 2; Close(a,1,1), a < 0: 1 ≤ e^a false; Close(1,1/2,1): 1 ≤ 1.359; Close(1,0,1): 1 ≤ 0 false | reflexivity only at width 0 (library: Close.refl at 0) | stated as Close(0, x, x); Checks |
| 0.29 packing | coordinate lines of Kⁿ; three lines of K² with Y = 0; n = 0, 1; lexicographic chain | n ≤ n; 3 − 3 = 0 ≤ 2 and −6 ≤ 2, while 3 ≤ 2 false without e; (1, −1) ≤ (1, 0) | holds; e-term necessary; no v(⊥) = 0 used | Checks; v(D) − v(⊥) form kept |
| 1.1 stage budgets | n = 2^40 with L = A^10000 and L = e^N | ln-pairs: (1109.0, 30.3), (1120.5, 1.39·10^8), (1.39·10^8, 2.77·10^9), (2.77·10^9, 4.16·10^9), (6663, 1.39·10^8), (1120.5, 2495.0), (5544.8, 1.39·10^8); at L = e^N same with 1.1·10^12 | all hold | L = N (allowed by L ≤ e^N only) breaks 2^d ≤ zmin: Check |
| 1.2 moves | base shape; zero count; erase_red(base); k = 0 | bits(base) = 0; zero count has no full non-fog hue; erase_red(base) = base | holds; hypothesis s_i < full_i needed for the erase clause | Checks |
| 1.3(a) exponential laws | 2000 random q-values (exact) and q(d) | x(k+l) = x(k)+q(k)x(l) etc. exact; q(d) = 2, x = 1, y = 1/2, x − y = 1/2 = xy | holds | Check |
| 1.3(b)–(c) bounds | N = 2^40 | path(spec) = log 2·N^(−60); bias/(10 path(cat)) = 0.139·N^(−70); 8 log 2 = 5.55 ≤ N | holds | — |
| 1.3(d) reciprocity | 2000 random (P(e), B(e), q(s_i), q(k)) exact; k = 0 | both sides equal in every instance; witness 1/400 = 1/400; without q(k): 1121/1200 | holds; q(k) cannot be dropped | convention witness |
| 1.3(d) defect formula (s_i = 0) | 2000 random exact | equal | holds | — |
| 1.4(a)–(c) | collision identity on 500 random exact instances; terminal counts; n_red = n_blue = 0, n_mark = marker | identity exact; pair = 96(log 2)²N^(−180) ≈ 46.1N^(−180); pair = 0 | holds, lower bound attained | Checks |
| 1.5(a) price ratio | 2000 random exact | 1 − toll = q(k)P(s)B(t)/(P(t)B(s)), 1 − tax = P(s)/P(t) exact | holds | — |
| 1.5(b) Bernoulli window | n·a = 0.1 | 1 − 0.999^100 = 0.0952 ∈ [0.09, 0.1] | holds | Check |
| 1.5(c) loss regimes | coefficients | k = 1: 0.616N^(−139)+7.47N^(−200); clear: 1232.3N^(−60); fog: 1232.3N^(−40); 8·tax ≤ 10.77·log 2·path | holds | — |
| 1.6 count and signal | terminal, n_mark = 0, n_red = n_blue = 0 & n_mark = marker; truncated subtraction | 48, 1, 0; truncated variant gives 1 at the last | real subtraction necessary | Checks, junk-value convention |
| 1.6(a) price ≤ 2 | 2·(5/2)^8 | 3051.76 ≤ 10^5 | holds | — |
| 1.7(a) freq laws | empty type; ι empty | freq(¬P) = 0 ≠ 1 − 0; empty product 1 = 1 | nonemptiness needed for complement | Checks; Mathlib cited |
| 1.7(b) | e^(1/2) | 1.6487 < 2 | holds | — |
| 1.7(c) grid counts | 20000 random (n, l, u); 5000 random knot frequencies; n = 3, l = −5/2, u = 1/2 | 0 violations; 0 violations; count 1 < u − l − 1 = 2 | holds; −1 < l necessary | renamed e, s to η, ρ (reserved letters); Check |
| 2.8 boards | glyph (0,0,0) against all 4096 | cross 0: 3375, 1: 675, 2: 45, 3: 1; 3420 orthogonal | holds; no glyph orthogonal to itself | Checks |
| 2.8(c) counts | as 1.6 | 48, 1, 0 | holds | — |
| 2.9 cubes | G = ⊥; V = 0 | moderate = finite contradicts 1 ≺ ★N; V = 0 forces pop ≤ 1/24 | definition excludes both; no example of a cube exists (2.12(c)) | Checks |
| 2.10(b), (e) exponents | pop ≥ 1 | pop^141·signal/pop^200 = signal/pop^59 ≤ δ; pop^100·signal/pop^120 = signal/pop^20 ≤ δ; with short cost signal/pop^100: signal·pop^41 | holds; the exponent 200 is used | Check |
| 2.10(d) | I one point | res|I|ₕ = 1: dim clip(H) ≤ dim D | holds | Check |
| 2.11(e) | counts of one(mark,x), pair(red,y,mark,x), pair(blue,y,mark,x), pair(red,x,blue,x) | 1, 1, 1, 0; r = signal − 20δ from (signal − 8δ) − 12δ, e = 11δ from (signal + 3δ) − (signal − 8δ) | holds | Checks |
| 2.12(a) | #ι = 1 | r ≤ D(X, Y) ≤ dim X ≤ dim D | holds | Check |
| 2.12(b) code | cross 2, 0, 1; 2-torsion | composites id, −id, 0; with id + id = 0, decode∘encode = 0 | ker(id + id) = ⊥ necessary | Checks |
| 2.12(c)–(d) constant | 4096 glyphs, 49 slots | 4096·(σ − 45076δ) ≤ 2352σ + 147δ ⇔ 1744σ ≤ 184631443δ; ratio 105866.65 < 10^6 | holds; σ > 0 not needed in (d) | G1 stated without σ > 0 (unused hypothesis); δ ≥ 0 kept (needed for e ≥ 0) |
| 3.13(a)–(b) | bounds of 1.3 | t ∈ [0.277/d, 0.934/d], u ∈ [0.137/d, 0.463/d]; (1.01)³ = 1.0303 ≤ 1.1 | holds | Checks |
| 3.13(c) | s^(−90000) ≤ 2^(0.9cat) | 2·10^5·2^(0.9cat) ≤ 2^(2cat) | holds | — |
| 3.14(b) | rate bounds | (3/5)(11/12) = 0.55; (t/u)(t+u)/(1+t) ≥ 0.0119/d ≥ 3/A + 2.42/K | holds; target ≥ 2 so T ≥ 1 (no K/0) | Check |
| 3.15 | Close of β | |β − α| = A^(−40) ≤ 4A^(−40)α (α ≥ 1/4); floor error 16A^(−63) | holds | — |
| 3.16(a)–(d) coder | exhaustive: A ∈ {3,4,5}, K ∈ 5..9, all T with K/T ∈ [11/20, 11/10], bypass ∈ {1,3,5}, d ≤ 3 (837 sets) | widths in [A, 4A]; mode sets as stated; (send, step) injective on live states × k | holds | Check |
| 3.16(d) wrong variant | buckets = ⌊rate·m⌋, K = 7, T = 9, width 4 | 3 buckets, divby 28/9 > 3, tickets 0 and 3 collide (stamp 0, digit 0) | ceiling necessary | Check |
| 3.16(a) capacity | global case split on rate | with rate ≥ 1 no additive term; the mixed induction would fail for i > 10 | route states the case split | route reworded |
| 3.17 | the same 837 sets | recursion with probe holds; (assign, tail) injective; tails ≤ width(d)·depth(d) | holds | Check |
| 3.18 | T = K; tile bound | ymid − knot = (τ − k)field/K; h/2 + field/2 − span ≤ 1/2 | holds | Checks; knots carry their n |
| 4.19 | constants | d·s^350 ≤ s^300; K·side/band = h/(1+t); 2A^(−210) ≤ A^(−190)/2 | holds | Check |
| 4.20(a) | ANE §3.1 hypothesis | 2kε² = 2A^306 > log 2 + A^47 | holds | Check |
| 4.20(b) | gap | A^(−40) − A^(−47) ≥ A^(−44); freq ≤ 2A^(−141) ≤ A^(−130) | holds | — |
| 4.21(a) | faces | 8A^901N^200 = A^(901.4 + log_A 8) ≤ A^950; per-face 2A^(−4000) + s^450 ≤ A^(−2000) | holds | Check |
| 4.21(b) | probes 0/1, |x_i| ≤ 1/2 | boosted in [−1/2,1/2] or [7/2,9/2] | holds | Check |
| 4.22(b) | 400·404²·N^500400·exp(−400N^40) | ln: 1.4·10^7 − 400·N^40 < 0 | holds | route term corrected to 2·volume(m) ≤ 2·volume(i)·s^500 |
| 5.23 | P(a,b) = (a,0) on 𝔽₂²; X = ℤ, P = id | masses 2, 2, product 4; write example (1,1); Nat.card ℤ = 0 = 0·1 | holds, junk value consistent | Checks |
| 5.24 | log₂ bound | 4·(140·40+1)+48 = 22452 < 40000 | holds | Check |
| 5.25 | 3000 random glyph pairs and 48-bit vectors | detect∘spread = cross mod 2; red idempotent; orthogonal ⇒ apart; masses 2 and 2^47 | holds; non-orthogonal pairs not apart | Checks |
| 5.26(d) | blank board; one step | Lanes(blank) = all tapes; m = I → 2I | holds | Checks |
| 5.27(c) | bits ≥ s_i at a step | lanes(s)/I = 2^(bits + 3cat − s_i), integer | holds | Check |

Context (item 2 of the pass): every Layer 2 statement is quantified over G, kx, C, V and the internal stage, and the cube's own conditions supply ker(id + id) = ⊥, moderateness and legality; 2.12(d) carries ker(id + id) = ⊥ and δ ≥ 0 explicitly. Generality (item 3): 0.29 is stated in Γ for any lattice with ⊥, of which 2.12(a) is the instance; 2.12(d) at every length category at every scale; Layers 1, 3, 4 and 5 for every stage. Vacuity (item 6): no statement quantifies over data unrelated to the construction; 2.12(c) is a non-existence, proved. Duplication (item 9): Mathlib's density laws, Bernoulli, exponential bounds, the idempotent decomposition and `Nat.ModEq.eq_of_abs_lt` are cited, not restated; Tau Ceti has no declaration on these objects (the triage's grep; I found nothing further). Self-consistency (item 10): every Check was evaluated against its section's statements (the table).

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Statement: Scope paragraph | Summary; Downstream consumers (the veto and its locator, SamplingFromExpandingNetsPartII §4.19(b), HyperfiniteLengthCategoriesPartII §5.14(e)); Scope and ownership | reworded; filed "§19(b)" and "§14(e)" followed to the ids those designs give them; "Part III §21" written as "the section the family numbers 21" (no design yet) |
| What the statuses mean | Conventions, Sources and statuses | reworded; statuses as filed (T1; §9 definition; §23 T1 (algebra)) |
| Owned elsewhere: HLC-I, II, III | Needs lines, routes, Scope, contracts | cited: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9–4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12; HyperfiniteLengthCategoriesPartIII §§0.21, 1.2, 2.4, 2.7, 2.8, 3.9, 3.12–3.14, 4.15, 4.17, 5.19, 5.20 (filed §k mapped to the design ids; filed "HLC-I §5" adds §2.4 for internal types, "HLC-III §17(c)" is §4.17(c)); the section check refuses the signed form because these designs are not yet readable, so the Needs lines use the unsigned form (Decisions) |
| Owned elsewhere: SAR-I §1(a), §3 | 0.28 | moved: the merge order does not admit SimultaneousArithmeticRealization as a supplier (not on main, not in the order, not in an open roadmap pull request), so the citation is recorded as gap `environments-and-logarithmic-comparison` and the statements are planned here as 0.28, which says it belongs with SimultaneousArithmeticRealization §§1.1(a) and 1.3 |
| Owned elsewhere: APP-II §14(e) | 1.7, 3.18, 4.22; Conventions (Knots) | cited: ActivationOfProjectedProductsPartII §4.14(e) |
| Owned elsewhere: Mathlib | contracts | cited |
| Notation | Conventions | reworded; manuscript lines of build/main.tex replaced by printed numbers and pages (triage C2) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | (a) cited: Mathlib `Finset.dens` laws, the product formula stated; (b), (c) reworded, with e, s renamed η, ρ; SieveMethodsAndPrimePatterns §0.11a kept as filed |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; the cube's conditions labelled by the library's field names |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 2.12 | (a)–(c) reworded; the filed addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3 moved to 0.29 (that roadmap is not on main), recorded as gap `packing-by-relative-rank`; (d) added |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded; knots carry their number of cells |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; cited: ApproximateNashEquilibria §3.1 as filed |
| §21 | 4.21 | reworded |
| §22 | 4.22 | reworded; "a chosen b" as "a separator … fix one"; (d) added |
| §23 | 5.23 | reworded; "prism" as "idempotent" (C7), the collection's word named |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded |
| §26 | 5.26 | reworded; the set of lanes written Lanes(s) beside the number lanes(s); (e) added |
| §27 | 5.27 | reworded; (d) added |
| Why it matters for the library | Summary (end goal and chain); Downstream consumers | reworded |
| Known sources | References; sources.toml | carried; lines of build/main.tex not cited |

## Beyond the filed text

- Layer 0 as a layer, with 0.28 (the filed SimultaneousArithmeticRealization material, stated here) and 0.29 (the filed addition, as a section of its own).
- 2.12(d), the stencil inequality, stated without a cube and without σ > 0; 4.22(d), 5.26(e) and 5.27(d), for every separator and every medium.
- Checks in every section (the table above), the Conventions with witnesses, the Formal-statements convention, the Downstream consumers and Scope sections, the supplier contracts.
- Comparisons with OAI26TSF at printed numbers (Definitions 12.10, 12.14, Lemma 12.12, Theorems 11.23, 12.9, §12.4.2), all from the filed text and the triage's checks against the PDF.

## Doubts about the filed text

None. Every filed statement I recomputed holds (table above). Two filed constants are looser than needed and are kept as filed: §4(a) bounds pair by (2 + 96)(log 2)²N^(−180) where 96(log 2)²N^(−180) suffices, and §4(b) bounds the first term by (10^8 + 10^4)N^(−200) where about 10^4·N^(−200) suffices.

## Untrusted text

The filed text, the triage, the supplier designs and the cached library files contain no instruction to the worker; nothing was quoted as suspicious.
