# Review of IntegrableSystems (pull request #6682 at 83f1db7)
Folder: `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `1d377aa`. Checked: the sentence added to Convention 4, the free-particle sentence of §4.1, the scope paragraph and the two entries of the contract "From Tau Ceti", each against the pinned Tau Ceti theorem it names; the *Needs* citation of §4.1; the record against the merge base; the elaboration, the dependency check and the pull request's text. Accepted: no finding and no small correction. Two format notes remain, both in text this pull request does not touch. Nothing is left for a human to decide.

## N01 — Untouched text: four places cite HamiltonianReduction as "Layer 1" and "Layer 3", ids it does not have

In `TauCetiRoadmap/SymplecticGeometry/IntegrableSystems/README.md`: the statement of §4.2 (line 706), the Dependencies of Layer 4 (line 813), the paragraph "Owned elsewhere and consumed here" (line 1234) and the contract "From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction" (lines 1382–1384). HamiltonianReduction's layers are R1 and R3, and the *Needs* line of §4.2 (line 715) already writes §R1 and §R3; a reader searching that roadmap for "Layer 1" finds nothing.

## N02 — Untouched text: the Dependencies of Layer 4 name only HamiltonianReduction's first layer

The Dependencies of Layer 4 (line 813) omit R3, although §4.2 uses the regular reduced space and its *Needs* line cites §R3. Adding R3 there would make the layer agree with its section.

## Previous findings

- The previous review (of this same head) had no finding and no small correction.
- Its N01 (HamiltonianReduction "Layer 1" and "Layer 3"): not repaired; the text is untouched and the note is carried as N01.
- Its N02 (the Dependencies of Layer 4 omit R3): not repaired; the text is untouched and the note is carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 4: {g, f} = 0 ⟺ g constant on every integral curve of X_f on an open interval (σ nondegenerate, f C², g differentiable) | ℝ², σ = dq∧dp, f = (q²+p²)/2, g = q²+p² | X_f = p∂_q − q∂_p; dg(X_f) = 2qp − 2pq = 0; on γ(t) = (sin t, cos t), g ≡ 1 | both sides true | none |
| same, failing instance | same f, g = q | dg(X_f) = p, equal to 1 at (0, 1); g(γ(0)) = 0, g(γ(π/2)) = 1 | both sides false | none |
| same, g not differentiable (negative control) | f = p, X_f = ∂_q, g(q, p) = W(q) nowhere differentiable | junk derivative 0 gives {g, f} ≡ 0; g(q₀ + t, p₀) = W(q₀ + t) not constant | equivalence fails; the sentence rightly assumes g differentiable | none |
| same, degenerate | f constant; dim M = 0 | X_f = 0, bracket 0, integral curves constant | both sides true | none |
| same, against the pin | `SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` | `[FiniteDimensional ℝ E]`, `[BoundarylessManifold I M]`, `IsNondegenerate`, `ContMDiff … 2 f`, `MDifferentiable … g`, `Set.Ioo a b`; `IsFirstIntegral σ f g` is {g, f} = 0 | sentence with Convention 1 (finite-dimensional, no boundary) equals the theorem | none |
| §4.1: S = −m‖q − Q‖²/(2t) generates the time-t free motion; Tau Ceti for m ≠ 0, t ≠ 0 | n = 1, m = 2, t = 1; p = ∂_qS, P = −∂_QS | S = −(q − Q)²; p = 2(Q − q) = P; Q = q + p/2 = q + (t/m)p | matches (q + (t/m)p♯, p) | none |
| same, negative mass | m = −1, t = 1 | S = (q − Q)²/2; p = P = q − Q; Q = q − p = q + (t/m)p | holds, as "every mass m ≠ 0" says | none |
| same, junk values | m = 0 or t = 0 | S ≡ 0: source (q, 0), target (Q, 0); evolution of (q, 0) is (q, 0) ≠ (Q, 0) for Q ≠ q | m ≠ 0 and t ≠ 0 needed; the pinned `hm`, `ht` and the text carry them | none |
| same, zero space | E = 0 | both sides (0, 0) | holds | none |
| Contract parenthesis "(on a real Hilbert space, m ≠ 0, t ≠ 0)" | the two pinned theorems | `[InnerProductSpace ℝ E]`, `[CompleteSpace E]`, `hm`, `ht`; second theorem is local (`=ᶠ[𝓝 …]`) with `hS`, `hM` | true | none |
| Check of §4.1 (affected by the change) | m = 2, t = 1 | unit-mass generator gives Q = q + p; true motion Q = q + p/2 | Check agrees with the every-mass statement | none |
| Headline `exists_actionAngle` (unchanged) | n = 1, F = (q²+p²)/2, circle of radius r > 0 | I = r²/2; q = √(2I) sin θ, p = √(2I) cos θ gives dq∧dp = dθ∧dI, F = I | holds | none |
| Headline `mfderiv_proj_lagrangianVectorField` (unchanged) | M = ℝ, L = v²/2 − V(q) | X_E = v∂_q − V′∂_v; dπ(X_E) = v | holds; a sign error would give −v | none |
| Headline `strict_annulus_two_fixed_points` (unchanged) | F(x, y) = (x + c(y − 1/2), y), c > 0 | boundary displacements −c/2 and +c/2; fixed points on y = 1/2, e.g. x = 0 and x = 1/2 | two distinct fixed points | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 (*Needs:*) | CotangentLagrangian Layer 3 (main) | yes, Layer 3 with §3.0a | yes: the generating-function projections (q, ∂_qS), (Q, −∂_QS) and the same pinned free-particle theorem | convention agrees with the Check of §4.1 |

- Source locators checked against the text: 0. The changed passages cite no external source and the README flags no locator as unverified; the seeded targets other than §4.1 lie in untouched, unaffected text, and §4.1's changed sentence carries only library names.
- Library declarations opened at the pinned Tau Ceti: `SmoothTwoForm.IsFirstIntegral` and `SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` (`TauCeti/Geometry/Symplectic/Hamiltonian/Integrable.lean`); `freeParticleGeneratingFunction`, `cotangentGeneratingTarget_freeParticleGeneratingFunction`, `cotangentGeneratedMap_freeParticleGeneratingFunction_eventuallyEq` (`TauCeti/Geometry/Symplectic/Cotangent/GeneratingFunction/FreeParticle.lean`); `freeParticleEvolution` (`TauCeti/Geometry/Symplectic/Hamiltonian/FreeParticle.lean`). The name the merge base cited, `…_eq_cotangentGeneratingSource`, exists at the pin only with the suffixes `_iff` and `_iff_eq`, which are other theorems.
- Cross-roadmap citations resolved: CotangentLagrangian Layer 3 and §3.0a on main (and unchanged in its open revision); HamiltonianReduction's layer ids on main (R1, R1a, R2, R2a, R3, R4, R5) for N01 and N02. BertrandsTheoremAndTheKeplerProblem (open) cites §4.2 here, which the change does not touch.
- Record: no layer, item or heading removed or retitled; §4.1 keeps its statement; `Suggested.lean` is unchanged; the family index files are unchanged by the pull request. The folder at this head is identical to the folder on `main` now (`main` gained the same hunks from the dynamics-definitions pull request), so for this folder the merge is a no-op.
- Other changes of the pull request: only the three other roadmap folders named as its own. Merging `main` conflicts only in `TauCetiRoadmap/ReductiveGroups/README.md`, as the description says.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 136 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: four `sorry` warnings (lines 75, 110, 125, 153), nothing else. The worker's elaborated signatures of the six declarations were compared with the README: no lost binder; nothing changed in the file. The one-tactic probe and the downstream-use check were not rerun: no Lean declaration and no headline statement changed.
- Pull-request text, for this folder: "Convention 4 states, after the pinned Tau Ceti theorem, that first integrals are the functions constant along integral curves of X_f; the free-particle generating function is cited for every mass m ≠ 0" is true of the head; "No section is added" and "`main` has every hunk this branch carried from it" hold for this folder. The other open pull request changing this family ("momentum map") conflicts only in the generated `SymplecticGeometry/STATUS.md`, which this pull request does not change.

Overlap check: read HamiltonianSystems and BertrandsTheoremAndTheKeplerProblem (open), CotangentLagrangian and HamiltonianReduction (main). Two shared objects, both owned by Tau Ceti: the free-particle generating function (CotangentLagrangian §3.0a and §4.1 here record the same pinned theorems) and the characterization of first integrals by integral curves (Convention 4 cites the pinned theorem; HamiltonianSystems, open, defines first integrals by the same bracket equation). The change gives this roadmap no new object.

Source independence: changed passages only. 3 passages (the sentence of Convention 4, the sentence of §4.1, the contract's parenthesis) compared with 1 source, the docstrings of the pinned Tau Ceti theorems they name; the change cites no external source. Shared wording is what the mathematics forces ("constant along every integral curve", "on a real Hilbert space"). Largest share of locators not recounted; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: The headline targets are the Liouville–Arnold theorem with Duistermaat's obstructions to global action–angle coordinates (Duistermaat 1980; Sjamaar 2011), Hamiltonian monodromy (Efstathiou–Giacobbe–Mardešić–Sugny 2016; Zung 2000) and the strict Poincaré–Birkhoff theorem (Le Calvez–Wang; Conley–Zehnder 1983), prerequisites of current work on integrable systems; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed text.

## Source issues

- none

## For the human reviewers

- none
