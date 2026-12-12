# Review of SchemeAndStackFoundations (pull request #4787 at fd575f2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 162 changed lines since `d39b787`. The pull request's own change to this folder is line for line the one the previous review read (the 755 lines since `03c711f` are `main` merged in), so §1.26, §1.27, the *In Tau Ceti:* line of §1.18 and the consumers sentence were checked again in full: the Stacks and Rydh locators of §1.26 against the texts, every Mathlib and Tau Ceti name of the two sections at the pins, the four Checks of §1.26 and the two of §1.27 by computation, and the sections of this README and of WeightedBlowUps they cite. Accepted with no finding; one small correction (a sentence of the description about another pull request is out of date) and three format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — The description says QuasicoherentSheavesOnPrestacks "also adds sections numbered 1.26 and 1.27"; at its present head it numbers them 1.28 and 1.29

A reader of the description expects two pull requests to claim the same two section numbers, and that is no longer so. The head of the QuasicoherentSheavesOnPrestacks pull request (#2450, `3c18bfc`) has taken `main` in and carries `### 1.28 Effective descent of schemes with a relatively ample invertible module` and `### 1.29 Twists of quasi-projective schemes by torsors`; it has no §1.26 or §1.27. What remains true is that the two heads conflict in this README (a trial merge of the two heads reports a content conflict there, both inserting after §1.25) and that this pull request merges first. The paragraph would be right as: "The open pull request #2450 (QuasicoherentSheavesOnPrestacks) also adds two sections to Layer 1 of SchemeAndStackFoundations, numbered 1.28 and 1.29 at its head, directly after §1.25, so the two heads conflict in that README. This pull request merges first; that one is then rebased and keeps its numbers."

## N01 — Layer 1's opening paragraph lists what the layer builds and stops at Galois gerbs; one clause each for coarse spaces of finite locally free quotients (§1.26) and graded quasi-coherent algebras on stacks (§1.27) would keep that guide complete.

## N02 — §1.27 carries no locator. The 2-Yoneda lemma that §1.18 cites (Stacks, Categories, Lemma 4.41.2 (004B)) would anchor *ofSchemeEquiv*, and §1.22's citation (Stacks, Definition 96.11.1 (06WG)) the family description.

## N03 — §1.18's statement writes the fibrewise-equivalence predicate in code font as `IsFibrewiseEquiv`, while the *In Tau Ceti:* line added beneath it names `StackInGroupoids.Hom.IsFiberwiseEquiv`; a reader who searches the library for the first spelling finds nothing. Using the library's spelling in the statement would align the two.

## Previous findings

The previous report (of `03c711f`) had no finding and no small correction. Its three format notes are not repaired and stand as N01–N03 above; the pull request's change to this folder is unchanged since that head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.26 *finiteLocallyFreeGroupoid_coarse* | Stacks 106.13.1–106.13.6, 106.12.1–106.12.3; Rydh (4.1) | 13.2: `[U/R]`, `U, R` affine, `s, t` finite locally free ⇔ well-nigh affine; 13.4: `Spec` of invariants, universal homeomorphism; 13.6: uniform categorical; Rydh: integral GC quotient | source supports statement | none |
| §1.26 *finiteLocallyFree_quotient_coarse*, route | `σ(g, x) = (g, g·x)`; equaliser; flat `A′` | `s∘σ(g, x) = g·x = a`; equaliser of `1 ⊗ f`, `a^♯` is `A^G`; `a^♯(bf) = (1 ⊗ b)a^♯(f)`, so `A′ ⊗ −` keeps it (`Module.Flat` in `tensorEqualizerEquiv`) | route closes | none |
| §1.26 Check, trivial and constant group | `G = 1`; `Γ` finite | `A^G = A`; `H ⊗ A = ∏_γ A`, `γ`-component `f(γ·x)`, invariants `A^Γ` | agrees with §1.23 `finite_quotient_coarse` | none |
| §1.26 Check, `μ_p` on `𝔸¹` over `𝔽_p` | `a^♯(xⁿ) = ζⁿ ⊗ xⁿ` | `ζⁿ = 1` in `𝔽_p[ζ]/(ζ^p − 1)` iff `p ∣ n`: `A^G = 𝔽_p[x^p]`; `k`-points `k`, `π(x) = x^p` bijective; `μ_p(k) = 1` | true; not covered by the finite-group case | none |
| §1.26 Check, `𝔾_m` on `𝔸¹` | `a^♯(xⁿ) = uⁿ ⊗ xⁿ` | invariants `k`; two geometric orbits, one point | categorical, not coarse; matches §1.23 Check | none |
| §1.26 Check, `ℤ/2` on `ℤ[i]` | base change `ℤ → 𝔽₂` | `ℤ[i]^{ℤ/2} = ℤ`; `𝔽₂[i] = 𝔽₂[ε]/(ε²)`, `ε = i + 1`, `−i = i`: invariants of dimension 2, not 1 | uniformity is flat-only | none |
| §1.26 Tau Ceti paragraph | `coinvariants`, `AffineQuotient.projection`, `existsUnique_desc`, `isIntegralHom_projection`, `surjective_projection` | `coact a = a ⊗ 1` (right coaction); `existsUnique_desc` needs `[IsAffine Y]`; last two need `Module.Finite`, `Module.Projective` | as stated | none |
| §1.27 *GradedQCohAlg.pseudofunctor* | Tau Ceti `GradedQuasicoherentAlgebra.pullback`, `pullbackId`, `pullbackComp`; Mathlib `Scheme.Modules.pseudofunctor` | `pullbackId : pullback (𝟙 X) ≅ 𝟭`; `pullbackComp g : pullback g ⋙ pullback f ≅ pullback (f ≫ g)`; three coherence lemmas present | data exists at the pin | none |
| §1.27 *ofSchemeEquiv*, `O_X[t]` | `Pseudofunctor.yonedaEquiv`; `specULiftZIsTerminal`; `gradedSymmetricAlgebra`; `pullbackGradedSymmetricAlgebraIso` | `(ofPresheaf (yoneda.obj X) ⟶ F) ≌ F(X)`, tagged 004B; `Spec (ULift ℤ)` terminal; `Sym : QuasicoherentSheaf X ⥤ GradedQuasicoherentAlgebra X` | consistent | N02 |
| §1.27 Check, `Sym ℒ` against `O_X[t]` | `T = Spec ℤ[λ, λ⁻¹]`, `L = O_T`, automorphism `λ` | degree one: `λ` on `Sym ℒ`, `1` on `O_X[t]`; `cλ = c` in a domain gives `c = 0`, not a unit | not isomorphic; true | none |
| §1.18 *In Tau Ceti:* line | eight names at the pin | all present under `TauCeti.AlgebraicGeometry.StackInGroupoids` (files `Stack/StackInGroupoids.lean`, `OfSheaf.lean`, `Yoneda.lean`, `Limit.lean`) | match | N03 |
| Downstream consumers sentence | WeightedBlowUps 0.3, 1.3, 1.5, 2.2, 2.3, 3.5, 4.5 at this head | 0.3, 1.3, 2.2, 2.3, 4.5 name §1.26; 1.5, 3.5 name §1.27 | sentence complete | none |

- Source locators checked against the text: 7 (Stacks 106.12.1, 106.12.2 (0DUH), 106.12.3 (0DUI), 106.13.2 (0DUM), 106.13.4 (0DUP), 106.13.6 (0DUR), in the chapter text of More on Morphisms of Stacks, lines 1587–1812; rydh-2013 Theorem (4.1), printed pp. 19–20, lines 995–1008).
- The seeded sample: its fifteen targets lie in text the change neither alters nor affects; of them §1.21 is cited by §1.26, and the names §1.26 takes from it (`quotientStack`, `.desc`, `quotientStack_algebraic`, `actionQuotient`, `Stack.quotient`, `R ≃ X ×_{[X/R]} X`, the trivial-group Check) are all there, as are §1.23's `IsCoarseModuliSpace`, `IsUniform`, `finite_quotient_coarse` and its two Checks.
- Library declarations opened at the pin: 31 (Mathlib `AlgHom.tensorEqualizerEquiv` in `RingTheory/Flat/Equalizer.lean`, `specULiftZIsTerminal` in `AlgebraicGeometry/Limits.lean`, `Scheme.Modules.pullbackId`, `pullbackComp`, `pseudofunctor` and three coherence lemmas in `AlgebraicGeometry/Modules/Sheaf.lean`, `Pseudofunctor.StrongTrans`, `StrongTrans.Modification`; Tau Ceti `ComoduleAlgebra.coinvariants`, five `AffineQuotient` names, `ConstantGroup.groupScheme`, `SchPseudofunctor`, `Pseudofunctor.yonedaEquiv`, eight graded-algebra names, eight `StackInGroupoids` names).
- The record: against the merge base the folder has 162 insertions and no deletion; no layer or item removed or retitled; `Suggested.lean` unchanged by the pull request.
- The pull request's text: states the revision, §§1.26–1.27, the §1.18 line and the consumers sentence correctly; one sentence about the other open revision is out of date (C01).
- Automatic checks: all pass on this head except the one on changes outside the folder (set aside below). Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 66 `sorry` warnings, no other diagnostic. The pull request adds or changes no declaration, so the binder comparison and the one-tactic probe had nothing new to test.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, StackPointsAndResidualGerbes, EtaleCohomologyFoundations and QuasicoherentSheavesOnPrestacks; nothing shared with the changed passages. A search of the roadmaps on main and at the open heads for the finite locally free coarse-space statement and for graded quasi-coherent algebras on stacks finds this README and its consumer WeightedBlowUps only (ModularCurves cites Rydh's groupoid quotient for schemes, not the stack statement). The QuasicoherentSheavesOnPrestacks revision of this README now uses §§1.28–1.29; the heads conflict textually and the description states the order.

Source independence: changed passages only; 6 passages compared with 2 sources (stacks-project 106.12–106.13, rydh-2013 §4) and 4 Tau Ceti docstrings, none shared beyond the forced list of hypotheses "surjective, flat, finite, finitely presented"; largest share stacks-project, 906 tagged locators of roughly 2,000; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is the finite locally free case (Grothendieck–Gabriel, as Rydh 2013, Theorem (4.1)) beneath Layer 1's Keel–Mori theorem and the tame stacks of Abramovich–Olsson–Vistoli 2008; §§1.26–1.27 serve the weighted blow-ups of Abramovich–Temkin–Włodarczyk and Quek through WeightedBlowUps. Rests on the README (§1.23, Downstream consumers) and rydh-2013 §4.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder names the three files of `TauCetiRoadmap/WeightedBlowUps`, the new roadmap folder this pull request itself adds.

## Source issues

- none

## For the human reviewers

- none
