# Review of IntegrableSystems (pull request #6303 at 98088af)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `c5d46a6`. The one change is a sentence added to Convention 4, and it is true: for a nondegenerate form in finite dimension, f of class C² and g differentiable, {g, f} = 0 exactly when g is constant along every integral curve of X_f, which is the first-integral notion of MathematicalBilliards §5.7 for the relation of lying on one such curve. Both cited sections exist and state what is used, no layer or item is removed, the dependency check shows no upward or cyclic edge, and `Suggested.lean` (unchanged) elaborates with `sorry` warnings only. Accepted with no finding, five small corrections and two format notes, none blocking; the folder is unchanged since the previous review, so all seven repeat its remarks. Nothing is left for a human to decide.

## C01 — The equivalence that the new sentence takes from DGFloer §6.0 is already proved at the pin, under exactly its hypotheses

Convention 4 (lines 86–91) rests the equivalence on another roadmap's plan, although the pinned library proves it. `TauCeti.SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn`, in `TauCeti/Geometry/Symplectic/Hamiltonian/Integrable.lean`, assumes a finite-dimensional model, a boundaryless manifold, `σ.IsNondegenerate`, f of class C² and g differentiable, and concludes that `σ.IsFirstIntegral f g` holds exactly when g ∘ γ is constant on (a, b) for every integral curve γ of X_f on (a, b).

This README names a Tau Ceti declaration for each fact it takes from the library, and the same convention names `TauCeti.SmoothTwoForm.IsFirstIntegral` one sentence earlier. Naming the declaration would let the sentence rest on the library, for example "(`TauCeti.SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn`; DGFloer §6.0 states it on Banach manifolds)". The closing clause on strong nondegeneracy would then be unnecessary.

## C02 — Convention 4 explains one of its clauses through MathematicalBilliards §5.7, a roadmap that consumes this one

MathematicalBilliards takes I5.0 and I5.4 from this roadmap (the Dependencies of its Layers 3 and 6, and its contract "From TauCetiRoadmap.SymplecticGeometry/IntegrableSystems"). Its §5.7 already states the comparison from its side, in the paragraph before its *Needs* line, which calls Convention 4's condition an infinitesimal form of its notion. The clause "that is, when g is a first integral, in the sense of MathematicalBilliards §5.7, of the relation of lying on one such integral curve" sends a reader of the supplier to its consumer for the meaning of a term. No statement here uses the clause, so no supply edge arises, and the dependency check shows none; but the two READMEs now cite each other on this point.

The clause would be self-contained as "that is, when g takes one value on each such integral curve", leaving the comparison in MathematicalBilliards §5.7. If the pointer is to stay, it would fit in the MathematicalBilliards entry under `## Downstream consumers`.

## C03 — "the strong nondegeneracy asked there" reads as pointing to MathematicalBilliards §5.7, which asks for no nondegeneracy

At line 91 the nearest antecedent of "there" is MathematicalBilliards §5.7, whose first integrals of a relation involve no form. Strong nondegeneracy is a hypothesis of DGFloer §6.0, in its item *First integrals*. "asked by DGFloer §6.0" would remove the doubt; with the repair of C01 the clause is not needed.

## C04 — The description names only MathematicalBilliards §5.7 for this folder

The description says "SymplecticGeometry/IntegrableSystems relates the first integrals of its Convention 4, in prose, to those of MathematicalBilliards §5.7". The same sentence of the README also cites DGFloer §6.0 for the characterization of first integrals by integral curves, which the description leaves out. Right would be: "characterizes the first integrals of its Convention 4 by integral curves, citing DGFloer §6.0, and relates them, in prose, to those of MathematicalBilliards §5.7".

## C05 — Untouched text: §4.1 names a Tau Ceti declaration that the pin has only with the suffix `_iff`

