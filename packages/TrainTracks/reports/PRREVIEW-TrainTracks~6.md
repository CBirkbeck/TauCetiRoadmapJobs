# Review of TrainTracks (pull request #6809 at 5f55fd8)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is about ownership rather than about a false statement: marked graphs, the isomorphism of path groups under a forest collapse and the `3n − 3` edge bound are stated both here (§§4.2–4.4) and in §7.1 of the open roadmap SphereSystemsInThreeManifolds, and each README says that it owns marked graphs. Every statement, Check and worked example I recomputed is correct, and `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and three format notes, none blocking; the human reviewers are asked three things (the two unread sources, the roadmap's own proof route in §7.2, and the ownership decision).

## R01 (P2) — Marked graphs, the collapse isomorphism and the `3n − 3` bound have two owners: this roadmap and SphereSystemsInThreeManifolds §7.1

Two roadmaps that each define a marking and each prove the same two lemmas will produce two incompatible carriers in the library, and an implementer of either cannot tell which one the other will import.

Here, "Scope and ownership" (line 939) lists "marked graphs, free factor families (Layer 4)" as owned; §4.3 defines the marking `m : FreeGroup ι ≃* π₁(Γ, v)`, §4.2 proves that the collapse of a forest is a homotopy equivalence, and §4.4 proves that a finite connected graph of rank `n ≥ 2` with all valences at least three has at most `3n − 3` edges. The open pull request #7149 adds `TauCetiRoadmap/SphereSystemsInThreeManifolds/README.md`, whose §7.1 (lines 854–880) defines a marking as an isomorphism `F_n ≃* PathGroup Γ v`, proves that a forest collapse induces an isomorphism of path groups, and proves the bound of `3n − 3` edges and `2n − 2` vertices; its scope section (lines 1232–1233) says that marked graphs, "which its §4.3 also defines, are owned by 7.1 here". Neither roadmap cites the other on a `*Needs:*` line. The two definitions agree, so nothing mathematical has to change.

The smallest change on this side: TrainTracks is in the merge order and the other roadmap is not yet, so the rule (one owner, earlier in the order, and a citation from the other) makes this roadmap the owner. Add one sentence to "Scope and ownership" saying that the marking of §4.3, the collapse item of §4.2 and the edge bound of §4.4 are owned here and that SphereSystemsInThreeManifolds §7.1 builds its poset of marked graphs on them; the other pull request then cites §§4.2–4.4 instead of restating them. If the two authors prefer the other direction, §4.3 cites SphereSystemsInThreeManifolds §7.1 for the marking, the collapse item and the bound, keeps `Represents` and the topological representatives, and the scope line drops "marked graphs". Either is fine; the text must say which.

## C01 — The Hopfian property cited from AutomorphismsOfFreeGroups §1.1 is a Tau Ceti theorem, and that roadmap says so

§4.4 (line 450) and the supplier contracts (line 993) cite "AutomorphismsOfFreeGroups §1.1 (free groups of finite rank are Hopfian)". That section states the property only in the form "an endomorphism of `F_ι` is an automorphism iff the images of the generators generate", attributes it to Tau Ceti's `Group.ResiduallyFinite.injective_of_surjective` and `FreeGroup.instResiduallyFinite`, and its scope section says the property "is consumed from Tau Ceti here and is not re-planned". The citation holds, but it makes a whole roadmap a supplier for one library lemma.

Cite the two Tau Ceti declarations in the *Needs:* line of §4.4 and under "From Tau Ceti". AutomorphismsOfFreeGroups then stops being a supplier, and the "Depends on" sentence of the description loses it.

## C02 — Four Tau Ceti declarations that already give parts of §§2.1 and 6.1 are not named

An implementer reading §2.1 and §6.1 would prove again what the pinned library has. In `TauCeti/LinearAlgebra/Matrix/PerronFrobenius`: `Matrix.IsIrreducible.exists_vecMul_eq_smul` is the positive left eigenvector of §2.1; `Matrix.spectralRadius_eq_of_mulVec_eq_smul` says that the eigenvalue of a positive eigenvector is the spectral radius, which is what ties `perronRoot` to `λ`; `Matrix.norm_le_of_mulVec_le_smul` is the inequality of the subinvariance item of §6.1; `Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne` is the comparison of §6.1 with its strict case, for two matrices on one index type.

Name them in the *Needs:* lines of §§2.1 and 6.1 and under "From Tau Ceti", and say in a clause what is then left to prove: `1 ≤ λ` and the permutation case for integer entries, the equality case of subinvariance, and the passage from one index type to an injection.

## C03 — The stretch factor theorem of §7.3, a headline, cites no source

