# Repair report: FIX-DESIGN-RankGapsOnThickCrosses~3

Review settled: REV-DESIGN-RankGapsOnThickCrosses~2 (5 findings, no small corrections, no format
notes). Files changed: `packages/RankGapsOnThickCrosses/design/README.md` and
`packages/RankGapsOnThickCrosses/design/plan.json`. `packages/RankGapsOnThickCrosses/sources.toml`
is unchanged: every new locator is in OAI26lib, which the manifest already records for Layers 0–7.
Each finding was checked on the mathematics and against the cited source files before it was
repaired. All five hold.

## F01 (P2) — applied

Overview, plan summary, plan 2.7: "locally free twisted modules of weight `a mod n`" gains "of
finite constant rank". §2.7 route: "Both sides are stacks" → proved rank by rank, where both sides
are étale stacks. New Check: on `Spec k ⊔ Spec k`, ranks `(1, 2)` are unrepresented and `(r, r)`
represented.

## F02 (P2) — applied

New §0.11: for `M` of bound `b` with `H^i(X, M) = 0`, `i < e`, `H^i` on `X_m` (`m ≥ m₀(b)`) is
detected by a fibrewise nonzero section, by line-bundle sections without common zero, or by a
finite flat surjective cover; route via the vector-bundle cokernel and §0.5. §6.3's route cites
§0.11(b), (c); Needs, Dependencies, table, plan updated.

## F03 (P2) — applied

§0.4(e) route: the recurrence through `ω_{Q^n} ≅ ω_Q ⊗ Q^*ω_{Q^{n−1}}` → induction with the
single-map rule. Bound `q^{n+1}d` gives `Q^n_*M` bound `qd + 2c ≤ q(d + c)`, and one more push gives
`d + 2c`. The single-map step keeps `(f_*M)^∨ = f_*(M^∨ ⊗ ω_f)`, valid since `M^∨` is locally free.

## F04 (P2) — applied

§0.1 gains "Route (duality)". It uses the affine equivalence onto `B`-modules (`B = f_*O_X`),
`Hom_{O_Y}(B, G) ≅ Hom_{O_Y}(B, O_Y) ⊗ G`, the coinduction adjunction for `(f_*M)^∨`, and the same
adjunction for `g` for composites. No noetherian hypothesis is used except for coherence. The
OAI26lib locator is now restricted to affine regularity transport. The plan's 0.1 locator and
hypotheses are updated.

## F05 (P2) — applied

§1.3 API: "while `T^0`, the identity, is not" → the identity is contractive exactly when
`𝔪 = 𝔪²` in every local ring (on locally noetherian `X`, every local ring is a field), hence not on
a panel. New Check: on a `Spec k` flag it is contractive. Plan 1.3 test qualified, one added.
§1.4(i), smooth of dimension 2, is unchanged.

## Repairing the pattern

- F01: the only other uses of the bridge's target category are §2.3(i) ("every vector bundle of
  constant rank `#I`") and §0.10 ("locally free of constant rank `r`"). Both already require
  constant rank. §2.10 compares twisted bundles with each other, not with modules.
- F02: the evaluation-good conditions of §6.3 are used only through the vacuum theorem. §7.1 and §7.2
  take them from §6.3 and need no change. No other route used the word "detected" without a cited
  input.
- F03: `ω_{Q^n}` occurred only in §0.4(e). §3.1(iv) and §3.3(ii) take the iterate bound from §0.4(e)
  and §3.1(iii) and are unaffected. §3.3(ii) uses its own ceiling induction, and its bounded orbit
  `[0, 2x + 2]` was rechecked: `x + ⌈(2x + 2)/2⌉ = 2x + 1`.
