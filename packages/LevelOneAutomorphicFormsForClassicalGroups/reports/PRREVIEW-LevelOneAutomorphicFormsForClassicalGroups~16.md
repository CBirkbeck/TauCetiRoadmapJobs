# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `cb1d41f`. Accepted, with no finding. The one change of this pull request's own repairs the previous small correction: the contract that asked ReductiveGroups for the comparison of the split special orthogonal group schemes with the pinned Chevalley–Demazure groups is now a citation of ReductiveGroups §9B.6, and I checked that §9B.6 on `main` states that comparison for the same two forms, with the `ℤ₂`-points following as the bullet says. The other changed lines are the generated status and progress files, identical to `main`'s. One small correction (the six supplier gaps the roadmap already has on `main`) and two format notes on untouched text; none blocks. One bookkeeping fact is left to the human reviewers.

## C01 — Untouched text: six statements are still asked of suppliers rather than cited

The roadmap has these six on `main` already, so they do not block; they are listed once. A reader of the sections that use them (§4.7 and §8.5 among them) cannot find the statement the *Needs:* line relies on, because the supplier contracts say the supplier "must provide" it: the `Sp_{2g}` adelic lift at level one (AutomorphicFormsOnReductiveGroups, line 3051), Gross's rationality of volumes (AutomorphicSpectralTheory, line 3103), the packet character of the scalar lowest-weight module (ModularityAndLanglandsExtensions, line 3123), Böcherer's criterion for the theta image (MetaplecticAutomorphicForms, line 3144), the units among integral spinor norms at `p = 2` (GeometryOfNumbersAndQuadraticArithmetic, line 3169) and the average characteristic polynomial of Conway's group (CFSGBasicProperties, line 3219).

The repair is the one this pull request applied to the orthogonal comparison: where the supplier already states it, cite the section; otherwise state it in the supplier as a new section at the end of its layer and cite that, or state it in this roadmap when it is special to it. A separate pull request is the natural place.

## N01 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1476) and the label "4.17 The masses of Sp₁₆" (line 1555) name masses the text says are not determined

§4.13 says the masses of `SO₁₅`, `Sp₁₄`, `SO₁₆`, `SO₁₇` and `Sp₁₆` "are not determined in this roadmap" (line 1480). The headings could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## N02 — Untouched text: §1.6 does not name the Tau Ceti declarations that now realise its first two items

At the pin, `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean` has `TauCeti.ModularForm.ClassicalWeightVector` (the set `W_m` by doubled coordinates), `ClassicalWeightVector.ofDoubledCoords` and `doubledCoords` (the bijection of the first bullet), `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero` (the second bullet). §1.6 (line 286) would carry an *In Tau Ceti:* line with these names after its statement; the statement and the third bullet, which is not proved, stay as they are.

## Previous findings

The previous review (at `cb1d41f`) had no finding. Its two non-blocking remarks:

- C01 (`gap:split-orthogonal-regular-form` already provided by ReductiveGroups §9B.6) — repaired: "ReductiveGroups Layer 9 with the identification of §9B.6" (lines 230–231); contract bullet "ReductiveGroups §9B.6: the identification of the special orthogonal group schemes over `ℤ` …" (lines 3230–3234). No new problem.
- N01 (headings 4.13 and 4.17) — not repaired: lines 1476 and 1555 unchanged; stands as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 *Needs:* (lines 230–231) | ReductiveGroups Layer 9, §9B.6 | yes, on `main` (heading "9B.6 Orthogonal groups of a quadratic module and the Dickson invariant", under "Split forms and the pinned models") | yes | `SO(q_{2n+1})` ≅ pinned adjoint `B_n` model, `SO(q_{2n})`, `n ≥ 2`, ≅ pinned `D_n` model, over `ℤ`; supplier's consumer list names this roadmap for §§9B.5–9B.6 |
| Supplier contract bullet (lines 3230–3234) | ReductiveGroups §9B.6 | yes | yes | same statement; the pull request does not change the ReductiveGroups folder |
| §1.3 *Needs:* (line 231) | AutomorphicFormsOnReductiveGroups §2.4 | yes (unchanged since the previous review) | yes | discrete-series criterion; clause untouched by this change |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract bullet: the two forms are §9B.6's `q_l` | `n = 1` odd; `n = 2` even | README: `x₁x₃ + x₂²`, `x₁x₄ + x₂x₃`; §9B.6: `Σ_{i≤n} x_i x_{l+1−i}` (+ `x_{n+1}²`) gives `x₁x₃ + x₂²`, `x₁x₄ + x₂x₃` | agree | none |
| Contract bullet: "adjoint `B_n` datum" | `n = 1` | §9B.6: `SO(q₃) ≅ PGL₂`, lattice `ℤε₁` spanned by weights `±ε₁, 0`; simply connected datum would give `SL₂` | adjoint is right | none |
| Contract bullet: `n ≥ 2` in even rank | `n = 1`; `n = 2` | §9B.6: `SO(q₂) = 𝔾_m`, no roots; README Check: `SO(x₁x₂)(ℤ_p) = {diag(t, t⁻¹)}`; `SO₄` is `D₂`, the smallest group §1.3 permits | consistent; restriction loses nothing used | none |
| Contract bullet: "`ℤ_2`-points follow by base change", against §1.3's "determinant one" points | even rank over `ℤ₂`; `q = xy` over `𝔽₂` | §9B.6: `SO = ker D_q`, `det = (−1)^{D_q}`; over `ℤ₂` (connected, `−1 ≠ 1`) `D = 0 ⇔ det = 1`; over `𝔽₂` swap has `det = 1`, `D = 1` | agree for `R = ℤ_p`, which is all §1.3 claims | none |
| §9B.6 root map lies in `SO(q₃)` over `ℤ` | `x_{ε₁}(a)` | `(x₁ + 2ax₂ − a²x₃)x₃ + (x₂ − ax₃)² = x₁x₃ + x₂²` | preserved, integral entries | none |
| §1.3 Check on the odd form, against §9B conventions | `q₃ = x₁x₃ + x₂²` | README: polar Gram determinant `−2`; computed `det [[0,0,1],[0,2,0],[1,0,0]] = −2`; supplier: `disc' = −1`, a unit | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `cb1d41f`.

