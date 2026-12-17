# Review of OcneanuRigidity (pull request #6785 at 909aba8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 32 changed lines since `1508465`. The one added unit, §9.2, was read against [ENO] Theorem 2.31 and §9.1, [GHS] Definition 3.3 and Corollary 3.18, the layers it cites and its consumer; changes are needed. Its fermion statement uses notions (slightly degenerate, fermion, free action on simples) that neither this roadmap nor any cited supplier defines or proves, and its finiteness theorem is stated over ℂ although its own inputs and its source give it for a separable source category over any algebraically closed field. There are four small corrections and one format note, none blocking; nothing is left for a human to decide.

## Previous findings

- none: the previous review of this folder had no finding.

## R01 (P2) — The fermion statement of §9.2 has no hypotheses and no owner: "slightly degenerate", "the fermion f" and "the free action of f on simple objects" are defined and proved nowhere

In the second paragraph of 9.2 (TauCetiRoadmap/OcneanuRigidity/README.md, lines 1185–1187) the target reads "In the slightly degenerate case compare the central-coefficient 2-cocycle for the fermion f with this complex and prove Nat(f⊗id,id)=0 by the free action of f on simple objects." An implementer cannot state this: the roadmap has no braiding in scope at that point, never defines a slightly degenerate category or a fermion, and the fact that `f ⊗ X ≇ X` for every simple `X` is a theorem about the transparent centre that no layer here, no section on the *Needs:* line (lines 1195–1196) and no roadmap on main or in an open pull request states (BraidedFusionAndModularData §1.2 owns the transparent centre but not this fact; a search of all READMEs for "slightly degenerate" finds only this line and an unrelated one). The hypotheses matter. In super vector spaces `f ⊗ 𝟙 = f ≇ 𝟙` and `f ⊗ f = 𝟙 ≇ f`, so by target 0.2 the space is `Hom(f, 𝟙) ⊕ Hom(𝟙, f) = 0`. In the Ising category the invertible `ψ` has self-braiding `−1` but is not transparent and `ψ ⊗ σ ≅ σ`, so the space is one-dimensional; in `Rep(S₃)` the sign character is transparent with self-braiding `+1` and fixes the two-dimensional simple, so it is one-dimensional again. "The central-coefficient 2-cocycle for the fermion" is an object of the consuming roadmap (the tensor defect of an odd derivation, AccessibleTensorTowersAndCompactReconstruction §5.3), not something this roadmap has.

The smallest repair states the theorem in this roadmap's own terms: for `C` a braided fusion category over `k` and `f` an invertible object that is transparent (its double braiding with every object is the identity) with self-braiding `−1`, prove `f ⊗ X ≇ X` for every simple `X` (as a target here with its route and a source locator, or cited from the section of BraidedFusionAndModularData that this pull request adds for it); deduce that with coefficients `X = (f, c_{f,−})` and `Y = 𝟙` in Z(id) the cochain spaces of degrees 0 and 1 are zero, hence by 4.1 every 2-cocycle with these coefficients is zero. Add braided structure to the *Needs:* line, and the Ising and `Rep(S₃)` instances as negative-control Checks.

## R02 (P2) — The finiteness theorem of §9.2 is stated for complex fusion categories only, below what its inputs and its source give

The first paragraph of 9.2 (lines 1167–1170) fixes "complex fusion categories C,D". Every input of the route holds more generally: 4.2 gives `H_DYⁿ(F) = 0` for a separable `C` over any algebraically closed `k`, the orbit theorem 7.3 is over any algebraically closed `K`, and Frobenius–Perron dimensions are characteristic-free. The source says the same: [ENO] §9.1 (arXiv v11, p. 43) records that Theorem 2.31 remains valid in positive characteristic and needs nondegeneracy of the source category only. The roadmap's standing generality is "an algebraically closed field of any characteristic" with separability as the hypothesis, and its existing characteristic-zero headlines are stated for `[IsAlgClosed k] [CharZero k]`, not for ℂ; a library theorem over ℂ alone would have to be proved again for the next user.

State it as the rest of Layer 8 is stated: `C` separable fusion and `D` fusion over an algebraically closed `k`, finitely many `k`-linear monoidal functors `C ⥤ D` up to monoidal isomorphism, and `π₀ Aut_⊗(C)` finite; the characteristic-zero form then follows by 9.1 (PivotalSpherical 6.9), with ℂ as a Check (for instance `Vec(C₂) ⥤ Vec` over ℂ: `H²(C₂, ℂˣ) = 0`, one fibre functor).

## C01 — The scope paragraph still excludes what §9.2 now plans

