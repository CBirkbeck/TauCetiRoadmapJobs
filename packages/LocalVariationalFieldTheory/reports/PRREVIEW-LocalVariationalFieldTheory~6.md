# Review of LocalVariationalFieldTheory (pull request #3391 at 95402ac)

**Verdict:** accepted

**Summary.** An incremental re-review of 57 changed lines since `8297569`: the change repairs all three small corrections of the previous review and introduces no new problem, so the folder is accepted with no findings, no small corrections and no format notes. The positive-metric Yang–Mills comparison of §4.1 is now stated in the roadmap itself, with a positive definite pairing, and its normalisation and signs were recomputed and agree with the rest of Layers 4–5; the two real-field theorems that the pinned Tau Ceti proves are no longer restated in `Suggested.lean`; the three remaining stale link fragments now land on headings. One licence question is left for the human reviewers.

## Previous findings

The previous review (at `8297569`) had no findings (no R-numbered remark). Its three small corrections:

- C01 (SmoothBundlesConnections B8.1–B8.2) — repaired: §4.1 now compares with "the curvature-norm density `|F_A|²`" for "a positive definite Ad-invariant Lie-algebra pairing κ"; the Layer 4 dependencies, Scope and ownership and the supplier contract no longer name B8.
- C02 (two one-step theorems in `Suggested.lean`) — repaired: `realField_descent` and `realField_finrank` are gone; the module docstring names `TauCeti.realPointsEquiv` and `TauCeti.finrank_selfAdjoint_submodule` as "an imported supplier, and are not restated"; §1.2 keeps its text.
- C03 (stale anchors in §2.3, §3.8, §6.3) — repaired: the fragments are now `#layer-6-circle-bundles-integral-classes-and-flat-ambiguity`, `#layer-0-conventions-test-functions-and-exact-solution-carriers`, `#layer-3-connections-and-covariant-differentiation`; each matches a heading on main.

The repairs introduced no new problem. Removing the two Lean theorems removes no item of the README: the README on main never named them, §1.2 is unchanged, and the supplier contract now lists the declaration that realises the rank identity.

## Verified sound

### Adversarial table

