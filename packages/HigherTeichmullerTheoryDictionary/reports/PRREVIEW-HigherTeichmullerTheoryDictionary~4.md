# Review of HigherTeichmullerTheoryDictionary (pull request #6376 at 7263ed5)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 132 README lines changed since `489bfcd` found no finding. The new mathematics was recomputed and holds: the opposition item of 4.1 and its Check, the derivative definition of an attracting fixed point in 4.2 with its unipotent Check, the extension of the degree and stability dictionaries of 7.2 and 8.1 to disconnected `H`, the proof in 9.1 that the associated graded pair is semistable for `GL_n`, and the corrected statements on fixed-determinant `SL_n` moduli; every new locator was read in its source. There are one small correction (the description still promises what the README now disclaims) and three format notes, two of them carried over; one question for the author stands. Nothing is left for a human to decide beyond the final approval.

## C01 — The description still says the roadmap gives "the definitions in which they state their main theorems", which the README no longer claims

A reader of the pull request alone would expect Θ-positive representations, the topology of the Cayley correspondence and the fixed-determinant `SL_n` moduli to be covered. The head says otherwise: the Summary now reads "the general definitions on which they build the statements of their main theorems" and adds that "Hitchin, maximal and Θ-positive representations, are not defined here"; 9.1 says no topology is defined on `M^α_L(H, V)`, so the topology in which BCGGO24's Cayley map is open and closed is absent; and Downstream consumers now restricts the counting and mirror-symmetry use to `GL_n` and `PGL_n`.

The description's opening paragraph and the first two paragraphs of its summary block ("state their theorems", "state their results in these notions") would be right as: "the general definitions on which these papers build their statements; Hitchin, maximal and Θ-positive representations, the topology of the moduli sets over `ℂ`, and fixed-determinant `SL_n` moduli of nonzero degree are not defined here."

## N01 — In 3.2, `gap_k(g) = ν_k(g)·log q` uses `gap_k` over `F`, which 3.2 defines over `ℝ` and `ℂ` only

The identity (README line 558) is true with the non-archimedean singular values `σ_i = q^{−a_{i−1}}` of Conventions: `log(σ_k/σ_{k+1}) = (a_k − a_{k−1})·log q`. A clause "with the non-archimedean singular values of Conventions" would say which `gap_k` is meant. (Carried; the line is unchanged.)

## N02 — The module docstring could say where the Lie-group carriers of the 4.1 comparison are planned

The docstring of `Suggested.lean` says Tau Ceti has no Cartan involution datum, Iwasawa datum or `KAK` decomposition of a Lie group. LieGroups declares `CartanInvolution`, `IwasawaData` and `kakDecomposition` in `TauCetiRoadmap/RepresentationTheory/LieGroups/Suggested.lean`, which this file cannot import; one clause saying so would point the reader to the planned carrier. (Carried; the file is unchanged.)

## N03 — The new sentence on GWZ20's `SL_n` moduli uses `L` for the determinant, the letter the README reserves for the twisting line bundle

In Downstream consumers (line 1621), "fix the determinant to a line bundle `L` of degree `d`. Unless `L ≅ O_X`" follows GWZ20's lettering, where the twist is `D`; everywhere else in the README `L` is the twist of an `L`-twisted pair. Another letter (say `N`), or "GWZ20's `L`", would keep the two apart.

## Questions for the author

- 3.3 asks of a flow space a properly discontinuous, cocompact, isometric action of `Γ`, but not that the orbit maps `Γ → Γ̂` be quasi-isometries (GW12, Theorem 2.9(iii), lists that property; GGKW17, §2.1.3(2), derives it, which the Milnor–Švarc argument gives for geodesic spaces, and the spaces of 3.3 need not be geodesic). Do the clauses of 3.3 imply it? I could neither prove it in general nor build a counterexample; if it does not follow, 3.3 would need the orbit-map clause for 4.3's sentence on GGKW17's properties. (Carried from the reviews of `503f28b` and `489bfcd`; the text is unchanged.)

