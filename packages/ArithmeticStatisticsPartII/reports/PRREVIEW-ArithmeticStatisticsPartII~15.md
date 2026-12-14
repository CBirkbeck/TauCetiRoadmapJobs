# Review of ArithmeticStatisticsPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 77 lines changed since `87bbd45`. The one mathematical change, a new unit at the end of §1.6 stating that the explicit two-descent is natural under a change of variables with `s = t = 0`, is correct as stated (the cubic identity, the transport of `μ` on and off the two-torsion, both Checks and the use in §1.7 were recomputed against Tau Ceti's conventions at the pin), and it repairs the previous review's small correction. No finding; one small correction on the wording of the second Check, not blocking, and nothing is left for a human to decide.

## C01 — The second Check of the new §1.6 unit says the curve `y² = x³ − 4x` arises from `y² = x³ − x` "only with `u^2 = 1/2`", which holds over `ℚ(√2)` but not over an algebraic closure

In the second Check of "Variable-change naturality of the explicit two-descent" (README line 1011) the sentence does not say over which field the change of variables is taken. With `a_2 = 0` on both sides the coefficient `a_2' = 3r/u²` forces `r = 0`, and then `f_C(X) = X³ − u⁻⁴X`, so the condition is `u⁴ = 1/4`, that is `u² = ±1/2`. Over `ℚ(√2)`, the field the Check's last clause names, only `u² = 1/2` occurs (the field is real); over `ℚ̄` the value `u² = −1/2` occurs as well, with `T' ↦ −2T` and `(2, 0) ↦ (−1, 0)`. The Check's conclusion (no rational `u`; the classes `(2, 2, 1)` against `(2, 1, 2)`) is unaffected.

Writing "only with `u^4 = 1/4`, so u is not rational; take `u^2 = 1/2`, over `ℚ(√2)`" would make the sentence true as it stands.

## Previous findings

- The review of `87bbd45` had no finding (R-numbered). Its small correction C01 — repaired: §1.6 now states the naturality as a unit of its own; line 1185 reads "(variable-change naturality of the explicit two-descent, §1.6)", and the EllipticCurves contract no longer lists it.

## Verified sound

**Adversarial table.** Rows for the statement the change adds and for the passages that cite it.

| Statement | Instances and computed values | Result |
|---|---|---|
| §1.6, `f_C(X) = u^-6 f(u^2 X + r)` | Mathlib coefficients with `a₁=a₃=s=t=0`: `a₂' = u⁻²(a₂+3r)`, `a₄' = u⁻⁴(a₄+2ra₂+3r²)`, `a₆' = u⁻⁶f(r)`; expanding `u⁻⁶f(u²X+r)` gives the same three. | Holds |
| §1.6, "they force char K ≠ 2"; "`a_1 = a_3 = 0` exactly when `s = t = 0`" | Char 2, `a₁=a₃=0`: `b₂=b₄=b₆=0`, so `Δ=0`, not elliptic. `a₁' = 2s/u`, `a₃' = 2t/u³`: zero iff `s=t=0` when `2≠0`. | Holds |
| §1.6, `T' ↦ (T − r)/u^2` carries `μ(P')` to `μ(P)` off the two-torsion | `f_C((T−r)/u²) = u⁻⁶f(T) = 0`; `x' − (T−r)/u² = u⁻²(x − T)`; `u⁻² = (u⁻¹)²` with `u ∈ K`. Tau Ceti's representative is `x − T` (`μX_of_eval_f_ne_zero`), point map `(x',y') ↦ (u²x'+r, u³y')`. | Holds |
| §1.6, at a two-torsion point | Polynomial identity `cof'((T−r)/u²) = u⁻⁴cof(T)`; image `u⁻²(x−T) + u⁻⁴cof`; components `(u⁻⁴f'(x), u⁻²(x−T))` = W's `(f'(x), x−T)` times `(u⁻², u⁻¹)²`. | Holds |
| §1.6, norm, `localRes`, local conditions, `selmerGroup₂` | `selmerGroup₂ = ker normM ⊓ ⨅ᵥ localCondition(K_v) ⊓ ⨅ᵢ localCondition(Loc i)`, `localCondition = comap localRes (range μ_L)`; point isomorphism is bijective, so ranges correspond. | Holds |
| §1.6, first Check | `u=1/6`, `r=0`: `6⁶((X/36)³ − X/36) = X³ − 1296X`. At `(36,0)`: `0+36·72=2592`, `36+0=36`, `72+0=72`; classes `(2,1,2)` since `2592=2·36²`, `72=2·6²`. At `(1,0)`: `(2,1,2)`. | Holds |
| §1.6, second Check | `r=0`, `u⁻⁴=4`. `(2T)³−4(2T)=8(T³−T)`. At `(2,0)`: `0+2·4=8`, `2+0=2`, `4+0=4`; classes `(2,2,1) ≠ (2,1,2)`. `u² = −1/2` also solves `u⁻⁴=4`. | Holds, wording C01 |
| §1.7, transport along `u = 1/6` (line 1185) | `W = E_{A,B}`, `r=0`: `f_C = X³ + 6⁴A X + 6⁶B = X³ + 1296A X + 46656B`, the curve `curveIJ (2⁴I) (2⁶J)` with `I' = −48A`, `J' = −1728B`; both have `a₁=a₃=0`; `u ∈ ℚ`. | Holds; hypotheses of the §1.6 unit met |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `87bbd45`.

The changed sections cite no other roadmap anew; the table of supplier citations of the changed §1.7 unit:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (*Needs:*) | ArithmeticStatisticsPartI §0.4, invariants height and eligible pairs | yes | yes | unchanged item, as in the previous review |
| §1.7, same unit (proof route) | EllipticCurves §8.1 | yes (`#### 8.1`) | yes: the minimal-pair condition | unchanged item |
| §1.7, same unit (proof route and *Needs:*) | this README, §1.6, variable-change naturality of the explicit two-descent | yes (line 999) | yes: `μ`, local conditions and `selmerGroup₂` carried for `s=t=0`, `u ∈ K` | replaces the citation of EllipticCurves Layers 6–7 |