| Statement | Instances | Computed left | Computed right / control | Result |
|---|---|---|---|---|
| §4.1 API bullet: `−F²/4 = −½|F_A|²` on a positive metric, κ positive definite | n=2, `F₁₂=a`, κ(u,v)=uv; n=4, `F₁₂=a`, `F₃₄=b`; su(2) with κ=−2tr, `F₁₂=aT`, κ(T,T)=1 | `F²=κ(F_μν,F^μν)`: `2a²`; `2(a²+b²)`; `2a²`. So `−F²/4`: `−a²/2`; `−(a²+b²)/2`; `−a²/2` | `|F|²=Σ_{μ<ν}κ(F_μν,F_μν)`: `a²`; `a²+b²`; `a²` | Equal to −½ in each |
| Same bullet, hypotheses needed | Lorentzian `(+−−−)`, `F₀₁=E`; κ(u,v)=−uv on a positive plane | `F²=−2E²`, `−F²/4=+E²/2`; κ negative: `−F²/4=+a²/2` | −½ of a nonnegative density would be ≤0 | Both hypotheses are necessary; the Check's negative control is true |
| Same bullet, Euler one-form | Abelian, compact support: `δ|dA|²=2⟨dA,da⟩` | `∫2⟨dA,da⟩=∫2⟨δdA,a⟩`: Euler one-form `2δdA`; times −½: `−δdA` | §4.1 text: `e=−δdA`, `e_A=−D_A†F_A`; §5.2: `e_A=−D_A†F_A` | Agrees with both untouched statements |
| §4.1 Check, amplitude derivatives | a=3 | `d(a²)/da=6`, `d(−a²/2)/da=−3` | README: 6 and −3 | True; ratio −½ |
| Scope sentence: SmoothBundlesConnections leaves Yang–Mills energy to its Part II | SmoothBundlesConnections on main, summary and Scope and ownership | "The Yang–Mills energy … is left to SmoothBundlesConnections, Part II"; scope lists the energy on a closed Riemannian manifold with first and second variations | No Layer 8, no B8 in that README | The sentence reports the supplier's text accurately; LVF's own comparison is local and needs none of it |
| Tau Ceti contract and docstring names | The eight names of the contract, at the pin, in `TauCeti/LinearAlgebra/Complex/Conjugation.lean` | All eight declared; `finrank_selfAdjoint_submodule : finrank ℝ (selfAdjoint.submodule ℝ A) = finrank ℂ A`, no finiteness binder | README: "valid even without finite dimensionality"; §1.2 Check ranks (0,0),(1,1),(2,2) for 0, ℂ, ℂ² | Consistent; Φ=ℂ: fixed points ℝ, rank 1 = 1 |
| Three repaired fragments | Headings on main; RelativisticQuantumFieldTheory also at its open revision | SmoothBundlesConnections `## Layer 3: Connections and covariant differentiation`, `## Layer 6: Circle bundles, integral classes, and flat ambiguity`; RQFT `## Layer 0: conventions, test functions and exact solution carriers` | The open RQFT revision keeps the Layer 0 heading | All three resolve; with the 26 links resolved at `8297569`, all 29 relative links of the README resolve |
| §3.8 / §4.1 locator: Barnich–Brandt–Henneaux §6.6, (6.27), p.48 | arXiv hep-th/0002245v3 | §6.6 is "Appendix 6.A: Noether's second theorem"; (6.27) is the gauge-symmetry condition `Q(ε)L₀+∂_μj′^μ(ε)=0`; printed page 48 | README cites it for the gauge-identity comparison and the current identity | Locator correct (line 1922–1943 of the worker's text) |

The rows for the untouched statements stand as in the previous review, of `8297569`.

- Record: against the merge base the folder changes 63 lines; 0 headings removed or added; all six layers keep their ids and titles; 2 Lean declarations removed (both proved by the pinned Tau Ceti), 0 added, 0 restated.
- Source locators checked against the text: 1 (Barnich–Brandt–Henneaux §6.6, (6.27), p.48). The changed passages add no locator.
- Library declarations opened at the pin: 8, all in `TauCeti/LinearAlgebra/Complex/Conjugation.lean` (`realPoints`, `realPointsEquiv`, `realPointsEquiv_tmul`, `realPointsEquiv_symm_apply`, `finrank_realPoints`, `finrank_selfAdjoint_submodule`, `tmulConj`, `tmulConj_baseChange`), read in the source.
- Cross-roadmap citations resolved: the three repaired links and the SmoothBundlesConnections scope sentence, on main; no citation of B8 remains; SmoothBundlesConnections B3–B4 (B3.1–B3.3, B4.1–B4.2) and B6.0–B6.1 exist under Layers 3, 4 and 6.
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 22 roadmaps, 99 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 66 and 78, the two Dirac theorems), nothing else; no `set_option`, no sorry'd data; the five elaborated signatures lose no binder.
- Pull request text: the S7 row and the second paragraph describe this folder's change exactly (three archived-roadmap links, six plus three layer-heading fragments, the §4.1 comparison restated against `|F_A|²` with positive definite κ, B8.1–B8.2 dropped from dependencies and contract, the Scope sentence, the two real-field theorems no longer restated, the contract's added declaration); "18 roadmap READMEs", "three `Suggested.lean` files" and "the diff (21 files)" match the change; nothing is changed outside the roadmap folders the pull request names.
- Overlap check: read RelativisticQuantumFieldTheory (main and open revision), NoncompactQuantumSymmetry, SpinGeometry (main), ComplexKahlerGeometry (open); nothing shared. The positive-metric comparison now stated in §4.1 is a local identity of densities; SmoothBundlesConnections states no Yang–Mills energy, so there is no second owner. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 3 passages compared with 1 source (Barnich–Brandt–Henneaux §6.6), none shared — the restated §4.1 bullet, its Check and the Scope sentence are the roadmap's own computation and cite no source wording. Largest share of locators: Anderson, *The Variational Bicomplex*, whose text was not read; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap formalises Anderson's variational bicomplex (1989) with local Koszul–Tate/BRST cohomology after Barnich–Brandt–Henneaux (2000), and uses Bär–Gauduchon–Moroianu (2003, Theorem 5.1) for the metric variation of the Dirac operator; rests on the README's References and Layers 2, 5, 6.

## Not verifiable

- Seeded sample outside the changed passages (§§2.1, 2.2, 3.2, 3.4, 3.6, 5.1–5.7, 6.1): untouched text the change does not affect; not re-read against sources this round. Of the sample, §3.8 and §4.1 fall in changed passages and were checked.
- Anderson, *The Variational Bicomplex* (§4.1's Corollary 5.3, pp.197–198): the linked copy is on a host with no known licence class, so the text was not opened.
- The eight Tau Ceti declarations were read in the pinned source, not elaborated: the object file of that module is not built here and it is not an import of `Suggested.lean`.
- The pull request's description beyond the point where its quotation is cut (inside "Left for a human decision", S5) was not read.

## Source issues

- none

## For the human reviewers

- Licence: README References links Anderson's *The Variational Bicomplex* as a PDF under `ncatlab.org/nlab/files/`; nothing seen here shows the copy is posted with the author's permission.
- Not tested: Anderson's book has the largest share of the README's locators and its text was not read; wording and arrangement were not compared against it (the change touches neither).
