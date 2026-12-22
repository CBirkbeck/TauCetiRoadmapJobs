# Review of AlgebraicModuliForArithmeticGeometry (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 360 changed lines since `784cd2c`. The change adds §§1.8–1.10 at the end of Layer 1 as supplier additions for RankGapsOnThickCrosses, with two definitions and five theorems in `Suggested.lean`. I recomputed every statement, route step and Check of the three sections, and all of them held; the SchemeAndStackFoundations sections they cite state what is used, and the file elaborates with `sorry` as its only warning. There is no finding. There are three small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — The *Needs:* lines of §§1.8 and 1.10 cite whole layers of SchemeAndStackFoundations where each uses one section

An implementer of §1.8 or §1.10 is scheduled behind all of SchemeAndStackFoundations Layer 0 or Layer 2. The *Needs:* line of §1.8 (lines 991–992) reads "SchemeAndStackFoundations Layer 0 (its section on direct images along finite locally free morphisms)", and that of §1.10 (lines 1102–1103) adds "SchemeAndStackFoundations Layer 2 (its section on divisor sequences)". The routes name the sections themselves: §0.32 at lines 976–977, 1097 and 1099, and §2.28 at line 1089. Write `SchemeAndStackFoundations §0.32` and `SchemeAndStackFoundations §2.28` on those two lines, and follow C02 if an id is renumbered.

## C02 — Two ids this change uses are also added by other open pull requests

- **AlgebraicModuliForArithmeticGeometry §1.10.** #7915 adds a different §1.10 to this README ("Powers and composites of relatively very ample line bundles").
- **SchemeAndStackFoundations §0.32.** #4629, #7690 and #7710 each add a §0.32 to that roadmap; this folder cites it in the routes of §1.8 (lines 976–977) and §1.10 (lines 1097 and 1099).

In each case the second to merge renumbers its addition and its citations.

## C03 — Layer 1's Dependencies, the supplier contracts and the downstream consumers do not record what §§1.8–1.10 add

- **Layer 1's Dependencies** (line 1122) names SchemeAndStackFoundations §§0.3, 2.6, 4.12 and 5.3–5.4, but not §§0.32, 2.20 and 2.28, which §§1.8–1.10 need.
- **The Exact supplier contracts** name neither those sections nor the Tau Ceti declarations only §1.8 uses (for example `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow` and `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`).
- **Downstream consumers** has no sentence for RankGapsOnThickCrosses, which cites §§1.8–1.10.

The rules for additions allow a sentence at the end of each of these lists, which would record them.

## N01 — The five new theorems are titled "Uniform regularity", a phrase the module docstring uses for statements it calls not statable

The module docstring of `Suggested.lean` lists "uniform regularity and boundedness" among the Layer 1 headlines that need carriers beyond the pins, meaning §1.5's statements. The new docstrings (lines 166, 181, 200, 223 and 245) open with "**Uniform regularity: …**". Titling them after §1.8's heading (for example "Regularity for an ample line bundle: generation") would avoid the clash.

## N02 — §1.8's route uses Serre's global generation theorem, which its *Needs:* line does not list

The step "Global generation for very large `t` (Serre)" (line 952) is Tau Ceti's `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`, in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`. It could join the Tau Ceti list on the *Needs:* line.

## N03 — The second paragraph of §1.9 has no verb

"Here Cohen–Macaulay of pure dimension `e` for Serre duality; ample `L`; `i < e` only, the top degree being excluded" (lines 1041–1042) reads as notes. A sentence saying what each hypothesis is used for would read better.

## Previous findings