## Previous findings

The review of `489bfcd` had no finding (no `R` item); its format notes are accounted for here.

- N01 — not repaired: README line 558, "`gap_k(g) = ν_k(g)·log q`", is unchanged; written again above as N01.
- N02 — not repaired: the module docstring of `Suggested.lean` is unchanged; written again above as N02.

## Verified sound

| statement | instances tried | values computed, README side | values computed, other side | result | change |
|---|---|---|---|---|---|
| 4.1 Opposition: `P_Θ`-Anosov iff `P_{ι(Θ)}`-Anosov, same constants | `GL_d(ℝ)`, `μ = (μ_1 ≥ … ≥ μ_d)`; `Θ = {α_k}`; `γ ↦ γ⁻¹` | `ι(α)(μ(ρ(γ))) = α(μ(ρ(γ⁻¹))) ≥ c\|γ⁻¹\|_S − C = c\|γ\|_S − C` | `ι(μ) = (−μ_d, …, −μ_1)`; `α_k(ιμ) = μ_{d−k} − μ_{d+1−k} = α_{d−k}(μ)`; `d_𝔞(y, x) = −w₀d_𝔞(x, y)` in RealSemisimpleLieGroups §5.5 | true, both directions (`ι` an involution) | none |
| 4.1 Check, `g = diag(8, 2, 1)` | singular values of `g` and `g⁻¹` | `gap_1(g⁻¹) = log 2`, `gap_2(g⁻¹) = log 4` | `g`: `log(8/2) = log 4`, `log(2/1) = log 2`; `g⁻¹`: `1, 1/2, 1/8` gives `log 2`, `log 4` | agrees; `ι = id` would give `log 4 ≠ log 2` | none |
| 4.1 `isKAnosov_iff_of_generators` (untouched statement beside the changed item) | signature at this head | unchanged since `489bfcd` | file has no diff; elaborates, 8 `sorry` warnings only | stands | none |
| 4.2 attracting fixed point, unipotent Check | `u = [[1,1],[0,1]]`, chart `[1 : t]`, `Γ = ℤ` | `uⁿ[x : y] = [x + ny : y] → [1 : 0]`; derivative at `t = 0` is `1` | `u[1 : t] = [1 + t : t]`, `t ↦ t/(1+t)`, derivative `1/(1+t)²` = `1` at `0`; `y = 0` fixed; `ξ⁺(+∞) = ξ⁻(−∞)` not distinct | not attracting, not transverse; the neighbourhood reading would accept it | none |
| 7.2 dictionary, `H` not connected | `χ_s = ⟨s, ·⟩` on `𝔭_s`; `g ∈ L_s`; finite `π₀(P)` | some `Nχ_λ` is a character of `P(λ)`; degree `= −c ×` Chern–Weil degree | `B(s, Ad(g)x) = B(Ad(g⁻¹)s, x) = B(s, x)`; extension obstruction in `H²(π₀, ℂ^×)`, finite, killed by a multiple; `dχ_λ = −c·χ_s`, curvature of the line bundle is `Nχ(F_A)` | true | none |
| 8.1 dictionary and route, `H` not connected | `g ∈ P_s`, embedded in `GL_N` with `s` diagonal real | limit `g₀` exists and centralises `s`; `g₀⁻¹g ∈ H⁰` | entries `g_{ij}e^{t(s_i − s_j)}`: bounded iff zero for `s_i > s_j`, then convergent; `e^{ts}(g₀⁻¹g)e^{−ts} → 1` and `H⁰` open normal; `Z_{H⁰}(s)` connected, conjugates `g₀Tg₀⁻¹` to `T` | true; BCGGO24 `deg ≥ ⟨α, s⟩` becomes `deg(σ, λ) ≤ ⟨α, λ⟩` under `−c` | none |
| 9.1 graded pair semistable for `GL_n`, `α = μ·1` | filtration `F_i ⊂ F_j`, `φ`-invariant `G` with `F_i ⊆ G ⊆ F_j`; sum `S_1 ⊕ S_2` | `deg F_j = μj` at jumps; pieces semistable of slope `μ`; sums semistable | Abel sum of terms `≤ 0` equal to `0`; `deg(G/F_i) = deg G − μ·rk F_i ≤ μ·rk(G/F_i)`; `deg N = Σ deg Q_k ≤ Σ μ·rk Q_k` | true | none |
| 9.1 identification with BCGGO24 and GGM09 | `α = 0`; `G^ℝ` connected or not | BCGGO24: gauge orbits of polystable objects; GGM09: `M_d` for connected `G^ℝ` | BCGGO24 p. 40 defines the set so and topologises it by Sobolev completions; GGM09 §3.2 assumes `G` connected before defining `M_d(G)` | agrees | none |
| Consumers and scope: fixed-determinant `SL_n` moduli | `n ≥ 2`, `gcd(n, d) = 1`; `n = 1` | objects have `det ≅ L` of degree `d ≠ 0`; not `(SL_n, 𝔰𝔩_n)`-pairs | `gcd(n, 0) = n ≠ 1` for `n ≥ 2`, so `d ≠ 0`; an `SL_n`-torsor has `det W ≅ O`; `n = 1` allows `d = 0`, excluded by "`n ≥ 2`" | true | none |

