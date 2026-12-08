# FIX-RT-ToricWeakFactorization~1: repair of red-team round 1 (passes a and b)

Four findings (all P2; two of them overlap, so three sections settle them) and the small corrections
and format notes of both passes. Every item has its own section. Files changed:
`packages/ToricWeakFactorization/README.md`, `packages/ToricWeakFactorization/Suggested.lean`,
`packages/ToricWeakFactorization/sources.toml` (one locator). `design/plan.json` is unchanged:
no supplier gap is needed.

## RT-ToricWeakFactorization~1a/F01 (P2) — applied

3.6 keeps the completion-and-cut route for complete support and now says why the cut covers the
region there. For any support the route takes regular subdivisions by lattice-point star
subdivisions (ConeComplexesAndSubdivisions §§8.2, 8.3), joins them by a chain (6.2 (i)), and
applies 3.4. The reviewer's orthant witness is a new Check. *Needs:* and Layer 3 Dependencies are
updated.

Evidence. The witness holds. `ω = {(t,t,u,0) : t ≥ |u|}` meets the lower and upper copies only
where `s = ∓(2t + u) = 0` with `u ≥ 0`, that is in 0, and meets each vertical cone `{(c eᵢ, s) : |s| ≤ c}`
only in 0. So `Γ ∪ {ω}` is a fan, and 1.1 completes it. `d = (1,1,0,0)` lies in the relative
interior of ω and in the region, since `|0| ≤ 2`. Every cone through d contains ω, and ω contains
`(1,1,−1,0)` with `x₃ < 0`. The source takes exactly the cones of the completion whose support lies
in the region (amr1999 lines 417–423, proof of Theorem 2.3).

The complete-support argument was recomputed. A cone with p strictly between the levels and q
outside crosses a level graph at some r in the open segment (p, q). Since `τ ∩ γ` is a face of τ
containing r, it contains p.

The forward use of 6.2 makes no cycle. 6.2 uses 0.4 and 6.1 ("needs neither Layer 1 nor 3.6").
6.1 uses 3.2 and 5.2–5.4, 5.4 uses 4.5, and 4.5 uses 3.3. None of these uses 3.6.

On the witness the new route gives the orthant fan at height 0, which has no circuit. §8.3 returns
Δ itself here, since it keeps the regular cones.

## RT-ToricWeakFactorization~1a/F02, RT-ToricWeakFactorization~1b/F01 (P2) — applied

4.1 now defines the five types by the two extreme coefficients and by k, l (numbers of positive
and negative rays), defines the sign, and reads the source's second cases of types (2), (5) as
`k ≥ 2, l = 1`, sign −. Checks: 2.3's circuit is type (3); a new cone with normal relation
`(2,1;−2,−1)` is type (1).

Evidence: wlodarczyk2009 lines 1165–1187 (the list after Definition 4.2.1) decide the types by
`r₁ = n`, `−r_{k+1} = n`, and `k, l ≥ 2` against `= 1`. On the reviewers' instances the new text
gives the following.

- `(n,1;n,1)`: type (1). `(n;n)`: type (4).
- `(n,1;1)`: type (3). `(n;1,1)`: type (5).

New Check, recomputed:

- Relation: `2(e₁,1) + (e₂,0) − 2(e₃,0) − ((2,1,−2),0) = (0,0,0,2) = 2v₀`.
- Absolute minors with `w₄ = (2,1,−2)`: `|det(e₂,e₃,w₄)| = 2`, `|det(e₁,e₃,w₄)| = 1`,
  `|det(e₁,e₂,w₄)| = 2`, `|det(e₁,e₂,e₃)| = 1`.
- So n = 2 and `k = l = 2`, giving type (1). The sign is + because the extremes are equal and
  `l ≥ 2`.
- π-strict convexity holds: the only linear relation among the `wᵢ` is `(2,1,−2,−1)`, which has
  mixed signs.

Pattern: 4.2–4.5 cite type numbers only, which match the source's types and need no change.

## RT-ToricWeakFactorization~1b/F02, RT-ToricWeakFactorization~1a/C01 (P2) — applied

