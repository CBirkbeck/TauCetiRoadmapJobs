# FIX-DESIGN-StefanichRings~2: repair of the review of the design (round 2)

Files changed: `packages/StefanichRings/design/README.md`, `packages/StefanichRings/design/plan.json`,
`packages/StefanichRings/sources.toml`. The review's findings F01–F04 are called R01–R04 in its own tables.

## F01 (P2) — applied

Summary headlines now name this roadmap's own results (§§3.5/5.2, 4.5, 5.3–5.5, 6.2). §§0.3, 2.2, 3.2, 3.4, 3.7,
4.3, 4.4, 4.7 cite RationalAnalyticPrismatization §§0.1–0.4 by parts instead of restating; every-κ definitions are
marked kept variants. Scope ownership, coincidence table, Needs/Dependencies lines, supplier contract, Downstream
consumers and plan suppliers/consumers updated.

Verified on main: `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` §0.1 states `StRing`, Gestalten, maps,
`(B/A)_n`, Gest Proposition 6.2 and the five laws; §0.2 Proposition 6.6; §0.3 Propositions 6.10, 6.13 and the 6.14
criterion; §0.4 Propositions 6.18, 6.20, 6.21 with Lemma 6.22's consequence, all for "the uncountable regular cardinal
of the Conventions", on which Layer 0 does not depend. What stays owned here is listed in Scope: the every-κ
definitions, naturality/transitivity, κ-presented algebras, base change and comparison maps, Gestalten of anima,
Lemma 6.15, rigidity for every `M ∈ CAlg(2Pr)` with the *IsRigid* comparison, the corrected relative algebras of
6.10 (ii) (RationalAnalyticPrismatization §0.3 repeats the notes' `CAlg(A_m)`), the coalgebras of suave maps, 7.5,
Lemma 6.22 in general, Layers 5–6. Same pattern elsewhere: §§0.1, 0.2, 1.1, 1.2, 1.6, 2.1, 3.1, 3.3, 3.6, 4.2 got a
one-clause coincidence note and the citation in *Needs:*. Plan targets 2.2, 3.4, 3.7, 4.7 now have kind `cited`.

## F02 (P1) — applied

§4.3 (i) "dually, the comparison maps of §0.5 are equivalences for m ≥ n" → relative algebras of the base change are
`Hom(g^*_m (B/A)^!_m, 1)`; the comparison map is the canonical `g^*_m Hom((B/A)^!_m, 1) → Hom(g^*_m (B/A)^!_m, 1)`,
an equivalence when `(B/A)^!_m` is dualizable. New Check: `ℕ_X` over `Gest(D(ℚ))`, failing at m = 0. §0.5's
closing sentence corrected likewise.

Recomputed: `(ℕ_X/X)^!_0 = ⊕_ℕ ℚ` (§5.3 (a)), `Hom(⊕_ℕ ℚ[x], ℚ[x]) = ∏_ℕ ℚ[x]`, `(∏_ℕ ℚ) ⊗ ℚ[x]` = sequences of
polynomials of bounded degree, missing `(x^i)_i`; at m = 1, `⊕_ℕ D(ℚ) = ∏_ℕ D(ℚ)` is self-dual (PresentableNCategories
§§1.5, 6.1 Checks). Gest proof of Proposition 6.18 (Gest lines 2155–2196) gives exactly the duals. Pattern sweep:
§§2.2 (ii), 3.2 (iii), 5.3 route (b) and 6.3 (a) use affine/prim base change or duals of coalgebras only; unchanged.

## F03 (P2) — applied

§4.1 now first states, for all objects, that `X ↦ X^* = Hom_M(X, 1)` is a pseudofunctor from the 1-cell opposite of
`h₂^κ M` to `h₂^κ M`, so `F ⊣ G` gives `G^* ⊣ F^*` (Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`); the
biequivalence and "if and only if" stay for dualizable objects; §4.2's second bullet cites it.

Checked: 1-cells of `h₂^κ M` are the morphisms of M (κ-compact objects of `Hom_M(X, Y)`, PresentableNCategories §§0.2,
7.1), so `F^*` is a 1-cell; in Mathlib's `Bicategory.Opposite.bicategory` (2-cells unreversed) the unit
`𝟙 ⟶ f ≫ g` and counit `g ≫ f ⟶ 𝟙` of `f ⊣ g` are those of `g.op ⊣ f.op`. On the §4.1 Check (`⊔ ⊣ Δ` on
`Ani × Ani`) it gives `fold ⊣ Δ`, as before.

## F04 (P2) — applied

New §4.8 (belongs with EnhancedDerivedSheaves Layer E5:abstract, said there and in Scope): (a) symmetric monoidal
`Cᵒᵖ`, coalgebras as `CAlg(Cᵒᵖ)ᵒᵖ`; (b) left adjoints of symmetric monoidal functors are oplax; (c) `Hom(−, 1)` lax,
dualizing coalgebras to algebras. Cited from §§4.2, 4.3, 4.5 and Conventions; GeneralizedCohomology contract's "left
adjoint oplax" removed; plan gap and HA manifest entry added.

Verified: GeneralizedCohomology §2.11 on main constructs only relative right adjoints and `R^⊗`; EnhancedDerivedSheaves
E5:abstract.1–.3 (main) and the open heads state no opposite structure (searched "oplax symmetric monoidal",
"opposite symmetric monoidal", "commutative coalgebra"). (c) is the same pattern: §4.2 claimed the dual "as a
commutative algebra". Locators read in HA (author PDF): Remark 2.4.2.7 p. 294 (HA line 11127), Remark 5.2.2.19 p. 828
(line 31404), Remarks 5.2.5.8/5.2.5.10 pp. 860–861 (lines 32565, 32587), Corollary 7.3.2.7 p. 1292 (line 49482).

## C01 (small correction) — applied

§4.4 split as in §§0.3–0.4: "*Every regular κ.*" definition and its bullet, then "*κ uncountable:*" Proposition 6.20
(now cited from RationalAnalyticPrismatization §0.4). Plan 4.4 statement mirrors the split.

## C02 (small correction) — applied

§0.2 *Needs:* gains §1.1; §0.3 *Needs:* gains §1.1 and drops §1.5 (Proposition 6.2 is now cited). Layer 0
Dependencies: "§1.1 (for §§0.2–0.3), which needs §0.1 only"; Layer 1 Dependencies: "§0.1 (for §§1.1, 1.2 and 1.5…)
and §§0.2–0.3 (for §1.6)". Plan prerequisites follow; DFS finds no cycle.

## C03 (small correction) — applied

§5.5 (a) route now lists the diagonal after fibre G as a monomorphism of anima (fibres empty or a point) and the
later ones as equivalences (fibre a point), with §5.3 (d) for each: `Fun(∅, D(R))` is the zero ∞-category, its
object going to the zero object; over a point the identity.

## N01 (format note) — applied

Conventions, "Statement level": "A proof follows the cited proof, and the inputs it uses are listed on the *Needs:*
line" → "The inputs of the cited proof are listed on the *Needs:* line; a proof may take another route."

## N02 (format note) — applied

Layer 5 Examples: "is 0-proper and exactly not n-affine" → "is 0-proper and not n-affine".

## Checks

- **Dependency check** (gate on the edited README):

  ```text
  candidate: StefanichRings is not in the merge order yet; checked as if placed after PresentableNCategories (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 166 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The unedited README gives 165 edges on today's corpus; the one new edge is
  RationalAnalyticPrismatization (on main, earlier in the order).
- **`roadmaps resolve`**: no cross-roadmap citation and no Lean name found nowhere. It did not check names outside
  TauCetiRoadmap; checked by hand at the pins: Mathlib `CategoryTheory.Pseudofunctor` (`Bicategory/Functor/Pseudofunctor.lean:56`),
  `CategoryTheory.Pseudofunctor.mapAdjunction` (`Bicategory/Adjunction/Basic.lean:376`), `Bicategory.Opposite.bicategory`
  (`Bicategory/Opposites.lean:154`); Tau Ceti `SSet.SymmetricMonoidal` and `SSet.SymmetricMonoidalFunctor`
  (`AlgebraicTopology/Quasicategory/SymmetricMonoidal.lean:123, 160`). None in Mathlib has `Adjunction.op`; the
  reversal under the 1-cell opposite is stated in §4.1.
- **plan.json**: `validate_plan` returns no problem; design summary `7 layers, 37 targets, 67 tests, 4 gaps (4 for
  suppliers)`; target prerequisites acyclic; every section's in-roadmap and cross-roadmap *Needs:* agree with its plan
  prerequisites (scripted comparison, 0 mismatches). The hand-compact layout is preserved (serializer round-trips the
  original byte for byte).
- **Elaboration**: none; the design stage has no `Suggested.lean` (README Conventions: no headline is statable at the
  pins), so there is no `#check` comparison to run.
- **Sources**: HA recorded through the sources service (author page, certified, same sha256 as AnalyticStacks' HA);
  no text was missing, `needs-references.toml` not written.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.1 pseudofunctor `X ↦ X^*` | M = `1Pr`, X = Ani, Y = `Ani × Ani`, `⊔ ⊣ Δ`; F = id; X = 0 | `Δ^* = ⊔`, `⊔^* = Δ`, so `G^* ⊣ F^*` reads `⊔ ⊣ Δ` on duals; `id^* = id`; `0^* = Hom(0, 1) = 0` | true | stated for all objects |
| §4.2 dual of `(B/A)^!_m` | `Gest(D(k × k))`, m = 0; identity | `Hom(k ⊕ k, k) = k × k = (B/A)_0`; `(A/A)^!_m = 1`, `Hom(1, 1) = 1` | true | projection-formula line added |
| §4.3 comparison map | `ℕ_X` over `Gest(D(ℚ))`, g to `D(ℚ[x])`, m = 0, 1; g = id | m = 0: `(∏ℚ)⊗ℚ[x] → ∏ℚ[x]` misses `(x^i)_i`; m = 1: `⊕_ℕ D(ℚ[x]) = ∏_ℕ D(ℚ[x])`; g = id gives identities | true as restated | F02 |
| §0.5 closing sentence | `R → S` affine, base change to T; `ℕ_X` | `S ⊗^L_R T` equivalence; suave case fails at m = 0 | true as restated | F02 |
| §3.2 (ii) relative algebras | `colim_i k[x_1..x_i]` over k, n = m = 0 | `(B/A)_0 = k[x_1, x_2, …] = colim` in `CAlg(A_1) = CAlg(D(k))`; `CAlg(A_0)` meaningless | corrected form true | kept as own |
| §4.4 split | κ = ℵ₀ | definition only at every κ; Proposition 6.20 needs §4.3 (uncountable) | consistent | C01 |
| §4.8 (a) | C = `(Ani, ×)` | `Aniᵒᵖ` with × is cocartesian, so every anima is uniquely a commutative coalgebra via its diagonal | true | new |
| §4.8 (b) | diagonal `Ani → Ani × Ani`, L = ⊔; F = id | oplax map `(a×c) ⊔ (b×d) → (a⊔b) × (c⊔d)`, counit `∗ ⊔ ∗ → ∗`; id trivially | true | new |
| §4.8 (c) | `D(k)`, X = Y = `⊕_ℕ k`; X = k | `(∏k)⊗(∏k) → ∏_{ℕ×ℕ} k` injective, image finite-rank, misses identity matrix; X = k: isomorphism | lax, strong on dualizables | new, with Check |
| §5.5 (a) fibres | G = ℤ/2, R = ℚ, n = 0 | fibres `B(ℤ/2)`, ℤ/2 (two points), then ∅ or ∗ (monomorphism), then ∗; `lim_∅ : 0 → D(ℚ)` hits 0, colimit-preserving, compact, linear | true | C03 |
| Summary headlines | §§3.5, 5.2, 4.5, 5.3 (c), 5.4, 5.5, 6.2 (b)–(d) | each headline's hypotheses equal its section's; "0-étale" added to the two-level list as in §6.2 (d) | true | F01 |
| §§2.2, 3.4, 3.7, 4.7 (cited) | as in the review's table | statements unchanged, now cited | true | F01 |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.2, 0.3, 1.1, 1.2, 1.6 | RationalAnalyticPrismatization §0.1 | yes (main) | yes | `StRing`, maps, `(B/A)_n`, Proposition 6.2, laws |
| 2.1, 2.2 | RationalAnalyticPrismatization §0.2 | yes | yes | definition, Proposition 6.6 and laws |
| 3.1, 3.2, 3.3, 3.4, 3.6, 3.7 | RationalAnalyticPrismatization §0.3 | yes | yes; 6.10 (ii) misprinted there, corrected form owned here | |
| 4.2, 4.3, 4.4, 4.7 | RationalAnalyticPrismatization §0.4 | yes | yes | 6.18, 6.20, 6.21, dualizable objects preserved |
| 4.3 (Check) | PresentableNCategories §§1.5, 6.1 | yes (#5451 head) | yes | κ-semiadditivity; `Ani^S` self-dual for `|S| < κ` |
| 4.8 | EnhancedDerivedSheaves §§E5:abstract.1–.2 | yes (main) | yes | symmetric monoidal ∞-categories, lax functors, `CAlg` |
| 4.8 | GeneralizedCohomology §2.11 | yes (main) | yes | relative right adjoint of a monoidal functor, applied to `Fᵒᵖ` |

## Ownership

Checked against main and the 39 open roadmap pull requests listed for this job (`roadmaps grep`, `roadmaps show
PresentableNCategories`): RationalAnalyticPrismatization Layer 0 (main) owns the coinciding statements and is now
cited; PresentableNCategories §5.3 (open head) already names it as owner of `StRing`. No roadmap or open head states
the content of §4.8; HabiroCohomologyFoundations on main records the same missing input as a gap of
EnhancedDerivedSheaves (`gap:oplax-dual-fibration`). No declaration name is involved (no `Suggested.lean`).

## For the maintainer

- The design no longer follows `target.md`'s "RationalAnalyticPrismatization Layer 0 is replaced, not consumed": main
  has priority, so this roadmap consumes it. Whether ownership should ever move is the humans' question the review
  raised.
- RationalAnalyticPrismatization §0.3 repeats the notes' misprint in Gest Proposition 6.10 (ii) (`CAlg(A_m)` for the
  relative algebras of a filtered colimit, which should be `CAlg(A_{m+1})`); a later revision of that roadmap may fix it.
- §4.8 is stated here with plan gap `opposite-monoidal-structures-and-oplax-adjoints` (supplier StefanichRings, like
  the three existing gaps). EnhancedDerivedSheaves is on main, so the package stage may instead port it as an
  addition at the end of Layer E5:abstract (next free id `E5:abstract.6`) and cite that; it would also answer
  HabiroCohomologyFoundations' gap.
- The review's "Questions for the author" (a route sentence for §1.4; an ℵ₀ negative Check for §§1.3–1.4) were left
  unanswered: neither is a finding and both would add text beyond the findings.
