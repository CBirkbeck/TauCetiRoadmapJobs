# Repair of the design of HyperfiniteLengthCategoriesPartIV, round 2

Review settled: REV-DESIGN-HyperfiniteLengthCategoriesPartIV (four findings F01–F04, all P2; small
corrections C01–C02; format notes N01–N03). Files changed:
`packages/HyperfiniteLengthCategoriesPartIV/design/README.md` and
`packages/HyperfiniteLengthCategoriesPartIV/design/plan.json`. `sources.toml` is unchanged (no new
source: the new comparison cites a roadmap, ContinuousRankLatticesAndFiltrationsPartIV §5.3, read at
the head of its open pull request).

## F01 (P2) — applied

Verified: the house rule writes a supplier section on a *Needs:* line or in a Dependencies paragraph
with the roadmap's full name and a sign; the bare form after a singular opener is the form the tools
drop when this roadmap has a section of that number (it has 1.1, 1.2, 2.5–2.7, 3.8, 3.9, 3.14).

Change: `HyperfiniteLengthCategoriesPartII 2.6` → `HyperfiniteLengthCategoriesPartII §2.6` for all 142
family citations on the 13 *Needs:* lines and four Dependencies paragraphs; the Conventions sentence
prescribing the bare form → the ids k.N are those the three roadmaps' layers are expected to give,
written with full name and sign.

Effect: the section check now lists 71 UNRESOLVED lines, all "no roadmap has that name" (Checks,
below), the true state: HyperfiniteLengthCategories, its Part II and its Part III exist on the board
as filed targets only. They are not planned here (that would plan three roadmaps again); whether
Part IV can be accepted before them is for the maintainers.

## F02 (P2) — applied

Verified by hand and by an exact computation (adversarial table): (Y′ + E)(t) = Y′(t) ⊔ (b ⊓ Y′(t − w))
is Y′(t) for t ≤ τ (as b ≤ Y′(τ) ≤ Y′(t)), b on (τ, τ + w] and ⊥ after, so Y = Y′ + E with E unshifted.

Change, route of the planned MatroidOptimization §4.7: "Y = Y′ + E shifted by τ" → "Y = Y′ + E";
"X + Y = (X + Y′) + E shifted by τ" → "X + Y = (X + Y′) + E", as filed. No other occurrence.

## F03 (P2) — applied

Verified at the head of the open pull request that adds ContinuousRankLatticesAndFiltrationsPartIV:
its §5.3(a) has x^X ∗ x^Y = x^(X+Y) and x^(tX) = t·x^X (t ≥ 0), and §5.3(b) identifies the step
integral of χ − χ(∅) along x^X with the Lovász extension of MatroidOptimization §4.2, which defines
the extension by the discrete sum only. Of the finding's two options, the second: that roadmap is
earlier in the merge order, and an addition to MatroidOptimization (on main) cannot cite it.

Change: the clause "For K = ℝ, L the subsets … so the submodular case is §4.4" deleted from §4.7; its
*Needs:* → Tau Ceti `TauCeti.IsSubmodular`; its last Check defines X_w itself. 3.10's Comparison
links §4.7 to §4.4 through §5.3; §5.3 added to both "Compared only" lists; contract, gap entry and
supplier row updated.

## F04 (P2) — applied

Verified: without the clause, "with §2.2 … the marked elements form a distributive sublattice" did not
follow, since §2.2 says nothing of marks; the clause is true (proof in the new route; computation in
the adversarial table).

Change, 3.14(ii): "…with distributive image), the marked elements form a distributive sublattice" →
"…with distributive image), that homomorphism is onto the marked elements, which therefore form a
distributive sublattice". Route (ii) gains both inclusions of the image; plan.json's 3.14 statement
follows.

## N02 (note) — applied differently

The planned unit stays a bold label in this README: a `### 4.7` heading here would be read as a
section of this roadmap. The plan's gap entry now records that the package writes it as a `### 4.7`
heading in the form of the layer's last unit, stating its own setting in its first sentence. Its
*Needs:* no longer cites §§4.2 and 4.4 (F03), so the remark on their form is moot.

## N03 (note) — applied differently

The filed statement has "(number of support points)·e ≤ mass", which is true; replacing it by "="
would strengthen a filed statement, which no finding calls for. Old → new: "≤ mass" → "≤ mass (an
equality, each support point having weight e)": the filed inequality stays and the equality is said.

## Small corrections and format notes applied

- C01: Summary, fourth headline: "the classes of flags of g-moderate box, up to a chart-tiny
  overlap" → "the points ⟨X⟩ of the flags X of g-moderate box, where ⟨X⟩ ≤ ⟨Y⟩ when the overlap of
  X over Y is chart-tiny" (4.13's definition and order).
- C02: Conventions witness: "…; so a piece vanishes…" → two sentences, the reason being that a piece
  vanishes outside (−b, b] for a G-moderate b and every t in (−b, b] is moderate.
- N01: 3.14's opening: "That roadmap is in a pull request, so the statement is made here, …" → "It
  is stated here at the generality of its home, and is a comparison for 3.9."

## Adversarial pass on the changed statements

