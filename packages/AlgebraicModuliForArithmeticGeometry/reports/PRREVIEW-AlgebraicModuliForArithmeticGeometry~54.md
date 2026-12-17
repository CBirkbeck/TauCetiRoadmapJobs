# Review of AlgebraicModuliForArithmeticGeometry (pull request #6706 at 08fe44f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 133 changed lines since `2eed295`. I checked the three new sections (§§7.10.6, 8.4, 9.12), the definition of nefness added to §9.10, the rewritten *Needs:* lines and the new `Suggested.lean` docstring against their sources, the suppliers on main and the pinned libraries, and checked that this head repairs the previous review's two small corrections and its format note. Accepted: no finding, no small correction and no format note. The two findings of the previous review on the proof routes of §§7.10.6 and 8.4 are deferred and stand; nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous review

- R01 — not repaired: deferred (D01)
- R02 — not repaired: deferred (D02)
- C01 — repaired. The description's bullet for this roadmap now ends "It also defines nefness of invertible sheaves and ℚ-divisors in §9.10 … and corrects five existing *Needs:* lines in §§5.1 and 9.10", and its list of repairs names the changes to §§8.4, 9.10 and 9.12.
- C02 — repaired. The *Needs:* line of §9.12 now lists "§1.6 (`bigLineBundle`); SchemeAndStackFoundations §2.18 (the projection formula)", and that of §8.4 lists "SchemeAndStackFoundations §1.14a (Artin's bootstrap and fppf descent of algebraic spaces, for the étale-local reduction on B)"; the Dependencies of Layers 8 and 9 list the same inputs.
- N01 — repaired. §9.10 now reads "Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass.IsNef`" and the Tau Ceti supplier contract names the declaration and its file; no commit hash remains in the README.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.10.6 relative representability | g = id; x : Spec k → P¹ (not surjective); ν : P¹ → nodal, cuspidal cubic | id: fibre product is T; point: fibre over 0 is constant ℤ, not finite type; ν: fibres G_m-, G_a-torsors, affine of finite type | statement and Checks hold (Kleiman Thm 4.18.5, p. 35) | none (route: D01) |
| §7.10.6 field corollary | S = Spec k, T = P′ with universal point | only nonempty open of a point is the point; fibre product is Pic_{X/k}; P′ locally of finite type, so locally Noetherian | holds | none |
| §8.4 algebraicity of Hilb_{X/B} | X = B; Spec k over Spec k[ε] (non-flat f) | Hilb_{B/B}(T) = open-closed subsets of T; second: Spec k[ε] ⊔ Spec k (empty and full subscheme) | holds without flatness (Stacks 0D01) | none (route: D02) |
| §8.4 tangent space Hom(I_C, O_C) | point of P¹; line in P²; integral C, C² < 0 | Hom(O(−1), k(C)) dim 1 = dim P¹; H⁰(O_C(1)) dim 2 = dim of dual plane; H⁰ of negative degree = 0 | Checks hold (0CZV) | none |
| §9.12, k = 1, ℙ¹, J = O, s = x, y, ℓ = 2 | deg A = a ∈ {2, 3, 4} | bound min(m, n+1) = 2; a ≥ 3: H⁰(O(a−3))² → H⁰(O(a−2)) onto; a = 2: source 0, target k; A − 2D trivial, not big | holds; bigness needed | none |
| §9.12 induction k−1 → k | general; ℙ¹, m = 2, k = 2 | ℓ − 1 ≥ min(m+k−2, n+k−1); (A−D) − (ℓ−1)D = A − ℓD; ℓ = 3, a = 4: degree-2 forms = Σ monomials·constants | holds (EL Prop 1.2 (ii)) | none |
| §9.12 Koszul term in degree p | O(−F) = N ⊗ f*L⁻¹ | N^{−p} ⊗ O(K_{Y/X} − ℓF) ⊗ f*(K_X + A) = O(K_Y) ⊗ f*(A − ℓD) ⊗ N^{ℓ−p}; ℓ − p ≥ 0 for p ≤ min(m, n+1) | matches the route | none |
| §9.12 *Needs:* (changed) | inputs the route uses | nef and big ⇒ §1.6 `bigLineBundle` + §9.10 nefness; sections on Y vs X ⇒ projection formula §2.18; both now listed | complete | none |
| §9.12 reduced-point and m = 1 Checks | blow-up of a point in an n-fold; ℙ¹ with J = I_P | K_{Y/X} = (n−1)F, I_ℓ = I_Z^{ℓ+1−n} for ℓ ≥ n, I_{n−1} = O; I_1 = J, I_0 = O, j = 0: 0 = s·0 | hold | none |
| §9.10 nefness definition | O(n) on ℙ¹; A = ½P | χ(O(n)) − χ(O) = (n+1) − 1 = n, nef iff n ≥ 0; 2A = P, O(P) nef | agrees with Tau Ceti `IsNef` | none |
| §8.4 *Needs:* (changed) | étale-local reduction on B | SchemeAndStackFoundations §1.14a `spaceFppfDescent`: a sheaf that is a space fppf-locally on the base is a space; étale covers are fppf | covers the use | none |
| `Suggested.lean` docstring | pins | Mathlib `AlgebraicCycle X R`; Tau Ceti `LineBundleClass.IsNef`, Weil and Cartier divisor files; no big divisor or multiplier ideal of an ideal sheaf at either pin | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 `affineKernelRigidification` | SchemeAndStackFoundations §§1.1, 1.14, 1.15, 1.18, 1.21 | yes (main) | yes | §1.14 is groupoids and stabilizers |
| §8.4 | SchemeAndStackFoundations §0.9 | yes (main) | yes | limits and Noetherian approximation |
| §8.4 | SchemeAndStackFoundations §§1.9–1.11 | yes (main) | yes | separation, small étale site, quasi-coherent modules |
| §8.4 | SchemeAndStackFoundations §1.14a | yes (main) | yes | `artinBootstrap`, `spaceFppfDescent` (Stacks 04S6, 04SK) |
| §8.4 | EnhancedDerivedSheaves §E1.9 *spaceProperSupport_coherent* | yes (main) | yes | Noetherian target; used over Spec K |
| §9.10 log Frobenius splitting | SchemeAndStackFoundations §0.29, §2.18 | yes (main) | yes | §2.18 `projectionFormula` |
| §9.10 `algebraicAdjointVanishing` | SchemeAndStackFoundations §§2.2, 2.6, 2.20, 5.3 | yes (main) | yes | §5.3 degree of c_1 on curves |
| §9.10 `algebraicMultiplierIdeal` | SchemeAndStackFoundations §§2.6, 2.18, 2.20 | yes (main) | yes | |
| §9.10 `uniformAdjointVeryAmpleness` | SchemeAndStackFoundations §§2.6, 5.3, 5.8 | yes (main) | yes | |
| §9.10 nefness paragraph | SchemeAndStackFoundations §5.3 | yes (main) | yes | degree on proper curves as χ(L) − χ(O_C) |
| §9.10 `logDeRhamComplex` and its relative-chart presentation | CrystallineCohomology §CR.5:log-algebra.4 (*Divisorial log structures*), §CR.5.1 (*Logarithmic differentials*, *Log de Rham complexes*) | yes (main) | yes | §CR.5:log-algebra.4: regular Noetherian X, SNC D, chart ℕ^s → O_X; §9.10's regular Noetherian base puts (X, D) in that scope; untouched lines |
| §9.10 log Frobenius splitting | CrystallineCohomology §CR.5.1 (*Logarithmic Cartier isomorphism*) | yes (main) | yes | fine log smooth of Cartier type in characteristic p, all q; untouched line |
| §9.10 `logHodgeDegeneration` | StableReduction Layer 2 | yes (main) | yes | §2.1: coherent higher direct images under proper morphisms and cohomology and base change over locally Noetherian bases; untouched line |
| §9.12 | SchemeAndStackFoundations §2.18 | yes (main) | yes | `projectionFormula` in the derived category of quasi-coherent complexes |
| Downstream consumers | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.5, 4.7 | yes (this head) | yes | they cite §7.10.6 and §8.4 |

