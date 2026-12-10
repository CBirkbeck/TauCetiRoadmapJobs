# Review of SchemeAndStackFoundations (pull request #4787 at 8206d6e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 155 changed lines since `8767275`. The new §1.26 (coarse moduli spaces of quotients by finite locally free groupoids and group schemes), the new §1.27 (graded quasi-coherent algebras on stacks) and the new sentence under Downstream consumers were checked against Stacks 106.12–106.13, Rydh's Theorem (4.1), the pinned Mathlib and Tau Ceti, and the WeightedBlowUps sections that cite them. There is no finding: both coarse-space statements, the clause on invariants after flat base change, the route and every Check hold when computed, and every library declaration named exists at the pins with the hypotheses stated. Accepted, with three small corrections (one of them on untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — §1.27 writes the stack of a scheme and the morphisms of stacks in groupoids as proposed names, although the pinned Tau Ceti declares both

An implementer who reads the italics as proposals would build these carriers again, and *GradedQCohAlg.ofSchemeEquiv* is only the specialization it claims to be if its source is exactly Tau Ceti's stack of `T`. That stack is `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme` (`TauCeti/AlgebraicGeometry/Stack/OfSheaf.lean`), defined as `ofSheaf` of the representable fppf sheaf, and Tau Ceti's `StackInGroupoids.yonedaEquiv` (`TauCeti/AlgebraicGeometry/Stack/Yoneda.lean`) is `Pseudofunctor.yonedaEquiv` with that source. `StackInGroupoids.Hom`, the strong transformations, is in `TauCeti/AlgebraicGeometry/Stack/StackInGroupoids.lean`.

The smallest change: in the *ofSchemeEquiv* bullet (line 4424) write "its stack `h_T` (Tau Ceti `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`)"; in the pullback bullet (line 4419) cite Tau Ceti `StackInGroupoids.Hom`; for scheme points (line 4431) write "through Tau Ceti `StackInGroupoids.yonedaEquiv`"; and add the three names to the *Needs:* line.

## C02 — The Downstream consumers sentence on WeightedBlowUps leaves out its §4.8, which uses §1.27 as well

WeightedBlowUps §4.8 defines `I_•𝒪_{𝒳′}` as the image of the graded homomorphism `f^*I_• → 𝒪_{𝒳′}[t]` for a morphism `f : 𝒳′ → 𝒳` of algebraic stacks: the pullback is §1.27's *GradedQCohAlg.pullback* and the target is its `O_X[t]`, with `f^*O_X[t] ≅ O_Y[t]`. The sentence here (line 9447) ends "and through them its §§4.7 and 6.5". It would read "and through them its §§4.7, 4.8 and 6.5".

## C03 — Untouched text: §1.18 gives as proposed names what the pinned Tau Ceti now declares