- Folder against `87bbd45`: README +20/−6 (the new unit, the §1.7 route and *Needs:*, one scope bullet, three contract sentences); `PROGRESS.md` and `STATUS.md` are the generated files as on `main`. Against `main` only README.md differs (21 insertions, 7 deletions); no heading, layer or Lean declaration removed, renumbered or retitled.
- Library declarations opened at the pin (TauCeti `AlgebraicGeometry/EllipticCurve`): `MordellWeil/XSubT.lean` (`f`, `fCofactor`, `A'`, `equivProdA'`, `μX_of_eval_f_eq_zero`, `μ₀`, `μ`, `normM`), `MordellWeil/LocalCondition.lean` (`localRes`, `localCondition`), `MordellWeil/SelmerGroup.lean` (`selmerGroup₂`, `mem_selmerGroup₂_iff`), `Affine/Point/VariableChange.lean` (`equivVariableChange_some`, `addEquivVariableChange`); Mathlib `AlgebraicGeometry/EllipticCurve/NormalForms.lean` (`IsCharNeTwoNF`). All ten names of the new *Needs:* line exist with the hypotheses the unit states.
- Duplication: no variable-change lemma for `μ`, `M` or `selmerGroup₂` in the pinned Tau Ceti (`MordellWeil/`, `GaloisCohomology/` searched; the only use of `addEquivVariableChange` there is finite generation), none in EllipticCurves at this head, none in another roadmap on main or open. The unit is special to the explicit `x − T` interface this part compares with, and Scope and ownership now says so.
- Pull-request text against this head: the paragraph "In ArithmeticStatisticsPartII no layer is divided, and a statement is added …" matches the change sentence by sentence (the unit's hypotheses, the §1.7 citation, the scope bullet, the three contract changes). The title describes the pull request as a whole. The quoted description is cut after this paragraph's successors; the rest was not read.
- Source locators: the new unit cites no source (it is derived from the pinned declarations in its *Needs:* line, and the derivation is in its route); the changed §1.7 route keeps [1] Theorem 3.5, found at ref-1 line 1276.
- Automatic checks: all passed on this head; the one note is the bare `import Mathlib`, form only. Dependency check: `depcheck: 24 roadmaps, 109 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean` (unchanged): nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243), nothing else.
- Overlaps: #5417 also changes this folder and merges cleanly with this pull request; no cited id dropped or defined only by an open revision.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. EllipticCurves keeps the Selmer groups and the explicit/cohomological comparison; this part owns the naturality of the explicit interface under a change of variables (§1.6).

Source independence: changed passages only; 1 passage (the new §1.6 unit) compared with 1 source (ref-1, which has no such statement: its only "change of variables" passages are Jacobian ones), none shared; largest share of locators [6] (Bhargava, Higher composition laws III), about 19 of 136; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given; the overlap report says it and this pull request merge cleanly.
- The part of the description after the cut of the quoted text: not read.

## Source issues

- none

## For the human reviewers

- none
