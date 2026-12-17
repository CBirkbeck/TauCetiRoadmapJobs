# Review of LocalFactorsOfTwistsAndTypes (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `2eed295`. The corrected locators were read again in the sources and are right: 4.1 (iii) is Zelevinsky's §3.1 (pp. 180–181), with Proposition 3.4 for the two-block parabolics; in 6.4, Henniart's Théorème 1.1 (1993, p. 340) has generic twists of rank `n − 1` only, the Remarque after the Corollaire has the supercuspidal twists of ranks `1 ≤ r ≤ n − 1`, and Lemme 3.5 runs over pp. 347–348; the gloss of ThetaKernelsForUnitaryDualPairs §3.47 matches that section. There is no finding, so the verdict is accepted, with two format notes and no small correction; nothing is left for a human to decide.

## N01 — Zelevinsky's paragraph 3.1 is cited without a section sign

In the route of 4.1 (line 448) and in the References (line 953, "Theorems 4.2, 6.1, 9.3 and 9.7, 3.1, Propositions …") the bare "3.1" reads as a Theorem 3.1, which the paper does not have: 3.1 is the paragraph that defines `⟨Δ⟩` and records its Jacquet module, and the first theorem of §3 is 3.5. "§3.1" in both places would avoid this.

## N02 — "proved by Lemme 3.5" in 6.4 (line 654) compresses Henniart's §3.5

§3.5 deduces the Remarque from Théorème 1.1 together with Lemme 3.5; the lemma alone only passes from supercuspidal twists of ranks `≤ n − 1` to generic twists of rank `n − 1`. "Deduced from Théorème 1.1 by Lemme 3.5" would say this exactly.

## Previous findings

