# FIX-RT-RestrictionToSynchronizedIntervalsPartVII~2

Repair of red-team round 2 (passes a and b). Both reviews accepted the roadmap and raised no finding. They raised five notes in all: two small corrections and a format note in pass b, one small correction and one format note in pass a. All five are right. Four are applied as suggested. One (~2a/C01) is applied with a narrower list than the review gave.

The pattern search behind the two needs-line notes found five more sections with the same omission, and one uncited step in a route (2.11). They are repaired too and listed under "Pattern search".

Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-RestrictionToSynchronizedIntervalsPartVII~2a/C01 (small correction) — applied differently

**Change (status line of 0.27).** Old: "The library states (c)–(h) for the air it chooses". New: "The clauses that name an air are the second sentence of (c), the identity of (e), the second sentence of (g) and the first sentence of (h): the library states them for the air it chooses …", plus a sentence saying that the other clauses name no air.

**Evidence.** I checked each clause of 0.27 against its statement here and against the library at commit 25d68c0.

- **Clauses that name the air:**
  - Sky is defined through `z.air.fly₂` (OAI26lib RB/Sky.lean lines 35–38).
  - row₂ is defined through `z.air.fly₂` (RB/Toll.lean line 70). `Sync.row_sync` and `Sync.fly₂_branch` (RB/Toll.lean lines 91–96 and 131–132) state the second sentence of (c).
  - The identity of (e) is `air_vertical` (RB/Wind.lean lines 36–37).
  - `sky_pow` and `climb` (RB/Sky.lean lines 47 and 58–59) state the second sentence of (g).
  - `Sync.fly_sky` (RB/Sky.lean lines 79–81) states the first sentence of (h).
- **Clauses that name no air:**
  - `seat_liftBill` is stated in `namespace Params` (RB/Sky.lean lines 18–24).
  - `Sync.twist_pow` and `Sync.fly` (RB/Sky.lean lines 84–86 and 92–93) state the last two sentences of (h).
  - `shadow_push` (RB/Shadow.lean lines 47–49) states (d).
  - The stability claim of (e) is `Sync.ver₂` (RB/Global.lean line 123). Its statement has no air; only its proof uses `air_vertical`.
  - (f) is in RankCircuits/Rectangle/Fly.lean.
  - (a) and (b), and the first sentence of (c) (`Sync.row`, RB/Toll.lean line 81), name no air either.

**Why "applied differently".** The review listed all of (e). Only the identity fly₂(s, p, vertical(p, A)) = ver₂(s, p, A) names the air, so the new line names that identity alone. Nothing else in the README states the library's form clause by clause. The air convention in the Conventions, the opening of 0.27 and the Statuses bullet are consistent with the new line and stay as they are.

## RT-RestrictionToSynchronizedIntervalsPartVII~2a/N01 (format note) — applied

**Change.**
- Needs line of 4.20: gains RestrictionSpacesOfStationsPartIII §§2.10 and 2.12.
- Needs line of 4.23: gains RestrictionSpacesOfStationsPartIII §2.10.
- Layer 1 Dependencies: "the first Check of 1.2 uses 2.6" → "… uses 2.6 and RestrictionToSynchronizedIntervalsPartV §1.1".
- Layer 2 Dependencies: gains "the first Check of 2.10 uses RestrictionToSynchronizedIntervalsPartV §1.1".

**Evidence.**
- The statements of 4.20(d)–(e) assume rooted z (RestrictionSpacesOfStationsPartIII §2.12(b)). 4.20(e) uses the span b through guard_b, and its route uses the cuts restrict(L, μ) and restrict(U, μ) (§§2.12(d) and 2.10).
- 4.23(c) defines the helm with restrict(U, c.x) × restrict(U, c.y).
- The first Check of 1.2 uses the dimension formula of a frame. The first Check of 2.10 (τ = 0) uses r(U₀) = ⊤. Both are RestrictionToSynchronizedIntervalsPartV §1.1(c) (at the head of its open pull request).

## RT-RestrictionToSynchronizedIntervalsPartVII~2b/C01 (small correction) — applied

**Change.**
- Needs line of 2.14: "RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6 and 3.15" → "§§1.1, 1.2, 1.6, 2.7 and 3.15".
- Needs line of 2.15: "RestrictionSpacesOfStationsPartII §§3.11 and 3.14" → "§§1.2, 3.11 and 3.14".