- F04: §0.4(e) is the only consumer of the §0.1 duality, and its single-map step is kept.
- F05: the other negative assertions about the identity are the §1.3 Check ("the identity of a
  panel") and §1.4(i), whose `X` is nonempty and smooth of pure relative dimension 2. Both are
  correct as stated.

## Checks run

Dependency check (`gate --candidate … --only RankGapsOnThickCrosses`):

```text
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 59 roadmaps, 208 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. Sections check (`gate --sections … --name RankGapsOnThickCrosses`):

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- The worker's plan validator returns no problems: 8 layers, 38 targets (§0.11 is new), 54 tests,
  0 gaps. Sign problems, file problems and manifest problems are all empty.
- `roadmaps resolve` on the README finds no unresolved cross-roadmap citation and no unresolved
  Lean name.
- The content repository's citation reader (`gen_umbrella` `Tree.refs`) was run on a scratch tree
  holding the four suppliers, and every citation resolved. §0.11 cites §§0.1, 0.4, 0.5 and 0.6 and,
  in its natural-home sentence, AlgebraicModuliForArithmeticGeometry §1.5, as §0.5 does. That
  sentence is not a need, because the reader takes dependencies only from `*Needs:*` lines and
  Dependencies subsections. §6.3 now cites §0.11.
- No gate failures were listed for this round. The design has no `Suggested.lean`, so there was
  nothing to elaborate and no `#check` binder comparison to run.

## Adversarial pass on new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.7(ii), all locally free modules | `X = Spec k ⊔ Spec k`, `n = 1`, `g = 1`, weight 0 | module ranks `(1, 2)`; a twisted bundle of index `I` has ranks `(#I, #I)` | not represented: overstatement | constant rank added |
| §2.7(ii), constant rank | same `X`, ranks `(r, r)`; `X = ∅`; connected `X` | `(r, r)` = `V(A)` for `#I = r`; on `∅` both categories have one object up to isomorphism; on connected `X` every locally free module has constant rank | holds | — |
| §2.7 route "stacks" | ranks 1 and 2 on the two opens of `Spec k ⊔ Spec k` | descent data exist; no glued object of constant rank | all-ranks category not a stack | rank-by-rank route |
| §0.11(a) | `ℙ²`, `t = x`, `M = O`, `i = 1`, `m = 4` | `H¹(O_X4) ≅ H²(O(−4))`, dim 3; target `H²(O(−3))`, dim 1 per section | nonvacuous | new statement |
| §0.11(b) | sections `x, y, w` of `O(1)` versus `y` alone | joint map dual to the surjection `k³ → H⁰(O(1))`, `(a,b,c) ↦ ax+by+cw`: injective; `y` alone maps dim 3 to dim 1 | common-zero hypothesis needed | Check |
| §0.11(c) | `Y = ∅ → ℙ²`; absolute Frobenius of `ℙ²` over a perfect field | empty cover: pull-back kills dim 3. Frobenius sends the Čech basis `x^−a y^−b w^−c` (`a+b+c = 4`) of `H²(O(−4))` to `x^−pa y^−pb w^−pc`: injective | surjectivity needed; holds for a tilt | Check |
| §0.11 degenerate | `i ≤ 0`; `M = 0`; `P = O`, `σ = 1`; `X = ∅` | `H^(i−1) = 0`, so the connecting map is 0; cokernel `R = 0`; everything 0 | trivially true | — |
| §0.11 route, uniformity | bound of `(R ⊗ M)^∨ = R^∨ ⊗ M^∨` | `b + b_R + C_⊗`; §0.5 then needs `m ≥ b + b_R + C_⊗ + c₀`, which is independent of `M` | `m₀` chosen before `M` | — |
| §0.11 source | OAI26lib `CoherentSheaves/UnitDetect.lean` `detect_thick`; `LineDetect.lean` `line_detect_thick`; `FiniteDetect.lean` `cover_detect_thick` | hypotheses: CM of pure dimension `d`, proper over a field, ample `L`, `t` regular, split section, `i < d`; cover is finite, flat and surjective | same hypotheses as §0.11 | locator |
| §6.3 vacuum route | board, reservoir `E` of bound `b`, `T = 1` | `x³, y³, z³` have no common zero (`z = y + w`); `E(3)` has bound `b + 3`; `Q^−1(D_A) = D_qA` | conditions follow from §0.11 for `A ≥ m₀` | route rewritten |
| §0.4(e) old iterate route | reviewer's three-component nilpotent `X`, `A = k[s,t]/(s,t)²` | `D(A)` has dim 3 and 2 generators; `A ⊗ D(A)` has length 9 and 2 generators over `A ⊗ A`, so neither factor is locally free | tensor rule inapplicable | route replaced |
| §0.4(e) induction | `q = 2`, `c = 3`, `d = −5`, `n + 1 = 2`; `q = 3`, `c = 2`, `d = 1` | bound −20 → `Q_*`: −4 = 2(−5+3) → `Q²_*`: 1 = `d + 2c`; bound 9 → 3 + 4 = 7 ≤ 9 = 3(1+2) → 5 = `d + 2c` | holds with `2c` | — |
| §0.1 duality, identity and split cover | `f = id`; `Spec k ⊔ Spec k → Spec k` | `Hom(O, O) = O`; `Hom_k(k×k, k)` is free of rank 1 over `k×k`, so `ω_f ≅ O_X`; dual of `V₁ ⊕ V₂` is `V₁^∨ ⊕ V₂^∨` | agrees | — |
| §0.1 duality, composite | `Spec k[ε,δ]/(ε²,δ²) → Spec k[ε]/(ε²) → Spec k` | both factors Gorenstein, so `ω = O`; the composite is a complete intersection with `ω = O` = `O ⊗ O` | agrees | — |
| §0.1 duality, non-Gorenstein | `A = k[s,t]/(s,t)²` over `k` | `dim D(A) = 3 = dim A`; `D(A)/𝔪D(A)` has dim 2, `A/𝔪` has dim 1 | `ω_f ≇ O_X`, as the Check says | derivation added |
| §1.3 identity contractive | `Spec k` flag (`x = y = 1`, `w = 0`); `Spec k[ε]`; panel closed point; `X = ∅` | `0 = 0²`: contractive; `(ε) ≠ 0 = (ε)²`: not; `𝔪 ≠ 0`, so `𝔪 ≠ 𝔪²` (Nakayama): not; vacuous | old unconditional negative false on `Spec k` | qualified; Check |
| §1.3 local criterion, non-noetherian | valuation ring with value group `ℚ` | `𝔪 = 𝔪²` but not a field | first clause right, "field" form needs noetherian | stated for locally noetherian `X` |

## Ownership and sources

- §0.11 is the only new statement. A `roadmaps grep` over main and 423 open heads found no owner of
  cohomology detection on thickenings, and no owner of injectivity uniform over bounded bundles.
  Neither does any board package. The statement rests on this roadmap's own §§0.4 and 0.5, so no
  supplier can state it without citing them back. It is stated here, and its natural home is named
  as for §§0.4 and 0.5.
- No supplier addition was made, and `additions.json` was not written.
- OAI26lib files at commit 25d68c0 were read from raw GitHub as data, with no new key:
  `CoherentSheaves/UnitDetect.lean`, `LineDetect.lean`, `FiniteDetect.lean`, `BoundPush.lean`,
  `IterBound.lean` and `UniformRankGap/Vacuum.lean`. Their `testsH` and `frob` lemmas apply
  `line_detect_thick` and `cover_detect_thick` with `i = 1` to the reservoir and its twist by
  `H^{3T}`. `bound_iter` inducts with the constant `2C`, as §0.4(e) now does.
- The derivation in §0.1 is standard module algebra and cites no new source. In
  SchemeAndStackFoundations §2.19, `pushforwardRightAdjoint_affine_finite` gives the derived form
  over an affine base. The README mentions this form without naming that section: §0.1 does not use
  it, and naming it would invite a supplier-contract entry for an input the route does not use.
- No `needs-references.toml` was written.

## For the maintainer

- §0.11 is a new section. No existing section, layer or Lean name changed id. No roadmap cites this
  design yet, and its proposed continuations are not filed.
- The bridge headline now requires finite constant rank on the module side. A continuation that
  uses §2.7(ii) on a disconnected scheme must work one rank at a time.
- The overview grew from 560 to 567 words, close to its previous length.
- Ownership against open pull requests was checked with the `roadmaps` tools (main and 423 open
  heads). No conflicting owner was found.
- The review contained no suspicious instructions.