Under "Excluded" (lines 1111–1113) the README says the roadmap excludes "counting tensor functors between two fixed fusion categories ([ENO] Theorem 2.31, p. 9)". Target 9.2 proves exactly that finiteness, from the same theorem, so a reader cannot tell whether the roadmap owns it. Remove that clause from the exclusion and name the target under "Owned here".

## C02 — §9.2 stands inside "Exact supplier contracts", after Layer 9 has closed

The heading `### 9.2` (line 1165) follows the last bullet of "From other roadmaps, as targets", so it reads as a supplier contract and belongs to no layer; Layer 9 ends at its Dependencies (lines 1079–1081), which still say "Layers 4–8; PivotalSpherical §6.9" although 9.2 also uses Layers 0, 1, 3 and 7. Move the unit to directly after the Checks of 9.1 (before `### Examples` of Layer 9) and extend that Dependencies line.

## C03 — The second paragraph re-plans the coefficient complex and its vanishing, which 3.1, 4.1 and 9.1 already state

"include Davydov–Yetter cohomology with specified central coefficients, not only the trivial coefficient complex. Prove positive-degree vanishing … in characteristic zero" (lines 1182–1185) suggests the roadmap lacks coefficients. It does not: 3.1 defines `C_DY(F; X, Y)` for all `X, Y` in Z(F) from the same [GHS] Definition 3.3, 4.1 proves `H_DYⁿ(F; X, Y) = 0` for `n ≥ 1` from the same Corollary 3.18, and 9.1 removes separability in characteristic zero. "Give the actual tensor-constraint coboundary maps" is the differential of the Conventions. Replace these sentences by a citation of 3.1, 4.1 and 9.1 and keep only what is new (the statement of R01).

## C04 — The *Needs:* line of §9.2 names its geometric input in prose and omits the sections that provide it

"Mathlib finite-type affine schemes and group actions" (line 1196) names no declaration; what the route uses ("openness of every isomorphism orbit and finiteness of orbits by finite type") is the orbit theorem 7.3 of this roadmap, with 7.1–7.2 for the coordinate ring and the gauge group scheme, and the vanishing for a functor is 4.2. Neither is listed, while 8.1 (fusion categories with given fusion rules) is listed and not used. The multiplicity bound uses `TauCeti.frobeniusPerronDim` and `TauCeti.one_le_frobeniusPerronDim` (`CategoryTheory/Semisimple/FrobeniusPerron.lean`); PivotalSpherical §6.2, the one supplier section cited, defines the global dimension and says nothing about Frobenius–Perron dimensions, and the pinned library has no lemma that a monoidal functor preserves them, so that invariance is a step of this target and should be said to be. Suggested line: `*Needs:* 0.1–0.4, 1.1, 3.1, 4.2, 7.1–7.3, 9.1; Tau Ceti frobeniusPerronDim`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.2 | PivotalSpherical §6.2 | yes, on main ("Global dimension without a pivotal structure") | partly | supplies the global dimension behind separability; the Frobenius–Perron bound the text uses is not there (C04) |

## N01 — Form of the new unit