**Evidence.**
- 2.14(b)–(c) assume Pairing(s, t, p, k), and the route of (c) uses its content ("Pairing makes s live and p in the menu"). Pairing is defined in RestrictionSpacesOfStationsPartII §2.7(b): s and t live, p in the menu, k > 0, t.a = p^k·s.a and t.b = p^k·s.b.
- The route of 2.15(a) takes Pass(α, x, 1) from α ≲ x. That is the last sentence of RestrictionSpacesOfStationsPartII §1.2(c) ("widths x ≲ y give Pass(x, y, 1)"), read at the settings of z_b.
- Both sections come earlier, so no cycle. The roadmap-level edges are unchanged, because the supplier was already on both lines.

## RT-RestrictionToSynchronizedIntervalsPartVII~2b/C02 (small correction) — applied

**Change (route of 4.22(b)).** "up to quantities tiny at v(G) = Ej_17" → "up to quantities tiny at v(G), hence at Ej_17, v(of(x)) being equivalent to x (HyperfiniteLengthCategoriesPartII §1.2(b))". The Layer 4 Dependencies sentence for 4.22 gains HyperfiniteLengthCategoriesPartII §1.2.

**Evidence.**
- G = EjS_17 = of(Ej_17) (HyperfiniteLengthCategoriesPartII §5.14).
- §1.2(b) of the accepted design says that v(of(x)) is equivalent to x. It does not say they are equal.
- Equivalent g and h give the same relations ≼ and ≺ by the last law of §1.1(b) (x ≼_g y and s_g ≼_h 1 give x ≼_h y), applied both ways. So "tiny at v(G)" and "tiny at Ej_17" are the same condition, and the route's conclusion is unchanged.

## RT-RestrictionToSynchronizedIntervalsPartVII~2b/N01 (format note) — applied

