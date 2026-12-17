# FIX-RT-ContinuousRankLatticesAndFiltrationsPartII~1

This round settles red-team round 1 on head 0d788a3. Both passes, `RT-ContinuousRankLatticesAndFiltrationsPartII~1a` and `~1b`, are "accepted" with no finding (no F or R item). Pass a has six small corrections and one format note. Pass b has one small correction and two format notes. a/C05 and b/C01 are the same claim and are settled together. Every item was checked against the sources, the base at its open head, CATZeroSpaces on main and LengthSpacesAndPointedLimitsDictionary at its open head. All of them are applied. One part of a/C06 is applied in a sharper form, and a/N01 and b/N01 are applied with their pattern.

Edited files: `packages/ContinuousRankLatticesAndFiltrationsPartII/README.md`, and `packages/ContinuousRankLatticesAndFiltrationsPartII/sources.toml` (only the version note of AAC26). These files are unchanged: `Suggested.lean`, `metadata.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`). The README cites no new source and no new locator. No Lean name was added, removed or renamed.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/C01 (small correction) — applied

Route of 8.1(a): "Base 4.4, 5.1(b) and 7.2(b)." → "Base 4.4 and 5.1(b), and 7.2(b) here." Route of 9.1(a): "by base 7.1 and 7.2(b)." → "by base 7.1, and 7.2(b) here."

Evidence. At its open head, base 7.2(b) is "m(x ∗ y) = m(x) + m(y) and m(shift_c(x)) = m(x) + c·val(⊤)". That gives neither the pairing formula nor ‖w‖² = ∫ a² dμ_w. The section actually used is 7.2(b) of this roadmap: ⟨x, y⟩ = M(x, y) and ‖x‖² = ∫ a² dμ_x. Values recomputed:
- 8.1(a) with φ = ψ = id, x = 1_ℓ and y = 1_(ℓ′) in K²: d² = rel(ℓ, ℓ′) + rel(ℓ′, ℓ) = 1, and ∫ st dν = val(ℓ ⊓ ℓ′) = 0.
- 9.1(a) for the pair 1_ℓ, shift_(−1)(1_(ℓ′)): ν = (δ_(1,−1) + δ_(0,0))/2, so ∫ (s + t)² dν = 0.

The *Needs:* lines of 8.1 and 9.1 already list 7.2.

Pattern. I grepped every list that starts with "base"/"Base" and runs on with section numbers. All 22 such lists cite only base sections. That includes "base 1.3(b) and 4.2" in 9.2, where base 4.2 is the rank measure. These two routes were the only mixed lists.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/C02 (small correction) — applied

Conventions, **Routes**: "the cited sections of CATZeroSpaces and ContinuousRankLatticesAndFiltrations" → "the cited sections of CATZeroSpaces, LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations".

Evidence. The route of 6.1(b) and its *Needs:* line rest on LengthSpacesAndPointedLimitsDictionary 2.1. At that roadmap's open head, 2.1 is "Rescaled spaces": `Rescaled c X` with metric c·d, complete exactly when X is. The README cites no other roadmap: the dependency check counts the same three suppliers.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/C03 (small correction) — applied

2.1 opening: "… x ∈ X, and K, K_n ⊆ X closed, convex and nonempty." → "… x ∈ X, and K_n ⊆ X closed, convex and nonempty." (a) now opens "Let K ⊆ X be closed, convex and nonempty". (b) now says "put K = ⋂_n K_n, which is closed and convex but may be empty".

Evidence. The mathematics was right; only the standing hypothesis contradicted (b). Values recomputed: for the half-planes K_n = {v ≥ n}, K = ∅ and d(0, p_n) = n is unbounded. For the discs of radius 1 + 1/n and x = (3, 0), K is the unit disc and d(x, p_n) = 2 − 1/n ≤ 2. An intersection of closed convex sets is closed and convex, and ∅ is convex. The route's "If K ≠ ∅, r_n ≤ d(x, K)" is unchanged.

Pattern. Two other places use 2.1(a): 2.2(b) applies it with K = X, which is nonempty because a probability vector has at least one point, and 2.1(c) uses only the K_n. Neither needs a change.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/C04 (small correction) — applied

2.3(b) gains "The existence of a fixed point is the fixed point theorem CATZeroSpaces 4.2; new here are the bound d(q, x) ≤ r and the location of q, both of which hold for the circumcentre of the orbit." Its route notes it is that of 4.2. 4.2 joins the 2.3 *Needs:*, the Layer 2 Dependencies and the contracts.

