# FIX-RT-ObstructionToMixingPartIII~2

Two red-team reviews of round 2:
- RT-ObstructionToMixingPartIII~2a: verdict accepted, with small corrections C01–C02 and format notes N01–N03.
- RT-ObstructionToMixingPartIII~2b: verdict accepted, with small correction C01 and format notes N01–N02.

Neither review raises a finding (no F or R item), and I dispute none of the corrections or notes. I checked each one against the supplier texts and applied it. 2a/N01 and 2b/N02 make the same point and are settled once below. Each item has a section here, although only a dispute would need one.

Edited: `packages/ObstructionToMixingPartIII/README.md` (26 lines) and the module docstring of `packages/ObstructionToMixingPartIII/Suggested.lean` (one sentence). Unchanged: `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json`. No unit is added.

## RT-ObstructionToMixingPartIII~2a/C01 (small correction) — applied

`ObstructionToMixingPartII 3.14` is added to the Needs lines of 1.5 and 3.10, and `ObstructionToMixingPartII 4.16` to that of 3.10, with the matching Dependencies sentences of Layers 1 and 3. Contract lines: §3.14 now names users (1.3, 1.5, 2.7, 3.10, 4.13), and §4.16 names (3.9(c), 3.10, 4.13, 6.19).

Evidence: in the board design of ObstructionToMixingPartII, §3.14 opens with the definition of Seat(X), the stage slots whose node lies in the mask X. §4.16 defines scene(s) as the mask of the nodes of the board s. The statements of 1.5(c)–(d) use Seat(input f) and Seat(output f); those of 3.10(c)–(d) use Seat(scene f.s) and Seat(head f).

## RT-ObstructionToMixingPartIII~2a/C02 (small correction) — applied

Check "Everything and nothing" of 4.13:
- Old: "dim seats(all) = dim V/2, the dimension of the view of the stage slots by the first Check of 4.12".
- New: the walk (route of (d)) makes the views of the stage slots and the hub slots equal in dimension. By 4.12(b) they add to dim V (at dim V = 1 this is the first Check of 4.12).
- Added: with the stake sh/#shares, which lacks the factor 2, the stage slots would take all of dim V, against the walk.

## RT-ObstructionToMixingPartIII~2b/C01 (small correction) — applied

- 5.17 Needs and Dependencies gain HyperfiniteLengthCategoriesPartII 2.6 and 4.12, and 5.14 (smallness of [cols f]).
- Route (a) of 5.17 names the residue sum of a constant (§4.12(b)) and res multiplicative on the moderate cols f and ★stake(input f) (§2.6(b)).
- 5.18 gains HyperfiniteLengthCategoriesPartII 2.6; its routes (a) and (e) cite §2.6(b).

Evidence: in the board design of HyperfiniteLengthCategoriesPartII:
- §2.6(b) says that res commutes with sums, products and natural powers of moderate elements, and that res x ≤ res y if and only if x ≤ₐ y.
- §4.12(b) says Σ_s c = res(card s)·c, and that the same holds over a small I.

Contract lines §2.6 and §4.12 now list 5.16–5.18 and 5.17(a). The §2.6 line was also missing 5.16, whose Needs line already cited it.

## RT-ObstructionToMixingPartIII~2a/N01, RT-ObstructionToMixingPartIII~2b/N02 (format note) — applied

Each Check-only use is marked on its supplier's contract line, as HyperfiniteLengthCategoriesPartIII §3.10(b) already was:
- SimultaneousArithmeticRealization §1.1: the Check of 2.6 on weights uses the payload of a cell (§1.1(c)).
- ObstructionToMixing §§3.13–3.15: the Check of 2.7 on β uses §3.13(a), and the Check of 5.17 on one column uses §3.15.
- ObstructionToMixingPartII §3.15: the Check of 6.21 on activity.

No Needs line changed for these. The second Check of 6.21 that 2a names cites this roadmap's 4.13, which 6.21 reaches through 6.19, whose Needs line lists 4.13.

## RT-ObstructionToMixingPartIII~2a/N02 (format note) — applied

- Route (ii) of 1.4 now locates both terms: "with cut = A^(−200) (ObstructionToMixing §3.14) and bite the drop of the total of a layer along f (ObstructionToMixingPartII §2.10(a))".
- The route now cites ObstructionToMixing §3.14, so `ObstructionToMixing §3.14` joins 1.4's Needs line and the Layer 1 Dependencies.
- The contract line for §§3.13–3.15 adds cut. The line for §§2.8–2.10 adds hop and bite.

Evidence:
- §3.14 at the head of the open pull request that adds ObstructionToMixing opens "Put K = A^500, tests = A^400, samples = A^1000, cut = A^(−200), …".
- ObstructionToMixingPartII §2.10(a) (board design) states total(t, j) = total(s, j) − bite.

