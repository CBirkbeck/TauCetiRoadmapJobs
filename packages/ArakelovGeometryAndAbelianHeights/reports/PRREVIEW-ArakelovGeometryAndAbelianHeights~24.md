# Review of ArakelovGeometryAndAbelianHeights (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 48 lines changed since `a918dfc`. All of them lie in the two generated files `PROGRESS.md` and `STATUS.md` and arrive by the merge of `main` into the branch; at this head both files are identical to `main`, and `README.md` and `Suggested.lean` are byte for byte what the previous review read. What the new progress text says about §1.13 (Northcott for projective space as its base case, the quotient by bounded functions as the target of the Weil height class) agrees with §1.13 as the README states it. There is no finding and no small correction; three format notes, all carried, none blocking. One question remains for the human reviewers, as before.

## N01 — §1.5b, line 309, cites Roy–Thunder for the heights `H_Ξ` without a locator

DiophantineApproximationAndTranscendence §§2.5a and 2.5c cite §1, Lemma 3.1 and Propositions 4.1–4.2 of the same paper for the same heights; those locators would do here.

## N02 — §5.3, line 2006, calls the extension `ω_G`, while the same sentence writes the extended Hodge line as `ω̄_G`

One notation would do.

## N03 — The first Check of §5.10, line 2224, gives "No power of it is principal" as the reason §5.8 does not apply

§5.8 also covers the powers `M^{⊗r²}` of a principal line `M`, so the reason that closes the argument is that no power of `L` is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a square `k^{2g} = k⁴`. The conclusion stands; the wording could say this.

## Previous findings

The previous report, of `a918dfc`, had no finding (no R-numbered remark) and no small correction. Its format notes:

- N01 (Roy–Thunder without a locator) — not repaired: line 309 unchanged; written again.
- N02 (`ω_G` beside `ω̄_G`) — not repaired: line 2006 unchanged; written again.
- N03 (the reason given in the first Check of §5.10) — not repaired: line 2224 unchanged; written again.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.13, projective-space finiteness (the statement the new `STATUS.md` and `PROGRESS.md` text cites as "the projective base case of §1.13") | `ℙ¹(ℚ)`, `D = 1`, multiplicative height `≤ 2`; no degree bound, `[1:ζ_n]` | coprime `(a,b)` with `max(|a|,|b|) ≤ 2` up to sign: 4 of height 1, 4 of height 2, so 8 points; `[1:ζ_n]` all of height 1, infinitely many, as the second Check of §1.13 says | agrees; the degree bound is in both the README and the generated text |
| §1.13, target of the Weil height class (generated text: "real functions modulo bounded ones") | `O(1)` on `ℙ¹`, metric scaled by `e^{−c}` | representative changes by the constant `c`, class unchanged (third Check of §1.13); README's signature is the quotient of functions `X(ℚ̄) → ℝ` by bounded ones | agrees |
| Description: "it loses or renumbers no section" | the folder against `main` at this head | 0 headings removed, 25 added; README diff against `a918dfc` empty | holds |
| `Suggested.lean` | elaboration at the pins | 0 declarations, no `set_option`; exit 0, no output; identical to `a918dfc` | holds |

The rows for every other statement stand as in the previous review, of `a918dfc`.

- Change since `a918dfc`: `PROGRESS.md` (+5) and `STATUS.md` (+17, −26), both generated and identical to `main` at this head; `README.md` and `Suggested.lean` unchanged (empty diff). No statement, no `*Needs:*` line and no supplier citation changed, so there is no table of supplier citations of changed sections to give.
- Source locators checked against the text: 0 new (no source-cited passage changed); the seeded sections all lie in untouched text and stand as previously reviewed.
- Library declarations opened at the pin: `TauCeti.finite_setOf_absMulHeight₁_le` (`TauCeti/NumberTheory/Height/Absolute.lean`) and `TauCeti.absoluteProjectiveTupleHeight_comp` (used in `TauCeti/NumberTheory/Height/Kronecker.lean`), the two names §1.13 gives, exist. The declarations the new progress text links (`TauCeti.finite_setOf_absoluteProjectiveTupleHeight_le`, `TauCeti.HeightClass`) are not in the pinned Tau Ceti (the lake manifest is unchanged since `a918dfc`), so §1.13 owes no `*In Tau Ceti:*` line for them yet.
- Cross-roadmap citations: the merge changed supplier READMEs on `main` (SchemeAndStackFoundations retitles its §§1.2 and 1.17 and adds §1.14a; PELModuli, AbelianSchemesAndArithmeticModuli, ComplexComparisonPartII, ComplexKahlerGeometry gain text). This README cites neither SchemeAndStackFoundations §1.2 nor §1.17, and every cross-roadmap citation of the README resolves on `main` or at an open head (0 found nowhere).
- Description against the head: its sentences on this folder (the sections gained, "it loses or renumbers no section", the suppliers gained) hold; the generated files come from `main` and are no change of this pull request.
- Automatic checks: every check passed. The dependency check prints `depcheck: 29 roadmaps, 130 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, no output.
- Overlaps: one other open pull request changes this roadmap (a meta change marking core roadmaps) and merges cleanly with this one; no cited id is dropped, no id of this roadmap is dropped.

Overlap check: read RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeightsPartII and FaltingsFinitenessAndIsogenyTheoremsPartII; ownership stands as in the previous review (§§3.7 and 5.10 owned here and cited by FaltingsFinitenessAndIsogenyTheoremsPartII; the bound for `μ̂_max(SymⁿĒ)` owned by SlopesOfHermitianVectorBundles §4.5); the change touches no owned object; nothing else shared.

Source independence: changed passages only; the 48 changed lines are generated progress text citing no source, so 0 passages were compared with 0 sources. Largest share Gaudron2008, 42 of the 105 named locators of the pull request's added text, as before. The change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 1A–1B are Bost's slope method (Bost 1996; Bost 2001), used in the period and isogeny theorems of Bost and of Gaudron–Rémond (2014) that FaltingsFinitenessAndIsogenyTheoremsPartII consumes; §§5.1a–5.1d are Mumford's good metrics (1977), behind the modular height of Layer 5. Rests on the README's Downstream consumers paragraph and Bost1996 Appendice A.

## Not verifiable

- Roy–Thunder (J. reine angew. Math. 476, De Gruyter, paywalled): cited in §1.5b without a locator (N01); not opened.
- The two items of the previous report on Bost1996 (displays dropped by the text extraction; the isometric action of `K(L)` in bad reduction, referred by Bost to another paper) concern untouched text and stand as stated there.

## Source issues

- none

## For the human reviewers

- RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles states §§1.5a–1.6a and 1A.1–1A.5 of this roadmap again, labelled "Corollary of: ArakelovGeometryAndAbelianHeights", under the convention the description proposes.
- The two recorded decisions (the move out of GeneralizedRiemannHypothesisFromWindowBounds; family sections moved to general roadmaps) concern removals from other folders; this folder removes nothing, so neither had to be applied here.
- Every line changed in this folder since the last review is generated text of `main` (`PROGRESS.md`, `STATUS.md`) brought in by a merge; the pull request's own change to the folder is unchanged.
