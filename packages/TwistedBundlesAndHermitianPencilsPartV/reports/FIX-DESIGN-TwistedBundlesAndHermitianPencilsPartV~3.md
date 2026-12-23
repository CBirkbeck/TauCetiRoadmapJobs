# FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartV~3

This round repairs the review REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV~2 of the design at
head c088534. Two files changed: `packages/TwistedBundlesAndHermitianPencilsPartV/design/README.md`
and `design/plan.json`. `sources.toml` is unchanged, as no new work is cited. Both findings are applied.
All four small corrections are applied, and so are format notes N01–N03. N04 asks for no change to the
text; it is recorded for the maintainer below.

## F01 (P2) — applied

`TwistedBundlesAndHermitianPencilsPartIII 20.1` → `TwistedBundlesAndHermitianPencilsPartIII §20.1`, and
likewise `§20.2`, `§§24.1 and 24.2` and `§25.1`. This covers the *Needs:* lines of 1.1, 1.2, 3.1, 4.1,
8.3, 12.2, 12.3 and 12.4 and the Dependencies paragraphs of Layers 1, 2 and 4. In 4.1 the name and the
sign are now on one line. Scope and the Part III contracts carry the sign too.

**The pattern beyond the listed lines.**

- 11.2(b) names deformation data and sufficiency, but its *Needs:* line had no Part III citation at all.
  It now has TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2.
- The same line now also lists the other sections its statement cites: Part IV §0.3 (pair classes),
  TwistedBundlesAndHermitianPencils Conventions (iii) (root data) and §4.4 (curve-zero classes), and
  RankGapsOnThickCrossesPartII §15.2 (compressed families). The Layer 3 Dependencies paragraph matches.
- The prose form "TwistedBundlesAndHermitianPencilsPartIII, its section 20.1" is kept outside those
  lines, as the review allows.
- In plan.json, the Part III prerequisites now read `§20.1` and so on, and 11.2 gained the same
  prerequisites.

**Outcome of the checks.**

- The section check now reports 11 Part III lines, each `no roadmap has that name`, as the review
  predicted. Part III is in the merge order (line 309) but has no content pull request; its package
  review at board commit f972627 asked for changes.
- The worker's dependency graph, `depgraph.supplier_edges`, finds Part III on 14 citation lines in both
  the signed and the bare form. It found 12 before the 11.2 addition. So the merge-order check keeps
  these edges either way.

## F02 (P2) — applied

The 8.3 Check said "every morphism M → N is a nonzero linear form x, y or x + y, which vanishes at one of
the three points". It now says: "Hom(M, N) = H⁰(ℙ¹, O(1)) has the four elements 0, x, y and x + y: the
zero morphism is bijective nowhere, and x, y and x + y vanish at (0 : 1), (1 : 0) and (1 : 1)
respectively."

Other places checked for the same miscount:

- The matching test in plan.json is updated.
- The Check of Conventions (ii) says "every morphism O(1) → O is zero", which is true:
  H⁰(O(−1)) = 0.
- The Check of the planned general-position addition says "no morphism is bijective at all three",
  which is true.

## Small corrections and format notes (applied)

- **C01.** Part IV's design head 0ca853b (its round-2 repair) defines sampling in §2.3 for every n ∈ ℕ
  and every g ∈ Gerb(X), with neutrality on C′ inside the clause. So the review's second option applies.
  - 8.4's "all n ≥ 1 with p ∤ n" becomes "all n ∈ ℕ", as filed §8(d) has it.
  - The sentence on the other n is gone.
  - The route now opens with the empty case: for n = 0 or p ∣ n, no q ≥ 1 has p^q ≡ 1 mod n.
  - plan.json's hypothesis "p ∤ n" becomes "n ∈ ℕ".
- **C02.**
  - The opening of Layer 2 now says that 6.2, the existence statement of 6.3 and 7.3 take p ∤ n. 6.1
    holds for every n ∈ ℕ on every scheme. Matching, smallness, 8.2 and 8.4 are for every n.
  - 6.1 states the filed range, n ≥ 1 with p ∤ n, as a special case of the general statement.
  - plan.json's 6.1 hypothesis becomes "n ∈ ℕ".
- **C03.** DivisorClassesOnSurfacesOverFiniteFields is now called "the planned roadmap … is to
  state/record/write". This applies in the Summary, the Downstream consumers, and the formal-route
  paragraph (twice), and in plan.json's summary and consumer entry. The board holds only its target
  and six design reviews.