Evidence. On main, CATZeroSpaces 4.2 is `exists_forall_smul_eq_of_isBounded_orbit`: a group acting by isometries on a complete CAT(0) metric space with a bounded orbit has a fixed point. The hypothesis d(g·x, x) ≤ r bounds the orbit (its diameter is at most 2r), so the existence clause of 2.3(b) is exactly 4.2. The bound and the location need the circumcentre, so the route still goes through 4.1, as the reviewer says.

Values recomputed. For the reflection of ℝ with x = 3 and r = 6, 4.2 gives the fixed point 0, the circumcentre of {3, −3}; d(0, 3) = 3 ≤ 6 and 0 ∈ [−3, 3]. For the rotation by π/2 with x = (1, 0) and r = 2, the fixed point is 0 at distance 1. For ℤ acting on ℝ by translations the orbit is unbounded, and neither statement applies.

Note for the maintainer. The previous repair round took 4.2 off this *Needs:* line because the route then used a step from inside 4.2's proof. 4.2 now comes back for a different reason: the statement cites it as its existence half. The route keeps the 4.1 argument. The scope line "circumcentres and the fixed point theorem (4.1–4.2)" is now matched by a citation.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/C05, RT-ContinuousRankLatticesAndFiltrationsPartII~1b/C01 (small correction) — applied

Conventions, **Sources**: "The terms geodesic point, box sum (with its symbol ⊞) and opposite are the source's." → "The terms geodesic point and opposite are the source's, and its box, written ⊞₂ there, is the box sum ⊞ here."; "a chosen midpoint" → "the existence of CN points for all pairs". The AAC26 version note in `sources.toml` changes likewise.