3.2 now also states that `St(δ) ∪ ∂₋Σ` is a one-circuit cobordism meeting Σ° in `∂₋Σ°`, with Σ
their composite (2.5); a new two-quadrant Check covers this. 3.3's route proves the composite case
and the one-circuit case (fibres lie in one cone; projectivity-function slopes rise along edges),
then composes the pieces.

Evidence. The proof of amr1999 Lemma 4.8 (lines 692–705) composes `ρ·Star(σᵢ)` by
Proposition-Definition 4.6, whose conditions (4.6.2) and (4.6.3) (lines 623–633) are not the full
common boundary of README 2.5. Its one-circuit case is called evident there (lines 696–697).

Two-quadrant witness. `St(δ₁) ∩ Σ°` is `∂₊St(δ₁)`, which lies over `Q₁`, while `∂₋Σ°` also contains
`Q₂ × {0}`. The piece `St(δ₁) ∪ ∂₋Σ` has upper boundary equal to `∂₋Σ°`.

The one-circuit case is the roadmap's own argument, tested on the 2.2 cone star subdivided at
`v = (2,1,1)`, a point of the relative interior of `⟨(e₁,0),((1,1),1)⟩`.

- Circuit A = `⟨(e₁,0),(e₂,0),v⟩` with relation `v − 2(e₁,0) − (e₂,0) = v₀`.
- Circuit B = `⟨(e₂,0),((1,1),1),v⟩` with relation `−(e₂,0) + 2((1,1),1) − v = v₀`.
- The only edge is A → B, across `⟨(e₂,0),v⟩`.
- With `k = −1` at v and 0 at the old rays, the slopes are `c_k(A) = −1 < c_k(B) = 1`.

Pattern: 3.4 and 3.6 compose cobordisms with prescribed common boundaries, so they meet along full
boundaries. 4.5 cites only the statement of 3.3.

## RT-ToricWeakFactorization~1a/C02 (small correction) — applied

3.7 now says three things: either side forces `|Δ| = |Δ′|`; by 6.2 (i) both sides hold when the
supports are equal, so the content lies in the two constructions; and a cobordism with m circuits
gives a chain of length at most 2m. This uses 3.2, where each collapse is at most two steps.

## RT-ToricWeakFactorization~1a/C03, RT-ToricWeakFactorization~1b/C01 (small correction) — applied

First Check of 0.1. Old: "so it is joined to nothing by a chain". New: "so no elementary step
starts or ends at it and a chain joins it only to itself".

## RT-ToricWeakFactorization~1a/C04 (small correction) — applied

2.2, third API bullet. Old: "a cobordism between Δ₋ and Δ₊ is one between the reflected fans
after t ↦ −t". New: "the image of a cobordism Σ between Δ₋ and Δ₊ under t ↦ −t is a cobordism
between Δ₊ and Δ₋, the images of ∂₊Σ and ∂₋Σ being its lower and upper boundaries".

## RT-ToricWeakFactorization~1a/N01 (format note) — applied

References now carry the version whose numbering is cited, as recorded in the manifest:

- Abramovich–Matsuki–Rashid: "numbering of arXiv:math/9803126v2".
- Abramovich–Temkin: "numbering of arXiv:1606.08414v1".
- Bonavero: "numbering of arXiv:math/0011043v1".
- Da Silva–Karu: "numbering of arXiv:0911.4693v1".
- Matsuki: "items of arXiv:math/0006038v1".

## RT-ToricWeakFactorization~1a/N02, RT-ToricWeakFactorization~1b/N01 (format note) — applied

- 1.2: "This route is not printed: … locator alone" → "This route is the roadmap's own:
  Bonavero states the result it serves (1.3) without proof".
- 1.3: see 1b/C02.
- 4.5: "which is why the route is read from" → "and the route is that of".
- Scope: "because a roadmap's Lean file cannot import another's" deleted.

## RT-ToricWeakFactorization~1a/N03 (format note) — disputed

hu2002 (arXiv:math/0004171v1) has a single Lemma 4.1, at line 297, before Definition 4.2. The
second hit at lines 320–321 is the citation of Lemma 4.1 inside the proof of Proposition 4.5: the
extraction breaks the line after "by", so the citation starts a line. The README's citation of
5.3 is unambiguous, and nothing changed.

## RT-ToricWeakFactorization~1b/C02 (small correction) — applied