- The previous report on this folder read this same head and had no finding. Its three small corrections and two format notes are repeated above as C01–C03, N01 and N02; C02 now also names §1.10 of this README, which #7915 adds too.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.8 `IsRegularAt`; Check 1 | `P¹`, `L=O(1)`, `M=O(−1)` | `H¹(O(n−1))=0` iff `n≥0`; `H¹(O(−2))=k`. CM sense: `H¹(O(−1))=0`, so 1-regular, not 0-regular | Holds; none |
| §1.8 `HasBound`; Check 2 | `P¹`, `O(5)` | `O(a)` regular at `b` iff `a+b≥−1`: `−6` for `O(5)`, `4` for dual. `H⁰(O(5+n))=0` iff `n≤−6=−(4+2)`; alone: `−(b+2a+2)=−(a+1)` | Holds; none |
| §1.8(a) | `M=0`; pinned Serre vanishing | Zero module regular everywhere, no least `b`. Pinned theorem: all `q>0` for large `n:ℕ` | Holds; none |
| §1.8(b) | Koszul on `s_0..s_N`; `P¹`, `O(a)` | Surjectivity needs `Hⁱ(M⊗L^{t−id})=0`, `1≤i≤N`: `t≥b+Nd` suffices, `(N+1)d` claimed. `O(a+t)` generated iff `t≥−a=b+1` | Holds; none |
| §1.8(c) | `Pᴺ`, `O(α)⊗O(β)` | Regularities `−α−N`, `−β−N`; product `−α−β−N=a+b+N`, so `C=N` (1 on `P¹`) | Holds; none |
| §1.8(d) | degree-`q` map `P¹→P¹`; route | `O(qa)` regular from `−qa−1`; `q(−a−1+C)≥−qa−1` iff `C≥1−1/q`. Route: `n−qc_j≥q(C−C_j)≥C−C_j` | Holds; none |
| §1.8(e); Check 5 | `z↦z²`; Frobenius, char 2 | `f_*O(2m)=O(m)⊕O(m−1)`: bound `m−1≤d`. `F_*O(1)⊗O(−1)=F_*O(−1)`, no cohomology, so `F_*O(1)=O²`, regular at `−1` | Holds; none |
| §1.8 iterates | induction; `n=0` | IH at `qd`: bound `qd+2c≤q(d+c)` iff `(q−2)c≥0`; one push: `d+2c`. `n=0`: `d≤d+2c` | Holds; none |
| §1.8 resolutions; Checks 3–4 | `P¹`, `d=2`, `M=O`, `C₀=4` | `h⁰(O(4))=5`, `h⁰(O(5))=6`. Degree 6 from `x⁴,y⁴,x⁵,y⁵`: 6 of 7 monomials, `x³y³` missed, `H¹(K(6))=k` | Holds; none |
| §1.8(f) | `Z=X`; filtration | Graded pieces `i_*(i^*M⊗Iʲ/Iʲ⁺¹)`, finitely many; `Z=X` gives `C=0` | Holds; none |
| §1.8(g) | Nitsure, Lemma 2.1(b); `O(−1)` on `P¹` | `m`-regular: `Hⁱ(F(r))=0` for `r≥m−i`, so all `n≥m−1`. Regular at `b`: `b+N−i≥b` for `1≤i≤N` | Holds; none |
| §1.9 and Checks (seeded sample) | `P²`, `M=O`; `P¹`, `O(a)`; `e=0` | Dual regular at `−2`; `H⁰,H¹(O(n))=0` for `n≤−1=2−C` with `C=3`; `H²(O(−3))≠0`. `P¹`: `n≤−a−1=−(b+2)`. `e=0` vacuous | Holds; none |
| §1.10(a), route | `i=0`; `i≥1` | `i=0`: `M→P⊗M` injective on `H⁰`. Else `m₀=b+b_R+C_⊗+C_{1.9}`; only regularity of `M^∨` is used | Holds; none |
| §1.10(b); Check 1 | `P²`, `t=x`, `X₄`, `M=O`, `i=1` | `h¹(O_{X₄})=h²(O(−4))=3`; `h¹(O_{X₄}(1))=h²(O(−3))=1`. Joint map dual to onto `(a,b,c)↦ax+by+cw`; `y` alone: 3→1 | Holds; none |
| §1.10(c); Check 2 | `Y=∅`; `g` surjective | Empty cover kills a 3-dimensional `H¹`; for surjective `g` the fibre ring is nonzero | Holds; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | SchemeAndStackFoundations §2.6 | yes, on main | yes: `H^q(X,F)` finite over the Noetherian base for `X` proper | regular-resolution step |
| §1.8 | SchemeAndStackFoundations Layer 0 (route: §0.32) | yes; §0.32 at this head | yes: affine direct image cohomology, projection formula, *finiteFlatDualizing* with `ω_f` coherent over locally Noetherian `Y` | C01, C02 |
| §1.9 | SchemeAndStackFoundations §2.20 | yes, on main | yes: `cm_serre_duality`, `X` proper over a field, CM of pure dimension `d`, `F` locally free | none |
| §1.10 | SchemeAndStackFoundations Layer 0 (route: §0.32) | yes; §0.32 at this head | yes: *pushforward_fibre*, affine base change, projection formula, `f_*` keeps finite local freeness | C01, C02 |
| §1.10 | SchemeAndStackFoundations Layer 2 (route: §2.28) | yes; §2.28 at this head | yes: *thickDivisor_filtration*, `0→M(−nD)→M→M|_{nD}→0` | C01 |

