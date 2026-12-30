# Review of FormalConnectionsOpers (pull request #10451 at 4bd0b93)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 71 changed lines since `2761b16`. The pinned cyclic-vector theorem supplies exactly the removed finite-dimensional target; the retained statement, source, supplier citation, fingerprints, dependency checks and Lean signatures were checked. Accepted with no findings, one small correction to inherited text for a separate pull request, and no format notes. Katz's unchanged explicit-candidate locator could not be certified; no additional human decision is requested.

## C01 — Untouched text: README §6.2, line 1762, interchanges Deligne's exponent and scalar parameters

The retained proof sketch in `TauCetiRoadmap/FormalConnectionsOpers/README.md` says “for rational `k` and scalars `λ`”, although a general differential field has no rational powers of its elements. For example, `t^(1/2)` does not belong to `ℚ(t)`: its order at zero would have to satisfy `2 ord(x) = 1`. Deligne, Ch. II, Lemme 1.3, pp. 42–43, uses integer `k` and rational `λ`. In a separate correction, write “for integer `k` and rational `λ`”. This wording already occurs at the merge base and is merely reflowed here; replacing the theorem's implementation does not affect it.

## Verified sound

The computations below test the changed cyclic-vector interface and its retained consequences. The other headline rows are consistency checks, not a renewed review of their untouched proof plans. Write `D` for the connection and `∂` for the field derivation.

| Statement | Instances tried | Values on one side | Values on the other | Result / change |
| --- | --- | --- | --- | --- |
| §6.2 differential-module predicate; new supplier entry and Lean docstring | `F=ℚ(t)`, coordinatewise `D=∂`, `f=t`, `v=(1,t)` | `D(fv)=D(t,t²)=(1,2t)` | `∂f·v+f·Dv=(1,t)+(0,t)=(1,2t)` | Library's single Leibniz field is the removed predicate |
| §6.2 cyclic-vector theorem, also the changed overview and Lean deletion | Ranks zero, one and two over `ℚ(t)` | Empty family; `v=1`; columns `(1,t),(0,1)` | Empty basis; determinant `1`; determinant `1` | Same finite-dimensional conclusion, including rank zero |
| §6.2 independence implies a basis | Rank three, `v=(1,t,t²/2)`, coordinatewise derivative | Iterates form the lower triangular matrix with rows `(1,0,0)`, `(t,1,0)`, `(t²/2,t,1)` | Determinant `1`; span dimension `3=dim V` | Native finite-dimensional basis construction applies |
| §6.2 companion presentation | Rank two, `v=(1,t)` | `Dv=(0,1)`, `D²v=0` | Connection matrix `[[0,0],[1,0]]`; cyclic relation `D²v=0` | Retained companion-form consequence agrees |
| §6.2 nonzero-derivation hypothesis | `∂=0`, `D=0` on `F²` | Every pair `(v,Dv)` has determinant `0` | A basis would have nonzero determinant | Excluded by the library's explicit `hd` |
| §6.2 characteristic-zero hypothesis | `F=𝔽_p(t)`, coordinatewise derivative, rank `p+1`, `p=2,3` | `D²=0` for `p=2`; `D³=0` for `p=3` | At most `2<3`, respectively `3<4`, independent iterates | Both counterexamples excluded by `CharZero` |
| §6.2 finite-dimensional scope | Infinite-dimensional `V` | Lean `finrank F V=0`; conclusion tests the empty family | README requires finite dimension and hence a spanning family | Library is weaker outside the intended domain; no overclaim in its use |
| §6.2 retained Katz Check | The displayed rank-two basis, translates `a=0,1` | `c(e,t)=0`; `c(e,t−1)=(t⁻¹,1)` | First determinant `0`; second determinant `t⁻²≠0` | Check computes correctly; source theorem not certified here |
| §6.1 general oper reduction, its unchanged `GL₂` specialization | `D=∂+[[0,0],[1,0]]` | `De₁=e₂`; determinant of `(e₁,De₁)` is `1` | Flag `Fe₁⊂F²` has nonzero successive connection map | Replacement preserves the cyclic-vector input |
| §2.4 regular-gauge headline | Rank one over `ℚ[ε]/ε²`, `A=ε`, `B=0`, `g=c(1+εt)`, `c` a unit | `g′g⁻¹=ε`; `gAg⁻¹−g′g⁻¹=0` | Constant term of `g` is `c`; coefficients above degree one vanish | Expected unique solution of the coefficient recursion |
| §3A.2 loop-factorization headline | `G=𝔾_m`, `g=t⁻²(1+t)`; also `g=1+εt⁻¹` | Factors `(t⁻²,1+t)`; respectively `(1+εt⁻¹,1)` | Products equal `g`; second polynomial inverse is `1−εt⁻¹` | Includes a nonreduced coefficient example |
| §4.3 Drinfeld–Sokolov headline | `PGL₂`, `A=[[t,0],[1,−t]]`, `n=[[1,−t],[0,1]]` | `nAn⁻¹=[[0,t²],[1,0]]`; `n′n⁻¹=[[0,−1],[0,0]]` | Normal form `[[0,t²+1],[1,0]]` | Gauge sign gives `q=b+a²+a′=t²+1` |
| C01, inherited proof sketch | `F=ℚ(t)`, `k=1/2`; compare integer `k=2` | A square root would require integral order `1/2`, impossible | `t²∈F`, with `∂(t²)=2t` | Integer exponents make Deligne's perturbations defined |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.2 | FormalLaurentPuiseux L2 | yes, on main, §2.1 | yes | Supplies Laurent differentiation, its product rule and characteristic-zero constants; `∂t=1` proves nonvanishing. |

