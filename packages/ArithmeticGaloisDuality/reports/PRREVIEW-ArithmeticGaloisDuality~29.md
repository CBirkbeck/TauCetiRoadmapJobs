# Review of ArithmeticGaloisDuality (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `a918dfc`. They are the text of `main` taken in by the merge: ten `*Needs:*` lines that cited DerivedModuleAlgebra §1.T.1 for the tower algebra now name the Tau Ceti declarations that realise it, and every one of those declarations was opened at the pin and states what the line uses. The pull request's own change to this folder is still §D7.6a alone (91 lines against `main`, as the previous review read it). Accepted with no finding and no small correction; two format notes, one carried over. Nothing is left for a human to decide.

## N01 — In §D7.6a (line 6230) Milne's Theorem 4.10 (a) is cited at p. 56; only the theorem's opening line is on printed p. 56, and part (a) is on printed p. 57, the page §R02.4.4 already gives for part (c).

## N02 — In the `*Needs:*` line of *Module-derived limits and the explicit tower API* (lines 4644–4646) the adapter names `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` are listed under "Tau Ceti's module towers" without their namespace; they are `TauCeti.CompactCoefficients.Tower.*` (towers of abelian groups), and the other repointed lines give full names.

## Previous findings

- N01 (format note; the previous report had no finding and no small correction) — not repaired: "Theorem 4.10 (a), p. 56" still stands in the source list of §D7.6a; written again above as N01.

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| *Milnor sequence for towers of complexes*, as now cited (lines 199–202, 4256–4259, 5044–5046, 5481–5484, 6012–6014) | tower `C^•(G, T_n)`, `T_n` finite, `T_{n+1} → T_n` onto; cochain shape `i = k−1`, `j = k` | README use: `0 → lim¹ H^{k−1}(T_n) → H^k(lim) → lim H^k(T_n) → 0` | three declarations give injectivity, middle exactness, surjectivity for `c.Rel i j`, under "shift onto in every degree"; onto transitions give that | agree; hypothesis met |
| *Mittag-Leffler towers have vanishing `lim¹`* (lines 205–206, 1073–1074, 5484–5485) | tower of finite groups; negative control `ℤ ←p ℤ ←p …` | finite groups: images stabilise, `lim¹ = 0` | `ModuleTower.subsingleton_limOne_of_isMittagLeffler : F.IsMittagLeffler → Subsingleton F.limOne`; multiplication tower has `lim¹ ≠ 0` at the pin (`Tower/Padic.lean`) | agree |
| *Six-term sequence of `lim` and `lim¹`* (lines 313–315) | levelwise `0 → A → B → C → 0` | README use: boundary `lim C → lim¹ A`, exact on both sides | `ModuleTower.connecting` (needs injective, exact, surjective levelwise), `exact_limMap_connecting`, `exact_connecting_limOneMap` | agree |
| *`lim` and `lim¹` of a tower* (lines 575–576) | `δ(x)_n = x_n − φ_n(x_{n+1})` | kernel and cokernel of `δ` | `ModuleTower.lim = ker shift`, `limOne = Product ⧸ range shift` | agree |

