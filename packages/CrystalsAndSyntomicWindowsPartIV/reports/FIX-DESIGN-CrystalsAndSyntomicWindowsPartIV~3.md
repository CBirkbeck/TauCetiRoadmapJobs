# FIX-DESIGN-CrystalsAndSyntomicWindowsPartIV~3

Repair of the design of `CrystalsAndSyntomicWindowsPartIV` against the review
`REV-DESIGN-CrystalsAndSyntomicWindowsPartIV~2` (two findings, three small corrections, two format
notes). Files changed: `packages/CrystalsAndSyntomicWindowsPartIV/design/README.md` and
`packages/CrystalsAndSyntomicWindowsPartIV/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Every CrystalsAndSyntomicWindowsPartIII citation now uses that design's ids: `1.2(b), 1.2(c), 1.2(f)`
→ `2.2(b), 2.2(c), 2.2(f)`; `1.3(c)` → `3.3(c)`; `2.4(a), (c)–(g)` → `4.4(a), (c)–(g)`. Places: 2.2
opening, 2.2(b) and route, 2.2(d) Steps 4–5, 2.3(c), Layer 2 Dependencies, Scope, supplier contract;
plan prerequisites of 2.2b, 2.2d, 2.3c and the supplier entry. `§1.1` unchanged.

## F02 (P2) — applied

3.6 closing sentence: "determined by the base up to this transport" → "at every test ring … up to this
transport and the bijections `u_s`; off test rings `Q(s) = H(s)` is not constrained". Same qualifier
in 3.4(f), 2.3(c), reading guide, Scope, plan 3.6 and summary. The reviewer's instance is a new 3.6
Check and plan test.

## C01 (small correction) — applied differently

The frame's divided Frobenius is named `σ_div : pT → T`, `pa ↦ σ(a)`, not `σ₁` as suggested: `σ₁` is
already the Frobenius lift of `T[ε]` in 3.4(d)(xii) and (N). The `p = 2` Check reads
`σ(2a) = 2σ(a) = 2·σ_div(2a)`; the display law reads `F₁(pa·x) = σ_div(pa)·F(x) = σ(a)·F(x)`.

## C02 (small correction) — applied

Conventions, Acceptance test: "The Lean file states 1.1(f) at its general level" → "The Lean file
states no theorem": the lemmas of 1.1(f) are on arbitrary matrices over an arbitrary ring, not
headlines, and stay README targets, as the docstring will say. The four headlines stay named as not
statable.

## C03 (small correction) — applied

3.6 Check "the swapped formula fails": "on a base with `R = T = GW`" → "on a base of rank `n ≥ 1`",
the product called a `2n × 2n` scalar matrix, and a sentence that for `n = 0` the empty matrices
agree. Plan test `swapped_formula` likewise.

## N01 (format note) — not actionable in this package: the section check refuses signed ids of the board-only family suppliers on a needs line

Not applied. A probe copy citing these roadmaps' ids on the needs line of 2.2 gave five blocking
`UNRESOLVED … no roadmap has that name` lines; the bare form breaks the sign rule. The ids stay in the
Dependencies paragraphs, which the reviewer confirms lose nothing now; the package carries them once
the suppliers resolve.

## N02 (format note) — applied

Deleted the last sentence of the Acceptance-test paragraph ("In particular the display laws for
matrices assumed to satisfy `ΦP = D` … are not stated …"), which explained the absence of a statement
no reader looks for.

## Evidence for the items above

**F01.** CrystalsAndSyntomicWindowsPartIII is an open board design ("[Design]
CrystalsAndSyntomicWindowsPartIII: submission"); its head moved from 704630e (the review) to 26a663c,
read here with `gh api` (raw, read-only). Its headings are `### 1.1`, `### 1.5`, `### 2.2`, `### 3.3`,
`### 3.6`, `### 4.4`, `### 4.7`; no 1.2, 1.3 or 2.4. Its Conventions: "Layer `k` holds the family's `§k`
of this part as section `k.k`"; its Downstream consumers name this roadmap's use as 2.2(b), 2.2(c),
2.2(f), 3.3(c), 4.4(a), 4.4(c)–(g); its plan ids are `2.2a`–`2.2f`, `3.3a`–`3.3d`, `4.4a`–`4.4h`. The
filed text cites "Part III §§2(b), (c), (f), 4(a), (c)–(g)" and "§3(c)", so the new ids are the filed
citations under this README's own rule (filed `§N(x)` is section `N` of the layer holding it).
Remaining hits of `1.2(b)`, `1.2(c)` after the edit are AbelianDualityAndLiftingPartII's (correct).
I spot-checked the other family heads: CrystalsAndSyntomicWindows (merged design 133725b) has §§1.1
with (l), 1.2 with (a), (i), 2.3 with (a)–(i); CrystalsAndSyntomicWindowsPartII (head 77877f6) has 1.1 and
the paragraph *Dual numbers* of 1.2; AbelianDualityAndLiftingPartII (merged design c05384a) has 1.1, 1.2,
3.5(e).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2(b) | yes, at 26a663c | yes | jets, `tiny_a(v)` for `a² = 0`, additive in `v`, natural |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2(c) | yes | yes | points trivial modulo `a` form a subgroup; trivial modulo `0` is `0` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2(f) | yes | yes | `δ∘s = 0`, `x` trivial modulo `d` ⇒ `d` divides `cLog_δ(x)`, `jet(cLog_δ x) = G(e_δ)x − G(c)x` (Step 4) |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(a) | yes | yes | weak logarithm: `p` divides `v`, first-order part of `p^(m+1)x` at `p^(m+1)` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(c) | yes | yes | arcs `(S, ι, λ, ρ, t, δ, L)` with `p·L(δx) = ρ(x) − λ(x)`, for `p` prime over good test rings |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(d) | yes | yes | `E` of a universal vector extension arc-liftable at every `p` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(e) | yes | yes | `y` trivial modulo `p`, `G(λ)y = 0`, `G(ρ)y = p·x` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(f) | yes | yes | existence (`p` prime, arc-liftable, test ring), `0`, sums, naturality, uniqueness over test rings |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(g) | yes | yes | (ii) `ε·v` for `jet(v)` when `p` divides `v`; (iii) `(0, v)` for `i(v)` |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §3.3(c) | yes | yes | for a model, `U` and `U_B` have coordinates |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes (unchanged) | yes | weak universality for test rings, every `p`, every dagger-finite `K` |

