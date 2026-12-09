# Review of LocallyAnalyticRepresentationsOfLocalGroups (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `6efc72c`. The change closes the supplier gap for Kostant's theorem for split reductive groups by citing the new ArithmeticLocallySymmetricSpaces ALS.4.14. That section states what 4.6 needs, including the opposite positive system and the products ∏_σ gl_n of Layer 4, and the supply runs downward with no cycle; the statement of 4.6 is unchanged and was recomputed on GL_2 and GL_3. Accepted with one small correction (the scope section still names only ALS.4.5) and no format notes; the previous review raised no finding, and nothing is left for a human to decide.

## C01 — The scope section still names only ALS.4.5 as the source of Kostant's theorem, although 4.6 now rests on ALS.4.14

The Lie theory bullet of the scope section, line 1648, is the one place that says which roadmap states what. It still ends "Kostant's theorem on the cohomology of a nilradical over a splitting field (ArithmeticLocallySymmetricSpaces ALS.4.5)". The changed lines 799, 801, 815 and 1731 now cite ALS.4.14 for the case of an arbitrary split connected reductive group, which is the case Layer 4 uses. A reader looking in the scope section for the owner of that case finds only the splitting-field version. The smallest repair would end the bullet "… over a splitting field and for an arbitrary split connected reductive group over a field of characteristic zero (ArithmeticLocallySymmetricSpaces ALS.4.5 and ALS.4.14)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 4.6, lower radical H_q(𝔫_P⁻, L(λ)) (citation changed) | GL_2, λ = (k, 0); GL_3, P = B, λ = 0 | H_0 = (k, 0) = 1·λ; H_1 = 𝔫⁻ ⊗ (0, k) = (−1, k + 1) = s·λ; GL_3: H_1 weights −α_1, −α_2 = s_i·0, H_3 = −2ρ = w_0·0 | holds |
| 4.6, upper radical H_q(𝔫_P, L(λ)) | GL_2, λ = (k, 0); GL_3, P = B, λ = 0 | H_0 = (0, k) = w_0λ; H_1 = (1, −1) + (k, 0) = (k + 1, −1) = −(s·(0, −k)); GL_3: H_1 weights α_i = −(s_i·0) | holds |
| 4.6, P = B identity −(w·(−w_0λ)) = w_0(w′·λ) | general w; GL_2, w = s | both sides ww_0λ − wρ + ρ (w_0ρ = −ρ); GL_2: s(−1, k + 1) = (k + 1, −1) on both sides | holds |
| 4.6 for 𝔫_P⁻ through ALS.4.14 with B⁻, P⁻ ⊇ B⁻ | opposite system, ρ⁻ = −ρ | W^(P⁻) = W^P (w⁻¹(−α) B⁻-positive iff w⁻¹α > 0); w·⁻(−λ) = −(w·λ); dual of V^M of B_M⁻-weight −(w·λ) is V^M_(w·λ) | holds |
| ALS.4.14 as the contract restates it, against the plan's needs | ∏_σ GL_2 over E, L = ℚ_p(√p); P = H; SO(3) over ℝ | GL_2 × GL_2 split connected reductive: covered; P = H: W^P = {1}, H⁰ = V_λ; SO(3)/ℝ has no Borel: excluded | holds; matches the needs |
| ALS.4.14, its Check SL_2, λ = 0 (used through 4.6) | SL_2, P = B | s·0 = s(ρ) − ρ = −2ρ = −α; H¹(𝔫, E) = 𝔫^* of weight −α, one-dimensional | holds |
| 4.6 against SCH11 Théorème 4.10, (4.40)–(4.42) | printed p. 82 (SCH11 lines 1765, 1797–1804) | homology and cohomology sums over ℓ(w) = q with w·λ P-dominant; for dominant λ that is w ∈ W^P | holds |
| Supply direction of the new citation | ALS.4.14 needs; merge order | needs ALS.4.5, ALS.F.5, ALS.F.7; the ALS README never cites this roadmap; ALS at line 64, this roadmap at 276 | no cycle |

- Previous review (at the head of another pull request): no finding. Its deferred item, minimality of the needs of barrelled-banach-steinhaus and compact-type-tensor, is repaired on the board: the plan's needs are now the README's contract sentences (lines 1679, 1681). This change does not touch it.
- Source locators checked: 1, the sampled target 4.6 (SCH11, Théorème 4.10, p. 82). The other fourteen sampled targets lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved: ArithmeticLocallySymmetricSpaces ALS.4.5 (on main and at this head) and ALS.4.14 (added by this pull request, at this head). ArithmeticLocallySymmetricSpaces is on main. No other open pull request defines or changes ALS.4.14. CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 (on main) leaves the finite-type case to ALS.4.5, so it is no second owner.
- Record: no layer, heading, item, section tag or Lean declaration removed, retitled or renumbered. The 11 layer ids at the merge base are all present.
- Gap bookkeeping, for the operator: the README no longer uses gap:kostant-split-reductive, but the plan's gaps on the board still list it. The folder's generated STATUS.md (Layer 4 entry) still says that 4.6 waits on it. ALS.4.14 states the content of that gap's needs sentence. The other six declared gaps are unchanged.
- Automatic checks: all pass except the check for files changed outside the folder (set aside below). `gate --depcheck`: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged and declares nothing.
- Overlap check: read LocallyAnalyticDistributionsPartII, CompletedCohomologyAndLocalGlobalCompatibility, SmoothRepresentationsOfLocalGroups, PadicHodgeParametersInLocallyAnalyticRepresentations and PadicLocalLanglandsForGL2QpPartII (the third list is empty). None states Kostant's theorem or Kostant homology. Kostant's theorem is owned by ArithmeticLocallySymmetricSpaces ALS.4.5/ALS.4.14 and cited here; Kostant homology of nilradicals is owned here (4.6). Nothing else is shared.
- Downstream use: 4.6 for 𝔤 = ∏_σ gl_n over E, 5 clauses: split reductive group with P ⊇ B → Layer 4 conventions and ReductiveGroups Layer 1; L(λ) algebraic, λ ∈ X dominant → ReductiveGroups §9A item 5; Kostant cohomology for arbitrary split groups → ALS.4.14; opposite system → ALS.4.14 with B⁻; homology–cohomology duality → 4.6's own step.

Source independence: changed passages only. 2 passages (the changed clause of 4.6 and the ALS.4.14 contract sentence) were compared with SCH11 Théorème 4.10; none is shared. The largest share is DING25 (65 of about 280 locators at the last full review; no locator changed). Contents were not compared, since no layer was added, removed or reordered.

Research link: Layer 4's Kostant homology (4.6) feeds Schraen's spectral sequence (Schraen 2011, Théorème 4.10, Corollaire 4.9) and Ding's computation of Ext¹(π_alg(φ, h), π_1(φ, h)) for GL_n(L) (Ding 2024, §3.1), the GL_n-side input of PadicHodgeParametersInLocallyAnalyticRepresentations. This rests on the README's summary and on SCH11 p. 82.

## Not verifiable

- none: the one source locator in the changed text (SCH11) was read.

Automatic checks set aside as false positives: the check for files changed outside the folder flags the other 36 roadmap folders that this pull request also revises, which are its own.

## Source issues

- none

## For the human reviewers

- none
