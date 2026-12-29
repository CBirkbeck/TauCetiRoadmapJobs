# Review of CrystalsAndSyntomicWindows (pull request #9840 at d3b83dd)
**Verdict:** accepted

**Summary.** Possibly out of scope: the previous review found no refereed source or OpenAI formal statement for headline 3.7. Accepted; both earlier small corrections are repaired, with no findings, small corrections or format notes in this round. The locator repair and supplier clarification introduce no mathematical change, and the automatic checks and Lean build pass. Human review retains the earlier scope and supplier-order questions.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: the earlier repair remains in 2.3(g): FunctorOfPoints §5.1 and JetSchemesAndArcSpaces §5.2 supply the tangent-module identification; this passage is unchanged since 6a693d6.
- C01 — repaired: README lines 446–448 now locate `win` in LaurentSeries/WDefs.lean and the other fourteen declarations in LaurentSeries/Window.lean; each is present at the cited commit.
- C02 — repaired: the description's Validation paragraph now identifies SchemeAndStackFoundations/README.md as the sole changed path outside this folder and names the added §4.27.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(k), window definition | `j = 0, 1, 2` | README: `∅`, `{0}`, `{−1,0,1}`; WDefs `Set.Ioo`: the same three sets | endpoints excluded in both | locator repaired |
| 1.1(k), projection at the corrected locator | `p = 3`, `n = 1`, `j = 2`, `x = (T⁻¹ + 2T, T)` | README and `project`: `(1−1, 0−0, 2−0) = (0,0,2)` on indices `−1,0,1` | coefficient reversal and subtraction agree | none |
| SchemeAndStackFoundations §4.27, clarified generality | `A = k[t₁,t₂,…]`, `X = Spec A`, `E = O²`, `s = (1,0)` | `F = O`; `Sym(E)/(s−1) = A[u,v]/(u−1) = A[v]`; fibre dimension `1 = rank F` | no Noetherian hypothesis needed | source caveat and library citations only |

The untouched adversarial rows stand as in the previous review, of 6a693d6.

- Sources: corrected locator checked against OAI26lib at 25d68c0: WDefs.lean `win` and all fourteen listed Window.lean declarations; Asok09 Introduction, Proposition 4.3 and Remark 4.4 checked for the supplier's added qualification.
- Pinned declarations opened: TauCeti/AlgebraicGeometry/LineBundle/NonvanishingLocus.lean:156, RelativeSpec/SymmetricAlgebra/Basic.lean:207, LineBundle/Ample.lean:507; Mathlib/AlgebraicGeometry/Morphisms/Affine.lean:108. The three new supplier citations exist, and the affine criterion assumes neither separatedness nor Noetherianity.
- Supplier delta: the new citation qualification and three library names checked; internal prerequisites SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 read. No cross-roadmap prerequisite changed.
- PR text: title, roadmap-summary block and prose checked against the head and base diff: a new folder, three Lean declarations, and only the §4.27 supplier addition outside it; no contradiction or material omission found.
- Automatic checks: every worker check passed, including the targeted build, dependency check, section check and supplier-gap check; no failure set aside. Independent dependency and section outputs are below.
- Lean: targeted build succeeded (2660 jobs); direct elaboration and `#check @name` for all three declarations succeeded, with only the expected `sorry` warning. The signatures retain the required binders and match §1.5; unchanged one-tactic results stand from 6a693d6.
- Filed text: one paragraph compared (§1(k) and its locator in board issue 45401); departures: none. Only the source-file attribution changes; the filed statement and status remain. No new target beyond the filed text.
- Metadata and record: `topic = "math.AG"`, `core = true`; no fingerprint transition to classify. The pull-request worktree remains unchanged.

Dependency check output:

```text
depcheck: 167 roadmaps, 1147 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 5ba7b08); AbelianDualityAndLifting (#9810 at 49522a4); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: no object or ownership changes in this increment; the previous audit of CrystalsAndSyntomicWindowsPartII–PartVI, GroebnerGeometry and ComprehensiveGroebnerSystemsAndCovers stands. The §4.27 collision remains D01; the description names the order and renumbering. The description also identifies the revision supplying NeronModelsAndSemistableAbelianVarieties §1.13.

Source independence: changed passages only: 2 passages compared with 2 sources, OAI26lib and Asok09; only declaration names and necessary hypothesis terminology are shared. No layer was added, removed or reordered, so the previous arrangement comparison stands; its largest share was OAI26lib, 72 of 80 locators.

Research link: 3.4 is the Artin–Schreier step in the OpenAI collection's formal proof of an input to the function-field Birch–Swinnerton-Dyer formula (OAI26lib, Assembly/BirchSwinnertonDyer.lean, `Crystal.AS.functionBSD`); on the vector part 3.7 is the height-one sequence of Artin–Milne 1976 (MilneADT III Theorem 5.1). It rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the added headline 3.7 only. The sequence `0 → A^(p) → E(A) → V(F_S^*ω_{A^∨}) → 0` over an arbitrary base is not in the OpenAI formal development, which carries 3.4 and 1.5 (decision 1), and I found it in no refereed source (web search; nearest text read: MilneADT III Theorem 5.1, second edition BookSurge 2006, another object). Field: arithmetic algebraic geometry. No author matches CBirkbeck. It serves the function-field BSD programme.

## Not verifiable

- Jou73, Lemme 1.5 remains settled as uncertified; no new access request.
- AbelianDualityAndLiftingPartII's package was not reverified: the previous review read its accepted design, and this increment changes no citation to it.

## Source issues

- none

## For the human reviewers

- Scope: headline 3.7 (README lines 1233–1340) is in neither the OpenAI development nor a refereed source found; headlines 3.4 and 1.5 are carried by OAI26lib (CrystallineCohomology/ASSpec.lean, Box.lean), which decision 1 covers.
- Order: the roadmap rests on AbelianDualityAndLiftingPartII and on the sections it adds to AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3. That roadmap is a design on the board, not a pull request; the description now says so, and the generated merge-order paragraph does not list it.
