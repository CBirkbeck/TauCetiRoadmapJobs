# Review of KloostermanSheavesAndBesselIsocrystals (pull request #9115 at a2a5ef8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `f810aee`. The change re-routes §1.9 through NearbyCyclesAndCentralSheaves §§9.4 and 12.1–12.2 (a roadmap this pull request adds) and narrows the supplier declaration on central sheaves to the weight filtration and the constituents; the three cited sections were read and state what §1.9 uses, with hypotheses that cover the two-point level on `ℙ¹`. Accepted, with no finding: three small corrections (the narrowed declaration has lost its named owner; its locator for the equality of filtrations; the declarations inherited from `main`) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The change leaves the remaining statement on central sheaves with no owner, and files it under the heading of a roadmap that says it does not prove it

On `main` the contract named GlobalShtukasAndFunctionFieldLanglands as the roadmap to state the whole package. At this head the part that remains (over the finite field `k`, the monodromy filtration of `Ψ(IC_μ)` is its weight filtration, and its constituents are Tate twists `IC_w(−i)` with the stated multiplicities at the length-zero element) is introduced as "What no roadmap supplies" (line 2483), the scope list calls it "a supplier gap without an owner" (lines 2319–2320), and the bullet stands under `### From TauCetiRoadmap.NearbyCyclesAndCentralSheaves`, whose own entry for this roadmap says that the comparison of the two filtrations is not one of its theorems. An implementer of §1.9(ii) cannot tell where this statement will be proved, and a reader of the contracts takes it for something the heading's roadmap gives.

The smallest change gives it a home. Either state it in NearbyCyclesAndCentralSheaves in this pull request, as a new section at the end of Layer 9 for `k` an algebraic closure of `𝔽_q` (its 9.4(4) already gives the trace function as Bernstein's central element, which HNY Remark 4.5, p. 271, names as the input for the constituents; the equality of filtrations is Gabber's theorem for nearby cycles of a pure perverse sheaf), and cite that section from §1.9; or state it in this roadmap as a section of its own at the end of Layer 1, with a sentence saying in which roadmap and layer it belongs. Until then, move the bullet out from under the NearbyCyclesAndCentralSheaves heading or say in it which roadmap is meant to state it.

## C02 — The locator "Gaitsgory, Theorem 2, p. 5" no longer supports the statement it stands behind

After the change the declaration (lines 2483–2488) asserts only the equality of the monodromy and weight filtrations and the constituents. Gaitsgory's Theorem 2 (p. 5) gives the nilpotent endomorphism `M_S : Z(S) → Z(S)(−1)` and its compatibility with convolution; it does not compare the monodromy filtration with the weight filtration. HNY §4.3 (p. 270, and again at the end of the argument on p. 271) takes that equality from Gabber's theorem, in Beilinson–Bernstein, *A proof of Jantzen conjectures* (their reference [2]), and uses Gaitsgory's Theorem 2 for unipotence, which this roadmap now cites from NearbyCyclesAndCentralSheaves §9.4. Cite Gabber's theorem through HNY §4.3, p. 270, for the equality of filtrations, and keep Gaitsgory's Theorem 2 only for the operator whose filtration is meant.

## C03 — Untouched text: nine supplier statements are still declared and stated nowhere (README, the `gap:` tokens of Layers 1, 2, 5, 6, 10, 11 and of the supplier contracts)

They are inherited from `main`: relative-level-geometry, arithmetic-d-module-operations, equal-characteristic-central-sheaves (narrowed by this change, C01), critical-center-rational-forms, principal-sl2-subgroups, log-newton-semicontinuity, companion-monodromy, toric-exponential-sum-ordinarity and toric-exponential-sum-hodge-bound. Each is closed by stating it in its supplier as a new section at the end of the layer its contract names and citing that section, or by stating it in this roadmap where it is special to it. This is for a separate pull request and does not block.

## N01 — The orientation bullet (lines 2476–2481) leaves the convention of §1.5 open and says "that section" for the supplier's

"If `IC_W` is attached to the modification from the first bundle to the second one" asks the reader to decide what §1.5 does. Saying which it is, or that §1.9 does not depend on it (`Gr_{≤μ}` and `Gr_{≤−w₀μ}` have the same intersection Betti numbers), would settle it; "The Hecke operator of that section" would read better as "of NearbyCyclesAndCentralSheaves §12.2".

