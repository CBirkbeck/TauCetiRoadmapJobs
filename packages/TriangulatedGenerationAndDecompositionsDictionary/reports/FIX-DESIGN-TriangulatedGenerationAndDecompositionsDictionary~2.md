# Repair report: FIX-DESIGN-TriangulatedGenerationAndDecompositionsDictionary~2

Files changed: `packages/TriangulatedGenerationAndDecompositionsDictionary/design/README.md`,
`design/plan.json`, `sources.toml`. There is no `Suggested.lean` at the design stage, so nothing was
elaborated and no `#check` comparison applies.

## F01 (P2) — applied differently

8.1(ii): "δ_t(E₁, E₃) ≤ δ_t(E₁, E₂) δ_t(E₂, E₃)" → the same "when δ_t(E₁, E₂) and δ_t(E₂, E₃) are
both finite". The review's hypothesis (finiteness of δ_t(E₂, E₃) alone) is too weak; see the
evidence below. Added a negative-control Check with both witnesses, a plan test, and "each factor
is finite, as (ii) needs" in (iii).

## F02 (P2) — applied

Layer 3 Examples: "genus g ∈ {4, 6, 7, 8, 9, 10, 12} … with Mukai bundle U" → "even genus
g ∈ {4, 6, 8, 10, 12} (general when g = 4) with Mukai bundle U, of rank 2". The
MinimalModelProgramDictionary contract (README and plan) now names rank-two Mukai bundles in even
genus. No other place lists genera.

## F03 (P2) — applied differently

6.1 no longer defines pretilting or tilting classes, subcategories or objects. It recalls the
tilting-object notion (AiharaIyama2012 Def 2.1(b), (c)), says this roadmap does not own it, and
keeps (ii) as a comparison: tilting objects are the silting objects with negative Hom vanishing.
"Owned here" and Scope leave tilting objects to TiltingTheory, named without a section id.

## C04 (small correction) — disputed

C04 says that 3.1(iv) assumes T essentially small. It does not: it derives this from fullness,
which the Summary's "full … then a basis of K₀(T)" also uses. Adding the hypothesis would make the
Summary differ from the layer. 3.1(iv) now gives the reason in one clause. The Conventions "Size"
line and 3.1(vi) now name where the hypothesis is assumed.

## Evidence for F01

- The review's instance holds. In D^b(k), δ_t(k, k) = 1 by the formula of the second Check
  (H⁰(k) = k, weight e⁰). δ_t(k, 0) = 0 comes from the empty tower, and δ_t(0, k) = ∞. With
  Mathlib's `0 * ⊤ = 0` on `ENNReal`, the inequality reads 1 ≤ 0.
- The review's proposed hypothesis "δ_t(E₂, E₃) < ∞" still fails. The stable category of finitely
  generated k[ε]-modules is triangulated, since k[ε] is self-injective. In it, Ω(k) = εk[ε] ≅ k, so
  Σk ≅ k. Then δ_t(k, k) ≤ inf_n e^(nt) = 0 for t ≠ 0. Since k is not projective, it is nonzero
  there, so δ_t(0, k) = ∞. Take E₁ = 0 and E₂ = E₃ = k: then δ_t(E₂, E₃) = 0 < ∞, the left side is
  ∞, and the right side is ∞ · 0 = 0.
- DimitrovHaidenKatzarkovKontsevich2014 Prop 2.2(a) (DHKK line 178) states the inequality for all
  objects, but its proof (lines 203–209) picks towers within ε of each infimum, so it needs both
  factors finite. The paper's own remark after Def 2.1 (lines 172–174) says that only δ₀ is useful
  for ℤ/2-graded categories, which matches the periodic witness.
- With both factors finite, the inequality holds. The concatenated towers give δ_t(E₁, E₃) ≤ s₁s₂
  for every pair of tower sums, and inf(s₁s₂) = (inf s₁)(inf s₂) on [0, ∞). If one factor is ∞ and
  the other nonzero, the right side is ∞. So the 0 · ∞ cases are exactly the excluded ones.
- Every use in (iii) has finite factors: F^N G ∈ thick⟨G⟩ = T, and G, G′ are split generators. The
  use is unchanged.

## Evidence for F02

- KuznetsovShinder2025 Def 1.2 (line 103–105) defines a Mukai bundle only on a nodal Fano threefold
  "of even genus", with rank 2 in eq. (5). Their p. 2 list (line 48) recalls the earlier result for
  g ∈ {4, 6, 7, 8, 9, 10, 12}, and the abstract (line 12) uses g = 2d + 2 ∈ {4, 6, 8, 10, 12}.
- MinimalModelProgramDictionary §7.4 (at its open head) defines Mukai bundles "of even genus", of
  rank 2.

## Evidence for F03