**Change (Conventions, after the table of the family's suppliers).** Added: "The table is a key to the numbering, not a list of the sections used: those are on the needs lines and in the Dependencies of each layer, and the other sections of these roadmaps cited here, RestrictionSpacesOfStations §§1.3–1.5 and 1.7 and HyperfiniteLengthCategoriesPartII §4.13, follow the same rule."

**Evidence.** I listed every cited id per roadmap with a script and compared the list with the table's rows. The only ids outside the rows are:
- RestrictionSpacesOfStations §§1.3, 1.4, 1.5 and 1.7. §1.3 appears only in the table of words with two meanings.
- HyperfiniteLengthCategoriesPartII §4.13.

The headings bear out the rule (minor id n is short reference §n): RestrictionSpacesOfStations has `### 1.3`–`### 1.7` at the head of its open pull request, and the accepted design of HyperfiniteLengthCategoriesPartII has `### 4.13`.

## Pattern search

**Explicit citations.** A script compared every explicit citation of a supplier section in a section's statement, route and Checks with that section's needs line and its clause in the layer's Dependencies. Before the edits it found only the two Check omissions of ~2a/N01. After the edits it finds none.

**Notion-level uses.** A second scan looked for the notions the notes named, used directly in a statement or route:
- Pairing and Pass (RestrictionSpacesOfStationsPartII §§2.7 and 1.2);
- rooted, span and restrict, and Sync(z, T) as a hypothesis (RestrictionSpacesOfStationsPartIII §§2.12 and 2.10);
- μ_s < floorWide (RestrictionSpacesOfStationsPartII §1.1(c)).

It led to these further repairs:
- **0.28.** The needs line gains RestrictionSpacesOfStationsPartII §2.7: (c) and (d) assume Pairing, and the route of (c) uses it to make the shares at s and t agree.
- **1.4.** The needs line gains RestrictionSpacesOfStationsPartIII §2.10: (c) assumes Sync(z, T).
- **1.5.** The needs line gains RestrictionSpacesOfStationsPartII §1.2: the table of (b) uses Pass of z_b and CheapB as conditions, and the route uses Pass of z.
- **2.11.** Three changes:
  - The route of (a) used ev(s, x)(restrict(U, x)) = restrict(U, μ_s) without a source. It now cites RestrictionToSynchronizedIntervalsPartV §2.7(a) (for live s, a width x and μ_s ≲ x), "as μ_s < floorWide ≤ x, RestrictionSpacesOfStationsPartII §1.1(c)".
  - The needs line gains RestrictionSpacesOfStationsPartII §1.1 and RestrictionSpacesOfStationsPartIII §2.10.
  - The Layer 2 Dependencies sentence for 2.11 gains RestrictionToSynchronizedIntervalsPartV §2.7.
- **4.20.** The needs line also gains RestrictionSpacesOfStationsPartII §1.1: the route of (d) uses μ_(c.s) < floorWide ≤ c.y.

**Left as they are, with the reason.**
- 2.16 uses Pairs only as a case of its route. Pairs is this roadmap's 1.1(b), and 1.1 is on 2.16's needs line.
- The standing words "live", "wide", "valid", "Seat" and "mass" occur in most sections. The Conventions define them with their locators, and the sections reach them through the earlier sections they cite. The reviews raised none of these uses, and I did not widen every needs line for them.

Every other use of the identity ev(s, x)(restrict(U, x)) = restrict(U, μ_s) already carries a citation: 0.27(c) and 4.20(e) cite RestrictionToSynchronizedIntervalsPartV §2.7(a), and 4.23(c) cites 0.27(c).

## Checks

- **`lake env lean packages/RestrictionToSynchronizedIntervalsPartVII/Suggested.lean`**, run from the content checkout: exit 0, no output. The file is unchanged and declares nothing, so there was no `#check @name` comparison to make.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 168 roadmaps, 988 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`). It gave 0 findings before the edits too:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
  sections: 0 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Residue scans** of the worker on the README (process words, TeX, LaTeX, pull-request numbers, private paths, long fences): 0 each.
- No gate failures were listed for this round.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.28 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of its open pull request) | yes: (b) defines Pairing(s, t, p, k) | used by (c), (d) and the route of (c) |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (head of its open pull request) | yes: (c), dimension of a framed subquotient | first Check only |
| 1.4 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes: Sync(z, T) | hypothesis of (c) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes: (b) Pass, CheapB | conditions of the table of (b) |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (head) | yes: (c), r(U) = ⊤ and D ↦ r(D) monotone | first Check only |
| 2.11 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes: (c), μ_s < floorWide for live s; wide means floorWide ≤ x | route of (a) and the Check |
| 2.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes: restrict(T, x) | route of (a) |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (head) | yes: (a), ev(s, x)(restrict(U, x)) = restrict(U, μ_s) for live s, a width x and μ_s ≲ x | Layer 2 Dependencies |
| 2.14 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes: (b), Pairing | (b), (c) and the route of (c) |
| 2.15 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes: (c), widths x ≲ y give Pass(x, y, 1) | route of (a) |
| 4.20 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes: (c), μ_s < floorWide | route of (d) |
| 4.20 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes: restrict, mass | route of (e) |
| 4.20 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes: (b) Rooted, (d) spans | (d), (e) |
| 4.22 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | yes: (b), v(of(x)) is equivalent to x | Layer 4 Dependencies |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes: restrict | the helm of (c) |

## Adversarial pass (changed text)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.27 status: which clauses name an air | each sentence of (a)–(h) against its symbols and its library declaration | (a), (b), (d), (f), the first sentence of (c) and of (g), the stability claim of (e) and the last two sentences of (h) have no fly₂, row₂ or Sky; the second sentence of (c) has row₂ and fly₂, the identity of (e) fly₂, the second sentence of (g) Sky, the first sentence of (h) Sky; `Sync.ver₂` (RB/Global.lean line 123) has no air in its type | the list is exact | status line |
| Conventions: the other cited ids follow the rule | every cited id against the table's rows | RestrictionSpacesOfStations: cited 1.3–1.7, 2.8–2.10, 3.11, 5.17–5.19; rows 1.6, 2.8–2.10, 3.11, 5.17–5.19; rest 1.3, 1.4, 1.5, 1.7. HyperfiniteLengthCategoriesPartII: cited 1.1, 1.2, 2.6, 2.7, 4.12, 4.13, 5.14; rows lack 4.13. All other rows cover their cited ids | list complete; headings `### 1.3`–`### 1.7` and `### 4.13` exist | one sentence |
| 4.22(b), tiny at v(G) and at Ej_17 | g = v(EjS_17), h = Ej_17 | v(of(Ej_17)) is equivalent to Ej_17, so g ≼_h 1 and h ≼_g 1. By the last law of §1.1(b), ≼_g = ≼_h, hence ≺_g = ≺_h. "Tiny" is ≺ 1, so the two conditions coincide; then tiny at Ej_17 gives tiny at Ej_12 ≤ Ej_17 (§1.2(d)) | holds; the conclusion is unchanged | wording and locator |
| 2.11(a), the cited identity | x = floorWide; x wide with x > floorWide; s not live | (i) μ_s < floorWide = x, so μ_s ≲ x and RestrictionToSynchronizedIntervalsPartV §2.7(a) applies. (ii) The same. (iii) Not covered, but (a) assumes s live. U is a cut of the span, so Sync(z, U); x is a width of z (RestrictionToSynchronizedIntervalsPartV §2.6(d)) | the hypotheses of §2.7(a) are met | citation added |
| 2.14(c) via Pairing | bands (1, 2), (2, 4), p = 2, k = 1; band (3, 6) | Pairing holds, so s is live and 2 is in the menu; 3 ≠ 2^k·1, so Pairing fails and (c) assumes nothing | the content used is the definition | needs only |
| 2.15(a), Pass from ≲ | α = x; α < x; α ≲ x with α > x by a tiny amount | Pass(x, x, 1), as ht 1 = 0; Pass(α, x, 1) from α ≤ x; α + 0 ≲ x at v(EjS_54) is the definition of Pass at z_b | §1.2(c) at z_b's settings covers all three | needs only |
| 4.20(d), surjectivity of ev(c.s, c.y) | c.y = floorWide | μ_(c.s) < floorWide = c.y; ev(s, y)∘vx(μ_s, y, 1) = id (RestrictionSpacesOfStationsPartIII §1.5(a)) | holds | needs only |
| 1.2 and 2.10, first Checks | L = U; τ = 0 | dim V′(x) = 0 = (mass U − mass L)·res x; r(knot(U, s, p, m)) = ⊤, and down of Y ≥ knot is ⊤ by monotonicity | consistent with §1.1(c) | Dependencies only |

## Maintainer notes

- No Lean names, section ids, clause letters or Checks changed or moved. No statement changed: the edits touch needs lines, Dependencies sentences, one status line, one convention sentence and two routes (2.11(a), 4.22(b)), all to cite what is already used.
- No new supplier and no new roadmap-level edge: every added id belongs to a supplier already cited on the same line or in the same Dependencies paragraph. The contracts already list every added section.
- Ownership against open pull requests: nothing new is constructed. The cited sections were read at the heads of the open pull requests of RestrictionSpacesOfStationsPartII (#9230), RestrictionSpacesOfStationsPartIII (#9112), RestrictionSpacesOfStations (#9131) and RestrictionToSynchronizedIntervalsPartV (#9491), and in the accepted board design of HyperfiniteLengthCategoriesPartII.
- RestrictionToSynchronizedIntervalsPartV is now an open pull request (#9491), no longer a board design only. The README still names it without ids on its needs lines and lists its sections in the Dependencies. The section check reads that form as 0 findings, and this round does not change it.

## Beyond the filed text

- The added needs-line ids and Dependencies entries listed above.
- The convention sentence on the table of the family's suppliers.
- The citation of RestrictionToSynchronizedIntervalsPartV §2.7(a) in the route of 2.11(a).
- The locator HyperfiniteLengthCategoriesPartII §1.2(b) in the route of 4.22(b).
- The clause-by-clause status line of 0.27 (a Layer 0 section, not a filed section).

## Doubts about the filed text

None new.

## Filed text

| Filed section | Here | Result |
| --- | --- | --- |
| §2 | 1.2 | same: statement and Checks unchanged; the Layer 1 Dependencies name RestrictionToSynchronizedIntervalsPartV §1.1 for the first Check (~2a/N01) |
| §4 | 1.4 | same: statement unchanged; needs line gains RestrictionSpacesOfStationsPartIII §2.10 (pattern) |
| §5 | 1.5 | same: statement unchanged; needs line gains RestrictionSpacesOfStationsPartII §1.2 (pattern) |
| §10 | 2.10 | same: statement and Checks unchanged; the Layer 2 Dependencies name RestrictionToSynchronizedIntervalsPartV §1.1 for the first Check (~2a/N01) |
| §11 | 2.11 | same: statement unchanged; the route of (a) cites RestrictionToSynchronizedIntervalsPartV §2.7(a); needs and Dependencies follow (pattern) |
| §14 | 2.14 | same: statement unchanged; needs line gains RestrictionSpacesOfStationsPartII §2.7 (~2b/C01) |
| §15 | 2.15 | same: statement unchanged; needs line gains RestrictionSpacesOfStationsPartII §1.2 (~2b/C01) |
| §20 | 4.20 | same: statement unchanged; needs line gains RestrictionSpacesOfStationsPartII §1.1 and RestrictionSpacesOfStationsPartIII §§2.10 and 2.12 (~2a/N01, pattern) |
| §22 | 4.22 | same: statement unchanged; route of (b) reworded at one step with a locator (~2b/C02) |
| §23 | 4.23 | same: statement unchanged; needs line gains RestrictionSpacesOfStationsPartIII §2.10 (~2a/N01) |

0.27 and 0.28 are not filed sections of this roadmap. They are Layer 0 sections that the accepted plan writes for RestrictionToSynchronizedIntervalsPartVI. Their changes are listed above. The Conventions sentence touches no filed statement.
