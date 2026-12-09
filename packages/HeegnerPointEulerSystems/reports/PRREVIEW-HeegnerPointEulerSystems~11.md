# Review of HeegnerPointEulerSystems (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `a0d9a08`. The change replaces the declared scalar-image gap by citations of ArithmeticGaloisRepresentations §6.7 in §§7.2–7.3, the route table and two supplier contracts; each changed line was read against §6.7 as it stands at this head and against Nekovář §6.1, and the C₂ argument of §7.3 agrees with both. The previous review raised no finding, and this folder is unchanged since the head it read. Accepted, with no findings, two small corrections (both about the description, not the roadmap) and no format notes. Nothing is left for a human to decide.

## C01 — A second open pull request, #4628, changes the same §7.3 *Needs:* line, and the description gives an order only for #4629

The description now says that #4629 conflicts on the *Needs:* line of §7.3 and goes first. #4628 makes the identical edit to that line (at its head the line reads "… gap:abelian-scalar-image; … ComplexMultiplicationAndExplicitReciprocity Layer 4; …", where this head has "ArithmeticGaloisRepresentations §6.7 homotheties in the image" and "CM.4"), so it conflicts in the same place and the description does not name it. A sentence beside the one on #4629 would settle it: "#4628 changes the same line of HeegnerPointEulerSystems §7.3 in the same way; whichever of the two merges later keeps both edits."

## C02 — The description says ArithmeticGaloisRepresentations §6.7 cites Bogomolov's note and Serre's letter; the section this roadmap now relies on cites only Nekovář