- Source locators: the statements of the three new sections are unchanged since the previous round, which read kleiman_picard Theorem 4.18.5 (p. 35), stacks_quot Proposition 99.9.4 and Remark 99.7.10, ein_lazarsfeld_nullstellensatz Propositions 1.1 (ii) and 1.2 (ii), and els_symbolic_powers, proof of Theorem 2.2; this round recomputed the instances above against them.
- Library declarations opened at the pins: Tau Ceti `LineBundleClass.IsNef` (AlgebraicGeometry/IntersectionNumber/Nef/Basic.lean), `TauCeti.koszulComplex` and `TauCeti.koszulComplex.smul_homology_eq_zero` (RingTheory/KoszulComplex/Basic.lean); Mathlib `AlgebraicGeometry.Scheme.IsQuasiAffine` (AlgebraicGeometry/QuasiAffine.lean), `AlgebraicGeometry.AlgebraicCycle` (AlgebraicGeometry/AlgebraicCycle/Basic.lean). A search of both pins for a big-divisor predicate or a multiplier ideal of an ideal sheaf finds none.
- Cross-roadmap citations resolved: 16 SchemeAndStackFoundations sections and EnhancedDerivedSheaves §E1.9 on main; 3 Part II sections at this head; internal §§1.6, 2.1, 7.1, 7.3, 7.6.1, 7.8, 8.1, 9.4, 9.10.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: exit 0, five `sorry` warnings and nothing else; the change touches only the module docstring, so no declaration or binder changed. Padding probe not rerun: no declaration is added or changed.
- Dependency check output: `depcheck: 40 roadmaps, 153 edges, 0 problem(s)`.
- Record: against the merge base no heading, layer or item is removed or retitled; three headings are added (§§7.10.6, 8.4, 9.12). No file outside the pull request's own folders changes.
- Overlap: #3027 adds the same §§8.4 and 9.12 with the same subject (this pull request is a part of it; the description says #3027 drops these files once `main` is merged there, otherwise the second to merge renumbers its addition and its citations). #4856 also changes this README and conflicts textually; the description's shared-folder paragraph states that the second to merge is rebased on the first. #5417 and #6636 merge cleanly.
- Seeded sample: no sampled target lies in changed text. §1.6 is cited by the changed *Needs:* line of §9.12 for `bigLineBundle`; its definition (growth `h⁰(L^m) ≥ c·m^d`, positive degree on a curve) is what the route uses.