## RT-ObstructionToMixingPartIII~2a/N03 (format note) — applied

At the first use of "log L ≺ n":
- Summary (the veto): it now reads "…and log L ≺ n, where n = 2^bit is the infinite power of two fixed with the constants of the last layer, …".
- Module docstring of `Suggested.lean`: it now reads "`log L ≺ n`, where `n = 2^bit` is the infinite power of two of README 6.20, …".

## RT-ObstructionToMixingPartIII~2b/N01 (format note) — applied

- 6.22, "Overflow": "packs of n^130 tosses" → "packs of pack = n_p^130 tosses".
- 6.22 also uses bare n for 2^bit, in "2^50 ≤ h′ ≤ n" and "q_c = n and d_c = res n". So the Notation table row for n = 2^bit now says "n, in 6.20–6.22 only" (was "6.20–6.21"). The table and 6.22 now agree.

## Same pattern elsewhere

The scans below used scratch scripts on the README and covered every section.
- **Defined terms against Needs lines.** For each supplier term defined in one section (Seat, scene, stake, the clips of §4.20, switches, masks, the walk, cut, bite, res, pending), I listed the sections that use it and checked whether the defining section is on the Needs line or reached through a cited section of this roadmap.
  - The only gaps were 1.5 and 3.10 (Seat, scene) and 1.4 (cut), all repaired above.
  - 2.7 names "the masks ret_x(σ) and ret_z(σ)". These masks are defined in ObstructionToMixingPartII §4.20, which 2.7 cites, so no change.
  - 6.22 compares and needs nothing.
