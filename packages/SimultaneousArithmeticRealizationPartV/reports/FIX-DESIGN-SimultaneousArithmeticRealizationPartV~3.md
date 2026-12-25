# Repair report: FIX-DESIGN-SimultaneousArithmeticRealizationPartV~3

Review settled: REV-DESIGN-SimultaneousArithmeticRealizationPartV~2 (one review: finding F01, which the review's text also calls R01; small correction C01; note N01). Only packages/SimultaneousArithmeticRealizationPartV/design/README.md changed (four lines). plan.json and sources.toml are unchanged: the plan states none of the changed Checks or route wording, and no new source is cited. No section id, layer id, target, statement or proposed Lean name changed.

## F01 (P2) — applied

1.3 Check "Consistency of (g) and (i)": first sentence kept; pointwise counterexample → seats recovered from the pair and the gas, T x_h live where x_h and the motor are (so y_h is), and no pointwise value of T x_h given by the cited sections. 1.1 Check likewise: "a function of … alone" → "supported on the roots of …".

## C01 (small correction) — not actionable in this package: the parent SimultaneousArithmeticRealization still has no roadmap pull request, so a signed citation of it cannot be resolved

The review addresses the signing to the package stage, once the parent has a roadmap pull request. Nothing changed. A probe shows that signing a single *Needs:* citation of the parent gives 23 UNRESOLVED lines. Every cited parent id is a heading at all three board submissions (evidence below).

## N01 (format note) — applied

Conventions, "The sign of a hinge": "(left z, right x, …) has z = note_x − T_f note_z" → "(left z, right w, …) has z_h = note_w − T_f note_z", 4.18's letter. 4.18's route: "whose z is" → "whose z_h is", so the hinge's difference no longer shares the seat z's letter.

## Evidence for the first finding and the correction

The first finding is right. Its claim was checked at the supplier heads:
- In SimultaneousArithmeticRealizationPartII §4.11(b) (#8905, 31ebd7a), each ear off row 0 is a beam.
- In ActivationOfProjectedProductsPartII §4.16(d) (#8982, 63c359e), beam_J(x, y) = proj_J(x·ȳ).
- By ActivationOfProjectedProductsPartII §3.12(c), at a face where the projection splits, the trim passes to the first coordinate of the split pad.
- By ActivationOfProjectedProducts §1.1(d) (#9034, ecc04ee), that pad is the pad of the first name's declaration, a coordinate of Ω.

So T x_h at a symbol point is not a function of the motor's bits there, and the old Check's two pointwise claims fail. The only vanishing the suppliers state is beam_J(0, y) ≡ 0.

Other places with the same pattern: a grep of the README for "symbol point", "bits", "function of", "determines" and "is 0 at" found only the 1.1 counterfactual, now repaired.
- 2.12(a) speaks of blocks of the signal, which §4.11(b) defines.
- 4.17(c)–(d) speak of the symbols of packet seats, not of the translate.

The round-2 report's adversarial row "T at A: beam(x, 0) = proj(x·0) = 0" made the same pointwise mistake. That report is a record and is not edited; the table below replaces the row.

The correction (the parent's citations):
- `roadmaps list` (indexes of 2026-12-25T20:18:02Z and 20:29:17Z) has no pull request adding SimultaneousArithmeticRealization, and content main has no such folder. The parent is a board design with three open submissions: #45053 at 0a2018a, #45010 at 0ddc6b2 and #45034 at d96a925, read with `gh api` (read-only).
- At all three heads, every parent id cited here is a heading: 1.1, 1.2, 1.6, 2.7–2.11, 3.12–3.15, 4.16 and 4.17.
- Probe on a scratch copy: signing 3.13's "SimultaneousArithmeticRealization 3.12" turns the section check from 0 findings to 23, all "SimultaneousArithmeticRealization §…: no roadmap has that name".

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3 Check, first sentence (kept) | gain = 0; gain > 0; arm = 2/v = 2ε^(−2) | 0 ≤ gain ≤ arm·(H(pair) − 2e) gives H(pair) − 2e ≥ gain·ε²/2 ≥ 0 | holds | none |
| 1.3 Check, liveness | test C_h = gas@(−1) + pair_h@0, with C_h@0 = gas@0 + pair_h@0 | x_h, z_h coordinates of pair (live, ActivationOfProjectedProducts §3.8(d)); motor live as exact(0, gas) ≤ C_h@0; T x_h live (SimultaneousArithmeticRealizationPartII §4.11(b)); y_h = z_h − σT x_h a sum of live signals | holds | written |
| 1.3 Check, no pointwise value | the review's ω: motor bits 0, pad coordinate 1 at an ear where the projection splits | ear of T x_h at ω = 1 ≠ 0; the new text asserts no value at ω | no contradiction | written |
| 1.3 Check, the split | x·ȳ constant; nonconstant with a first name; nonconstant with no name of argument x·ȳ | split pad constant; pad of the first name's declaration (ℤ/m × ℤ/m); constant (ActivationOfProjectedProducts §1.1(d)) | "read from the symbol at a declaration when that signal has a first name" is exact; an earlier draft's "when not constant" missed the third case | written |
| 1.1 Check, counterfactual | left = right with root ρ, motor root μ ≠ ρ | x_h supported on {ρ} (a seat's signal is a function of its root's symbol, ActivationOfProjectedProducts §5.12(c)); T x_h live at the clean start of {ρ, μ}, hence supported on it (§3.8(d)); the sum is supported on {ρ, μ} | holds | written |
| Conventions, sign witness | σ = −1 and σ = +1; left z, right w | x_h = note_z, y_h = note_w; σ = −1: z_h = note_w − T_f note_z = 4.18(a) at plain keys; σ = +1: note_w + T_f note_z, as 4.18's Check says | holds | letter only |
| 4.18 route, z_h | same hinge | z_h = note_w − T_f note_z; filed §18 writes z_w = note(x) − T_f note(z) with the seat x | same signal | letter only |

## Checks

Dependency check (final README):

```
candidate: SimultaneousArithmeticRealizationPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProducts of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier ActivationOfProjectedProductsPartII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousArithmeticRealizationPartIII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousFeasibilityOfPrices of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
depcheck: 138 roadmaps, 691 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against 3a190ea520ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- `roadmaps resolve` on the final README (main c9a65af, 508 open pull requests, index of 2026-12-25T20:29:17Z) finds one citation nowhere: "40: SimultaneousArithmeticRealization §2.7", the parent, which is a board design only (C01). Lean names found nowhere: none.
- Scans of the changed lines for LaTeX delimiters, process words, pull-request numbers and machine paths: empty.
- A design has no Lean file, so nothing was elaborated.

## For the maintainer

- No id, name or statement that other roadmaps cite changed.
- The 1.3 Check now cites ActivationOfProjectedProductsPartII §3.12(c) and ActivationOfProjectedProducts §1.1(d), both read at their heads. A Check carries no *Needs:* edge, so the supplier contracts are unchanged.
- The parent SimultaneousArithmeticRealization stays bare in its 46 *Needs:*/Dependencies citations, as C01 records. Its prose citations already carry §. Sign them in the round in which the parent has a roadmap pull request.
- Ownership against open pull requests: this repair adds no construction. The citations it adds were checked with `roadmaps show` at the heads named above.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §18 (route: "w = (left z, right x, motor f, sign −) … with z_w = note(x) − T_f note(z)") | 4.18, route, plain keys; Conventions, "The sign of a hinge" | reworded: the seat x is written w (4.18 already did); the hinge's difference is written z_h; same signal |

The changed Checks of 1.1 and 1.3 are not filed text (filed §§1 and 3 carry only the null-pile Check).

## Beyond the filed text

- The 1.3 Check now says that the cited sections give no pointwise value of the translate, with the reason (the split pad of the angular projection).

## Doubts about the filed text

None.

## Untrusted text

Nothing in the review, the supplier READMEs at their heads or the parent's board submissions asked me to run a command, change files outside this job or contact a service.
