# Review of ConjugateFunctionAndFiniteHilbertTransform (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is byte-identical to the one read at `9d49247`, so this round read the pull request's title and description against the head. The folder's one change against `main`, the contract entry for HilbertTransformOnTheLine §1.3 recording `Lᵖ` convergence of the line truncations, still matches that section on main and the route of 1.3, and the title and description, including the PCurvature row and the "Checks run" sentence rewritten since, are true of this head. No findings, small corrections or format notes. King, Grafakos and Pichorides could not be read legally; that is left to the human reviewers.

## Previous findings

The previous review (of `9d49247`) had no finding, small correction or format note. The two commits since change PCurvature only (its README and its `Suggested.lean`); this folder's two files are unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Contract entry for HilbertTransformOnTheLine §1.3 (the pull request's one change in the folder; cited by the route of 1.3) | `f = 1_{[0,1]}`, `p = 2`, `ε = 0.001`; `p = 3`, `ε = 0.01` | `H f − H_ε f = π⁻¹ log(dist/ε)` within `ε` of an end point, else `0`; `‖·‖₂ = √(8ε)/π = 0.028471`; `‖·‖₃ = (24ε/π³)^{1/3} = 0.1978` → 0 | the entry and the supplier's item agree on the instance | none |
| Same entry at the excluded exponent `p = 1` | same `f` | `H f(x) = π⁻¹ log|x/(x−1)| ~ 1/(πx)` at infinity: not integrable | the range `1 < p < ∞` of the entry is needed | none |

The diff since `9d49247` changes no statement; the rows for the untouched statements stand as in the previous review, of `9d49247`.

Supplier citations of the changed section (changed against `main`; nothing changed since `9d49247`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From HilbertTransformOnTheLine (the §1.3 entry) | HilbertTransformOnTheLine §1.3 | yes, on main | yes | its item "`Lᵖ`, `1 < p < ∞`": the truncations converge in `Lᵖ` and almost everywhere, and the limit lies in `Lᵖ` |
| 1.3, M. Riesz route (untouched; relies on the entry) | HilbertTransformOnTheLine §1.3 | yes, on main | yes | same item |

- Title and description read against this head (the description as it stands on the pull request, whose head is this one, and which is the text quoted to this review in full): 15 roadmap folders change against `main`, in 15 READMEs and 3 `Suggested.lean` files, as the title ("fifteen roadmaps": fourteen from their own last reviews and PolynomialsOverFiniteFields), the table's 15 rows and the "Checks run" paragraph say. The row for this roadmap describes its one changed line; "Nothing here changes what a target states" holds for this folder (0 headings and 0 declarations changed); the description says the roadmaps are on `main` and revised.
- The parts rewritten since `9d49247`, checked against the diffs: the PCurvature row (Cartier descent 2.1 as `cartier_descent` and the span criterion of 2.2 as `pCurvature_eq_zero_iff_span` on `TauCeti.ModuleConnection`, with `horizontalSections` of 2.0; the README names the three and lists the carrier among its Tau Ceti suppliers; the docstring's list of what 1.3, 1.5 and the equivalence of 2.1 lack; 2.0 and the SchemeAndStackFoundations contract entry cite *finrank_relativeFrobenius_of_smooth*) and the "Checks run" sentence (PCurvature's `Suggested.lean` removes the seven theorems, three definitions and one instance the row names, adds three declarations and two imports, and changes no remaining declaration; the one changed line of PolynomialsOverFiniteFields' `Suggested.lean` is in a docstring). Nothing to correct.
- Dependency check output: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read StieltjesTransform, RadonTransform, FourierTransformPositivityInversionAndClassicalPairs, HilbertTransformOnTheLine, TemperedDistributionsHomogeneousAndPrincipalValue (scopes as read in the earlier reviews; the overlap facts list no pull request changing this roadmap, no dropped id and no second copy); nothing shared. The line Hilbert transform is owned by HilbertTransformOnTheLine and cited here.
- Record check: README at the merge base against this head: 4 layers and all items kept, no heading changed; `Suggested.lean` unchanged.
- Elaboration at this head: `Suggested.lean` elaborates with 29 `sorry` warnings, no other warning and no error; no `set_option`, no sorry'd data. Signatures not rechecked with `#check`: the file is byte-identical to the one checked earlier.
- Automatic checks: all passed at this head. The files the pull request changes outside this folder all lie in the fourteen other roadmap folders it names as its own.
- Source independence: changed passages only; the diff since `9d49247` is empty, so 0 passages compared with 0 sources this round (King, Grafakos, Pichorides not readable); largest share King, as counted earlier 49 of 72 mentions of a source; contents not compared (King's table of contents not read; no layer added, removed or reordered).
- Research link: Layer 1 is M. Riesz's theorem on the circle with Pichorides' sharp constant (Pichorides 1972), the basis of `Lᵖ` convergence of Fourier series; Layer 4 is Tricomi's inversion of the airfoil equation (King 2009), used for Cauchy-kernel singular integral equations. Rests on the README's references and downstream-consumers section.
- Scope: mainstream mathematics — King, *Hilbert Transforms* (Cambridge University Press, 2009); Grafakos, *Classical Fourier Analysis*, 3rd ed. (Springer, 2014); Pichorides, *Studia Math.* 44 (1972), 165–179; venues as verified by an earlier review (publisher and journal landing pages), repeated since the change adds no section, target or source.

## Not verifiable

- King, *Hilbert Transforms*, vols. 1–2: the seeded sample's locators in 1.1–1.3, 2.1–2.2, 3.1–3.2, 4.1–4.2. Paywalled at the publisher; no open copy.
- Grafakos, *Classical Fourier Analysis*, 3rd ed.: the locators in 1.1–1.3 and 2.1. Paywalled at the publisher.
- Pichorides 1972, *Studia Math.* 44: the bound of 1.3. The journal's host is in no licence class the sources service reads.

## Source issues

- none

## For the human reviewers

- Not tested: King's *Hilbert Transforms* carries most of the README's source locators and could not be read. Wording and arrangement were not compared with it, and no locator was checked.
- Licence: the README's "Prior formalization" section credits lean-SFIT and lean-DLMF. Neither repository nor its licence was read.