Under "Notes for review", the description says "ArithmeticGaloisRepresentations §6.7 also cites Bogomolov's note of 1980 and Serre's letter to Vignéras of 10 February 1986". At this head §6.7 gives one locator for the index bound, "Nekovář 2007, Proposition 6.1.1, pp. 35–36, preprint pagination", and that README contains neither name. A reader of §§7.2–7.3 who follows the citation looking for the primary sources finds none. Either drop the clause from the description, or add the two works to §6.7 (Nekovář's Proposition 6.1.1 attributes part (i) to Bogomolov and part (ii) to Serre). This roadmap's own text needs no change.

## Verified sound

| Statement | Instances tried and values computed | Result |
| --- | --- | --- |
| §7.3: C₂ = v_𝔭(u_p − 1) from the §6.7 scalar (changed) | u = −1 central on ℤ/3^M: u−1 = −2 is a unit, so H¹ = 0, C₂ = 0. On ℤ/2^M: H¹(±1, ℤ/2^M) = ℤ/2, killed by 2, C₂ = 1 | sound; matches the Check at line 979 |
| §7.3: "both constants vanish for all but finitely many 𝔭", C₂ part, against §6.7(2) | C = 2: ℓ = 3 = C+1, index-2 subgroup 1+3ℤ₃ has every u ≡ 1 mod 3, C₂ ≥ 1 possible. ℓ = 5: index ≤ 2 < 4 = #𝔽₅^×, some u ≢ 1 | sound: C₂ = 0 for 𝔭 above ℓ > C+1 |
| §7.3 at ramified or dyadic 𝔭 | p = 2: u ∈ {−1, 3, 5} gives v₂(u−1) = 1, 1, 2, never 0. e(𝔭/p) = 2, u−1 = p·unit: v_𝔭 = 2 | sound: finite, nonzero only at finitely many 𝔭 |
| Scalar of ℤ_p^× on T_pA against T_𝔭A | T_pA = ⊕_{𝔭 | p} T_𝔭A as O_L⊗ℤ_p-modules; u ∈ ℤ_p^× acts as u on each summand, central in GL₂(O_𝔭/𝔭^M) | §6.7's scalar is the central element §7.3 needs |
| §7.2, RM clause (changed) | §6.7 hypotheses: K a number field, g ≥ 1. RM quotient: g = [L:ℚ] ≥ 1. g = 0: Aut(T) trivial, no u ≠ 1 | sound |
| Contract paragraph (line 2159) against §6.7 at head | "u_p ≠ 1 for every p" ↔ (1); "bound independent of p" ↔ c(ℓ) ≤ C; "unit at all but finitely many p" ↔ (2), ℓ > C+1 | agrees clause by clause |
| nekovar Proposition 6.1.1, "pp.35–36" | nekovar lines 1632–1635, printed p.35 (footer at line 1664): (i) open subgroup, (ii) uniform c(A/H). Proof of 6.1.2 (lines 1640–1644): Sah, C₂ = ord_p(u−1), zero if p−1 > c | supports; inside the cited range |
| FaltingsFinitenessAndIsogenyTheorems contract sentence (line 2153) | R28.4.5, R28.4.6, R28.6.7 headings on main at lines 1231, 1259, 2138; scalar bounds now attributed to §6.7 | resolves |
| Route-table row (line 2012) | "ArithmeticGaloisRepresentations §6.7 → §§7.2–7.3"; §6.7 heading at that README's line 4032; its closing paragraph names §§7.2–7.3 as consumers | consistent both ways |
| Headline theorems (unchanged) | `Suggested.lean`: 49 lines, 0 declarations, docstring names the headlines as not statable; the diff touches neither | nothing to probe |
| C01: #4628 and #4629 at their heads | Both have, at README line 976, "gap:abelian-scalar-image; … Layer 4"; this head line 975 has "§6.7 homotheties in the image … CM.4" | same-line conflict with both |
| C02: description against §6.7 | Search of the ArithmeticGaloisRepresentations README at head for "Bogomol", "Vign", "1986" near Serre: 0 hits | description sentence not borne out |

- Downstream use: §7.3 C₂ bound, 4 clauses: integral RM context → this README's §1.6 and Layer 7; scalar u_p ≠ 1 in the G_K image → ArithmeticGaloisRepresentations §6.7(1); uniformity in M → the central-scalar (Sah) argument named in §7.3; vanishing for almost all 𝔭 → §6.7(2).
- Previous review: no finding to repair; its one small correction (merge order with #4628 and #4629) is repaired for #4629 (the description now says "#4629 goes first, and this pull request is rebased on it") and not for #4628 (C01). The folder and ArithmeticGaloisRepresentations are byte-identical to the head it read.
- Record: 10 layers at the merge base, 10 at the head; no heading, item or Lean declaration removed or renamed. The seeded sample (0.1, 0.3, 1.6, 4.2, 5.9, 6.6, 6.12, 6.13, 7.1, 7.4, 8.6a, 8.10, 8.15, 8.16, 8.24) lies outside the changed and affected passages (7.2 depends on 7.1, not the reverse) and was not re-checked. The README flags no locator as unverified.
- Source locators checked against the text: 2 (nekovar Propositions 6.1.1 and 6.1.2 with its proof, printed p.35).
- Cross-roadmap citations on the changed lines, all resolved: ArithmeticGaloisRepresentations §§6.1, 6.2, 6.4, 6.4a, 6.7 and ArithmeticGaloisDuality R02.2 at this head; on main FaltingsFinitenessAndIsogenyTheorems R28.4.5, R28.4.6, R28.6.7, EllipticCurveModularityImaginaryQuadratic §5.1, ComplexMultiplicationAndExplicitReciprocity CM.4. No other open head of ArithmeticGaloisRepresentations among the checked-out ones has a §6.7.
- Ownership: on main the Bogomolov–Serre statement is used as a hypothesis by EulerSystemsAndKolyvaginSystems (which says no earlier roadmap supplies it) and cited as an input by PotentialModularityAndCompatibleSystems; neither states it. ArithmeticGaloisRepresentations §6.7 is its only owner, at merge-order line 63 against this roadmap's 410.
- Automatic checks: all passed (one note on a bare `import Mathlib`, never a remark). Dependency check run here: `depcheck: 36 roadmaps, 181 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HeegnerPointEulerSystems/Suggested.lean` exits 0 with no output; no declaration, so no `#check` comparison and no one-tactic probe. No `set_option`.
- Outside the folder: every other changed file is the README of one of the pull request's own 30 further folders. Board bookkeeping, outside the pull request: `packages/HeegnerPointEulerSystems/design/plan.json` still lists `abelian-scalar-image`, which the README no longer declares.

Overlap check: read EulerSystemsAndKolyvaginSystems (main), RankZeroOneBSDPartII, GrossZagierAndArithmeticHeights, ModularIwasawaMainConjecturesPartII; nothing shared with the changed text (none states scalar subgroups of ℓ-adic images; the first assumes the statement as a hypothesis, the others consume this roadmap's Layer 8 sections by name).

Source independence: changed passages only: 5 changed passages (README lines 957, 971, 2012, 2153, 2159) compared with 1 source (nekovar §6.1), none shared beyond formulas; largest share howard, 23 of 126 locators; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 7's exceptional-prime descent for RM quotients is the argument of Nekovář (2007, §6), after Kolyvagin and Gross (1991); the headlines are Howard's Heegner-point Kolyvagin system (2012), Zhang's indivisibility theorem (2014) and Burungale–Castella–Grossi–Skinner (2023). Rests on the README Summary and nekovar §6.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