Every other headline has a locator; §7.3 (the eigenvalue of a train track representative is the growth rate of the class, and is `1` iff the class has finite order) has none, so a reader cannot check the statement against the literature. Add the locator of the source it was taken from. I did not find the statement in the parts of lyman22 and bestvina11 that I read, so I name none.

## C04 — `metadata.toml` lacks `core = true`

The file holds `topic = "math.GR"` alone. The repository README on main asks a roadmap in algebra for the line `core = true` after the topic, and both suppliers (FreeGroupsAndLimitGroups, AutomorphismsOfFreeGroups, also `math.GR`) have it. Without the key, workers that choose a roadmap for themselves pass this one over. Add the line.

## C05 — Two declarations of `Suggested.lean` ask an implementer for nothing beyond a computation

`norm_apply_le` closes in one line from `mk_subst` and Mathlib's `FreeGroup.norm_mk_le` (`simpa [mk_subst, FreeGroup.mk_toWord] using FreeGroup.norm_mk_le`; I ran it on a copy). `charpoly_transitionMatrix_bookExample` computes the characteristic polynomial of one explicit `3 × 3` matrix. If they are kept as sanity checks of `subst` and of `transitionMatrix`, say so in their docstrings; otherwise the README already carries both statements, in §1.1 and §3.1.

## N01 — The reference entry for bestvinaHandel92 says that "Layers 5–7 follow it"

A roadmap does not say that it follows a source, and here it would also be inaccurate: §§5.2, 6.1, 6.2 (exchange), 7.1 and 7.3 have no counterpart in §2 of lyman22. "Layers 5–7 state its results in the form of lyman22, §2" says what is meant.

## N02 — Several proposed names stand in code font (`f.tighten`, `count`, `φ.subst^[k]` in the dot form)

The "Names" convention explains them, but a reader who searches `Suggested.lean` for `tighten` finds nothing. Proposed names that are not declared are easier to tell apart when written in prose ("the tightening of `f`").

## N03 — The second Check of §3.2 says "polynomial growth is possible only for reducible matrices"

