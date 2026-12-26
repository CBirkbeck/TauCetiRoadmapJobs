# FIX-PKG-RestrictionSpacesOfStationsPartII~2

Repair of the package `packages/RestrictionSpacesOfStationsPartII/` after the review REV-PKG-RestrictionSpacesOfStationsPartII (round 2, at dcdce48). The review has three findings (F01–F03, all P2) and one small correction (C01). All four were checked against the README, the supplier designs on the board, the pinned Mathlib and the OAI26BSD extraction. Files changed: `README.md` and `sources.toml`. `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` did not change.

## REV-PKG-RestrictionSpacesOfStationsPartII/F01 (P2) — applied

The finding is right. In 4.21 K is any field. If K has no ring map into ℂ_p (K = 𝔽₃, p = 3; ℂ_3 has characteristic 0), every condition on v is empty, so the constant p (= 0) is a tensor unit. The Check said it is not. I proved this case in a scratch Lean file over `ZMod 3`, with the definitions of `Suggested.lean`: `IsTensorUnitAt 3 (fun _ ↦ ((3 : ℕ) : ZMod 3))`. The lift part holds because 0 lies in every subring. The unit part holds because a ring map `ZMod 3 →+* ℂ_[3]` would send 0 to 3 ≠ 0. That file elaborated with no error.

Changes:
- **"Constant functions" Check.** It now claims for every K only what holds for every K: 1 is a unit, and p is a lift. The two non-claims (p is not a unit, 1/p is not a lift) are now made only for a K with a ring map into ℂ_p, such as ℚ or any number field, with the values at K = ℚ, p = 3: |3|₃ = 1/3, |1/3|₃ = 3.
- **New Check "No embedding".** It is the negative control the review asks for, at K = 𝔽₃.
- **Layer 4 Examples line.** Updated to match.

The Check is widened beyond the review's "K = ℚ only" to every K with an embedding into ℂ_p. That is true, because v(p) = p and ‖p‖ = 1/p in ℂ_p.

## REV-PKG-RestrictionSpacesOfStationsPartII/F02 (P2) — applied

The finding is right: 3.8(1) allows unit = 0, and then the right side at x = −1 is 0, not negative. The second Check of 3.9 now reads as follows:
- 0 = unit·min(res x, 0) holds because widths are ≥ 0, so res x ≥ 0.
- If the width hypothesis were dropped, x = −1 and unit = 1 would give −1 on the right against rank 0. Here res(−1) = −1, because res fixes the integers (HyperfiniteLengthCategoriesPartII §2.6(b)).
- unit = 0 gives 0 = 0 at every x.

Pattern: no other Check of the README argues from the sign of unit·res x. In Layer 3's Dependencies, 3.9's "Checks alone" sentence now also names HyperfiniteLengthCategoriesPartII §2.6. That supplier's contract adds "res fixing the integers ((b))". This was checked against its design: §2.6(b) says res fixes 0, 1 and the images of the naturals, integers and rationals.

## REV-PKG-RestrictionSpacesOfStationsPartII/F03 (P2) — applied differently

The finding is right that the bare form `RestrictionSpacesOfStations 1.6` breaks the house sign rule, and that the section check does not read it. It cannot be applied as asked on the *Needs:* lines. RestrictionSpacesOfStations, HyperfiniteLengthCategories and its Parts II and III, and RestrictionSpacesOfStationsPartIV are board texts only: none is on main or in an open roadmap pull request (`roadmaps list`). A signed citation of them on a *Needs:* line is a blocking `UNRESOLVED` line, which the brief counts as a defect of the README. Probe on a scratch copy, with only the *Needs:* line of 1.1 signed (`RestrictionSpacesOfStations §§1.6 and 1.7; HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 1.4`): `sections: 5 finding(s)`, each `UNRESOLVED: … no roadmap has that name`. The review itself counts 125 for the fully signed README.

What changed, following the form the family's Part III used through its review, red-team rounds and port:
- **Dependencies paragraphs.** All five suppliers are now signed per section in the Dependencies paragraphs of Layers 1–5. Example: "1.1 needs RestrictionSpacesOfStations §§1.6 and 1.7; and HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 1.4".
- **Needs lines.** Each section's *Needs:* line keeps its own ids, PressureLawsAndTaggedPacketsPartIII and Mathlib. It ends with the item "the sections of the family's suppliers listed for this section in the Dependencies of this layer". For 1.1 and 1.5, which use only those suppliers, the line reads "only sections of the family's suppliers, …".
- **Conventions.** The bullet "The family's suppliers" no longer states the bare convention. It now says that the five are signed everywhere and where their per-section lists stand.
- **No bare citation is left** anywhere in the README.

Script check (`scratch/tools/sign.py`): for each of the 21 sections, three sets of family citations agree exactly — those read from the old *Needs:* lines, from the old Dependencies, and from the new Dependencies. Results:
- `depgraph.sign_problems` = [].
- `depgraph.supplier_edges` still names all six suppliers.
- depcheck: 695 edges both before and after.
- The section check now gives 0 findings, and the signed citations are checkable by a reader against the board designs.

The section-level record on the *Needs:* lines waits for these five roadmaps to become resolvable in the content tree, which is a matter of the merge order and outside this package. At that point each Dependencies list is copied onto its *Needs:* line, signed, and the pointer item goes.

## REV-PKG-RestrictionSpacesOfStationsPartII/C01 (small correction) — applied

