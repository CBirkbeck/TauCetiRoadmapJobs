<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47660#issuecomment-8116976111 -->
Red team round 1 pass a (claude) of 2cfe5a6

Verdict: needs_changes

**Source independence:** 31 passages compared with 2 sources (OAI26TSF: the 8 items of "Relation to the manuscript" and the 4 printed locators; OAI26lib: the definitions of 1.1, 3.6, 3.13, 4.14 and the statements of 3.8, 3.12, 4.15(a), 4.16(d)–(e), 4.17 against 11 files, with their docstrings), none shared beyond formulas and two-word standard terms; largest share OAI26lib, 17 of 17 locator lines (OAI26TSF: 4 locators in one section); contents compared with OAI26lib's file list as the README's own locator lines give it (the library's table of contents is its folder tree, of which 11 of 29 cited files were read): each section restates one or two files and Layers 3 and 4 are the folders Twist and Descent, an arrangement the filed text fixes section by section; the order inside each layer is forced by the needs lines (2.2 → 2.3 → 2.4 → 2.5; 3.6 → 3.7 → 3.8, 3.9 → 3.10 → 3.11 → 3.12; 4.14 → 4.15 → 4.16 → 4.17), and 3.12(c) → 3.13 is the one forward edge.

**Research link:** The headline targets restate, for elliptic curves over ℚ, the descent of OpenAI's 2026 preprint on the finiteness of Tate–Shafarevich groups (OAI26TSF §§1.2 and 2, Definitions 1.2 and 2.2, Proposition 2.4) as its formal library OAI26lib carries it; 4.16(g) ties it to the classical Ш through Tau Ceti's `WeierstrassCurve.sha`. Rests on the README and on both sources as read.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the test of published mathematics for OAI26lib and OAI26TSF (OpenAI Math Release, repository openai/math, unrefereed; read at commit 25d68c0). Field: arithmetic geometry. No cited author matches the pull request's author. Fit: the Lean headlines stand on the pinned `WeierstrassCurve.sha` and Mathlib's points.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 3.10, 3.11 and 4.15 cite EllipticCurveEnvironmentsPartIII as a supplier, and that roadmap has no accepted text and no line in the merge order

   An implementer of 3.10(b), 3.11(a) or 4.15(a)–(b) is sent to six clauses (1.1(e), 2.9(d), 3.10, 3.11, 3.13(b)–(c), 4.17(a)) of a text that nobody has accepted and that may still be renumbered; and 4.15(b), the existence of a frame, is what 4.16(e), 4.16(i) and 4.17(e) all pass through, so the three Lean headlines depend on it.

   How I know. `merge-order/ORDER.txt` has no line for EllipticCurveEnvironmentsPartIII (this roadmap is line 640; its other family suppliers are at lines 93, 173, 638 and 639; the same holds for the file on the board's main). On this branch `packages/EllipticCurveEnvironmentsPartIII/` holds the filed text, a triage and review reports, and no design; the latest review report in its `reports/` folder has the verdict needs_changes. The roadmap is neither on the content repository's main nor in an open roadmap pull request. So the sentence of the Conventions, in "Citations of the family" (line 24), "Each of these roadmaps is a supplier of this one, and this roadmap is placed after all of them", is not true of this supplier as the order stands, and I could not read any of the six cited clauses in a current text (only their filed form, which agrees with the contract lines for 1.1(e) and 4.17(a)).

   The citation is by name before every id and without the section sign, so the section check is silent about it (see C02); that silence is not evidence that the supplier is there.

   Smallest repair. The six clauses stay cited where they are owned; what has to change is the status of the citation. Either the package waits until the design of EllipticCurveEnvironmentsPartIII is accepted and listed before this roadmap, and the six ids are then re-read against that text (1.1(e): at every finite world, as 3.10(e) needs; 2.9(d); 3.10; 3.11; 3.13(b)–(c); 4.17(a) for every elliptic curve over ℚ) and the Conventions sentence becomes true; or, if this roadmap must not wait, the two statements that are not about short models are stated here with their routes (the separation of prime-to-p torsion used in 3.10(b), which is one line from the formal group, and the index lemma used in 3.11(a), which is pure group theory), leaving only 4.15(a)–(b) to wait on the supplier. I checked on the instance that exposes the gap: with the order as it is, 4.15(b) has no supplier earlier than line 640.

2. **F02** (P2) `nonempty_equiv_sha_twistClasses`, and 4.16(i) with it, assert only that Ш(W/ℚ) and the set of classes of twists have the same cardinality, while the headline it is named after is an injective homomorphism with that set as image

   The acceptance test for "Ш inside classes of twists" is passed by any counting argument, and what it certifies cannot be used for the other two headlines: `m • x = 0` and `addOrderOf` are carried from Ш to classes only by an additive map, never by a bare bijection.

   How I know. The Lean statement is `Nonempty (W.sha ≃ Set.range (Twist.cls (W := W)))` (`Suggested.lean`, the first theorem), and 4.16(i) (line 516) says "in bijection". Both sides are countable sets, so the statement is exactly an equality of cardinalities. Two wrong models pass it: if Ш(W/ℚ) ≅ (ℤ/2)², a set of four classes forming ℤ/4 inside `TwistClassGroup W` satisfies it; and if Ш(W/ℚ) is infinite, any countably infinite set of classes does, whatever map relates them. The README proves more, and names it: λ_j is additive (4.16(c)) and injective (4.16(d)), its restriction to Ш_loc(W/ℚ) has image exactly the classes of twists, which form a subgroup (4.16(f)), the transport along a frame is a group isomorphism Class(W) → Class(E) matching classes of twists (4.15(d)), and 4.16(g) is an isomorphism of groups. The stronger statement is statable at the pins with the definitions already in the file: `W.sha` is an `AddSubgroup`, and `TwistClassGroup W` an additive group.

   Smallest repair. State the map: `∃ f : W.sha →+ TwistClassGroup W, Function.Injective f ∧ Set.range f = Set.range (Twist.cls (W := W))`, and word 4.16(i) to match ("is isomorphic, as a group, to the subgroup of Class(W) formed by the classes of twists of W(ℂ)"); the route of 4.16(i) already composes three additive maps, so nothing else changes. On the two instances above the repaired statement fails for ℤ/4 against (ℤ/2)² and holds for λ. With it, `finite_twistClasses_nsmul_eq_zero` on the image of Ш is visibly the pinned `WeierstrassCurve.finite_torsionBy_sha`, which the Remark of 4.17 already says in words.

**Summary.** Two findings (both P2), four small corrections and three format notes. The mathematics of the 17 sections survived the adversarial pass: no stated result was found false, every Check recomputed agrees with its section, and the headline declarations of the source library that I opened match their restatements. The two findings are about what the package rests on and what its acceptance test says: one supplier has no accepted text and no place in the merge order, and the first Lean headline states only an equality of cardinalities where the README proves an injective homomorphism with a named image.

Source independence: 31 passages compared with 2 sources (OAI26TSF: the 8 items of "Relation to the manuscript" and the 4 printed locators; OAI26lib: the definitions of 1.1, 3.6, 3.13, 4.14 and the statements of 3.8, 3.12, 4.15(a), 4.16(d)–(e), 4.17 against 11 files, with their docstrings), none shared beyond formulas and two-word standard terms; largest share OAI26lib, 17 of 17 locator lines (OAI26TSF: 4 locators in one section); contents compared with OAI26lib's file list as the README's own locator lines give it (the library's table of contents is its folder tree, of which 11 of 29 cited files were read): each section restates one or two files and Layers 3 and 4 are the folders Twist and Descent, an arrangement the filed text fixes section by section; the order inside each layer is forced by the needs lines (2.2 → 2.3 → 2.4 → 2.5; 3.6 → 3.7 → 3.8, 3.9 → 3.10 → 3.11 → 3.12; 4.14 → 4.15 → 4.16 → 4.17), and 3.12(c) → 3.13 is the one forward edge.

Research link: The headline targets restate, for elliptic curves over ℚ, the descent of OpenAI's 2026 preprint on the finiteness of Tate–Shafarevich groups (OAI26TSF §§1.2 and 2, Definitions 1.2 and 2.2, Proposition 2.4) as its formal library OAI26lib carries it; 4.16(g) ties it to the classical Ш through Tau Ceti's `WeierstrassCurve.sha`. Rests on the README and on both sources as read.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the test of published mathematics for OAI26lib and OAI26TSF (OpenAI Math Release, repository openai/math, unrefereed; read at commit 25d68c0). Field: arithmetic geometry. No cited author matches the pull request's author. Fit: the Lean headlines stand on the pinned `WeierstrassCurve.sha` and Mathlib's points.

## C01 — The needs line of 2.4 cites a whole layer of HeightsRationalPointsAndObstructions where one section, the §0.36 this package adds, is used

The statement of 2.4(c), the scope paragraph and the contracts all write `HeightsRationalPointsAndObstructions §0.36`; the needs line (line 157) and the Dependencies paragraph of Layer 2 (line 198) write "HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions)". A reader of the needs line is pointed at a whole layer for one inequality. When the addition is applied to the supplier, write `HeightsRationalPointsAndObstructions §0.36` in both places.

## C02 — The needs lines write four suppliers without the section sign that every other citation carries, and in that form the section check does not report that they are absent from the tree

On the needs lines and in the Dependencies paragraphs, LocalDifferentsThroughEmbeddings, its Part II, and EllipticCurveEnvironmentsPartII and PartIII appear as `LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2`, while EllipticCurveEnvironments and PadicPeriodRings are written `§§1.1 and 3.10`, `§1.1`. I tested both forms on a scratch copy: with the sign restored on those lines the section check lists 56 citations of roadmaps it cannot find; as written it lists none. For a roadmap that is in the tree the unsigned form is read (a made-up `EllipticCurveEnvironments 9.99` is reported as missing), so no edge is lost once the suppliers are there, and no false edge to this roadmap's own 1.1, 2.3, 3.8, 3.10, 3.11, 3.13, 4.14 or 4.17 arises (no cycle is reported, although 4.15 would then need 4.17). What a reader loses today is the warning itself. Write these citations signed, in the form the Conventions and the routes already use (`LocalDifferentsThroughEmbeddings §§1.1 and 1.2`), at the latest when the suppliers have a text in the tree.

## C03 — The route of 2.3(b) shows that the chord does not depend on the lift of the first point only

Line 126 moves the lift of u by l ∈ ℤ² and cancels μ(l, u + v)μ(l, u − v)/μ(l, u)² = φ(l, v)φ(l, −v) = 1; the statement is "equals the value at any lifts". Moving the lift of v by l gives the factor μ(l, u + v)·μ(−l, u − v)/μ(l, v)² = (ε(−l)/ε(l))·φ(l, u + v)φ(l, v − u)/φ(l, v)² = ε(−l)/ε(l), which is 1 because σ is odd (EllipticCurveEnvironments §2.6(c)), so its derivative ε at lattice points is even. One clause in the route closes it.

## C04 — 3.12(d) quantifies over a set S of primes that its statement never uses

"Let S be a finite set of primes containing every bad prime. For all large u, for every M ≥ 1 …" (line 375): neither the hypothesis on M and T nor the conclusion mentions S, so the statement is the one for S the set of bad primes, and the reader wonders what S constrains. It is needed in (c), through Input. Drop the first sentence of (d), or say "with S the set of bad primes" in its route.

## N01 — Two packages add a section 0.36 to HeightsRationalPointsAndObstructions

The accepted design of EllipticCurveEnvironmentsPartII plans its own §0.36 there (Tate's limit under an approximate upper parallelogram inequality; `packages/EllipticCurveEnvironmentsPartII/design/README.md`, the last entry of its contracts). The second to merge renumbers its addition and its citations.

## N02 — Three Checks use a section their needs line does not list

The third Check of 3.7 uses the shift of 4.14(c); the Checks of 2.2 and 2.4 use the Checks of EllipticCurveEnvironments §3.9 (2.2 lists §§1.1 and 3.10 only, 2.4 none of that roadmap). Mark them "used by the Check only", or list them (none creates a cycle).

## N03 — Suggested extra Check for 4.16(i) after R02

On y² = x³ − x, where Ш(W/ℚ)[2] = 0 (TateShafarevichFiniteness §3.1, Checks), the repaired statement says that no twist of W(ℂ) has period 2; the bijection alone says nothing about periods.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | LocalDifferentsThroughEmbeddings 1.1 | yes (accepted design on the board) | yes | (d) z ∈ K iff fixed by the fixer; (e) rational iff fixed by AutC |
| 2.2 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (a) number field containing a finite subset of alg; finite orbit gives alg |
| 2.2 | EllipticCurveEnvironments §1.1 | yes (open head) | yes | (b) grids, #G_n = n² for n ≥ 1 |
| 2.2 | EllipticCurveEnvironments §3.10 | yes | yes | (c)–(d) action through coordinates |
| 2.3 | EllipticCurveEnvironments §1.1 | yes | yes | lifts, torus |
| 2.3 | EllipticCurveEnvironments §2.5 | yes | yes | lead = ε on the lattice, σ off it |
| 2.3 | EllipticCurveEnvironments §2.6 | yes | yes | (c) lead has no zero, lead(0) = 1, period law |
| 2.3 | EllipticCurveEnvironments §3.10 | yes | yes | (d) |
| 2.3 | EllipticCurveEnvironments §4.11 | yes | yes | (c) factorisation and parallelogram law of N_w; (d) N_w(0) = 0 |
| 2.3 | EllipticCurveEnvironmentsPartII 2.7 | yes (accepted design) | yes | (a)–(b) |
| 2.3 | EllipticCurveEnvironmentsPartII 2.8 | yes | yes | (a) quadratic functions, f(nx) = n²f(x) |
| 2.3 | EllipticCurveEnvironmentsPartII 3.11 | yes | yes | (a)–(b) transport ratio and its four-term law |
| 2.3 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | (b)–(d) slack, Z ∈ [1/s, s], δ-identity |
| 2.3 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (d) |
| 2.3 | LocalDifferentsThroughEmbeddings 4.10 | yes | yes | worlds and |·|_w |
| 2.3 | LocalDifferentsThroughEmbeddings 4.11 | yes | yes | (a) place_K(w) = place_K(w′) iff w = w′·g, g fixing K |
| 2.4 | LocalDifferentsThroughEmbeddings 4.12 | yes | yes | (b) monotone, invariant; (c) asum(log\|x\|) = 0, \|x\|_w = 1 almost everywhere |
| 2.4 | EllipticCurveEnvironmentsPartII 2.8 | yes | yes | (a) |
| 2.4 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | (b) s_w = 1 over good primes |
| 2.4 | HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz) | added by this package as §0.36 | yes | cited as a layer on the needs line: C01 |
| 2.5 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (e) isometry on padAlg e; (f) density |
| 2.5 | LocalDifferentsThroughEmbeddings 4.10 | yes | yes | (a) \|n\|_w for integers |
| 2.5 | EllipticCurveEnvironments §3.9 | yes | yes | (c) x(P) = x(Q) iff P = ±Q |
| 2.5 | EllipticCurveEnvironments §3.10 | yes | yes | (a) |
| 2.5 | EllipticCurveEnvironmentsPartII 2.7 | yes | yes | (a), (d) every ξ is an x(P) |
| 2.5 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | (b) |
| 3.6 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (e) |
| 3.6 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (f)–(g) actions, defined over K, fld_K |
| 3.6 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (a) alg ⊆ padAlg e; (d) pads with one absolute value |
| 3.7 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (e)–(h) |
| 3.8 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (b)–(c) restrictions are the [K : ℚ] ring maps |
| 3.9 | EllipticCurveEnvironments §1.1 | yes | yes | (b) G_m ≅ (ℤ/m)² |
| 3.9 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (e) fixing a generated field |
| 3.9 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (c) index of the fixer; (e) Galois criteria |
| 3.10 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (e) |
| 3.10 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | (b) inertia e fixes padQ e |
| 3.10 | LocalDifferentsThroughEmbeddings 4.10 | yes | yes | (a) \|n\|_w = 1 iff p ∤ n |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (accepted design) | yes | (a) law 2; (c) consequences |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | the class holds |
| 3.10 | EllipticCurveEnvironmentsPartII 2.7 | yes | yes | (b)–(d), at every place over a prime |
| 3.10 | EllipticCurveEnvironmentsPartIII 1.1 | no accepted text | not readable | R01; the filed form has (e) |
| 3.11 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (b) statements 7 and 8, as quoted |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | law 9 |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (e′) |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 3.11 | EllipticCurveEnvironmentsPartIII 2.9 | no accepted text | not readable | R01 |
| 3.12 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (a) adelicCost |
| 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | (c) |
| 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 3.13 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (b) |
| 3.13 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | pads, restrictions |
| 3.13 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | (a) localDiff |
| 3.13 | EllipticCurveEnvironmentsPartII 2.7 | yes | yes | (a) ρ_e |
| 3.13 | PressureLawsAndTaggedPackets Conventions | yes (open head) | yes | R_K |
| 3.13 | PressureLawsAndTaggedPacketsPartIII Conventions | yes (open head) | yes | Unram, diffLog |
| 4.14 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (a)–(c) |
| 4.15 | EllipticCurveEnvironments §3.9 | yes | yes | (c)–(d) |
| 4.15 | EllipticCurveEnvironments §3.10 | yes | yes | (a)–(d) |
| 4.15 | EllipticCurveEnvironments §4.11 | yes | yes | (c) |
| 4.15 | EllipticCurveEnvironmentsPartII 3.13 | yes | yes | existence of the metric datum, no hypothesis |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.10 | no accepted text | not readable | R01 |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.11 | no accepted text | not readable | R01 |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.13 | no accepted text | not readable | R01 |
| 4.15 | EllipticCurveEnvironmentsPartIII 4.17 | no accepted text | not readable | R01; the filed form has (a), for elliptic curves over ℚ |
| 4.15 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (d) |
| 4.15 | LocalDifferentsThroughEmbeddings 3.5 | yes | yes | (c) ht = `NumberField.absLogHeight₁` = psum of log⁺ |
| 4.15 | LocalDifferentsThroughEmbeddings 4.12 | yes | yes | (a)–(b) |
| 4.16 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (a) extension of automorphisms |
| 4.16 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (b) every ring map of an algebraic field into ℂ_p is a restriction of a pad |
| 4.16 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (a) |
| 4.16 | PadicPeriodRings §1.1 | yes (main) | yes | isometric extension of automorphisms of the algebraic closure to its completion |
| 4.17 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (b) |

## The supplier addition

`additions/quadratic-cauchy-schwarz.md`, HeightsRationalPointsAndObstructions §0.36: read as a statement. It belongs to that roadmap and to its Layer 0 (it complements §0.21, whose form b(P, Q) = ĥ(P + Q) − ĥ(P) − ĥ(Q) has the same normalisation, so the bound 2√ĥ(P)·√ĥ(Q) is right); it is in the form of the layer's last unit §0.35 (a `###` heading, a paragraph with an inline needs clause, a Checks list); the id 0.36 is free on main; it is general (any abelian group); its route closes (0 ≤ q(mx + ny) = m²q(x) + mn·b + n²q(y) for n ≥ 1, density, Mathlib `discrim_le_zero`, whose hypothesis is exactly nonnegativity at every real argument); the three Checks hold (2xy on ℤ; x² − y² gives 0 ≤ −4, false; a finite group gives 0 ≤ 0). The pinned Mathlib has the inequality only for a bilinear form with values in its ring of scalars (`LinearMap.BilinForm.apply_sq_le_of_symm`, Mathlib/LinearAlgebra/SesquilinearForm/Basic.lean), and the pinned Tau Ceti has no such inequality for its canonical height or for `TauCeti.QuadraticMap.ofParallelogram` (searched both). No record line, no gap, no source line. One remark: N01.

## Checks run

```text
depcheck: 174 roadmaps, 1018 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The second result is read with C02 and R01.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) sizes | t = 1 | D = 2^(2·10^10); log D = 100B·log 2 = B·log P; g = 2 log D = 4·10^10·log 2 = 200B·h | holds; source has t ≥ exp(10^100), a = 200, A = 2000, C = 2·10^7, B = 2·10^8 | none |
| 1.1(c) tag | b = 0 | Σ x_i q_i + z = horiz + z; source: Σ (x_i + b·e_i)·q_i + z, edge: all \|e_i\| ≤ 1 and e ≠ 0 | same | none |
| Conventions, cocycle law | g = conjugation, h(∛2) = ζ₃∛2 | x(ghQ) = ζ₃²∛2, x(hgQ) = ζ₃∛2 | left law only | none |
| 2.2 Checks | y² = x³ + 1 | roots −1, (1 ± √−3)/2; 2·(2, 3): slope 2, x = 4 − 4 = 0, y = 2·2 − 3 = 1 | (0, 1), order 3; (2, 3) order 6 | none |
| 2.3(c) | Q = 0; Q = P | chord(P, 0) = 1; chord(P, P) = lead(2u)/lead(u)⁴, green(2P) = \|chord\|·green(P)⁴ | consistent with N_w(2P) = 4N_w(P) | none |
| 2.3(b) lifts | move u by l; move v by l | φ(l, v)φ(l, −v) = 1; ε(−l)/ε(l) = 1 | holds; route covers u only | C03 |
| 2.3(d) | q = 1; q = −x² on ℤ, c = 0 | 2 ≠ 4 at x = y = 0; −x² ≤ 0 | holds | none |
| normalisation of the height | Z ∈ [1/s, s] | −log green = ½ log⁺\|x\| − ½ log Z; ĥ_K = [K : ℚ]·lim h(x(2ⁿP))/4ⁿ | height = ĥ_K/(2[K : ℚ]) = (O)-height; agrees with HeightsRationalPointsAndObstructions §§0.19 and 0.24 Checks and Tau Ceti `heightO_eq` | none |
| 2.4(b) sums | s empty; #s = 2 | 0 ≤ 0; (√a + √b)² ≤ 2(a + b) | holds | none |
| 2.4(c) | ℤ, n²; ℤ², x² − y² | (2xy)² = 4x²y²; b = 0 − 1 + 1 = 0, 0 ≤ −4 false | q ≥ 0 needed | none |
| 2.5(a) | y² = x³ + 1, p = 2, 3, 5 | bad: 2, 3; \|N\|_e ≤ 2^(−n) < 1/s_e; at 5: 1·1 | holds | none |
| 2.5(b) | p = 5, n = 1; p = 2 | ρ = 25^(−1/2) = 1/5; \|2t³\| = \|t\|³/2, \|t\|⁶/4 ≤ \|t\|² fails as \|t\|⁴ ≥ 16 | holds, p = 2 included | none |
| 3.6 laws | g fixing padQ e | first and second law give ctr(e∘g) = ctr(e); e′ with the same absolute value: ctr(e) = ctr(e′) | consistent | none |
| 3.7 Check 3 | shift of trivial twist by Q | g∗Q = g·Q − (g·Q − Q) = Q | field ℚ | none |
| 3.8(d) | H = ℤ/2 on {1, 2}, A = {1}, B = {2}, {1, 2}; A = ∅ | orbit 2 > 1: h = 1 works; 2 = 2: every h fails; h = 1 | sharp | none |
| 3.9(b) | m = 1, 2; x³ + x + 1 | 1; ℚ(√−3), 2 \| 6; disc −4 − 27 = −31, values 3, −1 at ±1 | degree 6 ≤ 16 | none |
| 3.10(e) | y² = x³ + x at 3; y² = x³ + 1 at 3; p = 2 | Δ = −64, 3 ∤ Δ, reduction x³ + x nonsingular mod 3; Δ = −432; 2 \| Δ always | holds | none |
| 3.11(b) statement 7 | Galois K, ramification e \| n | v_p(disc)/n ≤ 1 − 1/e + v_p(e) ≤ 1 + v_p(n) | diffLog ≤ log p − log‖n‖_p | none |
| 3.11(c) | ℚ(i), S = {2}, m = 1 | log 2 ≤ log 2 + log 2 + 0 | holds | none |
| 3.12(b) | f fixing the splitting field | c(g⁻¹fg) = c(g⁻¹) + g⁻¹c(g) = c(1) = 0; degree ≤ m²·m⁴ | Galois, m⁶ | none |
| 3.12(d) | M = 1; constant | adelicCost ℚ = 100; 100·49 + 8 = 4908 ≤ P⁴ = 2^(400t) | holds; S idle | C04 |
| 3.13 | source Input, Fine, Often, Approx | P ≤ log p ≤ 2P, p ≤ M, log M ≤ P^103, P^(10B)-hard; log deg ≤ P^110, R ≤ P^900, L√L; 1 − P^(−200), X^20√X, X^(−40) | identical constants | none |
| 4.14(b) | orbit of size n | s = g·s + n·c(g), n·c = ∂(−s) | period divides n | none |
| 4.14(e) | n = 0; n = 2, period(2T) = k | period(T) ≤ 0 false; 2k·class = 0 | n ≠ 0 needed | none |
| 4.15(c) | P = 0; K ⊇ ℚ | both sides 0; ĥ_K = [K : ℚ]·ĥ_ℚ | holds; `canonicalHeightQuadratic_eq_iff` asks elliptic, which 4a³ + 27b² ≠ 0 gives | none |
| 4.16(f) | twist T, p and ℝ | c(g) = ∂(−ctr(e₀))(g) on the fixer of padQ e₀; Aut(ℂ/ℝ) = {1, conjugation} | locally trivial; image exactly Ш_loc | none |
| 4.16(h) | j′ = j∘τ | σ\|′ = τ⁻¹σ\|τ; difference = coboundary of j(a(τ)) | holds | none |
| 4.16(i), Lean | (ℤ/2)² against ℤ/4; infinite Ш | bijections exist in both | statement too weak | R02 |
| 4.17(a) | d = 2, r = (log 13)/2; r < 0 | −3, −4, −7, −8, −11, 5, 8, 12, 13 and ℚ: ten; empty | holds | none |
| 4.17(e), Lean, second theorem | N = 0, 1; N ≥ 2; order 0 | trivial twist: order 1, killed by 1, so hypothesis false; periods ≤ N − 1; order 0 impossible (period ≥ 1) | true; hypothesis equivalent to bounded periods | none |
| Lean `Twist` | fields against 3.6(a) and the source structure | `h.trans g` = g∘h; `g.trans e` = e∘g; padQ e as e⁻¹(ℚ_p); real point existential | same object | none |
| Lean `finite_twistClasses_nsmul_eq_zero` | m = 1; m = 0 excluded by `hm` | {0}; all classes | holds | none |

## Verified sound

- Declarations read: 11 of `Suggested.lean` (8 definitions, 3 theorems) and its 2 proved examples, each against its elaborated type and its README clause. No sorry'd data, no `set_option`, no `lemma`, no padding (the two examples test the left-action convention and non-emptiness of `Twist`). The three headlines stated are the transports 4.16(i) and 4.17(e); the forms on a metrized theta model are named in the module docstring as not statable, correctly: `ThetaModel` and `MetrizedThetaModel` belong to EllipticCurveEnvironments, which is not at the pins.
- Targets read: 17 sections, 69 lettered clauses, every route.
- Checks tested: 49 in 17 blocks, and the 3 of the added unit; 51 recomputed, none false, none vacuous. Not recomputed: the value i of φ(l, v) in the second Check of 2.3, which rests on a convention of EllipticCurveEnvironments that I did not open.
- Locators verified: OAI26TSF, 4 of 4 (the sequence (1.1) and Definition 1.2 on printed p. 2, Definition 2.2 on p. 17, Proposition 2.4 on p. 18, running heads read; OAI26TSF lines 93, 99, 830, 858) and the 8 comparison items against lines 830–877; OAI26lib, 11 of 29 files (Base, Twist/Defs, Twist/Approx, Twist/Hard, Twist/Zero, Twist/ZeroCost, Twist/GridBounds, Descent/Class, Descent/Frame, Descent/Local, Descent/Bounded), every declaration named for them in 1.1, 3.6, 3.8, 3.12, 3.13, 4.14, 4.15(a)–(b), 4.16(d)–(e) and 4.17 present with the restated statement.
- Library names: 34 Mathlib and Tau Ceti declarations opened at the pins, among them `NumberField.finite_of_discr_bdd`, `Subgroup.exists_index_le_card_of_leftCoset_cover`, `MulAction.index_stabilizer`, `discrim_le_zero`, `WeierstrassCurve.sha`, `WeierstrassCurve.mem_sha_iff`, `WeierstrassCurve.finite_torsionBy_sha`, `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff`, `NumberField.absLogHeight₁_eq_div`, `TauCeti.QuadraticMap.map_nsmul_of_parallelogram`.
- Sibling citations checked: 72 rows above, 66 confirmed in the cited text, 6 not readable (R01); comparison citations confirmed on main: HeightsRationalPointsAndObstructions §§0.19–0.21, 0.24, 1.18, EllipticCurves §§4.2, 4.3, 7.1, ExplicitNumberFields §0.7, SchemeAndStackFoundations §3.6, TateShafarevichFiniteness §3.1 with its Check on y² = −(x⁴ + 1).
- Ownership: twists by cocycles on Aut(ℂ) with centres, the grid field and Ш_loc have no second owner on main or at the open heads listed; the closest roadmaps (EllipticCurveEnvironments, TateShafarevichFiniteness, EllipticCurves) cite or are cited. TateShafarevichFiniteness §3.1(a) (finite iff finite exponent) is about Ш itself, 4.17(d)–(e) about twists.
- Policy: the pull request changes only the package folder; no pull-request number, process word, machine path or line-number locator in the README or docstrings.
- Filed text: 18 sections compared; departures: none (§§1, 6, 8 and 14 are carried as corrected under F01 of the design review, checked against that finding; §4(c) is cited at the section this package adds; §13(c) is stated here, the filed supplier LocalDifferentsThroughEmbeddingsPartIII existing nowhere).

## Not verifiable

- The six clauses of EllipticCurveEnvironmentsPartIII (R01): no design of it is on this branch.
- The 18 files of OAI26lib not opened (Green/*, Pad/*, Twist/Basic, Field, Hull, Grid, Inertia, Descent/Eval, Lift, Statement, Seed/Approx, Comparator, RankCircuits/Place/Wild): their locators in 2.2–2.5, 3.6(b), 3.7, 3.9, 3.10, 3.11(c) and 4.16(a)–(c) were not compared.
- The elaboration of `Suggested.lean`: no build was run in this pass; the types were read from the elaborated signatures supplied with the package.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean`'s `Twist`, `boundary`, `TwistClassGroup`, `Twist.cls`, `Twist.KilledBy` follow openai/math, lean/OAI/NumberTheory/ShaFiniteness, files Twist/Defs.lean and Descent/Class.lean, field for field (names `coc`, `ctr`, `boundary` shared); Apache-2.0 with an unfilled copyright line.
- **Not tested.** OAI26lib carries every locator line; 11 of its 29 cited files were read, and its folder tree only through the README's locators.
- **Sources.** The three Lean headlines are the clauses 4.16(i) and 4.17(e), argued in the README; the collection's Lean carries the theta-model forms 4.16(d)–(e) and 4.17(c)–(d) (Descent/Local.lean, Descent/Bounded.lean, read).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2cfe5a61c9eaad9c0cbe6c297fcbec6e4134c2d3", "job": "RT-EllipticCurveTorsorPoints~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
