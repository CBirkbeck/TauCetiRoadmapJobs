# Review of AlgebraicModuliForArithmeticGeometry (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 360 changed lines since `784cd2c`. The change adds §§1.8–1.10 at the end of Layer 1 as supplier additions for RankGapsOnThickCrosses, with two definitions and five theorems in `Suggested.lean`. I recomputed every statement, route step and Check of the three sections on projective spaces, and all of them held. The SchemeAndStackFoundations sections they cite state what is used, and the file elaborates with `sorry` as its only warning. There is no finding. There are three small corrections, none blocking: *Needs:* lines that cite whole supplier layers, the id SchemeAndStackFoundations §0.32 that two other pull requests also add, and Layer 1's lists not recording the new inputs and consumer. There are also two format notes. Nothing is left for a human to decide.

## C01 — The *Needs:* lines of §§1.8 and 1.10 cite whole layers of SchemeAndStackFoundations where each uses one section

As written, an implementer of §1.8 or §1.10 is scheduled behind all of SchemeAndStackFoundations Layer 0 or Layer 2. The *Needs:* line of §1.8 (lines 991–992) and that of §1.10 (lines 1102–1103) read "SchemeAndStackFoundations Layer 0 (its section on direct images along finite locally free morphisms)" and "SchemeAndStackFoundations Layer 2 (its section on divisor sequences)". The routes name the sections themselves: §0.32 at lines 976–977, 1097 and 1099, and §2.28 at line 1089. Write `SchemeAndStackFoundations §0.32` and `SchemeAndStackFoundations §2.28` on those two lines, and follow C02 if §0.32 is renumbered.

## C02 — SchemeAndStackFoundations §0.32 is also added by #4629 and #7690

Each of those pull requests adds a different §0.32 to SchemeAndStackFoundations; #4629 also adds §§0.33–0.34. Whichever of them merges second renumbers its addition and its citations. In this folder those citations are in §1.8's route (lines 976–977) and §1.10's route (lines 1097 and 1099), and also on the *Needs:* lines once C01 is applied.

## C03 — Layer 1's Dependencies, the supplier contracts and the downstream consumers do not record what §§1.8–1.10 add

- **Layer 1's Dependencies** (line 1122) names SchemeAndStackFoundations §§0.3, 2.6, 4.12 and 5.3–5.4. It does not name §§0.32, 2.20 and 2.28, which §§1.8–1.10 need.
- **The Exact supplier contracts** (from line 10725) name neither those sections nor the Tau Ceti declarations that only §1.8 uses: `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`, and the Serre-vanishing and affine-cover vanishing theorems.
- **Downstream consumers** (line 10605) has no sentence for RankGapsOnThickCrosses, which uses §§1.5, 1.8–1.10, 4.1–4.3 and 4.20.

The rules for additions allow a sentence at the end of each of these lists, which would record them.

## N01 — The five new theorems are titled "Uniform regularity", a phrase the module docstring uses for statements it calls not statable

The module docstring of `Suggested.lean` (line 24) lists "uniform regularity and boundedness" among the Layer 1 headlines that need carriers beyond the pins; there it means §1.5's `uniformQuotientRegularity` and `familyRegularity`. The new docstrings (lines 166, 181, 200, 223 and 245) open with "**Uniform regularity: …**". An addition leaves the module docstring as it is, so retitling the new docstrings after §1.8's heading (for example "Regularity for an ample line bundle: generation") would avoid the clash.

## N02 — §1.8's route uses Serre's global generation theorem, which its *Needs:* line does not list

The step "Global generation for very large `t` (Serre)" at line 952 is Tau Ceti's `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`, in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`. It could be added to the Tau Ceti list on the *Needs:* line at line 991.

## Previous findings

