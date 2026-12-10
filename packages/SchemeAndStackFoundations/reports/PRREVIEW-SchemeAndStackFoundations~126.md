# Review of SchemeAndStackFoundations (pull request #4787 at 8206d6e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 155 changed lines since `8767275`. This review covers the new §1.26 (coarse moduli spaces of quotients by finite locally free groupoids and group schemes), the new §1.27 (graded quasi-coherent algebras on stacks) and the new Downstream consumers sentence, against Stacks 106.12–106.13, Rydh (4.1), the pinned Mathlib and Tau Ceti, and the WeightedBlowUps text that cites them. There is no finding. Both coarse-moduli statements, the invariants-after-flat-base-change clause, the route and every Check hold when computed out. Every library declaration named exists at the pins with the stated hypotheses. The verdict is accepted with five small corrections and two format notes, none blocking. The most pressing correction is C01: the open QuasicoherentSheavesOnPrestacks pull request (#2450) adds a different §1.26 and §1.27 to this same README, so one of the two pull requests has to renumber. Nothing is left for a human to decide.

## C01 — This pull request and the open QuasicoherentSheavesOnPrestacks pull request (#2450) both add a §1.26 and a §1.27 to this README, on different subjects, and no order between them is stated

Whichever merges second either stops on a conflict or, if both blocks are kept, leaves two sections under each id. A citation such as "SchemeAndStackFoundations §1.27" would then name two different results. Here, §1.26 is the coarse-moduli section (line 4324) and §1.27 is graded quasi-coherent algebras on stacks (line 4393); WeightedBlowUps cites both. At #2450's head (ca60629), §1.26 is "Effective descent of schemes with a relatively ample invertible module" and §1.27 is "Twists of quasi-projective schemes by torsors". QuasicoherentSheavesOnPrestacks cites that §1.27 (`contractedProduct_quasiProjective`) in its §8.4, its Dependencies and its supplier contract. `git merge-tree` shows #2450's head merging cleanly with `main` but conflicting with this head in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, at the place where both insert after §1.25. The merge-order block of the description lists four pull requests and not #2450.

QuasicoherentSheavesOnPrestacks precedes WeightedBlowUps in the merge order. The smallest repair is to name #2450 in the merge-order paragraph and rebase on it once it merges. This pull request's two sections then take the next free ids (§1.28 and §1.29 if #2450 is unchanged), and the Downstream consumers sentence here and the WeightedBlowUps citations are updated to match (its §§0.3, 1.3, 1.5, 2.2, 2.3, 3.5, 4.5, the Layer 0–4 Dependencies and its SchemeAndStackFoundations contract). Alternatively, the description could state that this pull request goes first and #2450 renumbers.

## C02 — The description does not say that the pull request revises SchemeAndStackFoundations, and its validation sentence says no file outside the new folder changes