- TiltingTheory at its open revision (RepresentationTheory pull request) adds §T0.0a, which defines
  `IsTiltingObject T` by Hom(T, T[n]) = 0 for n ≠ 0 and thick(T) = 𝒟, citing AI Def 2.1(b, c), with
  an API built on it. That is the same object as the old 6.1 tilting object.
- On main, TiltingTheory has no tilting objects of a triangulated category. Its scope excludes
  "general tilting-object theory in arbitrary exact categories" and silting. Silting, presilting
  and the Achar–Hardesty reading stay owned here.
- Why not cite §T0.0a: a pull request that revises a roadmap on main is never a dependency, and
  that roadmap is cited as it is on main. So the TiltingTheory bullet in Scope names the roadmap
  and gives no section id. It adds no gate edge: 147 edges before and after.
- The Checks that use tilting objects stay unchanged: the ring A and ΣA, P₂ ⊕ ΣP₁, and the
  classical tilting module. Each now tests the comparison (ii). The plan api
  `tilting_of_strong_full` became a `comparison`.
- This settles the review's "For the human reviewers" question in the direction its smallest change
  proposed. If the maintainers prefer this roadmap as owner, they can restore the old 6.1 text, and
  the TiltingTheory revision would then cite 6.1.

## Evidence for C04

- 3.1(iv), as written: "If the collection is full, T is essentially small, T = ⟨…⟩ by 2.1(i), and
  [E₁], …, [E_n] is a basis". This is a derivation, not a hypothesis. Every object of
  tri⟨E₁, …, E_n⟩ is reached from the ℤ-shifts of n objects by finitely many cones. The Hom types
  are small, so the isomorphism classes form a set. `TauCeti.TriangulatedK0` asks
  `[EssentiallySmall.{w} C]` for some universe w
  (`TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Basic.lean`, the variable lines before
  `def TriangulatedK0`), and w = the Hom universe works here.
- 3.1(vi) does need the hypothesis, since K₀(T) appears before fullness. It now says "If T is
  essentially small and Hom-finite over k", and the plan hypothesis of 3.1 says the same.

## Small corrections and format note (applied)

- C01: 5.1 now says that KuznetsovLunts2015 Def 1.3 is the cocomplete form, for the derived category
  of a smooth DG category (their Def 1.1) with sum-preserving π_*, π*. Restricted to compact objects,
  it gives the pair form with D₀ = D^perf(Y) (KL line 121–128). The plan locator was updated.
- C02: 2.3 now says that FarguesScholze2021 use the phrase "via excision triangles" without
  defining it (FS lines 825, 6450), and that the data and conditions are this roadmap's
  formalisation of it. Cor V.2.3, which is about base change to Spa C (FS line 6641), was dropped
  from the sentence, the References, the plan locator and `sources.toml`. Props VII.7.3–VII.7.4
  stay (FS lines 10585–10627).
- C03: 2.2 now reads "with the octahedral axiom for (iii) and (iv)". The plan hypothesis was
  updated.
- N01: References now give Kuznetsov2008 as "Defs 3.1, 3.2, 3.4, Remark 3.3" (Kuznetsov2008 lines
  416, 422, 430, 443; there is no Def 3.3). The plan 5.1 locator was updated. `sources.toml`
  already listed them so.

## Question for the author (9.1 Remark)

