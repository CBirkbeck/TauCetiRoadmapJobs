# Review of FiniteStratifications (pull request #7637 at d317311)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the bundle definition of §2.2) is repaired, and the passages changed since `9f47ead` were checked and hold, including the new hypothesis and the new counterexample on pullbacks, both recomputed here. There is one small correction, not blocking: the finiteness clause of the pullback bullet is the roadmap's own and is not in the observation it cites. One question on attribution stays with the human reviewers.

## C01 — The finiteness clause of the pullback bullet in §2.2 is not in Observation B.68, which the sentence cites

The sentence at lines 230–233 ("When the strata of `B` or those of `B′` are locally connected, these components are finitely many, … and the projection to `B′` is stratumwise locally trivial …") ends with "(Dorn–Douglas, Observation B.68, p. 249)". A reader who opens B.68 finds only the last clause, with no hypothesis of local connectedness and no finiteness: Dorn–Douglas allow infinite stratifications there (DD21 lines 10096–10101, and Example B.67 just before). The clause is true, and the hypothesis is the right one: over a connected open `W″` on which the trivialisation is `W″ × F` with the trace of `E_e` equal to `W″ × S`, a clopen subset of `E_e ×_B B′_b′` contains `{w} × S_j` for a clopen set of `w`, so the number of fibre components it contains is constant on the connected stratum `B′_b′`, and there are at most as many components as `S` has. Would you attach the locator to the bundle clause only and give the finiteness one line of route (for instance "the number of fibre components in a clopen subset is locally constant over `B′_b′`")?

## Previous findings

- R01 — repaired: "carrying the connected components of the traces `E_e ∩ p⁻¹(W)` of the strata of `E` onto the products of the connected components of `W` with the strata of `F`", with Terminology B.51 cited and the double cover as a Check.
- C01 (pullback stratification unnamed) — repaired, and corrected: the bullet names the components of `E_e ×_B B′_b′` (Terminology B.66) and adds the hypothesis that the strata of `B` or of `B′` are locally connected; the unconditional finiteness the previous report suggested is false, as the new *Infinite pullback* Check shows. The remaining point is C01 above.
- C02 (open constructible subsets only) — repaired: §§3.2–3.3, the conical-charts bullet, the Summary and the scope paragraph are stated for every constructible subset, with the reduction to `U = X` in both routes.
- N01 — applied: Björner §3 is cited at the regular-cells bullet; Treumann is dropped from the References.
- N02 — applied: §3.2 needs "§§2.1 and 3.1", §3.3 "§§2.2 and 3.2", §2.2 "§§1.2 and 2.1".
- N03 — applied: `AbstractSimplicialComplex.puncturedClosedStarHomeomorph`, `AbstractSimplicialComplex.starToCone`, `PreAbstractSimplicialComplex.closedStarJoinHomeomorph`, all found at the pin under those names and files.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §2.2 bundle definition | connected double cover of `S¹`; `W` disconnected; triangle over `[0,1]` | arc `W`: trace = two arcs = `W × {0}`, `W × {1}`; `W = W₁ ⊔ W₂`: four pieces `W_i × {j}`; triangle: fibre over 0 a point, others intervals | agrees with B.64 read with B.51 | none |
| §2.2 pullback, finiteness | `B_b` locally connected (`W` connected); `B′_b′` locally connected (`W″` connected, `G(W″)` in one component of `W`) | trace of `E_e` over `W″` is `W″ × S`, `S` with `k` components; clopen `K`: `{w : (w, s₀) ∈ K}` clopen, count constant; ≤ `k` components | finite; projection trivial with fibre `F`, pieces `W″_j × F_c` | C01 (locator) |
| §2.2 pullback as connected refinement | map to `P_E × P_B′`, image with induced order | product of lower-set topologies = lower-set topology of product order (finite); fibres `E_e ×_B B′_b′`, finitely many components | §1.2 applies | none |
| §2.2 *Infinite pullback* Check | `T`, `Γ`, `J`; ball at `(0, y)`; `B′ = T×0 ∪ ⋃Γ_k` | `cl Γ ∩ J = J`, `cl J ∩ Γ = ∅`: order `Γ < J`; ball ∩ `T`: arcs of `Γ` each clopen, `J ∩ ball` the rest; `B′` closed (limits `k→∞` in `Γ×0`, `x→0` in `J×0`), connected; preimage of `Γ` ≅ `(0,1] × ({0} ∪ {1/k})` via `(x, z/x)` | infinitely many components; `T`, `B′` not locally connected, consistent with the hypothesis | none |
| §2.2 conical charts on constructible `U` | `x` in stratum `p ∈ U`, chart `Z × C°(L)` | trace on `U`: `Z × (cone point ∪ rays over L_U)`, `L_U` = strata `q < p` of `U` in `L`; nbhd of cone point contains `L_U × (0, ε)` (`L` compact) | conical, link `L_U` (B.74) | none |
| §3.2 reduction to `U = X` | stratified simplex with vertices in `U`; `U` = 2-cell plus a vertex of the triangle | stratum `i` of the simplex contains vertex `i`, maps into `X_φ(i)`: image in `U`; frontier condition: `s → t` in `U` iff `s ≤ t` in `P_X`; homotopies and composites are 2-simplices with vertices among the endpoints | `Entr U` full in `Entr X`, `P_U` full in `P_X`; statement for `U` follows | none |
| §3.3 reduction to `U = X` | full simplicial subset on a set of vertices; `U = ∅` | inner horn in the subset has all vertices in it: filler in the subset; `Entr U` = preimage of `nerve P_U`; every stratum of `U` nonempty: essentially surjective | equivalence restricts | none |
| `exists_isEntrancePath_iff_of_regular` (cited by §3.2) | triangle, 2-cell to vertex and back | segment in the closed cell stays in the open cell until its end; reverse: `σ x ≤ σ y` fails, no path by `IsEntrancePath.le` | holds, unchanged | none |