The rows for the untouched statements stand as in the previous review, of `489bfcd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1, opposition | 3.2 of this roadmap, resting on RealSemisimpleLieGroups §5.5 | yes, on main | yes | `d_𝔞(y, x) = −w₀·d_𝔞(x, y)`, which gives `μ(g⁻¹) = ι(μ(g))` |
| 4.1, needs line | CoarseGeometryOfGroupsDictionary §1.4 | yes, at its open head | yes | word metrics; unchanged use |
| 4.2, needs line | CoarseGeometryOfGroupsDictionary §§3.2, 4.3 | yes, at its open head | yes | bordification and boundary of a hyperbolic group; unchanged use |
| 4.2, needs line (new item) | SmoothBundlesConnections B1.4 | yes, on main | yes | slices, quotients and homogeneous spaces: the smooth structure of `G/P_Θ` in which the derivative is taken; already used by 3.1 |
| Scope, comparisons | TopologicalMirrorSymmetryForHitchinSystems §3.1 | yes, on main | yes | stable trace-free fixed-determinant moduli, `gcd(n, d) = 1`, `μ_n`-rigidified, and the quotient stack `M_PGL^d` |
| Scope, comparisons | CountingBundlesAndHallAlgebrasOfCurves §7.3 | yes, on main | yes | coarse scheme of stable Higgs bundles for `gcd(r, d) = 1` |
| 7.2 | AutomorphicBundles §§0.4, 0.11 | §0.4 on main; §0.11 in this pull request, at the end of its Layer 0 | yes | §0.4: `P ×^G V` finite locally free of the rank of `V`, so `E_σ ×^P k_χ` is a line bundle; §0.11: `c_f : P ×^G f^*V′ ≅ (P ×^G G′) ×^{G′} V′` for `χ : P → 𝔾_m` and the weight-one character, over a flat affine group scheme, which covers a closed subgroup `P ⊆ H` |
| 7.2 | ReductiveGroups §§6.1, 7.3 | yes, on main | yes | §6.1: reductive groups, derived group; §7.3: parabolic subgroups and the dynamic subgroups `P(λ)`, `L(λ)` of a cocharacter, used for `χ_λ` on `P(λ)⁰`; unchanged use |
| 7.2 | SchemeAndStackFoundations §§1.15, 1.16, 3.3 | yes, on main | yes | §1.15: `picEquiv` between `𝔾_m`-torsor classes and line-bundle classes; §1.16: `pushforwardTorsor`; §3.3: degrees on a proper curve, in rank one `InvertibleSheaf.eulerDegree`; unchanged use |
| 8.1 | AutomorphicBundles §0.11 | in this pull request, at the end of its Layer 0 | yes | `E_σ ×^{P(λ)} V ≅ (E_σ ×^{P(λ)} H) ×^H V` is `c_f` for `P(λ) ⊆ H`; `associatedCoefficient_exact` makes `V(λ) ⊆ V`, whose cokernel is a vector space, a subbundle |
| 9.1 | SchemeAndStackFoundations §1.18 | yes, on main | yes | stacks in groupoids and their morphisms, for `Pairs_L(H, V)` and families over `𝔸¹`; the quotient stack `[𝔸¹/𝔾_m]` of the unchanged gloss in the definition is §1.21 there, which the needs line does not list |

- Source locators checked against the text this round: 10 (GGKW17, Definition 2.25(1), p. 20; BCGGO24, Theorem B, p. 4, §2.3, p. 10, §6.1 and Definition 6.1, pp. 38–39, §6.1, p. 40; GGM09, Lemma 2.5, p. 7, §3.2 with Theorem 3.4 and Remark 3.5, p. 25; GWZ20, Definition 7.1(b), (c), p. 42, Definition 7.4, p. 43). Of the seeded sample, 4.1 and 7.2 fall in the changed passages and were checked there; 3.1 and 3.2 were read as what the changes cite.
- Library declarations opened at the pin: `Group.Generators.wordLength_inv` in `Mathlib/Geometry/Group/WordMetric.lean` (`P.wordLength g⁻¹ = P.wordLength g`, no symmetry hypothesis on the family).
- Cross-roadmap citations resolved: 11 in the changed passages and the sections they stand in (table above); no id cited is dropped by an open pull request.
- `Suggested.lean` is unchanged since `489bfcd`; it elaborates with `sorry` as the only warning (8 theorems), no `set_option`. No statement of it is touched, so the `#check` comparison and the one-tactic probe of the previous review stand.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`. Outside the folder the pull request changes only `TauCetiRoadmap/AutomorphicBundles/README.md` (the §0.11 addition, unchanged since `489bfcd`).
- Title and description read against this head: one small correction (C01); the pull request still adds the roadmap, removes nothing, and names its one supplier addition and its one open supplier.