The 9.1 Remark now reads: "Over a field, a cohomologically unital A∞ category is quasi-equivalent
to a strictly unital one (Lyubashenko's replacement theorem, DGAInfinity §3.5)". DGAInfinity §3.5,
on main, states Lyubashenko's replacement theorem. It also states that over a field Lyubashenko's
unitality agrees with `TauCeti.AInfinityCategory.CohomologicallyUnital`. DGAInfinity §3.5 was added
to the 9.1 Needs, the Layer 9 Dependencies, the DGAInfinity contract and the plan (prerequisite and
supplier sections). It adds no gate edge, since DGAInfinity was already a supplier.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 8.1(ii) first inequality, both factors finite | D^b(k): E₁ = E₃ = k, E₂ = 0 | δ(k,0) = 0, δ(0,k) = ∞: excluded | no claim, correct | hypothesis added |
| same | stmod k[ε], t = 1: E₁ = 0, E₂ = E₃ = k | δ(k,k) = 0, δ(0,k) = ∞: excluded | no claim, correct | Check added |
| same | stmod k[ε], t = 1: E₁ = E₂ = E₃ = k | 0 ≤ 0 · 0 = 0 | holds | none |
| same | D^b(k): E₁ = E₃ = k, E₂ = k ⊕ Σk | left side 1; δ(k, k⊕Σk) = 1 + e^t; δ(k⊕Σk, k) ≤ min(1, e^(−t)); right side 1 + e^(−t) (t > 0) or 1 + e^t (t ≤ 0) | 1 ≤ right side | none |
| 8.1(iii) uses of (ii) | F = 0; F = Σ on D^b(k) | δ(G, 0) = 0, factors finite, limit −∞; δ(k, Σ^N k) = e^(Nt), limit t | consistent with Checks | wording only |
| 6.1(ii) tilting ⇔ silting + negative vanishing | A in K^b(proj A); P₂ ⊕ ΣP₁; M = 0 in T = 0 and in T ≠ 0 | Hom(A, ΣⁿA) = 0 for n ≠ 0, both sides hold; Hom(P₂, P₁) = k, both sides fail; thick⟨0⟩ = 0 equals T only when T = 0, both sides agree | holds | restated for objects |
| 6.1(ii) strong full collection | (P₂, P₁) for the quiver 1 → 2 | Hom(P₂⊕P₁, Σᵐ(P₂⊕P₁)) = 0 for m ≠ 0; thick contains P₁, P₂ | tilting, matching the Worked example | none |
| Layer 3 Example, even genus | g = 7 | no rank-2 Mukai bundle in KS Def 1.2 or MMP §7.4 | no longer claimed | restricted |
| same | g = 4 general, g = 6 | KS p. 2: two Mukai bundles for general g = 4; Def 1.2 covers even genus | covered | none |
| 3.1(iv) essential smallness from fullness | T = D^b(mod A), quiver 1 → 2, collection (P₂, P₁) | objects are cones of maps between sums of shifts of P₁, P₂; isomorphism classes indexed by countable data | essentially small | reason added |
| 3.1(vi) | D^b(mod A), quiver, n = 2 | K₀ = ℤ², and an extension would give ℤ³ as a summand | holds | hypothesis made explicit |
| 5.1 KL form on compacts | T = D(X) for a resolution X → Y with Y rational | π*(D^perf(Y)) ⊆ T^c = D^perf(X); π_*(T^c) ⊆ D^b(coh Y); π_*π* = id since Rπ_*O_X = O_Y | pair form with D₀ = D^perf(Y) | wording only |
| 9.1 Remark, over a field | A∞ category over k | DGAInfinity §3.5: Lyubashenko unital ⇔ cohomologically unital over a field, and replacement by a strictly unital one | holds | field hypothesis and citation added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2, Layer 3 Examples | MinimalModelProgramDictionary §§7.2, 7.4 | yes (open head, in the merge order) | yes, for even genus | rank 2, even genus, algebraically closed field |
| 6.1 | TiltingTheory §T2.1 | yes (main) | yes | classical tilting modules (comparison Check) |
| 6.1, Scope | TiltingTheory (no section) | roadmap on main | n/a | plain Scope fact, no edge |
| 9.1 Remark | DGAInfinity §3.5 | yes (main) | yes | Lyubashenko's replacement; agreement with cohomological unitality over a field |
| 9.1 | DGAInfinity §§5.2, 5.4, 5.5 | yes (main) | yes | unchanged |
| 2.3 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E5:presentability.2 | yes (main) | yes | unchanged; only the Fargues–Scholze sentence was changed |
| 5.1 | DGAInfinity §§5.4, 9.1; SchemeAndStackFoundations §§2.18–2.20 | yes (main) | yes | unchanged; only the source sentence was changed |

`roadmaps resolve` on the repaired README: no cross-roadmap citation and no Lean name found
nowhere.

## Checks run

- Plan validator (`design.validate_plan`): `[]`; summary "9 layers, 15 targets, 53 tests, 0 gaps"
  (one test added). `plan.json` keeps its serialisation (indent 1, trailing newline).
- Dependency check, after the edits:

```
candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 147 edges, 0 problem(s)
```

  This has no UPWARD and no CYCLE line, and the edge count is the same as on the unedited head
  (147).
- README: no line over 100 characters, no LaTeX delimiters, no process words.
- Ownership against open pull requests: checked for tilting objects through the TiltingTheory
  revision's head (`roadmaps show TiltingTheory --pr`). DGAInfinity §3.5 was checked on main.
  Otherwise no new object was introduced.

## For the maintainer

- F03 hands tilting objects of a triangulated category to TiltingTheory. When its revision (§T0.0a)
  reaches main, the Scope bullet on TiltingTheory can cite §T0.0a. Until then the text names the
  roadmap only. If the maintainers decide instead that this roadmap owns tilting objects, the
  6.1 text before this repair is the version to restore, and the TiltingTheory revision would then
  cite 6.1.
- No name of this roadmap that other roadmaps cite was changed. Section ids are unchanged. The
  plan api `tilting_of_strong_full` keeps its name and changes its role to `comparison`.
- WrappedFukayaCategoriesDictionary (the planned consumer) uses 9.1, whose statement is unchanged.
  Only the Remark was changed.