The rows for the untouched statements stand as in the previous review, of `9f47ead`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | RegularCellComplexes §2.1 | yes (this pull request, at this head) | yes: `h : |Δ(P)| ≃ₜ C` carries the points whose support has maximum `c` onto `openCell c` | none |
| §2.1 | AlgebraicTopologyPartII §16.1a | yes (main) | yes: frontier condition of open simplices, incidence the strict face order | none |
| §2.1 | GeometricTopology §11.1 | yes (main) | yes: stars as joins and cones; the three Tau Ceti declarations are now named | none |
| §3.2 | RegularCellComplexes §2.1 | yes | yes | none |

- Source locators checked against the text, printed pages from the running heads: Dorn–Douglas Terminology B.51 (p. 245, DD21 line 9926), Definition B.64 (p. 248, line 10058), Terminology B.66, Example B.67 and Observation B.68 (p. 249, lines 10087–10101), Remark B.74 (p. 251, line 10149), Proposition 1.206 and its proof's reference to Björner §3 (p. 61, lines 2442–2452). All agree; B.68 carries less than the sentence citing it (C01).
- Library declarations opened at the pin: `AbstractSimplicialComplex.openStarRealization` and `AbstractSimplicialComplex.puncturedClosedStarHomeomorph` (`Realization/Star/Basic.lean`), `AbstractSimplicialComplex.starToCone` (`Realization/Star/Cone.lean`), `PreAbstractSimplicialComplex.closedStarJoinHomeomorph` (`Realization/Star/Join.lean`).
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1871f3adfe78`. Citation-sign check: `signs: 0 problem(s)`. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean`, unchanged since `9f47ead`, elaborates with 11 `sorry` warnings and nothing else.
- The pull request's title and description agree with this head: nothing they say of this folder changed, and no file outside the two roadmap folders they name is touched. `metadata.toml`: `topic = "math.AT"`, `core = true`.
- Fingerprints: the roadmap is new to main; no unit's fingerprint changes.
- Filed text: none found.

Overlap check: read RegularCellComplexes, Trusses, AlgebraicTopologyPartII, ImplicitAtlases; the regular-cell reconstruction is owned by RegularCellComplexes §2.1 and the open-simplex frontier condition by AlgebraicTopologyPartII §16.1a, both cited here; nothing else shared.

Source independence: changed passages only: 6 passages compared with 1 source (Dorn–Douglas B.51, B.64, B.66, B.68, B.74, 1.206), none shared; largest share Dorn–Douglas, 24 of 27 locators; no layer added, removed or reordered, so the contents comparison stands as in the previous review: independent.

Research link: The layers are the stratified foundations of Dorn–Douglas, *Framed combinatorial topology* (2021, Appendix B), and of the exit-path ∞-categories of Lurie, *Higher Algebra* §A.6, which describe constructible sheaves (Treumann 2009, Theorem 1.2, read; no longer in the README's references). Rests on the README's references and the texts read.

Scope: mainstream mathematics — exit paths of stratified spaces: Treumann, Compositio Math. 145(6) (2009), no longer in the README's references at this head; regular CW complexes and face posets: Björner, European J. Combin. 5(1) (1984); both venues read from Crossref. The targets as stated are in Dorn–Douglas (arXiv preprint) and Lurie's manuscript.

## Not verifiable

- Björner 1984 (paywalled): not read; that §3 is the place is taken from the proof of Dorn–Douglas Proposition 1.206.

## Source issues

- none

## For the human reviewers

- The README's targets are, item for item, results of Dorn–Douglas Appendix B (B.26, B.31, B.37, B.43, B.53, B.55, B.57, B.63–B.68, B.75–B.81), in a dependency-forced order of its own. Whether the locators suffice as attribution of that selection is yours to judge.
