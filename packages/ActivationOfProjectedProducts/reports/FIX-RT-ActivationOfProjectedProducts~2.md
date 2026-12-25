# FIX-RT-ActivationOfProjectedProducts~2

This round repairs red-team round 2, passes a and b. Both passes accepted the roadmap and neither raises a finding (no F item). Pass a raised C01, C02 and N01–N04. Pass b raised C01, N01 and N02. Pass a's C01 and pass b's C01 are the same correction, and so are the 4.15 halves of the two N02 notes. I checked every item against the consumers' and suppliers' open heads and against OAI26lib at commit 25d68c0. All items were applied except one: the 3.7 half of pass b's N02. Its suggested repair would create a cycle among the needs, so it was applied differently (section below). Only `packages/ActivationOfProjectedProducts/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-ActivationOfProjectedProducts~2a/N02, RT-ActivationOfProjectedProducts~2b/N02 (format note) — applied differently

**The 4.15 half (both notes): applied.** The second Check of 4.15 computes with 2.4(g). The 4.15 Needs line now reads §§1.2, 2.4, 2.5, 3.6, …. The Dependencies paragraph adds 2.4 and says that the second Check is what needs it.

**The 5.14 half (pass a): applied.** Items 1, 3 and 7 name 1.1, 3.6 and 2.4. The Needs line and the Dependencies paragraph now list §§1.1, 1.2, 2.3, 2.4, 2.5, 3.6, …, 4.15 and 5.12.

**The 3.7 half (pass b): not applied as proposed.** Pass b proposed adding "4.9(b), used by the Check only" to the Needs line of 3.7. That would put a later section on 3.7's Needs line. Every sentence of a Needs paragraph is read as a need, and 4.9 needs 3.7 (its Needs line: §§1.2, 2.4, 2.5, 3.6, 3.7 and 3.8). The result would be the cycle 3.7 → 4.9 → 3.7, which the rules on sections forbid. A forward pointer belongs in ordinary prose. So the Check itself now says so: "(4.9(b))" becomes "(4.9(b), a later section that rests on this one)". The Needs line of 3.7 is unchanged.

Pattern: a scan of every section's text against its Needs line found no other omitted earlier section. The other numbers it found are forward pointers in prose: 2.3 → 2.4(c), 3.6(ii); 2.4 → 5.12(b); 4.9 → 4.10, 4.11, 4.15.

## Small corrections and format notes applied (no dispute)

- **~2a/C01, ~2b/C01 (consumer list).** Checked at the heads. ActivationOfProjectedProductsPartII cites 1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11 and 5.12, and never 4.10. Its line changes "4.9–4.11" → "4.9, 4.11". SimultaneousArithmeticRealizationPartIII cites 1.1, 1.2, 2.4 (2.4(h)), 2.5, 3.6, 3.7, 3.8, 4.9, 4.10 (4.10(a)), 4.11, 5.12 and 5.13. Its line changes "1.2, 4.9, 4.11, 5.12 and 5.13" → "1.1, 1.2, 2.4, 2.5, 3.6–3.8, 4.9–4.11, 5.12 and 5.13". Its one mention of 5.14 compares items 8 and 10 and is not a use. The other consumer lines agree with their heads: ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII and PartIV, and SimultaneousArithmeticRealizationPartII and PartIV. SimultaneousFeasibilityOfPricesPartIII mentions 4.15 only to say that it uses start traces.
- **~2a/C02 ("a run" undefined).** Verified at commit 25d68c0. In DT/Run.lean, `Run` is a roll with `Anchor h` for all sufficiently low h. In DT/Mount.lean, `Anchor h` says that, at horizon-most clocks, `RD` holds of the shot's configuration, the site core(h) and the port. `RD` (DT/Recover.lean) is "x matches x + record(p, f)". `Ready.run`, `Ready.run_start`, `Run.pi` and `Iso.run` are in DT/Run.lean, `Kit.rig_run` in DT/Kit.lean, and `Lab.pay_iso` needs y to be a run.

  The route of 5.12(c) now has a sentence: "Here a *run* is a roll y such that, for every sufficiently low anchor h, at horizon-most clocks the configuration of its shot matches that configuration with record(core(h), port_y) added …; ready reels and ready reels placed at a start are runs, finite products of runs are runs, and x is a run when y is, so the rig of a context at any starts is a run". Matching is that of PressureLawsAndTaggedPacketsPartIV §2.2.

  The pattern led to three further changes. The Locators of 5.12 name these declarations. core(h) is defined in PressureLawsAndTaggedPacketsPartII §1.1, so that section joins the Needs line and the Dependencies of 5.12. The route of 5.13, which applies the fact to rigs, now reads "the lab's price is the same on isomorphic runs, and rigs are runs".
