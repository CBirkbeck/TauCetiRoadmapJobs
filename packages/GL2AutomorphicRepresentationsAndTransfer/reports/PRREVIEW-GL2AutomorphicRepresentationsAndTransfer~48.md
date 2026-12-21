# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `0aacbae`: accepted. The change repairs the earlier small corrections on the `*Needs:*` lines and on the stability pointer of R17.5.5, touches no statement, heading or Lean declaration, and every section it newly cites exists at this head and states what the citing section uses. Three small corrections (two carried from the previous report, one on the new supplier-contract sentence) and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — Two layer `### Dependencies` paragraphs still list fewer AutomorphicLFunctionsAndLocalFactors sections than the `*Needs:*` lines of their sections

A reader who takes a layer's Dependencies paragraph as the list of what the layer needs is told less than its sections say. The four paragraphs named in the previous report now carry the sections listed there, but the same change added AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 to the `*Needs:*` of R17.4.12 (line 2345), and the Dependencies of Layer R17.4 (line 2656) do not have it. Likewise the `*Needs:*` of R17.5.5 (line 2733) lists §§AL.1.3.1 (added by this change), AL.2.1.5 and AL.2.4.1, and the Dependencies of Layer R17.5 (line 2927) name no section of that roadmap. The section-level lines carry all of these, so nothing is lost from the schedule; the smallest change is to add §AL.1.4.2 to line 2656 and the three sections to line 2927.

## C02 — The new supplier contract for AnalyticNumberTheoryPartII names "the Rankin–Selberg comparisons", and the section that uses it is the metaplectic integral of R17.4.13a

The new subsection of `## Exact supplier contracts` (line 3438) reads "Use §§5.3g and 5.3h for local and adelic Fourier analysis in the Rankin–Selberg comparisons." The only `*Needs:*` line that cites those sections is that of R17.4.13a (lines 2433–2434), which takes them "for the Weil representation": the local and adelic Fourier transform on a vector space with a nondegenerate pairing, and the Poisson summation that makes the theta sum invariant under the rational splitting. The Rankin–Selberg sections of Layer R16.5 do not cite them. A reader looking for the consumer is sent to the wrong layer. The sentence would be right as: "Use §5.3g (local characters, self-dual measures and Fourier inversion) and §5.3h (adelic Schwartz–Bruhat functions and Poisson summation) for the Weil representation and theta sum of R17.4.13a."

## C03 — Untouched text: line 3203 cites AlgebraicModularFormsAndSerreWeights R15.2, a label that roadmap does not have

Carried from the previous report, and outside this change. The sentence takes a base change from "AlgebraicModularFormsAndSerreWeights R15.2"; that README carries the former labels R15.1, R15.5 and R15.6 and no R15.2, at this head and on `main`. For a separate pull request: cite the section of that roadmap which states the base change.

## N01 — A few `*Needs:*` and Dependencies lists of supplier sections still have no section sign

Lines 171, 1236, 2345 ("AL.R.1 and AL.R.3"), 2401 and 2503 ("AL.R.2 and AL.R.3") write a list of AutomorphicLFunctionsAndLocalFactors sections after the bare name, and lines 166, 195, 609, 915 and 3296 do the same for SmoothRepresentationsOfLocalGroups, ArithmeticLocallySymmetricSpaces and LefschetzPencilsAndVanishingCycles. I ran the repository's citation reader on the README: every id on these lines is read as a section of the named roadmap and kept (the prefixes `AL.`, `SR.`, `ALS.` and `LPV.` cannot be ids of this roadmap), so no edge is lost. The `§§` form the rest of the change now uses would make them uniform (`AutomorphicLFunctionsAndLocalFactors §§AL.R.1 and AL.R.3`).

## Previous findings

The previous report had no finding (R); its small corrections and format note, for the record:

- C01 — partly repaired: the four paragraphs now list the sections named; line 2656 lacks §AL.1.4.2, which this change added to line 2345 (C01 above).
- C02 — repaired: line 691 adds "§AL.1.3.1", line 988 "§AL.3.3.2", line 2345 "§§AL.1.4.2, AL.2.1.4, AL.2.1.5, AL.3.2.3 and AL.3.3.2".
- C03 — repaired: line 2727, "it follows from the stability theorem of §R16.3.5, with the rank-one constants from AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 and ArithmeticGaloisRepresentations §2.7"; line 2733 adds §AL.1.3.1.
- C04 — repaired, with a slip: line 3436 adds "### From TauCetiRoadmap.AnalyticNumberTheoryPartII"; its sentence names the wrong consumer (C02 above).
- C05 — not repaired: line 3203 still cites "AlgebraicModularFormsAndSerreWeights R15.2" (C03 above; untouched text, for a separate pull request).
- N01 — partly repaired: the changed lists now carry `§§`; line 2345 keeps "AL.R.1 and AL.R.3" and four other lines of this change's sections keep bare lists (N01 above).

