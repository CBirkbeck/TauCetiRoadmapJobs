# FIX-RT-ExtractionOfGaussianFlagsPartII~2

Repair of red-team round 2, passes a and b. Both passes accepted the roadmap and raised no finding. Together they raised two small corrections and three format notes, and one of the notes is raised by both passes, so it is settled once below. All of them are applied. No statement, hypothesis or Lean signature changed. The edits are:

- one Check of 3.10 and one Check of 4.27;
- the Needs lines of 1.2, 2.5, 3.9, 3.10, 3.11 and 4.14 and the Dependencies of Layers 1–4;
- three lines of the supplier contracts and one new line under "From Mathlib";
- the module docstring of `Suggested.lean`.

## RT-ExtractionOfGaussianFlagsPartII~2a/C01 (small correction) — applied

Old → new, the Check "Lists of size zero" of 3.10: "y(t, i) = nil for every t" → "y(t, i) = nil for every t ≤ len".

Evidence: when m = 0, n(0) = 0 and n(t + 1) = 0 + n(t) force n(t) = 0 for t ≤ len. Every x(t, i) is ready of size 0 and clean, so it is nil. Then y(0, i) = nil and y(t + 1, i) = merge(nil, y(t, i)) = weave_0 = y(t, i) (2.7(a)). The induction runs on t ≤ len and uses the internal predicate y(t, i) = nil of a legal family.

Beyond len the statement only asks y(t, i) to be ready of size n(t), and n(t) can be any legal value in ZSeg(0, N). Example: N ≥ 1 and n(len + 1) = 1. Then the list that is north at i ≤ 1 and south after is an admissible y(len + 1, i), and it is not nil. So the old wording claimed more than the statement gives.

Pattern: I looked at every other Check that states a conclusion "for every t". The first Check of 3.11 already says "for t ≤ l". The second Check of 4.13 ("No coin") builds a trail rather than claiming that every trail is constant. The Checks of 4.15 and 4.27 bound t < n. No other Check overreaches.

## RT-ExtractionOfGaussianFlagsPartII~2a/N01, RT-ExtractionOfGaussianFlagsPartII~2b/N01 (format note) — applied

These two notes overlap. Both ask for the Check-only use of HyperfiniteLengthCategoriesPartIV §3.11 by the second Check of 2.7. Pass a also asks for the Check-only use of ExtractionOfGaussianFlags §2.3 by the second Check of 2.5. Pass b also asks for HyperfiniteLengthCategoriesPartVI §4.12 (ZSeg) for 1.2 and 2.5, and for §§4.12 and 4.13 (integral flags, d and mid) for 4.14.

Old → new:

- **Layer 1, Dependencies:** "1.2 uses HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12 and 4.13" → "… and HyperfiniteLengthCategoriesPartVI §4.12".
- **Layer 2, Dependencies:** 2.5 gains "HyperfiniteLengthCategoriesPartVI §4.12". Two sentences are added, worded like the Check-only sentences Layer 1 already has: "The second Check of 2.5 alone uses ExtractionOfGaussianFlags §2.3, for its identity arrow. The second Check of 2.7 alone uses HyperfiniteLengthCategoriesPartIV §3.11."
- **Layer 4, Dependencies:** 4.14 gains "HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13".
- **Needs lines:** the closing clause of 1.2, 2.5 and 4.14 now names HyperfiniteLengthCategoriesPartVI beside the roadmaps it already named. This is the device the Conventions describe ("Needs lines and Dependencies"). The Check-only uses stay out of the Needs lines, as in Layer 1.

Pattern: the same omission occurs three more times, and I repaired those too.

- **3.9(c):** its statement uses ZSeg(0, N) through n : ℕˢ → ZSeg(0, N) and w : I × ZSeg(0, N) → sectors. Its Dependencies gain HyperfiniteLengthCategoriesPartVI §4.12, and its Needs clause names that roadmap.
- **3.10:** its statement uses ZSeg(0, N) through n : ℕˢ → ZSeg(0, N). It gets the same addition, and its Needs line gains the closing clause.
- **3.11:** its statement uses integral flags "on [−r, r]" (HyperfiniteLengthCategoriesPartVI §4.12) and the sum of flags X(i, t) + F(i, t) (HyperfiniteLengthCategoriesPartIV §1.4(d)). Its Dependencies gain both sections, and its Needs clause names HyperfiniteLengthCategoriesPartVI.

The supplier contracts now list the new users:

- HyperfiniteLengthCategoriesPartIV §§1.2–1.4: 3.11 is added.
- HyperfiniteLengthCategoriesPartVI §4.12: 1.2, 2.5, 3.9, 3.10, 3.11 and 4.14 are added.
- HyperfiniteLengthCategoriesPartVI §4.13: 4.14 is added.