- **~2a/N01 ("its §").** Each "its §n" is replaced by the roadmap's full name. That covers the scope paragraph on the four kit facts (PressureLawsAndTaggedPacketsPartIV §2.3(a), (b)), the Conventions (PressureLawsAndTaggedPackets §1.8, PressureLawsAndTaggedPacketsPartII §1.3) and the list of what is cited (PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 2.2 and PressureLawsAndTaggedPacketsPartII §§1.2, 1.3). No "its §" remains.
- **~2a/N03 (letters in 2.3(d)).** The stitch inequality "Q(v, a + b, T) ≤ Q(v, a, X) + Q(cold, b, Y) for all starts a, b" → "Q(v, g + h, T) ≤ Q(v, g, X) + Q(cold, h, Y) for all starts g, h". The route follows: "(a) at the starts g/p and wh: Q(v, g + h, T) ≤ p·Q(v, g/p, (1/p)∗X) + Q(v, wh, w∗Y)/w". The reals a, b of the dilation law are unchanged.
- **~2a/N04 (second Check of 2.4).** "= 0 by (a) and the law empty" → "= 0, a test below the reveals costing nothing (PressureLawsAndTaggedPacketsPartIV §1.1(a))". That clause states "t ≤ reveals(s) gives Q(v, s, t) = 0" at its head 9924448, and its (o) gives exact(0, f) ≤ exact(D, f).
- **~2b/N01 (column head).** "Cited as" → "Family's number".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.3(d) stitch inequality, starts g, h | X = exact(2, f), Y = exact(3, f), cold, g = h = 0, ent_c(f) = log 2; one desk, f = id, e = log 2, g = 0, h = 1 | 5 log 2 = 3.465736 on both sides; left Q(cold, 1, exact(5, id)) = 4e = 2.772589 by shift invariance and cold scaling, right Q(cold, 0, exact(2, id)) + Q(cold, 1, exact(3, id)) = 2e + 2e = 2.772589 | holds, equality | letters |
| 2.3(d) route | w = 4, p = 3/4, starts g/p and wh | (3/4)(g/(3/4)) + (1/4)(4h) = g + h; first term Q(v, x·g, x∗X) at x = 1/p → 1 by (b); second Q(v, wh, w∗Y)/w → Q(cold, h, Y) by (c) | holds | letters |
| 2.4 second Check | one spot p, e(p) = log 2, u = 1, d = 0, D > 0 | exact(0, id) ≤ exact(D, id) = reveals(D) (PressureLawsAndTaggedPacketsPartIV §1.1(o)), so the cost is 0 by its (a); the formula of (g) without u ≤ d gives −log 2 = −0.693147 | holds | citation |
| 3.7 Check (wording) | d = 0, d = 2 for start(s), Σe = log 6 | value 0 at d = 0; 2 log 6 = 3.583519 = 2·p(roots(s, 1)) | holds | forward pointer made explicit |
| 4.15 second Check (needs 2.4) | w = 1, e(r) = log 2, e(r′) = log 3 | inc_c(exact(0, sym_r)) = (2w·e(r) + w·e(r′)) − (w·e(r) + w·e(r′)) = 0.693147; left −w·e(r′) = −1.098612; right w·e(r) − w·e(r′) = −0.405465 | the Check stands; 2.4(g) is now on the Needs line | Needs, Dependencies |
| 5.12(c), run | y ready on finite nonempty Ω; y = x placed at s; y a roll whose shots hold the port at no low core(h) | `Ready.anchor` gives Anchor h for h ≤ 0, `Ready.anchor_start` for h ≤ s: runs; the last is no run, and the lab's price there is the junk value of a limit along the anchors | the price fact holds for runs and is claimed for runs only | definition added |
| 5.12(c), Iso and price | x = y, e = id, E = id; x isomorphic to y along (e, E), y a run | `Lab.pay_iso`: pay x (t pulled back along e) = pay y t; identity case trivially equal; `Iso.run` makes x a run | holds | none |
| 5.13 route | rig of ctx(R(x)) at t, rig of c at s | both runs (`Kit.rig_run`, any starts); isomorphic (LX/Roster.lean, iso); `Lab.pay_iso` gives equal prices | holds | wording |
| 5.14 Needs | sections named in items 1–11 | 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 4.15, 5.12, all earlier than 5.14 | no cycle | Needs, Dependencies |
| Consumer lines | heads of ActivationOfProjectedProductsPartII (29bf8e5) and SimultaneousArithmeticRealizationPartIII (dd7e1ca) | the sets of cited ids listed above | lines agree with the heads | two lines |

