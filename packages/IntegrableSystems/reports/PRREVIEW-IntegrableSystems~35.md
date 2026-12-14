# Review of IntegrableSystems (pull request #6303 at ca3a4ca)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `c5d46a6`. The one change is a sentence added to Convention 4, and it is true. For a nondegenerate form in finite dimension, with f of class C² and g differentiable, {g, f} = 0 exactly when g is constant along every integral curve of X_f, and this is the first-integral notion of MathematicalBilliards §5.7 for the relation of lying on one such curve. Both cited sections exist and state what is used, no layer or item is removed, the dependency check finds no upward or cyclic edge, and `Suggested.lean` (unchanged) elaborates with `sorry` warnings only. Accepted with no finding, five small corrections and two format notes, none blocking. The most useful correction: the pinned Tau Ceti already proves the cited equivalence under exactly these hypotheses. One correction and both format notes repeat the previous review's remarks on untouched text. Nothing is left for a human to decide.

## C01 — The equivalence that the new sentence takes from DGFloer §6.0 is already proved at the pin, under exactly its hypotheses

Convention 4 (lines 86–91) rests the equivalence on another roadmap's plan, although the pinned library proves it. `TauCeti.SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn`, in `TauCeti/Geometry/Symplectic/Hamiltonian/Integrable.lean`, assumes a finite-dimensional model, a boundaryless manifold, `σ.IsNondegenerate`, f of class C² and g differentiable. It concludes that `σ.IsFirstIntegral f g` holds exactly when g ∘ γ is constant on (a, b) for every integral curve γ of X_f on (a, b). I confirmed its elaborated type with `#check` at the pin.

This README names a Tau Ceti declaration for each fact it takes from the library, and two lines earlier this convention names `TauCeti.SmoothTwoForm.IsFirstIntegral`. Naming the declaration would let the sentence rest on the library, for example "(`TauCeti.SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn`; DGFloer §6.0 states it on Banach manifolds)". The closing clause on strong nondegeneracy would then be unnecessary, since the pinned statement is already for nondegenerate forms in finite dimension.

## C02 — Convention 4 now explains one of its clauses through MathematicalBilliards §5.7, a roadmap that consumes this one

MathematicalBilliards takes I5.0 and I5.4 from this roadmap: see the Dependencies of its Layers 3 and 6 and its contract "From TauCetiRoadmap.SymplecticGeometry/IntegrableSystems". Its §5.7 already states the comparison from its side, in the paragraph before the *Needs* line, which calls Convention 4's condition an infinitesimal form of its notion. The new clause "that is, when g is a first integral, in the sense of MathematicalBilliards §5.7, of the relation of lying on one such integral curve" sends a reader of the supplier to its consumer for the meaning of a term. No statement here uses the clause, so it adds no supply edge, and the dependency check finds none. Even so, the two READMEs now cite each other on this point.

The clause would be self-contained as "that is, when g takes one value on each such integral curve", which leaves the comparison to MathematicalBilliards §5.7, where it already stands. If the author wants to keep the pointer, it would fit in the MathematicalBilliards entry under `## Downstream consumers`.

## C03 — "the strong nondegeneracy asked there" reads as pointing to MathematicalBilliards §5.7, which asks for no nondegeneracy

At line 91 the nearest antecedent of "there" is MathematicalBilliards §5.7, whose first integrals of a relation involve no form. Strong nondegeneracy is a hypothesis of DGFloer §6.0, in its item *First integrals*. "asked by DGFloer §6.0" would remove the doubt. With the repair of C01 the clause is no longer needed.

## C04 — The description names only MathematicalBilliards §5.7 for this folder

The description says "SymplecticGeometry/IntegrableSystems relates the first integrals of its Convention 4, in prose, to those of MathematicalBilliards §5.7". It does not mention that the same sentence also cites DGFloer §6.0 for the characterization of first integrals by integral curves. Wording such as "characterizes the first integrals of its Convention 4 by integral curves, citing DGFloer §6.0, and relates them, in prose, to those of MathematicalBilliards §5.7" would describe the change.

