# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #7284 at 3d146e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `c1c913c`. The one changed line is the *Needs:* line of §1.8, which now also cites ModularityAndLanglandsExtensions §3.17a; that section, which this pull request adds, was read at this head together with §§3.4 and 3.33, and the citation is right: the transfer characterisation of the type that §1.8 uses has moved from §3.4 to §3.17a. Accepted, with no finding. One small correction (three summary passages of this README still name §3.4 alone for the type) and four format notes on untouched text, none blocking; one fact is left for the human reviewers.

## C01 — The layer Dependencies and the supplier contract still attribute the type of a self-dual class to ModularityAndLanglandsExtensions §3.4 alone

After this change §1.8 takes the parity rule (symplectic exactly when `w(π)` is odd) from §§3.4 and 3.17a together: at this head §3.4 keeps only the pole dichotomy and says "The characterization by generic transfer is in §3.17a", and it is that characterisation (Arthur's source group, hence a pairing preserved by `L(π∞)`) from which CT20 §2.2 derives the parity rule. Three passages that summarise §1.8's use were not moved with it: the Layer 1 Dependencies (line 383, "ModularityAndLanglandsExtensions §§3.4, 3.33"), the Layer 5 Dependencies (line 1858, "§§3.4 and 3.33 through §1.8"), and the contract list under `### From TauCetiRoadmap.ModularityAndLanglandsExtensions` (lines 3121–3124), which has entries for §3.4 and §3.33 and none for §3.17a. A reader of the contracts would look for the transfer characterisation in §3.4 and not find it.

Writing "§§3.4, 3.17a and 3.33" in the two Dependencies paragraphs, and adding a contract entry "§3.17a: a self-dual cuspidal representation is of symplectic type exactly when it is a simple generic transfer from split `SO_{N+1}`; the orthogonal sources are `Sp_{N−1}` and quasi-split `SO_N`", would make them agree with the *Needs:* line. The Layer 3 Dependencies (line 1191) list the supplier's sections once for the layer and could take §3.17a in the same way.

## N01 — Untouched text: the Conway-group layer of CFSGBasicProperties is cited under two names

The *Needs:* lines of §§8.4 and 8.5 (lines 2612, 2660) say "Layer 8"; lines 2596, 2647, 2846, 2913, 3187 and 3223 say "P2-L". One name throughout would read better.

## N02 — Untouched text: the heading "6.12 Böcherer's criterion in five cases" (line 2168) heads a statement for every `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`

If the heading is reworded, keep the id and leave an anchor line for the old heading.

## N03 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1484) and the label "4.17 The masses of Sp₁₆" (line 1563) name masses the text says are not determined

## N04 — Untouched text: §1.6 (line 286) does not name the Tau Ceti declarations that realise its first two items

`TauCeti.ModularForm.ClassicalWeightVector`, `ClassicalWeightVector.ofDoubledCoords`, `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero` in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`, as the previous review found; an *In Tau Ceti:* line after the statement would name them, and the statement stays.

## Previous findings

The previous review of this folder read another revision of it (pull request #4856 at `1fc8d0f`) and had no finding. Its remarks:

- C01 (that pull request's description and §11.0g) — does not apply: it concerns the text of the other pull request.
- N01–N04 — not repaired; untouched text that this change does not affect: N01–N04 above.
- Its question on Böcherer's Theorem 5 and §6.12 — untouched text, still open; the 1989 paper is not among the recorded texts.

## Filed text

Filed text: none found.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | ModularityAndLanglandsExtensions §3.4 | yes (this head, line 1392) | yes | type defined by the pole of `L^S(π,∧²)` or `L^S(π,Sym²)`; exactly one occurs; symplectic forces even `N`, `ω_π = 1` |
| §1.8 | ModularityAndLanglandsExtensions §3.17a | yes (this head, line 1657; added by this pull request, absent on `main`) | yes | symplectic ⇔ simple generic transfer from split `SO_{N+1}`; orthogonal sources `Sp_{N−1}`, quasi-split `SO_N`; its needs §§3.4, 3.17 and EndoscopicTransferAndUnitaryTraceComparison §11.0h exist |
| §1.8 | ModularityAndLanglandsExtensions §3.33 | yes (line 1999) | yes | `ε(1/2, π × π′) = 1` for same type, any number field, `N, N′ ≥ 1` |
| §1.8 | AutomorphicLFunctionsAndLocalFactors §§AL.1.4 and AL.3.6.2 | yes (lines 862, 1746) | yes | unchanged by the diff in this folder; archimedean factors and the global Rankin–Selberg functional equation |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.8 root number of a same-type pair (README Check against §3.33) | `Δ₁₁ × Δ₁₅`, both symplectic | `I₁₁ ⊗ I₁₅ = I₂₆ + I₄`; `ε = i²⁷ · i⁵ = i³² = 1`; §3.33 gives 1 | agree | none |
| §1.8 opposite types, against §3.33's first Check | `Δ₁₇ × 1` | README: `ε(I₁₇) = i¹⁸ = −1`; supplier: weight 18, `(−1)^{18/2} = −1` | agree; §3.33 excludes the pair | none |
| §1.8 parity rule against §§3.4 and 3.17a | `1` (rank 1, `w = 0`); `Δ₁₁` (rank 2, `w = 11`); `Sym²Δ₁₁` (rank 3, `w = 22`) | `1`: even, orthogonal, §3.4 Check `N = 1` orthogonal; `Δ₁₁`: odd, symplectic, §3.4 Check `∧²π = ω_π = 1`; `Sym²Δ₁₁`: even, orthogonal, §3.17a source `Sp_{N−1} = Sp₂`, as Layer 1 Examples say | agree in the three cases | none |
| §1.8 against §3.4's "symplectic forces even `N`" | `w` odd | weights lie in `1/2 + ℤ`, none is 0, they pair as `±`, so the rank is even | consistent | none |

- Changed lines: 2 (one *Needs:* line of README §1.8); `Suggested.lean` identical to the merge base; no heading, layer or Lean declaration removed, added or restated.
- Source locator read at the changed section: CT20 §2.2 (CT20 lines 584–602): type by Arthur's classification, `L(π∞)` preserves an alternating or symmetric pairing, symplectic iff `w(π)` odd when a weight has multiplicity one. None of the seeded sample (§§1.2, 1.3, 1.5, 2.8, 3.4, 3.6, 4.1, 4.6, 4.10, 5.2, 5.4, 6.2, 6.9, 7.3, 7.4) falls in the changed or affected passages.
- Cross-roadmap citations resolved: 4 (table above), each at this head; `§3.17a` occurs 0 times in the supplier's README on `main`, 3 times at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 86 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). The Lean file is unchanged, so no signature comparison or one-tactic probe was due.
- Outside the folder: the pull request changes the 34 other roadmap folders it names and its own fingerprint-change record; nothing else.
- Pull request's text: no sentence is about this folder; "Keep the analytic pole criterion in §3.4 and state Arthur's generic-transfer characterization in §3.17a" holds at this head. The change here adds or drops no supplier, section or declaration. `metadata.toml` has `core = true`.
- Overlap facts: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.
- Filed text: none found.

Overlap check: read SiegelModularForms, OrthogonalTamagawaAndLatticeMass, HoffsteinLockhart; nothing shared (the change adds no object; the list by results and headings is empty).

Source independence: changed passages only; the changed line is a *Needs:* line with no source wording (1 passage compared with 1 source, CT20 §2.2, none shared); largest share CT20, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

Scope: mainstream mathematics — number theory (level-one automorphic forms). Headlines: Chenevier–Taïbi, Publ. Math. IHÉS 131 (2020), read in its HAL version, venue as the README gives it; Taïbi, Ann. Sci. ÉNS 50 (2017), verified on the Numdam copy; Chenevier–Lannes (arXiv; Springer, 2019). The change adds no section, target or source.

## Not verifiable

- The fingerprint report could not be made, so the kind (`editorial`) that the pull request's record gives this folder's one changed section was not checked.
- Arthur's Theorem 1.5.3, which §§3.17a and 3.33 of the supplier rest on, is not among the recorded texts; the citation was checked against the supplier's sections, not against Arthur's book.
- Böcherer (1989), Theorem 5, behind the untouched §6.12: not among the recorded texts.

## Source issues

- none

## For the human reviewers

- **Licence.** Untouched §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the 1989 paper has no recorded text.