Downstream use: §9.12 division theorem, 7 clauses: smooth projective X → standing hypotheses of §9.10; multiplier ideals I_ℓ → §9.10 `algebraicMultiplierIdeal`; principalization → §9.4; nef and big → §9.10 nefness and §1.6 `bigLineBundle`; vanishing → `algebraicAdjointVanishing`; Koszul exactness → Tau Ceti `TauCeti.koszulComplex.smul_homology_eq_zero`; projection formula → SchemeAndStackFoundations §2.18.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero; SchemeAndStackFoundations §4.14 owns projective Hilbert and Quot schemes, this roadmap owns the algebraic-space Hilbert functor (§8.4), relative Picard representability (§7.10.6) and the global division theorem (§9.12); nothing else shared.

Source independence: changed passages only. 10 passages compared with 4 sources (kleiman_picard, stacks_quot, ein_lazarsfeld_nullstellensatz, els_symbolic_powers) and with the pinned Tau Ceti `IsNef` docstring, none shared beyond forced formulas; largest share ein_lazarsfeld_nullstellensatz and stacks_quot, 2 each of the 7 locators in the changed passages; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §9.12 is the global division theorem of Ein–Lazarsfeld (1999), behind their geometric effective Nullstellensatz; §7.10.6 is Grothendieck–Raynaud relative representability, used for existence of Picard schemes (Kleiman 2005, Theorem 4.18.5); §8.4 is the Hilbert space of Stacks, Proposition 99.9.4. Rests on the README's citations and the sources read.

## Not verifiable

- Lazarsfeld 2004, *Positivity in Algebraic Geometry II*, §9.6, cited in §9.12: recorded as uncertified (paywalled); §9.12 was checked against Ein–Lazarsfeld 1999 instead.

## Source issues

- none

## For the human reviewers

- none