## C05 — Untouched text: §4.1 names a Tau Ceti declaration that the pin has only with the suffix `_iff`

This is in §4.1 of `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md` (line 663) and in the contract "From Tau Ceti" (line 1346). Both credit the unit-mass free-particle generating function to `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource`, which does not exist at the pin. The pin has `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource_iff`, in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/Composition/FreeParticle.lean`. It also has `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction`, in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/FreeParticle.lean`, the statement that the function generates the map. Either name would make the pointer resolve. This belongs in a separate pull request.

## N01 — Untouched text: four places cite HamiltonianReduction as "Layer 1" and "Layer 3", which it does not have

They are the statement of §4.2 (line 708), the Dependencies of Layer 4 (line 815), the scope paragraph (line 1236) and the contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1382–1384). HamiltonianReduction's ids are R1 and R3 (§R1.6 for the cotangent lift, §R3.0a for the regular reduced space), as the *Needs* line of §4.2 already writes.

## N02 — Untouched text: the Dependencies of Layer 4 name only HamiltonianReduction's first layer

The Dependencies of Layer 4 (line 815) omit R3, although §4.2 uses its regular reduced space, as the *Needs* line of §4.2 says. Adding R3 would make the layer agree with its section.

## Previous findings

- The previous review of this folder, written for another pull request, had no finding. None of its three remarks is repaired, and all lie in text this change does not touch. Its C01 is repeated here as C05, with the pin re-checked, and its N01 and N02 as N01 and N02, with the line numbers re-checked at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 4: {g, f} = 0 ⟺ g constant on every integral curve of X_f (f C², g differentiable, σ nondegenerate) | ℝ², σ = dq∧dp, f = (q²+p²)/2, g = q²+p² | ι_Xσ = df gives X_f = p∂_q − q∂_p; dg(X_f) = 2qp − 2pq = 0; on γ(t) = (sin t, cos t), g = 1 | both sides true | none |
| same | same f, g = q | {g, f} = dg(X_f) = p, which is 1 at (0, 1); q(γ(0)) = 0, q(γ(π/2)) = 1 | both sides false | none |
| same, degenerate Hamiltonian | f constant | X_f = 0, {g, f} = 0 for every g; integral curves are constant, so every g is constant on them | both sides true | none |
| same, roles against DGFloer §6.0 | DGFloer: observable f, Hamiltonian g; here observable g, Hamiltonian f | DGFloer {f, g} = df(X_g); here {g, f} = dg(X_f) (Conv. 2) | the swap is consistent | none |
| same, at the pin | `IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` | hypotheses: finite dimension, boundaryless, `IsNondegenerate`, f C², g `MDifferentiable`; conclusion on curves over `Ioo a b` | identical to the sentence | C01 |
| Conv. 4: equals a MathematicalBilliards §5.7 first integral of R, where R relates x and y lying on one integral curve | oscillator: γ(0) = (0, 1), γ(π/2) = (1, 0) | g = q²+p²: 1 = 1; g = q: 0 ≠ 1, not a first integral of R, matching row 2 | equivalent by definition with U = X = M | C02 |
| Conv. 4: in finite dimension nondegeneracy is strong nondegeneracy | σ = dq∧dp at a point; σ = q dq∧dp at q = 0 | flat matrix [[0,−1],[1,0]], det 1, bijective; at q = 0 the flat map is 0, neither injective nor surjective | holds (pinned `isNondegenerate_iff_isInvertible_flat`) | C03 (wording) |
| DGFloer §6.0 setting against this roadmap's | Banach, boundaryless; Hausdorff? | finite-dimensional normed spaces are complete; Conv. 1 has no boundary; local integral curves need only charts, not Hausdorffness | hypotheses covered | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 4 | DGFloer §6.0, item *First integrals* | yes, on `main` and unchanged at this head | yes: strongly nondegenerate ω, Hamiltonian C², observable differentiable, boundaryless Banach manifold, curves on open intervals | finite dimension makes weak equal to strong; the pin also proves it (C01) |
| Convention 4 | MathematicalBilliards §5.7 | yes, added by this pull request | yes: first integral of any relation R on U, F x = F y when x, y ∈ U and R x y | §5.7 cites this Convention back, in prose (C02) |

