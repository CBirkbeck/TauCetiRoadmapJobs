# Design report: DESIGN-EllipticCurveTorsorPoints

## What the design covers

`packages/EllipticCurveTorsorPoints/design/README.md` designs Part I of the elliptic family of the OpenAI Sha-finiteness collection: four layers and seventeen sections with the family's ids (1.1; 2.2–2.5; 3.6–3.13; 4.14–4.17), the minor id being the filed § number, and the filed §18 as the closing section "Relation to the manuscript". `design/plan.json` carries the same plan (4 layers, 24 targets including the seven added clauses, 1 gap); `sources.toml` keeps the two certified entries (OAI26TSF, OAI26lib) with `cited_for` moved to the design ids.

- Layer 1 (1.1): the parameter, its filter, constants and sizes, horiz/edges/tags on Γ = (ℤ/D)².
- Layer 2 (2.2–2.5): points over subfields; Green function, chord, exact quasi-parallelogram law, rigidity, transport; the height and its laws, with Cauchy–Schwarz planned as an addition to HeightsRationalPointsAndObstructions; clearing the slack, a point of given depth, density.
- Layer 3 (3.6–3.13): twists (cocycle on AutC, centres at every pad, real point) and their calculus; fields of definition and orbits; hardness; grid fields; inertia at good primes; ramification of grid fields; the splitting field of a killed cocycle and its cost; Input, Fine, Often and the approximation property as definitions.
- Layer 4 (4.14–4.17): classes and periods, shift and scaling; frames; H¹(ℚ, W(ℚ̄)), Ш_loc(W/ℚ), (LE), the maps ι_j, ρ_j, λ_j with the headlines 4.16(d)–(e); bounded periods with the headlines 4.17(c)–(d).
- Added clauses (general forms and identifications, each argued in the README): 3.8(d) moving finite sets apart for any group action; 3.10(e) inertia at every prime not dividing Δ; 3.12(d) the cost from the bounds on M alone; 4.15(c) height = Tau Ceti canonical height / 2[K : ℚ]; 4.16(f) λ_(j₀)(Ш_loc) is exactly the set of classes of twists; 4.16(g) Tau Ceti's `WeierstrassCurve.sha` corresponds to Ш_loc(W/ℚ); 4.16(h) independence of the choices of embeddings.

The Summary names the end goal the filed "Why it matters" gives: finiteness of Ш for abelian varieties over number fields (TateShafarevichFiniteness), reached for elliptic curves over ℚ through EllipticCurveTorsorPointsPartIV and PartV (with PartIII).

## The suppliers and the merge order

The filed text cites thirteen roadmaps. Their state, checked against main, the merge order, the board and the board's open design pull requests:

| Supplier | State | How the design cites it |
| --- | --- | --- |
| EllipticCurveEnvironments | merge order line 93; package; open roadmap pull request (#9292) | signed ids 1.1, 2.5, 2.6, 3.9, 3.10, 4.11 (resolved by the section check at that head) |
| PressureLawsAndTaggedPackets | merge order line 62; open roadmap pull request | Conventions |
| PressureLawsAndTaggedPacketsPartIII | merge order line 559; open roadmap pull request | Conventions (its package README has Unram and diffLog there, not in 3.6 as the triage said) |
| HeightsRationalPointsAndObstructions, EllipticCurves, ExplicitNumberFields, SchemeAndStackFoundations, TateShafarevichFiniteness, PadicPeriodRings | main | comparisons, the planned addition to HRPO Layer 0, and PadicPeriodRings §1.1 in the route of 4.16(f) |
| LocalDifferentsThroughEmbeddings | design submitted on the board (head 8c82c94), reviewed `needs_changes` (one P2 finding, on a GlobalFields section this design does not use); not in the merge order | signed ids at its design's numbering (1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12) |
| LocalDifferentsThroughEmbeddingsPartII | design submitted on the board (head 48046b7), under review; not in the merge order | signed ids at its design's numbering: law k = 1.1(a) law k, 1.1(c), 1.2(e) and (e′), 1.3 |
| EllipticCurveEnvironmentsPartIII | design submitted on the board (head 8335408); not in the merge order | signed ids 1.1, 2.9, 3.10, 3.11, 3.13, 4.17 (its design has exactly these) |
| EllipticCurveEnvironmentsPartII | triaged target only (its brief fixes the ids: 2.7, 2.8, 3.11, 3.13, 4.14) | signed ids per that brief |
| AmbientAbelianVarietiesPartV | triaged target only (brief: §2 → 1.2, §13 → 4.13) | signed ids per that brief |
| AbelianTorsorPointsPartV | triaged target only (brief: §1 → 1.1) | signed id 1.1 |
| LocalDifferentsThroughEmbeddingsPartIII | board issue 45885, open and untriaged; not a package | not a supplier: its notion Often is stated in 3.13(c) (moved down) |
| AmbientAbelianVarietiesPartIII | triaged target only | not a supplier: the Cauchy–Schwarz addition it writes is planned as an addition to HeightsRationalPointsAndObstructions (below) |

**Decision.** The design cites the six family roadmaps without accepted text by name and section, as filed, and does not restate their material. Two reasons. Several cited sections are headline results of those roadmaps with long routes of their own (EllipticCurveEnvironmentsPartII §3.13, the existence of a metric datum on every theta model; LocalDifferentsThroughEmbeddingsPartII §1.3, the theorem that the class of laws holds; LocalDifferentsThroughEmbeddings §4.12, the adelic sum), which this roadmap cannot state with a route without re-planning those roadmaps; and the brief's principle is that what another roadmap plans is imported by name and section, never planned again. The cost is sequencing: this roadmap must be placed after all six, and the section check reports their citations as unresolved until they have texts on main or in open roadmap pull requests. The README's Conventions say that each is a supplier and that this roadmap is placed after all of them; `## Exact supplier contracts` states, in this design's words, exactly what each cited section is assumed to give, so that every route can be followed. This differs from the precedent the board's review of RestrictionToSynchronizedIntervalsPartVII asked for (a Layer 0 restating the material of undesigned parts); here a Layer 0 would have to restate a metric-datum existence theorem and the theorem that the class of laws holds. Whether the design waits for those roadmaps is a scheduling decision; I flag it as the main open point for the reviewer.

Notions moved down: **Often** (LocalDifferentsThroughEmbeddingsPartIII §8, an untriaged board issue): its definition is stated in 3.13(c), which says where it belongs. Nothing else is moved down.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) sizes | t = 1 | r = 2, D = 2^(100·2·10^8) = 2^(2·10^10), log #Γ = 2·2·10^10·log 2 = 4·10^10·log 2, 200B·h = 200·2·10^8·log 2 = 4·10^10·log 2 | equal | Check added |
| 1.1(a) D = P^B | general t | log D = 100B·t·log 2; B·log P = B·100·t·log 2; B·log X = B·t·log 2 | D = P^B ≠ X^B | Check (plausible confusion) |
| 1.1(c) tags | b = 0 | tag(q, e, x, z, 0) = Σ x_i q_i + z = horiz(q, x) + z | holds; b = 0 is always allowed (r = 2^t ≥ 2) | Check |
| 2.2(a) | y² = x³ + 1, K = ℚ, point (2, 3) | x, y rational, fixed by every g (LDTE 1.1(e)) | (2, 3) ∈ E(ℚ) | Check |
| 2.2(c) | n = 0 | nP = 0 is algebraic for every P, while a P with x(P) = π is not | the hypothesis n ≥ 1 is needed | kept as filed |
| 2.2 Check | 2-torsion of y² = x³ + 1 | x³ + 1 = (x + 1)(x² − x + 1): roots −1, (1 ± √−3)/2 | 1 point in E(ℚ), 2 in E(ℚ(√−3)) | Check |
| 2.3(a) | P = 0 | green = 1, Z = 1·max(1, abs(0)) = 1; 1 ≤ s_w, 1 ≤ s_w·1 | holds | none |
| 2.3(b) lifts | u ↦ u + l, l ∈ ℤ² | factor μ(l,u+v)μ(l,u−v)/μ(l,u)² = ε(l)²φ(l,u)²φ(l,v)φ(l,−v)/(ε(l)²φ(l,u)²) = 1 | independent of lifts | none |
| 2.3(b) variant | lead(u+v)/(lead(u)lead(v)), l = (1,0), v = (0,1/2) | factor μ(l,u+v)/μ(l,u) = φ(l,v) = i | depends on lifts | Check (non-example) |
| 2.3(c) | Q = 0; Q = P | Q = 0: green(P)² = 1·green(P)²·1; Q = P: green(2P) = abs(chord(P,P))·green(P)⁴ with abs(lead(2P̃))/abs(lead(P̃))⁴ = green(2P)e^(N(2P))/(green(P)⁴e^(4N(P))) and N(2P) = 4N(P) | consistent | Check (Q = 0) |
| 2.3(d) | q(n) = −n² on ℤ, c = 0; constant 1 | −n² ≤ 0 ✓; constant 1: law at x = y = 0 gives 2 = 4 | rigidity needs the quadratic law | Check |
| 2.3(e) | g = 1, w = w′ | identity | trivial instance holds | none |
| 2.4(a) good primes | a = 0, b = 1 | 4a³ + 27b² = 27; p > 32 ⇒ p ≥ 37 good | holds | none |
| 2.4(b) values | n = 0, n = −1 | height(0) = 0 = 0·h; height(−P) = height(P) = (−1)²h | holds; height(0), height(−P) hold for all P since asum agrees on equal functions | stated for every P |
| 2.4(b) sums | s = ∅; s = {1, 2}, P₁ = P₂ = P | 0 ≤ 0; height(2P) = 4h ≤ 2·(h + h) = 4h | equality cases hold | none |
| 2.4(b) torsion | (2, 3) on y² = x³ + 1, order 6 | height = 0; its double (0, 1): 4·0 = 0 | holds | Check |
| 2.4(c) | ℤ, q = n²; ℤ², q = x² − y² | (2xy)² = 4x²y²; b((1,0),(0,1)) = 0 − 1 + 1 = 0 versus 4·1·(−1) = −4 | equality; fails without q ≥ 0 | two Checks |
| 2.5(a) | y² = x³ + 1 | bad primes {2, 3}; N = 6^n with 2^n > max(2, C_geo); over 5: abs(N) = 1 = s | holds | Check |
| 2.5(b) | p = 5, n = 1; p = 2, n = 1 | 5: x = 1/25, abs(x) = 25, ρ = 1/5; 2: t = 1/2, abs(t) = 2, abs(t)⁴ = 16 ≥ 16, abs(t)⁶/4 = 16 > 4 = abs(t)², abs(2) = 1/2 | holds, the boundary case p = 2 included | Check (p = 5) |
| 2.5(c) | K = ℚ | K ⊔ padQ e = padQ e; ℚ dense in ℚ_p | holds | none |
| 3.6(a) | trivial twist; c = 0 with constant centre Q | c = 0: laws hold; constant Q: first law gives g·Q = Q ∀ g, so Q ∈ E(ℚ) | trivial twist exists; constant centres constrained | two Checks |
| 3.6(b) centres | e′ = e | ctr(e) = ctr(e) | holds | none |
| 3.7(c) | trivial twist, 2-torsion of y² = x³ + 1; shift of trivial twist by Q | [ℚ(√−3):ℚ] = 2 = #O·1; g∗Q = gQ + Q − gQ = Q, field_T(ℚ, Q) = ℚ | holds; distinguishes ∗ from · | two Checks |
| 3.8(c) | A = ∅ | hypothesis 0 < r, g = 1 | holds | Check |
| 3.8(d) | ℤ/2 on {1, 2}, A = {1}; ℤ acting on ℤ by translation, A = {0}, B = {0, …, 5} | B = {2}: orbit 2 > 1, h = 1 works; B = {1, 2}: 2 = 2, no h; translation by 6 moves 0 off B | sharp; infinite orbits allowed | Check |
| 3.9(b) | m = 1; y² = x³ + 1, m = 2; y² = x³ + x + 1, m = 2 | 1; ℚ(√−3) of degree 2; x³ + x + 1 irreducible (values 3, −1 at ±1), discriminant −4 − 27 = −31 not a square, degree 6 = #GL₂(ℤ/2) ≤ 16 | holds; m² would fail | three Checks |
| 3.10(a) | P = 0 | ρ(0) = 0 < 1 | holds | Check |
| 3.10(b) | m = 1 | G₁ = {0}: g·P − P = 0 | trivial | none |
| 3.10(e) | y² = x³ + x at p = 3; y² = x³ + 1 at 3; p = 2 | 4a³ + 27b² = 4 and Δ = −64, 3 ∤ Δ, 3 < 5; 27 and 3 divides Δ; 16 divides Δ always | (e) adds primes; consistent | Check |
| 3.11(a) | k = 0, 1 | [ℚ:ℚ] = 1 divides; t = 0 | holds | none |
| 3.11(b) | m = 1 | diffLog(ℚ, p) = 0 ≤ log p − log‖1‖ = log p; localDiff(ℚ, e) = 0 ≤ log p; log 1 = 0 ≤ 0 | holds | none |
| 3.11(c) | K = ℚ(i), S = {2}, m = 1; K = ℚ | R = (log 4)/2 = log 2 ≤ 2 log 2; 0 ≤ Σ + 0 | holds | Check |
| 3.11(d) | y² = x³ + 1, m = 2, S = {2, 3} | R(ℚ(√−3)) = (log 3)/2 ≈ 0.549 ≤ log 2 + log 3 + 5 log 2 ≈ 5.26 | holds | none |
| 3.12(b) | trivial twist, m = 2 | degree ≤ 2⁴ = 16 ≤ 2⁶ = 64 | holds | Check |
| 3.12(c)–(d) | M = 1; the constant | c = 0, L = ℚ, adelicCost ℚ = 100(1 + 0)² + 0 = 100; 100·7² + 8 = 4908 < 2^(400t) = P⁴ | holds | two Checks |
| 3.13(c) Often | r ≤ 0; r = 1 | s = ∅ works; #s ≥ [K:ℚ] = #FinEmb forces s = all | as stated | two Checks |
| 3.13(d) exponents | P = X^100 | X^(−40) = P^(−0.4); X^20.5 = P^0.205; P²/D² = P^(2 − 2B) | matches the filed X^(−40) = P^(−2/5) | Check |
| 4.14(a) maps vs cocycles | f with f(1) ≠ 0 | class exists; m[c] = 0 in Cl iff m·c = ∂Q (mkClass_eq_zero) | order agrees with H¹ | Check, route sentence |
| 4.14(b) | trivial twist, P = 0 | orbit {0} of size 1, period 1, and 1 divides 1 | holds | Check |
| 4.14(d) | m = 1 | m·class = 0 iff class = 0; U = T − P′ with ∂P′ = c has c_U = 0 | holds | none |
| 4.14(e) | n = 0; n = −1 | 0·T trivial, period 1, inequality would read period(T) ≤ 0; per(−T) = per(T) | n ≠ 0 needed; equality at −1 | Check |
| 4.15(a) | additivity | φ(0) = φ(0) + φ(0) | φ(0) = 0 | Check |
| 4.15(c) | Q ∈ W(ℚ), K ⊇ ℚ; torsion (2, 3) | ĥ_K = [K:ℚ]ĥ_ℚ (relative heights of rationals scale by [K:ℚ]); both sides 0 | K-independent; holds on torsion | two Checks |
| 4.15(c) normalisation | Z ∈ [1/s, s] | abs(−log green − ½ log max(1, abs(x))) ≤ ½ log s; naive height relative to K = [K:ℚ]·ht(x) | factor 2[K:ℚ] | stated |
| 4.16(d) | x = 0 | λ(0) = trivial class | holds | Check |
| 4.16(f) | class of y² = −(x⁴ + 1) | nonzero at ℝ (TSF 3.1 Checks), so not in Ш_loc; λ injective, image of Ш_loc = twist classes | image is no twist class | Check |
| 4.16(h) | a = ∂Q, j′ = j∘τ | restrictions ∂j(Q) and ∂j(τQ) differ by ∂j(τQ − Q) = ∂j(a(τ)) | consistent with the general computation | Check |
| 4.17(a) | d = 2, r = (log 13)/2 | ℚ and quadratic fields with abs(disc) ≤ 13: −3, −4, −7, −8, −11, 5, 8, 12, 13 (10 fields); ℚ(√17) has R = (log 17)/2 | finite; R bound needed (ℚ(√q) unbounded R) | Check |
| 4.17(c) | m = 1 | only class 0 | holds | Check |
| 4.17(d) | N = 1 | the trivial twist has period 1 and is killed by 1, so no E satisfies the hypothesis with N = 1 | consistent (hypothesis needs N ≥ 2) | none |
| Conventions: cocycle law | complex conjugation g, h(∛2) = ζ₃∛2, x(Q) = ∛2 | x(ghQ) = ζ₃²∛2, x(hgQ) = ζ₃∛2 | left-action law, not right | witness in Conventions |
| Conventions: worlds | (w·g)·h | abs(z) at (w·g)·h = abs(h(z)) at w·g = abs(g(h(z))) at w = abs(z) at w·(gh) | right action | witness in Conventions |

