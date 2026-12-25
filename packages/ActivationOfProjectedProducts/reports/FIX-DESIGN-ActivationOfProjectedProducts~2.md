# Repair report: ActivationOfProjectedProducts, design round 2 (FIX-DESIGN-ActivationOfProjectedProducts~2)

Files changed: `packages/ActivationOfProjectedProducts/design/README.md`, `packages/ActivationOfProjectedProducts/design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P2) — applied

Old → new: `PressureLawsAndTaggedPacketsPartIV 2.2` → `PressureLawsAndTaggedPacketsPartIV §2.2`, and the lists → `§§1.1 and 2.2` or `§§1.1, 2.2 and 2.3`. This covers the *Needs:* lines of 1.1, 1.2, 2.3, 2.4, 3.6, 3.8, 4.10, 5.12 and 5.13 and all five Dependencies paragraphs. The same pattern is fixed in the Conventions, the routes, 5.14, Scope and the contract bullets.

Evidence: `roadmaps list` shows PressureLawsAndTaggedPacketsPartIV as the new roadmap of open pull request #8422 (head 80c867c). The design left the signs out only because the roadmap was then a board package. At that head the README has `### 1.1 Consequences of the flow laws`, `### 2.2 Kits, estates and the theorem` and `### 2.3 The four classes for the setup of a kit with an estate`. I re-read the clauses this roadmap uses:

- 1.1(o): the order calculus, including `exact(d, f) ≤ exact(e, f)` for d ≤ e.
- 1.1(a): mono, and Q = 0 below reveals.
- 1.1(c): shift invariance.
- 1.1(d): the second clause (Lipschitz, 3.8(f)) and the third (2.4(e)).
- 2.2: clocks, the horizon with tick(h) = h, reels, rolls, ready reels, labs with the law convex, kits and their setup. Its API bullet "the desk of a ready reel" gives entropy e(x) and ent of f = H(f).
- 2.3(a): the flow laws for the setup of every kit.

The section check now reads Part IV at that head (output below).

## F02 (P2) — applied

Old → new (4.10(d)): "; if exact(d, f) ≤ A and d > 0, then f is live" → ". If τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live". The route now says that readiness makes A based on roots(τ) (1.2(ii)). §1.2 is added to the needs of 4.10. A Check "Publication needs readiness" and the matching plan entries are added.

Evidence: OAI26lib `LX/Step.lean`, `Ready.publish` (worker extraction lines 155–163) takes `r : τ.Ready A B` and uses `r.based`. `may_after` (lines 145–148) and the secant bound (lines 140–143) take no readiness. The reviewer's instance is recomputed in the table below.

Pattern search: no other clause of the README has this shape. 4.10(e) and 4.15(d) state readiness. 5.14 item 4 and Downstream consumers only refer to 4.10(d).

## Small corrections and format notes

All four were applied, and none is disputed:

- **C01.** Downstream consumers now reads "whose counterparts in OAI26TSF are Proposition 8.43 (p. 203) and Assumption 8.62 (p. 222)". In OAI26TSF, Proposition 8.43 (line 10117, p. 203) is unconditional. Assumption 8.62 (line 11094, p. 222) is checked from Proposition 8.43 at the prime two (line 13170–13171).
- **N01.** The Conventions now say that e(x), the ent of the identity of a desk (PressureLawsAndTaggedPackets §1.7), is what this roadmap calls the desk's *slope*. They also say that e(x) = H(id) of a station is what PressureLawsAndTaggedPacketsPartIV §2.2 calls the entropy of the station's desk. The route bullet of 1.2 and the contract lines for PressureLawsAndTaggedPackets §1.7 and PressureLawsAndTaggedPacketsPartIV §2.2 no longer give the word "slope" to the suppliers.
- **N02.** The locator sentence of 4.15 now reads "states the simultaneous form: steps may be taken at once on independent parts, and values then add". Against OAI26TSF line 9758, no run of more than one word is shared.
- **N03.** The 14 target names in plan.json are now under `TauCetiRoadmap.ActivationOfProjectedProducts.` (for example `TauCetiRoadmap.ActivationOfProjectedProducts.Env.Name.arg_inj`). The API names stay relative to that namespace.

The question for the author (another legal copy of OAI26lib `LX/Enlarge.lean`): the only copy known is the authors' repository at commit 25d68c0. The sources service refuses that file ("unrecognised file"), and the worker's cache has no extraction of it. No other host was tried, as the rules on sources require. 4.9(a) keeps its written route; nothing in the README changed for it.

## Checks

Dependency check:

    candidate: ActivationOfProjectedProducts is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 498 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Part IV is now read; before this round it was not.

