# Review of TemperleyLieb (pull request #8021 at 00fec7a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `d6212b7`. I recomputed every statement the diff adds or changes in Layer 8 (§8.3's double braiding and its symmetry criterion, the hypotheses added to five Checks and one Example, §8.5's non-symmetry for `R` nontrivial), checked the three EGNO locators of the rewrapped paragraph, the fingerprint record, the description against the head, and ran the dependency check, the section check and the elaboration. The previous review's finding and its format note are both repaired. Accepted: no finding, no small correction, no format note, and nothing is left for a human to decide.

## Previous review

- R01 — repaired. §8.5 now reads "when `R` is nontrivial, neither braiding is symmetric (each squares to `−1` on `of 1 ⊗ of 1`, respectively on `V ⊗ V`)"; the last Check of §8.3 now reads "which is not `1` unless `V ⊗ V` is a zero object (`2` is invertible)".
- N01 — repaired: "These constructions are the graded forms of EGNO's `Vec_G^ω`".

## Deferred findings

- D01 — resolved: §8.5 states `R` nontrivial, and the pull request's record now carries §8.3's fingerprint at this head and an entry for §8.5.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §8.3: double braiding of `β^i` is `1 − 2 • (p_X ⊗ p_Y)` | general `X, Y`; `V` odd; `X` even | `(1 + (i−1)P)² = 1 + (i²−1)P = 1 − 2P`; `V` odd: `i²β² = −1`; `X` even: `1` | sound | none |
| §8.3: symmetric exactly when every `p_X ⊗ p_Y = 0` | both directions; `z = 1`; `R = 0` | `1 − 2P = 1` ⇒ `P = ½·2P = 0`; `z = 1`: `P = 0`; `R = 0`: `P = 0` | sound | none |
| §8.3 Check 1 (for `R` nontrivial): `(cup, −cap)` fails both snakes untwisted | `End(of 1) = R`, `2` invertible | snake is `−1` in `R`; `−1 = 1` iff `2 = 0` iff `R = 0` | true with the hypothesis; false at `R = 0` without | none |
| §8.3 Check 3: `(β^i)² = −1` on `V ⊗ V`, not `1` unless `V ⊗ V` is zero | `V ⊗ V ≠ 0`; `V ⊗ V = 0` | `−1 = 1` iff `2 • 𝟙 = 0` iff `𝟙 = 0` (`2` a unit) | sound | none |
| §8.4 Check: snake of `η'` is `−1`, not `1` when `2 ≠ 0` | `R = ℤ`, `𝔽₂`, `ℤ/4` | `ω(η') = 1 + 1 = 2`; on `V = R²`: `−1 ≠ 1` iff `2 ≠ 0`; `𝔽₂`: equal; `ℤ/4`: differ | sound | none |
| §8.5: for `R` nontrivial neither braiding is symmetric | `of 1 ⊗ of 1`; `V ⊗ V`; `R = 0` | `σ = i(1 − e)`, `σ² = −(1 − 2e + 2e) = −1`; `End(of 2)` free on `1, e`, so `−1 ≠ 1`; `V ⊗ V = R⁴ ≠ 0`, double braiding `1 − 2 = −1` | sound | none |
| §8.6 Check: `Sym^k V ⊗ D_a ≇ Sym^k V ⊗ D_b` for `R` nontrivial, `a ≠ b` | central `G_m ⊂ GL₂` | weights `k + 2a` and `k + 2b` on a free module of rank `k + 1 ≥ 1`; `t^(k+2a) ≠ t^(k+2b)` in `R[t, t⁻¹]` | sound; both restrict to `Sym^k V` | none |
| §8.6 Check: the even envelope has no nonzero summand of `of 1` | summand `X`; `X = 0` | `Hom(even, of 1) = 0` by parity, so the inclusion of `X` is `0` and `X = 0`; the zero object is a summand, hence "nonzero" | sound | none |
| Layer 8 Example: `Γ(e₁)` has rank one, trace `−2` for `R` nontrivial | `R` nontrivial; `R = 0` | image `R·η`, free of rank one; trace `ω(η) = −2`; at `R = 0` rank `0` | sound | none |
| EGNO Example 2.3.8; Exercise 8.4.3 with (8.11); §8.27.5 | cached text | egno-tensor-categories lines 1795, 10115–10125, 13397: `Vec_G^ω`; pairs `(ω, c)` satisfying (8.11); the twist of `Rep(G)` | found at the locators | none |

Downstream use: §8.5's braided `Γ⁺` at `A = i`, consumed by QuantumGroupsAtRootsOfUnity §10.6 (over a field), 5 clauses: `R` with `2` invertible and `i` → §8.5; `Rep(SL₂)^z` → §8.3 with §8.2; `β^i` a braiding → §8.3; `Γ⁺` braided → §8.5 through §§3.5, 8.4; non-symmetry → §8.5 with `R` nontrivial (a field is).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.3 | TemperleyLiebOperatorAlgebras §2.1 (prose) | yes, on main | yes: the sign isomorphism `e_i ↦ −e_i` | untouched sentence; no other roadmap on a changed section's *Needs:* line |

Overlap check: read TemperleyLiebOperatorAlgebras, QuantumGroupsAtRootsOfUnity, SpidersAndWebs; nothing shared (§8.3 owns the twist `C^z` with `β^s`, `β^i`; QuantumGroupsAtRootsOfUnity §§10.2, 10.6 cite it).

- Filed text: none found.
- Merge-base comparison: no layer, heading or Lean declaration removed, retitled or added; the diff touches §§8.3–8.6 and the Layer 8 Examples only. No file changes outside the folder besides the pull request's own fingerprint record.
- Source locators checked against the text: 3 (EGNO). The seeded sample falls in the change at §§8.5 and 8.6, whose changed passages carry no source locator.
- Cross-roadmap citations resolved: TemperleyLiebOperatorAlgebras §2.1 on main; QuantumGroupsAtRootsOfUnity §10.6 on main reads §§8.3, 8.5 over a field.
- Fingerprint record: 5 entries read as written. `strengthened` for §§8.3, 8.5, 8.6 (new required statements). `editorial` for §8.4 and Layer 8: each only restricts a Check or an Example to the rings where it was already true, so nothing more is required.
- Description against the head: its count (five Checks, one Example) and each named hypothesis match the diff.
- Automatic checks: all passed. `depcheck: 154 roadmaps, 794 edges, 0 problem(s)`; `sections: 0 finding(s) against d6212b789d01`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no declaration changed.

Source independence: changed passages only; 3 passages (§8.3's double-braiding sentence, §8.5's non-symmetry clause, §8.6's Check) compared with 1 source (egno-tensor-categories), none shared; largest share chen-tl-categories; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 6–7 state Goodman–Wenzl's tensor-ideal theorem (2003). Layer 8 gives the `n = 2` case of the `SL_n` spider comparison of Cautis–Kamnitzer–Morrison (2014) and the sign-twisted `Rep(SL₂)` of EGNO §8.27.5 (2015), used by QuantumGroupsAtRootsOfUnity §10.6. Rests on the README's references and EGNO as read.

Scope: mainstream mathematics — Temperley–Lieb categories (quantum algebra). Headline sources: Goodman–Wenzl, Comm. Math. Phys. 234 (2003); Ridout–Saint-Aubin, Adv. Theor. Math. Phys. 18 (2014); Cautis–Kamnitzer–Morrison, Math. Ann. 360 (2014), all via Crossref; EGNO, AMS Math. Surveys Monogr. 205 (2015), from the publisher's notice in the copy. The change is a correction and adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