- **C04.**
  - The Layer 4 opening and 12.1 now say "over an algebraically closed k" before β_ζ.
    TwistedBundlesAndHermitianPencils §4.4 is stated over an algebraically closed field (its open
    head, #7673).
  - Pattern: 12.1's Check "(0·u)·β = 0" now reads "(0·u)·exp_ζ(π v) = 0". 12.1's Needs and
    Dependencies, and plan.json, now cite TwistedBundlesAndHermitianPencils §4.4.
- **N01.**
  - Conventions (vi) now says what the numbered list is ("the statements from which this roadmap was
    made"), with "an unlettered §k is k.1". It also defines the clause "in particular (the formal
    library's form)".
  - "The specified form" becomes "the formal library's form" in 3.1, 4.1, 8.3, 12.1 (twice), 12.3 and
    the §0.4 contract. In the two Status lines it becomes "the named statement". The 8.3 Status now
    reads "the form given in particular". plan.json is changed in four places.
  - The 8.4 sentence that used the word went with C01.
- **N02.**
  - `Nat.div_add_mod` is in Init/Data/Nat/Div/Basic.lean, line 241, of the pinned toolchain
    v4.37.0-rc1. The 7.1 route, Needs ("Lean core `Nat.div_add_mod`") and Dependencies, and the
    Mathlib contract line now say it belongs to Lean's core library.
  - plan.json keeps `mathlib:Nat.div_add_mod`. The plan validator's prerequisite pattern accepts only
    `mathlib:` or `tauceti:` for library names, and Mathlib imports the core module.
- **N03.** The parenthesis "the only one with a root datum of order a power of ℓ when ℓ = char k" is
  dropped from the Layer 4 Example.
- **N04.** No change to the text. See the maintainer notes.

The reviewer's question on 12.4 led to no change. RankGapsOnThickCrossesPartII §15.3(ii) at 8de18a3
does state bounded exponent without hypothesis, through its §14.3, PlanarPricesInPositiveCharacteristic
§6.4(c) and RankTestsAndBlockApproximation §§4.1, 6.2(a) and 8.7(b). 12.4 keeps the form of filed §12(d)
and of the formal library's instance, whose inputs are class hypotheses. No finding asks for a sentence.

## Checks

Dependency check (`gate --candidate … --only TwistedBundlesAndHermitianPencilsPartV`):

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 301 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The counts moved between runs this session as the index of open heads
was refreshed: 77 roadmaps and 296 edges at one point. In that run the reviewed README and this one gave
the same counts.

Section check (`gate --sections … --name TwistedBundlesAndHermitianPencilsPartV`): 34 findings, every
one `UNRESOLVED: … no roadmap has that name`. 23 are for TwistedBundlesAndHermitianPencilsPartIV, a
board design only; round 1's F01 settled them as not actionable here. 11 are for
TwistedBundlesAndHermitianPencilsPartIII, a board package only (this round's F01). Grouped by README
line:

```
276: PartIII §20.1 (1.1)                315: PartIII §20.1 (1.2)
381: PartIV §1.1, §1.2, §3.1 (3.1)      382: PartIII §20.1 (3.1)
457: PartIV §3.2 (4.1)                  458: PartIII §20.2 (4.1)
648: PartIV §2.2 (7.3)                  725: PartIII §20.1 (8.3)
777: PartIV §2.1, §2.2, §2.3 (8.4)      978: PartIV §1.1, §2.1 (10.3)
1018: PartIV §2.4 (11.1)
1057: PartIV §0.3, §12.1, §2.4, §3.1, §3.2 (11.2)    1058: PartIII §24.1, §24.2 (11.2)
1119: PartIV §0.3, §0.4, §0.7 (12.1)
1158: PartIII §24.1, §24.2 and PartIV §0.3, §12.1 (12.2)
1192: PartIII §25.1 and PartIV §12.1 (12.3)
1223: PartIII §25.1 and PartIV §12.1 (12.4)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); RankGapsOnThickCrossesPartII (#7710 at 8de18a3); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 34 finding(s) against 172ec4b85a2c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The names in the grouped lines are shortened: "PartIII" and "PartIV" stand for
TwistedBundlesAndHermitianPencilsPartIII and TwistedBundlesAndHermitianPencilsPartIV. There is no CYCLE,
HELD, NO-NEEDS or UNSECTIONED line, and no UNRESOLVED line for any other roadmap. The new citations of
TwistedBundlesAndHermitianPencils Conventions (iii) and §4.4 and of RankGapsOnThickCrossesPartII §15.2
resolve at the open heads.

Further checks:

- `roadmaps resolve`: two leads, line 78 (Part IV §1.1) and line 277 (Part III §20.1). Both are the
  board-only suppliers above. No Lean name is unfound.
- Plan: `validate_plan` gives `[]`. `design_summary` gives "5 layers, 26 targets, 29 tests, 6 gaps
  (6 for suppliers)".
- There is no Suggested.lean at the design stage, so no elaboration, `#check @name` comparison or import
  check was run.
- The brief listed no gate failures.
- This round adds no construction, so no new ownership question arises. The new needs are sections of
  the planned owners: Part III, Part IV, TwistedBundlesAndHermitianPencils and
  RankGapsOnThickCrossesPartII.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.3 Check | 𝔽₂, ℙ¹, M = O, N = O(1), points (0 : 1), (1 : 0), (1 : 1) | (x, y, x + y) at (0 : 1) = (0, 1, 1); at (1 : 0) = (1, 0, 1); at (1 : 1) = (1, 1, 0); 0 is 0 at all three. Over 𝔽₄, x + ωy takes ω, 1, 1 + ω | each of the 4 elements fails somewhere over 𝔽₂; 𝔽₄ has a good one | F02 |
| 8.4, n = 0 | β = 1; β = 0 | β = 1: no digit w_1 < 0, so not small and the claim is vacuous. β = 0: small; p^q ≡ 1 mod 0 means p^q = 1, so q = 0, below the threshold 1 | holds | n ∈ ℕ (C01) |
| 8.4, p ∣ n | p = 2, n = 4; p = 3, n = 6 | 2^q mod 4 = 2, 0, 0, …; 3^q mod 6 = 3 for q ≥ 1 | clause empty past threshold 1 | route sentence |
| 8.4, n = 3, p = 2 | q = 2 | 4 = 3·1 + 1; (curv T)^3 = 1 gives (curv T)^4 = curv T = i^*g′ | matching applies | none |
| 8.4 vs Part IV §2.3 | g with g|_D ≠ 1 | Part IV §2.3, Checks: no G′ is neutral on C′, so any templates sample g | no hypothesis (curv T)|_D = 1 needed | C01 |
| 6.1(a), n = 0 | r prime to 0, so r = 1 | 1·1 + β·0 = 1; T = T^1 ≅ T₁^1 = T₁ | holds | every n (C02) |
| 6.1(a), r = 0 | gcd(0, n) = 1 gives n = 1 | 0·α + 1·1 = 1; T = T^1 ≅ T₁ | holds | none |
| 6.1(a), ℤ/6 | r = 2, n = 3 | (−1)·2 + 1·3 = 1; x = 3x − 2x = 3y − 2y = y | holds | none |
| 6.1(b), n = 0 | r = 1 | T^0 = 1 always; M = V(T), tl(M)^0 = 1, T ≅ tl(M)^1 | holds | none |
| 7.2, n = 0 | β = 1; β = 0 | β = 1: no digits, vacuous; β = 0: (T·tl C)^0 = 1 = tl(O), (curv T)^0 = 1 | holds | none (range sentence) |
| 12.1 remark | k = 𝔽_p and k = 𝔽̄_p, N = ℓ ≠ p | §4.4 defines β_ζ(v) := exp_ζ(π v) only over algebraically closed k; over 𝔽̄_p the identity is that definition | needs k algebraically closed | C04 |
| 12.1 Check | x = 0, any u | (0·u)·exp_ζ(π v) = 0 | holds | "β" replaced by exp_ζ(π v) |
| Layer 4 Example | t = 0; κ ≥ 1 since x ≠ 0 and |x| ≤ κ; c_Δ ≥ 1 | H²(X, D; ℤ/1) = 0, v = 0, b = 1 ≤ κ·c_Δ | holds without the parenthesis | N03 |
| 11.2 Needs | each notion in 11.2(b) | deformation data (Part III §24.1: A, ν, S, R_S, L_i, c, κ); sufficiency at n ≥ 1 (§24.2); pair class (Part IV §0.3); root datum, n invertible (Conventions (iii)); curve-zero over algebraically closed k (§4.4); compressed families (RankGapsOnThickCrossesPartII §15.2) | each exists and states the notion; no cycle (all earlier) | added |
| Conventions (vi) rule | filed §1(a), §1(b), §3, §4, §8(d), §11, §12(d) | 1.1, 1.2, 3.1, 4.1, 8.4, 11.1, 12.4 | matches the headings | reworded |
| 7.1, `Nat.div_add_mod` | n = 3, r = 2, v = (2, 1) | core statement n·(m/n) + m % n = m: 3·1 + 1 = 4 = 2·2, 3·0 + 2 = 2 | holds | N02 |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 3.1, 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | package head 3c9022b, line 512; accepted design, line 518 | yes: affine smooth curve B with τ cutting out a k-point, π proper with a split flag (so π flat, RankGapsOnThickCrosses §1.2), fibre inclusion, jets V(t^j) | sign added |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | package head, line 544 | yes: C, Δ with section δ and deg Δ ≥ 0, X with an ample bundle, π, a flag over π with H ⊗ H_x⁻¹ ≅ π^*Δ | sign added |
| 11.2, 12.2 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | package head, line 1158 | yes: deformation data with scalar c ≥ 1 | 11.2 new |
| 11.2, 12.2 | TwistedBundlesAndHermitianPencilsPartIII §24.2 | package head, line 1182 | yes: sufficiency at n ≥ 1 | 11.2 new |
| 12.3, 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | package head, line 1211 | yes: for Y smooth projective integral of dimension 2 (a surface over k, Part I Conventions (ii)), a panel with U.X, D_U smooth and data sufficient at every ℓ^t | sign added |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §0.3 | design head 0ca853b, line 267 | yes: pair classes | new on this line |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii) | open head #7673, line 76 | yes: root data of order n invertible | new |
| 11.2, 12.1 | TwistedBundlesAndHermitianPencils §4.4 | open head #7673, line 777 | yes: curve-zero classes and β_ζ over algebraically closed k | new |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | open head 8de18a3 | yes: compressed families (resolved by the section check) | new |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §2.3 | design head 0ca853b, line 574 | yes: sampling for n ∈ ℕ and every g ∈ Gerb(X), neutrality on C′ inside the clause | statement now every n |

## For the maintainer

- **Unresolved citations.** The 34 UNRESOLVED lines are the true state of supply. They clear once
  Part III and Part IV each have a content pull request. Part IV must also enter the merge order before
  this roadmap.
  - At the package stage, re-run the section check. The board-package-only form of a supplier citation
    may then matter again.
  - The worker's dependency edges are the same in either form (see F01).
- **8.4 rests on Part IV's design at 0ca853b.** There, §2.3 defines sampling for every n and every g.
  If a later Part IV round narrows §2.3 again, 8.4 needs the hypothesis (curv T)|_D = 1, which 11.1
  supplies.
- **N04.** This design plans units at the ends of SchemeAndStackFoundations Layers 0, 2 (two), 3 (two)
  and 4. Part IV's design plans units at the ends of Layers 2 and 3, and RankGapsOnThickCrosses adds to
  Layers 0 and 2. Whichever merges second renumbers its addition and its citations.
- **Ids.** No section id and no name changed, so nothing other roadmaps cite is affected.

## Beyond the filed text

- 11.2's *Needs:* line and Dependencies list every section its statement cites, and 12.1's include
  TwistedBundlesAndHermitianPencils §4.4.
- 6.1 is stated for every n ∈ ℕ, with the filed range kept as a special case. The Layer 2 opening gives
  the range of each section.
- Conventions (vi) now defines the clause "in particular (the formal library's form)".

## Doubts about the filed text

None new. Filed §13(a) cites DivisorClassesOnSurfacesOverFiniteFields §§6–8 and 11, a roadmap with no
text yet. It is carried in prose as a planned roadmap (C03) and makes no Needs edge.

## Filed text

| filed section | where | status |
|---|---|---|
| §1(a), §1(b) | 1.1, 1.2 | same; citation signs only |
| §3, §4 | 3.1, 4.1 | same; citation signs only, and "the formal library's form" in place of "the specified form" (N01) |
| §6(a) | 6.1 | same, carried as a case of the statement for every n ∈ ℕ (C02); the filed range n ≥ 1, p ∤ n is stated in 6.1 |
| §8(c) | 8.3 | same; Check corrected (F02) |
| §8(d) | 8.4 | same: "all n" restored as n ∈ ℕ (was reworded to n ≥ 1, p ∤ n) |
| §12(a) | 12.1 | same; the remark identifying exp_ζ(π v) with β_ζ(v) is scoped to algebraically closed k, as filed §12's opening has it (C04) |
| §12(b)–(d) | 12.2–12.4 | same; citation signs only |
| §13(a) | Scope and ownership, the formal route | reworded: DivisorClassesOnSurfacesOverFiniteFields is described as planned (C03) |
| Why it matters (end goal) | Summary | reworded: the end goal is to be stated by the planned roadmap DivisorClassesOnSurfacesOverFiniteFields (C03) |