Downstream use: RankGapsOnThickCrosses §2.6, "a class of bound `b` is ready at every `t ≥ b + C`", 3 clauses: the dual is regular at `b` → second clause of `HasBound` (§1.8); the dual is coherent on a polarised `X` → hypotheses of §1.8(b); the twisted dual is globally generated → `ProjectiveParameterSpaces.exists_generatingSections_of_isRegularAt`.

- **The change.** 236 README lines (§§1.8–1.10 before Layer 1's Examples) and 124 lines of `Suggested.lean`; no line removed, no layer or item removed, retitled or renumbered; no list line added.
- **Sources.** One locator read: Nitsure, Lemma 2.1(b), printed p. 10 (`Nit05` line 406); it states what §1.8(g) cites, and the README already cites Lemma 2.1, pp. 10–11. Of the seeded sample only §1.9 falls in the change. No locator is flagged unverified.
- **Library declarations opened at the pins (9), all as cited:** Serre vanishing (`TauCeti/AlgebraicGeometry/Cohomology/Ample.lean`), affine-cover vanishing (`Cohomology/FiniteCover.lean`), Serre generation (`LineBundle/GlobalGeneration/Ample.lean`), `tensorZPow` (`LineBundle/Power.lean`), `InvertibleSheaf.pullback` (`LineBundle/Pullback.lean`), `LineBundleClass.IsAmple` (`LineBundle/Ample.lean`), `FiniteLocallyFreeSheaf.dual` (`VectorBundle/Dual/Basic.lean`), `isFiniteLocallyFree` (`VectorBundle/FiniteLocallyFree.lean`), Mathlib `SheafOfModules.GeneratingSections`.
- **Duplication.** The pins have Serre vanishing and generation but no regularity threshold, uniform constant, negative vanishing or thickening statement; a search of main and the open heads for these statements found none outside this folder.
- **Elaboration.** `lake env lean` on `Suggested.lean`: ten `sorry` warnings and nothing else. The seven new signatures carry every binder of §1.8 (Noetherian base, properness, ampleness, finite, flat, finite local freeness, `0 < q`, `2 ≤ q`). No theorem is padding (decided by reading: each asks for a uniform constant no pinned declaration gives).
- **Automatic checks.** All passed. `depcheck: 77 roadmaps, 286 edges, 0 problem(s)`. `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of the folder changes.
- **The pull request's text.** "AlgebraicModuliForArithmeticGeometry §§1.8–1.10" and "two definitions, five theorem signatures and five imports for §1.8" match the head; the merge-order block names #7915 and #3027 as also changing this folder.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (this head, §§0.32, 2.6, 2.20, 2.28), FunctorOfPoints, StableReductionPartII and ResolutionOfSingularitiesCharacteristicZero; nothing shared. RankGapsOnThickCrosses cites §§1.8–1.10 and does not restate them.

Source independence: changed passages only; 1 passage compared with 1 source (Nitsure, Lemma 2.1(b), against §1.8(g)), nothing shared beyond the formula; the other new passages cite no source and derive their statements in their routes. Largest share: Nitsure, 1 of 1 new locator. Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.8 extends Layer 1's Castelnuovo–Mumford regularity, which Nitsure (2005, §2) uses to construct Quot schemes, to an ample line bundle on a proper scheme. §§1.8–1.10 are the regularity and vanishing inputs of RankGapsOnThickCrosses toward OpenAI's unrefereed 2026 programme on the Tate conjecture for divisors. This rests on both READMEs and on Nitsure, which I read.

Scope: mainstream mathematics — the change adds no headline: three Layer 1 units of coherent cohomology on proper schemes. §1.8 extends §1.5's Castelnuovo–Mumford regularity (Nitsure, arXiv math/0504590, Lemma 2.1, read; arXiv gives no journal reference); §§1.9–1.10 follow by Serre duality (SchemeAndStackFoundations §2.20). No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Nitsure's published venue: the arXiv record has no journal reference, and I did not open the published volume.
- The formal library that RankGapsOnThickCrosses names as the origin of these notions was not read; §§1.8–1.10 were checked on their own routes.
- The one-tactic probe on the five theorems was decided by reading, not by elaboration.

## Source issues

- none

## For the human reviewers

- none
