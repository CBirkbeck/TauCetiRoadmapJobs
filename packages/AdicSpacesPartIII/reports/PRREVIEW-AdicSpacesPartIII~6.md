# Review of AdicSpacesPartIII (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 233 changed lines since `88b1f7a`. I checked that this head repairs the previous review's finding and its three remarks, re-read the widened §R2.14 against de Jong's §7.1 and Lemma 7.1.9, recomputed the Checks of the five added units (F0.10, F0.11, R2.12–R2.14), and resolved every supplier citation, the consumer lines, the dependency check and the elaboration. Accepted: no finding remains, there are no small corrections and no format notes, and nothing is left for a human to decide.

## Verified sound

Earlier findings, at this head:

- R01 (R2.14 stated only for complete local `A`): repaired. The unit now reads "`A` a noetherian adic `R`-algebra whose structure map `R → A` is continuous (equivalently, `π` lies in the largest ideal of definition `I` of `A`) and such that `A/I` is a finitely generated `κ`-algebra", which is de Jong's standing hypothesis in §7.1 (p. 75; deJ lines 2437–2442), and the complete local case is the first Check. The heading and the slug (*affine-berthelot-rig-points*) follow; the old slug is cited by no README in the tree, and the consumer line (line 11901) carries the new one.
- C01 (locator of R2.12 (i)): repaired. Line 8173 reads "(Zavyalov-PD, Theorem 2.7.1, pp. 25–26, for (ii); Theorem B.9, p. 90, for (i), on which the proof of Theorem 2.7.1 rests.)".
- C02 ([deJ] reference entry): repaired. Line 12510 ends "(cited through Conrad-MR as [deJ] at R2.9; Lemma 7.1.9, p. 78, is cited directly at R2.14)".
- N01 (proposed names in backticks): repaired. The five "Suggested names:" lines are in italics.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R2.14 *affine-berthelot-rig-points* (hypotheses) | `A = R`; `R[[q]]`; `R⟨T⟩`; `R[[q]]⟨T⟩`; `R/(π)`; `A = K` with `π` a unit | `I = (π)`, `(π, q)`, `(π)`, `(π, q)`, `0`; `A/I = κ`, `κ`, `κ[T]`, `κ[T]`, `κ`: all finitely generated; `K` is excluded since `π ∉ I` | hypotheses equal deJ §7.1's (noetherian adic, `A/I` finitely generated over the residue field) | none |
| R2.14 (i), (ii) | `A = R`; `R[[q]]`; `R⟨T⟩`; `R/(π)` | one point, `K` one maximal ideal; open disc points ↔ irreducible distinguished polynomials, `R[[q]][1/π]/(q^n) = K[q]/(q^n)`, completion `K[[q]]`; closed disc ↔ maximal ideals of `K⟨T⟩`; `A[1/π] = 0`, empty space | holds; deJ Lemma 7.1.9, p. 78 (deJ line 2553), residue field equality at deJ lines 2566–2569 | none |
| R2.14, "continuous iff `π ∈ I`" | noetherian adic `A` | `I` = set of topologically nilpotent elements = radical of any ideal of definition; `R → A` continuous iff `π` topologically nilpotent | holds | none |
| R2.14, Check on complete local `A` | `A = R[[q]]`, `A = O_L` for `L/K` finite | `I = 𝔪_A`; `A/𝔪_A` a field, finitely generated over `κ` iff finite (Zariski's lemma); `κ_L/κ` finite | holds; the consumer's case is covered | none |
| F0.10 *proper-formal-higher-direct-images* | identity of `Spf ℤ_p`; `p`-adic `P¹_{ℤ_p}`, `O(−2)`; `Spf ℤ_p⟨T⟩ → Spf ℤ_p` | `O ≅ lim ℤ/p^{k+1}`; `H¹ = lim ℤ/p^{k+1} = ℤ_p`, `N_k = p^{k+1}ℤ_p`, `pN_k = N_{k+1}`; `H⁰ = ℤ_p⟨T⟩` not finite | holds; unchanged since the last head except the italics | none |
| F0.11 *reduction-finite-ideal-type* (sampled) | `Spf O_C`, `J = (ϖ)`, `(ϖ²)`; `Spf ℤ_p⟦T⟧`; `T = Spec 𝔽_p[ε]/(ε²)` | both radicals `𝔪_C`, `X_red = Spec k`; `√(p, T) = (p, T)`, `X_red = Spec 𝔽_p`; `id_T` does not factor through `Spec 𝔽_p` | holds; `IsAdic.radical_eq` states `I.radical = J.radical` for two ideals defining the topology | none |
| R2.12 *reduced-special-fibre-models* | disc and its `(T, ϖ)` blow-up; `Sp ℚ_p(√p)` | fibres `A¹` and `A¹ ∪ P¹`, both reduced, rig-isomorphism not an isomorphism; rank-2 `A ⊆ ℤ_p[√p]` with `A/p` reduced would be étale: none | holds; (i) Thm B.9 p. 90, (ii) Thm 2.7.1 pp. 25–26 | none |
| R2.13 *smooth-generic-fibre-algebraization* | `O_K⟨T⟩`; `O_K⟨T,U⟩/(TU−ϖ)` | `A = O_K[T]`; `A[1/ϖ] = K[T^{±1}]`, dimension 1, `ϖ`-torsion free | holds; Lemma B.5, pp. 88–89; unchanged except the italics | none |
| consumer line for R2.14 | CompletedCohomologyAndLocalGlobalCompatibilityPartII on main | §5.2 (line 329) and §6.1 (line 385) carry the point clause as `gap:berthelot-points-components`; its contract (line 610) is the complete local case, the first Check of R2.14 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R2.12 | AdicSpacesPartII §R1.1 *rigid-analytic-space* | yes, at this head (heading line 8402, unit line 8472) | yes: Tate rigid `K`-spaces, the target category of (ii) | unchanged since the last head |
| §R2.13 | AdicSpacesPartII §R0.16 | yes (line 5692) | yes: smooth morphisms and their relative dimension | unchanged since the last head |
| §R2.14 | AdicSpacesPartII §R1.1 *rigid-analytic-space* | yes | yes: rigid points, residue fields, local rings | — |
| §R2.13 (remark, not a need) | AdicSpacesPartIV F1.5 *elkik-lifting-algebraisation* (b) | yes, on main | described correctly | no supplier edge |
| §F0.11 | Tau Ceti `IsAdic.radical_eq` | yes, `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean` | yes | library |

- Source locators checked against the text this round: 3 (deJ Definition 7.0.1, deJ line 2427; §7.1 standing hypotheses, deJ lines 2437–2442, printed p. 75; Lemma 7.1.9 and the start of its proof, deJ lines 2553–2585, printed pp. 78–79). The EGA III₁ and Zavyalov locators of F0.10, R2.12 and R2.13 were checked at the previous head and those passages changed only in typography and in the R2.12 locator sentence, whose two locators (Thm 2.7.1, Thm B.9) were both read then.
- Seeded sample: of the fifteen targets, only *reduction-finite-ideal-type* (F0.11) lies in changed text; it cites no source and its derivation was recomputed (row above). The other fourteen lie in untouched text the change does not affect.
- Library declarations opened at the pin: Tau Ceti `IsAdic.radical_eq` (statement `I.radical = J.radical` under `IsAdic I`, `IsAdic J`).
- Cross-roadmap citations resolved: AdicSpacesPartII §§R0.16, R1.1 (this head); the consumer sections of SchemeKTheoryOperationsPartII (§4.7 cites §F0.10), ClassicalAdicEtaleCohomologyPartII (§§1.4, 1.6 cite §R2.13; §§1.7, 5.1 cite §R2.12), DiamondsAndVStacksPartII (D9.7, D11.1 and the contract naming F0.11) at this head; CompletedCohomologyAndLocalGlobalCompatibilityPartII on main.
- Record: 232 insertions and one changed line (the [deJ] reference entry, a sentence added inside its parenthesis); no heading, layer or item of the README at the merge base is removed or renamed; `Suggested.lean` is unchanged.
- Automatic checks: every check passed. Dependency check output: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 22 `sorry` warnings, no error, no other warning.
- Pull request text: the table row "AdicSpacesPartIII | §F0.10, §F0.11, §§R2.12–R2.14 | …" and the row for `finite-ideal-formal-schemes` agree with this head; the description says the pull request revises suppliers by adding units, which is what the folder shows.
- Overlap check: read AdicSpacesPartII (this head), AdicSpacesPartIV, ClassicalAdicEtaleCohomology and AdicEtaleGeometry (main); nothing shared beyond what the last review recorded (ClassicalAdicEtaleCohomology owns the relative-curve reduced fibre theorem and R2.12 the absolute case over algebraically closed `K`; AdicSpacesPartIV F1.5(b) owns noetherian Elkik algebraisation and R2.13 the rank-one case). The other open pull requests that touch this pull request conflict in other folders only, not in `TauCetiRoadmap/AdicSpacesPartIII/`.
- Source independence: changed passages only. 9 passages compared with 3 sources (EGA-III-1, Zavyalov-PD, deJ), none shared; the widened R2.14 hypothesis is written in the roadmap's own terms ("affine object of `FS_R`"). Largest share EGA-III-1, 4 of the 8 locators in the changed text. No layer is added, removed or reordered, so contents were not compared.
- Research link: R2.12–R2.13 are the reduced-fibre and refined Elkik inputs of Zavyalov's mod-p Poincaré duality (Zavyalov-PD, 2024, §2.7 and Appendix B); R2.14 is de Jong's (1995) Lemma 7.1.9 on Berthelot generic fibres, used for generic fibres of deformation rings. The roadmap's headlines are Raynaud's, Kiehl's and Köpf's theorems (README summary and the sources read).

## Not verifiable

- none (BL-II is settled as uncertified, and no changed passage cites it).

## Source issues

- none

## For the human reviewers

- none