The description describes only the new roadmap: "Roadmap folder `TauCetiRoadmap/WeightedBlowUps` (README, `Suggested.lean`, `metadata.toml`)". Its validation sentence ends by saying that the pull request changes no file outside that one folder. The head also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md` (155 lines added, none removed), a roadmap on `main`. Text that would be right, after the folder sentence: "It also revises SchemeAndStackFoundations, which is on main: it adds §1.26 (coarse moduli spaces of quotients by finite locally free groupoids and group schemes) and §1.27 (graded quasi-coherent algebras on stacks), which WeightedBlowUps cites, and a sentence on WeightedBlowUps under its Downstream consumers. Nothing there is removed or renumbered, and its `Suggested.lean` is unchanged." The validation sentence would then name both folders as the pull request's own.

## C03 — §1.27 gives the stack of a scheme and the morphisms of stacks in groupoids as proposed names, although the pinned Tau Ceti declares both

An implementer reading the italics would build these again. The equivalence *GradedQCohAlg.ofSchemeEquiv* depends on its source being exactly Tau Ceti's stack of `T`. That stack is `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme` (`TauCeti/AlgebraicGeometry/Stack/OfSheaf.lean`), whose underlying pseudofunctor is the `Pseudofunctor.ofPresheaf (yoneda.obj T)` that `CategoryTheory.Pseudofunctor.yonedaEquiv` takes as its source. Tau Ceti's own `StackInGroupoids.yonedaEquiv` (`Stack/Yoneda.lean`) is this equivalence for a stack target. `StackInGroupoids.Hom`, the strong transformations, is in `Stack/StackInGroupoids.lean`. The repair needs three citations. In the *ofSchemeEquiv* bullet (line 4424), write "its stack `h_T` (Tau Ceti `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`)" for *StackInGroupoids.ofSheaf*. In the pullback bullet (line 4419), write Tau Ceti `StackInGroupoids.Hom` for *StackInGroupoids.Hom*. For scheme points (line 4431), write "through Tau Ceti `StackInGroupoids.yonedaEquiv`". Then add the three to the *Needs:* line.

## C04 — The Downstream consumers sentence on WeightedBlowUps omits its §4.8, which also uses §1.27

WeightedBlowUps §4.8 (strict transforms over an algebraic stack) defines `I_•𝒪_{𝒳′}` as the image of the graded homomorphism `f^*I_• → 𝒪_{𝒳′}[t]`. That homomorphism is §1.27's *GradedQCohAlg.pullback* composed with its `O_X[t]`. The sentence here (line 9447) ends "and through them its §§4.7 and 6.5". Would read: "and through them its §§4.7, 4.8 and 6.5". WeightedBlowUps' own §4.8 *Needs:* line omits §1.27 as well; that is for its own review.

## C05 — Untouched text: §1.18 gives as proposals what the pinned Tau Ceti now declares, and §1.21's `actionQuotient` likewise, with no *In Tau Ceti:* line

This concerns `README.md` §1.18, lines 3668–3672, and §1.21, line 3888. Tau Ceti has `TauCeti.AlgebraicGeometry.StackInGroupoids` (an fppf stack with groupoid fibres, exactly §1.18's definition), `StackInGroupoids.Hom`, `StackInGroupoids.Hom.IsFiberwiseEquiv`, `StackInGroupoids.ofSheaf` and `StackInGroupoids.isFiberedInGroupoids` (all in `Stack/StackInGroupoids.lean`), `StackInGroupoids.ofScheme` (`Stack/OfSheaf.lean`) and `StackInGroupoids.yonedaEquiv` (`Stack/Yoneda.lean`). For §1.21 it has `CategoryTheory.Over.actionQuotient`, the quotient stack of an action on the big fppf site of `S` (`Stack/ActionQuotient.lean`). The record should name them after the statements on an `*In Tau Ceti:*` line. This belongs in a separate pull request and does not block this one.

## N01 — Layer 1's opening paragraph (lines 2658–2666) and its row in the layer table list what the layer builds and end at Galois gerbs. One clause each for finite flat coarse spaces (§1.26) and graded quasi-coherent algebras on stacks (§1.27) would keep that guide complete.

## N02 — §1.27 carries no locator. For *ofSchemeEquiv*, the 2-Yoneda lemma that §1.18 already cites (Stacks, Categories, Lemma 4.41.2 (004B)) would anchor it. For the family description, §1.22's citation would serve.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.26 *finiteLocallyFreeGroupoid_coarse*, invariants | Galois groupoid `Spec ℂ ⇉` over ℝ; trivial groupoid `U ⇉ U` | `s^♯z=(z,z)`, `t^♯z=(z,z̄)`: equaliser ℝ, matching §1.21's `[X/R]≃Spec ℝ`; trivial: `A^R=A`, π identity | holds | none |
| same, bijection on geometric points | `μ_p` on `𝔸¹` over `𝔽̄_p`; general `k` algebraically closed | fibre of `U→M` nonzero integral `k`-algebra has `k`-point; `Isom(a,b)` finite over `k`, nonempty after extension ⇒ `k`-point | holds (0DUP universal homeomorphism, Rydh (4.1)) | none |
| §1.26 *finiteLocallyFree_quotient_coarse*, `A^G` | constant Γ; `μ_p` on `𝔽_p[x]`; `𝔾_m` on `k[x]` | `Λ^Γ⊗A=∏A`, `A^G=A^Γ`; `Σc_nζ^{n mod p}⊗xⁿ` ⇒ `𝔽_p[x^p]`; `uⁿ⊗xⁿ` ⇒ `A^G=k` | matches Checks | none |
| same, invariants after flat base change | `μ₂` on `ℤ[x]`, `A′=ℤ[x²,x⁻²]`; `ℤ/2` on `ℤ[i]`, `ℤ→ℤ[½]` and `ℤ→𝔽₂` | `ℤ[x²,x⁻²]=A′`; `ℤ[½]=A′`; non-flat `𝔽₂`: invariants `𝔽₂[ε]/ε²≠𝔽₂` | flatness sufficient, needed | none |
| route: `t=s∘σ`, σ invertible, `a^♯` is `A^G`-linear | point `(g,x)`; `b∈A^G` | `s(σ(g,x))=g·x=a(g,x)`; `σ⁻¹σ(g,x)=(g,x)`; `a^♯(bf)=(1⊗b)a^♯f` | holds | none |
| ring level: `A^G` = Tau Ceti coinvariants of `x·g=g⁻¹x` | commutative `H`, `S²=id` | `ρ=swap∘(S⊗1)∘a^♯`; `ρf=f⊗1 ⟺ a^♯f=1⊗f`; integral/surjective need `Module.Finite`, `Module.Projective`, as stated | holds | none |
| `μ_p` Check: π bijective on `k`-points | `k=𝔽̄_p` | `μ_p(k)=1`, `H¹(k,μ_p)=k^×/k^{×p}=1`; `x↦x^p` is Frobenius, bijective | holds | none |
| §1.27 *GradedQCohAlg.pseudofunctor*, universes | `GradedQuasicoherentAlgebra T` | objects `Type (u+1)`, morphisms `Type u`: `Cat.{u,u+1}`, the target of `SchPseudofunctor` | fits | none |
| §1.27 *ofSchemeEquiv* | `X=h_T`; family `g↦g^*S` | `Pseudofunctor.yonedaEquiv` needs `Cat.{v,max v w′}`: `v=u`, `w′=u+1`; value at `𝟙_T`: `𝟙^*S≅S` by `pullbackId` | holds | C03 |
| §1.27 `O_X[t]` | `X=h_T`; arrow of `X(T)` | `(O_X[t])_x≅O_T[t]`; arrow goes to the identity of the one-object fibre, acts by 1 | holds | none |
| §1.27 Check `Sym ℒ` vs `O_X[t]` | `T=Spec ℤ[λ,λ⁻¹]`, automorphism λ of `O_T` | degree one: `cλ=c` ⇒ `c(λ−1)=0` ⇒ `c=0` (domain): no isomorphism | holds | none |
| §1.27 *degree n*, *pullback f* | `f:Y→X`, `y∈Y(T)` | `((f^*R)_y)_n=(R_{f(y)})_n`; Tau Ceti `pullbackDegreeIso` gives the degree-n comparison | holds | none |
| Downstream consumers sentence | WeightedBlowUps §§0.3–6.5 at this head | 0.3 cites §1.26; 1.3, 2.2, 2.3, 4.5 "with §1.26"; 1.5, 3.5 cite §1.27; §4.8 uses `f^*I_•→𝒪[t]`, unlisted | incomplete | C04 |
| ids §1.26, §1.27 against #2450 | #2450 head ca60629 | there: effective descent, twists by torsors; here: coarse spaces, graded algebras; merge-tree conflict in this README | collision | C01 |

Downstream use: WeightedBlowUps §0.3, "for finite `M`, `π : [Spec A/D(M)] → Spec A₀` is a coarse moduli space", 5 clauses: `D(M)` finite locally free over an affine base → GroupSchemesOverABase §1.1 (`diagonalizable`), Hopf algebra `Λ[M]` free of rank `|M|`; action ↔ `M`-grading → WeightedBlowUps 0.2; `[Spec A/D(M)]` → §1.21 `actionQuotient`; `A^G = A₀` → `a^♯f = Σ χ_m ⊗ f_m` (computed); coarse and uniform → §1.26 *finiteLocallyFree_quotient_coarse*.

Downstream use: WeightedBlowUps §1.5, "`𝒫roj_𝒳(R)` for `R` a graded quasi-coherent algebra on an algebraic stack", 4 clauses: `R` → §1.27 *Stacks.GradedQCohAlg*; `x^*R` at a scheme point → §1.27 *ofSchemeEquiv* (Tau Ceti `Pseudofunctor.yonedaEquiv`); `ψ : x^*R → O_T[t]` → §1.27 closing paragraph; base change along `𝒳′ → 𝒳` → §1.27 *GradedQCohAlg.pullback*.

- Source locators checked against the text: 11. These are Stacks 106.12.2 (0DUH), 106.12.3 (0DUI), 106.13.2 (0DUM), 106.13.4 (0DUP) and 106.13.6 (0DUR); 97.17.2 (06FI); 78.11.1 (043W), 78.16.2 (0448), 78.20.1 (044Q) and 78.22.2 (04M9); and Rydh (4.1), pp. 19–20 of the 2012-05-04 manuscript, the pagination the References entry declares (stacks-project book lines 346337–346606, 328076; rydh-2013 lines 995–1008).
- Library declarations opened at the pins: 27. Mathlib: `AlgHom.tensorEqualizerEquiv` (RingTheory/Flat/Equalizer.lean); `Scheme.Modules.pullbackComp`, `pseudofunctor_associativity`, `pseudofunctor_left_unitality`, `pseudofunctor_right_unitality` and `Scheme.Modules.pseudofunctor` (AlgebraicGeometry/Modules/Sheaf.lean); `specULiftZIsTerminal`; `Pseudofunctor.StrongTrans` and `StrongTrans.Modification`. Tau Ceti: `ComoduleAlgebra.coinvariants`; `AffineQuotient.projection`, `existsUnique_desc`, `isIntegralHom_projection` and `surjective_projection`; `SchPseudofunctor`; `Pseudofunctor.yonedaEquiv`; `GradedQuasicoherentAlgebra` with `.degree`, `.pullback`, `.pullbackId`, `.pullbackComp` and `.pullbackDegreeIso`; `gradedSymmetricAlgebra` and `pullbackGradedSymmetricAlgebraIso`; `StackInGroupoids` with `.Hom`, `.ofSheaf`, `.ofScheme` and `.yonedaEquiv`; `Over.actionQuotient`; `ConstantGroup.groupScheme`.
- Cross-roadmap citations resolved at this head: WeightedBlowUps §§0.3, 1.3, 1.5, 2.2, 2.3, 3.5, 4.5, 4.7, 4.8, 6.3 and 6.5, and its SchemeAndStackFoundations contract. At #2450's head: QuasicoherentSheavesOnPrestacks §8.4 and its contract, and SchemeAndStackFoundations §§1.26–1.27. Internal: §§1.13, 1.14, 1.18, 1.21, 1.22 and 1.23.
- The record: the README at `8767275` against the head shows 0 deleted lines, no layer or item removed or retitled, and two subsections and one sentence added.
- Automatic checks: the gate passes every check except the outside-folder one, which is set aside below. Dependency check: `depcheck: 33 roadmaps, 163 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, which this pull request does not change, exits 0 with 66 `sorry` warnings and no other diagnostic. No declaration is added or changed, so the binder check was not rerun.
- Ownership: the roadmaps grep over `main` and all 403 open heads finds no other owner of graded quasi-coherent algebras on stacks or of coarse spaces of finite flat quotients. `git merge-tree` shows #2450 conflicting with this head and not with `main`.

