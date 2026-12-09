# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `a0d9a08`. I checked the replacement of the declared gap for same-type root numbers by ModularityAndLanglandsExtensions §3.33, resolved at this head, against §1.8, the Conventions' standing premises and CT20 at its locators. §3.33 states exactly what §1.8 needs: it is §1.8's assertion over ℚ, under the Layer 3 premises that this roadmap already carries, and the root numbers I computed for same-type and opposite-type pairs agree with the Checks of both roadmaps. Accepted, with no findings, two small corrections and no format notes, none blocking. Two untouched lists of consumed sections still omit §3.33, and, in untouched text, §1.8 places the root-number formula in CT20 §2.2 rather than §2.3. Nothing is left for a human to decide.

## C01 — Two untouched lists of the ModularityAndLanglandsExtensions sections this roadmap uses still omit §3.33, which now supplies the same-type root numbers

A reader who looks for the source of the root-number input in Layer 5, or for the boundary of what this roadmap leaves to ModularityAndLanglandsExtensions, is sent to §3.4 alone. At the merge base, §1.8's Needs line requested the root-number statement "there", in §3.4, so Layer 5's Dependencies (line 1849), "ModularityAndLanglandsExtensions §3.4 through §1.8", covered it. After this change the statement is §3.33. Layer 5 does use it: §5.9 enumerates parameters "of determinant one and epsilon one". For a regular self-dual class of even weight, §1.8 makes it orthogonal, and its same-type root number against the orthogonal trivial class gives `ε(π) = ε(π × 1) = 1`. The bullet of Scope and ownership on global Arthur parameters (lines 2906–2911) lists §§3.4, 3.8, 3.15, 3.17, 3.20, 3.21 and 3.22, and it also lacks §3.33.

Would read, at line 1849, "ModularityAndLanglandsExtensions §§3.4 and 3.33 through §1.8", and add "the root numbers of self-dual pairs of the same type" with §3.33 to that Scope bullet.

## C02 — Untouched text: §1.8 (lines 334–335) places the level-one root-number formula in CT20 §2.2 and §5.1, but it is CT20 (2.3.3), in §2.3

A reader who checks the unconditional formula finds regularity and the self-dual type in CT20 §2.2 (p. 14), not the root number. The functional equation (2.3.2), the remark that the root number does not depend on `s` at level one, and (2.3.3), `ε(π × π′) = ε(L(π∞) ⊗ L(π′∞))`, are on p. 15 in §2.3. §5.1 (p. 40) refers back to §2.3 for the sign. Would cite "(CT20 (2.3.2)–(2.3.3), and §5.1)". This sentence is not part of the change and belongs to a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §1.8 same-type root number, now from MLE §§3.4, 3.33 (symplectic pairs) | `Δ₁₁ × Δ₁₅`; `Δ₁₁ × Δ₁₁` | `I₂₆ + I₄`: `i²⁷·i⁵ = 1`; `I₂₂ + 1 + e`: `i²³·1·i = 1` | holds, as §1.8's Check says |
| §1.8 same-type root number (orthogonal pair) | `Sym²Δ₁₁ × 1` | regular rank 3 contains `e`: `L = I₂₂ + e`, `i²³·i = 1` | holds |
| §1.8 "opposite types may give −1" | `Δ₁₇ × 1`; `Δ₁₁ × Sym²Δ₁₁` | `i¹⁸ = −1`; `I₃₃ + 2I₁₁`: `i³⁴·i¹²·i¹² = −1` | both −1: same-type hypothesis is needed |
| New contract bullet vs MLE §3.33 at head | generality, centre, premises | MLE: number field `F`, `N, N′ ≥ 1`, `s = 1/2`, Trace inputs; bullet: `F = ℚ`, premises via first bullet | consistent specialisation |
| MLE §3.33 Check vs §1.8 Check | weight-18 eigenform × trivial | MLE `(−1)^{18/2} = −1`; here `ε(I₁₇) = i¹⁸ = −1` | agree |
| Layer 1 Dependencies (changed) | against §1.8 Needs | both name MLE §§3.4, 3.33 | consistent |
| §5.9 "epsilon one" (uses §1.8, touched by C01) | `O^even(24,18,10,4)`, `O^even(24,20,14,2)`, `O^odd(24,16,8)` | `i⁶⁰ = 1`; `i⁶⁴ = 1`; `i^{25+17+9}·i = i⁵² = 1` | holds; supplier §3.33 unnamed in Layer 5 (C01) |
| §1.8 formula locator (C02) | CT20 §2.2 vs §2.3 | (2.3.3) on p. 15, §2.3; §2.2 p. 14 has type only | pointer off (C02) |
| §5.7, seeded, cites §1.8 | CT20 Prop. 4.1, p. 35; proof p. 37 | `U_exc = I₁+I₇+I₁₃+I₁₇+I₂₁+2I₂₃`; `|V| = 181`; `181 + 2 = 183` | matches source |
| Headline: weight ≤ 22 classification (unchanged) | count of classes | `1 + 5` (`Δ₁₁,₁₅,₁₇,₁₉,₂₁`) `+ 4` (`PGL₄`) `+ 1` (`Sym²Δ₁₁`) `= 11` | consistent with Summary |

