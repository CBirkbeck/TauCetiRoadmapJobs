# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `3d146e2`. The change answers the previous review's one small correction: the Dependencies of Layers 1, 3 and 5, the scope list and the supplier contract now cite ModularityAndLanglandsExtensions §3.17a beside §3.4, and the two contract entries say what those sections state at this head. Accepted, with no finding and no small correction; four format notes on untouched text are carried over, none blocking, and one fact is left for the human reviewers.

## N01 — Untouched text: the Conway-group layer of CFSGBasicProperties is cited under two names

The *Needs:* lines of §§8.4 and 8.5 say "Layer 8"; the other citations of the same layer in Layer 8, the scope list and the supplier contracts say "P2-L". One name throughout would read better.

## N02 — Untouched text: the heading "6.12 Böcherer's criterion in five cases" heads a statement for every `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`

If the heading is reworded, keep the id and leave an anchor line for the old heading.

## N03 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" and the label "4.17 The masses of Sp₁₆" name masses the text says are not determined

## N04 — Untouched text: §1.6 does not name the Tau Ceti declarations that realise its first two items

`TauCeti.ModularForm.ClassicalWeightVector`, `ClassicalWeightVector.ofDoubledCoords`, `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero` in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`; an *In Tau Ceti:* line after the statement would name them, and the statement stays.

## Previous findings

The previous report (at `3d146e2`) had no finding. Its other remarks:

- C01 — repaired: the Layer 1, 3 and 5 Dependencies and the scope list now read "§§3.4, 3.17a … 3.33"; the contract has "§3.4: the exterior-square and symmetric-square pole criteria" and a new §3.17a entry. No new problem introduced.
- N01–N04 — not repaired; untouched text that the pull request neither changes nor affects: N01–N04 above.
- Its question on Böcherer's Theorem 5 and §6.12 — untouched text, still open; the 1989 paper is not among the recorded texts.

## Filed text

Filed text: none found.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 (cited by the changed Dependencies of Layers 1 and 5) | ModularityAndLanglandsExtensions §3.4 | yes (this head, line 1392) | yes | type defined by a pole at 1 of `L^S(π,∧²)` or `L^S(π,Sym²)`; exactly one occurs; symplectic forces even `N`, `ω_π = 1`; points to §3.17a for the transfer characterisation |
| §1.8 | ModularityAndLanglandsExtensions §3.17a | yes (this head, line 1657) | yes | symplectic ⇔ simple generic transfer from split `SO_{N+1}`; orthogonal sources `Sp_{N−1}` (odd `N`), quasi-split `SO_N` attached to `ω_π` (even `N`); its needs are §§3.4, 3.17 and EndoscopicTransferAndUnitaryTraceComparison §11.0h |
| §1.8 | ModularityAndLanglandsExtensions §3.33 | yes (line 1999) | yes | root number 1 for a same-type pair; unchanged since `3d146e2` |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New contract entry for §3.17a against the supplier's §3.17a | `N = 1, 2, 3, 4` | README entry: symplectic ⇔ from `SO_{N+1}`; orthogonal from `Sp_{N−1}` (odd), `SO_N` (even). Dual groups: `SO₃^ = Sp₂` (N=2); `Sp₂^ = SO₃` (N=3); `Sp₀` trivial (N=1); `SO₄^ = SO₄` (N=4). Supplier says the same | agree | none |
| Reworded contract entry for §3.4 against the supplier's §3.4 | `Δ₁₁` (N=2, `ω = 1`); `1` (N=1) | `∧²Δ₁₁ = ω = 1`, pole of `ζ^S`: symplectic, N even; N=1: `Sym² 1 = 1`, pole: orthogonal, `∧²` empty. Entry "pole criteria for the type" matches | agree | none |
| §1.8 parity rule against §§3.4 and 3.17a (the statement the changed lines cite) | `1` (`w = 0`), `Δ₁₁` (`w = 11`), `Sym²Δ₁₁` (`w = 22`) | even → orthogonal (N=1, source `Sp₀`); odd → symplectic (N=2, source `SO₃`); even → orthogonal (N=3, source `Sp₂`); CT20 §2.2 gives symplectic iff `w(π)` odd | agree in the three cases | none |

The rows of the other statements stand as in the previous review, of `3d146e2`.

- Changed lines since `3d146e2`: 14, all in the README (three Dependencies paragraphs, one scope bullet, the supplier contract entries for §§3.4 and 3.17a); `Suggested.lean` unchanged; no heading, layer, target or source added or removed. The supplier's folder is unchanged since `3d146e2`.
- Source locator read: CT20 §2.2, last paragraph (CT20 lines 597–602), for §1.8, the one sampled target the changed lines cite: type in Arthur's sense, `L(π∞)` preserves a pairing, symplectic iff `w(π)` odd when a weight has multiplicity one. The other sampled targets lie outside the changed and affected passages.
- Cross-roadmap citations resolved: 3 (table above), each at this head; every occurrence of §3.17a in the README (lines 342, 383, 1191, 1858, 2923, 3123) names the supplier in full with a section sign.
- Automatic checks: all passed. Dependency check output: `depcheck: 144 roadmaps, 731 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). The Lean file is unchanged, so no signature comparison or one-tactic probe was due.
- Outside the folder: the 34 other roadmap folders this pull request names and its own fingerprint-change record; nothing else.
- Pull request's text: no sentence is contradicted by this head; "Keep the analytic pole criterion in §3.4 and state Arthur’s generic-transfer characterization in §3.17a" holds, and the change here adds or drops no supplier roadmap, section or declaration. `metadata.toml` has `core = true`. Overlap facts: one other open pull request touches this roadmap and merges cleanly with this one; no cited id is dropped.
- Filed text: none found.

Overlap check: read SiegelModularForms, OrthogonalTamagawaAndLatticeMass, LocalLanglandsCorrespondenceForG2; nothing shared (the change adds no object; the list by results and headings is empty).

Source independence: changed passages only; 2 passages compared (the two contract entries) with 1 source (CT20 §2.2), none shared; largest share CT20, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

Scope: mainstream mathematics — number theory (level-one automorphic forms). Headlines: Chenevier–Taïbi, Publ. Math. IHÉS 131 (2020), read in its HAL version, venue as the README gives it; Taïbi, Ann. Sci. ÉNS 50 (2017), verified on the Numdam copy; Chenevier–Lannes (arXiv; Springer, 2019). The change adds no section, target or source.

## Not verifiable

- The fingerprint report could not be made, so the kind (`editorial`) that the pull request's record gives this folder was not checked.
- Arthur's Theorem 1.5.3, which §§3.17a and 3.33 of the supplier rest on, is not among the recorded texts; the contract entries were checked against the supplier's sections, not against Arthur's book.
- Böcherer (1989), Theorem 5, behind the untouched §6.12: not among the recorded texts.

## Source issues

- none

## For the human reviewers

- **Licence.** Untouched §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the 1989 paper has no recorded text.
