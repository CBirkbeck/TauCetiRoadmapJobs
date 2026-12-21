# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `c72263e`: accepted. The change makes exactly the two repairs the previous report offered (the Dependencies paragraphs of Layers R17.4 and R17.5, and the supplier-contract sentence for AnalyticNumberTheoryPartII), touches no statement, heading or Lean declaration, and every section it names exists at this head and states what is used. Two small corrections and one format note remain, all on untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: line 3203 cites AlgebraicModularFormsAndSerreWeights R15.2, a label that roadmap does not have

Carried from the previous two reports, and outside this change. The sentence takes a base change from "AlgebraicModularFormsAndSerreWeights R15.2"; that README carries the former labels R15.1, R15.5 and R15.6 and no R15.2, at this head and on `main`. For a separate pull request: cite the section of that roadmap which states the base change.

## C02 — Untouched text: three other layer `### Dependencies` paragraphs list fewer AutomorphicLFunctionsAndLocalFactors sections than their sections' `*Needs:*` lines

The two paragraphs this change repairs are now complete, and the same comparison over the remaining layers shows three more of the same kind, which earlier rounds did not list. The `*Needs:*` of R16.2.8 (line 462) cites AL.0.3.1 and AL.2.1.5, and the Dependencies of Layer R16.2 (line 609) name no section of that roadmap; the `*Needs:*` of R16.6.6 (line 1111) cites AL.1.4.4, and the Dependencies of Layer R16.6 (lines 1255–1260) have §§AL.2.2, AL.3.3.5 and AL.3.7.3 only; the `*Needs:*` of R17.3.8d (lines 2018–2019) cites AL.2.2, and the Dependencies of Layer R17.3 (line 2162) name no section of that roadmap. The section-level lines carry all of these, so the schedule loses nothing; the smallest change adds the named sections to the three paragraphs.

## N01 — A few `*Needs:*` lists of supplier sections still have no section sign

As in the previous report: lines 171, 1236, 2345 ("AL.R.1 and AL.R.3"), 2401 and 2503 for AutomorphicLFunctionsAndLocalFactors, and lines 166, 195, 609, 915 and 3296 for SmoothRepresentationsOfLocalGroups, ArithmeticLocallySymmetricSpaces and LefschetzPencilsAndVanishingCycles. The prefixes `AL.`, `SR.`, `ALS.` and `LPV.` cannot be ids of this roadmap, so no edge is lost; the `§§` form would make them uniform.

## Previous findings

The previous report had no finding (R); its small corrections and format note, for the record:

- C01 — repaired: line 2656 now lists "AL.1.3.3, AL.1.4.2, AL.1.4.4"; line 2927 adds "AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.2.1.5 and AL.2.4.1".
- C02 — repaired: line 3438, "Use §5.3g (local characters, self-dual measures and Fourier inversion) and §5.3h (adelic Schwartz–Bruhat functions and Poisson summation) for the Weil representation and theta sum of R17.4.13a."
- C03 — not repaired: line 3203 still cites "AlgebraicModularFormsAndSerreWeights R15.2" (C01 above; untouched text, for a separate pull request).
- N01 — not repaired: line 2345 keeps "AL.R.1 and AL.R.3", and the other lines are unchanged (N01 above).

## Verified sound

Scope and fit: the diff adds no section, no target and no source; the previous report's `Scope:` line is written again below.

Adversarial table (the diff changes no statement; the rows are statements the changed text cites, computed on both sides).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| AutomorphicLFunctionsAndLocalFactors §AL.1.4.2, newly in the Dependencies of Layer R17.4 | `a=0,1`, `t=0`, `s=1`; `κ=0` | `Γ_ℝ(1)=π^(−1/2)Γ(1/2)=1`; `Γ_ℝ(1)Γ_ℝ(2)=1·π^(−1)=1/π`; `Γ_ℂ(1)=2(2π)^(−1)=1/π` | agree (duplication); matches the use in R17.4.12 | none |
| AnalyticNumberTheoryPartII §5.3g characters, named in the contract sentence | `x=1/p∈ℚ` | `ψ_ℝ(1/p)=exp(2πi/p)`; `ψ_(ℚ_p)(1/p)=exp(−2πi/p)`; other places 1; product 1 | trivial on `ℚ`, as the theta sum of R17.4.13a needs | none |
| Contract sentence for AnalyticNumberTheoryPartII | consumers of §§5.3g, 5.3h in this README | one `*Needs:*` line cites them, that of R17.4.13a (line 2433), "for the Weil representation"; sentence names R17.4.13a | agree | none |
| Dependencies of Layer R17.5 against its sections | union of the layer's `*Needs:*` citations of AutomorphicLFunctionsAndLocalFactors | sections: AL.1.3.1, AL.2.1.5, AL.2.4.1; paragraph: the same three | agree | none |