- Source locators checked against the text: none of the fifteen seeded targets lies in a changed passage and the diff changes no source locator; CT20 §3.2 (CT20 lines 1169–1176) was opened for the wording comparison of the changed bullet.
- Library declarations opened at the pin: `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean` (`ClassicalWeightVector`, `ofDoubledCoords`, `IsRegular`, `isRegular_iff_no_repeated_coordinates_except_central_zero`), for N02. No `RepresentationRing` module exists at the pin, so §1.2 needs no such line yet.
- Cross-roadmap citations resolved: ReductiveGroups §9B.6 and its Conventions for §§9B.5–9B.8 on `main` (`8ee26d4`) and at this head (the pull request does not change that folder); the citation resolver lists nothing unresolved.
- Automatic checks: all passed, including the targeted build; six gaps inherited from `main` (C01). Dependency check output: `depcheck: 33 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). `Suggested.lean` is unchanged since the merge base, so no signature comparison or one-tactic probe was due.
- The roadmap as a record: against the merge base the folder differs in the README only (17 insertions, 16 deletions); 8 layers at both, no heading or id removed. `STATUS.md` and `PROGRESS.md` are identical to `main`'s.
- Pull request's text: the sentence on this roadmap (gap split-orthogonal-regular-form becomes a citation of ReductiveGroups §9B.6, named in the *Needs:* line of §1.3 and in the supplier contract) holds at this head; the counts hold (38 READMEs and four Lean files changed; 61 new units in the table's 13 suppliers); another open pull request does edit this README for other gaps, as the description says, and the heads do not conflict in it.
- Overlap facts: two ids this pull request adds elsewhere are also added by other open pull requests (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17): the second to merge renumbers its addition and its citations. This README cites neither. The pull request's live head has moved past `c55486b`; this report is of `c55486b`.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass (on `main`; the closest open ones are revisions of the last, and the list by results and headings is empty); nothing shared. The split orthogonal group schemes and their pinned comparison are owned by ReductiveGroups §9B.6.

Source independence: changed passages only; 2 passages (the §1.3 *Needs:* clause and the ReductiveGroups contract bullet) compared with 1 source (CT20 §3.2), none shared; largest share CT20, 122 of 182 source-key citations; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice. §3.4 is the archimedean input of CT20 §5.2. Rests on the README's sources.

## Not verifiable

- Conrad's *Reductive Group Schemes*, Appendix C, which ReductiveGroups §9B.6 cites for its structure statements, was not opened (it is not among this roadmap's recorded texts); the citation was checked against the supplier's statement.

## Source issues

- **Error** in CT20 at §5.2, p. 42: the source says the eigenvalues `0, ±(k_i − i)` of the infinitesimal character of `ρ_k` are distinct exactly when `k_g > g`; it should be that they are distinct when `k_g > g`, the converse failing for `g = 1`, `k = 0` (eigenvalues `0, ±1`); affects nothing.

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `sp2g-lowest-weight-modules` and `split-orthogonal-regular-form`, which the README at this head replaces by citations of AutomorphicFormsOnReductiveGroups §6.9 and ReductiveGroups §9B.6.
- **Supplier overlap.** The discrete-series clause of the supplier's new §6.9 is also stated by RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 on `main`, and by the §6.8a an open revision adds to AutomorphicFormsOnReductiveGroups. This roadmap's citation is unaffected.
