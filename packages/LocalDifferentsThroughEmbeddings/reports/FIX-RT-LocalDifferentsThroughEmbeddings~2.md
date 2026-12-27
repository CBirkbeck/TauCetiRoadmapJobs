# FIX-RT-LocalDifferentsThroughEmbeddings~2

Repair of red-team round 2. Both passes accepted the roadmap with no finding. Pass a (RT-LocalDifferentsThroughEmbeddings~2a) has two small corrections, and pass b (RT-LocalDifferentsThroughEmbeddings~2b) has three format notes. None overlap, and all five are applied. The reviews' sections for the human reviewers list no finding, so nothing was changed for them.

## RT-LocalDifferentsThroughEmbeddings~2a/C01 (small correction) — applied

3.7(f) now ends "…; for x ≠ 0, D(bill x) is the coefficientwise minimum of (x) and 0; and D(bill 0) = 0", the filed Remark's last sentence. Route (f) adds: D, coefficientwise and order-reversing, sends bill x = prin x ⊔ 0 to the minimum of D(prin x) and D(0) = 0; bill 0 = 0 by (d).

## RT-LocalDifferentsThroughEmbeddings~2a/C02 (small correction) — applied

In 3.5(e), the values of f at the embeddings inducing v and 𝔭 are now f(v) and f(𝔭), in the definition and the display (old: f_v, f_𝔭), so f_𝔭 means only the residue degree. The Check "The weights of (e)" follows. 3.7(f) and 3.8(g) already use f_𝔭 only as residue degree; unchanged.

## RT-LocalDifferentsThroughEmbeddings~2b/N01 (format note) — applied

In the last paragraph of `## Scope and ownership`, "Already in the library, and cited where the filed text has them:" now reads "Already in the library, and cited rather than restated:". A grep for "filed" finds no other sentence in the README, the Lean docstrings or the unit.

## RT-LocalDifferentsThroughEmbeddings~2b/N02 (format note) — applied

In `sources.toml`, the MilneANT `locator` read "Proposition 8.7 and Theorem 8.8 (p. 138)" and now reads "Theorem 8.8 (p. 138)". I took the note's first option: the README never cites Proposition 8.7, and its References entry stops at Theorem 8.8. The `version_note` and `cited_for` name nothing from the proposition.

## RT-LocalDifferentsThroughEmbeddings~2b/N03 (format note) — applied

In the second Check of 2.3, "since w(2 + i) is conjugate to v(2 − i)" now reads "since w(2 + i) = v(2 − i)". With w = v∘c, where c is complex conjugation on ℚ(i), the two values are equal. Neither the README nor the unit has another "conjugate to".

## Evidence for the items above

The adversarial pass on the changed text (values computed by hand):

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.7(f), D(bill 0) = 0 (C01) | x = 0 over any K | prin 0 = 0 (3.7(b)), so bill 0 = 0 ⊔ 0 = 0. D(0) = (Π 𝔭^0, λ = 0) = (O_K, 0), the zero Arakelov divisor | holds | clause added |
| 3.7(f), D(bill x) = min((x), 0) (C01, route sentence) | ℚ, x = 2; ℚ, x = 1/2 | x = 2: bill 2 is log 2 at ∞ and 0 at 2, so D(bill 2) = (ℤ, −log 2). (2) = (2ℤ, −log 2), so min((2), 0) = (2^0ℤ, min(−log 2, 0)) = (ℤ, −log 2), equal. x = 1/2: bill(1/2) is 0 at ∞ and log 2 at 2 (k = −1), so D = (2^(−1)ℤ, 0). (1/2) = (2^(−1)ℤ, log 2), so the minimum is (2^(−1)ℤ, 0), equal | holds | route sentence |
| 3.5(e) with f(v), f(𝔭) (C02) | ℚ(i), f = log\|2\|_v; ℚ(√2), f = log\|1 + √2\|_v | ℚ(i): 2·log 2 + 2·(−log 2) = 0, and the four embeddings give log 2 + log 2 − log 2 − log 2 = 0. ℚ(√2): two real places of mult 1, log(1 + √2) ≈ 0.881374 and log\|1 − √2\| ≈ −0.881374, a unit so 0 at every 𝔭; both sides 0 | holds; content unchanged | notation |
| 2.3, second Check (N03) | ℚ(i) into ℂ_5, w = v∘c | w(2 + i) = v(2 − i). v(2 + i)·v(2 − i) = v(5), ‖5‖ = 1/5 and \|v(2 + i)\| = 1/5, so \|w(2 + i)\| = 1 | holds | wording |
| Milne Proposition 8.7 (N02) | MilneANT line 6001, printed p. 138 | it states Π_(w\|v) ‖α‖_w = ‖Nm_(L/K) α‖_v. A grep for "8.7" finds it only in `sources.toml`, not in the README, the unit or the plan | not cited | dropped from the manifest |
| Scope sentence (N01) | grep "filed" over README, `Suggested.lean`, unit | one hit, line 552 | — | reworded |

## Checks

- **Elaboration.** I ran `lake env lean` on `Suggested.lean` from the content checkout. There were no errors and eight `declaration uses 'sorry'` warnings, at lines 98, 106, 183, 189, 240, 244, 250 and 257. This repair does not change `Suggested.lean`.
- **Signatures.** I copied the file into scratch, added `#check @name` for all 26 declarations, and elaborated it once with no errors. Each elaborated type is identical to the one in `signatures.md`, and each still matches its README statement. 3.5(e) and 3.7(f) have no Lean counterpart, so nothing changed.
- **Dependency check:**

  ```
  depcheck: 174 roadmaps, 1018 edges, 0 problem(s)
  ```

- **Section check:**

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
  sections: 0 finding(s) against 1952395280ba (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Citations.** `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The worker's list had three names: `World.IsFieldFinite`, `IsAdelicSum.map_comp_act` and `IsAdelicSum.map_log_abs_eq_zero`. All three are declarations of this roadmap's `Suggested.lean`, and the `#check` run above confirms them.

## For the maintainer

- No Lean name, section id, layer or supplier citation changed. `additions.json`, the unit and `design/plan.json` are unchanged, and the unit keeps id 0.5 under GlobalFields Layer 0.
- The roadmaps that cite this one are unaffected.
- The three *Needs:* lines that cite GlobalFields §0.5 by its title stay as round 1 left them. They can take the id once the unit is on main.

## Beyond the filed text

Nothing added. No target, layer, supplier, source or Check was added. The one new route sentence in 3.7(f) argues the filed sentence "The image of bill 0 is 0".

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Outcome |
| --- | --- | --- |
| §3 | 2.3 | same; one Check reworded (w(2 + i) = v(2 − i)) |
| §5 | 3.5 | same; in the comparison (e), the values of f are written f(v), f(𝔭) |
| §7 | 3.7 | reworded; the last sentence of the filed Remark ("The image of bill 0 is 0") is now carried in (f) as D(bill 0) = 0, with its route |