In §4.1 of `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md` (line 663) and in the contract "From Tau Ceti" (line 1346), the unit-mass free-particle generating function is credited to `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource`, which does not exist at the pin. The pin has `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction_eq_cotangentGeneratingSource_iff`, in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/Composition/FreeParticle.lean`. Writing that name would make the pointer resolve. This belongs in a separate pull request.

## N01 — Untouched text: four places cite HamiltonianReduction as "Layer 1" and "Layer 3", which it does not have

The statement of §4.2 (line 708), the Dependencies of Layer 4 (line 815), the scope paragraph (line 1236) and the contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1382–1384). HamiltonianReduction's layers are R1 and R3 (§R1.6 for the cotangent-lift moment map, §R3.0a for the regular reduced space), as the *Needs* line of §4.2 (line 717) already writes.

## N02 — Untouched text: the Dependencies of Layer 4 name only HamiltonianReduction's first layer

The Dependencies of Layer 4 (line 815) omit R3, although §4.2 uses its regular reduced space and says so in its *Needs* line. Adding R3 would make the layer agree with its section.

## Previous findings

- The previous review had no finding. Its five small corrections and two format notes are not repaired: the folder's text is the same as at the head it read. Its C01–C04 concern the changed sentence and are repeated here as C01–C04; its C05, N01 and N02 lie in untouched text and are repeated as C05, N01 and N02. Each was checked again at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 4: {g, f} = 0 ⟺ g constant on every integral curve of X_f (f C², g differentiable, σ nondegenerate) | ℝ², σ = dq∧dp, f = (q²+p²)/2, g = q²+p² | X_f = p∂_q − q∂_p; dg(X_f) = 2qp − 2pq = 0; on γ(t) = (sin t, cos t), g = 1 | both sides true | none |
| same | same f, g = q | dg(X_f) = p, equal to 1 at (0, 1); q(γ(0)) = 0, q(γ(π/2)) = 1 | both sides false | none |
| same, constant Hamiltonian | f constant | X_f = 0, {g, f} = 0 for all g; integral curves constant, every g constant on them | both sides true | none |
| same, roles against DGFloer §6.0 | DGFloer: observable f, Hamiltonian g; here observable g, Hamiltonian f | DGFloer {f, g} = df(X_g) = 0; here {g, f} = dg(X_f) = 0 | swap consistent | none |
| same, at the pin | `IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` | hypotheses: finite dimension, boundaryless, `IsNondegenerate`, f C² (`ContMDiff … 2`), g `MDifferentiable`; curves over `Set.Ioo a b` | identical to the sentence | C01 |
| Conv. 4: equals a MathematicalBilliards §5.7 first integral of R (x, y on one integral curve) | oscillator: γ(0) = (0, 1), γ(π/2) = (1, 0) | g = q²+p²: 1 = 1; g = q: 0 ≠ 1, not a first integral of R | agrees with rows 1 and 2; §5.7 with U = X = M | C02 |
| Conv. 4: in finite dimension nondegeneracy is strong nondegeneracy | σ = dq∧dp; σ = q dq∧dp at q = 0 | flat matrix [[0,−1],[1,0]], det 1, bijective; at q = 0 flat = 0, neither injective nor surjective | holds (injective = bijective in finite dimension) | C03 (wording) |
| DGFloer §6.0 setting against this roadmap's | Banach, boundaryless | finite-dimensional normed spaces are complete; Conv. 1 manifolds have no boundary | hypotheses covered | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 4 | DGFloer §6.0, item *First integrals* | yes, on `main`; identical at this head | yes: strongly nondegenerate ω, Hamiltonian of class C², observable differentiable, boundaryless Banach manifold, curves on open intervals | the pin also proves it (C01) |
| Convention 4 | MathematicalBilliards §5.7 | yes, added by this pull request | yes: a first integral of any relation R on U is F with F x = F y when x, y ∈ U and R x y | §5.7 cites this Convention back, in prose (C02) |

- Source locators checked against the text: 0. The change cites no external source, the README flags no locator as unverified, and no target of the seeded sample lies in the changed sentence or in text it affects (the definition in Convention 4 is unchanged).
- Library declarations opened at the pinned Tau Ceti: `isFirstIntegral_iff_forall_isMIntegralCurveOn_of_isInvertible` and `IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` (`TauCeti/Geometry/Symplectic/Hamiltonian/Integrable.lean`, lines 214 and 228), and the four declarations of `Composition/FreeParticle.lean` whose names begin as the one of C05 (lines 169, 205, 218 and the uses at 285, 295).
- Cross-roadmap citations resolved: 2 (table above), plus HamiltonianReduction's layer ids R1, R3, §R1.6 and §R3.0a for N01, and MathematicalBilliards' consumption of I5.0 and I5.4.
- Record: against the merge base, no layer, item, heading or declaration is removed or retitled; the change is one line extended and five added in Convention 4; `Suggested.lean` is identical to `main`; nothing changes in the family index of `TauCetiRoadmap/SymplecticGeometry/`.
- Automatic checks: all passed. Dependency check: `depcheck: 27 roadmaps, 115 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: four `sorry` warnings (lines 75, 110, 125, 153) and nothing else. Its six declarations were not compared again by `#check`: the file is unchanged and the elaborated signatures show no lost binder.
- The other open pull request changing this roadmap (the rename to "momentum map") merges cleanly with this one. Downstream-use check: not run, a review of a change in which no target statement changed.
- Pull-request text against the head, for this folder: accurate except for the omission of C04.

Overlap check: read HamiltonianSystems and BertrandsTheoremAndTheKeplerProblem (open), HamiltonianReduction and CotangentLagrangian (on `main`), and DGFloer and MathematicalBilliards, which the change cites. First integrals of a Hamiltonian: Tau Ceti's `IsFirstIntegral`, consumed here by name; first integrals of relations and maps: MathematicalBilliards §5.7; the Banach-manifold characterization: DGFloer §6.0. The change gives this roadmap no new object.

Source independence: changed passages only. One passage of six lines compared with the two project texts it paraphrases (DGFloer §6.0, item *First integrals*; MathematicalBilliards §5.7); the shared wording is what the mathematics forces ("constant along every integral curve of", "on an open interval"). The change cites no external source. Largest share, by a rough count, Arnold and Sjamaar, about 4 of 22 locators each. Arrangement not compared: no layer added, removed or reordered.

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2016; Zung 2003) and the Poincaré–Birkhoff theorem by the Conley–Zehnder method (1983), prerequisites of current work on integrable systems and symplectic topology. It rests on the README's summary and references.

## Not verifiable

- Nothing in the changed text.

## Source issues

- none

## For the human reviewers

- none