**F02.** The reviewer's instance holds. 1.5 defines `u_s` for test rings only; 1.1(g) sets
`Q(s) = H(s)` when `T` is not a test ring; 3.4(f) takes that `Q(s)` at every ring. On the rank-zero
model base, `H = H_m` is `0` at every ring (Check of 2.3(c)), `H′` (zero, with `ℤ/2` off test rings) is
initial (Examples of Layer 2). At `s : R → R[1/p]`: `R[1/p] ≠ 0` (p regular on `R ≠ 0`) and
`1 − p·(1/p) = 0`, so not weakly complete; `|Q(s)| = 1`, `|Q′(s)| = 2`. At test rings the data are
transported: `Q` and `red` by 1.5(a), `θ`, `G` by 3.6(a), `P` by (c), `d`, `ins` by (d), `Q(φ) = H(φ)` by
naturality; every other datum of `c_H` is `0`. Pattern: the sentence of 2.3(c) ("1.5 relates any two
such") had the same gap; the guide and Scope phrases as the reviewer said. The heading "1.5 Uniqueness of
initial shells" is kept (its first sentence restricts to test rings; headings are not renamed).

**C01.** `σ₁` occurs in 3.4(d)(xii), its route, the Check of (xii) and the law (N) of 3.4(e) as a
Frobenius lift of `T[ε]` with `σ₁(ε) = 0`; reusing it for the frame would collide.

**C02.** The brief keeps `Suggested.lean` to headlines; 1.1(f) is not among the four of the Summary, and
(i) follows from `RingHom.map_det`, `Ring.mem_jacobson_iff` and `Matrix.isUnit_iff_isUnit_det` as its
route says. No other sentence of the README or the plan promises a Lean statement (searched "Lean
file", "Suggested", "statable", "acceptance").

**N01.** Probe: a scratch copy whose 2.2 needs line read "CrystalsAndSyntomicWindows §§1.2(i), 2.3(d),
2.3(e) and 2.3(g); CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a) and 4.4(c)–(g);
AbelianDualityAndLiftingPartII §§1.2(b) and 1.2(c)" gave:

```text
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:494: CrystalsAndSyntomicWindows §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:494: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:495: AbelianDualityAndLiftingPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:495: CrystalsAndSyntomicWindowsPartIII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:495: CrystalsAndSyntomicWindowsPartIII §4.4: no roadmap has that name
sections: 5 finding(s) against b1062d93259a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The README as submitted gives 0 findings (below). The four family suppliers are board designs, neither
on main nor in a roadmap pull request.

## Checks

Dependency check (as prescribed, on the final README):

```text
candidate: CrystalsAndSyntomicWindowsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1067 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (as prescribed, on the final README):

```text
sections: 0 finding(s) against b1062d93259a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan: `design.validate_plan` returns `[]`; summary "3 layers, 7 targets, 48 tests, 0 gaps" (one test
added, `off_test_rings`). The plan is still written as `json.dumps(…, indent=1)` with a final newline.

`Suggested.lean`: none at the design stage, so no `#check @` run was made and no Lean name was added
or removed. No needs line changed. Ownership: the repair adds no construction, carrier or comparison.
No source was fetched; no machine path is in the changed files.

## Adversarial pass on the changed statements

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 3.6 closing sentence, now "at every test ring" | rank-zero model, `H = H_m`, `H′` = zero shell with `ℤ/2` off test rings; `s : R → R[1/p]`; `s = π : R → k` (test ring, `p = 0`, not good); `GW` (good) | `R[1/p]`: `1 − p·(1/p) = 0`, `|Q(s)| = 1`, `|Q′(s)| = 2`, no `u_s`; at `k`: `Q(s) = Q′(s) = 0`, other data `0`; at `GW`: `P′ = UPW`, `d′u = Ud`, `θ′u = Uθ` | false off test rings, true at test rings | qualifier added |
| 3.4(f), "3.6 relates, at every test ring, any two packages … on one base `X_m`" | same three rings | as above; packages from two choices of `(I, J)` share the base `X_m`, so 3.6 applies at test rings | holds as restricted | qualifier added |
| 2.3(c), "1.5 relates any two such at every test ring" | `H_m` from `(I, J)` and from `(I′, J′)`; the `ℤ/2` shell | at test rings `u_s` bijective (1.5(a)); at `R[1/p]` orders `1` and `2` for the second pair | holds as restricted | qualifier added |
| Guide and Scope, "uniqueness … on one base, at test rings" | zero shell against the `ℤ/2` shell, rank `0` | test rings: both `0`, `u_s = 0` bijective; `R[1/p]`: orders `1`, `2`, no isomorphism | qualifier needed and sufficient | qualifier added |
| New 3.6 Check (nothing transported off test rings) | as stated; `R ≠ 0` because `k ≠ 0` and `π` is onto | `R → R[1/p]` injective (p regular), so `R[1/p] ≠ 0`; `|ℤ/2| = 2 ≠ 1` | true | added |
| 3.6 Check, swapped formula, `n ≥ 1` | `p = 2`, `n = 1`; `p = 3`, `n = 1`; `n = 0` | `(1 + 2T)² − (1 + 2T²)² = 4T − 4T⁴ ≠ 0`; `(1 + 3T)² − (1 + 3T³)² = 6T + 9T² − 6T³ − 9T⁶ ≠ 0` (in `GW ⊂ ℤ_p⟨T, T⁻¹⟩`, a domain, `p` regular); `n = 0`: both sides the empty matrix | fails only for `n = 0` | `n ≥ 1` added |
| 3.4(d), `F_σ = (T, pT, σ, σ_div)` and the `p = 2` Check | `ℤ_2`, `σ = id`; `ℤ_3`, `σ = id`, `n = 1`, `P = [[0, 1], [1, 0]]`, `x = (1, 1)`, `a = 2` | `σ_div(2a) = a`, `σ(2a) = 2a = 2·σ_div(2a)`, constant `2`; `V = PE = [[0, 3], [1, 0]]`, `6x = D(2, 6)`, `F₁(6x) = P(2, 6) = (6, 2) = σ_div(6)·V(1, 1) = 2·(3, 1)` | holds | renamed, law written with `σ_div` |
| Conventions, Lean file states no theorem | 1.1(f)(i) over `ℤ_3 → 𝔽_3`, `1 × 1` matrix `4`; 1.1(f)(ii) with `e = [[1, 0], [c, 0]]` | `det = 4 ≡ 1`, unit in `ℤ_3`; `i₀ = (1, c)ᵀ`, `j₀ = (1, 0)`, `i₀j₀ = e`, `j₀i₀ = 1`: algebra on arbitrary matrices, no carrier of this roadmap | not a headline | statement plan withdrawn |
| F01 citations | each new id against the heading and clause at 26a663c | ten ids found, each clause states what the route uses (table above) | resolved | ids replaced |

## Beyond the filed text

- The 3.6 Check and plan test `off_test_rings` (the package is determined by the base at test rings
  only), and the test-ring qualifiers in 2.3(c), 3.4(f), 3.6, the reading guide and Scope (1.5, 3.6
  and these sentences are the design's additions).
- The name `σ_div` for the frame's divided Frobenius, and the rank condition in the 3.6 Check.
- The Acceptance-test paragraph (the filed text has none), now planning no Lean statement.

## Doubts about the filed text

None.

## Notes for the maintainer

- CrystalsAndSyntomicWindowsPartIII's design head is 26a663c (the review read 704630e); its section ids
  are unchanged between them for what this roadmap cites.
- No name another roadmap cites changed. The Downstream consumers list of CrystalsAndSyntomicWindowsPartIII
  already names the ids this README now uses.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §2(b), §2(d) (citations of Part III §§2(b), (c), (f), 4(a), (c)–(g)) | README 2.2, Layer 2 Dependencies, Scope, contract | same: the citations now carry the ids Part III's layers give its filed §§2 and 4 (2.2, 4.4), as the filed text cites them |
| §3(c) (Part III §3(c)) | README 2.3(c) | same: cited as Part III §3.3(c); one added sentence (on 1.5) restricted to test rings |
| §4(d) (`(T, pT, σ, pa ↦ σ(a))` a `p`-frame) | README 3.4(d), the display | reworded: the frame's fourth entry is named `σ_div`, defined as `pa ↦ σ(a)` |
| §4(f) (the package of an initial shell) | README 3.4(f) | same statement; its added closing sentence on 3.6 restricted to test rings |