Exact computations (scratch script, rationals; lattices: the 16 subspaces of 𝔽₂³ and the pentagon
N5 = {0 < a < c < 1, b}); hand computations marked.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 3.14(ii): U ↦ ⋁_U lo is onto the marked elements | 200 random pairs of step maps in the subspaces of 𝔽₂³ (at most 3 scores each, every subset P of the grid, every c) | 0 upper sets U with ⋁_U lo not marked by U; 0 marked pairs (c, P), of 3278, with c ≠ ⋁ over ↑P or c outside the image | holds | F04 |
| 3.14(ii), degenerate | one score each (hand) | grid {p}, lo(p) = ⊤, hi(p) = ⊥; marked elements {⊥, ⊤} = images of ∅ and {p} | holds | none |
| §4.7 route, induction step | 300 random (X, Y′, b, w) in N5, cuts compared on a half-integer grid | Y = Y′ + E and X + Y = (X + Y′) + E in 300 of 300; with E shifted by τ, in 30 of 300 (τ = 0) | unshifted true | F02 |
| §4.7 route, reviewer's witness | Y′ = const_5, b, w = 1, h = (0, 1, 3, 2, 7) on (0, a, c, b, 1) | Λ_h(Y) = 37 = 35 + 2 = Λ_h(Y′) + Λ_h(E); with E shifted by 5: 72 | unshifted true | F02 |
| §4.7 Check, X_w on {1, 2} | w = (2, 0), (1, 1), (−1, 3) (hand) | integrand 1 on (min w, max w], so Λ_f = 2, 0, 4 = abs(w 1 − w 2), the values of §4.2's first Check | holds | reworded |
| §4.7 Check, pentagon | h = (0, 1, 3, 2, 7); h(1) = 4 (hand) | 0 + 7 − 3 − 2 = 2 ≥ 0; 0 + 4 − 3 − 2 = −1 | holds | none |
| 3.10 Comparison: §4.7 on subsets via §5.3 gives §4.4 | f(S) = (card S)² on {1, 2}; f of §4.2's Check (hand) | (card S)²: extension 1, 1 at (1, 0), (0, 1) and 4 at (1, 1), so 2 < 4, not subadditive, not submodular, not convex (§4.4's Check); f: abs(w 1 − w 2) subadditive, f submodular | consistent | new sentence |
| 3.10 Comparison: homogeneous ⇒ (convex ⇔ subadditive) | proof (hand) | convex: f(x + y) = 2f((x + y)/2) ≤ f(x) + f(y); subadditive: f(λx + (1 − λ)y) ≤ λf(x) + (1 − λ)f(y), using f(cx) = cf(x) for c ≥ 0 (§4.2) | holds | none |
| Summary, fourth headline | 4.13 opening (hand) | ⟨X⟩ ≤ ⟨Y⟩ iff over(X, Y) chart-tiny; ⟨X⟩ = ⟨Y⟩ iff d₁(X, Y) chart-tiny | agrees with 4.13 | C01 |
| Conventions, pieces off moderate t | t = H, a piece on (−b, b], b G-moderate (hand) | H > b, so F(H) = 0 | holds | C02 |
| 2.5(a) equality | e = 3/10 on (−7/10, 11/10]; e = 1/3 on (0, 1/10] (hand) | 6·3/10 = 9/5 = mass; 0·1/3 = 0 = mass | equality | N03 |

## Checks

Dependency check (`gate --candidate`), after the edits:

    candidate: HyperfiniteLengthCategoriesPartIV is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 137 roadmaps, 669 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (`gate --sections`), after the edits: 71 findings, every one an UNRESOLVED line of the
form "no roadmap has that name" for HyperfiniteLengthCategories (29), HyperfiniteLengthCategoriesPartII
(24) and HyperfiniteLengthCategoriesPartIII (18); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no
other UNRESOLVED line. Its two summary lines:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31)
    sections: 71 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The 71 lines, whole:

| kind | file:line | citation | message |
|---|---|---|---|
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §2.5 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §3.6 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §3.7 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §3.8 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §4.10 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategoriesPartII §1.2 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategoriesPartII §2.7 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategoriesPartII §4.10 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:66 | HyperfiniteLengthCategoriesPartII §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:95 | HyperfiniteLengthCategories §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:95 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:95 | HyperfiniteLengthCategoriesPartII §1.2 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:95 | HyperfiniteLengthCategoriesPartII §3.8 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:95 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:122 | HyperfiniteLengthCategories §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:122 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:122 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategories §2.5 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategories §4.10 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategories §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategoriesPartIII §3.13 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:163 | HyperfiniteLengthCategoriesPartIII §4.16 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategories §2.5 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategories §4.10 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategories §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategories §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §1.1 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §1.2 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §2.6 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §2.7 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §3.8 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §4.10 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:213 | HyperfiniteLengthCategoriesPartII §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:246 | HyperfiniteLengthCategories §4.10 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:246 | HyperfiniteLengthCategories §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:246 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:285 | HyperfiniteLengthCategoriesPartIII §2.8 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:285 | HyperfiniteLengthCategoriesPartIII §3.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:285 | HyperfiniteLengthCategoriesPartIII §3.13 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:285 | HyperfiniteLengthCategoriesPartIII §3.14 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:285 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:333 | HyperfiniteLengthCategoriesPartII §2.6 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:333 | HyperfiniteLengthCategoriesPartII §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:333 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:364 | HyperfiniteLengthCategories §2.5 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:364 | HyperfiniteLengthCategoriesPartII §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:364 | HyperfiniteLengthCategoriesPartII §4.13 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:364 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:364 | HyperfiniteLengthCategoriesPartIII §4.16 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:410 | HyperfiniteLengthCategoriesPartIII §3.13 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:410 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:447 | HyperfiniteLengthCategoriesPartIII §3.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:447 | HyperfiniteLengthCategoriesPartIII §3.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:530 | HyperfiniteLengthCategoriesPartII §1.2 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:530 | HyperfiniteLengthCategoriesPartII §2.6 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:530 | HyperfiniteLengthCategoriesPartIII §1.1 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategories §3.8 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategories §4.11 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategories §4.12 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategories §4.9 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategoriesPartII §1.2 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategoriesPartII §2.6 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategoriesPartII §2.7 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategoriesPartII §3.8 | no roadmap has that name |
| UNRESOLVED | TauCetiRoadmap/HyperfiniteLengthCategoriesPartIV/README.md:566 | HyperfiniteLengthCategoriesPartII §3.9 | no roadmap has that name |

These lines are the true state of the citations F01 made readable; they are no defect of the
statements, and no edit of this package can resolve them, because the three cited roadmaps exist as
filed targets on the board only (no design, no pull request, no line of the merge order). They
resolve when those roadmaps are written with the ids the Conventions name. As it stood, the README
gave 0 findings only because the bare form hid these citations.

`roadmaps resolve` after the edits: the same three leads as before (the family's names, Conventions
line 30); ContinuousRankLatticesAndFiltrationsPartIV §5.3 resolves; no Lean name found nowhere.

Lean: a design has no `Suggested.lean`; nothing was elaborated.

## For the maintainer

- Part IV cites HyperfiniteLengthCategories, PartII and PartIII on 13 *Needs:* lines (71 distinct
  citations); it cannot merge before them, and the section check blocks until they exist with the
  expected ids. Acceptance of this design before Parts I–III have designs is a decision for the
  maintainers.
- The planned MatroidOptimization §4.7 (gap `lovasz-extension-along-chains`) no longer contains the
  identification on the subsets of a finite set, and its *Needs:* no longer cites §§4.2 and 4.4. Its
  theorem, which SamplingFromExpandingNetsPartII cites, is unchanged. The identification is owned by
  ContinuousRankLatticesAndFiltrationsPartIV §5.3.
- No id or name of this roadmap changed; no consumer citation is affected.
- The review's two questions for the author (the scale of Part II §3.8(c) used in 4.13(c); the home
  of 3.14) are not findings and no text changed for them; 3.14's home stays as filed.

## Filed text

| Filed section | Where | Row |
|---|---|---|
| Scope paragraph, "Owned elsewhere; notation" (the citations of Parts I–III) | Conventions, "The family" | reworded: the ids are written with the full name and the section sign; the section check refuses all of them (no roadmap of those names yet), recorded under Checks above; the family's sections are listed under their suppliers in Exact supplier contracts |
| §§1–13, their Needs (Part I, Part II, Part III) | *Needs:* lines and Dependencies paragraphs of 1.1–1.4, 2.5–2.7, 3.8–3.11, 4.12, 4.13 | reworded (sign added); carried as filed; refused by the section check as above |
| §5(a), mesh measure | 2.5(a) | same; the filed "≤" stays, with the remark that it is an equality (N03) |
| §9, addition "Two finite chains in a modular lattice" | 3.14 | reworded; the filed clause that U ↦ ⋁_(p∈U) lo(p) maps the upper sets of S × T onto the marked elements is restored beside the citation of ContinuousRankLatticesAndFiltrations §2.2 (F04) |
| §10, addition to MatroidOptimization (route) | MatroidOptimization §4.7, Exact supplier contracts | same as filed: "Y = Y′ + E" and "X + Y = (X + Y′) + E" (F02) |
| §10, addition to MatroidOptimization (the clause on the subsets of a finite set) | 3.10, Comparison | cited: ContinuousRankLatticesAndFiltrationsPartIV §5.3 (F03). It differs from the filed clause in being real-valued (as the filed clause, K = ℝ there) and stated for a weighted finite set (the weights do not enter its (b)); "so the submodular case is §4.4" is carried in 3.10's Comparison as what follows through it |

## Beyond the filed text

- 3.14 route (ii): the converse inclusion of the image (an element marked by P is the join over the
  upper set generated by P).
- 3.10 Comparison: the sentence on convexity and subadditivity of a positively homogeneous function.
- 2.5(a): the remark that the filed inequality is an equality.
- §4.7: its last Check states its own step map X_w and computes the integrand.

## Doubts about the filed text

- None new. Filed §5(a)'s "≤" is an equality (already noted by the design).