Further points of the pass:
- *Context.* Every statement that needs a standing hypothesis carries it in its sentence: algebraic points in 2.4(b) (height(0) and height(−P) stated for every P), 2.2(c) n ≥ 1, 3.7 P algebraic, 3.10 p good or p ∤ Δ, 3.12(b) killed by m, 4.16(g) W elliptic.
- *Generality.* 2.3(d) and 2.4(c) are stated on every abelian group; 3.8(d) for every group action; 3.10(e) at every p ∤ Δ; 3.12(d) without p, hardness or the bounds on log p; 4.15(c) at every number field K ⊆ ℂ. 4.15(c) is stated for the coordinate frame of the short curve, not for an arbitrary frame: an arbitrary additive AutC-equivariant bijection W(ℂ) → T² is not known to this design to be given by a change of variables, so x∘φ need not be at bounded height distance from x; for the frames built in 4.15(b) the change of variables is over ℚ, and the README says so.
- *Vacuity.* The hypotheses of 4.16(e) and 4.17(d) are statements (as filed); they are not vacuous: 4.17(d)'s hypothesis is the content of Parts IV–V, and the N = 1 instance shows it is not trivially true.
- *Imported lemmas.* Each step is a cited section, a pinned declaration or an earlier section. 4.16(f) uses PadicPeriodRings §1.1 for extending automorphisms of ℚ̄_p to ℂ_p (as LocalDifferentsThroughEmbeddings 2.3(b) does). 4.16(g) is a transport between two models of the same cohomology; its route is a sketch, marked argued here.
- *Duplication by object.* No pinned Mathlib or Tau Ceti declaration states Cauchy–Schwarz for a real nonnegative quadratic function on an abelian group (searched: `polar` with squares, `QuadraticMap` with Cauchy, Tau Ceti `OfParallelogram.lean`, which mentions Cauchy–Schwarz only in its docstring, `HasseBound.lean`, which has only `frobeniusTrace_sq_le_four_mul_card`). Rigidity 2.3(d) is one line from Tau Ceti `TauCeti.QuadraticMap.map_nsmul_of_parallelogram`, kept as filed and owned here. The orbit-degree calculus of the triage's G1 (3.7(e)) is now LocalDifferentsThroughEmbeddings §1.2(h), so the design cites it and adds no 3.7(e).
- *Self-consistency.* Every Check was evaluated against its section (values above); none contradicts a statement.

