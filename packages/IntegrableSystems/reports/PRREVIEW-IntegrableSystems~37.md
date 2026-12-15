# Review of IntegrableSystems (pull request #6303 at e6477c1)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `98088af`, and a check of the pull request's title and description against this head. Convention 4 now rests its characterization of first integrals by integral curves on the pinned Tau Ceti theorem, whose hypotheses are exactly those of the sentence, and no longer cites DGFloer or MathematicalBilliards; the description's sentence about this folder is true of the head. Accepted with no finding, one small correction and two format notes, none blocking, all three in text this pull request does not touch and carried from the previous review. Nothing is left for a human to decide.

## C01 — Untouched text: §4.1 names a Tau Ceti declaration that the pin has only with the suffix `_iff`

In §4.1 of `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md` (line 660) and in the contract "From Tau Ceti" (line 1344), the unit-mass free-particle generating function is credited to `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource`, which does not exist at the pin, so a reader who searches for it finds nothing. The pin has `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource_iff`, in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/Composition/FreeParticle.lean`. Writing that name would make the pointer resolve. The text is the same on `main`; a separate pull request would do as well.

## N01 — Untouched text: four places cite HamiltonianReduction as "Layer 1" and "Layer 3", which it does not have

The statement of §4.2 (line 705), the Dependencies of Layer 4 (line 812), the scope paragraph (line 1233) and the contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1380–1382). HamiltonianReduction's layers are R1 and R3, as the *Needs* line of §4.2 (line 714) already writes.

## N02 — Untouched text: the Dependencies of Layer 4 name only HamiltonianReduction's first layer

The Dependencies of Layer 4 (line 812) omit R3, although §4.2 uses its regular reduced space and says so in its *Needs* line. Adding R3 would make the layer agree with its section.

## Previous findings

- The previous review, of `98088af`, had no finding (no R01). Its small corrections and format notes are accounted for below.
- C01 (the equivalence is proved at the pin) — repaired: Convention 4 now reads "{g, f} = 0 holds exactly when g is constant along every integral curve of X_f on an open interval" and names `TauCeti.SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn`; the contract "From Tau Ceti" lists it.
- C02 (a clause explained through a consumer, MathematicalBilliards §5.7) — repaired: the clause is gone; MathematicalBilliards is named only under Downstream consumers.
- C03 ("the strong nondegeneracy asked there") — repaired: the clause is gone.
- C04 (the description left DGFloer §6.0 out) — repaired: the README no longer cites DGFloer §6.0, and the description now says the folder "characterizes the first integrals of its Convention 4 by integral curves, naming the pinned Tau Ceti theorem".
- C05 (the free-particle declaration name) — not repaired: lines 660 and 1344 unchanged; written again as C01.
- N01 (HamiltonianReduction "Layer 1" and "Layer 3") — not repaired: unchanged; written again as N01.
- N02 (Dependencies of Layer 4 omit R3) — not repaired: unchanged; written again as N02.

The repairs introduced no new problem: the removed lines carried no statement that another section, or another roadmap, relies on (MathematicalBilliards §5.7 cites Convention 4 for the definition {g, f} = 0 and DGFloer §6.0 separately for the equivalence, both still true).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 4: {g, f} = 0 ⟺ g constant on every integral curve of X_f on an open interval (σ nondegenerate, f C², g differentiable) | ℝ², σ = dq∧dp, f = (q²+p²)/2, g = q²+p² | X_f = p∂_q − q∂_p; dg(X_f) = 2qp − 2pq = 0; on γ(t) = (sin t, cos t), g ≡ 1 | both sides true | none |
| same | same f, g = q | dg(X_f) = p = 1 at (0, 1); g(γ(0)) = 0, g(γ(π/2)) = 1 | both sides false | none |
| same, f constant | X_f = 0 | {g, f} = 0 for every g; integral curves constant, every g constant on them | both sides true | none |
| same, empty interval (a ≥ b) | `Set.Ioo a b` = ∅ | right-hand clause vacuous for that curve; the equivalence quantifies over all (a, b), so unaffected | consistent | none |
| same, against the pinned theorem | `IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` | binders: `[FiniteDimensional ℝ E]`, `[BoundarylessManifold I M]`, `σ.IsNondegenerate`, `ContMDiff I 𝓘(ℝ) 2 f`, `MDifferentiable I 𝓘(ℝ) g`; curves on `Set.Ioo a b` | sentence's hypotheses plus Convention 1 (finite-dimensional, no boundary) equal the theorem's | none |
| Contract "From Tau Ceti": the theorem holds "on a boundaryless manifold" | same declaration | `[BoundarylessManifold I M]` is in its signature | true | none |

The rows for the untouched statements stand as in the previous review, of `98088af`.

The changed passages cite no other roadmap, so there is no row for a table `| section | cites | found | states what is used? | note |`: the two citations the previous head had there (DGFloer §6.0, MathematicalBilliards §5.7) are removed.

- Source locators checked against the text: 0. The change cites no external source, the README flags no locator as unverified, and no target of the seeded sample lies in the changed lines (Convention 4 and one line of the contract "From Tau Ceti").
- Library declarations opened at the pinned Tau Ceti: `SmoothTwoForm.isFirstIntegral_iff_forall_isMIntegralCurveOn_of_isInvertible` and `SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` in `TauCeti/Geometry/Symplectic/Hamiltonian/Integrable.lean` (lines 214, 228, with the `variable` block at 97–99); the free-particle declarations of `Composition/FreeParticle.lean` for C01.
- Cross-roadmap citations resolved: MathematicalBilliards §5.7 and its Scope paragraph at this head, which cite Convention 4 for {g, f} = 0 and `TauCeti.SmoothTwoForm.IsFirstIntegral` (still what Convention 4 says); HamiltonianReduction's layer ids for N01.
- Record: against the merge base the folder changes by 5 lines (4 insertions, 1 deletion), all in Convention 4 and the contract "From Tau Ceti"; no layer, item, heading or declaration is removed or retitled; `Suggested.lean` is identical to `main`; nothing changes in the family index of `TauCetiRoadmap/SymplecticGeometry/`; the pull request changes nothing outside the folders named as its own.
- Automatic checks: all passed. Dependency check: `depcheck: 32 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: four `sorry` warnings (lines 75, 110, 125, 153) and nothing else. Its six declarations were not compared again by `#check`: the file is unchanged and the elaborated signatures show no lost binder.
- Pull-request text against the head, for this folder: the title names eight roadmaps that gain sections, of which this is not one, and the description lists this folder under "Citations in other roadmaps" with a sentence the head bears out (Convention 4 characterizes first integrals by integral curves and names the pinned theorem; MathematicalBilliards §5.7 cites the convention). The change adds no roadmap, removes or renumbers no section, removes no declaration and adds or drops no supplier, so nothing a reader must know is left unstated. The quoted description is cut in its list of open points; what follows the cut was not read.
- The other open pull request changing this roadmap (the rename to "momentum map") merges cleanly with this one. Downstream-use check: not run, an incremental re-review in which no target statement changed.

Overlap check: read HamiltonianSystems and BertrandsTheoremAndTheKeplerProblem (open), HamiltonianReduction and CotangentLagrangian (on `main`), and MathematicalBilliards §5.7 at this head. First integrals of a Hamiltonian: Tau Ceti's `IsFirstIntegral`, consumed here by name; first integrals of relations and maps: MathematicalBilliards §5.7. The change gives this roadmap no new object; nothing shared.

Source independence: changed passages only. One sentence of three lines compared with the docstring of the pinned theorem it names; the shared wording is what the mathematics forces ("constant along every integral curve of", "on an open interval"). The change cites no external source. Largest share, by a rough count, Arnold and Sjamaar, about 4 of 22 locators each. Arrangement not compared: no layer added, removed or reordered.

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2016; Zung 2003) and the Poincaré–Birkhoff theorem by the Conley–Zehnder method (1983), prerequisites of current work on integrable systems and symplectic topology. It rests on the README's summary and references.

## Not verifiable

- Nothing in the changed text.

## Source issues

- none

## For the human reviewers

- none
