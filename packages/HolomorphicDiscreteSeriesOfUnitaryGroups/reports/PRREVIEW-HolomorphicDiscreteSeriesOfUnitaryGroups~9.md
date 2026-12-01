# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `c985849`, with the title and description read against this head. The folder is unchanged; the one small correction of the previous review is repaired, since the description now has a bullet naming the six suppliers this roadmap gains, and every clause of that bullet agrees with the *Needs:* lines and citations of the README. No finding and no small correction; two format notes carried over, neither blocking. The two points left for the human reviewers are unchanged.

## N01 — The overview's list of what Layer 9 cites (lines 71–73) and the section "Results taken from other roadmaps" omit DiscreteSeriesCoefficientsAndAutomorphicMetrics (§2.4a (b) for 9.3 (e), §8.3 for 9.5, §6.8 for 9.8); the second list also omits WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d) (needed by 9.9) and RowTowerAndRallisIdentities §5.2a (compared with 9.4).

## N02 — The *Needs:* line of 9.4 (line 2286) omits 5.3: its proof route writes `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which uses `c_λ(1) = 1` and `c_λ(x⁻¹) = conj c_λ(x)` (5.3 (a), (c)).

## Previous findings

The review of `c985849` had no finding (R); its small correction and format notes are accounted for here.

- C01 (suppliers in the description) — repaired: "HolomorphicDiscreteSeriesOfUnitaryGroups gains six suppliers, all on main and named on *Needs:* lines only in its Layer 9. Five are new to its text: AutomorphicFormsOnReductiveGroups (§§2.1, 2.2, 2.4, in 9.3), …".
- N01 (lists of cited roadmaps) — not repaired: the folder did not change; written again as N01.
- N02 (*Needs:* of 9.4) — not repaired: "*Needs:* 5.4, 6.1, 9.3."; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Description: "gains six suppliers … named on *Needs:* lines only in its Layer 9" | occurrences of each name in the README at the merge base and at the head | merge base: 0, 0, 0, 0, 0 for the five new ones, 13 for DiscreteSeriesCoefficients… (none on a *Needs:* line); head: *Needs:* of 9.3, 9.5, 9.8 only | agrees |
| Description: sections per supplier | *Needs:* lines 2239–2243, 2321–2323, 2444–2447, 2498–2500 | §§2.1, 2.2, 2.4; Layer 9; §2.3; §§8.3, 8.5, 8.6; §§0.5, 0.8; §2.4a (b), §8.3, §6.8; Weil §§2.2 (d), 2.4 (b), 6.2 (b), 10.3, 10.7 (d) | agrees |
| Description: paragraphs *In standard terms* of 4.1, 4.4, 7.4, 8.1, 8.6 cite the named sections | lines 1017, 1161, 1789, 1863–1865, 2055–2056 | §2.4 in 4.1; §8.5 in 4.4; §2.3 (c) in 7.4; Weil §10.3 and §10.7 (d) in 8.1 and in 8.6 | agrees |
| Description: 9.4 names AdelicUnitaryGroups… §8.5 and RowTowerAndRallisIdentities §5.2a without using either | lines 2280, 2283, 2286 | both named in the text of 9.4; *Needs:* of 9.4 is "5.4, 6.1, 9.3" | agrees |
| Description: 9.3 (e) holds for gap `h ≥ 120·n·q₀^{3/2}`, "a weaker condition" than a large gap | `n = 1`; `n = 2`; general `q₀ ≤ n/2` | `n = 1`: `0 ≤ 500`; `n = 2`, `q₀ = 1`: `240 ≤ 4000`; general: `120·n·(n/2)^{3/2} ≈ 42.4·n^{5/2} ≤ 500n³` | weaker, as stated (line 2236) |
| Description: 122 comparison sections and 243 paragraphs *In standard terms*, in 22 roadmaps | counted over the family's READMEs at this head | 122 numbered sections in the 22 last layers; 243 paragraphs opening "In standard terms."; 22 folders changed | agrees |
| Description: the `Suggested.lean` docstring names 9.3–9.5, 9.7, 9.9 as not statable; no declaration added, removed or restated | diff of the file against the merge base | 6 added lines, all in the module docstring, naming 9.3, 9.4, 9.5, 9.7, 9.9 and the missing `π_λ` | agrees |
| Headline 6.2 (a), `integral_mul_translate_eq_zero_of_idempotent_kernel` (unchanged) | elaborated signature read again | binders `G`, `μ`, `e`, `H`, `ℓ`, `D`, `f` present; conclusion `∫ e g * f (x * g) = 0` is not among the hypotheses | matches 6.2 (a) |

The rows of the previous review, of `c985849`, stand for the untouched statements.

- Source locators checked against the text: 0. The folder has no changed passage, so no target of the seeded sample (1.3, 1.4, 1.5, 2.5, 3.1, 3.3, 3.5, 3.6, 5.3, 5.5, 6.4, 8.1, 9.1, 9.6, 9.7) falls in one.
- Library declarations opened: none; the folder's text and Lean statement did not change.
- Cross-roadmap citations resolved: the six suppliers of the description's bullet and RowTowerAndRallisIdentities §5.2a exist on `main`; WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d) and AdelicUnitaryGroupsAndAlgebraicModularForms §8.5 exist at this head under the titles cited.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry` at 61:8. No declaration changed, so no tactic probe was repeated.
- Dependency check: `depcheck: 17 roadmaps, 24 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head.
- Title and description read in full against the head: the Layer 9 bullets (9.1–9.10), the supplier bullet, the sentence on the `Suggested.lean` docstrings and the SecondMomentsOfPoincareSeries 3.1 sentence (9.3 (d), (e)) agree with it; the three renamings touch no text of this folder.
- Record: 0 headings removed and 0 layer ids changed against the merge base; the pull request changes nothing outside the family's folder.

Overlap check: read DiscreteSeriesCoefficientsAndAutomorphicMetrics, ThetaKernelsForUnitaryDualPairs, BesselPoincareSeriesAndGramBounds, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, PairsOfFramesAtOnePlace, SecondMomentsOfPoincareSeries, RemainingAndMainTermsOfSecondMoments (as in the previous review; nothing changed in this folder). RowTowerAndRallisIdentities §5.2a owns the projector of an integrable discrete series in general; 9.4 (a), (b) is its case for `π_λ`, proved independently, and says so. No object has two owners.

Source independence: changed passages only; the folder has none, so 0 passages were compared with 0 sources. Largest share of pointers `[ShortProof]`, as in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`, with its formal degree and character (Harish-Chandra 1966), the cusp condition (Godement 1947; Wallach 1988) and the theta correspondence of discrete series (Li 1990); it rests on the README's Origin lines.

## Not verifiable

- The published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Weil 1965, Knapp 1986, Wallach 1988, Godement 1947, Li 1990) were not readable legally at the earlier reviews; no passage changed, and they were not sought again.

## Source issues

- none

## For the human reviewers

- Not tested: the published sources of Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Godement 1947, Li 1990, Weil 1965) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening (lines 3–6) states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