- The previous review, of this same head, had no finding. Its small correction (the description gave no order against #3027, whose head conflicts in this README) is settled by the description as it stands: its shared-folders paragraph lists this folder as also changed by #3027 and says that no order is fixed and that whichever of the two merges second is rebased onto the first. Its two format notes stand unchanged as N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.1 (iii), locator Zelevinsky §3.1, pp. 180–181 | `GL₂`, `Δ = [ν^{−1/2}, ν^{1/2}]`; one-term `Δ = [ρ]` | `⟨Δ⟩ = ν^{1/2}·ν^{−1/2}∘det = 1` (§3.2, `k = 1`); `r_B(1) = δ_B^{−1/2} = ν^{−1/2} ⊗ ν^{1/2}` = clause (iii); `[ρ]`: `ρ` both sides | holds; Zel80 lines 635–650, running head 181 at line 647 | none (N01) |
| Gloss: Proposition 3.4, p. 181, two-block parabolics | `GL₂`, `l = 1`, `m = 1`; `ρ` of `GL₂`, `Δ = [ρ, νρ]`, `l = 1` | `⟨[ν^{−1/2}]⟩ ⊗ ⟨[ν^{1/2}]⟩`, equal to §3.1's value; `m = 2 ∤ 1`: Jacquet module `0` | holds; Zel80 lines 664–686 | none |
| 6.4: Théorème 1.1 = generic `π, π′`, generic twists of rank `n − 1`, no central-character hypothesis | `n = 2`; `n = 3` | `n = 2`: rank 1, all characters, coincides with the Remarque. `n = 3`: twists include `χ₁ × χ₂` and `χSt`, not only supercuspidals; no `ω` hypothesis in the statement | holds; Hen93 lines 77–82, head "340" at line 73 | none |
| 6.4: Corollaire = supercuspidal `π_i`, `ε`-factors, ranks `1 … n − 1` | `π`, `τ` supercuspidal, `r < n` | `L(π × τ) = L(π^∨ × τ^∨) = 1`, so `γ = ε` (Hen02 §1.4 Remarque); Corollaire states `ε`-equality | holds; Hen93 lines 85–90, Hen02 lines 98–111 | none |
| 6.4: Remarque = supercuspidal twists, ranks `1 … n − 1`, `γ`-factors; Lemme 3.5, pp. 347–348 | `n = 3`, `τ = χSt` | `γ(π × χSt) = γ(π × χν^{−1/2})·γ(π × χν^{1/2})`: rank-1 data give the generic rank-2 twist; lemma's hypothesis on p. 347, conclusion on p. 348 | holds; Hen93 lines 97–101, 386–396 (page break at 392–393) | none (N02) |
| 6.4 and route: Henniart 2002 §1.9 Corollaire, p. 592 | statement | generic `π, π′ ∈ A(n)`, `γ` equal for `r = 1 … n − 1`, `ρ ∈ A₀(r)` ⇒ `π = π′`, citing [3, Thm 1.1] | holds; Hen02 lines 208–213, head 592 at line 196 | none |
| 6.5 (affected: uses 6.4 through the Corollaire) | `n = 2` | supercuspidal `π`, `π″`: equal `ε` against characters (`r = 1`) and equal `ω` ⇒ `π″ ≅ π`; hypotheses of 6.4 are met | consistent with the changed 6.4 | none |
| Downstream gloss, ThetaKernelsForUnitaryDualPairs §3.47 | `ν` ramified; unramified `ν(ϖ) ≠ 1`; `ν = 1` | §3.47 *irreducibility* bullet: `Θ`, `Θ′` irreducible for the first two; `ν = 1` not covered there, and the gloss now excludes it | matches | none |
| Headline `satake_bound_gl` (unchanged) | `n = 1`; `n = 2`, trivial representation | `n = 1`: `|α| = 1 = Q⁰`. `n = 2`: `α = (q^{1/2}, q^{−1/2})`, bound `q^{±1/2}` attained | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.5.2 *segment-representations* | yes, on main (label *segment-representations*) | yes: segments and their two representations | Needs line unchanged |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.2.2 *geometric-lemma* | yes | yes | unchanged |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.3.3 *casselman-criterion* | yes | yes, for (v) | unchanged |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.5.1 *mirabolic-derivatives* | yes | yes | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes | yes: Whittaker uniqueness | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 | yes | yes: Whittaker realisation | unchanged |
| 6.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.1–AL.3.3.2 | yes (AL.3.2.1–3, AL.3.3.1–2) | yes: integrals, convergence, `L`-factor, induction, functional equation | unchanged |
| 6.4 | SmoothRepresentationsOfLocalGroups §SR.5.1 *mirabolic-derivatives* | yes | yes | unchanged |
| Downstream consumers | ThetaKernelsForUnitaryDualPairs §3.47 | yes, at this head | yes: irreducibility for `ν` ramified or `ν(ϖ) ≠ 1` | a consumer, not a Needs |

- Source locators checked against the text: 9 (Zelevinsky 1980 §3.1, §3.2, Proposition 3.4; Henniart 1993 Théorème 1.1, Corollaire, Remarque, §3.5 with its lemma; Henniart 2002 §1.4, §1.9 Corollaire). In the OCR of Henniart 1993 the first line of the Remarque and the label line of Lemme 3.5 are lost; their content is fixed by §3.5's own sentence (Hen93 lines 386–391) and by Henniart 2002 §1.9.
- Library declarations opened: none needed; the change touches no Lean statement and `Suggested.lean` is as on `main` (four declarations, elaborated types as before).
- Cross-roadmap citations resolved: 9 table rows, against `main` at `b7f7393` and this head.
- Base against head: 7 layers, none removed, retitled or added; no heading and no declaration removed; nothing changed outside the pull request's own folders.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 123.
- Seeded sample: it falls in the change at 4.1 (rows 1–2) and 6.4 (rows 3–6), and in affected text at 6.5 (row 7); the other sampled targets are untouched and unaffected by the change.
- Pull request's text: the two bullets for this folder and "No section is added, renumbered or relabelled" agree with the head.

Overlap check: read SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors, BaseChangeAndGaloisRepresentationsForUnitaryGroups, ThetaKernelsForUnitaryDualPairs and FiniteReductiveGroups; the changed passages concern the Zelevinsky classification (owner: this roadmap, 4.1; SmoothRepresentationsOfLocalGroups owns the segment representations it cites) and the local converse theorem (owner: this roadmap, 6.4); nothing else shared. #3027 changes the same README; the description states that whichever merges second is rebased.

Source independence: changed passages only; 5 passages (the 4.1 locator sentence, the 6.4 attribution, the 6.4 route parenthesis, the two References entries) compared with 3 sources (Zelevinsky 1980, Henniart 1993, Henniart 2002), none shared beyond labels and page numbers; largest share in the change Henniart 1993, 4 of 9 locators; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 4 and 6 state the Zelevinsky classification (Zelevinsky 1980), the local converse theorem (Henniart 1993; Jacquet–Liu 2018; Chai 2019) and the characterisation of the local Langlands correspondence for `GL_n` by `ε`-factors of pairs (Henniart 1993, 2002); rests on the README and on the three sources read.

## Not verifiable

- none: every source the changed passages cite was read (Zelevinsky 1980 and Henniart 2002 from Numdam, Henniart 1993 from GDZ).

## Source issues

- none

## For the human reviewers

- none