Overlap check: read CoarseGeometryOfGroupsDictionary (open), RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices and CATZeroSpaces, as in the previous review, and for this change TopologicalMirrorSymmetryForHitchinSystems §3.1 and CountingBundlesAndHallAlgebrasOfCurves §7.3; nothing shared. The stable fixed-determinant and coprime `GL_r` moduli are theirs and are compared, not owned, here; limit sets of convergence actions: CoarseGeometryOfGroupsDictionary §5.1, a different object from 5.1 here; vector-valued distance: RealSemisimpleLieGroups §5.5, cited; `KAK`: LieGroups Layer 9, cited.

Source independence: changed passages only; 5 passages (the attracting-fixed-point sentence of 4.2, the disconnected-`H` sentences of 7.2 and 8.1, the topology paragraph of 9.1, the sentence on GWZ20's `SL_n` moduli) compared with 4 sources (GGKW17, BCGGO24, GGM09, GWZ20); none shared beyond the forced phrase "has spectral radius < 1". Largest share and contents comparison stand as in the review of `503f28b` (GGKW17 and DGK24, 20 each of about 121 locators; independent); no layer was added, removed or reordered.

Research link: Layers 3–4 and 6–9 state the notions in which Guichard–Labourie–Wienhard (2026) formulate Θ-positive representations and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024) the Cayley correspondence; Layers 1–2 and 5 those of Blayac–Viaggi (2025) and Danciger–Guéritaud–Kassel on divisible and convex cocompact sets. Rests on the README's Downstream consumers and on BCGGO24 §§5–6, BV25 §3.1 and DGK24 §1, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