In `README.md` §1.18 (lines 3668–3672), *StackInGroupoids*, *StackInGroupoids.Hom*, *StackInGroupoids.ofSheaf* and the 2-Yoneda equivalence are written as targets with no library name. Tau Ceti has `TauCeti.AlgebraicGeometry.StackInGroupoids` (a `SchPseudofunctor` with groupoid fibres that is an fppf stack, which is §1.18's definition), `StackInGroupoids.Hom`, `StackInGroupoids.Hom.IsFiberwiseEquiv` and `StackInGroupoids.ofSheaf` (`Stack/StackInGroupoids.lean`), `StackInGroupoids.ofScheme` (`Stack/OfSheaf.lean`) and `StackInGroupoids.yonedaEquiv` (`Stack/Yoneda.lean`). The record would name them after the statements on an `*In Tau Ceti:*` line. This is for a separate pull request and does not concern this one.

## N01 — Layer 1's opening paragraph (lines 2658–2667) lists what the layer builds and stops at Galois gerbs; one clause each for coarse spaces of finite locally free quotients (§1.26) and graded quasi-coherent algebras on stacks (§1.27) would keep that guide complete.

## N02 — §1.27 carries no locator. The 2-Yoneda lemma that §1.18 cites (Stacks, Categories, Lemma 4.41.2 (004B)) would anchor *ofSchemeEquiv*, and §1.22's citation (Stacks, Definition 96.11.1 (06WG)) the family description.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.26 *finiteLocallyFreeGroupoid_coarse*: ring of invariants | Galois groupoid `Spec ℂ ⇉ Spec ℂ` over ℝ; trivial groupoid | `s^♯z=(z,z)`, `t^♯z=(z,z̄)`, equaliser ℝ, agreeing with §1.21's `[X/R]≃Spec ℝ`; trivial: `A^R=A` | holds | none |
| same: categorical, uniform, bijection on geometric points | Stacks 106.13.2, 106.13.4, 106.13.6, 106.12.2–3; Rydh (4.1) | 0DUM: affine `U,R`, finite locally free `s,t`; 0DUR: uniform categorical among all spaces; (4.1): integral geometric quotient; `U(k)→[U/R](k)` onto (finite flat cover) | supported | none |
| §1.26 *finiteLocallyFree_quotient_coarse*: `A^G` | trivial group; constant Γ; `μ_p` on `𝔽_p[x]`; `𝔾_m` on `k[x]` | `A`; `H⊗A=∏_γ A`, `A^G=A^Γ`; `ζⁿ⊗xⁿ=1⊗xⁿ` iff `p∣n`, so `𝔽_p[x^p]`; `uⁿ⊗xⁿ`, so `k` | matches the Checks | none |
| same: invariants after flat base change | `ℤ/2` on `ℤ[i]` with `ℤ→ℤ[½]` (flat) and `ℤ→𝔽₂` (not flat) | flat: `ℤ[½]=A′`; `𝔽₂[i]=𝔽₂[ε]/(ε²)`, `i↦−i=i`, invariants `𝔽₂[ε]/(ε²)≠𝔽₂` | flatness suffices and is needed | none |
| route: `t=s∘σ`, `a^♯` is `A^G`-linear | point `(g,x)`; `b∈A^G` | `pr₂(g,g·x)=g·x=a(g,x)`; `σ⁻¹σ=id`; `a^♯(bf)=(1⊗b)a^♯(f)` | holds | none |
| ring level: `A^G` is Tau Ceti's coinvariants for `x·g=g⁻¹x` | commutative `H`, `S²=id` | `ρ=swap∘(S⊗1)∘a^♯`; `ρf=f⊗1` iff `a^♯f=1⊗f`; `(x·g)·h=x·(gh)`; integral, surjective under `Module.Finite`, `Module.Projective` | holds | none |
| `μ_p` Check: `π` bijective on `k`-points | `k` algebraically closed of characteristic `p` | `μ_p(k)=1`; torsors `k^×/k^{×p}=1`; classes `=k`; `x↦x^p` bijective on perfect `k` | holds | none |
| §1.27 *GradedQCohAlg.pseudofunctor* | Tau Ceti `pullback`, `pullbackId`, `pullbackComp` | `pullback g ⋙ pullback f ≅ pullback (f ≫ g)`; degreewise Mathlib's comparisons up to `eqToHom`; `hom_ext` by components | coherence reduces as stated | none |
| §1.27 *ofSchemeEquiv*: universes | `Pseudofunctor.yonedaEquiv`, `C=Scheme.{u}` | needs `Cat.{v, max v w′}`: `v=u`, `w′=u+1` gives `Cat.{u,u+1}`, the target of `SchPseudofunctor` | fits | C01 |
| §1.27 `O_X[t]` | `X=h_T`; an arrow of `X(T)` | fibres of `h_{Spec ℤ}` are one-point: arrows act by `1`; `(O_X[t])_x≅Sym O_T`, degree `n` is `O_T` | holds | none |
| §1.27 Check: `Sym ℒ` against `O_X[t]` | `T=Spec ℤ[λ,λ⁻¹]`, automorphism `λ` of `O_T` | degree one: `cλ=c`, `c(λ−1)=0`, `c=0` in a domain; no isomorphism | holds | none |
| Downstream consumers sentence | WeightedBlowUps §§0.3, 1.5, 3.5, 4.7, 4.8 at this head | 0.3 cites §1.26; 1.5, 3.5 cite §1.27; 4.8 uses `f^*I_•→𝒪_{𝒳′}[t]`, not listed | incomplete | C02 |
| ids §1.26, §1.27 against the open QuasicoherentSheavesOnPrestacks revision | its head: §1.26 effective descent, §1.27 twists by torsors | trial merge of the two heads conflicts in this README; the description states the order (this pull request rebases and renumbers) | order stated | none |

Earlier remarks (the previous review read this same head): its C01 (id collision with #2450, no stated order) and C02 (description silent on the revision of this roadmap) are repaired in the description, which now states the revision, its two sections and the rebase order; its C03, C04, C05, N01 and N02 concern the README, which is unchanged, and are C01, C02, C03, N01 and N02 above.

Downstream use: WeightedBlowUps §0.3, "for finite `M`, `π : [Spec A/D(M)] → Spec A₀` is a coarse moduli space", 4 clauses: `D(M)` finite locally free over an affine base → `Λ[M]` free of rank `|M|`; `[Spec A/D(M)]` → §1.21 `actionQuotient`; `A^G = A₀` → `a^♯f = Σ χ_m ⊗ f_m`, invariant iff `f = f₀`; coarse and uniform → §1.26 *finiteLocallyFree_quotient_coarse*.

Downstream use: WeightedBlowUps §1.5, "`𝒫roj_𝒳(R)` for a graded quasi-coherent algebra `R` on an algebraic stack", 3 clauses: `R` → §1.27 *Stacks.GradedQCohAlg*; `x^*R` at a scheme point → §1.27 *ofSchemeEquiv*; base change along `𝒳′ → 𝒳` → §1.27 *GradedQCohAlg.pullback*.

- Source locators checked against the text: 8 (Stacks Definition 106.12.1 (0DUG), Lemmas 106.12.2 (0DUH), 106.12.3 (0DUI), 106.12.4 (0DUJ), 106.13.2 (0DUM), 106.13.4 (0DUP), 106.13.6 (0DUR), at stacks-project book lines 346343–346606; Rydh Theorem (4.1), printed pp. 19–20, rydh-2013 lines 995–1008). The seeded sample (0.7 … 5.8) lies in text the change neither alters nor affects; of it, §1.23's coarse-space sentence shares the locators above and they hold.
- Library declarations opened at the pins: 24. Mathlib: `AlgHom.tensorEqualizerEquiv` (RingTheory/Flat/Equalizer.lean, `[Module.Flat R T]`), `Scheme.Modules.pullbackId`, `pullbackComp`, `pseudofunctor`, the three `pseudofunctor_*` laws (AlgebraicGeometry/Modules/Sheaf.lean), `specULiftZIsTerminal`, `Pseudofunctor.StrongTrans`, `Modification`. Tau Ceti: `ComoduleAlgebra.coinvariants`, `AffineQuotient.projection`, `existsUnique_desc`, `isIntegralHom_projection`, `surjective_projection`, `SchPseudofunctor`, `Pseudofunctor.yonedaEquiv`, `GradedQuasicoherentAlgebra` with `degree`, `pullback`, `pullbackId`, `pullbackComp`, `pullbackDegreeIso`, `gradedSymmetricAlgebra`, `pullbackGradedSymmetricAlgebraIso`, `StackInGroupoids` with `Hom`, `ofSheaf`, `ofScheme`, `yonedaEquiv`, `ConstantGroup.groupScheme`.
- Cross-roadmap citations resolved at this head: WeightedBlowUps §§0.3, 1.5, 3.5, 4.7, 4.8 and its SchemeAndStackFoundations contract; internal §§1.13, 1.14, 1.18, 1.21, 1.22, 1.23.
- The record: from `8767275` to the head, 155 lines added and none removed; no layer or item removed or retitled; two subsections and one sentence added.
- Automatic checks: all pass on this head except, on rerun, the one on changes outside the folder (set aside below). Dependency check output: `depcheck: 30 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, 66 `sorry` warnings, no other diagnostic. No declaration is added or changed, so the binder comparison and the one-tactic probe had nothing new to test.
- Headline theorems: the change adds none; §§1.26–1.27 are stated in the README only, their carriers (quotient stacks, coarse moduli spaces, `Stacks.QCoh`) not being declared at the pins.

Overlap check: read PurityForFlatCohomology, StackPointsAndResidualGerbes, VirtualFundamentalClassPartII, ModularCurves, FunctorOfPoints and QuasicoherentSheavesOnPrestacks (at its open head); nothing shared with §§1.26–1.27. QuasicoherentSheavesOnPrestacks adds different sections under the same two ids, an id collision whose order the description states, not a shared object. Ownership against the other open pull requests was checked by search for graded quasi-coherent algebras on stacks and coarse spaces of finite locally free quotients; no other owner.

Source independence: changed passages only; 7 passages compared with 2 sources (Stacks 106.12–106.13, Rydh (4.1)) and 3 Tau Ceti docstrings, none shared beyond what the mathematics forces (at most 9 consecutive words, the hypotheses on `U`, `R`, `s`, `t`, against stacks-project book line 346419); largest share stacks-project, 906 tagged locators of roughly 2,000; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is the finite locally free case (Grothendieck–Gabriel, as Rydh 2013, Theorem (4.1)) beneath Layer 1's Keel–Mori theorem and the tame stacks of Abramovich–Olsson–Vistoli 2008; §§1.26–1.27 serve the weighted blow-ups of Abramovich–Temkin–Włodarczyk and Quek through WeightedBlowUps. Rests on the README (§1.23, Downstream consumers) and rydh-2013 §4.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder names the three files of `TauCetiRoadmap/WeightedBlowUps`, the new roadmap folder this pull request itself adds.

## Source issues

- **Misprint** in stacks-project at Definition 106.12.1 (0DUG), item (4), p. 7236: the source says "We say" and then gives the property with no subject; it should be "We say f is"; affects nothing.
- **Misprint** in stacks-project at Lemma 106.13.3 (0DUN), proof, p. 7238: the source says part (1) "follows from immediately from" a lemma; it should be "follows immediately from"; affects nothing.
- **Misprint** in stacks-project at Lemma 106.13.6 (0DUR), proof, first paragraph, p. 7240: the source begins the reduction sentence with "This"; it should be "Thus"; affects nothing.

## For the human reviewers

- none
