# Review of GaussManinAndKatzPCurvature (pull request #7019 at 2793730)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `635f4b1`, and this round reads the pull request's title and description against the head. They agree with it: the row for this roadmap describes the 6-line change exactly, the count of fifteen changed READMEs is right, and the folder the description lists as left out is no longer changed by the branch. The dependency check and the elaboration pass. Accepted, with one small correction (carried from the previous review, in text this change rewrites, not yet applied) and no format notes, none blocking; nothing is left for the human reviewers.

## C01 — The *Needs* line of §0.1, which this change rewrites, leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

An implementer of §0.1 who follows its *Needs* line would build the sheaves `Ω^q_{X/S}` again from Mathlib's module-level `exteriorPower`, although the sheaf-level construction is in the library. The line reads "Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21" (lines 180–181). At the pin, `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean` declares, for a scheme over `Spec R`, `TauCeti.AlgebraicGeometry.differentialForms` (the sheaf `Ω^p_{X/R}` in `X.Modules`), `FiniteLocallyFreeSheaf.rank_differentialForms_apply` (rank `n.choose p` in relative dimension `n`), `isZero_differentialForms` (zero for `p > n`) and `differentialFormsBaseChangeIso` (base change along `R → S`): §0.1(2)'s sheaves and three of its API bullets in the case `S = Spec R`, without the differential.

The smallest repair: append to the line "Tau Ceti `TauCeti.AlgebraicGeometry.differentialForms`, `differentialFormsBaseChangeIso`, `isZero_differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply` (the case `S = Spec R`)".

## Previous findings

The previous review, of `635f4b1`, had no finding. Its one small correction, C01 (the *Needs* line of §0.1 omits the pinned Tau Ceti sheaves of `p`-forms): not repaired. Lines 180–181 still read "*Needs:* Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21." It is raised again as C01 above and does not block.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.1(3) through SchemeAndStackFoundations §2.18 (the citation the pull request adds to §4.1) | `π: ℙ¹_S → S`, `g: Spec κ(𝔭) → S`, `E = Ω¹` | `Lg^*Rπ_*Ω¹ = κ[−1]`; on the fibre `H⁰(ℙ¹_κ, Ω¹) = 0`, `H¹ = κ`, so `Rπ'_*Ω¹ = κ[−1]` | agree | none |
| same, negative control | `f = g: Spec 𝔽_p → Spec ℤ` | `H^{−1}(Lg^*Rf_*𝒪) = Tor_1^ℤ(𝔽_p, 𝔽_p) = 𝔽_p`; `Rf'_*𝒪` has `H^{−1} = 0` | Tor-independence needed; flatness of `π` gives it | none |
| Description row: "§2.18 moves from the *Needs* line of §0.1 … to that of §4.1, where the supplier contract places it" | the diff against the merge base `cb36662`; the contract paragraph for SchemeAndStackFoundations | "; SchemeAndStackFoundations §2.18" removed at line 181; "2.18" inserted between "2.6" and "4.9" at line 738; the contract assigns §2.18 the projection formula and Tor-independent base change, and names §4.1 as the user | agree; 3 insertions, 3 deletions, no statement changed | none |
| Description: "in the 15 changed READMEs", "The two `Suggested.lean` edits are inside docstrings", SolvingPolynomialEquationsByRadicals "left out" | the diff of the branch against `main` | 17 files: 15 READMEs and 2 `Suggested.lean` (each edit inside a docstring); no file of SolvingPolynomialEquationsByRadicals | agree | none |
| §0.1 *Needs* line against the pinned Tau Ceti | `differentialForms` and its lemmas | over `Spec R`: `Ω^p_{X/R}`, rank `n.choose p`, zero for `p > n`, base change | library input not cited | C01 |

The rows for the untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.1 | SchemeAndStackFoundations §2.18 | yes, on `main` | yes: `torIndependent_baseChange` and `projectionFormula` | resolved again at this round's `main` |

- Source locators checked against the text: 0 this round; the folder did not change and the changed passages of the pull request are two *Needs* lines without a source locator.
- Library declarations opened at the pin: `differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms`, `differentialFormsBaseChangeIso` in `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`.
- Cross-roadmap citations resolved: 1 this round (table above); the other 12 of the two rewritten lines stand as in the previous review.
- Dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` (unchanged by this pull request) elaborates with no message, exit 0. It declares nothing; its docstring names the headlines as not statable.
- Record: no layer, heading or Lean declaration removed, retitled or added against the merge base; `main` has not changed the folder since the merge base.
- Changes outside the folder: only the fourteen other folders the pull request owns.
- Title and description against this head: the title's "fifteen roadmaps" matches the fifteen changed READMEs; the row for this roadmap matches the diff; no sentence is contradicted and no change to this folder is left unstated.

Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII. Affine `p`-curvature is PCurvature's and is cited here; affine connection carriers are CrystallineCohomology's and are cited; the characteristic-zero Gauss–Manin interface is ComplexComparisonPartII §C5.2's, and `relativeHodgeBundles` is its §C5.3's and is cited. Nothing new is shared.

Source independence: changed passages only. The folder has no changed passage since `635f4b1`, and the 2 passages the pull request changes (two *Needs* lines) hold only roadmap names and section numbers, so no source wording can be shared; largest share of the locators Kat72, 69 of 128. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. Layer 4 carries Katz 1970's nilpotence bound (Corollary 7.5). This rests on the README and its sources.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Katz's formula; Katz, Publ. Math. IHÉS 39 (1970), the nilpotence bound; Katz–Oda, J. Math. Kyoto Univ. 8 (1968), Gauss–Manin. Kat70's venue was read from its Numdam header; Kat72's and KO68's from DOI registry metadata.

## Not verifiable

- No source locator was reopened: the folder did not change, and the text of Kat72 is behind a paywall.

Automatic checks set aside as false positives: the 466 reports of TeX-style subscripts and superscripts outside code all lie inside inline code spans that wrap over a line end.

## Source issues

- none

## For the human reviewers

- none