## N02 — Untouched text: the contract bullet for §RD.3.54 (line 2560) stands after the Xu–Zhu Proposition 2.9.4 contract, away from the RD.3 bullet that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N03 — Untouched text: in the §1.22 contract bullet (line 2462) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Previous findings

The previous report (of pull request #5289 at `39804a1`) had no finding. Its two format notes lie in text this change does not touch and are not repaired: the §RD.3.54 bullet is still after the Xu–Zhu Proposition 2.9.4 contract (now line 2560; N02), and line 2462 still reads "of level `N` modulo a central lattice `Ξ`" (N03).

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| §1.9 route: `Ψ_0(Kl_W)` is `RΓ_c` of the clean datum against `Ψ(IC_W)` over the trivial bundle, by NearbyCyclesAndCentralSheaves §12.2 | `Y = ℙ¹`, `x = 0`, further level at `∞`, leg in `𝔾_m` | `Ψ(Hk_W(A)) ≅ Ψ(IC_W) ⋆ A`; with `Hk_W(A) ≅ A ⊠ Kl_W`, the left side is `A ⊗ Ψ_0(Kl_W)` | §12.2(1), (6): `Ψ(H_V(F)) ≅ Z(V) ⋆ F` on `Bun_Δ`, leg in `Y∖(N ∪ x)`; HNY (4.3)–(4.4), p. 271, same identity | Agree; none |
| §1.9 route: level `I(2)` at `∞` is a "further level" of §12.1 | `SL₂` (`h = 2`), general `h` | `I(2)`: affine roots of height ≥ 2, torus part `T(1 + u k[[u]])` | Kernel of reduction mod `u²`: roots `α + nδ`, `n ≥ 2`, height ≥ `2h − (h−1) = h + 1 ≥ 3`; torus `T(1 + u²k[[u]])`; so `n = 2` in §12.1 works | Agree; none |
| §1.9 route: Frobenius equivariance by §12.2(7) | `k = 𝔽_q`, coefficients containing `c_q` | Equivariant for the decomposition group at `0` | (7) asks `Y, x, t, T ⊂ B ⊂ G, N, Δ, F` over `𝔽_q` and `√q ∈ Λ`; all hold for the split pinned `G`, `ℙ¹`, `0`, `∞`, `A_{ψφ}` and `c_q` | Agree; none |
| Contract §9.4: `Ψ(IC_W)` Iwahori-equivariant perverse, inertia unipotent through `ℤ_ℓ(1)` | `G` split, `k` algebraically closed, `Λ` algebraic over `ℚ_ℓ` | As stated | 9.4(1): exact functor to perverse sheaves on `Hk_𝒢` at `x`; 9.4(3): `I_x` unipotent through `ℤ_ℓ(1)` | Agree; none |
| Remaining declaration: multiplicity of `IC_τ(−i)` is the `2i`-th intersection Betti number | `G = PGL₂`, `μ` minuscule, `Gr_μ = ℙ¹` | Betti numbers `1, 1`, so `IC_τ` twice | Special fibre two `ℙ¹` meeting at `τ`; stalk Euler characteristic of `RΨ[1]` at `τ`: `−1 + 1 = 0`; two `IC` of lines give `−2`; so `m = 2`. GH Corollary 1.2, p. 3 | Agree; none |
| §1.9(ii) against its Check for `SL₂`, standard `W` | Eigenvalues of Frobenius on the nearby fibre | `c_q^{−1}`, `c_q`, one each | Two length-zero constituents `IC_τ(−i)`, `i = 0, 1`, from the row above; `dim H^{±1}(ℙ¹, IC) = 1` | Agree; none |
| Orientation bullet: inversion replaces `IC_μ` by `IC_(−w₀μ)` | `GL₂`, `μ = (1,0)` | `−w₀μ = (0,−1)` | `Gr_{≤(1,0)}` and `Gr_{≤(0,−1)}` are both `ℙ¹`, Betti numbers `1, 1`; §12.2 pulls back along `P_1`, pushes along `P_0`, as the bullet says | Agree; N01 |
| Declaration's locator "Gaitsgory, Theorem 2" for equality of filtrations | The theorem at p. 5; HNY §4.3 | Cited for the remaining statement | Theorem 2: `M_S : Z(S) → Z(S)(−1)`, no weight filtration; HNY p. 270: equality from Gabber via reference [2] | Differ; C02 |
| Fingerprint record: 12 units of this folder `editorial` | §1.9 at the merge base and at the head | Statements (i)–(iii) of §1.9 | Word for word the same; only the route, the `*Needs:*` line, Dependencies and contracts changed; no result the units rested on is lost | Agree; none |
| Description: "one part of the gap stays open: the equality of the monodromy and weight filtrations, and the constituents with multiplicities"; "110 are `editorial` and 4 are `strengthened`"; "Six roadmaps change" | The head | As quoted | Lines 2483–2488; 114 transitions, 110 and 4; six folders | Agree; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.9 | NearbyCyclesAndCentralSheaves §9.4 | yes, at this head | yes | statements (1), (3) of its theorem; `G` split, `k` algebraically closed |
| 1.9 | NearbyCyclesAndCentralSheaves §12.1 | yes, at this head | yes | the action and the paragraph on further level away from `x` |
| 1.9 | NearbyCyclesAndCentralSheaves §12.2 | yes, at this head | yes | statements (1), (2), (6), (7) |
| 1.9 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | unchanged citation; heading present, as read by the earlier reviews |
| 1.9 | GlobalShtukasAndFunctionFieldLanglands §1.9 | yes | yes | unchanged citation; heading present, as read by the earlier reviews |

- Source locators checked against the text: 5, all for §1.9, the one sampled target in changed text: HNY Theorem 1(2), p. 261 (HNY line 857); HNY §4.3, (4.3)–(4.4), pp. 270–271 (HNY lines 1214–1262); Xu–Zhu Proposition 4.4.5, p. 50 (XZ line 2333); Gaitsgory Theorem 2, p. 5 (Gai01 line 225); Görtz–Haines Corollary 1.2, p. 3 (GH07 line 82). The other fourteen sampled targets lie in untouched text.
- Library declarations opened: 0; `Suggested.lean` is unchanged and the change names no declaration.
- Cross-roadmap citations resolved: 5 (table above); NearbyCyclesAndCentralSheaves cites this roadmap in prose and in its consumers only, never on a `*Needs:*` line, so no cycle arises.
- Dependency check: `depcheck: 160 roadmaps, 847 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; the targeted build passed on this head and `Suggested.lean` has no change, so it was not elaborated again. Nine supplier declarations inherited from `main` (C03).
- Record at the merge base: 12 layers, none removed, retitled or added; 0 headings removed, 1 added (the supplier subsection); 0 Lean declarations changed.
- Changes outside the folders the pull request names as its own: none.
- Overlaps: the one other open pull request that changes this roadmap merges cleanly; no cited id is dropped. No roadmap on `main` or in the tree at this head states the equality of filtrations or the constituents for central sheaves (searched GlobalShtukasAndFunctionFieldLanglands and its Part II, GeometricSatakeAndFusion and its Part II, DeligneWeightsAndPurity, WeightsInEtaleCohomology, NearbyCyclesAndCentralSheaves).

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; the change adds no object, nothing shared.

Source independence: changed passages only; 3 passages compared with 3 sources (HNY, Gai01, GH07), none shared beyond the formula-bound phrase on the intersection Betti number; largest share Xu–Zhu; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; §1.9 is HNY Theorem 1(2). From the README overview and HNY §4.3.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Heinloth–Ngô–Yun, Annals of Mathematics 177 (2013), verified on the article's first page; Xu–Zhu, Invent. Math. 227 (2022), as the README's references give it, its arXiv version read.

## Not verifiable

- Beilinson–Bernstein, *A proof of Jantzen conjectures*, was not opened: that it carries Gabber's theorem is taken from HNY §4.3, p. 270.
- The mathematics of NearbyCyclesAndCentralSheaves §§9.4 and 12.1–12.2 was read as stated, for what this roadmap uses; its proofs belong to that folder's own review.

## Source issues

- none

## For the human reviewers

- none
