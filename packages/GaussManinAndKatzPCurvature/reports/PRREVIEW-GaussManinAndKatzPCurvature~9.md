# Review of GaussManinAndKatzPCurvature (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `9d49247`, and this round reads the pull request's title and description against the head. They agree with it: the row for this roadmap describes its 6-line change exactly, fifteen READMEs and three `Suggested.lean` files are changed as the text says, and the PCurvature sections this roadmap cites (§§0.3, 1.1–1.5, 2.0–2.2), two of which the pull request rewrote since, still state what is used here. The dependency check, the section check and the elaboration pass. Accepted, with one small correction (carried from the previous reviews, not yet applied) and no format notes, none blocking; nothing is left for the human reviewers.

## C01 — The *Needs* line of §0.1, which this pull request rewrites, leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

An implementer of §0.1 who follows its *Needs* line would build the sheaves `Ω^q_{X/S}` again from Mathlib's module-level `exteriorPower`, although the sheaf-level construction is in the library. The line reads "Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21" (lines 180–181). At the pin, `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean` declares, for a scheme over `Spec R`, `TauCeti.AlgebraicGeometry.differentialForms` (the sheaf `Ω^p_{X/R}` in `X.Modules`), `FiniteLocallyFreeSheaf.rank_differentialForms_apply` (rank `n.choose p` in relative dimension `n`), `isZero_differentialForms` (zero for `p > n`) and `differentialFormsBaseChangeIso` (base change along `R → S`): §0.1(2)'s sheaves and three of its API bullets in the case `S = Spec R`, without the differential.

The smallest repair: append to the line "Tau Ceti `TauCeti.AlgebraicGeometry.differentialForms`, `differentialFormsBaseChangeIso`, `isZero_differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply` (the case `S = Spec R`)".

## Previous findings

The previous review, of `9d49247`, had no finding. Its one small correction, C01 (the *Needs* line of §0.1 omits the pinned Tau Ceti sheaves of `p`-forms): not repaired. Lines 180–181 still read "*Needs:* Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21." It is raised again as C01 above and does not block.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.2 through PCurvature §§2.0–2.2 (rewritten in this pull request since `9d49247`): `ψ = 0` iff horizontal sections span | `A = 𝔽_p[x]`, `M = A`, `∇ = d` | `ψ(d/dx) = (d/dx)^p = 0`; `M^∇ = 𝔽_p[x^p] = A′`; `A ⊗_{A′} A′ → A` bijective | agree | none |
| same, negative control | `∇ = d + dx` on `A = 𝔽_p[x]` | `ψ(d/dx) = D^{p−1}(1) + 1^p = 1 ≠ 0`; `f′ = −f` forces `f = 0` by degree, so the span is `0 ≠ A` | agree, both sides fail | none |
| PCurvature §2.0: horizontal sections are an `A′`-submodule, not an `A`-submodule | `a′ = x^p`, `a = x`, `m = 1`, `∇ = d` | `∇(x^p·1) = p x^{p−1}dx = 0`; `∇(x·1) = dx ≠ 0` | agree | none |
| Description row: "§2.18 moves from the *Needs* line of §0.1 … to that of §4.1, where the supplier contract places it" | the folder's diff against the merge base `cb36662` | "; SchemeAndStackFoundations §2.18" removed at line 181; "2.18" inserted between "2.6" and "4.9" at line 738; 3 insertions, 3 deletions | agree; no statement changed | none |
| Title "fifteen roadmaps"; description "the 15 changed READMEs", `Suggested.lean` edits of three roadmaps | the branch's diff against its merge base | 18 files: 15 READMEs and 3 `Suggested.lean` (GraphDirectedSystemsAndSchiefsTheorem, PCurvature, PolynomialsOverFiniteFields); 15 table rows | agree | none |
| §0.1 *Needs* line against the pinned Tau Ceti | `differentialForms` and its lemmas | over `Spec R`: `Ω^p_{X/R}`, rank `n.choose p`, zero for `p > n`, base change | library input not cited | C01 |

The rows for the untouched statements stand as in the previous review, of `9d49247`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | PCurvature §§1.1–1.3, 2.0–2.2 | yes, at this head (headings 1.1, 1.2, 1.3, 2.0, 2.1, 2.2) | yes: affine `p`-curvature and its laws, the Frobenius image, Cartier descent, the span criterion; hypotheses unchanged (smooth, characteristic `p`, flat) | §§2.0–2.2 were reworded since `9d49247` (names added, statements kept) |
| §4.1 | SchemeAndStackFoundations §2.18 | yes, on `main` | yes: Tor-independent base change and the projection formula | as in the previous review |

- Source locators checked against the text: 0 this round; the folder did not change and the pull request's changed passages of this folder are two *Needs* lines without a source locator.
- Library declarations opened at the pin: `differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms`, `differentialFormsBaseChangeIso` in `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`.
- Cross-roadmap citations resolved: 2 this round (table above); every PCurvature id this README cites (§§0.3, 1.1–1.5, 2.0–2.2) is a heading of PCurvature at this head.
- Dependency check: `depcheck: 51 roadmaps, 180 edges, 0 problem(s)`; no upward or cyclic edge.
- Section check: `sections: 0 finding(s) against cb366628780b`.
- Elaboration: `Suggested.lean` (unchanged by this pull request) elaborates with no message, exit 0. It declares nothing; its docstring names the headlines as not statable.
- Record: no layer, heading or Lean declaration removed, retitled or added against the merge base; a trial merge with `main` is clean.
- Changes outside the folder: only the fourteen other folders the pull request owns; since `9d49247` only `TauCetiRoadmap/PCurvature/README.md` and `TauCetiRoadmap/PCurvature/Suggested.lean`.

Overlap check: read PCurvature, CrystallineCohomology, DerivedDeRhamCohomology. Affine `p`-curvature and Cartier descent are PCurvature's and are cited here; affine connection carriers are CrystallineCohomology's and are cited; the de Rham complex and the Cartier isomorphism of a smooth algebra are DerivedDeRhamCohomology's and are cited. Nothing new is shared.

Source independence: changed passages only. The folder has no changed passage since `9d49247`, and the 2 passages the pull request changes (two *Needs* lines) hold only roadmap names and section numbers, so no source wording can be shared; largest share of the locators Kat72, 69 of 128. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. Layer 4 carries Katz 1970's nilpotence bound (Corollary 7.5). This rests on the README and its sources.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Katz's formula; Katz, Publ. Math. IHÉS 39 (1970), the nilpotence bound; Katz–Oda, J. Math. Kyoto Univ. 8 (1968), Gauss–Manin. Kat70's venue was read from its Numdam header; Kat72's and KO68's from DOI registry metadata.

## Not verifiable

- No source locator was reopened: the folder did not change, and the text of Kat72 is behind a paywall.

Automatic checks set aside as false positives: the 466 reports of TeX-style subscripts and superscripts outside code all lie inside inline code spans that wrap over a line end.

## Source issues

- none

## For the human reviewers

- none
