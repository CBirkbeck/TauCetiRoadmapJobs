# FIX-RT-MeanCurvatureFlowDictionary~2: red-team round 2 repaired

Both passes accepted with no finding (P1 or P2). They raised two small corrections that overlap
(both C01), one further small correction (pass a, C02) and three format notes (pass a, N01 and
N02; pass b, N01). All are applied and none is disputed. Files changed: `packages/MeanCurvatureFlowDictionary/README.md`
and `packages/MeanCurvatureFlowDictionary/Suggested.lean` (docstrings only). `sources.toml`,
`metadata.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-MeanCurvatureFlowDictionary~2a/C01, RT-MeanCurvatureFlowDictionary~2b/C01 (small correction) — applied

3.5: a tangent flow is now "taken on ℝ when t₀ is interior to I and on (−∞, 0] when t₀ = max I",
the intervals λ_j²(I − t₀) exhaust; pass b's closed form, as every rescaled interval contains 0. Blowdown: "defined on (−∞, T) with T finite" → "sup I is finite, whether or not I
contains it".

## RT-MeanCurvatureFlowDictionary~2a/C02 (small correction) — applied

2.1, second API bullet: "A translate Σ + v is a self-shrinker exactly when …" → "A translate
Σ + v of a self-shrinker Σ is …". The bullet now gives H⃗ + (x + v)^⊥/2 = v^⊥/2 and marks
S^j(√(2j)) × ℝⁿ⁻ʲ "(a shrinker by 2.3, below)". This excludes the reviewer's sphere about c,
translated by −c.

## RT-MeanCurvatureFlowDictionary~2a/N01 (format note) — applied

4.2 *Needs:* adds 4.1. 3.5 adds "2.1 for a Check". In 1.3's Checks the forward uses are marked
"(2.2, below)" and "(2.4, below)" and are not listed under *Needs:*, because 2.2 needs 1.3. The
same scan found 3.1's and 5.1's Checks using 2.2, and both now list "2.2 for a Check".

## RT-MeanCurvatureFlowDictionary~2a/N02 (format note) — applied

Docstrings: "(README 2.3, first Check, with 2.1)" → "(README 2.3, first API bullet, with 2.1)".
For both noncollapsing theorems, "(README 6.1–6.2, Checks; …)" → "(README 6.2, second API
bullet, with 6.1; …)". The two long lines were rewrapped. Statements are unchanged.

## RT-MeanCurvatureFlowDictionary~2b/N01 (format note) — applied

3.6 *Needs:* "2.3, 3.3, 3.5." → "2.3, 3.3, 3.5; 5.4 (below), for the comparison with CHHW
Definition 1.16 only." Layer 3's Dependencies gain the matching bullet. No cycle arises, since
5.4 rests on 5.3, 5.2, 5.1, 2.2 and Layer 1, and no section of Layer 5 needs Layer 3.

## Checks run

- **Elaboration**: `lake env lean packages/MeanCurvatureFlowDictionary/Suggested.lean`, run
  from the content checkout: exit 0 in about 3 s, with eight `declaration uses 'sorry'`
  warnings (the eight theorems) and nothing else.
- **`#check @name`**: one scratch file holding the 15 declarations, elaborated once. Every
  elaborated type is the one in `scratch/signatures.md`, as expected after docstring-only edits.
  The binders still match the README statements: `[Nonempty M]`, `hg` (induced metric) and `hr`
  for 2.3, and `hn : 2 ≤ n`, `hj`, `hemb` and `hK` for 6.2. No binder is lost.