The two source lines are written "Source: ENO, …" without pages, where the rest of the README writes `([ENO] Theorem 2.31, p. 9)` and `([GHS] Definition 3.3, p. 14; Corollary 3.18, p. 25)`; "FP dimensions" would be "Frobenius–Perron dimensions"; the formulas (`Nat(f ⊗ id, id) = 0`, `π₀ Aut_⊗(C)`) would stand in code spans like the others.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
| --- | --- | --- | --- | --- |
| 9.2: finitely many tensor functors `C → D` up to monoidal isomorphism | `Vec → Vec`; `Vec(C₂) → Vec` over ℂ; `Vec(C₂×C₂) → Vec` | 1; `H²(C₂,ℂˣ)=0` gives 1; `H²(C₂×C₂,ℂˣ)=ℤ/2` gives 2 fibre functors | [ENO] Thm 2.31 (ENO2005 line 415): finite; §9.1 (line 1967): only `C` nondegenerate | true; stated narrower than source (R02) |
| 9.2: multiplicity bound by Frobenius–Perron dimensions | `F(Xᵢ) = ⊕ mᵢⱼ Yⱼ`; Fibonacci `τ` to a category with simples of dimension ≥ 1 | `∑ⱼ mᵢⱼ FPdim Yⱼ = FPdim Xᵢ`, so `mᵢⱼ ≤ FPdim Xᵢ`; for `τ`, `mᵢⱼ ≤ 1.618`, so ≤ 1 | pin: `one_le_frobeniusPerronDim` for nonzero objects; no functor-invariance lemma | true; invariance is a step of the target (C04) |
| 9.2: `π₀ Aut_⊗(C)` finite | `Vec(C₂)` over ℂ; `Vec(C₂×C₂)` | `Aut(C₂) ⋉ H²(C₂,ℂˣ)` = 1; `GL₂(𝔽₂) ⋉ ℤ/2`, order 12 | subset of the finite set of functors `C → C`; trivial on objects but not ≅ id: the `ℤ/2` twist | true; agrees with the sentence on object-trivial actions |
| 9.2: positive-degree vanishing with central coefficients, characteristic zero | `Vec(C₂)` over ℂ, coefficient a simple of the centre | `H¹ = H¹(C₂,ℂ) = 0` | 4.1 with 9.1; [GHS] Cor 3.18 (GHS line 1026), Remark 3.19 | true; already targets 3.1, 4.1, 9.1 (C03) |
| 9.2: `Nat(f ⊗ id, id) = 0` | sVec; Ising with `ψ`; `Rep(S₃)` with sign | sVec: `Hom(f,𝟙) ⊕ Hom(𝟙,f) = 0` | Ising: `ψ⊗σ ≅ σ`, dimension 1; `Rep(S₃)`: `sgn⊗E ≅ E`, dimension 1 | true only with transparency and self-braiding −1; hypotheses absent (R01) |
| Scope, "Excluded" clause against 9.2 | the clause at lines 1111–1113 | excludes counting tensor functors, [ENO] Thm 2.31 | 9.2 plans it from [ENO] Thm 2.31 | contradiction (C01) |
| Record: layers and items at the merge base against the head | 10 layers, all `###` units | 0 removed, 0 retitled, 0 lines deleted | 1 heading added (9.2), outside Layer 9 | record kept (C02 for the placement) |

- Source locators checked against the text: 4 ([ENO] Theorem 2.31, p. 9; [ENO] §9.1, p. 43; [GHS] Definition 3.3, p. 14; [GHS] Corollary 3.18 with Remark 3.19, pp. 25–26); 0 wrong.
- Seeded sample: all 15 targets lie in untouched text the change does not affect; none falls in the changed passage, so they stand as accepted on main.
- Library declarations opened at the pin: `TauCeti.frobeniusPerronDim`, `frobeniusPerronDim_tensorObj`, `one_le_frobeniusPerronDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`); no lemma on monoidal functors there.
- Cross-roadmap citations resolved: 1 in the changed unit (PivotalSpherical §6.2, on main); consumer citation read (AccessibleTensorTowersAndCompactReconstruction §5.3 cites §9.2 of this roadmap).
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` at the pins gives 5 `sorry` warnings and nothing else; the change adds, removes and restates 0 declarations, so signatures and the one-tactic probe stand as on main.
- Automatic checks: all passed at this head. Changes outside the pull request's own folders: none.
- Pull request text: the description's sentence on this folder ("OcneanuRigidity §9.2's finite tensor-functor classes and central-coefficient vanishing", added as a supplier section in the same pull request) agrees with the head; 0 sentences contradicted.
- Downstream use: 9.2 as used by AccessibleTensorTowersAndCompactReconstruction §5.3, 3 clauses: finite `π₀ Aut_⊗(M)` → 9.2 first paragraph; coefficient vanishing → 4.1, 9.1; `Nat(f ⊗ id, id) = 0` → no provider for the free action (R01).

Overlap check: read PresentationsOfMonoidalCategories, PivotalSpherical, BraidedFusionAndModularData; nothing shared: no other roadmap, on main or open, plans finiteness of tensor functors or the free action of a transparent fermion; the transparent centre itself is BraidedFusionAndModularData §1.2's. The other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only; 6 passages of 9.2 compared with 2 sources ([ENO] Theorem 2.31 and the paragraph after Remark 2.33, §9.1; [GHS] Definition 3.3, Corollary 3.18 and its proof), none shared beyond standard terms of at most 3 words; largest share GHS, 19 of 51 body citation occurrences; no layer added, removed or reordered, so the contents comparison stands as on main.

Research link: 9.2 states the finiteness of tensor functors of Etingof–Nikshych–Ostrik (2005, Theorem 2.31) and uses the coefficient vanishing of Gainutdinov–Haferkamp–Schweigert (2023, Corollary 3.18); it is consumed by the compact reconstruction of Galindo–Rowell–Ruan (arXiv:2611.27972) as planned in AccessibleTensorTowersAndCompactReconstruction §5.3. Rests on the README's sources and that consumer's README.

## Not verifiable

- The free action of a transparent fermion on simple objects (9.2, second paragraph): the README gives no source for it, so no locator could be checked; the instances in R01 were computed directly.
- BarrBeck §§1, 4: settled as uncertified, cited by locator only; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