## Verified sound

Scope and fit: the diff adds no section, no target and no source; the previous report's `Scope:` line is written again below.

Adversarial table (the diff changes no statement; the rows are the statements whose citations or route sentence it changes, computed on both sides).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R17.5.5 route: stability for principal series, now cited to §R16.3.5 | `π=π(μ₁,μ₂)`, μᵢ unramified, χ ramified, `v(c_χ)=a(χ)+n(ψ)` | rank one: `ε(s,μᵢχ,ψ)=μᵢ(ϖ)^(a(χ)+n(ψ))ε(s,χ,ψ)`; product `ω_π(c_χ)ε(s,χ,ψ)²`; R16.3.5 states `ω_π(c_χ)ε(s,χ,ψ)²` | agree | none |
| R17.5.5 route: equal γ at the other bad places | `π_w`, `π_w^ρ` with equal central characters, same χ | both sides `ω(c_χ)ε(s,χ,ψ)²` with `L=1`; ratio of γ-factors 1 | agree | none |
| R16.5.4 root numbers, now needing §AL.3.3.2 | `n=2`, `m=1`, trivial character | sign `ω_{π_m}(−1)^(n−1)=1`; `γ(s,π×1,ψ)=ε·L(1−s,π̃)/L(s,π)`, the standard γ of π; README: local root numbers `ε(1/2,π_v)` | agree | none |
| R16.3.5 change of ψ, now needing §AL.1.3.1 | `π(χ₁,χ₂)`, `ψ_a` | (3.29) twice: `χ₁(a)χ₂(a)|a|^(2(s−1/2))=ω_π(a)|a|^(2s−1)`; README (R16.5.4): `ω_v(a)|a|_v^(2s−1)` | agree | none |
| R17.4.12, now needing §§AL.1.4.2, AL.2.1.4, AL.2.1.5, AL.3.2.3, AL.3.3.2 | real place, character `sgn^a|·|^t`, a=0,1 | §AL.1.4.2: `Γ_ℝ(s+t+a)`; no pole of the twisted factor in common with its dual partner for unitary t; README uses these as the archimedean convention | agree | none |
| Contract sentence for AnalyticNumberTheoryPartII §§5.3g, 5.3h | consumer of the two sections | only R17.4.13a cites them (Weil representation, Poisson for theta); sentence says "Rankin–Selberg comparisons" | consumer misnamed | C02 |

The rows for untouched statements stand as in the previous review, of `0aacbae`.