The rows of the previous review for §D7.6a and its Checks stand as in the previous review, of `a918dfc`: the folder's change against `main` is the same 91 lines.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Tate's inverse-limit theorem* (R02.1) | PerfectoidTowers §P9.0 | yes, on `main` | yes | *Continuous cochains into an inverse limit* and *Comparison with the canonical carrier for compact coefficients* are both stated there |
| *Tate's inverse-limit theorem* (R02.1) | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes | heading *Continuous arithmetic cochains and duality* |
| *Module-derived limits and the explicit tower API* | DerivedModuleAlgebra §1.1 | yes, on `main` | yes | *Derived limits of towers* |
| compact-coefficient sections of D7 (lines 5047, 5486) | DerivedModuleAlgebra §1.M.1 | yes, on `main` | yes | *Matlis duality for arithmetic coefficients* |
| R02.1.2 | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes | `arithmeticContinuousCochains` and its countable-tower Milnor sequence are in the section's API |
| R02.1.2 | PerfectoidTowers §P9.0 | yes, on `main` | yes | both named statements are bold labels of §P9.0 |
| R02.1.2 | ProfiniteCohomology Layers 5 and 10 | yes, on `main` | yes | *exact sequences*; *continuous cohomology in all degrees* |
| R02.1.3 | PerfectoidTowers §P9.0 | yes, on `main` | yes | *Continuous cochains into an inverse limit* |
| R02.1.3 | ProfiniteCohomology Layer 4 | yes, on `main` | yes | *the finite-quotient colimit description* |
| R02.1.5 | PerfectoidTowers §P9.0 | yes, on `main` | yes | as for R02.1.2 |
| R02.1.5 | ProfiniteCohomology Layer 12 | yes, on `main` | yes | *the graded cup product in all degrees* |
| R02.2.3 | PadicPeriodRings §0.2 | yes, on `main` | yes | bold label *Low-degree continuous descent*, for a closed normal subgroup and a Hausdorff topological module |
| R02.2.3 | ProfiniteCohomology Layers 5, 6, 9, 10 | yes, on `main` | yes | exact sequences; change of groups; Hilbert 90 and Kummer theory; all degrees |
| R02.4.6 | AdelicAlgebraicGroups §§1.1–1.2, §1.5, §3.4 | yes, at this head | yes | affine points, restricted product, compact open levels; §3.4 has the item *Finiteness of class numbers* |
| R02.4.6 | ArithmeticGaloisRepresentations §5.13, §7.6 | yes, on `main` | yes | bold labels *Chebotarev for function fields* (§5.13) and *Projective lifting* (§7.6) |
| R02.4.6 | ClassFieldTheory Layers 5, 10, 12 | yes, on `main` | yes | local invariant and duality; Brauer sequence and sum of invariants; global existence and norm groups |
| R02.4.6 | GlobalNumberFields Layers 1 and 6 | yes, on `main` (completed) | yes | `GlobalNumberFields.weakApproximation_denseRange` is stated in Layer 1; Layer 6 is strong approximation and ideles |
| R02.4.6 | ProfiniteCohomology Layers 4, 5, 7, 9, 10, 11, 12 | yes, on `main` | yes | each layer exists under the subject used (Shapiro in 7, cohomological dimension in 11) |
| D7.1 | DerivedModuleAlgebra §§0.2, 1.1, 1.3, 1.M.2, S.1 | yes, on `main` | yes | derived tensor; derived limits of towers; derived completion; Matlis and completion inputs; double-complex spectral sequence |
| D7.1 | EnhancedDerivedSheaves §E1.8.DMA.1 | yes, on `main` | yes | *Affine derived tensor comparison*, `derivedTensor_affine` |
| D7.1 | PadicLocalLanglandsForGL2Qp §0.5 | yes, on `main` | yes | shared Hilbert–Samuel polynomial and multiplicity for noetherian local `A`, finite `M`; the name `CycleSupport.multiplicity` is not written there |
| D7.1 | SchemeAndStackFoundations §§2.7, 2.18, 2.21 | yes, on `main` | yes | `localCohomology_colimit_ext_comparison`; `derivedTensor`, `derivedHom`, `DQCoh.affineEquiv`; `DualizingComplex`, `NormalizedDualizing` |
| D7.3 | DerivedModuleAlgebra §1.M.1 | yes, on `main` | yes | *Matlis duality for arithmetic coefficients* |
| D7.3 | IntegralIwasawaTheory §§2.0, 10.0 | yes, at this head | yes | `compactArithmeticShapiro` is in §10.0; §2.0 has the compact arithmetic cochains |
| D7.3 | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes | `arithmeticContinuousCochains`, `arithmeticHochschildSerre` in the API |
| D7.3 | PerfectoidTowers §P9.0 | yes, on `main` | yes | *Comparison with the canonical carrier for compact coefficients* |
| D7.3 | ProfiniteCohomology Layers 7 and 10 | yes, on `main` | yes | Shapiro's lemma; all degrees |
| D7.4 | ClassFieldTheory Layers 5 and 7 | yes, on `main` | yes | local invariant and duality; the absolute local Artin map |
| D7.4 | DerivedModuleAlgebra §1.M.1 | yes, on `main` | yes | as for D7.3 |
| D7.4 | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes | `arithmeticLocalDuality` in the API |
| D7.4 | PerfectoidTowers §P9.0 | yes, on `main` | yes | as for D7.3 |
| D7.4 | ProfiniteCohomology Layer 12 | yes, on `main` | yes | graded cup product |
| D7.4 | SchemeAndStackFoundations §2.21 | yes, on `main` | yes | `NormalizedDualizing A ω` is defined there |
| D7.6 | AbelianSchemesAndArithmeticModuli §A2.2 | yes, on `main` | yes | `AbelianScheme.dual` and the Poincaré bundle |
| D7.6 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, at this head | yes | `gerbeClass` is constructed there |
| D7.6 | ClassFieldTheory Layer 5 | yes, on `main` | yes | local invariant and duality |
| D7.6 | DerivedModuleAlgebra §1.M.1 | yes, on `main` | yes | as for D7.3 |
| D7.6 | IntegralIwasawaTheory §2.0 | yes, at this head | yes | `arithmeticCompactDuality` is in §2.0 |
| D7.6 | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes | `arithmeticContinuousCochains`, `arithmeticGlobalDuality` in the API |
| D7.6 | SchemeAndStackFoundations §§2.3, 2.9, 2.15 | yes, on `main` | yes | torsor classes; `𝔾_m`; `etale_galois_comparison` for a field |