- **Supplier citations in Checks and routes.** The only citations outside their section's Needs line were the four Check-only ones above, plus 0.23's, which was already marked.
- **Dependencies against Needs lines.** All 23 Dependencies sentences equal their Needs lines, section by section.
- **Contract lines I touched.** Their lists of users equal the sections whose Needs lines cite them. One more slip on the §§2.8–2.10 line is fixed: 3.8 cites ObstructionToMixingPartII 2.8 and 2.9, and the line now lists 3.8.
- **Residue arithmetic.** No other route uses res arithmetic without HyperfiniteLengthCategoriesPartII 2.6 on its own Needs line, except through cited sections (6.21's Check reaches it through 6.19).
- **Bare n in Layers 4–6.** The remaining bare uses are the bound integer variable n ∈ ℤˢ of wave(n) in 5.14, which is not the stage's n, and n = 2^bit in 6.20–6.22. No change.

## The adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.4(ii), side condition 10/M² ≤ cut·bite (pointer only) | stage with n = 2^40; L at its least value (n^500)^10000 = 2^200000000 | cut = A^(−200) = n^(−100000) = 2^(−4000000). The condition asks bite ≥ 10·A^200/M² = 10·2^4000000·exp(−2L^20), which is below exp(−L^20) = 1/M, the least width of a good cell (SimultaneousArithmeticRealization §1.1(c)), by a factor exp(−L^20)·10·2^4000000 | a weak condition; it stays the library's (T2), and I did not recompute bite | pointers; OTM §3.14 on Needs |
| 5.17(a) rank of the harness | formal cols = 1; cols = 2; a non-moderate cols | Σ over [1] of dim X(f) = dim X(f) = res(1)·dim X(f); over [2], 2·dim X(f). If cols were not moderate, res(cols) = 0, while res(cols·stake(input)) = res(stake(head)) ≤ 1/2 could be positive. So moderateness is needed, and under a track cols f ≤ Rows = q_c^4096000 is moderate (5.14(a)) | holds | route cites HLC-II §§2.6(b), 4.12(b), 5.14(a) |
| 5.18(a) res(Rows) = res(Abar)^64 ≤ b² | Abar = q_c^64000 moderate | res(Abar^64) = res(Abar)^64 (powers, §2.6(b)); b² = res(Abar)^66 ≥ res(Abar)^64 as res(Abar) ≥ 1 | holds | citation |
| 5.18(e) res(\|Steps\|ₕ)·gap(24) ≤ gap(21) | \|Steps\|ₕ ≤ Abar³ (5.14(a)) | \|Steps\|ₕ ≤ₐ Abar³ gives res(\|Steps\|ₕ) ≤ res(Abar)³, and res(Abar)³·res(Abar)^(−24) = res(Abar)^(−21) = gap(21) ≤ gap(19) | holds | citation |
| 4.13 Check "Everything and nothing" | dim V = 1, 2; m = all, ∅; stake variant sh/#shares | dim V = 2: seats(all) = 2·(1/2) = 1, hub view 2 − 1 = 1, equal as the walk requires. Variant: stake′(all) = 1, so seats(all) = dim V and the hub view is 0, against the walk unless V = 0. m = ∅: sh(∅) = 0, view(none) = ⊥, 0 = 0 | holds; the variant is excluded | reworded |
| Summary and docstring: n = 2^bit | 6.20 | bit = Qbits_K/2^20 is infinite, n = 2^bit, and Large(L) reads log L ≺ n with this n | agrees with 6.20 | wording |
| 6.22 Overflow: pack = n_p^130 | live stage | ★pack = (★n_p)^130 = N0^130 = n^16640. The bare n^130 would read as (2^bit)^130, a different number | corrected notation | wording; table range 6.20–6.22 |
| Contract lines (users) | Needs lines of all 24 sections | OTMII §3.14: 1.3, 1.5, 2.7, 3.10, 4.13. §4.16: 3.9, 3.10, 4.13, 6.19. HLC-II §2.6: 0.24, 4.13, 5.16, 5.17, 5.18, 6.19. HLC-II §4.12: 0.24, 5.17, 5.18. OTM §3.14: 1.4, 5.14 (in Layers 1 and 5). OTMII §§2.8–2.10: Layers 1–2, 3.8, 4.11, 6.21 | lists equal | lists updated |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ObstructionToMixing §3.14 | yes, head of the open pull request that adds ObstructionToMixing | yes | cut = A^(−200), in the route's side condition |
| 1.4 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | (a): total(t, j) = total(s, j) − bite; already on the Needs line |
| 1.5 | ObstructionToMixingPartII 3.14 | yes, accepted board design | yes | Seat(X), for Seat(input f) and Seat(output f) in (c), (d) |
| 3.10 | ObstructionToMixingPartII 3.14 | yes, accepted board design | yes | Seat(X), for Seat(scene f.s) and Seat(head f) in (c), (d) |
| 3.10 | ObstructionToMixingPartII 4.16 | yes, accepted board design | yes | scene(s), the mask of the nodes of a board |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | (b): res commutes with products of moderate elements |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | (b): Σ_s c = res(card s)·c, likewise over a small I |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | (b): natural powers; res x ≤ res y iff x ≤ₐ y |

The other items of these Needs lines are unchanged; both reviews checked them in their tables at this head.

## Checks

- `Suggested.lean` declares nothing, so there was no `#check` scratch file to compare. Only its module docstring changed. `lake env lean packages/ObstructionToMixingPartIII/Suggested.lean`, run from the content checkout, exited 0 with no output.
- Dependency check (`gate --depcheck … --movable`): `depcheck: 155 roadmaps, 816 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. An earlier run in this round, against the previous index, printed 156 roadmaps and 0 problems.
- Section check (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at f5caab5); ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 0abd367b29e6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` gives the same five leads as before. They are the board-only suppliers ObstructionToMixingPartII, SimultaneousArithmeticRealization, and HyperfiniteLengthCategories with its Parts II and III, which have no text on main or in an open pull request. No Lean name was found missing.
- No gate failures were listed for this round.
- No source was fetched or added; `sources.toml` is unchanged.

## For the maintainer

- No id of this roadmap changed, and no declaration name changed. The new Needs items cite suppliers already cited elsewhere in this README, all earlier in the merge order: ObstructionToMixing §3.14, ObstructionToMixingPartII §§3.14 and 4.16, and HyperfiniteLengthCategoriesPartII §§2.6 and 4.12. So no supplier edge is new at the level of roadmaps.
- Ownership against open pull requests was not re-searched. This round adds no construction, only citations of existing supplier sections.

## Beyond the filed text

Beyond the filed text:
- the second half of the Check of 4.13 (the stake variant without the factor 2, which the walk excludes);
- the Check-only marks and the added users on the contract lines;
- the pointers for cut and bite in 1.4(ii);
- the explicit steps by HyperfiniteLengthCategoriesPartII §§2.6(b) and 4.12(b) in the routes of 5.17(a) and 5.18(a), (e).

No target was added.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4 | 1.4 (route (ii), Needs line) | same; the route locates cut and bite, and ObstructionToMixing §3.14 is cited for cut |
| §5 | 1.5 (Needs line) | same; ObstructionToMixingPartII 3.14 cited for Seat |
| §10 | 3.10 (Needs line) | same; ObstructionToMixingPartII 3.14 and 4.16 cited for Seat and scene |
| §13 | 4.13 (Check) | same; only a Check reworded |
| §17 | 5.17 (route (a), Needs line) | same; the filed route's step "rank = res(cols)·dim X(f) = res(cols·stake input)" now names its two inputs |
| §18 | 5.18 (routes (a), (e), Needs line) | same; citations added to the filed route's res(Rows) = res(Abar)^64 and to the final bound |
| §22 | 6.22 (Overflow) | reworded: the filed "packs of n^130 tosses" written n_p^130, in the roadmap's notation for the stage's n |
| Notation (filed §20: n = 2^bit) | Conventions, Notation table | reworded: the range of the renaming covers 6.22 too |
