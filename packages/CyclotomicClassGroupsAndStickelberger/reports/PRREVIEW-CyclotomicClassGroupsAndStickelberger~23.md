# Review of CyclotomicClassGroupsAndStickelberger (pull request #4656 at cfef960)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `97abea8`. Accepted: the two replaced sentences (in §4.4 and in "From PadicPeriodRings") now give PadicPeriodRings §1.9 the generality that section has, complete mixed-characteristic discretely valued fields with perfect residue field, and leave §2.8 the character criterion, which is what the supplier's README and Lean statements say at this head. There are no findings, no small corrections and no format notes. Nothing is left for a human to decide beyond the usual approval.

## Previous findings

The previous report (of `97abea8`) had no findings. Its one small correction:

- C01 — repaired: "PadicPeriodRings §1.9 supplies `tateSen_H0` and `tateSen_H1` for complete mixed-characteristic discretely valued fields with perfect residue field, in particular finite extensions of ℚ_p"; §4.4 now reads "its names are `tateSen_H0` and `tateSen_H1`". The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract (line 1291): §1.9 supplies `tateSen_H0`, `tateSen_H1` for complete mixed-characteristic DVFs with perfect residue field | K=ℚ₃; K=Frac W(𝔽_p(s)^perf); K=Frac W(𝔽̄_p) | Supplier §1.9 "For `K` of the Conventions": all three covered. Lean variables: complete, DVR, `CharP` residue p, `PerfectRing`; no finiteness. README now the same class | agree | none |
| Same sentence: nonzero twists vanish, untwisted H¹ one-dimensional | L=ℚ₃, i=0 and i=1 | Supplier: (H⁰,H¹)=(K, K·log χ) at i=0, (0,0) at i≠0. README Check of §4.4: dimensions (1,1) and (0,0) | agree | none |
| Contract: §2.8 supplies `tateSen_character`, finite or virtually ℤ_p image; infinite inertia image gives zero, finite gives dimension one | η=1 (finite inertia image); η=χ (infinite) | Supplier Lean: hypothesis `(Set.range η).Finite ∨` open subgroup ≃ ℤ_p. η=1: H⁰=K, H¹=K·log χ, as `tateSen_H0/H1` at i=0; η=χ: both 0, as at i=1 | agree | none |
| §4.4 (line 834): the vanishing is "from PadicPeriodRings §2.8 … its names are `tateSen_H0` and `tateSen_H1`" | twist 1 over general L of §4.4 | §2.8 lists both names in its API and states items 1–2 for the general base; the splitting uses only H⁰,H¹ of C(1), both 0 | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `97abea8`.

- Folder diff since `97abea8`: 2 lines of `README.md` replaced (834, 1291); no heading, layer, locator or Lean declaration changed. Against the merge base the folder differs in 6 lines, all citations of PadicPeriodRings.
- Cross-roadmap citations resolved: the 6 citations of PadicPeriodRings (lines 798, 800, 834, 836, 1291) against "1.9 Tate cohomology and the cyclotomic Banach calculation" and "2.8 Tate–Sen cohomology and the character criterion" at this head; PadicPeriodRings changed since `97abea8` only in its §3.1 (the algebraic-closure lift), which this folder does not cite.
- Supplier declarations opened: `tateSen_H0`, `tateSen_H1`, `tateSen_character` and their variable block in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head.
- Source locators: none changed. The sampled §4.4 contains one changed sentence; its locators (Tate §3, §4.1) are untouched and the text is not readable (below). The other sampled sections lie in unchanged text.
- Changes of the pull request outside this folder: none outside the roadmap folders the pull request owns.
- Dependency check: `depcheck: 48 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean`: exit 0, 21 `sorry` warnings, nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated. The automatic checks all passed.
- Pull request text, read against the head: the correspondence rows "§1.4 → §1.9" and "§2 → general base now throughout Layer 1 … character criterion §2.8" agree with the two repaired sentences; the folder has no removed section, declaration or supplier that the text would have to state. No sentence is contradicted by this folder.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared (no ownership moves; the one other open pull request that changes this folder merges cleanly with this one).

Source independence: changed passages only; 2 changed sentences compared with 0 sources (both are supplier citations with no source wording; Tate 1967 could not be read), none shared; largest share sharifi, about 37 of roughly 100 locators by a text count; contents not compared (no layer added, removed or reordered).

Research link: the README's purpose is Stickelberger's theorem, the Herbrand–Ribet theorem (Ribet 1976, Theorems 1.1 and 1.3) and the vanishing of the ω⁻¹ component of the class group of ℚ(ζ_(p^r)); §4.4's local input is Tate's Hodge–Tate decomposition (Tate 1967) and Conrad's Appendix B. Rests on the README's summary and references.

## Not verifiable

- Tate, "p-Divisible Groups" (1967), §3 Theorems 1–2 and §4.1 Theorem 3, Corollary 2, cited beside the changed sentence of §4.4: paywalled and recorded as uncertified.
- The description's counts for the whole pull request (roadmaps validated, external citations resolved): not recomputed; they are not statements about this folder.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on PadicPeriodRings' new layer and section numbers was applied: this folder's six citations were checked by subject against the new §1.9 and §2.8, and the pull request changes nothing in this folder beyond them.
