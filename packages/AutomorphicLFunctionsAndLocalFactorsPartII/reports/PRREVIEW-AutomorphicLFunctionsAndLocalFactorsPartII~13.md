# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `49e29ba`: the folder is as the previous review accepted it, and this round read the pull request's title and description against this head. What they say of this folder is right: the new §10.8 with its sources (HEN02 §1.9, JL18, CHEN06), the new supplier SmoothRepresentationsOfLocalGroupsPartII, the overlap with LocalFactorsOfTwistsAndTypes §6.4, and the counts of files and new units. No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem stays on record as a deferred finding; nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators in the README. Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8, local converse theorem for generic `GL_n` (the statement the description's Sources and Overlap notes describe), case `n = 1` | `μ = 1`; `μ` unramified nontrivial; `μ` ramified; at `s = 0` | `γ(s,μ,ψ) = ε·(1 − μ(ϖ)q^(−s))/(1 − μ(ϖ)⁻¹q^(s−1))`: `μ = 1` gives `0/(1 − q⁻¹) = 0`; `μ ≠ 1` unramified gives numerator `1 − μ(ϖ) ≠ 0`; ramified gives `ε`, no zero | `γ(s,1,ψ)` alone vanishes at 0, so `μ = 1`, as the route and the `GL₁` Check say | none |
| §10.8, genericity hypothesis (`GL₂` Check) | trivial and Steinberg representations of `GL₂(F)` | both have supercuspidal support `{ν^(1/2), ν^(−1/2)}`; by the product formula of §10.29 both have `γ(s,·×χ,ψ) = γ(s+½,χ,ψ)γ(s−½,χ,ψ)`; only Steinberg is generic | not isomorphic with equal factors: the hypothesis is needed, and the description's "generic" is right | none |

The rows for the untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.8 *Needs:* and supplier contracts (unchanged; the description names the supplier as cited here for the first time) | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes: "3.7 Rodier's heredity of genericity (*rodier-heredity*)" on `main` | yes: equal dimensions of Whittaker functionals for `i_P σ` and `σ`, one generic subquotient | the README on `main` does not name this roadmap (0 occurrences), so "for the first time" is right |
| description, Overlap note | LocalFactorsOfTwistsAndTypes §6.4 | yes, at this head | yes: `n ≥ 2`, equal central characters, every nonarchimedean `F`, half range `r ≤ ⌊n/2⌋`; it does not cite §10.8 | the note describes both statements correctly; D01 stands |

- Changed lines in the folder since `49e29ba`: 0. Folder against `main`: `README.md` alone, 34 insertions and 7 deletions; headings added: §10.8 and "From TauCetiRoadmap.SmoothRepresentationsOfLocalGroupsPartII"; none removed; no Lean declaration added or removed; 11 layers at the merge base, none removed or retitled.
- Pull request's text against this head (the full description, not only its opening part). Title: 113 = 95 citations + 18 declarations closed by the consumer, as the description states. "README files (51) and seven Lean files": the change is 58 files, 51 `README.md` and 7 `Suggested.lean`, in 51 folders, nothing outside `TauCetiRoadmap/`. "85 new units in 26 supplier roadmaps": the New units table has 26 rows and its identifiers count to 85, with the row "AutomorphicLFunctionsAndLocalFactorsPartII | §10.8". Sources note: §10.8 cites HEN02 §1.9 for the statement, JL18 for the route when `n ≥ 2`, JL18 Lemmas 3.2–3.3 from CHEN06 Lemma 3.1 and Proposition 3.1, CHEN06 by locator alone; the README's §10.8 and References say the same. Overlap note: as in the table above; Scope and ownership names §10.8. The summary block that the brief mentions is absent from the description; the generated blocks present are the dependency and merge-order blocks, outside this check.
- Files changed outside the folder since `49e29ba` (six READMEs of the pull request's other folders): no heading added or removed in the five that this roadmap cites or neighbours; the ids this README cites there still stand (GL2AutomorphicRepresentationsAndTransfer R16.1.8; AutomorphicSpectralTheory §§2.1–2.6, the changed lines lie in its Layers 1 and 6).
- Source locators checked against the text: 0; no passage changed, and the seeded targets lie in untouched text.
- Cross-roadmap citations resolved: 4 (SmoothRepresentationsOfLocalGroupsPartII §3.7 on `main`; LocalFactorsOfTwistsAndTypes §6.4; GL2AutomorphicRepresentationsAndTransfer R16.1.8; AutomorphicSpectralTheory Layer 2 headings).
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no owned object changed); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Two other open pull requests change this folder and merge cleanly with this one. Ids this pull request adds to other suppliers that other open pull requests add too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4): the second to merge renumbers its addition and its citations; none is in this folder. No id this README cites is dropped by an open pull request.

Source independence: 0 passages compared, changed passages only, with 0 sources: the folder did not change; none shared. Largest share CFK, as in the previous review. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; nothing changed that cites them.
- The description's statements about the other folders (among them "Citations in 27 consumer roadmaps" and the per-roadmap paragraphs): read only for the counts above and for what bears on this folder; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
