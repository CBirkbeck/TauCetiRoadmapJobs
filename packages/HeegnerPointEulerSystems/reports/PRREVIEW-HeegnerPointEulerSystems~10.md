# Review of HeegnerPointEulerSystems (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `a0d9a08`. The change replaces the declared scalar-image gap by citations of the new ArithmeticGaloisRepresentations §6.7 in §§7.2–7.3, the route table and two supplier contracts. §6.7, as it stands at this head, gives every clause the contract asked for: a scalar u_p ≠ 1 in the image at every p, a bound on the index that does not depend on p, and u_p − 1 a unit for p > C + 1. Read with §6.7, the C₂ argument of §7.3 agrees with Nekovář Propositions 6.1.1–6.1.2. The previous review raised no finding. Accepted, with no findings, one small correction (an unstated merge order with two open pull requests that edit the same line) and no format notes. Nothing is left for a human to decide.

## C01 — Two other open pull requests change the same §7.3 *Needs:* line, and the description gives no order for merging with them

#4628 and #4629 both rewrite the *Needs:* line of §7.3 (README line 975), changing "ComplexMultiplicationAndExplicitReciprocity CM.4" to "ComplexMultiplicationAndExplicitReciprocity Layer 4". On that same line this change replaces `gap:abelian-scalar-image` by "ArithmeticGaloisRepresentations §6.7 homotheties in the image", so the two heads conflict in this README. Their other edits here (lines 119, 1039, 1047, 1359 and the PadicMeasuresIwasawaAlgebras *Needs:* lines) do not touch this change. The description notes that broad open pull requests edit these roadmaps, but it gives an order only for #4811 and #4856. A sentence like this one would settle it: "#4628 and #4629 also change the *Needs:* line of HeegnerPointEulerSystems §7.3; whichever merges later keeps both edits."

## Verified sound

| Statement | Instances tried and values computed | Result |
| --- | --- | --- |
| §7.3: C₂ = v_𝔭(u_p − 1) from the §6.7 scalar (changed) | Sah's lemma on toys: −1 acting on ℤ/2^M gives H¹ = ℤ/2, killed by u−1 = −2. On ℤ/3^M it gives H¹ = 0, matching v₃(−2) = 0 | sound |
| §7.3 at dyadic and ramified 𝔭 | u = −1, 3, 5 at p = 2: v₂(u−1) = 1, 1, 2, never 0. With e(𝔭/p) = 2 and u−1 = p·unit, v_𝔭 = 2, not 1 | sound. Valuation in O_𝔭, as Nekovář's ord_𝔭 |
| §7.3: "both constants vanish for all but finitely many 𝔭" against §6.7(2) | C = 2. At ℓ = 3 = C+1 the squares 1+3ℤ₃ are all ≡ 1 mod 3, so C₂ ≥ 1 is possible. At ℓ = 5, index ≤ 2 < 4, so some u ≢ 1 mod 5 | sound. C₂ = 0 for 𝔭 above ℓ > C+1 |
| §7.2, RM clause (changed) | §6.7 holds for any A/K over a number field with g ≥ 1. RM quotient: g = [L:ℚ] ≥ 1. g = 0 gives trivial Aut(T), so no u ≠ 1 | sound. A ≠ 0 excludes g = 0 |
| Contract paragraph, README line 2159, against ArithmeticGaloisRepresentations §6.7 at head | (1) ↔ u_p ≠ 1 for every p. c(ℓ) ≤ C ↔ p-independent bound. (2) ↔ unit for almost all p. p = 2 is always excluded, since ℤ₂^× ≡ 1 mod 2 | agrees clause by clause |
| nekovar Proposition 6.1.1 (README "pp.35–36") | Printed p.35, nekovar lines 1632–1635. (i) Bogomolov: open subgroup. (ii) Serre: uniform c(A/H). Proof of 6.1.2 needs p−1 > c (lines 1643–1644), which is ℓ > C+1 | supports. The proposition lies wholly on p.35, inside the cited range |
| FaltingsFinitenessAndIsogenyTheorems contract sentence, README line 2153 | R28.4.5, R28.4.6 and R28.6.7 headings found on main (FaltingsFinitenessAndIsogenyTheorems README lines 1231, 1259, 2138). Scalar bounds now attributed to §6.7 | resolves |
| Route-table row, README line 2012 | ArithmeticGaloisRepresentations §6.7 → §§7.2–7.3. Same shape as the PadicHodgeRegulators row, a section cited with no gap | consistent |
| Headline theorems (unchanged) | `Suggested.lean` has no declaration. Its docstring names §§6.1–6.11, 6.18–6.19, 7.11–7.13, 8.x and 8b.x as not statable. The diff touches neither file's headlines | unchanged. Nothing to probe |
| C01: #4628 and #4629 against this head | Line 975: their edit "CM.4" → "Layer 4"; this change: gap → §6.7. Both heads have identical HeegnerPointEulerSystems diffs: lines 119, 975, 1039, 1047, 1359, 1416, 1450, 1522, 1614, 1752 | conflict on one line |