- The previous report on this folder had no finding; it reviewed another pull request. Its two format notes are about the range "§§1.17–1.23" on §7.10.5's *Needs:* line and about two labels for ModularCurves and GroebnerGeometry sections. Both concern text this change does not touch, and that text is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.8 `IsRegularAt`; Check 1 | `P¹`, `L=O(1)`, `M=O(−1)` | `H¹(O(n−1))=0` iff `n≥0`; `H¹(O(−2))=k`. In the `cmRegularity` sense, `H¹(O(m−2))=0` iff `m≥1`: 1-regular, and `m−1=0` | Holds; none |
| §1.8 `HasBound`; Check 2 | `P¹`, `M=O(5)`; §1.9 with `e=1`, `i=0` | Regularity of `O(5)` is `−6`, of its dual `4`, so the bound is 4. `H⁰(O(5+n))=0` iff `n≤−6=−(4+2)`. Measured by `O(5)` alone: `−(b+2a+2)` | Holds; none |
| §1.8(a) | `M=0`; the pinned Serre vanishing | `M=0` is regular at every `b`. The pinned theorem covers all `q>0` at once for large `n:ℕ`; `tensorPow ≅ tensorZPow` for `n≥0` | Holds; none |
| §1.8(b) | `P¹`, `O(a)` at `b=−a−1`; `M=0` | `O(a+t)` is generated iff `t≥−a`, so `C≥1` is needed. Route: `C=(N+1)d=4` with `x²,y²`. `M=0`: empty family | Holds; none |
| §1.8(c) | `P¹`, `O(a)⊗O(c)` | Regularities `−a−1` and `−c−1`; the product `O(a+c)` has `−a−c−1`, the sum plus 1, so `C=1` | Holds; none |
| §1.8(d) | `g:P¹→P¹` with `g*O(1)=O(q)`, every `q≥1` | `O(qa)` needs regularity at `≥−qa−1`. `q(−a−1+C)≥−qa−1` iff `C≥1−1/q`, so `C=1` works for every `q` | Holds; none |
| §1.8(e); Check 5 | `z↦z²` on `P¹`, char ≠ 2, `r=2`; Frobenius in char 2 | `f_*O(2m)=O(m)⊕O(m−1)`, bound `m−1≤d=m`; `f_*O(−2m)`: bound `m`. `F_*O(1)=O⊕O` (`χ=2`, `h¹(F_*O(−1))=0`), regular at `−1` | Holds; none |
| §1.8, the iterate route | Induction step; base case `n=0` | The induction hypothesis at `qd` gives `qd+2c`, and `qd+2c≤q(d+c)` iff `(q−2)c≥0`; one more push gives `d+2c`. `n=0` follows by monotonicity | Holds; none |
| §1.8 resolutions; Checks 3–4 | `P¹`, `d=2`, `M=O`, `a=0`, `C₀=4` | `h⁰(O(4))=5`, `h⁰(O(5))=6`. In degree 6, sheaf generators span 6 of 7 monomials (`x³y³` is missed), so `H¹(K(6))=k`; module generators span every degree | Holds; none |
| §1.8(f) | `P¹` over `k[ε]` with `Z=P¹_k`; `Z=X` | `Hⁱ(O(a+n))=Hⁱ(P¹_k,O(a+n))⊗k[ε]`: same thresholds on both. Identity immersion: `C=0` | Holds; none |
| §1.8(g) | Nitsure, Lemma 2.1(b); `O(−1)` on `P¹` | `m`-regular gives `Hⁱ(F(r))=0` for `r≥m−i`, hence for all `r≥m−1`. Regular at `b` gives `Hⁱ(F(b+N−i))=0` for `1≤i≤N` | Holds; none |
| §1.9 and its Checks | `P²`, `M=O`; `e=0`; `P¹`, `O(a)` | The dual is regular at `−2`. `H⁰` and `H¹` of `O(n)` vanish for `n≤−1` (`C≥3`); `H²(O(n))≠0` for `n≤−3`. `e=0` is vacuous. `P¹`: constant 2 | Holds; none |
| §1.10(a), route | `i=0`; general `i<e` | At `i=0`, `M→P⊗M` is split, hence injective. In general `m₀=b+b_R+C_⊗+C_{1.9}`, which does not depend on `M` | Holds; none |
| §1.10(b); Check 1 | `P²`, `t=x`, `X₄`, `M=O`, `i=1`, `σ=(x,y,w)` | `h¹(O_{X₄})=h⁰(O(1))=3`; `h¹(O_{X₄}(1))=1`. The joint map is dual to the onto map `(a,b,c)↦ax+by+cw`. `y` alone maps dimension 3 to 1 | Holds; none |
| §1.10(c); Check 2 | `Y=∅`; `g` surjective | The empty cover kills the 3-dimensional `H¹`. For surjective `g`, `(g_*O_Y)(x)=O(Y_x)≠0`, so `1` vanishes nowhere | Holds; none |
| The consumer's use of §1.10 | RankGapsOnThickCrosses: `e=2`, `i=1`, `t=x` | Smooth surface (CM of pure dimension 2), `x` a nonzerodivisor; `x^{3T}, y^{3T}, z^{3T}` have no common zero; `Q` finite, flat and surjective | Within the hypotheses; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | SchemeAndStackFoundations §2.6 | yes, on main | yes: `H^q(X,F)` is finite over the Noetherian base for `X` proper | used in the regular-resolution step |
| §1.8 | SchemeAndStackFoundations Layer 0 (the route names §0.32) | yes; §0.32 at this head | yes: cohomology under affine direct image, the projection formula, *finiteFlatDualizing* `(f_*M)^∨≅f_*(M^∨⊗ω_f)`, and `ω_f` coherent over a locally Noetherian `Y` | C01, C02 |
| §1.9 | SchemeAndStackFoundations §2.20 | yes, on main | yes: `cm_serre_duality` for `X` proper over a field, CM of pure dimension `d`, and `F` locally free | none |
| §1.10 | SchemeAndStackFoundations Layer 0 (the route names §0.32) | yes; §0.32 at this head | yes: *pushforward_fibre*, base change for affine `f`, the projection formula, and `f_*` preserving finite local freeness | C01, C02 |
| §1.10 | SchemeAndStackFoundations Layer 2 (the route names §2.28) | yes; §2.28 at this head | yes: *thickDivisor_filtration*, `0→M(−nD)→M→M|_{nD}→0` for an effective Cartier divisor `D` | C01 |