The rows for untouched statements stand as in the previous review, of `c72263e`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer R17.4 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | canonical archimedean factors `Γ_ℝ(s+t+a)`, `Γ_ℂ(s+t+|κ|/2)`; used by R17.4.12 |
| Layer R17.5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes | rank-one ε and γ; used by R17.5.5 |
| Layer R17.5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.1.5 | yes | yes | Godement–Jacquet functional equation; used by R17.5.5 |
| Layer R17.5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | global standard L-function; used by R17.5.5 |
| supplier contracts | AnalyticNumberTheoryPartII §5.3g | yes | yes | its title is the sentence's parenthesis; number-field places, self-dual measures |
| supplier contracts | AnalyticNumberTheoryPartII §5.3h | yes | yes | vector space with nondegenerate pairing, Poisson on `V_𝔸` |

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison, CompletedCohomologyAndLocalGlobalCompatibility; nothing shared (the change adds no object; no other open pull request changes this roadmap, and none drops an id it cites).

Record against `main`: no heading, layer, item or Lean declaration removed, renumbered or retitled; one heading added (the supplier-contract subsection); `Suggested.lean` unchanged from the merge base.

Dependency check: `depcheck: 65 roadmaps, 246 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.

Filed text: none found.

- Source locators checked against the text: none new (the diff changes no Source line and no statement); none of the sampled targets lies in a changed passage.
- Cross-roadmap citations resolved at this head: 4 sections of AutomorphicLFunctionsAndLocalFactors and 2 of AnalyticNumberTheoryPartII; the suppliers' own change since `c72263e` (AutomorphicLFunctionsAndLocalFactors 6 lines, AutomorphicSpectralTheory 8) removes no heading and alters no statement this roadmap cites.
- Layer Dependencies compared by script with the union of their sections' AutomorphicLFunctionsAndLocalFactors citations: Layers R17.4 and R17.5 now complete; the three remaining differences are C02.
- Library declarations opened: none (the change touches no declaration).
- Elaboration of `Suggested.lean`: exit 0, 19 warnings, all `declaration uses sorry`; the automatic checks all passed (one note on a bare `import Mathlib`, not raised).
- Pull request text: title and description read against this head; nothing in them is contradicted by this folder's change, and the change since `c72263e` adds nothing they must state. Core flag: `core = true` (math.NT). Changes outside the folder: the pull request's other roadmap folders and its fingerprint record only.

Downstream use: not re-run (an incremental re-review of a change that alters no statement).

Source independence: changed passages only: the 3 added lines (two lists of section ids and one sentence naming two supplier sections by their headings) compared with 2 sources (`jl70-ubc`, `deligne73`), none shared; largest share `langlands80`, 24 of 203 source citations on the Source lines; contents not compared (the diff adds, removes or reorders no layer).

Research link: Layers R16–R17 state the GL₂ local and global theory of Jacquet–Langlands (1970) and the transfers of Langlands (1980), Gelbart–Jacquet (1978) and Jacquet–Piatetski-Shapiro–Shalika (1979) that solvable Artin automorphy and modularity lifting use; README sources and summary.

Scope: mainstream mathematics — Jacquet–Langlands, Springer Lecture Notes in Mathematics 114 (1970), and Deligne, Antwerp 1972 proceedings (Springer LNM 349, 1973), both read in the cached texts; Gelbart–Jacquet, Ann. Sci. ENS 11 (1978), as the README's Numdam link gives it. The change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: no fingerprint report could be made at this head, because the head conflicts with the branch it merges into and there is no merge to check; the kinds in the pull request's record file were not checked.
- `jpss79`, `henniart83`, `henniart02`, `converse`, `cogdell-fields`, `mr00`, `carayol86`, `gj78`, `bh06`: not in the sources cache; untouched by the change and not fetched for it.
- `casselman73`: recorded as uncertified; cited by locator only.

## Source issues

- none

## For the human reviewers

- none
