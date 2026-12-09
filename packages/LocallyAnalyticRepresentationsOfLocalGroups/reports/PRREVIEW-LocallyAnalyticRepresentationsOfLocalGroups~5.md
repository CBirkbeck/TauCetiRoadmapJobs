# Review of LocallyAnalyticRepresentationsOfLocalGroups (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `6efc72c`. The four changed lines replace the declared supplier gap for Kostant's theorem on split reductive groups by a citation of ArithmeticLocallySymmetricSpaces ALS.4.14, which this pull request adds; that section was read at this head and states exactly what 4.6 uses (an arbitrary split connected reductive group in characteristic zero, any parabolic containing a Borel, hence also the opposite positive system), and the formulas of 4.6 were recomputed on GL_2 and checked against Schraen's Théorème 4.10. Accepted with one small correction, carried over from the previous review and not yet made (the scope section still names only ALS.4.5), and no format notes; nothing is left for a human to decide.

## C01 — The scope section still names only ALS.4.5 as the source of Kostant's theorem, although 4.6 now rests on ALS.4.14

The Lie theory bullet of the scope section (line 1648) is where a reader looks for which roadmap states what. It still ends "Kostant's theorem on the cohomology of a nilradical over a splitting field (ArithmeticLocallySymmetricSpaces ALS.4.5)". The changed lines (799, 801, 815, 1731) now cite ALS.4.14 for an arbitrary split connected reductive group, which is the case Layer 4 uses (products ∏_σ gl_n over E are not a base change of a Weil restriction from a number field), so the bullet names the owner of a case the roadmap does not use and omits the owner of the one it does. The previous review raised the same point; the folder is unchanged since. The smallest repair would end the bullet "… over a splitting field and for an arbitrary split connected reductive group over a field of characteristic zero (ArithmeticLocallySymmetricSpaces ALS.4.5 and ALS.4.14)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 4.6, H_q(𝔫_P⁻, L(λ)) ≅ ⊕ V^M_(w·λ) (citation changed) | GL_2, P = B, λ = (k, 0) | H_0 = V/𝔫⁻V = (k, 0) = 1·λ; H_1 = 𝔫⁻ ⊗ V^(𝔫⁻) = (−1, 1) + (0, k) = (−1, k+1); s·λ = s(k+½, −½) − ρ = (−1, k+1) | holds |
| 4.6, H_q(𝔫_P, L(λ)) ≅ ⊕ (V^M_(w·λ^∨))^∨ | GL_2, λ = (k, 0), λ^∨ = (0, −k) | H_0 = (0, k) = −λ^∨; H_1 = (1, −1) + (k, 0) = (k+1, −1); −(s·(0, −k)) = −(−k−1, 1) = (k+1, −1) | holds |
| 4.6, P = B identity −(w·(−w_0λ)) = w_0(w′·λ), w′ = w_0ww_0 | general w; GL_2, w = s | left: ww_0λ − wρ + ρ; right: w_0(w_0ww_0(λ+ρ) − ρ) = ww_0λ − wρ + ρ; GL_2: both (k+1, −1) | holds |
| ALS.4.14 as cited, against what 4.6 uses | hypotheses read at this head; GL_2 Check; P = H | E char 0, H split connected reductive, P ⊇ B any Borel: covers B⁻ and ∏_σ GL_n; H¹ = (−1, k+1) agrees with row 1's dual; P = H gives H⁰ = V_λ | holds; matches the former gap's needs sentence |
| Contract sentence for ALS.4.14 (line 1731) | compared with the section's text | both: statement of ALS.4.5 for arbitrary split group, char 0, P = MN ⊇ B; proof by descent to finitely generated E₀ ↪ ℂ | faithful |
| 4.6 against SCH11 Théorème 4.10, (4.40)–(4.42), p. 82 | SCH11 lines 1765, 1789–1804 | printed page 82; sums over ℓ(w) = q with w·λ dominant for the Levi, in cohomology and (dualised) homology; for dominant λ this is w ∈ W^P | holds |
| Direction of supply of the new citation | ALS.4.14 Needs line; merge order | needs ALS.4.5, ALS.F.5, ALS.F.7 only; the ALS README does not name this roadmap; ALS at position 64, this roadmap at 276 | downward, no cycle |

- Previous review's remarks: no finding; its small correction C01 (scope bullet at line 1648) is not repaired, since the folder is unchanged since the head it read; raised again above as C01.
- Source locators checked against the text: 1 (the sampled target 4.6: SCH11 Théorème 4.10 and (4.40)–(4.42), printed p. 82). The other fourteen sampled targets lie in untouched text the change does not affect; no locator is flagged unverified in the changed text.
- Cross-roadmap citations resolved: 2 (ArithmeticLocallySymmetricSpaces ALS.4.5, on main and at this head; ALS.4.14, added by this pull request, read at this head). ArithmeticLocallySymmetricSpaces is on main; ALS.4.14 itself reaches main with this pull request.
- Record: the README at the merge base and the head have the same 11 layers; no heading, item, section tag or Lean declaration is removed, retitled or renumbered.
- Automatic checks: all passed. Dependency check output: `depcheck: 47 roadmaps, 183 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged by the pull request and declares no theorem (its docstring names the headline theorems as not statable), so there is no `#check` comparison and no one-tactic probe to run.
- Gap bookkeeping, for the operator: the README no longer uses gap:kostant-split-reductive, while the plan's gaps on the board still list it and the generated `STATUS.md` still mentions it; ALS.4.14 states the content of that gap's needs sentence. The other six declared gaps are untouched.
- Pull request text: the title and description (53 gaps closed, README files only, ALS.4.14 among the new units, no Lean change) agree with this folder's change; nothing about this folder is contradicted or left out.
- Overlap check: read LocallyAnalyticDistributionsPartII, CompletedCohomologyAndLocalGlobalCompatibility, SmoothRepresentationsOfLocalGroups, PadicHodgeParametersInLocallyAnalyticRepresentations and PadicLocalLanglandsForGL2QpPartII (the third list is empty) for the object the change touches; Kostant's theorem is owned by ArithmeticLocallySymmetricSpaces ALS.4.5/ALS.4.14 and cited here, Kostant homology of nilradicals is owned here (4.6); nothing else shared.
- Downstream use: 4.6 for 𝔤 = ∏_σ gl_n over E, 5 clauses: split reductive group with P ⊇ B → Layer 4 conventions, ReductiveGroups Layer 1; L(λ) with λ dominant → ReductiveGroups §9A item 5; Kostant cohomology for an arbitrary split group → ALS.4.14; opposite positive system → ALS.4.14 applied to B⁻; homology–cohomology duality → 4.6's own step (needs 4.1).

Source independence: changed passages only; 2 passages (the changed clause of 4.6 and the ALS.4.14 contract sentence) compared with 1 source (SCH11, Théorème 4.10), none shared; largest share DING25 (65 of about 280 locators at the last full review; no locator changed); contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's Kostant homology (4.6) feeds Schraen's spectral sequence (Schraen 2011, Corollaire 4.9 and Théorème 4.10) and Ding's computation of Ext¹ of locally analytic GL_n(L)-representations (Ding 2024), which Layers 8–10 state; rests on the README's summary and on SCH11 p. 82.

## Not verifiable

- none: the one source locator in the changed text (SCH11) was read.

## Source issues

- none

## For the human reviewers

- none
