# FIX-RT-RestrictionSpacesOfStationsPartIV~1

Repair of red-team round 1 (passes a and b) on `packages/RestrictionSpacesOfStationsPartIV`. Both passes raise one finding, the same one; it is settled once below. The small corrections and format notes of both passes were applied (none disputed); they are listed after the finding.

## RT-RestrictionSpacesOfStationsPartIV~1a/F01, RT-RestrictionSpacesOfStationsPartIV~1b/F01 (P2) — applied

Route of 2.8(e), the parenthesis proving (x) ∩ (y) = (xy) in A: "a multiple xt of x lying in (y) has ι_s(x) | ι_s(t)·ι_s(y), so ι_s(x) | ι_s(t) by coprimality and x | t" → "a multiple yt of y lying in (x) has ι_s(x) | ι_s(y)·ι_s(t), so ι_s(x) | ι_s(t) by coprimality, that is ι_s(t) ∈ I_s(x); hence x | t and yt ∈ (xy)".

Verified: with A = ℤ, s = 1, x = 2, y = 3, t = 3 the old step reads 2 | 9 (false) and its conclusion 2 | 3 (false), while (2) ∩ (3) = (6) holds. The new step: 3t ∈ (2) gives 2 | 3t, 2 | t by coprimality of 2 and 3, and 3t ∈ (6). "ι_s(t) ∈ I_s(x) exactly when x | t" is the step stated just before in the same route: ι_s(t) = ι_s(x)·a/s^n gives s^n·t = x·a (s a nonzerodivisor), so x | s^n·t and x | t, (x, s^n) being bi-regular by 1.2(a) (symmetry and powers) from (s, x). The statement of 2.8(e), the Summary and `relIndex_canonicalLattice_mul` are unchanged (both passes confirm them true).

Pattern: the only other place with this argument is the Known paragraph of 2.8, which was right (ι(x) | ι(y)·ι(t)) but left the element implicit; it now names it ("since for a multiple yt of y lying in (x), ι(x) | ι(y)·ι(t) gives …"). The route of 2.8(a) uses the reduction f·a ≡ ι(t) mod xy, with f ≡ 0 mod y, so y | t by 1.5(c): checked, correct, unchanged. No other route of the README uses (x) ∩ (y) = (xy).

## Small corrections and format notes applied

- **~1a/C01, ~1b/C01** (same): Scope and ownership, Boundaries, first item: "that roadmap precedes this one and cites nothing of it" → "that roadmap cites nothing of this one". `merge-order/ORDER.txt` lists PressureLawsAndTaggedPacketsPartIII, this roadmap, then PressureLawsAndTaggedPacketsPartIV; the head of PressureLawsAndTaggedPacketsPartIV names no section of this roadmap (its one mention is in its Downstream consumers, below).
- **~1a/N01**: Conventions, "Words with other meanings": "its §4.16", "its §3.7" → `ActivationOfProjectedProductsPartIV §4.16`, `PressureLawsAndTaggedPacketsPartV §3.7`. Both exist at their open heads (`### 4.16 Cabins, shields and the radar statement`; `### 3.7 Barriers, cabins and consoles`). The paired dependency check gives the same edge count before and after (no new edge).
- **~1a/N02**: `sources.toml`: `cited_for` of OAI26TSF and OAI26BSD → `["Provenance"]`; the README cites the two manuscripts (M1, M2) only in the Provenance (besides their naming in the Conventions and References).
- **~1b/N01**: `*Needs:*` of 2.6 → §§1.1, 1.2, 1.4 and 1.5 (2.6(c) uses the step of a unit of F, defined in 1.4); of 2.7 → §§1.3, 1.4 and 1.5 (forks are defined in F of 1.4); the Layer 2 `### Dependencies` paragraph follows. 1.4 precedes both; no cycle (section check below).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.8(e) route, (x) ∩ (y) = (xy) (new) | A = ℤ, s = 1, x = 2, y = 3 | 3t ∈ (2) ⇒ 2 ∣ 3t ⇒ 2 ∣ t ⇒ 3t ∈ (6); old form: 2 ∣ 9 false | new step true, old false | replaced |
| same | A = ℤ[t], s = t, x = 2, y = 2 + t (the Check of 2.8) | (2 + t)r ∈ (2) ⇒ ι(2) ∣ ι(r) (y − x = t a unit of ℤ[t, 1/t]) ⇒ t^n·r = 2a ⇒ 2 ∣ r ((2, t^n) bi-regular: mod 2, t^n is a nonzerodivisor of 𝔽₂[t]) ⇒ (2 + t)r ∈ (2(2 + t)) | true | — |
| same | A = ℤ, s = 2, x = 3, y = 5 | 5t ∈ (3) ⇒ 3 ∣ t ⇒ 5t ∈ (15) | true | — |
| same | y = 1 | t ∈ (x) ⇒ x ∣ t, yt = t ∈ (x) = (xy) | true | — |
| same | zero ring (s = 0 = 1) | every ideal is the whole ring; 1 = 1 | true | — |
| same, hypothesis used | A = ℤ, s = 1, x = y = 2 (not coprime) | 2t ∈ (2) for t = 1, but 2 ∉ (4): (2) ∩ (2) = (2) ≠ (4) | coprimality needed, as the step uses it | — |
| 2.8 Known paragraph (element named) | T-level reading of the same step | identical to the rows above with s = πU and x ∣ t by 1.5(c) | true | wording only |
| 2.6, 2.7 Needs (1.4 added) | section check | 0 findings; 1.4 < 2.6, 2.7 | no cycle | added |
| Boundaries sentence (C01) | head of PressureLawsAndTaggedPacketsPartIV | 1 mention of RestrictionSpacesOfStations, in its Downstream consumers, citing its own 3.7; no section of this roadmap cited | true | replaced |

