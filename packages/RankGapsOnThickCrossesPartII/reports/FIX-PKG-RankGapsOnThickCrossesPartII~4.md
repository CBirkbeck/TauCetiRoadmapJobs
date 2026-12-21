# FIX-PKG-RankGapsOnThickCrossesPartII~4

Repair of the package after `REV-PKG-RankGapsOnThickCrossesPartII~3`. That review has two findings
(F01, F02; its witness table calls them R01 and R02) and one small correction (C01). Only
`README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`,
`additions.json` and the three units under `additions/` are unchanged.

## F01 (P2) — applied

The finding is right. By 9.1 the tip is t_m(z) = π_w(t^m·z). For E = O on D_1, 9.3(iii) (O is
neutral, and m fits (1, w) when 0 ≤ m and m + 1 ≤ w) gives H ∩ V = t_m(e_1(H⁰(D, O))). Since D is
integral and proper with k-rational marks (RankGapsOnThickCrosses §1.2, panel), H⁰(D, O) = k, so
H ∩ V = {(a·t^m)_s : a ∈ k}. For m = 1, w = 2 this is k·t. The diagonal vector 1 has t-order
0 < 1, so it is not in V_1. "The constants" is right only at m = 0.

Changed (Layer 9, `### Examples`, first bullet): "H_m(O) the truncated rational functions with
poles of order ≤ m …, and H ∩ V the constants" → H_m(O) is the set of tips π_w(t^m·f) of
expansions of rational functions regular off the marks with poles of order ≤ m there, and
H ∩ V is the set of tips (a·t^m)_s of the constant sections. The bullet adds H⁰(D, O) = k and
the m = 1, w = 2 witness.

Same pattern searched: every other "constants" and every tip statement (grep `constant`, `tip`,
`H ∩ V`). The 8.5 Check "H⁰ = M(O) ∩ 𝒱 is the constants" is about jets, not tips, and is right.
The 9.1 Check "Tips and margins" (π_2(1) = 1 for t^(−1), π_2(t²) = 0 for t) is right. The tips in
the route of 14.1 ("the tips of the sections on D_(rA)") are right. No other occurrence.

## F02 (P2) — applied

The finding is right. Filed §8(a) defines jets for n ∈ ℕ, and filed §8(b) states the tile theorem
with no positivity condition on n. The source has none either: in OAI26lib
`LaurentJets/Tile.lean` (`OAI26lib` line 28) the thickness is `{d : ℕ}`, and the only standing
hypothesis is `[NeZero q]` on the scaling (line 84). At n = 0, k((t))[x]/(x⁰) is the zero ring.
Every space in 8.2 is 0, so (i)–(iii) hold trivially.

Changed (8.2): "Let R ≥ 1, n ≥ 1" → "Let R ≥ 1, n ∈ ℕ". The Route now opens with the n = 0
case (all jet and band spaces are 0, τ_R and τ_R^♭ are maps 0 → 0, the zero vector has every
order, and the identity of (iii) reads 0 = 0). The existing argument follows, under "For n ≥ 1".
The Dimensions Check adds that both dimensions are 0 at n = 0.

Same pattern searched (grep `n ≥ 1`, `N ≥ 1`, `h ≥ 1`):
- **9.4 (digits)** leaves n free and routes through 8.2. It is now covered at n = 0 too. No edit.
- **8.3, 8.5 and 9.3(i).** These keep n ≥ 1. Filed §8(c) defines expansions only for n ≥ 1, and
  8.4, 8.5 and the splittings and scalar bounds of 9.2 and 9.3 rest on expansions. So the filed
  "for all n" in §9(c)(i) lives in that setting. The filed "for every N" case N = 0 follows from
  N = 1, because a bound on every D_n with n ≤ 1 is in particular one for n ≤ 0.
- **9.5, 15.2, 15.4 and 15.6–15.7.** Their h ≥ 1 or n ≥ 1 restrictions are geometric (frames,
  expansions, the size condition) and agree with the filed §15. Not touched.
- **SchemeAndStackFoundations §0.32(ii)**, in the addition, says "For n ≥ 1" for truncations. That
  is true, and 8.2 now uses §0.32(iii) only for n ≥ 1. The unit is unchanged.

## Small corrections

- **C01 (no edit; not disputed).** §§0.32 and 0.33 are the next free ids at the end of
  SchemeAndStackFoundations Layer 0 on main. An open revision of that roadmap adds different
  sections under the same ids. Whichever merges second renumbers its addition and its citations.
  The worker does that at the port if this package is second.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 9 example, H ∩ V | E = O on D_1, m = 1, w = 2 | tip(1) = π_2(t·1) = t; t has vertical order 1 ≥ 1, so t ∈ V_1. 1 ∈ M(O) ∩ inside(1) (order 0 ≥ −1), so t ∈ H. Diagonal 1: vertical order 0 < 1, not in V_1 | H ∩ V = k·t, not the constants | F01 |