Supplier citations of the sections this pull request changes. The first nine rows are the citations the diff since `0aacbae` adds, each opened at this head. The rows after them are the other citations of those sections, one row per section and supplier: each id was resolved again at this head, and what the section states is as read in the review of `0aacbae` unless the note says otherwise.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R16.3.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes | rank-one ε and γ, (3.28), (3.29), `ε(s,ω,ψ)ε(1−s,ω⁻¹,ψ)=ω(−1)` |
| R16.5.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | local functional equation, `n>m` covers 2×1; ε a monomial at finite places |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2 | yes | yes | canonical archimedean factors |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | standard local L-factor |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.5 | yes | yes | Godement–Jacquet functional equation, ε |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | Rankin–Selberg local L-factor |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | local Rankin–Selberg functional equation |
| R17.5.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes | rank-one constants only; stability is §R16.3.5's |
| supplier contracts | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes | yes | number fields, vector space with nondegenerate pairing; Poisson on `V_𝔸` |
| R16.0.1 | ArithmeticGaloisRepresentations §§2.4–2.5, §2.7 and Layer 3 | yes | yes | Weil–Deligne adapter and local factors, rank-one constants, conductors; citation unchanged, read at `0aacbae` |
| R16.0.1 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2, AL.1.3.3, AL.2.1.4, AL.2.1.5, AL.2.2.3, AL.3.2.1–AL.3.2.3 and AL.3.3.2 | yes | yes | only the sign before AL.3.2.3 and AL.3.3.2 is new; Rankin–Selberg L-factor and local functional equation |
| R16.0.1 | ClassFieldTheory Layer 9 | yes | yes | local Weil group and its reciprocity; unchanged |
| R16.0.1 | ClassicalArithmeticCompletion §7.12b | yes | yes | constants of Weil representations, λ-constants; unchanged |
| R16.0.1 | SmoothRepresentationsOfLocalGroups SR.0–SR.4 and SR.5.2 | yes | yes | the classical `GL_n` correspondence rec; unchanged |
| R16.2.8 | AutomorphicLFunctionsAndLocalFactors AL.0.3.1 and AL.2.1.5 | yes | yes | unchanged since `0aacbae`; AL.2.1.5 gained a needs item only, its statement is the same |
| R16.2.8 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | Whittaker functionals; unchanged |
| R16.3.1 | ArithmeticGaloisRepresentations §2.4 | yes | yes | Weil–Deligne adapter; unchanged |
| R16.3.1 | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.1, AL.1.2.1, AL.1.2.3 and AL.2.1.4 | yes | yes | sign added only; rank-one L-factors of unramified and ramified characters, standard L-factor |
| R16.3.1 | ClassFieldTheory Layers 7 and 9 | yes | yes | local Artin map and the Weil abelianization; unchanged |
| R16.3.2 | ArithmeticGaloisRepresentations §§2.4 and 3.3 | yes | yes | adapter and the conductor formula with monodromy; unchanged |
| R16.3.2 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.1.5 and AL.2.2.3 | yes | yes | sign added only; standard L- and ε-factors, newvector conductor exponent |
| R16.3.3 | ArithmeticGaloisRepresentations §§2.4 and 3.3 | yes | yes | unchanged; Swan conductor in §3.3 |
| R16.3.3 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4 and AL.2.1.5 | yes | yes | sign added only |
| R16.3.4 | ArithmeticGaloisRepresentations §2.4 | yes | yes | unchanged |
| R16.3.4 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4 and AL.2.1.5 | yes | yes | sign added only |
| R16.3.5 | ArithmeticGaloisRepresentations Layer 3 (§3.3) and §2.7 | yes | yes | conductors and rank-one constants; unchanged |
| R16.3.5 | AutomorphicLFunctionsAndLocalFactors AL.1.3.2–AL.1.3.3, §§AL.2.1.4, AL.2.1.5 and AL.2.2.3 | yes | yes | sign added only; the new §AL.1.3.1 has its row above |
| R16.3.6 | AutomorphicLFunctionsAndLocalFactors AL.R.2, §§AL.1.2.4, AL.1.4.2–AL.1.4.4 and AL.2.1.4 | yes | yes | sign added only; archimedean Γ- and ε-factors, GL₂ parameter coordinates |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2, AL.R.3 and AL.3.4.2 | yes | yes | unchanged since `0aacbae` |
| R16.4.1 | AutomorphicSpectralTheory §§4.4–4.6 | yes | yes | unchanged since `0aacbae`; those sections are untouched by this pull request's later commits |
| R16.4.2 | ArithmeticGaloisRepresentations §2.7 | yes | yes | Global inputs; unchanged |
| R16.4.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.4.1 | yes | yes | `GL(n)` Whittaker expansion; unchanged |
| R16.4.2 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | unchanged |
| R16.4.4 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | unchanged |
| R16.4.4 | ArithmeticGaloisRepresentations §§2.1–2.2 and §§5.3–5.4 | yes | yes | places and Frobenius; unchanged |
| R16.4.4 | AutomorphicFormsOnReductiveGroups §§5.8 and 7.3 | yes | yes | unchanged |
| R16.4.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.7.1 and AL.3.7.2 | yes | yes | sign added only; strong multiplicity one |
| R16.4.6 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | automorphic and cusp forms; unchanged since `0aacbae` |
| R16.5.1 | ArithmeticGaloisRepresentations §2.7 | yes | yes | Global inputs: scalar adelic Schwartz–Bruhat space; unchanged |
| R16.5.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2, AL.1.3.1, §§AL.2.1.2, AL.2.1.4, AL.2.2.5, AL.3.3.7, AL.3.2.1, AL.3.2.3, AL.3.3.6 and AL.3.5.3 | yes | yes | sign added only before AL.2.1.2; every id resolves |
| R16.5.2 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | unchanged |
| R16.5.2 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.2.1.4, AL.2.1.5, AL.2.4.1, AL.3.3.8 and AL.3.9.5 | yes | yes | signs added only; converse theorem with GL₁ twists at n=2 |
| R16.5.2 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | unchanged |
| R16.5.4 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.4.2, AL.1.6.1 and AL.2.4.1 | yes | yes | sign added only; the new §AL.3.3.2 has its row above |
| R16.6.6 | AutomorphicFormsOnReductiveGroups §§7.2–7.3 | yes | yes | unchanged since `0aacbae` |
| R16.6.6 | AutomorphicLFunctionsAndLocalFactors AL.1.4.4 and AL.2.2 | yes | yes | unchanged since `0aacbae` |
| R16.6.6 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | unchanged since `0aacbae` |
| R16.6.6 | ModularForms Layer 4 | yes | yes | unchanged since `0aacbae` |
| R17.3.8d | AutomorphicFormsOnReductiveGroups §§7.4 and 7.6 | yes | yes | unchanged |
| R17.3.8d | AutomorphicLFunctionsAndLocalFactors §AL.2.2 | yes | yes | sign added in the body; the subgroups `K₀`, `K₁` of the newvector group |
| R17.4.12 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | twisting of cusp forms; unchanged |
| R17.4.12 | AutomorphicLFunctionsAndLocalFactors AL.3.9.6, AL.3.3.1, AL.R.1 and AL.R.3 | yes | yes | unchanged; the five sections the diff adds have their rows above |
| R17.4.12 | LocalFieldsRamification Layer 1 | yes | yes | a former label of that roadmap, which its own table sends to the unit filtration and its graded pieces; unchanged |
| R17.4.13a | AnalyticNumberTheoryPartII §§5.3g and 5.3h | yes | yes | local and vector-space Fourier inversion, Poisson on `V_𝔸`; unchanged |
| R17.4.13a | ArithmeticGaloisRepresentations §2.7 | yes | yes | Global inputs; unchanged |
| R17.4.13a | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | unchanged |
| R17.4.13a | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2, AL.1.3.3, AL.2.1.2, AL.3.2.1 and AL.3.2.3 | yes | yes | sign added only |
| R17.4.13b | AnalyticNumberTheoryPartI §2.3a | yes | yes | Hecke functional equation for unitary characters; unchanged |
| R17.4.13b | ArithmeticGaloisRepresentations §2.7 | yes | yes | unchanged |
| R17.4.13b | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | unchanged |
| R17.4.13b | AutomorphicLFunctionsAndLocalFactors AL.R.2, AL.R.3, §§AL.3.4.1, AL.3.6.1 and AL.3.6.3 | yes | yes | sign added only; §§AL.3.9.5 and AL.3.9.6 named in the closing sentence resolve too |
| R17.4.13 | ArithmeticGaloisRepresentations §§7.1–7.2 | yes | yes | unchanged |
| R17.4.13 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | unchanged |
| R17.4.13 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 and AL.R.4 | yes | yes | sign added only; local Rankin–Selberg factors, isobaric sums |
| R17.4.14 | AnalyticNumberTheoryPartI §2.3a | yes | yes | unchanged since `0aacbae` |
| R17.4.14 | ArithmeticGaloisRepresentations §2.7 | yes | yes | unchanged since `0aacbae` |
| R17.4.14 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | unchanged since `0aacbae` |
| R17.4.14 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2, AL.3.9.5 and AL.3.9.6 | yes | yes | unchanged since `0aacbae` |
| R17.4.14 | ClassFieldTheory Layer 11 | yes | yes | unchanged since `0aacbae` |
| R17.4.14 | GlobalNumberFields Layer 9 | yes | yes | Hecke and ray class characters, in the completed roadmap; unchanged since `0aacbae` |
| R17.4.17 | AnalyticNumberTheoryPartI §2.3a | yes | yes | unchanged |
| R17.4.17 | ArithmeticGaloisRepresentations §2.7 and §§2.4–2.5 | yes | yes | unchanged |
| R17.4.17 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | unchanged |
| R17.4.17 | AutomorphicLFunctionsAndLocalFactors AL.R.2, §§AL.3.6.1, AL.3.6.2, AL.3.9.5, AL.3.7.2 and AL.4.2.1 | yes | yes | sign added only; AL.3.5.3 in the body resolves too |
| R17.4.17 | AutomorphicSpectralTheory §3.6a | yes | yes | since `0aacbae` that section changed only its own citations of AutomorphicLFunctionsAndLocalFactors; its statement is the same |
| R17.4.17 | ClassicalArithmeticCompletion §§7.12b–7.12c | yes | yes | unchanged |
| R17.4.18 | ArithmeticGaloisRepresentations §2.7 | yes | yes | rank-one constants; unchanged |
| R17.4.18 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4 and AL.2.1.5 | yes | yes | sign added only |
| R17.4.18 | ClassFieldTheory Layers 7 and 9 | yes | yes | unchanged |
| R17.5.5 | AnalyticNumberTheoryPartI §2.3a | yes | yes | GL₁ pole criterion; unchanged |
| R17.5.5 | ArithmeticGaloisRepresentations §§2.4–2.5 and §2.7 | yes | yes | unchanged |
| R17.5.5 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.5 and AL.2.4.1 | yes | yes | sign added only; the new §AL.1.3.1 has its row above |
| R17.5.5 | ClassicalArithmeticCompletion §§7.12b and 7.12c | yes | yes | unchanged |

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison, CompletedCohomologyAndLocalGlobalCompatibility, AutomorphicSpectralTheory, AutomorphicFormsOnReductiveGroups; nothing shared (the change adds no object; no other open pull request changes this roadmap, and none drops an id it cites).