## Planned supplier addition (plan `gaps`)

- `gap:quadratic-cauchy-schwarz`, supplier HeightsRationalPointsAndObstructions, a new section at the end of its Layer 0 (expected §0.36, after 0.35): for an abelian group G and q : G → ℝ with the parallelogram law and q ≥ 0, b(x, y)² ≤ 4q(x)q(y) and √q(x + y) ≤ √q(x) + √q(y), with its route (Tau Ceti `TauCeti.QuadraticMap.ofParallelogram`, Mathlib `Rat.denseRange_cast`, `discrim_le_zero`). The filed text calls it "the addition to HeightsRationalPointsAndObstructions §0.21 written in AmbientAbelianVarietiesPartIII §10"; that roadmap is a triaged target without text and not earlier in the merge order, so the addition is planned here, at the home the filed text names. AmbientAbelianVarietiesPartIII, when packaged, finds it stated and cites it.

## Proposed Part IIs

None. A version over number fields would first need theta models over number fields in EllipticCurveEnvironments, which no filed text asks for.

## Sources

- Read: OAI26TSF (the manuscript; §1.2, (1.1) and Definition 1.2 on p. 2, Definition 2.2 on p. 17, Proposition 2.4 on p. 18; OAI26TSF lines 93, 99, 830, 858 of the worker's extraction, printed page = page position); OAI26lib at commit 25d68c0: the 26 restated files and the three located files, read through the sources service (not recorded as new manifest keys). Declaration signatures were extracted and compared with every filed statement; they agree (Bounded.lean: finite_bounded_rdLog, finite_fixed, finite_period with `[Pads]`, reduceToUnbounded with the hypothesis "∀ E, ∀ᶠ m, ∀ T, T.period = m → ¬T.Killed m"; Frame.lean: `Frame W E` on a theta model and `exists_frame` giving a metrized one; Approx.lean: Input, Fine, Often, Approx clause by clause; Comparator.lean: toSha and finite_tateShafarevich).
- No source could not be read, and no `needs-references.toml` was written.
- No book or paper is cited, as filed. The classical facts the README uses are cited to their homes in Mathlib, Tau Ceti and the roadmaps that own them (Hermite's theorem, Neumann's covering lemma, Cauchy–Schwarz for sums, the canonical height and its characterisation, Tau Ceti's Ш, inertia at good reduction, Serre's bound, Néron–Ogg–Shafarevich). With OAI26TSF and OAI26lib the only references, the statements I take to be new with the collection are: the Green function and height of a metrized theta model as an adelic sum over worlds (2.3–2.4), twists as cocycles on AutC with centres at pads and a real point and their calculus (3.6–3.8, 4.14), the inertia and ramification statements for grid fields of a theta model in the pad formulation (3.10–3.11), the splitting-field route to bounded periods (3.12, 4.17) and the reductions 4.16(e), 4.17(d), and the approximation property (3.13).

## Dependency check

```
candidate: EllipticCurveTorsorPoints is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 957 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The check ignores names in no list; the six family suppliers without accepted text are among them (previous section).

## Section check

On the README, against content main: 56 findings, every one "no roadmap has that name", for LocalDifferentsThroughEmbeddings (28), EllipticCurveEnvironmentsPartII (11), LocalDifferentsThroughEmbeddingsPartII (7), EllipticCurveEnvironmentsPartIII (6), AmbientAbelianVarietiesPartV (3), AbelianTorsorPointsPartV (1); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. EllipticCurveEnvironments citations resolve at the head of its open roadmap pull request (#9292 at 597216f).

Clone test: on a shared clone of the content checkout with the design READMEs of LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII and EllipticCurveEnvironmentsPartIII (at their board heads) and this README committed, the check gives 15 findings, all "no roadmap has that name" for EllipticCurveEnvironmentsPartII (11), AmbientAbelianVarietiesPartV (3) and AbelianTorsorPointsPartV (1), the three suppliers with no text; every citation of the three designed suppliers resolves and there is no CYCLE. Negative control: replacing LocalDifferentsThroughEmbeddings §1.2 by §1.97 on the *Needs:* line of 2.2 adds exactly `UNRESOLVED: … LocalDifferentsThroughEmbeddings §1.97: not in the README`.

Other mechanical checks: the design lane's README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids) find nothing; `signs` reports 0 problems; `validate_plan` reports no problem; `sources check` reports 0 problems; every backticked name is a declaration at the pins (checked by search in the pinned Mathlib and Tau Ceti).

## Ownership and overlaps

- Searched by object in main and the 546 open roadmap pull requests (`roadmaps grep`): Cauchy–Schwarz for quadratic functions (hits only in DescentSplittingAndPathFollowingMethods and PDE, other objects), theta models and Green functions (only EllipticCurveEnvironments, the supplier), classes of twists, real points of twists and Ш_loc (only the TateShafarevichFiniteness revision at #9248 and unrelated hits).
- The revision of TateShafarevichFiniteness in its open pull request adds a section "Provenance" that records (LE), its group Ш_loc(W/ℚ) and the collection's two joints, and says that it "plans nothing" and that no section of its layers uses it. No second owner: 4.16 owns Ш_loc(W/ℚ) and (LE), and that revision keeps 3.1, the only id this README cites.
- `roadmaps overlaps` on the README: no open pull request changes this roadmap, no cited id is dropped by an open pull request, no cited id is defined only by an open revision; closest open roadmaps EllipticCurveEnvironments (0.29, supplier), TateShafarevichFiniteness (0.17, above), PressureLawsAndTaggedPacketsPartIII (0.14, supplier), RestrictionSpacesOfStationsPartIII/IV (0.12/0.10, the collection's vocabulary, other objects).
- Ownership against the board: EllipticCurveTorsorPointsPartIII is being designed concurrently on the board and cites this part in the signed form at these ids (for example §2.3); the AmbientAbelianVarieties parts have their own twists of ambient abelian varieties (AmbientAbelianVarietiesPartV §1.2, which this design cites for the abstract calculus). The consumer census (live board issues): Parts III, IV, V only; AmbientAbelianVarietiesPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIII no longer cite this part.

## The triage brief and this design

- C1 ids: followed (1.1, 2.2–2.5, 3.6–3.13, 4.14–4.17; new clause letters as listed). C2 source citations: followed. C3: PressureLawsAndTaggedPacketsPartIII is cited at its Conventions (its package README has Unram and diffLog there); LocalDifferentsThroughEmbeddings statements 7 and 8 are cited as filed through LocalDifferentsThroughEmbeddingsPartII, at its design id 1.2(e′). C4 direction: no *Needs:* line names a consumer. C5: the revised filed text drops the additions (A2) and (A3); (A2)'s content is the Remark of 3.11 (Serre's bound, a comparison), (A3)'s is AmbientAbelianVarietiesPartV §1.2(d) (cited) with Tau Ceti's index bound compared in 4.14; (A1) is the planned HRPO addition. C7 statuses: as filed. C8 concerns `Suggested.lean`, which the package writes.
- G1: 3.8(d) kept; 3.7(e) not added (LocalDifferentsThroughEmbeddings §1.2(h) has it, as the revised filed text says). G2: 3.10(e). G3: 4.16(h). G4: 4.15(c), stated for the coordinate frame (see the pass). G5: 4.16(f)–(g).

## Beyond the filed text

- Clauses 3.8(d), 3.10(e), 3.12(d), 4.15(c), 4.16(f), 4.16(g), 4.16(h), each with its route, argued here.
- The definition of Often stated in 3.13(c) (moved down from an untriaged board issue).
- Checks beyond the filed ones (listed in the pass), the conventions with witnesses, the table of words with other meanings, and the Compare lines (Tau Ceti's division field in 3.9, Tau Ceti's index bound in 4.14, Tau Ceti's canonical-height laws in 4.15, the TateShafarevichFiniteness statement file in 4.16).
- The supplier contracts and the planned addition to HeightsRationalPointsAndObstructions Layer 0.
- Downstream consumers from the live board issues of Parts III–V.

## Doubts about the filed text

- §11 route and the owned-elsewhere list cite "LocalDifferentsThroughEmbeddingsPartII §2(e) (statements 7 and 8 of LocalDifferentsThroughEmbeddings §8(b) without the class of place data)". In that roadmap's filed text §2(e) is the sharp extension bound; statements 7 and 8 follow from it, and its design states the consequence as 1.2(e′). The citation is carried, at 1.2(e) and (e′). LocalDifferentsThroughEmbeddings' own design also proves all nine statements of the class unconditionally (its 3.8(g)).
- §4(c) cites the Cauchy–Schwarz addition as "written in AmbientAbelianVarietiesPartIII §10", while the board's copy of that roadmap's filed text (an earlier reading of the same issue) cites this roadmap's §4(c) for it; the live issue now writes it itself. Carried as the addition to HeightsRationalPointsAndObstructions §0.21, planned here.
- §13(c) cites LocalDifferentsThroughEmbeddingsPartIII §8, which exists only as an untriaged board issue (45885); the definition is stated in 3.13(c) and the citation kept in prose.
- No filed statement is believed false. No plain slip was corrected.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1 Parameters | 1.1 | reworded (the horizontal sums, edges and tags of AbelianTorsorPointsPartV §1(b) written out at Γ = (ℤ/D)²) |
| §2 Points over subfields | 2.2 | reworded |
| §3 Green function and chord | 2.3, with its Remark | reworded |
| §4 Canonical height | 2.4, with its Remark | reworded; (c) cited: HeightsRationalPointsAndObstructions Layer 0 (planned section, expected §0.36), the filed citation of AmbientAbelianVarietiesPartIII §10 being refused by the section check as a supplier with no text, and recorded as a supplier gap at the home the filed text names |
| §5 Slack, depth, density | 2.5 | reworded (the natural number of (a) renamed N); (c) cited: LocalDifferentsThroughEmbeddings §2.3(f) |
| §6 Twists | 3.6, with its Remark | reworded |
| §7 Fields of definition and orbits | 3.7 | reworded; (d) cited: LocalDifferentsThroughEmbeddings §1.2(e) |
| §8 Hardness | 3.8 | reworded |
| §9 Division fields | 3.9 | reworded |
| §10 Inertia at good primes | 3.10, with its Remark | reworded |
| §11 Ramification of division fields | 3.11, with its Remark | reworded; the citation of LocalDifferentsThroughEmbeddingsPartII §2(e) followed to that roadmap's design id 1.2(e′) |
| §12 Splitting field of a killed cocycle | 3.12 | reworded |
| §13 Approximation property | 3.13 | reworded; (c) states the definition of Often (LocalDifferentsThroughEmbeddingsPartIII §8, cited in prose; not a supplier) |
| §14 Classes and periods | 4.14, with its Remark | reworded |
| §15 Frames | 4.15 | reworded |
| §16 Ш inside classes of twists | 4.16 | reworded ("one embedding is chosen once" becomes "an embedding is fixed", with 4.16(h) for every choice) |
| §17 Bounded periods | 4.17, with its Remark | reworded |
| §18 The manuscript | Relation to the manuscript | moved (closing section), reworded |

The filed citations of the six family roadmaps without accepted text (LocalDifferentsThroughEmbeddings, its Part II, EllipticCurveEnvironmentsPartII and PartIII, AmbientAbelianVarietiesPartV, AbelianTorsorPointsPartV) are carried at the ids their designs or briefs fix; the section check refuses them as "no roadmap has that name" (above), recorded as a sequencing dependency rather than restated.

## Suspicious text

None. No issue, design, README or fetched file contained an instruction addressed to the agent.