| same, m = 0 | E = O on D_1, m = 0, w = 1 | tip(a) = π_1(a) = a; V_0 = whole band k^(Mark_d) | H ∩ V = diagonal constants, matching (a·t⁰)_s | none |
| same, fitting boundary | m = 1, w = 1 (does not fit: 1 + 1 > 1) | tip(1) = π_1(t) = 0 | the example's hypothesis w ≥ m + 1 is needed for a nonzero H ∩ V | none |
| same, H⁰(D, O) = k | D integral, proper, with a k-rational mark p | H⁰(D, O) is a domain finite over k, hence a field K′; K′ → κ(p) = k is a k-map from a field, so injective, and K′ = k | the constant sections are k | none |
| same, H_m(O) description | n = 1, E = O | M(O) = {e(r/(yw)^j)} = expansions of functions regular on D ∖ {yw = 0} = D ∖ marks; inside(m) means t-order ≥ −m, that is, pole order ≤ m at each mark; tip = π_w(t^m·f) | the new wording matches 8.4, 8.5 and 9.1 | F01 |
| 8.2 at n = 0 | R = 2, w = 1, S one mark | dim 𝒥_0^([2]²) = 0 = dim 𝒥_0; dim ℬ_(0,1)^([2]²) = 4·0·1·1 = 0 = 0·2·1 = dim ℬ_(0,2). Every order clause of (ii): zero jet on both sides, both true. (iii): π_2(t^(2m)·0) = 0 = τ_2^♭(0) | (i)–(iii) hold | F02 |
| 8.2 at n = 0, R = 1 | R = 1 | τ_1 = id on 0 | consistent with the R = 1 Check | none |
| 8.2 at n = 1 (unchanged route) | R = 2, f_((1,1)) = t^(−1), others 0 | τ_2(f) = x·t·t^(−2) = x·t^(−1), horizontal order 0; c((1,1)) = 1 and −1 ≥ 0 − 1 | the carry clause is unchanged by the edit | none |
| 9.4 at n = 0 | any R, I, b | 𝔭 : 0 → 0, 𝔰 : 0 → 0; (a)–(e) read 0 = 0, and (b), (c) as "iff" with both sides true; (d) is about margins and does not involve n | now covered by 8.2 at n = 0 | none |

## Supplier citation of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 (route; *Needs:* line unchanged) | SchemeAndStackFoundations §0.32 | this package's unit `additions/monomial-bases-rth-powers.md`, placed at the end of Layer 0 after `### 0.31` on main | yes | clause (iii) (two-variable truncation) and clause (ii) (orders), used now only for n ≥ 1, which is the range clause (ii) states. n = 0 needs no supplier |

The Layer 9 example cites only 9.3(iii) of this roadmap and RankGapsOnThickCrosses §1.2 (the
panel's integrality and rational marks), which the review's table already lists as found.

## Checks

- **Elaboration:** `lake env lean packages/RankGapsOnThickCrossesPartII/Suggested.lean`, run from
  the content checkout. Exit 0, one warning: `declaration uses sorry` at line 337
  (`detection_law`). The file is byte-identical to the reviewed head.
- **Signatures:** the Lean file did not change, and neither edited item (tiles, the Layer 9
  example) has a Lean counterpart. So the 27 elaborated types in the worker's `signatures.md`
  stand. I did not re-run `#check @name`.
- **Dependency check** (`gate --depcheck`):

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Gate failures listed in the brief:** none.

## For the maintainer

- No Lean name, section id or citation changed. Other roadmaps are unaffected.
- The supplier units (SchemeAndStackFoundations §§0.32, 0.33 and 2.26) are unchanged. The id
  collision is handled as C01 says.
- The review text contains no instructions; it was read as data.

## Beyond the filed text

Nothing new. The 8.2 route gains its n = 0 case, a Check gains the n = 0 dimension count, and the
Layer 9 example is corrected. No target, Lean declaration, source or supplier is added.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §8(b) (tiles) | 8.2 | reworded, now for n ∈ ℕ as filed. The package had narrowed it to n ≥ 1, and F02 restored the zero-thickness case. The x-order clause for every m and the carry c(p) are unchanged |

The Layer 9 example (F01) is the roadmap's own illustration of 9.3(iii), not filed text.
