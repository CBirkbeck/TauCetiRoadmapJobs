# Review of CyclotomicClassGroupsAndStickelberger (pull request #4656 at 97abea8)

**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `dbc05b1`. Accepted: the three changed lines add ModularCurves 0.10 to two sentences of §4.4 and to the supplier contract, they are the text of main brought in by the merge, and 0.10 states exactly the quotient they cite it for; the six citations of PadicPeriodRings still point to §1.9 and §2.8, which state what is cited. There are no findings; one small correction is carried from the previous review (the contract's split between a finite-base §1.9 and a general-base §2.8), and no format notes. Nothing is left for a human to decide beyond the usual approval.

## C01 — The contract paragraph still says that PadicPeriodRings §1.9 is the finite-base case and §2.8 the general-base one, a division the supplier does not have

A reader who follows the contract to find the general-base `H⁰`/`H¹` statements is sent past the section that proves them. In "From PadicPeriodRings" (line 1291) the README says "PadicPeriodRings §1.9 supplies `tateSen_H0` and `tateSen_H1` for finite extensions of ℚ_p … Its §2.8 supplies their general-base versions", and in §4.4 (line 834) "for finite L/ℚ_p its names are `tateSen_H0` and `tateSen_H1`". At this head PadicPeriodRings §1.9 opens "For `K` of the Conventions" (any complete discretely valued field of mixed characteristic with perfect residue field) and proves both statements at that generality; §2.8 says that "the new assertion here is the character criterion". Both README sentences remain true (a finite extension of ℚ_p is such a K, and §2.8 still lists both statements and both names), so no citation is broken and nothing §4.4 uses changes.

The smallest change: in line 1291, "PadicPeriodRings §1.9 supplies `tateSen_H0` and `tateSen_H1` for complete mixed-characteristic discretely valued fields with perfect residue field, in particular finite extensions of ℚ_p: … Its §2.8 supplies `tateSen_character` …"; in line 834, drop "for finite L/ℚ_p" before "its names are".

## Previous findings

The previous report (of `dbc05b1`) had no findings. Its one small correction, C01, is not repaired (lines 834 and 1291 are unchanged) and is written again above; it does not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4 (lines 790, 812) and contract (line 1317): the finite flat fppf quotient is "ModularCurves Layers 0C and 0.10" | G=μ_(p²) ⊇ C=μ_p over ℤ_p; G=𝔾_m ⊇ μ_p over 𝔽_p (supplier's Check) | Supplier 0.10: quotient by closed finite locally free C, exact fppf sequence, affine G representable. μ_(p²)/μ_p=μ_p via t↦t^p, rank p²/p=p on both fibres; 𝔾_m/μ_p≅𝔾_m, degree p | agree | none |
| Same lines: the labels 0B, 0C, 7E PD-2 still resolve in ModularCurves | 0B, 0C, 7E | ModularCurves keeps a table of former labels: 0B → 0.2 (finite locally free groups, Cartier duality), 0C → 0.3 (finite quotients and torsors), 7E → 7.1 (PD-1 to PD-3); PD-2 is the connected–étale sequence over a henselian local ring | resolve | none |
| §4.4 Check (line 814): closures of trivial and full generic subgroups; graph of ℤ/p≅μ_p over ℤ_p[ζ_p] | H=1, H=G_L; graph in (ℤ/p×μ_p)_L, order p in a group of order p² | Closure of 1 is the unit section (rank 1), of G_L is G (rank p²); graph closure is torsion-free hence flat of rank p, quotient rank p²/p=p, as 0.10 requires of a finite locally free subgroup | agree | none |
| Contract (line 1291): §1.9 gives `tateSen_H0`, `tateSen_H1` "for finite extensions of ℚ_p"; §2.8 the general base | K=ℚ₃; K=Frac W(𝔽_p(s)^perf) | Supplier §1.9: both K covered; §2.8 items 1–2 both K, item 3 the character criterion. README: §1.9 finite only | true, narrower than the supplier | C01 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `dbc05b1`.

- Folder diff since `dbc05b1`: 3 lines of `README.md` replaced (790, 812, 1317), each adding ModularCurves 0.10; all three are identical to main. Against the merge base `0898baf` the folder differs in 6 lines, all citations of PadicPeriodRings (old §1.4 → §1.9, old §2 → §2.8); 0 headings, 0 layers, 0 Lean declarations changed.
- Cross-roadmap citations resolved: ModularCurves "0.10 Quotients by finite locally free subgroups" (heading and statement read; the folder is the same as on main) and its table of former labels for 0B, 0C and 7E; the 6 citations of PadicPeriodRings against §1.9 and §2.8 at this head (PadicPeriodRings changed since `dbc05b1` only in a proof route of its §7.2).
- Supplier declarations opened: `tateSen_H0`, `tateSen_H1`, `tateSen_character` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head.
- Source locators: 1 re-read. The changed paragraph of the sampled §4.4 cites Raynaud §2.1, pp.259–260: the article's contents list 2.1 (schematic closure) at p.259 and 2.2 at p.260, and §2.1 defines the closure and its flatness over R (raynaud lines 90–91, 675–684). The other sampled sections lie in unchanged text.
- Changes of the pull request outside this folder: none outside the roadmap folders the pull request owns (the listing command prints nothing).
- Dependency check: `depcheck: 47 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean`: exit 0, 21 `sorry` warnings, nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated. The automatic checks all passed.
- Pull request text, read against the head: "The branch includes current upstream `main` at `0898baf`" is the merge base; the correspondence table (old §1.4 → §1.9; old §2, character criterion → §2.8) agrees with the six replaced lines; the folder has no removed section, declaration or supplier that the text would have to state. No sentence is contradicted by this folder.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared (no ownership moves; the one other open pull request that changes this folder merges cleanly with this one).

Source independence: changed passages only; 3 changed sentences compared with 1 source (raynaud §2.1), none shared (the change is three supplier citations); largest share sharifi, about 37 of roughly 100 locators by a text count; contents not compared (no layer added, removed or reordered); Tate 1967 could not be read.

Research link: the README's purpose is Stickelberger's theorem, the Herbrand–Ribet theorem (Ribet 1976, Theorems 1.1 and 1.3) and the vanishing of the ω⁻¹ component of the class group of ℚ(ζ_(p^r)); §4.4's local input is Tate's Hodge–Tate decomposition (Tate 1967) and Conrad's Appendix B. Rests on the README's summary and references.

## Not verifiable

- Tate, "p-Divisible Groups" (1967), §1.4, pp.159–160, cited in the changed paragraph of §4.4, and §3 Theorems 1–2 and §4.1 Theorem 3, Corollary 2, cited beside the PadicPeriodRings citations: paywalled and recorded as uncertified.
- The description's counts for the whole pull request (1,001 roadmaps validated, 2,381 external citations resolved): not recomputed; they are not statements about this folder.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on PadicPeriodRings' new layer and section numbers was applied: this folder's six citations were checked by subject against the new §1.9 and §2.8, and the pull request changes nothing in this folder beyond them.