Downstream use: RankGapsOnThickCrosses §2.6, "a class of bound `b` is ready at every `t ≥ b + C`", 3 clauses: the dual of the bundle is regular at `b` → the second clause of `HasBound` (§1.8); the dual is coherent on a polarised `X` → the hypotheses of §1.8(b); the twisted dual is globally generated → `ProjectiveParameterSpaces.exists_generatingSections_of_isRegularAt` applied to `M^∨`.

- **The changed passages.** The folder's diff from `784cd2c` to `2ce376f` is 236 README lines (§§1.8–1.10, inserted before Layer 1's Examples) and 124 lines of `Suggested.lean`; it removes no line. No layer or item is removed, retitled or renumbered. §1.8 is the next free id after §1.7a. Where the base README mentions §§1.8–1.10, it does so only after another roadmap's name (SchemeAndStackFoundations, DeformationAndDerivedPatchingAlgebra, ResolutionOfSingularitiesCharacteristicZero). The other open pull request that changes this README, #3027, adds no section to Layer 1.
- **Sources and the seeded sample.** One source locator read: Nitsure, *Construction of Hilbert and Quot schemes*, Lemma 2.1(b), printed p. 10 (`nitsure_hilbert_quot` line 406); it states what §1.8(g) cites. Of the seeded sample only §1.9 falls in the change, and it is checked in the table. The README flags no locator as unverified.
- **Library declarations opened at the pins (9), all as cited.**
  - In `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean`: `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`.
  - In `TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean`: `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le`, which gives vanishing in degrees at least the number of affine opens.
  - In `TauCeti/AlgebraicGeometry/VectorBundle/Dual/Basic.lean`: `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`, the same internal Hom into the unit that `HasBound` uses.
  - In `TauCeti/AlgebraicGeometry/VectorBundle/FiniteLocallyFree.lean`: `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree`.
  - In `TauCeti/AlgebraicGeometry/LineBundle/Power.lean`: `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow`.
  - In `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`: the Serre generation theorem of N02.
  - In Mathlib: `SheafOfModules.GeneratingSections` (`Mathlib/Algebra/Category/ModuleCat/Sheaf/Generators.lean`), and `AlgebraicGeometry.Scheme.Modules.pullback` and `.pushforward` (`Mathlib/AlgebraicGeometry/Modules/Sheaf.lean`).
- **Duplication.** At the pins, Tau Ceti and Mathlib have Serre vanishing, Serre global generation and duals. They have no regularity threshold for an ample line bundle, no uniform constant, no negative vanishing and no thickening statement. No roadmap on main or in an open pull request states them.
- **Elaboration.** `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else. I compared the elaborated types of the seven new declarations with §1.8. Every binder is present: the Noetherian base, properness, ampleness, finiteness and flatness, finite local freeness, `0 < q` and `2 ≤ q`. The coherent-flat variant of the pull-back rule, (f) and (g) are README targets only. No theorem is padding: each asks for a uniform constant that no pinned declaration gives (decided by reading).
- **Automatic checks.** Every check of the worker passed. Dependency check: `depcheck: 70 roadmaps, 257 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`.
- **The pull request's text.** "AlgebraicModuliForArithmeticGeometry §§1.8–1.10" and "two definitions, five theorem signatures and five imports for §1.8" match the head: seven declarations and five new import lines. The merge-order block names #3027 as also changing this folder, as the overlaps show.
- **Filed text:** none found.

Overlap check: read SchemeAndStackFoundations (this head, §§0.32, 2.6, 2.20 and 2.28), FunctorOfPoints, StableReductionPartII and ResolutionOfSingularitiesCharacteristicZero; nothing shared. RankGapsOnThickCrosses cites §§1.8–1.10 and does not restate them.

Source independence: changed passages only. I compared 1 passage with 1 source (Nitsure, Lemma 2.1(b), against §1.8(g)), and they share nothing beyond the formula. The other new passages cite no source and derive their statements in their routes. Largest share: `nitsure_hilbert_quot`, 1 of 1 new locator. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §1.8 extends Layer 1's Castelnuovo–Mumford regularity, which Nitsure (2005, §2) uses to construct Quot schemes, to an ample line bundle on a proper scheme. §§1.8–1.10 are the regularity and vanishing inputs of RankGapsOnThickCrosses toward OpenAI's unrefereed 2026 programme on the Tate conjecture for divisors. This rests on both READMEs and on Nitsure, which I read.

Scope: mainstream mathematics — the change adds no headline: three Layer 1 units of coherent cohomology on proper schemes. §1.8 extends §1.5's Castelnuovo–Mumford regularity (Nitsure, arXiv math/0504590, Lemma 2.1, read; arXiv gives no journal reference); §§1.9–1.10 follow by Serre duality (SchemeAndStackFoundations §2.20). No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Nitsure's published venue: the arXiv record has no journal reference, and I did not open the published volume.
- The OpenAI library declarations that RankGapsOnThickCrosses names for these notions (`ModSh.Regular`, `ModSh.HasBound`) were not read. §§1.8–1.10 were checked on their own routes.
- The one-tactic probe on the five theorems was decided by reading, not by elaboration.

## Source issues

- none

## For the human reviewers

- none