Record against `main`: no heading, layer, item or Lean declaration removed, renumbered or retitled; one heading added (the supplier-contract subsection); `Suggested.lean` and `metadata.toml` unchanged from the merge base.

Dependency check: `depcheck: 55 roadmaps, 202 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.

- Source locators checked against the text: none new (the diff changes no Source line and no statement); the sampled targets in touched sections ("The Whittaker-type-module bridge for the adjoint lift", "Cubic monomial input", "All-place comparison") have only supplier citations changed.
- Cross-roadmap citations resolved at this head: 6 distinct sections of AutomorphicLFunctionsAndLocalFactors newly placed on `*Needs:*` lines (AL.1.3.1, AL.1.4.2, AL.2.1.4, AL.2.1.5, AL.3.2.3, AL.3.3.2) and AnalyticNumberTheoryPartII §§5.3g, 5.3h; the supplier's own change since `0aacbae` (13 insertions, 3 deletions) removes no heading this roadmap cites.
- Citation reader run on the whole README: every id on the changed lines kept and attributed to the named roadmap; the ten bare lists are N01.
- Layer Dependencies compared with the union of their sections' AutomorphicLFunctionsAndLocalFactors citations by script: the four layers of the earlier C01 now cover the listed sections; the remaining differences are C01.
- Fingerprints: 149 units of this folder change fingerprint, all recorded and read as editorial; the four whose own text this diff changes (R16.3.5, R16.5.4, R17.4.12, R17.5.5) gain supplier citations or a pointer in the route, with no hypothesis or conclusion changed, so editorial is right.
- Library declarations opened: none (the change touches no declaration).
- Elaboration of `Suggested.lean`: exit 0, 19 warnings, all `declaration uses sorry`; the automatic checks all passed (one note on a bare `import Mathlib`, not raised).
- Pull request text: title and description read against this head; nothing in them is contradicted by this folder's change. Core flag: `core = true` (math.NT). Changes outside the folder: the pull request's other roadmap folders and its fingerprint record only.

Downstream use: not re-run (an incremental re-review of a change that alters no statement).

Source independence: changed passages only: the 30 added lines compared with 2 sources (`jl70`, `deligne73`), none shared (they add section ids, one contract sentence and one route clause); largest share `langlands80`, 24 of 203 source citations on the Source lines; contents not compared (the diff adds, removes or reorders no layer).

Research link: Layers R16–R17 state the GL₂ local and global theory of Jacquet–Langlands (1970) and the transfers of Langlands (1980), Gelbart–Jacquet (1978) and Jacquet–Piatetski-Shapiro–Shalika (1979) that solvable Artin automorphy and modularity lifting use; README sources and summary.

Scope: mainstream mathematics — Jacquet–Langlands, Springer Lecture Notes in Mathematics 114 (1970), and Deligne, Antwerp 1972 proceedings (Springer LNM 349, 1973), both read in the cached texts; Gelbart–Jacquet, Ann. Sci. ENS 11 (1978), as the README's Numdam link gives it. The change adds no section, target or source.

## Not verifiable

- `jpss79`, `henniart83`, `henniart02`, `converse`, `cogdell-fields`, `mr00`, `carayol86`, `gj78`, `bh06` (Source lines of the touched sections): not in the sources cache; untouched by the change and not fetched for it.
- `casselman73`: recorded as uncertified; cited by locator only.

## Source issues

- none

## For the human reviewers

- none