## Checks

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProducts/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing (its docstring names the four headlines and the carriers they lack), so there is no `#check @name` comparison to make. No change touches a headline or a carrier named in that docstring.
- **Dependency check.** `depcheck: 134 roadmaps, 646 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- **Section check.** `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)` and `sections: 0 finding(s) against e5a3ddf0b84b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Citations.** `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | PressureLawsAndTaggedPackets §1.8 | yes, head 4300cfd | yes | the law mono, used in the route of (d) at the new letters |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head 9924448 | yes | (a): t ≤ reveals(s) gives Q = 0; (o): exact(d, f) ≤ exact(e, f) for d ≤ e |
| 5.12 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, head b8bf580 | yes | core(r) = (r, 0) |
| 5.12 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, head b8bf580 | yes | record(p, f), good configurations |
| 5.12 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, head b8bf580 | yes | flavours |
| 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, head 9924448 | yes | anchors, horizon-most clocks, matching of configurations, ready reels, labs and the lab's price |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes, head 9924448 | yes | unchanged citations; the route now says that rigs are runs (5.12(c)) |

## For the maintainer

- No section id, clause label or backticked name changed, so no citation elsewhere breaks. The stitch inequality of 2.3(d) now writes its starts as g, h; consumers cite it by id.
- 5.12 now needs PressureLawsAndTaggedPacketsPartII §1.1 as well as §§1.2 and 1.3. That roadmap was already a supplier (Layer 4), so no new edge between roadmaps.
- The review sections "For the human reviewers" (scope of 4.15, licence) list no finding, and nothing was changed for them.
- Ownership against open pull requests: no new object was added. The definition of a run sits in a route, as a hypothesis read from the library. It is not a target, and PressureLawsAndTaggedPacketsPartIV's Conventions already speak of "runs of ready reels".

## Beyond the filed text

The definition of a run, and the facts that ready reels, placed ready reels and rigs are runs, in the route of 5.12(c), with their library locators. PressureLawsAndTaggedPacketsPartII §1.1 on the Needs line of 5.12, 2.4 on that of 4.15, and 1.1, 2.4 and 3.6 on that of 5.14. The forward pointer in the Check of 3.7. The corrected consumer lines.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Notation (in "Statement or topic") | Conventions | reworded: "its §1.8", "its §1.3" written with the roadmaps' full names; the numbering table's first column is headed "Family's number" |
| §3 | 2.3 | reworded, same statement. Filed (d): "Q_c(v, a + b, T) ≤ Q_c(v, a, X) + Q_c(cold, b, Y)" with a, b the starts. Now: "Q(v, g + h, T) ≤ Q(v, g, X) + Q(cold, h, Y) for all starts g, h", with the route at the starts g/p and wh |
| §4 | 2.4 | same; the second Check cites PressureLawsAndTaggedPacketsPartIV §1.1(a) |
| §7 | 3.7 | same; the Check says that 4.9(b) is a later section |
| §12 | 5.12 | same statement. The route of (c) defines a run, which the filed route ("for a lab and y a run") leaves undefined; the Needs line adds PressureLawsAndTaggedPacketsPartII §1.1 |
| §13 | 5.13 | same statement; the route reads "the same on isomorphic runs, and rigs are runs" (filed: "the same on isomorphic reels") |
| §14 | 5.14 | same; the Needs line adds 1.1, 2.4 and 3.6 |