For an irreducible matrix with `λ = 1` the growth is bounded, which is also polynomial. "Unbounded polynomial growth" is what §2.2 gives.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 substitution, matrix | `a↦ab, b↦a`; `a↦ab, b↦b⁻¹` | matrix `[[1,1],[1,0]]`, `subst[a,b]=aba`; second: `subst[a,b]=abb⁻¹`, `φ²=1`, `M²=[[1,0],[2,1]]` | as stated |
| 1.2 criterion (`isTrainTrack_iff`) | both directions; empty `α`; `x↦zy,y↦z,z↦x` | first letter of `subst^j[x]` is `dir^j x` when no image is trivial, so a turn degenerate after `j` steps gives cancellation at step `j+1`; only illegal turn `{x,y}` | true |
| 1.3 exact stretching | `k=0`; `ℓ=0`; Fibonacci map | `k=0`: `1 = ∑ᵢ δᵢₐ`; lengths `fib(k+2)`, `fib(k+1)` at `k=0,1`: `1,2` and `1,1` | true |
| 2.1 Perron–Frobenius eigenvalue | `[0]` of size 1; empty matrix; `[1/2]`; `[[1,1],[1,0]]` | Mathlib's irreducibility needs a path of positive length, so `[0]` is excluded; empty matrix has `perronRoot = 0` (probe) but `Nonempty` is assumed; `M(λ,1)=λ(λ,1)` | true |
| 2.2 growth, `λ=1` case | `a↦b, b↦a⁻¹` | `φ²=` inversion of both, `φ⁴=1`; a signed permutation in general | true |
| 2.3 growth rate | trivial `φ`; `a↦b, b↦bab⁻¹` | `N(k)=0` eventually, limit `0`; charpoly `X²−2X−1`, `φ²=` conjugation by `ba`, rate `1 < 1+√2` | true |
| 3.1 example of the book | inverse, conjugate, three charpolys | `φφ⁻¹=1` on `a,b,c`; conjugate is `x↦zy,y↦z,z↦x`; `X³−X−1`, `X³−2X²+X−1`, `X³−X²−1`; roots 1.3247, 1.7549, 1.4656 | as stated |
| 4.2 fold is a homotopy equivalence | loop `c` with non-loop `c'`; parallel edges | lollipop plus an edge `d`: `c↦c`, `c'd↦cd`, rank 2 to rank 2; parallel edges: rank 1 to 0, excluded by distinct targets | true |
| 4.3 marked graphs, theta Check | rotation of the theta graph | `f(xȳ)=yz̄=b`, `f(yz̄)=zx̄=(xȳ·yz̄)⁻¹=b⁻¹a⁻¹` | as stated |
| 4.4 free factors, valences | `Ψ(A)≤A`; point graph; theta | retraction argument gives `a=r(a)`; `2E≥3V`, `E−V=n−1` gives `E≤3n−3`; theta: `3=3·2−3` | true |
| 5.2 graph criterion, Checks | swap on the five-edge graph; rank 1 circle | `f(Ē₁AE₁)=Ē₂BE₂`; no invariant forest; `{A,B}` invariant; circle `e₁↦e₁e₂e₁, e₂↦ē₁` has matrix `[[2,1],[1,0]]`, irreducible | true |
| 5.3 collapsing invariant forests | `f(e)` empty outside `S`; valences | `S∪{e,ē}` is then an invariant forest; component with `m` vertices keeps valence `≥ 2m−2(m−1)=2` | true |
| 6.1 comparison | empty `m`; `j` not onto with equality | empty `A`: `0<1≤ρ(B)`; equality forces no entry of `B` from the image to its complement, so the image is everything | true |
| 6.2 exchange, subdivision | `a↦ab,b↦a` | path `i→p→…→q→i'` gives `(BA)^{k+1}>0`; subdivision matrix has charpoly `X(X²−X−1)` | true |
| 6.4 valence-two homotopy, Check | the five-edge map `f₂` | new column `a` is `col a + col b`, so `M'w'≤λw'` iff `w_a≤w_b`; `w_u=0.162<w_s=0.303`; collapse `s`: 1.3247, collapse `u`: 1.7549 | as stated |
| 6.5 folding, Check | `a↦b, b↦b̄ā` | `t↦w̄t̄, w↦t`; in the basis `w̄, t̄` it is `A↦B, B↦B̄Ā` again | as stated |
| 7.1 entry bound | `[[1,N],[0,1]]`; companions of `Xᵏ−X−1` | `M_ij(M^s)_ji≤(M^{s+1})_jj≤ρ^{s+1}`; roots 1.6180, 1.3247, 1.2207 | true |
| 7.2 Bestvina–Handel | rank 1; order-three class | rose gives `λ=1`; rose matrix `[[0,1],[1,1]]` has 1.618, theta rotation has 1 | consistent with lyman22 Thm 2.2 |
| 7.3 stretch factor | `Φ³=1` twisted by `a²` | `Ψ³=` conjugation by `a²ba⁻¹b⁻¹a⁻¹`; `N(k)≤C·k·λᵏ` still gives rate `λ` | true |
| 8.1 folding the example | `f₁`, `f₂`, both collapses | `f₁`: charpoly `X(X³−2X²+X−1)`, 1.7549; `f₂`: `X⁵−2X⁴+X³−X²+2X−2`, 1.5816; final rose map has `X³−X−1` | as stated |
| 8.2 no train track on a rose | signed permutations of two letters | exponent 4 against order 3 gives the trivial class; `dir(b)=dir(a⁻¹)=b⁻¹` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | FreeGroupsAndLimitGroups §2.1 | yes, on main | yes: Serre graphs, reduced paths, unique reduced form | |
| 4.2 | FreeGroupsAndLimitGroups §2.2 | yes | yes: maximal trees, freeness and rank of `π₁` | |
| 4.3 | FreeGroupsAndLimitGroups §2.2 | yes | yes | |
| 4.4 | FreeGroupsAndLimitGroups §2.2 | yes | yes: compatibility with connected subgraphs and change of tree | |
| 4.4 | AutomorphismsOfFreeGroups §1.1 | yes | yes, as the generation criterion for `F_ι` | C01 |
| 7.3 | FreeGroupsAndLimitGroups §1.1 | yes | yes: conjugacy through cyclic reduction | |
| Layer 4 Dependencies | FreeGroupsAndLimitGroups §§2.1, 2.2; AutomorphismsOfFreeGroups §1.1 | yes | yes | |
| Layer 7 Dependencies | FreeGroupsAndLimitGroups §1.1 | yes | yes | |

Overlap check: read SphereSystemsInThreeManifolds, GrowthOfGroups, RightAngledArtinGroups (open), GraphsOfSpaces, FreeGroupsAndLimitGroups, AutomorphismsOfFreeGroups (main); marked graphs, the forest-collapse isomorphism and the `3n − 3` bound are shared with SphereSystemsInThreeManifolds §7.1 and have no single owner (R01); the growth rate of a group (GrowthOfGroups §1.3) and that of an endomorphism here are different objects; nothing else shared.