- Downstream use: §7.3 C₂ bound, 4 clauses: integral RM context → this README's RM context (§1.6 and Layer 7 preamble); scalar u_p ≠ 1 in the G_K image → ArithmeticGaloisRepresentations §6.7(1); uniformity in M → the central-scalar (Sah) argument stated in §7.3; vanishing for almost all 𝔭 → ArithmeticGaloisRepresentations §6.7(2).
- Previous review: it raised no finding, so nothing needed repair. No layer, heading or item is removed or renumbered (the merge base has 10 layers and this head keeps all 10). The seeded sample (0.1, 0.8, 1.4, 3.6, 4.1, 4.3, 6.1, 6.6, 6.8, 6.11, 8.9, 8.32, 8.35, 8.37, 8.44) lies outside the changed and affected passages and was not re-checked. The README flags no locator as unverified.
- Source locators checked against the text: nekovar Propositions 6.1.1 and 6.1.2 with its proof (printed p.35).
- Cross-roadmap citations on the changed lines, all resolved. ArithmeticGaloisRepresentations §§6.2, 6.4, 6.4a and 6.7 at this head. On main: FaltingsFinitenessAndIsogenyTheorems R28.4.5, R28.4.6 and R28.6.7; EllipticCurveModularityImaginaryQuadratic §5.1; ComplexMultiplicationAndExplicitReciprocity CM.4; ArithmeticGaloisDuality R02.2.x. ArithmeticGaloisRepresentations at the ten other open heads that carry it (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629, #4770, #4811) has no §6.7, so the id is not claimed twice.
- Ownership: no roadmap on main states the Bogomolov–Serre homothety theorem (searched for "Bogomolov" and for "homothet" near "image"/"Galois"). ArithmeticGaloisRepresentations §6.7 is its only owner, and it comes earlier in the merge order (line 63; this roadmap is line 410).
- Automatic checks: every check passed. The only note was the bare `import Mathlib`, which is never a remark. Dependency check run here: `depcheck: 48 roadmaps, 202 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean TauCetiRoadmap/HeegnerPointEulerSystems/Suggested.lean` exits 0 with no output. The file has no declaration, so there was nothing to `#check` and nothing for the one-tactic probe.
- Outside the folder: the diff against `origin/main`, excluding the pull request's own 31 folders, is empty. Board bookkeeping, outside the pull request: `packages/HeegnerPointEulerSystems/design/plan.json` still lists `abelian-scalar-image` among its 12 gaps, while the README now declares 11.

Overlap check: read EulerSystemsAndKolyvaginSystems (main), RankZeroOneBSDPartII, GrossZagierAndArithmeticHeights and ModularIwasawaMainConjecturesPartII. None of them shares an object with the changed text: none states scalar images of ℓ-adic representations. The first supplies Kolyvagin-system carriers, the second and third consume this roadmap's §§8.6–8.6a, 8.24, 8.31, 8.34, 8b.2 and 8b.10 by name, and the fourth owns elliptic-unit Iwasawa theory.

Source independence: changed passages only: 5 changed passages (README lines 957, 971, 2012, 2153 and 2159) compared with 1 source (nekovar §6.1). Nothing is shared beyond formulas and a run of under five words. Largest share: howard, 23 of 153 locators. Arrangement not compared, since no layer was added, removed or reordered.

Research link: Layer 7's exceptional-prime and RM descent is the Shimura-curve Kolyvagin argument of Nekovář (2007, §6), extending Kolyvagin–Gross (1991). The headlines are Howard's Heegner-point Kolyvagin system, Zhang's indivisibility (2014) and the Burungale–Castella–Grossi–Skinner nonvanishing (2023). This rests on the README Summary and on nekovar §6.

## Not verifiable

- none.

## Source issues

- none

## For the human reviewers

- none
