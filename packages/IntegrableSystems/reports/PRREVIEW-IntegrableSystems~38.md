# Review of IntegrableSystems (pull request #6682 at 83f1db7)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `1d377aa`. Checked: Convention 4, the free-particle sentence of §4.1, the scope paragraph and the contract "From Tau Ceti", against the pinned Tau Ceti theorems they name; the *Needs* citation of §4.1; the record against the merge base; the build, the dependency check and the pull request's text. Accepted with no finding and no small correction. The change repairs the previous review's correction: §4.1 and the contract now name the two pinned theorems that actually show the generating function produces the free motion, for every mass m ≠ 0. Two format notes remain, both in text this pull request does not touch and both carried from the previous review. Nothing is left for a human to decide.

## N01 — Untouched text: four places cite HamiltonianReduction as "Layer 1" and "Layer 3", which it does not have

In `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md`, these are the statement of §4.2 (line 706), the Dependencies of Layer 4 (line 813), the paragraph "Owned elsewhere and consumed here" (line 1234) and the contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1382–1384). HamiltonianReduction's layers are R1 and R3, and the *Needs* line of §4.2 (line 715) already uses those ids.

## N02 — Untouched text: the Dependencies of Layer 4 name only HamiltonianReduction's first layer

The Dependencies of Layer 4 (line 813) leave out R3, although §4.2 uses the regular reduced space and its *Needs* line cites §R3. Adding R3 would make the layer agree with its section.

## Previous findings

- The previous review had no finding.
- Its C01 (the free-particle declaration name does not exist at the pin): repaired. §4.1 now says "Tau Ceti proves it for every mass m ≠ 0 on a real Hilbert space" and names `TauCeti.cotangentGeneratingTarget_freeParticleGeneratingFunction` and `TauCeti.cotangentGeneratedMap_freeParticleGeneratingFunction_eventuallyEq`, and the contract "From Tau Ceti" names the same two. Both are at the pin. They are a better repair than the `_iff` name the previous review offered: that lemma is the matching condition for composing two free motions, whereas these two state the generation claim that the sentence makes.
- Its N01 (HamiltonianReduction "Layer 1" and "Layer 3"): not repaired. That text is untouched, and the note is carried as N01.
- Its N02 (the Dependencies of Layer 4 leave out R3): not repaired. That text is untouched, and the note is carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 4: {g, f} = 0 ⟺ g constant on every integral curve of X_f on an open interval (σ nondegenerate, f C², g differentiable) | ℝ², σ = dq∧dp, f = (q²+p²)/2, g = q²+p² | X_f = p∂_q − q∂_p; dg(X_f) = 2qp − 2pq = 0; on γ(t) = (sin t, cos t), g ≡ 1 | both sides true | none |
| same | same f, g = q | dg(X_f) = p = 1 at (0, 1); g(γ(0)) = 0, g(γ(π/2)) = 1 | both sides false | none |
| same, without differentiability (negative control) | f = p, X_f = ∂_q; g(q, p) = W(q), W nowhere differentiable | the junk derivative 0 gives {g, f} ≡ 0, but g(q₀ + t, p₀) = W(q₀ + t) is not constant | equivalence fails, so the sentence correctly assumes g differentiable | none |
| same, degenerate | f constant, or M of dimension 0 | X_f = 0, {g, f} ≡ 0; integral curves constant | both sides true | none |
| same, against the pinned theorem | `SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` | `[FiniteDimensional ℝ E]`, `[BoundarylessManifold I M]`, `σ.IsNondegenerate`, `ContMDiff … 2 f`, `MDifferentiable … g`, curves on `Set.Ioo a b` | sentence plus Convention 1 = the theorem's hypotheses | none |
| §4.1: S = −m‖q − Q‖²/(2t) generates the free motion, Tau Ceti for m ≠ 0, t ≠ 0 | n = 1, m = 2, t = 1; p = ∂_qS, P = −∂_QS | S = −(q − Q)²; p = 2(Q − q), P = 2(Q − q); Q = q + p/2 = q + (t/m)p, P = p | matches the flow (q + (t/m)p♯, p) | none |
| same, negative mass | m = −1, t = 1 | S = (q − Q)²/2; p = q − Q, P = q − Q; Q = q − p = q + (t/m)p, P = p | holds, as "every m ≠ 0" says | none |
| same, junk cases | m = 0 or t = 0 in Lean | S ≡ 0, so the target is (Q, 0) while φ_t of the source is (q, 0); they differ for Q ≠ q | m ≠ 0, t ≠ 0 are needed; the sentence and `hm`, `ht` carry them | none |
| same, trivial space | E = 0 | every point is 0; both sides are (0, 0) | holds | none |
| Contract: "(on a real Hilbert space, m ≠ 0, t ≠ 0)" | `cotangentGeneratingTarget_freeParticleGeneratingFunction`, `cotangentGeneratedMap_freeParticleGeneratingFunction_eventuallyEq` | `[InnerProductSpace ℝ E]`, `[CompleteSpace E]`, `hm`, `ht`; `hS`, `hM` hold at every point when m, t ≠ 0 | true | none |
| Check of §4.1 (affected): the unit-mass generator moves at the wrong speed | m = 2, t = 1 | unit mass gives Q = q + p; the true motion gives Q = q + p/2 | Check consistent with "every mass" | none |
| Headline `exists_actionAngle` (unchanged) | n = 1, F = (q²+p²)/2, L the circle of radius r > 0, period 2π | I = r²/2; with q = √(2I) sin θ, p = √(2I) cos θ: dq∧dp = dθ∧dI; F = I | conclusion holds | none |
| Headline `mfderiv_proj_lagrangianVectorField` (unchanged) | M = ℝ, L = v²/2 − V(q) | ω_L = dq∧dv, E = v²/2 + V; X_E = v∂_q − V′∂_v; dπ(X_E) = v | holds; the wrong sign would give −v | none |
| Headline `mfderiv_legendreMap_lagrangianVectorField` (unchanged) | same L | FL(q, v) = (q, v), H = p²/2 + V, X_H = (p, −V′); dFL(X_E) = (v, −V′) = X_H at p = v | holds | none |
| Headline `strict_annulus_two_fixed_points` (unchanged) | F(x, y) = (x + c(y − 1/2), y), c > 0, ρ = 1 | det DF = 1; lower boundary moves by −c/2, upper by +c/2; fixed points y = 1/2, e.g. (0, 1/2), (1/2, 1/2) | two distinct fixed points, as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 (*Needs:*) | CotangentLagrangian Layer 3 (main) | yes, Layer 3 with §3.0a | yes: projections (q, ∂_qS) and (Q, −∂_QS), and the free particle recorded by the same Tau Ceti theorem | the convention matches the Check of §4.1 |

