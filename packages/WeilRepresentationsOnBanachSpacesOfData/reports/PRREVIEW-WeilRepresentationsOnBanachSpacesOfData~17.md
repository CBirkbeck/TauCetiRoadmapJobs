# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `803f4cc`: the *Needs* lines of 8.4, 8.8 and 8.9 and one line of the docstring of `Suggested.lean` now cite AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 for its quotient measures, where they said "quotient integrals". The citation agrees with §1.1 at this head, which defines the quotient measure and proves the cutoff formula as a theorem, and with the statements of 8.4 (a), 8.8 (b) and 8.9 (b); no statement changed. Accepted with no finding, no small correction and two format notes on untouched text, carried from the previous review; one fact on scope is noted for the human reviewers, and their decision on quotient integration was applied.

## N01 — Untouched text: the heading of 8.8 (line 2420) says "over a Bessel group"; the overview (line 61) says "Bessel or Fourier–Jacobi"

For even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi group. A heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3109, writes `m(a)` and `n(0, z)` for 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1.

## Previous findings

The previous review (at `803f4cc`) had no finding (no R-numbered remark) and no small correction.

- N01, N02 — not repaired; both are untouched text and are carried as format notes under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / supplier side) | Result |
|---|---|---|---|
| 8.4 (a): `R(E)` cocompact in `R(𝔸)`, `R(𝔸)` unimodular, quotient measure of `[R]` finite; *Needs* §1.1 (quotient measures, cocompact subgroups) | `ℤ ⊂ ℝ`; trivial subgroup of `ℝ`; the `ax+b` group | `ℤ\ℝ`: compact, volume `μ([0,1)) = 1`. `1\ℝ`: not compact, volume `∞`. `ax+b`: not unimodular, so no discrete subgroup of finite covolume. §1.1 (d): compact ⇒ finite volume ⇒ unimodular | agrees; §1.1 (d) supplies both consequences |
| 8.8 (b), 8.9 (b): integrals over `R_{Y′}(E)\G_{V′}` and `Stab(x)(E)\G_V`; *Needs* §1.1 (quotient measures) | `Γ = ℤ`, `G = ℝ`, `f = 1_[0,2)` | `∑_γ f(γ + x) = 2` on `ℤ\ℝ`, integral `2·1 = 2`; `∫_ℝ f = 2`. §1.1, second case: quotient measure of a discrete subgroup, `G` not assumed unimodular; unfolding (d) | agrees; the discrete case of the definition covers both quotients |
| Docstring of `Suggested.lean`, the entry on 6.4: "the quotient measures" | 6.4 at line 1477 | 6.4: `L_φy(h) = ∫_{[S]} θ(ω(g, h)φ)·y(g) dg` "(quotient measure)"; Conventions, line 126: quotient measures "as in" §§1.1, 3.1, 4.2, 5.1 | agrees |

The rows of the previous reviews for untouched statements stand as in the previous review, of `803f4cc`.

- Changed passages: three *Needs* lines of the README (8.4, 8.8, 8.9; lines 2347, 2444, 2474) and one docstring line of `Suggested.lean` (line 28). No heading, layer, statement or supplier changed; the supplier section cited is the same, under another description. No seeded target falls in a changed passage.
- Cross-roadmap citation resolved, at this head: AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 is "Quotient measures, and integration over quotients by cutoffs"; it defines the quotient measure in two cases (a unimodular pair; a discrete subgroup), states the unfolding and the finiteness for a compact quotient in (d), and the cutoff formula in (g). The README of this folder no longer says "quotient integral" anywhere and names no cutoff.
- The pull request's text against this head (the whole description was read): its item "Quotient integration" says that this roadmap and ThetaLiftChainsAndTheSeesawIdentity "cite §1.1 for its quotient measures", which is what lines 2347, 2444 and 2474 do; the table row "3.9: AutomorphicLFunctionsAndLocalFactors" is still the only new supplier of the folder; against the base the folder removes or renames no heading and no Lean declaration. No sentence about this folder is contradicted.
- Files changed outside the folder since `803f4cc`: 27 files, all in sibling folders of the family and its index, which the pull request names as its own; nothing outside `TauCetiRoadmap/ShortGRH/`.
- Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The automatic checks on this head all passed. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output. The file declares nothing (its docstring names each headline as not statable at the pins), so there was no one-tactic probe and no `#check` comparison to run.
- Library declarations opened: none (the change names none).

Overlap check: read ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups, DeterminantsOfThetaLiftChains, ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups and SeesawForThetaChains as in the previous reviews; the change touches no owned object (the quotient measure is owned by AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 and cited here), and the shared objects stand as recorded there (the local Gauss sum owned by AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 and cited by 3.9; the split unramified correspondence owned by ThetaKernelsForUnitaryDualPairs §3.21a; the seesaw identity owned by MetaplecticAutomorphicForms §6.15). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 4 passages (the three *Needs* lines and the docstring line) compared with the heading and definitions of the one text they cite, AdelicUnitaryGroupsAndAlgebraicModularForms §1.1; two words each, the standard name of the object; no external source is paraphrased and no source locator was added. The largest share of locators is [ShortProof], unchanged. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: 9.3 is the split case of the unramified theta correspondence (Rallis 1982; Mínguez 2008, Théorème 1); 3.9 is Tate's local Gauss sum (Tate 1950, §2.5); Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). Rests on the README's Origin lines and References.

## Not verifiable

- The seeded targets (1.2, 1.4, 2.1, 3.1, 3.4, 5.4, 5.5, 6.8, 6.11, 6.12, 6.15, 7.2, 7.5, 9.3, 10.2) lie in text the change since `803f4cc` does not touch or affect, so they are outside this incremental review.
- The pull request's branch on the host has moved past the head reviewed here (to `3892eac`); what it changes was not read.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication. The family's scope was decided when it merged, and this pull request does not change it.
- The decision on quotient integration (the canonical quotient measure from the outset, the cutoff formula a theorem) was applied: 8.4, 8.8, 8.9 and the docstring cite the quotient measures of §1.1, and nothing in the folder restores integration by cutoffs.