Every other section whose statement uses ZSeg, integral flags, d or mid already listed the section: 2.6, 2.7, 4.12, 4.15 and 5.26. 4.27 uses its own d.

Evidence that each cited section states what is used. I read the accepted designs on the board.

- HyperfiniteLengthCategoriesPartVI §4.12 opens with the definitions of ZSeg(a, b), integral flags and "on [a, b]". Its clause (d) gives d through codes.
- HyperfiniteLengthCategoriesPartVI §4.13(a) makes d a pseudometric, and its clause (b) defines mid(X, Y) = scale(X + Y, 1/2).
- HyperfiniteLengthCategoriesPartIV §1.4 defines the sum of flags.
- HyperfiniteLengthCategoriesPartIV §3.11(a) has 0 + X = X.
- The Checks of ExtractionOfGaussianFlags §2.3 have the identity arrow.

All three roadmaps were already suppliers of this roadmap, so no supplier edge is new.

## RT-ExtractionOfGaussianFlagsPartII~2a/N02 (format note) — applied

Old → new, the first Check of 4.27: "A normed space over ℝ with μ(x, y) = (x + y)/2 is an instance." → "… is an instance: the midpoint inequality is Mathlib `dist_midpoint_midpoint_le`, which holds in every seminormed space over ℝ." I also added a line under "From Mathlib" for `dist_midpoint_midpoint_le` (`Mathlib/Analysis/Normed/Affine/AddTorsor.lean`), saying that a Check of 4.27 names it and its route does not use it.

Evidence at the pin: `Mathlib/Analysis/Normed/Affine/AddTorsor.lean` states it under the variables `[SeminormedAddCommGroup V] [NormedSpace ℝ V]`:

```
theorem dist_midpoint_midpoint_le (p₁ p₂ p₃ p₄ : V) :
    dist (midpoint ℝ p₁ p₂) (midpoint ℝ p₃ p₄) ≤ (dist p₁ p₃ + dist p₂ p₄) / 2
```

Here midpoint ℝ x y = (x + y)/2. With p₁ = x, p₂ = y, p₃ = a and p₄ = b this is d(μ(x, y), μ(a, b)) ≤ (d(x, a) + d(y, b))/2, the order of `d_mid`.

## RT-ExtractionOfGaussianFlagsPartII~2b/C01 (small correction) — applied

Old → new, module docstring of `Suggested.lean`, the item on Gossip: "the named size `iterCap` (HyperfiniteLengthCategoriesPartII §5.14)" → "the named size `iterCap` = Slack_680000000 (ExtractionOfGaussianFlags, Conventions; HyperfiniteLengthCategoriesPartII §5.14 for Slack_i)".

Evidence: the Constants table in the Conventions of the ExtractionOfGaussianFlags design has the row "iterCap | Slack_680000000". The word iterCap occurs 0 times in the HyperfiniteLengthCategoriesPartII design. The README's Conventions already attribute it correctly ("iterCap = Slack_680000000 are the constants of ExtractionOfGaussianFlags (its Conventions)").

Pattern: no README sentence attributes iterCap to HyperfiniteLengthCategoriesPartII. The docstring item on Carries attributes QS_i and Cloud_685000000 to HyperfiniteLengthCategoriesPartII §5.14, which is correct.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.10, Check "Lists of size zero" | m = 0 with len = 0, 2; N = 3 with n(len + 1) = 1 | n(t) = 0 for t ≤ len; y(t + 1) = weave_0 = y(t), so y(t) = nil for t ≤ len; y(len + 1) may be north at i ≤ 1 and south after, ready of size 1 and ≠ nil | the new wording is true; the old one was false beyond len | C01 |
| 4.27, Check "Normed spaces" | ℝ² Euclidean with x = (1, 0), y = (0, 1), a = b = 0; ℝ² with the seminorm \|x₁\|, x = (1, 5), y = (3, −2), a = b = 0 | 0.707 ≤ (1 + 1)/2 = 1; \|2\| = 2 ≤ (1 + 3)/2 = 2, with equality | holds, also for a pseudometric that is not a metric (so "seminormed" is right) | N02 |
| Dependencies of 1.2, 2.5, 3.9, 3.10 (ZSeg) | ZSeg(0, 0), ZSeg(0, N) | internal cardinality max(b + 1 − a, 0): 1 and N + 1, so the type is nonempty and G-small for a size N (HyperfiniteLengthCategoriesPartVI §4.12, Checks) | the cited section states what is used | N01 |
| Dependencies of 3.11 (on [−r, r], +) | F = const_r, l = 1 | const_r is on [r, r] ⊆ [−r, r]; 0 + const_r = const_r on [−r, r] (HyperfiniteLengthCategoriesPartVI §4.12(b), HyperfiniteLengthCategoriesPartIV §3.11(a)) | the cited sections state what is used | N01 |
| Dependencies of 4.14 (d, mid) | X = const_0, Y = const_2 | mid = const_1; d(const_0, const_1) = √(dim O) through codes (HyperfiniteLengthCategoriesPartVI §§4.12(d) and 4.13(b)) | the cited sections state what is used | N01 |
| Check-only lines of Layer 2 | identity arrow, m = 0 | slack(⊥, ⊤) = dim V (ExtractionOfGaussianFlags §2.3, Checks); merge(nil, y) = y = 0 + Y (HyperfiniteLengthCategoriesPartIV §3.11(a)) | true | N01 |
| docstring of `Suggested.lean`, iterCap | the constants table of ExtractionOfGaussianFlags; HyperfiniteLengthCategoriesPartII §5.14 | iterCap = Slack_680000000 in the first; Slack_i defined in the second, iterCap absent (0 occurrences) | the attribution is now true | C01 |