1.3. Old: "De Concini–Procesi, cited by its locator alone". New: "De Concini–Procesi, the lemma
eliminating the indeterminacy of an equivariant birational map of smooth complete toric varieties
by blowing up orbit closures of codimension two". This is the locator the manifest records for
this waived work. Bonavero's Théorème 3.4 is now marked "without proof".

## RT-ToricWeakFactorization~1b/C03 (small correction) — applied differently

The Summary keeps its four headline theorems, the brief's limit of two to four. The module
docstring now lists the Summary's headlines (3.7, 4.5, 6.1, 6.2) apart from the two Layer 1
results (1.3, 1.4). The Summary's guide says Layer 1 gives Layer 3 collapsible cobordisms between
complete fans. The Lean declarations are unchanged.

## RT-ToricWeakFactorization~1b/C04 (small correction) — applied

2.2, fourth API bullet. Added: the relative interior of τ consists of lowest and highest points.
By the support condition these lie in `|∂₋Σ|` and `|∂₊Σ|`. So τ is a face of a cone of each
boundary, and both boundaries are closed under faces. The reviewer's fan `{τ, ζ}` is not a
cobordism, so it does not contradict the bullet.

## RT-ToricWeakFactorization~1b/C05 (small correction) — applied

`hsupp` is dropped from `reflTransGen_isElementaryStep_iff_exists_cobordism`. Its docstring, README
3.7 and the Summary's chains bullet now cover any two regular fans, noting that either side forces
equal supports. A chain does so by `TauCeti.Toric.Fan.support_starSubdivisionAlong` (σ ≠ ⊥ by
`2 ≤ finrank`). A cobordism does so by `bijOn_lower`, `bijOn_upper` and `mem_support_iff`.

## RT-ToricWeakFactorization~1b/N02 (format note) — applied

2.3. Old: "Włodarczyk 2009, Lemmas 3.4.2 and 3.4.5, Definition 3.4.1". New: "Definition 3.4.1,
Lemma 3.4.2, Corollary 3.4.4 and the fan statement of Lemma 3.4.5" (wlodarczyk2009 lines 1043–1075).
Corollary 3.4.4 is added to the manifest's locator and `cited_for` for wlodarczyk2009.

## RT-ToricWeakFactorization~1b/N03 (format note) — applied

The Check is added to 4.1 as part of the F01/F02 repair. It uses a cone that realises
`(2,1;−2,−1)`, of type (1), contrasted with the type (4) reading, in place of bare coefficient lists.
A two-ray circuit always has normal relation `(1;−1)`, so `(2;−2)` would need null rays.

## Checks run

- **Elaboration.** `lake env lean packages/ToricWeakFactorization/Suggested.lean`, run from the
  content checkout, exits 0. The only messages are six "declaration uses `sorry`" warnings, on the
  six theorems; there are no errors. The Tau Ceti module `TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision`
  was already built.