- **Dependency check** (the brief's command):

      depcheck: 26 roadmaps, 112 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The counts are the same as before the repair.
- **Scratch gate** (README, `Suggested.lean` and `metadata.toml`, at base and at the edit,
  `--base HEAD~1`): every count is 0 and the result is `OK`.
- **Gate failures listed in the brief**: none.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 (*Needs:* line changed) | Varifolds §1.3, §2.1, §2.2, §4.3, §4.4 | yes (main) | yes | headings at main: 1.3 weight, 2.1 approximate tangent spaces, 2.2 rectifiable and integral varifolds, 4.3 locally bounded first variation, 4.4 Riesz decomposition; citation unchanged |
| 3.5, 3.6, 4.2, 5.1, 1.3, 2.1 | none outside this roadmap in the changed text | — | — | in-roadmap citations only |

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.5, tangent-flow interval | I = ℝ, X₀ = (a, T) on the sphere continued by 0; I = (−∞, T] with μ_T = 0, X₀ = (a, T); I = (0, 1], t₀ = 1; t₀ = inf I | λ²(ℝ − T) = ℝ; λ²((−∞, T] − T) = (−∞, 0]; (−λ², 0] contains [s, 0] once λ² > −s; λ²(I − t₀) ⊆ [0, ∞), so no backward times (excluded by t₀ > inf I) | the two cases cover every support point (the support lies in U × I) | interval stated |
| 3.5, blowdown interval | I = (−∞, 1]; (−∞, −1]; (−∞, 0); ℝ | (−∞, λ²] ⊇ (−∞, 0]; (−∞, −λ²] contains [a, b] ⊂ (−∞, 0) once λ² < −b, never 0; (−∞, 0); ℝ | (−∞, 0) is common to every finite sup I | wording |
| 3.5 Checks against the new intervals | regular point; sphere continued by 0 on ℝ; √(−t)Σ continued by 0 on ℝ | interior times, so limits on ℝ: static plane; sphere about (0, 0); D_λ carries the slice at s to λ·√(−s/λ²)Σ = √(−s)Σ, so the flow is fixed and is its own blowdown on ℝ | all three Checks true | none |
| 3.6 against 3.5 | singular X (interior time) | tangent flow on ℝ; only s < 0 compared; CHHW model at s = −1, n = 2: radius √2, boundary S¹(√2) × ℝ = C₁ | consistent | none |
| 2.1, translate of a shrinker | Σ = Sⁿ(√(2n)), v = c ≠ 0; hyperplane P ∋ 0 with v ∈ P and v ∉ P; C_j + v with v in the axis and v with a component w in ℝʲ⁺¹; v = 0 | v^⊥ = c ≠ 0 at √(2n)c/|c|, so not a shrinker (second Check agrees); v^⊥ = 0 and P + v = P; v^⊥ a nonzero constant and P + v misses 0 (first Check agrees); shrinker, and not one (v^⊥ = w at √(2j)w/|w|); Σ itself | the iff holds for a shrinker Σ | hypothesis added |
| 2.1, the reviewer's instance | Σ = sphere of radius √(2n) about c, v = −c | Σ + v is a shrinker, v is not tangent, but Σ is not a shrinker | excluded by the new hypothesis | — |
| 4.2 *Needs:* + 4.1 | the last API bullet (area ratios ≤ Λ) | 4.1 needs 1.4 and 1.5 only | no cycle | added |
| 3.5 *Needs:* + 2.1 | third Check (Σ ∈ 𝒮_n) | 2.1 needs 1.1, 1.2 and 1.4 | no cycle | added |
| 3.1 *Needs:* + 2.2 | fifth Check (sphere continued by 0) | 2.2 needs 1.1, 1.3 and 2.1; ∫|H⃗|² dμ_t = n²|Sⁿ| r^(n−2) with r² = 2n(T − t): (T − t)^(−1/2) for n = 1, integrable | no cycle; Check true | added |
| 5.1 *Needs:* + 2.2 | third Check (slice at T is the point a) | 2.2 does not need Layer 5 | no cycle | added |
| 1.3, forward uses | 2.2 and 2.4 in Checks | 2.2's *Needs:* lists 1.3, so listing 2.2 under 1.3 closes the cycle 1.3 → 2.2 → 1.3 | marked "below" instead | marked |
| 3.6 *Needs:* + 5.4 | the CHHW Definition 1.16 sentence | the chain 5.4 → 5.3 → 5.2 → 5.1 → 2.2 → 2.1 → 1.4 → 1.5 reaches no Layer 3 section | no cycle | added, marked "only" |

## Ownership

The repair adds no object, construction or supplier, so there was nothing new to check for
ownership. No Lean name changed, and nothing outside the package folder changed.

## For the maintainer

- No name of this roadmap changed, and no other roadmap cites it.
- The *Needs:* lines now record every use of an earlier section by a Check. Forward uses by a
  Check or a comparison remark are marked "below" (1.3 → 2.2 and 2.4, 2.1 → 2.3, 3.1 → 5.2). They
  are listed under *Needs:* only where no cycle arises: 3.6 → 5.4, marked "for the comparison …
  only".
- The reviews' "For the human reviewers" sections were read and nothing was changed because of
  them. They cover scope, the licence of 6.3–6.5, Ilmanen's lectures' date, and the open
  revision of Varifolds that adds a Gaussian area.