- Source locators checked against the text: 0. The change cites no external source, the README flags no locator as unverified, and no target of the seeded sample falls in the changed text or in text it affects, because the definition in Convention 4 is unchanged.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `IsFirstIntegral` (line 108), `isFirstIntegral_iff_mvfderiv` (175), `IsFirstIntegral.apply_eq_of_isMIntegralCurveOn` (182), `isFirstIntegral_iff_forall_isMIntegralCurveOn_of_isInvertible` (214) and `IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` (228), all in `Hamiltonian/Integrable.lean`; `poissonBracket` and `poissonBracket_eq_mvfderiv` (`Hamiltonian/Manifold/PoissonBracket.lean`, lines 71 and 217); `isNondegenerate_iff_isInvertible_flat` (`Manifold/Flat.lean`, line 272). Four types confirmed by `#check` at the pin.
- Cross-roadmap citations resolved: 2 (table above). MathematicalBilliards' consumption of I5.0 and I5.4 was confirmed in its Dependencies and contract.
- Record: comparing the merge base with this head, no layer, item, heading or declaration is removed or retitled. The change is one line extended and five lines added in Convention 4, and `Suggested.lean` is identical to `main`. Outside the folder there are no changes beyond this pull request's own roadmap folders, and nothing changes in the family index of `TauCetiRoadmap/SymplecticGeometry/`.
- Automatic checks: the worker's checks all passed. My own run of the gate passes every check of the folder. Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: four `sorry` warnings (lines 75, 110, 125, 153) and nothing else. Its six declarations were not re-checked with `#check`, because the file is unchanged.
- The other open pull request changing this roadmap (the rename to "momentum map") merges cleanly with this one, according to the overlap report. Downstream-use check: not run, because this is a review of a change and no target statement changed.
- Pull-request text against the head, for this folder: accurate except for the omission noted in C04.

Overlap check: read HamiltonianSystems and BertrandsTheoremAndTheKeplerProblem (open), and HamiltonianReduction and CotangentLagrangian (on `main`), together with DGFloer and MathematicalBilliards, which the change cites. The one object the change touches, the first integrals of a Hamiltonian, is Tau Ceti's `IsFirstIntegral`, consumed here by name. MathematicalBilliards §5.7 owns first integrals of relations and maps, and DGFloer §6.0 the Banach-manifold characterization. The change gives this roadmap no new object.

Source independence: changed passages only. One passage of six lines was compared with the two project texts it paraphrases (DGFloer §6.0, item *First integrals*, and MathematicalBilliards §5.7). The shared wording is the phrase the mathematics forces ("is constant along every integral curve of", "on an open interval"). The change cites no external source. Largest share, by a rough count, is Arnold and Sjamaar, about 4 of 22 locators each. Arrangement not compared, because no layer was added, removed or reordered.

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2017; Zung 2003) and the Poincaré–Birkhoff theorem via Conley–Zehnder (1983). These are prerequisites of current work on integrable systems and symplectic topology. This rests on the README's summary and references.

## Not verifiable

- Nothing in the changed text. Marsden–Ratiu, Ch. 11 (cited in the untouched §3.3), remains settled as uncertified.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (it keeps a revision from editing other roadmaps unreviewed) fired, in my own run of the checks made without the list of this pull request's folders, on ten of the other roadmap folders this pull request adds or changes. Those folders are the pull request's own and each has a review of its own, so nothing outside this pull request is touched; the worker's run, which knows them, passes.

## Source issues

- none

## For the human reviewers

- none