## Checks

- `Suggested.lean` is unchanged (no finding touches a declaration). Elaborated with `lake env lean` from the content checkout: exit 0, one warning, `Suggested.lean:71:8: declaration uses 'sorry'` (the theorem `relIndex_canonicalLattice_mul`). The three elaborated signatures are those of the supplied `signatures.md`; no binder changed, so no new `#check @` comparison was needed.
- Dependency check:

      depcheck: 139 roadmaps, 683 edges, 0 problem(s)

  A paired run on the README before this repair gives the same line (683 edges), so the edits add no edge; the count differs from the reviews' 138/678 because the content checkout's main has moved.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `sources.toml` parses (three sources; cited_for as above).

## For the maintainer

- No name that another roadmap cites changed; no section id, Lean name or plan entry changed; `additions.json` and `design/plan.json` are untouched.
- The Downstream consumers of PressureLawsAndTaggedPacketsPartIV (at its open head) say that RestrictionSpacesOfStations "its Parts IV and V" are planned on its 3.7. This roadmap cites no section of PressureLawsAndTaggedPacketsPartIV (it precedes it in the merge order) and uses only the shared normalisation of lengths; that consumer line overstates the use by Part IV. It is outside this package and was not changed.
- Both passes leave questions for the human reviewers (scope under maintainers' decision 1, licence of the openai/math texts, a single owner for 0.23 once RestrictionSpacesOfStationsPartII has a README); nothing was changed for them.

## Beyond the filed text

Nothing added: the repair corrects one sentence of the route of 2.8(e) (itself beyond the filed text, as the package report records), names the element in the Known paragraph of 2.8, completes two `*Needs:*` lines, corrects one Boundaries sentence and the manifest's `cited_for`.

## Filed text

| filed section | where in the roadmap | carried |
| --- | --- | --- |
| §6 (canonical lattices and cuts) | 2.6 | same; `*Needs:*` line completed with §1.4 (the filed statement is unchanged) |
| §7 (forks) | 2.7 | same; `*Needs:*` line completed with §1.4 (the filed statement is unchanged) |
| §8 (relaxed lattices) | 2.8 | same for (a)–(d) and the Known paragraph's claim (wording names the element); the route of the added clause (e) corrected: ~1a/F01, ~1b/F01 |
| Owned elsewhere: PL-IV §7 | Scope and ownership, Boundaries | reworded (the false order clause dropped; the filed ownership stands) |