- Previous report: no blocking findings; C01 asked to “name the existing declaration in README §6.2 and remove its admitted restatement”. Repaired: §6.2 now names `TauCeti.exists_cyclicVector`, and both the admitted theorem and its private predicate are removed while their mathematical statement stays.
- Sources: Deligne1970, Ch. II, §1.2 and Lemme 1.3, pp. 41–43, and the companion matrix on pp. 49–50 were read; Frenkel2007, §4.3.1, Theorems 4.3.1–4.3.2, p. 118, supports the research link. Of the seeded sample, §6.2 is changed; the other sampled sections introduce no changed mathematical statement or supplier use in this revision.
- Pinned declarations opened: `Differential`, `Mathlib/RingTheory/Derivation/DifferentialRing.lean:24`; `TauCeti.IsDifferentialModuleMap` and `TauCeti.exists_cyclicVector`, `TauCeti/RingTheory/Derivation/CyclicVector.lean:85,233`; `LinearIndependent.span_eq_top_of_card_eq_finrank'` and `basisOfLinearIndependentOfCardEqFinrank'`, `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:266,281`. The deleted conclusion was proved in a separate probe by `exact TauCeti.exists_cyclicVector F hd D ⟨hD⟩`.
- Headline coverage: regular-frame classification and loop factorization remain stated; cyclic vectors are supplied by the pin; Drinfeld–Sokolov normal form and general Frenkel–Zhu reduction remain named with their missing carriers in the docstring. All seven remaining elaborated signatures were printed and compared, with no lost binder. Neither remaining admitted theorem closed with the elementary one-tactic probes.
- Record and fingerprints: all 92 headings, including nine layers, agree with the merge base; no README target, Check or supplier is removed. All 57 fingerprint transitions are editorial: the opening and implementation reference change, not the required mathematics. The record is read as intended; `core = true`; no change outside the folder except its own fingerprint record.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check. Independent `lake env lean` succeeded with only two expected `sorry` warnings; building the cited cyclic-vector module and the separate reuse probe also succeeded. Dependency output: `depcheck: 158 roadmaps, 1095 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 2761b16e4db6 (CYCLE, UNRESOLVED and HELD block)`.
- Pull-request text: describes the existing-roadmap revision, both removed declarations, retained targets and all 57 editorial transitions. The overlapping #6810 head leaves §6.2 unchanged; #10413 changes §5.1, not §6.2, and the description acknowledges renewal of the record after the other change merges.
- Filed text: none found.

Downstream use: the cyclic basis consumed by §6.1 and PadicDifferentialEquationsAndRigidCohomology §RD.1.7, four clauses: differential field and nonzero Laurent derivation → Mathlib `Differential` and FormalLaurentPuiseux §2.1; additive connection with Leibniz law → `TauCeti.IsDifferentialModuleMap`; independent iterates → `TauCeti.exists_cyclicVector`; spanning basis in finite dimension → `basisOfLinearIndependentOfCardEqFinrank'`. All clauses remain available after the deletion.

Overlap check: read AffineLieAlgebras and GeometricRepresentationCategories on main and at #6810, ReductiveGroups on main and at #10191, #10315 and #3027, and FormalLaurentPuiseux L2. FormalConnectionsOpers retains ownership of the cyclic-vector target realized by Tau Ceti; FormalLaurentPuiseux supplies Laurent calculus; ReductiveGroups owns algebraic groups; AffineLieAlgebras owns the critical centre; GeometricRepresentationCategories owns categorical transport over the supplied opers. The object searches of main, open roadmaps and board packages found no second owner introduced by this change; the p-adic cyclic-basis application cites §6.2.

Source independence: changed passages only; five passages compared with Deligne1970 and the pinned cyclic-vector module, with no copied expression introduced. No locator is added; among the three retained locators in the touched passages, Deligne1970 has the largest share, two. Katz1987 could not be read. Arrangement not compared: no layer is added, removed or reordered.

Research link: The README connects opers to critical-level representation theory. Frenkel (2007), §4.3.1, Theorems 4.3.1–4.3.2, identifies the critical vertex-algebra centre with functions on dual-group opers. The retained cyclic-vector theorem supplies the `GL_n` oper-reduction case. This rests on the README, Deligne II.1.3 and Frenkel's theorem statements.

Scope: mainstream mathematics — a correction to an existing algebraic-geometric target, without a new target or source. Frenkel, *Langlands correspondence for loop groups* (Cambridge University Press, 2007), §4.2.4; venue verified on the [author's book page](https://math.berkeley.edu/~frenkel/NEWBOOK/).

## Not verifiable

- Katz1987, Theorems 1–2, pp. 65–66: the sources service refused the cited Princeton `~nmk` URL because it could not identify the abbreviated author path, although [Katz's homepage](https://web.math.princeton.edu/~nmk/) links to his older works; no alternative copy was sought. The unchanged candidate theorem is not certified by this report.

## Source issues

- none

## For the human reviewers

- none
