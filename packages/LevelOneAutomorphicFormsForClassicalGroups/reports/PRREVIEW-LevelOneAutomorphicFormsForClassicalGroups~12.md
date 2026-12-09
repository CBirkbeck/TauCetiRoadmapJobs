# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `a0d9a08`. I checked the replacement of the declared gap for same-type root numbers by ModularityAndLanglandsExtensions §3.33, read at this head, against §1.8, the standing premises of the Conventions, the sections that use §1.8 and CT20 at its locators; the folder and that supplier are unchanged since the previous review's head. §3.33 states §1.8's premised root-number assertion over any number field, under the premises this roadmap already carries, and the root numbers I computed for same-type and opposite-type pairs agree with the Checks of both roadmaps. Accepted: no findings, two small corrections (both carried over from the previous review, neither repaired, neither blocking) and no format notes. Nothing is left for a human to decide.

## C01 — Three untouched lists of the ModularityAndLanglandsExtensions sections this roadmap uses still omit §3.33, which now supplies the same-type root numbers

A reader who looks in Layer 3 or Layer 5 for the source of the root-number input, or in Scope and ownership for the boundary with ModularityAndLanglandsExtensions, is sent to §3.4 alone. At the merge base §1.8 asked for the root-number statement "there", in §3.4, so these lists covered it; after this change the statement is §3.33. Both layers use it through §1.8: §3.2 says "Only pairs of opposite type can contribute a sign `−1` to `E_i`, by §1.8" (line 888), and §5.9 enumerates parameters of epsilon one. The Dependencies of Layer 3 (line 1191) list "§§3.4, 3.8, 3.15, 3.17, 3.20–3.22"; those of Layer 5 (line 1849) say "ModularityAndLanglandsExtensions §3.4 through §1.8"; the bullet of Scope and ownership on global Arthur parameters (lines 2906–2911) lists §§3.4, 3.8, 3.15, 3.17, 3.20, 3.21 and 3.22.

Would add §3.33 to each: "§§3.4 and 3.33 through §1.8" at line 1849, "3.33" in the list at line 1191, and "the root numbers of self-dual pairs of the same type" with §3.33 in the Scope bullet.

## C02 — Untouched text: §1.8 (README lines 334–335) places the level-one root-number formula in CT20 §2.2 and §5.1, but it is CT20 (2.3.3), in §2.3

A reader who checks the unconditional formula finds regularity and the self-dual type in CT20 §2.2 (p. 14), not the root number. The functional equation (2.3.2), the remark that the root number does not depend on `s` at level one, and (2.3.3), `ε(π × π′) = ε(L(π∞) ⊗ L(π′∞))`, are in §2.3 on p. 15; §5.1 (p. 40) refers back to §2.3 for the sign. Would cite "(CT20 (2.3.2)–(2.3.3), and §5.1)". The sentence is not part of the change and belongs to a separate pull request.

## Verified sound

Earlier remarks: the previous review had no findings. Its C01 (lists omitting §3.33) and C02 (the CT20 §2.2 pointer) are not repaired, the folder being unchanged since the head it read; both are carried above, C01 extended by the Layer 3 list.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §1.8 same-type root number, now from MLE §§3.4, 3.33 (symplectic pair) | `Δ₁₁ × Δ₁₅`; `Δ₁₁ × Δ₁₁` | `I₂₆ + I₄`: `i²⁷·i⁵ = 1`; `I₂₂ + 1 + e`: `i²³·1·i = 1` | holds, as §1.8's Check says |
| §1.8 same-type root number (orthogonal pairs) | `Sym²Δ₁₁ × 1`; `Sym²Δ₁₁ × Sym²Δ₁₁` | `I₂₂ + e`: `i²³·i = 1`; `I₄₄ + 2I₂₂ + 2 + e`: `i⁴⁵·(i²³)²·i = 1` | holds |
| §1.8 "opposite types may give −1" | `Δ₁₇ × 1`; `Δ₁₁ × Sym²Δ₁₁` | `i¹⁸ = −1`; `I₃₃ + 2I₁₁`: `i³⁴·i¹²·i¹² = −1` | both −1: the same-type hypothesis is needed |
| New contract bullet vs MLE §3.33 at this head | field, ranks, centre, premises | MLE: number field `F`, `N, N′ ≥ 1`, `s = 1/2`, needs Trace inputs; bullet: `F = ℚ`, premises via the first bullet | consistent specialisation |
| MLE §3.33 Check vs §1.8 Check | weight-18 eigenform × trivial | MLE `(−1)^{18/2} = −1`; here `ε(I₁₇) = i¹⁸ = −1` | agree |
| Layer 1 Dependencies (changed) | against §1.8 Needs | both name MLE §§3.4, 3.33 | consistent |
| §3.2, seeded, cites §1.8: only opposite types give `−1` in `E_i` | CT20 §5.1 after (5.1.2), p. 40 | source: sign is `+1` for two orthogonal or two symplectic constituents; `Δ₁₁ × Sym²Δ₁₁ = −1` above | matches; supplier §3.33 unnamed in Layer 3 list (C01) |
| §5.7, seeded, cites §1.8 | CT20 Prop. 4.1, p. 35; proof p. 37 | `U_exc = I₁+I₇+I₁₃+I₁₇+I₂₁+2I₂₃`; `|V| = 181`; `181 + 2 = 183` | matches source |
| §6.11, seeded, cites §1.8: `ε(π) = −1` exactly for `Δ₁₇`, `Δ₂₁` | `Δ₁₁, Δ₁₅, Δ₁₇, Δ₁₉, Δ₂₁` | `i¹² = 1, i¹⁶ = 1, i¹⁸ = −1, i²⁰ = 1, i²² = −1` | holds |
| §1.8 formula locator (C02) | CT20 §2.2 vs §2.3 | (2.3.3) in §2.3, p. 15; §2.2, p. 14, has the type only | pointer off (C02) |
| Headline: classification in weight ≤ 22 (unchanged) | count of classes | `1 + 5` (`Δ₁₁,₁₅,₁₇,₁₉,₂₁`) `+ 4` (`PGL₄`) `+ 1` (`Sym²Δ₁₁`) `= 11` | consistent with the Summary |