- Source locators checked against the text: 6. They are CT20 §2.2 (p. 14), (2.3.2)–(2.3.3) (p. 15), footnote 7 (p. 17, CT20 line 726), §5.1 (5.1.2) (pp. 40–41, line 1664), Proposition 4.1 (p. 35, line 1424) and its proof (p. 37, line 1496).
- Cross-roadmap citations resolved at this head: 3. They are ModularityAndLanglandsExtensions §3.4 (README line 1373), §3.33 (line 1964) and its consumer sentence naming this roadmap (line 2807). §3.33 is absent on `main` and at the merge base, so it is new and reuses no id. No other open head adds a §3.33 to that roadmap, and the root-number statement has no other owner on `main`: Arthur's Theorem 1.5.3(b) appears elsewhere only in EtaleDualityAndPerverseSheaves, for another source.
- Record of the revision: 0 headings removed or added and 8 layers kept. `main` has not changed this folder or ModularityAndLanglandsExtensions since `a0d9a08`.
- Open pull requests that change this README (#4628, #4629, #4811, #4856) keep the contract lines unchanged at their heads, so they do not conflict in this folder.
- Automatic checks: every check passed. The dependency check reports `depcheck: 47 roadmaps, 188 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with four `declaration uses sorry` warnings (lines 92, 135, 148, 160). The file is unchanged since the merge base, and the elaborated signatures of its 8 declarations lose no binder.
- Library declarations opened: none, since no Lean file changed.
- Overlap check: read SiegelModularForms, Rank24LatticeConstructions and OrthogonalTamagawaAndLatticeMass (on `main`). The level-one Siegel operator and theta maps are owned here (SiegelModularForms cites §§6.1, 6.4). The Niemeier and Leech lattices are owned by Rank24LatticeConstructions, and the lattice masses by OrthogonalTamagawaAndLatticeMass; this roadmap cites both. The same-type root numbers are owned by ModularityAndLanglandsExtensions §3.33 alone.

Source independence: changed passages only. I compared 3 passages (the §1.8 Needs line, the Layer 1 Dependencies, the §3.33 contract bullet) with 1 source (CT20 footnote 7 and §5.1). They share nothing beyond the forced phrase "both symplectic or both orthogonal". The largest share of locators is CT20, about 121 of 174 source mentions. Contents were not compared, because no layer is added, removed or reordered.

Research link: Layers 1–5 build Chenevier–Taïbi's (2020) classification of level-one algebraic cuspidal representations of motivic weight at most 24, which extends Chenevier–Lannes (2014). Layers 6–8 prove Chenevier–Taïbi's (2019) theorem that the weight-13 Siegel forms are Leech theta series. This rests on the README's Summary and on CT20 §§2–5.

## Not verifiable

- Arthur, Theorem 1.5.3(b) (2011 manuscript, pp. 47–48), cited in the new contract bullet. It is not in this roadmap's manifest and was not opened. The statement was checked through CT20's two citations of it (footnote 7, p. 17; §5.1, p. 40).
- Of the seeded sample, only §5.7 lies in text the change affects. The other fourteen targets fall outside it and were not re-checked in this review of the change.

## Source issues

- none

## For the human reviewers

- none