No Lean binder, hypothesis or conclusion changed. I put `#check @` for `MidpointPseudometric`, `MidpointPseudometric.d_mid` and `MidpointPseudometric.exists_seeds_consensus` in one scratch file, elaborated it once and compared the types with README 4.27. They are unchanged from the record: all binders of the theorem are in its own signature (`K` with `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, `M`, `P`, `S` with `[Fintype S] [Nonempty S]`, `I`, `n`, `r`, `a`, `b`, `x₀`, `Y`, `hY₀`, `hY`), and the conclusion is `∃ σ, ∀ t < n, ∀ i, … ≤ (1 + 4 * ↑n) * r`.

## Checks

Elaboration (`lake env lean packages/ExtractionOfGaussianFlagsPartII/Suggested.lean`, run from the content checkout):

    Suggested.lean:92:8: warning: declaration uses `sorry`

That warning is the only message: the one sorried theorem, `MidpointPseudometric.exists_seeds_consensus`.

Dependency check:

    depcheck: 158 roadmaps, 826 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
    sections: 0 finding(s) against 885d10c4fb52 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the README reports no Lean name found nowhere. It again lists the six citations of board-only suppliers it listed before this round (ExtractionOfGaussianFlags and HyperfiniteLengthCategories with Parts II, III, IV and VI). Those are accepted designs on the board, earlier in the merge order, and I read them there.

No gate failures were listed for this round.

## Notes for the maintainer

- Every changed citation names a supplier this roadmap already had, so no consumer, citation from another roadmap or Lean name changes. `additions.json` stays `{"additions": []}`, the plan's `gaps` stays empty, and `sources.toml` and `metadata.toml` are unchanged.
- I added no new construction, so ownership needed no new search. `dist_midpoint_midpoint_le` is a Mathlib declaration that a Check names, not a target.
- Neither review raised anything under "Source issues". Their "For the human reviewers" sections (scope, licence, untested OAI26lib files) are for the maintainers, and I changed nothing because of them.

## Filed text

A repair touches a filed section only through the Needs lines and Dependencies of six sections. No filed statement, hypothesis, status or citation changed or was dropped. Every citation the filed Needs lines make is kept. The citations added below name the owners that the filed paragraph "Owned elsewhere and not restated" gives for these objects: "VI §§12–14 (ZSeg(a, b), integral flags "on [a, b]" …; d, mid(X, Y) …)" and "IV §§2–4, 11 (… +, …)".

| filed section | here | status |
| --- | --- | --- |
| §2 Descent over moderate ranges | 1.2 | same; its Dependencies add HyperfiniteLengthCategoriesPartVI §4.12 (ZSeg) |
| §5 Lists and their bill | 2.5 | same; its Dependencies add HyperfiniteLengthCategoriesPartVI §4.12 (ZSeg in the bill), and the Check-only use of ExtractionOfGaussianFlags §2.3 is recorded |
| §7 Weaves, merges and flag addition | 2.7 | same; the Check-only use of HyperfiniteLengthCategoriesPartIV §3.11 is recorded |
| §9 Braided maps; execution of list programs | 3.9 | same; its Dependencies add HyperfiniteLengthCategoriesPartVI §4.12 (ZSeg in 3.9(c)) |
| §10 Accumulation | 3.10 | same; its Dependencies add HyperfiniteLengthCategoriesPartVI §4.12; the Check "Lists of size zero" (not filed) is bounded by t ≤ len |
| §11 Exact prefix sums | 3.11 | same; its Dependencies add HyperfiniteLengthCategoriesPartIV §1.4 and HyperfiniteLengthCategoriesPartVI §4.12 (integral flags and their sum); the filed HLC IV §11 is kept |
| §14 Typical seeds, safe trails and the ensemble | 4.14 | same; its Dependencies add HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13 (integral flags, d, mid) |

Beyond the filed text: the Check of 4.27 now names Mathlib `dist_midpoint_midpoint_le`, and the supplier contracts list that declaration. 4.27 itself was already beyond the filed text.

Doubts about the filed text: none new.