Overlap check: read PurityForFlatCohomology, StackPointsAndResidualGerbes, VirtualFundamentalClassPartII, ModularCurves, FunctorOfPoints and QuasicoherentSheavesOnPrestacks (at #2450's head). StackPointsAndResidualGerbes assigns coarse spaces to SchemeAndStackFoundations §1.23 and only uses them. ModularCurves §0.3 owns free finite quotients and finite locally free equivalence relations (Tau Ceti `Scheme.Hom.affineCoequalizerπ`), not quotient stacks of groupoids. VirtualFundamentalClassPartII only uses coarse maps. Nothing is shared with §§1.26–1.27; #2450 is an id collision, not a shared object (C01).

Source independence: changed passages only. 7 passages were compared with 2 sources (Stacks 106.12–106.13, Rydh (4.1)) and 3 library docstrings (Tau Ceti `Quotient/ComoduleAlgebra.lean`, `GradedAlgebra/Pullback.lean`, `Descent/Yoneda.lean`). Nothing is shared beyond phrasing the mathematics forces (at most 9 consecutive words, "affine and s, t : R → U finite locally free", against stacks-project line 346419). The largest share of locators is stacks-project's, about 920 tagged locators in a README of roughly 1,100. Contents were not compared, since no layer is added, removed or reordered.

Research link: §1.26 specialises Layer 1's coarse-space theory (Keel–Mori after Rydh 2013, Theorem (6.12); tame stacks after Abramovich–Olsson–Vistoli 2008) to finite locally free quotients, via Gabriel's theorem as Rydh 2013, Theorem (4.1), gives it. §§1.26–1.27 are what WeightedBlowUps uses for the weighted blow-ups of Abramovich–Temkin–Włodarczyk and Quek. Based on the README (§1.23 and the Downstream consumers paragraph) and rydh-2013, §4.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder flagged the three files of `TauCetiRoadmap/WeightedBlowUps`, which this pull request adds as its own roadmap folder.

## Source issues

- **Misprint** in stacks-project at Definition 106.12.1 (0DUG), item (4), p. 7236: the source says "we say", then goes straight to "is a uniform categorical moduli space in C", with no name for the morphism; it should be "we say f is"; affects nothing.
- **Misprint** in stacks-project at Lemma 106.13.3 (0DUN), proof, p. 7238: the source says part (1) "follows from immediately from", with "from" doubled; it should be "follows immediately from"; affects nothing.
- **Misprint** in stacks-project at Lemma 106.13.6 (0DUR), proof, first paragraph, p. 7240: the source says "This" before "after replacing X by X′"; it should be "Thus"; affects nothing.

## For the human reviewers

- none