Evidence, from the cached AAC26 files:
- SS/CAT0Geometry/RadialMetricAction.lean defines `box` as 2 times the chosen midpoint, with the infix `⊞₂` (AAC26 lines 27–28 of that file's extraction).
- SS/CAT0Geometry/IsCompleteCAT0.lean declares the class as an extension of `CompleteSpace` that asks, for every pair, for the existence of a point satisfying the CN inequality at every z (AAC26 lines 17–19 of that file's extraction).
- The midpoint is chosen afterwards, outside the class: `geodesicPoint` by choice and `mid` at time 1/2, in SS/CAT0Geometry/IsClosedConvexNonempty.lean (AAC26 lines 24–25 of that file's extraction).

Pattern. I searched the README, `Suggested.lean`, `sources.toml` and `metadata.toml` for "box sum", "chosen midpoint" and "source's". The only other attribution was the version note, which now reads the same way. The Lean docstrings use "box sum" as this roadmap's own term and attribute nothing to the source.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/C06 (small correction) — applied

The scope's base 11.4 bullet gains "The ultralimits of filtrations that the base leaves to this roadmap are 6.3 for X_i = 𝔉(L_i), which are Hadamard spaces with cone structures by 7.2, and o_i = const_0: by 6.3(a) and (b), their rescaled ultralimit is a Hadamard space with a cone structure." "Not in this roadmap" gains the base 11.4 comparison.

Evidence. The base's scope, at its open head, assigns "ultralimits of filtrations" to this roadmap. 7.2 makes each 𝔉(L_i) a Hadamard space with cone point const_0. So 6.3(a) and 6.3(b) apply with o_i = const_0. I named 6.3(a) as well as (b), because Hadamard comes from (a).

The new "Not in this roadmap" item reads: "a comparison of the ultralimit of the cones 𝔉(L_i) with the cone 𝔉 of the ultraproduct lattice of base 11.4, which neither this roadmap nor the base states". It is a definite exclusion, not a deferral, and it requests nothing from anyone.

The comparison is not a formality, which is why it is excluded rather than stated by assertion. Take the measure algebra of [0, 1] for every i, a nonprincipal 𝒰 on ℕ, s_i = 1, and x_i the filtration of √i·1_([0,1/i]).
- ‖x_i‖² = 1, so [x] lies at distance 1 from the cone point.
- Each value (x_i)_a with 0 < a ≤ √i has measure 1/i → 0. So the coordinatewise filtration in the ultraproduct is const_0.

So the naive map loses mass, and an exact statement would need a uniform-integrability condition that neither roadmap plans.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1a/N01 (format note) — applied

The *Needs:* lines now mark what only the Checks use. In 6.2: "…; in the Checks only, base 11.4." In 7.2: "…; in the Checks only, base 1.4(b) and Tau Ceti `TauCeti.FiniteMeasuredSets`."

Pattern. I did the same for every other Checks-only item of the supplier contracts:
- 4.4 gains "in the Checks only, Mathlib `ConvexCone`".
- 10.3 gains "in the Checks only, Tau Ceti `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries`".
- 8.1 gains "in the Checks only, base 6.4", for its uniform-variable Check, which cites base 6.4, Checks. That Check's value d² = 1/(3n²) is the base's. The base 6.2, 6.4 contract line now says "6.4 also in the Checks of 8.1".

I scanned every Check for supplier names. The only remaining one, base 8.3 in 7.3, is a comparison ("which base 8.3 does not cover"), not a use.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1b/N01 (format note) — applied

The 4.6 *Needs:* line changes from "4.4, 4.5." to "4.1, 4.2, 4.4, 4.5.", and the 7.2 *Needs:* line gains base 5.3. The Layer 4 Dependencies now say "4.6 uses 4.1–4.2 and 4.4–4.5", and the Layer 7 Dependencies list base 5.3.

Evidence.
- The 4.6 route uses 4.2(d): a·y′ is an opposite of a·y, since a·(y ⊞ y′) = (a·y) ⊞ (a·y′).
- It also uses 4.1(b): E(a·y, a·y′) = E(y, y′), since the pairing sum scales by a.
- 7.2(a) calls (𝔉(L), d) a Hadamard space, which needs base 5.3 ("d is a metric").

Pattern. A script compared the section numbers cited in each route with the section's *Needs:* line, separately for this roadmap's own sections, the base's and CATZeroSpaces's. It found two more omissions:
- The Lean sentence of 9.2 writes μ_x({a}) "by base 1.3(b) and 4.2", but base 4.2 was not on the 9.2 line. It is now, and the Layer 9 Dependencies say "base 1.3, 4.2–4.3 and 8.1".
- The 10.3 route uses the slice measure σ_(h,S) of base 4.3(e). The line gained base 4.3, along with its Dependencies and the base 4.2, 4.3 contract line ("Used in 8.1, Layer 9 and 10.3").

The script's other hits are false positives. "2.1 there" in 6.1 is LengthSpacesAndPointedLimitsDictionary 2.1. "7.2(b) here" in 8.1 and 9.1 is already listed. Base 8.3 in 7.3 is a comparison.

## RT-ContinuousRankLatticesAndFiltrationsPartII~1b/N02 (format note) — applied

Route of 10.3(b): "starting at a_0 < 0, where the first step costs nothing." → "starting at a_0 < 0. The first step contributes a_0·(val(S) − val(S ⊓ h_(a_0))) = a_0·σ_(h,S)((−∞, a_0)), the term of the upper sum on (−∞, a_0); it lies between ∫_(t<a_0) t dσ_(h,S)(t) and 0."

Evidence.
- Base 4.3(e) gives σ_(x,S)([a, ∞)) = val(S ⊓ x_a) with total mass val(S). So val(S) − val(S ⊓ h_(a_0)) = σ_(h,S)((−∞, a_0)).
- t < a_0 < 0 on that set gives the two bounds.
- σ_(h,S) ≤ μ_h has a finite second moment, so ∫_(t<a_0) t dσ → 0 as a_0 → −∞. The term is therefore kept as part of the Riemann–Stieltjes sum, and it vanishes in the limit.

Values in the rank-two example of 10.3 (h_a = K², ℓ₀, 0 with jumps at ∓2, val = dim/2):
- For S = ℓ ≠ ℓ₀, σ_(h,ℓ) = (1/2)δ_(−2). At a_0 = −1 the term is −1·(1/2 − 0) = −1/2, which lies between ∫_(t<−1) t dσ = −1 and 0. ⟨1_ℓ, h⟩ = −1 = deg(ℓ).
- At a_0 = −3 the term is 0.
- For S = ℓ₀, σ = (1/2)δ_2 and ⟨1_(ℓ₀), h⟩ = 1.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.1(b), intersection possibly empty | half-planes v ≥ n; discs of radius 1 + 1/n, x = (3, 0) | K = ∅, d(0, p_n) = n unbounded; K = unit disc, d(x, p_n) = 2 − 1/n ≤ 2, p_n → (1, 0) | true both ways | wording (C03) |
| 2.1(a), K nonempty | K = X in 2.2(b); arc in the circle of length 4 | f(X) closed convex in Hadamard Y; nearest point of the arc = image of proj | true | none beyond C03 |
| 2.3(b), existence = CATZeroSpaces 4.2 | reflection of ℝ, x = 3, r = 6; rotation by π/2, x = (1, 0), r = 2; ℤ on ℝ | fixed point 0, d = 3 ≤ 6, 0 ∈ [−3, 3]; d = 1 ≤ 2; unbounded orbit, no fixed point | true | sentence added (C04) |
| 8.1(a) citation | x = 1_ℓ, y = 1_(ℓ′) in K² | d² = 1, pairing 0 | true | locator (C01) |
| 9.1(a) citation | 1_ℓ and shift_(−1)(1_(ℓ′)) | ∫ (s + t)² dν = 0 | true | locator (C01) |
| 10.3(b) route, first step | rank-two example, S = ℓ, a_0 = −1 and −3; S = ℓ₀ | −1 ≤ −1/2 ≤ 0; term 0; ⟨1_ℓ, h⟩ = −1, ⟨1_(ℓ₀), h⟩ = 1 | true | wording (N02) |
| scope: 6.3 for X_i = 𝔉(L_i) | constant L_i = K² with principal 𝒰, s_i = 1 | ultralimit = 𝔉(K²), Hadamard cone (7.2) | true | sentence added (C06) |
| scope: comparison with base 11.4 excluded | √i·1_([0,1/i]) in the measure algebra of [0, 1], nonprincipal 𝒰 | ‖x_i‖² = 1; coordinatewise filtration const_0 of norm 0 | not an isometry without more hypotheses | exclusion added (C06) |
| Conventions on AAC26 terms | RadialMetricAction.lean, IsCompleteCAT0.lean, IsClosedConvexNonempty.lean | `box` = 2·mid with infix ⊞₂; class = CompleteSpace + ∃ CN point; `mid` chosen outside the class | true | wording (C05/C01) |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head) | yes | `Rescaled c X`, distance c·d, complete exactly when X is |
| 2.1 | CATZeroSpaces 2.1, 3.1, 3.3 | yes (main) | yes | unchanged citations |
| 2.3 | CATZeroSpaces 3.3, 4.1 | yes (main) | yes | nearest points; unique circumcentre |
| 2.3 | CATZeroSpaces 4.2 | yes (main) | yes | `exists_forall_smul_eq_of_isBounded_orbit`, bounded orbit has a fixed point |
| 6.2 | base 11.4 | yes (open head) | yes | Checks only: ultraproduct of continuous rank lattices |
| 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4 | yes (open head) | yes | unchanged citations |
| 7.2 | base 5.3 | yes (open head) | yes | "d is a metric" |
| 7.2 | base 1.4(b) | yes (open head) | yes | Checks only: the measure algebra as a continuous rank lattice |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes (open head) | yes | 5.1(b) and 4.4 for (a) |
| 8.1 | base 6.4 | yes (open head) | yes | Checks only: uniform variable, d² = 1/(3n²) |
| 9.1 | base 4.2, 4.3, 7.1 | yes (open head) | yes | 7.1 for μ_(x∗x′) as the image of ν under s + t |
| 9.2 | base 1.3, 4.2, 4.3, 8.1 | yes (open head) | yes | 4.2 rank measure μ_x |
| 10.3 | base 1.3, 3.1, 3.2, 8.1 | yes (open head) | yes | unchanged citations |
| 10.3 | base 4.3 | yes (open head) | yes | 4.3(e) slice measures, σ_(x,S)([a, ∞)) = val(S ⊓ x_a), σ_(x,⊤) = μ_x |
| Scope | base 11.4 | yes (open head) | yes | ultraproduct lattice; comparison excluded |

## Checks run

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean`, run from the content checkout: exit 0. There were 19 warnings "declaration uses `sorry`", one for each theorem, and no error. The file is unchanged by this round.
- **Binders.** I appended `#check @name` for every declaration to a scratch copy of the file and elaborated it once. All 42 declarations elaborated, with the types of `scratch/signatures.md`, and each still matches its README statement. Nothing changed. The one error in that run was a stray token my extraction picked up, not a declaration.
- **Dependency check** (the brief's command):

      depcheck: 39 roadmaps, 146 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line. The suppliers are still CATZeroSpaces (main), LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations (both earlier in the merge order).
- **Full gate on a scratch copy** of README.md, Suggested.lean and metadata.toml: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. The only failure is `git=1` ("not a git repository"), which comes from the scratch copy not being a git checkout.
- **Citations.** `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere.

## For the maintainer

- No Lean name changed, and nothing that another roadmap cites changed. Section numbers and anchors are untouched.
- The 2.3 *Needs:* line lists CATZeroSpaces 4.2 again; see the note under a/C04.
- Ownership. No new construction was added. The new scope sentences only say how the base's "ultralimits of filtrations" are covered (by 6.3) and exclude the comparison with base 11.4. Neither roadmap owns that comparison, and nothing asks for it. Ownership against the open pull requests was checked through `roadmaps resolve` and the overlap report, which lists none.
- The reviews' "For the human reviewers" sections were read and, as the brief says, changed nothing.