- Source locators checked against the text: 0. The changed passages cite no external source, the README flags no locator as unverified, and the one seeded target in the changed text (§4.1) carries no source locator. The other seeded targets lie in untouched, unaffected text.
- Library declarations opened at the pinned Tau Ceti: `freeParticleGeneratingFunction` (line 62), `cotangentGeneratingTarget_freeParticleGeneratingFunction` (190) and `cotangentGeneratedMap_freeParticleGeneratingFunction_eventuallyEq` (204), with `[CompleteSpace E]` at line 147, all in `TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/FreeParticle.lean`; `freeParticleEvolution` (line 75 of `Hamiltonian/FreeParticle.lean`); `cotangentGeneratingSource` and `cotangentGeneratingTarget` (`GeneratingFunction/Basic.lean`, lines 100 and 104); `SmoothTwoForm.IsFirstIntegral` (108) and `SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` (228) in `Hamiltonian/Integrable.lean`. The old name `…_eq_cotangentGeneratingSource` occurs nowhere at the pin.
- Cross-roadmap citations resolved: CotangentLagrangian Layer 3 and §3.0a on main. HamiltonianReduction's layer ids on main (R1, R3; it has no "Layer 1") were checked for N01 and N02. BertrandsTheoremAndTheKeplerProblem (open) cites §4.2, which the change does not touch.
- Record: no layer, item or heading is removed or retitled; §4.1 keeps its statement and gains correct declaration names; `Suggested.lean` is identical to `main`; the family index of `TauCetiRoadmap/SymplecticGeometry/` is unchanged; `main` has not changed this family since the merge base. Outside the folder, the pull request changes only the three roadmap folders the brief names as its own.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 144 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: four `sorry` warnings (lines 75, 110, 125, 153) and nothing else. The file is unchanged; I compared the elaborated signatures of its six declarations with the README and found no lost binder.
- Pull-request text, for this folder: the sentence on IntegrableSystems (Convention 4 after the pinned theorem; the generating function cited for every m ≠ 0) is true of the head; nothing is added, removed or renumbered and no supplier changes. The claim that the hunks are carried unchanged holds: this README is identical at the head of the dynamics-definitions pull request.
- Other open pull requests changing this roadmap: the dynamics-definitions pull request carries the identical README and merges cleanly. The "momentum map" pull request conflicts only in the generated `SymplecticGeometry/STATUS.md`, which this pull request does not change: the conflict is with `main`'s progress reports. Downstream-use check: not run, as this is a review of the change and no headline statement changed.

Overlap check: read HamiltonianSystems and BertrandsTheoremAndTheKeplerProblem (open), and CotangentLagrangian and HamiltonianReduction (on main). There are two shared objects. The first is the free-particle generating function, owned by Tau Ceti: CotangentLagrangian §3.0a and §4.1 here both record the same pinned theorem, as on main before this change. The second is the characterization of first integrals by integral curves, owned by Tau Ceti: Convention 4 cites the pinned theorem, while HamiltonianSystems (open, later) states the same equivalence as a target of its own, which is a matter for that roadmap. The change gives this roadmap no new object.

Source independence: changed passages only. Three passages (Convention 4's sentence, the §4.1 sentence and the contract's parenthesis) were compared with the docstrings of the pinned theorems they name; the change cites no external source. The shared wording is what the mathematics forces ("constant along every integral curve", "on a real Hilbert space"). By a rough count the largest shares are Arnold and Sjamaar, 4 of about 21 locators each. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: The headline targets are the Liouville–Arnold theorem, Duistermaat's obstruction theory for global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2017; Zung 2003) and the strict Poincaré–Birkhoff theorem (Le Calvez–Wang 2010; Conley–Zehnder 1983). These are prerequisites of current work on integrable systems and symplectic topology. This line rests on the README's summary and references.

## Not verifiable

- Nothing in the changed text.

## Source issues

- none

## For the human reviewers

- none