- **Signatures.** A scratch file with `#check @name` for all 23 declarations elaborates with exit 0.
  Only `reflTransGen_isElementaryStep_iff_exists_cobordism` changed: its type is now
  `∀ … {Δ Δ' : Fan i}, Δ.IsRegular → Δ'.IsRegular → (Relation.ReflTransGen IsElementaryStep Δ Δ' ↔ ∃ Θ, IsCobordism Θ Δ Δ' ∧ … )`.
  This matches README 3.7. The other 22 types are as in the worker's elaborated signatures, and
  none lost a binder (the file has no `variable` line).
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`.
  There is no UPWARD, CYCLE or `moved:` line.
- **Scratch gate.** README, Suggested.lean and metadata.toml were copied into a scratch repository,
  with the base being the package at the head commit, and run through `gate … --base HEAD~1`.
  Every count is 0 and the result is `OK`.

## Adversarial pass on the statements added or changed

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.6, complete-support cut | p strictly between the levels, q above the upper level | crossing r ∈ (p,q) with height = upper level; `τ ∩ γ ∋ r` is a face, so it contains p, contradiction | sound |
| 3.6, any support | orthant of ℤ³ with Δ = Δ′; ℙ² and ℙ¹×ℙ¹ | witness d = (1,1,0,0) uncovered by the cut; new route: Z = Δ, chain of length 0, cobordism = Δ at height 0 (0 circuits); for ℙ² and ℙ¹×ℙ¹ the 6.2 chain of length 3 gives 3 moves for 3.4 | sound |
| 3.6 Check | ω ∩ lower copy, upper copy, vertical cones | `s = ∓(2t+u) = 0` with `u ≥ 0` gives 0; `x = (t,t,u)` a multiple of `eᵢ` gives 0; d between `(1,1,0,−2)` and `(1,1,0,2)` | true |
| 3.2, new clause | one-circuit cone of 2.2; two quadrants | piece = Σ, `Σ° = ∂₊Σ`; piece = `δ₁ ∪ Q₂×0`, its upper boundary {upper cones over Q₁, `Q₂×0`} = `∂₋Σ°` | sound |
| 3.3, composite | two pieces stacked over x | edge from upper to lower piece needs `h(p)−ε ≥ m ≥ h(p)+ε`, impossible | sound |
| 3.3, one circuit | 2.2 cone at v = (2,1,1); two dependent cones over one x | circuits A, B; `c_k(A) = −1`, `c_k(B) = 1`; edge A → B only; fibres: same λ-coordinates since `v₀ ∈ span δ` | sound |
| 3.3, restriction to pieces | a cone of Σ*v of the form `C + ℝ≥0 v` in a piece | smallest cone of Σ containing it has relint meeting the piece, so it belongs to the piece | sound |
| 4.1 types | (n,1;n,1), (n;n), (n,1;1), (n;1,1), circuit of 2.3, new 4-ray cone | types 1, 4, 3, 5, 3 (sign −), 1 (sign +); minors 2,1,2,1 | sound |
| 3.7 remark | 2.4's ℤ³ circuit (m = 1) | chain of length 2 ≤ 2m = 2 | true |
| `reflTransGen_…` without `hsupp` | supports differ | chain: support preserved by each step (σ ≠ ⊥); cobordism: `|Δp| ⊆ |Δm|` by `bijOn_upper` + `mem_support_iff`, `|Δm| ⊆ |Δp|` by `bijOn_lower` + `mem_support_iff` + `bijOn_upper`; both sides false | true |
| 2.2 third bullet | quadrant cone η under `t ↦ −t` | image of `∂₊η` (two cones over the subdivision) becomes lowest; cobordism from the subdivision to the quadrant | true |
| 2.2 fourth bullet | reviewer's `{τ, ζ}`; cobordism of 2.2 | `{τ, ζ}`: boundaries project to different supports, not a cobordism; for a cobordism relint τ lies in `|∂₋Σ|` | true |
| 1.3 locator wording | manifest entry deconcini-procesi1985 | wording agrees with its `locator` | consistent |

## Ownership, suppliers, sources

- **Ownership.** The new text uses only ConeComplexesAndSubdivisions §§8.2, 8.3 (already in the
  supplier contracts) and the roadmap's own 0.2, 2.1, 2.5, 3.2, 3.4 and 6.2. No new object is
  introduced, so no question of ownership against main or the 38 open pull requests listed for this
  job arises. No supplier gap is declared.
- **Sources.** No new source was fetched, and `needs-references.toml` is not written. The only
  manifest change is Corollary 3.4.4 for wlodarczyk2009.

## For the maintainer

- **Changed Lean name.** The signature of `reflTransGen_isElementaryStep_iff_exists_cobordism`
  changed (one hypothesis fewer). No roadmap on main or at an open head cites it (`roadmaps grep`:
  no match).
- **Forward use of 6.2.** 3.6 for arbitrary support now uses 6.2 (i), a later layer. There is no
  cycle, and `design/plan.json`'s internal edges were not editable in this job.
- **Source gaps.** Both gaps are in amr1999, and both are now noted in the README:
  - Theorem 2.3's cut fails for non-complete support.
  - Lemma 4.8 composes closed stars that need not meet along full boundaries.
- **Open author question.** Pass b's question on WeilConjectures §6.3 is not acted on. That section
  states the regular projective refinement inside a route bullet of its own roadmap, so whether
  it gives the support-function form 1.4 needs is a question for its author.
- **Questions for the author** (pass a):
  - The argument for 3.3 is now in the README.
  - The Downstream consumers sentence on the equivariant Bittner presentation is the author's
    inference and is unchanged.