The rows by unit id cover every unit a repointed line stands in; their citations of other roadmaps are text the change did not touch, resolved again at this head.

- Library declarations opened at the pin (Tau Ceti, `Algebra/Category/ModuleCat/Tower/`): 11. `ComplexTower.limOneToHomology_injective`, `exact_limOneToHomology_homologyToLim`, `homologyToLim_surjective` (`Milnor/Basic.lean`); `ModuleTower.subsingleton_limOne_of_isMittagLeffler` (`MittagLeffler/Basic.lean`); `ModuleTower.connecting`, `exact_limMap_connecting`, `exact_connecting_limOneMap` (`Exact.lean`); `ModuleTower.lim`, `limOne` (`Basic.lean`); `CompactCoefficients.Tower.toModuleFunctor`, `limComparison`, `limOneComparison` (`AddCommGroup.lean`).
- Provenance of the change: the folder at this head differs from the merge base `2c00ae5` by 88 insertions and 3 deletions, the §D7.6a change the previous review read; the 43 lines are `main`'s. DerivedModuleAlgebra at this head says that citations of its §1.T.1 resolve to the Tau Ceti tower declarations, so the untouched sentences that still name §1.T.1 resolve.
- Seeded sample: of the fifteen targets, *Tate's inverse-limit theorem* and *Module-derived limits and the explicit tower API* have a changed `*Needs:*` line, checked above; no source locator changed and the changed text flags none as unverified.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; one heading added against `main` (§D7.6a), none removed; Lean declarations unchanged.
- Changes outside the folder against `main`: all in the pull request's other roadmap folders and the two family index folders, none outside `TauCetiRoadmap/`.
- Dependency check: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings and no other message; no declaration changed, so no signature was re-compared.
- The pull request's text: the description still names §D7.6a as the general theorem of which HeckeIdealsAndTaylorWilesRelations 10.1 (b), (c) and the case `Σ = S` of (a) are corollaries; the head agrees, and the repointed lines are `main`'s, so the text owes them no sentence.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; one object shared with a roadmap outside those lists: the `Ш` kernels of a lattice, owner ArithmeticGaloisDuality §D7.6a, with HeckeIdealsAndTaylorWilesRelations 10.1 (same pull request) citing it as a corollary. No open pull request drops an id this README cites. Two open tree-wide revisions (the one citing sections by heading ids and the one dividing large layers) conflict with this head in this README among many files; neither changes §D7.6a's subject, and the later to merge is rebased on the other.

Source independence: 0 new passages compared (changed passages only: the change adds declaration names to `*Needs:*` lines and no prose from a source); previous comparison stands, 4 passages with 3 sources, none shared; largest share MilneADT; contents not compared, since the change adds, removes and reorders no layer.

Research link: §D7.6a is the kernel form of Poitou–Tate duality for `ℤ_p`-lattices: Tate's finite-level theorem (Milne 2006, I.4.10) passed to the limit, the statement on kernels of the derived duality of Nekovář (2006) and Lim (2012); for `T = ℤ_p(i)` its sequence (d) is the étale wild kernel sequence of Kolster–Movahhedi (2000). Rests on README §D7.6a and the three texts read.

## Not verifiable

- Nekovář, *Selmer complexes*, Proposition 5.4.3 (i): not opened; read only as Lim's introduction quotes it, which is how §D7.6a cites it.
- The pull request's description beyond the point where its quotation was cut: not read.

## Source issues

- none

## For the human reviewers

- none