- Source locators checked against the text: 6. CT20 §2.2 (p. 14, CT20 line 584), (2.3.2)–(2.3.3) (p. 15, lines 621–626), footnote 7 (p. 16, line 726), §5.1 (5.1.2) (p. 40, line 1660), Proposition 4.1 (p. 35, line 1424) and its proof (p. 37, line 1496).
- Cross-roadmap citations resolved at this head: 3. ModularityAndLanglandsExtensions §3.4, §3.33 and its consumer sentence naming §1.8 of this roadmap. §3.33 is absent on `main` (its Layer 3 ends at §3.32 there), so the id is new and reuses none; no other open head gives that roadmap a §3.33, and no other roadmap states Arthur's Theorem 1.5.3(b).
- Record of the revision: 0 headings removed or added, 8 layers kept, no Lean declaration changed.
- Other open pull requests that change this README keep the replaced contract lines as on `main`; none conflicts in this folder.
- Declared gaps: the same-type root-number contract is closed by this change; the seven others stand as declared and were not re-examined.
- Automatic checks: every check passed. The dependency check prints `depcheck: 36 roadmaps, 169 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses sorry` warnings (lines 92, 135, 148, 160) and nothing else. The file is unchanged since the merge base and its 8 elaborated signatures lose no binder. Library declarations opened: none, no Lean text being changed or cited by the change.
- The pull request's text: its statements that bear on this folder (README files only, 31 of them; no Lean change; every cited roadmap on `main`; this README also edited by the two earlier batches) agree with the head.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass; nothing shared without an owner. The level-one Siegel operator and theta maps are owned here, the Niemeier and Leech lattices by Rank24LatticeConstructions, the lattice masses by OrthogonalTamagawaAndLatticeMass, and the same-type root numbers by ModularityAndLanglandsExtensions §3.33 alone.

Source independence: changed passages only; 3 passages compared (the §1.8 Needs line, the Layer 1 Dependencies, the §3.33 contract bullet) with 1 source (CT20 footnote 7 and §5.1), none shared beyond the forced phrase on two symplectic or two orthogonal classes; largest share CT20, 122 of the README's lines naming a source; contents not compared, no layer being added, removed or reordered.

Research link: Layers 1–5 build Chenevier–Taïbi's (2020) classification of level-one algebraic cuspidal representations of motivic weight at most 24, extending Chenevier–Lannes (2014); Layers 6–8 prove Chenevier–Taïbi's (2019) theorem that the weight-13 Siegel forms are Leech theta series. Rests on the README's Summary and CT20 §§2–5.

## Not verifiable

- Arthur, Theorem 1.5.3(b) (2011 manuscript, pp. 47–48), cited in the new contract bullet: not in this roadmap's manifest and not opened. The statement was checked through CT20's two citations of it (footnote 7; §5.1, p. 40).
- Of the seeded sample, §§3.2, 5.7 and 6.11 cite §1.8 and were checked; the other twelve targets lie in text the change does not affect and were not re-checked.

## Source issues

- none

## For the human reviewers

- none