The 4.18 comparison "§3.4.4 (pp. 58–59)" becomes "(pp. 58–60)", in the References entry and in the `sources.toml` locator. This was checked in the OAI26BSD extraction: printed page 60 begins at OAI26BSD line 2907 (running head "60 On the Birch and Swinnerton-Dyer Conjecture…"). The cleared multiplier is at lines 2909–2921 and the binomial expansion at lines 2929–2946. Because I read that running head, the `version_note` list of checked running heads now says 58–60.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.21 Check "Constant functions", the claims for every K | K = ℚ, 𝔽₃, ℚ(i); p = 2, 3 | constant 1: in every subring, ‖v(1)‖ = 1 (or no v at all), so a unit in all three; constant p = p·1 in every subring, so a lift in all three | holds for every field | claims split by hypothesis |
| 4.21 Check, the claims for K with a ring map into ℂ_p | K = ℚ, p = 3; K = ℚ(i), p = 2 (i ↦ a root of x² + 1 in ℂ_2) | ‖v(3)‖ = 1/3 ≠ 1, so 3 is not a unit; ‖v(1/3)‖ = 3 > 1, so 1/3 is not a lift by (a). At ℚ(i), p = 2: ‖v(2)‖ = 1/2, ‖v(1/2)‖ = 2 | holds; the identity σ makes Gal nonempty | restricted to K with an embedding |
| 4.21 Check "No embedding" | K = 𝔽₃, p = 3; a field of characteristic 0 with no map into ℂ_p (ℚ adjoined more than 2^ℵ₀ indeterminates) | 𝔽₃: no v (v(3) = 3 ≠ 0 = v(0) in ℂ_3); constant 3 = 0 is a lift and a unit; Lean-checked over `ZMod 3`. Big field: T_p holds every constant, so 1/p is a lift and p a unit | holds; (a) and (b) vacuous there | new Check |
| 4.21(a), (b) against the new Checks | 𝔽₃ at 3 | (a): no v, nothing to check; (b): product of units 0·0 = 0 is a unit | agree | none |
| 3.9 Check "No slot" | I empty; x = 0, x = μ_s, x = −1, x = −1/n; unit = 0, 1 | widths: res x ≥ 0, min = 0, 0 = unit·0 for every unit. x = −1, unit = 1: right side −1, left 0. x = −1, unit = 0: 0 = 0. x = −1/n (G-tiny): res = 0, right side 0 | holds as stated; the control is the case x = −1, unit = 1 | rewritten |
| HyperfiniteLengthCategoriesPartII contract, §2.6 | res(−1), res(3) | res(−x) = −res x and res fixes the integers (design §2.6(b)): res(−1) = −1, res(3) = 3 | holds | clause added |
| 4.18 comparison locator | OAI26BSD pp. 58–60 | multiplier by inverse powers on p. 60 (line 2913 ff.); binomial expansion p. 60 (line 2929 ff.) | range was short by one page | 58–60 |
| Dependencies of Layers 1–5 (F03) | all 21 sections | old *Needs:* sets = old Dependencies sets = new Dependencies sets (script, 21 × "ok"); 3.9 also gains HyperfiniteLengthCategoriesPartII §2.6 for its Check | agree | signed |
| *Needs:* lines with the pointer item | 1.1 and 1.5 (pointer only), the other 19 | no own id inside the pointer (no self-edge); sections check reports no NO-NEEDS or CYCLE | holds | pointer item |

## Checks

- `lake env lean packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, run from the content checkout: exit 0. The only diagnostics are `declaration uses sorry` at lines 68 and 74. No Tau Ceti module is imported, so nothing had to be built.
- `#check @name` for all five declarations, in a scratch copy: the elaborated types are those of `signatures.md`. Every binder is in the declaration's own signature (`[Fact p.Prime]`, `[Field K]`), as in README 4.21, which is stated for every field. Nothing changed. The same scratch file proved the F01 control over `ZMod 3`.
- Section check, on the final README:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Dependency check, on the final README (no UPWARD, CYCLE or moved line):

      depcheck: 140 roadmaps, 695 edges, 0 problem(s)

- Probe for F03, on a scratch copy with only 1.1's *Needs:* line signed: `sections: 5 finding(s)`, all `UNRESOLVED … no roadmap has that name`. The README before this round gave 0 findings and 695 edges as well.
- No gate failures were listed for this round.

## For the maintainer

- **When the family's suppliers get content pull requests.** That means RestrictionSpacesOfStations, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and RestrictionSpacesOfStationsPartIV. At that point each section's signed list moves from its layer's Dependencies paragraph onto its *Needs:* line, and the pointer item and the Conventions sentence about it go.
- **Unchanged names and ids.** No section id, heading, Lean name or citation target that another roadmap uses changed. Part III cites this roadmap's 1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16 and 5.19 by the same ids.
- **Tools.** The rewrite script and the Lean control are in this job's scratch (`tools/sign.py`, `leantest/F01Check.lean`).
- **Untrusted text.** Nothing in the review or in the texts read asks the agent to do anything outside the job.

## Filed text

The statements of the filed sections did not change. Every filed section's *Needs:* line changed in form only, as F03 describes.

| filed section | here | status |
| --- | --- | --- |
| §§1–8 | 1.1–1.6, 2.7, 3.8 | same; family citations moved from the *Needs:* line to the Dependencies, signed |
| §9 | 3.9 | same; Needs form as above; the second Check (not a filed statement) corrected for F02 |
| §§10–17 | 3.10–3.16, 4.17 | same; Needs form as above |
| §18 | 4.18 | same; Needs form as above; comparison locator pp. 58–60 (C01) |
| §§19–20 | 5.19, 5.20 | same; Needs form as above |

## Beyond the filed text

- The new Check "No embedding" of 4.21, at K = 𝔽₃.
- The clause "res fixing the integers ((b))" in the HyperfiniteLengthCategoriesPartII contract.
- 4.21 itself was already beyond the filed text before this round.