Other checks run:

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Lean names outside TauCetiRoadmap are not checked on this host.
- `validate_plan` (the design lane's validator) on plan.json: `[]`.
- No gate failures were listed for this round.
- No Lean file exists at the design stage, so nothing was elaborated.

## The adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.10(d) publication, old form | τ = start(∅), a illegal with #Pad_k ≥ 2, A = exact(1, pad_a), B = 0, f = pad_a, d = 1 | exact(1, f) ≤ A, d = 1 > 0; roots(step) = ∅; pad_a uses no sound chart (a chart it uses contains a, which is illegal), so it is supported on no set of roots; exact(0, pad_a) is not based on ∅, so not known from 0 | false | readiness added |
| 4.10(d) publication, new form, same instance | as above | A + B = exact(1, pad_a) not based on ∅, so no foot: hypothesis fails | holds vacuously, as it should | none |
| 4.10(d) publication, new form, positive instance | τ = start(s), A = roots(s, 1), B = 0 (ready by 4.9(b)), f = sym_r, r ∈ s, d = 1 | sym_r supported on s = roots(step); exact(e, sym_r) ≤ t∗roots(s, 1) = roots(s, t) for t ≥ max(0, e) | sym_r live at 0 after the step | none |
| 4.10(d) publication, d = 0 boundary | τ = start({r}), e(r) > 0, A = exact(0, sym_r) (a foot, 4.9(b)), B = 0 | t∗A = exact(0, sym_r) for every t, so exact(1, sym_r) ≤ t∗A never holds. On start({r}), exact(1, sym_r) cannot be appended to exact(0, sym_r) at fee 0 (4.9, Checks); adding exact(0, sym_r) to both sides of a discount shows it cannot be appended to 0 either | d > 0 is needed | none |
| 4.10(d) appending, unchanged, any τ | same illegal instance | exact(e, pad_a) ≤ exact(s, pad_a) = s∗A for s ≥ max(0, e) (PressureLawsAndTaggedPacketsPartIV §1.1(o)); the step's prolog at cons(s, κ) contains s∗A; `may_after` asks no readiness | true without readiness | none |
| 4.10(d) secant bound, unchanged | any τ, T valid for the step | bill_step at cons(s, κ) = bill_τ(s∗A + T, κ) − s·charge + bonus; 3.7(b) for the step gives q_step ≤ b − s·charge + bonus for every b > x | true without readiness (`LX/Step.lean` lines 140–143 take none) | none |
| Check "Publication needs readiness" | the instance of row 1 | depth 1 > 0; roots(step) = ∅; not live; A not a foot; appending holds for all e | true; it separates the two clauses | added |
| Conventions: slope | PressureLawsAndTaggedPackets §1.7 at #7656; PressureLawsAndTaggedPacketsPartIV §2.2 at #8422 | §1.7: e(x) is the ent of the identity of one desk x. Part IV §2.2: e(x) = H(id), and the desk of a ready reel x has entropy e(x) | the wording matches both suppliers; no mathematics changed | N01 |
| Downstream consumers: OAI26TSF counterparts | OAI26TSF lines 10117, 11094, 13170–13171 | Proposition 8.43 is on p. 203 (the p. 204 marker is at line 10132) and has no hypothesis on Assumption 8.62. Assumption 8.62 is on p. 222 (the p. 223 marker is at line 11104) and is checked via Proposition 8.43 at p = 2 | new wording true | C01 |
| PressureLawsAndTaggedPacketsPartIV citations, signed | the section check at #8422 | 0 findings; §1.1, §2.2 and §2.3 resolve to the headings named under F01 | resolved | F01 |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Owned elsewhere (in "Statement or topic") | Conventions, Scope and ownership, Exact supplier contracts | same; the filed citations "PL-IV §§1–3(a)" follow to PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3(a), now written with signs. The word "slope" is said to be this roadmap's (N01) |
| §1 | 1.1 | same; the *Needs:* citation of filed "PL-IV §2" is now `PressureLawsAndTaggedPacketsPartIV §2.2` |
| §2 | 1.2 | same; PressureLawsAndTaggedPacketsPartIV §2.2 signed on *Needs:* and in the route; the route's reading of the identity of slopes is reworded (N01) |
| §3 | 2.3 | same; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 signed |
| §4 | 2.4 | same; PressureLawsAndTaggedPacketsPartIV §1.1 signed |
| §6 | 3.6 | same; PressureLawsAndTaggedPacketsPartIV §2.2 signed |
| §8 | 3.8 | same; PressureLawsAndTaggedPacketsPartIV §1.1 signed |
| §10 | 4.10 | corrected: F02. Filed (d): "if exact(d, f) ≤ A and d > 0, f is live at 0 after the step (it becomes public)". Now: "If τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live at 0 after the step (it becomes public)". §1.2 added to *Needs:*; PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 signed |
| §12 | 5.12 | same; PressureLawsAndTaggedPacketsPartIV §2.2 signed |
| §13 | 5.13 | same; PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 signed |
| §14 | 5.14 | same; PressureLawsAndTaggedPacketsPartIV §2.2 signed in item 11 |

No other filed section was touched.

## Beyond the filed text

- The Check "Publication needs readiness" in 4.10, and the matching plan test `publish_needs_ready`.
- The Conventions clause naming e(x) the *slope*.
- The changed wording of the 4.15 locator sentence and of the OAI26TSF counterparts in Downstream consumers. Both are the design's own text, absent from the filed text.

## For the maintainer

- PressureLawsAndTaggedPacketsPartIV is cited with signs at the head of #8422. This roadmap's section check now depends on that head keeping `### 1.1`, `### 2.2` and `### 2.3` with the clauses listed under F01.
- No id of this roadmap changed. Consumers that cite 4.10(d) for publication (SimultaneousFeasibilityOfPrices Parts III and IV, SimultaneousArithmeticRealization) now need readiness of the step's pair. This is what the library's `Ready.publish` asks.
- The plan's target names now carry the `TauCetiRoadmap.` prefix (N03). The reviewers' remark that these names coincide with the declaration names of openai/math is left to the humans, as the review asks.
- Ownership against open work was not re-checked this round: no construction was added.