Downstream use: the theorem of Bestvina and Handel (`exists_isTrainTrack`, from the Summary), 5 clauses: finite nonempty `ι` → Mathlib; outer class → Tau Ceti `OuterAut`; irreducible → §5.2 `IsIrreducibleOuter`; representative on a finite connected marked graph → §§4.1, 4.3, 5.3 `IrreducibleRepresentative`; train track → §5.1 `PathMap.IsTrainTrack`.
Downstream use: the stretch factor is the growth rate of every automorphism of the class (`growthRate_eq_eigenvalue`, from the Summary and "Downstream consumers"), 4 clauses: `Φ` of class `φ` → `OuterAut.mk`; growth rate → §2.3 `growthRate`; eigenvalue of a train track representative → §§2.1, 5.3 `perronRoot`, `IrreducibleRepresentative.eigenvalue`; independence of the representative → §7.3 `eigenvalue_le_of_isTrainTrack`.

- Source locators checked against the text: 7 (lyman22 Lemmas 2.1, 2.3, 2.4, 2.5, 2.7, Theorem 2.2, Proposition 2.11, with the numbers it gives for bestvinaHandel92: p. 7, Lemmas 1.10, 1.11, 1.13, 1.15) and bestvina11 for its route.
- Library declarations opened at the pin: 18 (Mathlib `Matrix.IsIrreducible`, `Quiver.IsSStronglyConnected`, `Matrix.pow_apply_pos_iff_nonempty_path`, `FreeGroup.norm_mk_le`, `FreeGroup.reduceCyclically`, `Subgroup.isFreeGroupOfIsFreeGroup`; Tau Ceti `SerreGraph.Connected`, `IsAcyclic`, `degree`, `fold`, `foldHom`, `collapse`, `mulEquivOfPath`, `rosePathGroupEquivFreeGroup`, `OuterAut`, and the Perron–Frobenius files `Irreducible`, `Positive`, `Comparison`).
- Cross-roadmap citations resolved: 8, all on main.
- Dependency check: 51 roadmaps, 174 edges, 0 problems, no UPWARD or CYCLE line. Section check: 0 findings.
- Elaboration of `Suggested.lean`: no error, 36 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 36: none closes; `norm_apply_le` closes with one `simpa` (C05).
- Elaborated signatures compared with the README statements: no lost binder; `perronRoot_le_of_injective` omits the README's nonemptiness, harmlessly (the empty case was computed above).
- No change outside the folder; no `set_option`, no sorried data, no machine path.

Source independence: 10 passages compared with 2 sources (lyman22, bestvina11), none shared; largest share a three-way tie, clayMargalit17, bestvinaHandel92 and lyman22 with 7 of 23 locators each; contents compared with lyman22 §2: §§6.2–6.5 meet its Lemmas 2.3, 2.4, 2.5, 2.7 in the same order, of which 6.3 before 6.4 and 6.2, 6.3 before 6.5 are forced by the *Needs:* lines, and the other 21 sections have no counterpart: independent. The texts of clayMargalit17 and bestvinaHandel92 could not be read.

Research link: §7.2 is the train track theorem of Bestvina and Handel (1992), reproved by Bestvina (2011) through the Lipschitz metric and extended to graphs of groups by Lyman (2022); relative train tracks and the dynamics of `Out(F_n)` build on it. Rests on lyman22 §2 and bestvina11 as read, and on the README.

Scope: mainstream mathematics — Bestvina–Handel, Ann. of Math. 135 (1992) (its DOI resolves to the journal's record; text not read); Lyman, read as arXiv:2102.02848v3, Groups Geom. Dyn. 16 (2022) as the README gives it; Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17, Office Hour 6 (§§6.1–6.3, Theorem 6.1, the example `a ↦ a⁻¹ b, b ↦ c, c ↦ c a`): no legal copy found; the statements cited for it were recomputed, the locators were not checked.
- bestvinaHandel92 (§1, p. 7, Lemmas 1.10, 1.11, 1.13, 1.15): the journal's copy is behind a paywall; the numbers agree with those lyman22 attributes to it.
- seneta06, Theorem 1.6: no legal copy found; the statement cited for it was proved by hand.
- The count of runs of the procedure of §7.2 reported in the description.

Automatic checks set aside as false positives: three names of the pinned Tau Ceti library (`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`, `Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`) were read as names this roadmap claims to declare, because Tau Ceti declares them in the root namespace `Matrix`; they exist in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 and bestvinaHandel92, two of the three sources with the largest share of locators, could not be read; the wording and arrangement of Layers 1–3 were not compared with Office Hour 6.
- Scope: the proof route of §7.2 (subdivide, then fold whole edges) and its auxiliary statements, the exchange of §6.2, the small folds of §6.5 and the bound of §7.1, cite no source; the description says the route is the roadmap's own.
- Ownership: this pull request and #7149 (SphereSystemsInThreeManifolds §7.1, README lines 1232–1233) each claim marked graphs; which roadmap owns them is for the two authors or a maintainer (R01).
