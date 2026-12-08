# Review of NormalizedLinksAndModelFunctions (pull request #4796 at d8b2a38)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 73 lines changed since `8241663`: the new citations of ToroidalEmbeddings §§2.3, 3.4, 6.1–6.3 in 5.5, the Scope and the supplier contracts say what those sections state, the dependency check shows no upward or cyclic edge, and the title and description agree with this head. There are no findings. One small correction (the route of 5.5 now credits the coefficient `a_E` to a proof in Mustaţă–Nicaise that contains no computation) and two format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## C01 — The route of 5.5 attributes the coefficient `a_E` to the proof of MN Proposition 3.1.9, which contains no computation

A reader who opens the source for `a_E = Σ_{i ∈ J(η)} a_i` finds nothing to check. The route of 5.5 (line 1173) now reads "MN, proof of Proposition 3.1.9, for the strata, the coefficient `a_E` and the skeleton". The statement of that proposition gives the equality of skeleta and the new vertex at the barycentre of the face; its proof is one sentence saying that this follows from a direct computation (MN line 709), and neither statement nor proof mentions the multiplicity of the exceptional divisor.

The coefficient is nevertheless supplied by what the route already cites: in the parameters `z₁, z₂/z₁, …` of LocalUniformization §2.2 one has `z_i = z₁·(z_i/z₁)`, so `∏ z_i^{a_i}` acquires the factor `z₁^{Σ a_i}` along `E = V(z₁)`. The smallest change: cite "MN Proposition 3.1.9" (the statement) for the strata and the skeleton, and say that `a_E` is read off the parameters of LocalUniformization §2.2.

## N01 — No supplier contract names the provider of regular schemes

Carried from the previous review. 5.3–5.7 use regular schemes, and no contract says where regularity of a scheme comes from; the pinned Tau Ceti has `TauCeti.AlgebraicGeometry.IsRegular` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`), which SchemeAndStackFoundations §4.13 records. Either would do under "From Tau Ceti" or "From TauCetiRoadmap.SchemeAndStackFoundations".

## N02 — The two definitions `Suggested.lean` repeats belong to the base roadmap, not only to its Part II

Carried from the previous review. `IsIntegralOverIdeal` and `idealIntegralClosure` are fixed in the Conventions of IntegralClosureOfIdealsAndReductions and declared in its `Suggested.lean`; the module docstring, the two definition docstrings and the Scope paragraph here name only Part II. Naming the base roadmap as well would point a reader to the owner.

## Previous findings

The previous review, of `8241663`, had no findings (no R-numbered point). Its small corrections and format notes:

- C01 (5.1 and 5.5 restate what ToroidalEmbeddings plans, uncited) — repaired: 5.5 cites "ToroidalEmbeddings §6.2" and "§6.3" for the cone complexes of the blow-ups; Scope compares 5.1 with its §§2.3, 3.4; a contract "From TauCetiRoadmap.ToroidalEmbeddings" is added.
- C02 (description: "Noetherianity alone") — repaired: the description now reads "model-function density holds in every residue characteristic; the limit theorems need quasi-excellent ℚ-schemes and characteristic-zero resolution".
- N01 (provider of regular schemes) — not repaired: no supplier contract names `TauCeti.AlgebraicGeometry.IsRegular` or SchemeAndStackFoundations §4.13; written again as N01.
- N02 (owner of the repeated definitions) — not repaired: docstrings and Scope still name only IntegralClosureOfIdealsAndReductionsPartII; written again as N02.

## Verified sound

| Target | Instances tried | README side | Computed independently | Result |
|---|---|---|---|---|
| 5.5, second bullet (changed citation; C01) | `𝔸²`, `D = V(u) + V(w)`, `𝔞 = (u^{a₁} w^{a₂})`, blow up the origin; `η` of codimension one | `a_E = a₁ + a₂`; star subdivision at the barycentre | chart `w = u·w′`: `𝔞·𝒪 = u^{a₁+a₂} w′^{a₂}`; quadrant splits at `(1,1)` (ToroidalEmbeddings §6.2, Check); codimension one: blow-up and subdivision both the identity | holds |
| 5.5, third bullet (changed citation) | `𝔸³`, `D = V(uvw)` | largest codimension first gives the barycentric subdivision | origin, then the three disjoint strict transforms of the axes: `3! = 6` maximal cones, each containing `(1,1,1)` (ToroidalEmbeddings §6.3, Check) | holds |
| 5.5 route: `Σ(Y, D_π)` is the cone complex of `(Y, Y ∖ Supp D_π)` | disjoint union of two planes with `V(uw)` on one | zero cells the generic points of the components of `Y` (5.1) | ToroidalEmbeddings §3.4: one zero cell per connected component; `Y` regular, so components are the connected components: 2 and 2 | holds |
| Scope: the pair is toroidal only when `Y` is regular | `Y` regular along `Supp D` with a singular point `x ∉ Supp D` | 5.1 keeps this case | at `x` the characteristic monoid is `0`, and log regularity then asks `𝒪_{Y,x}` regular: fails | holds |
| Contract: ToroidalEmbeddings §6.1, free characteristic monoid | `ℤ_p[x,y]/(xy − p)`; `xy = p²` | free on the classes of local equations | `ℕ²` at the closed point (regular); `⟨x, y, p | x + y = 2p⟩` for `p²`, not free and the scheme not regular | holds |
| Description, "Approach and generality" | 2.3, 3.3, 4.3, 5.5 at this head | spaces, topology, slices, criterion from Noetherianity; limit theorems on quasi-excellent `ℚ`-schemes | `exists_homeomorph_slice` and the criterion carry `IsLocallyNoetherian` only; 5.5 asks a quasi-excellent `ℚ`-scheme | agrees |
| Description, nine headline theorems | `Suggested.lean` | nine | 2 (`X^ℶ`) + 2 (links) + slice + tube + criterion + 2 density = 9 sorried theorems | agrees |

The rows for the untouched statements stand as in the previous review, of `8241663`.

Overlap check: read ToroidalEmbeddings (the package on the board, §§2.3, 3.4, 6.1–6.3 in full), LocalUniformization, LogCalabiYauPairs, ConeComplexesAndSubdivisions as cited in the changed passages; the cone complex of a regular strict normal crossings pair and the blow-ups of its strata: owner ToroidalEmbeddings, now cited; 5.1 keeps `Y` regular only along `Supp D`, which ToroidalEmbeddings does not cover. The tools list no open pull request that changes this roadmap, no dropped id and no second copy; the closest roadmaps are as in the previous review, with nothing newly shared.

- Cross-roadmap citations resolved: ToroidalEmbeddings §§2.3, 3.4, 6.1, 6.2, 6.3, each read at the package on the board and each stating what the contract paraphrases (§6.2 for codimension at least two; §6.3 strict transforms in decreasing codimension). ToroidalEmbeddings is in the merge order two lines before this roadmap, is not on main and is not an open pull request, as the description says.
- Source locators checked in the changed passages: 1 (MN Proposition 3.1.9, statement and proof; C01).
- Dependency check output: `depcheck: 47 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since `8241663`): nine `sorry` warnings and nothing else.
- Outside the folder: the pull request changes nothing.
- Automatic checks: all passed on this head.
- Title and description read against the head: no sentence contradicted; the added supplier ToroidalEmbeddings is stated, with its place in the merge order.

Source independence: changed passages only; 3 passages compared with 1 source (the two changed bullets and the route of 5.5 against MN Proposition 3.1.9), none shared; the diff adds, removes or reorders no layer, so the arrangement stands as in the previous review (largest share BFJ16, 22 of about 138 locator mentions; contents compared with BFJ16 and Fa: independent).

Research link: Layers 1–3 build the spaces of Thuillier 2007 and Fantini 2018; Layers 4–5 are the density and limit theorems used by Jonsson–Mustaţă 2012, Boucksom–de Fernex–Favre–Urbinati 2015, Mustaţă–Nicaise 2015 and Boucksom–Favre–Jonsson 2016 for multiplier ideals, weight functions and Monge–Ampère theory. Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- ZS2 Chapter VI §17: settled as uncertified (paywalled); untouched by the change.
- The description's account of the earlier review rounds on the board was not checked.

Automatic checks set aside as false positives: none failed, so none was set aside. One lead from the review tools was set aside: the citation lookup reported ToroidalEmbeddings §6.2 as found nowhere because it searches main and the open pull requests only; the roadmap is a package on the board, earlier in the merge order, and its §6.2 exists there.

## Source issues

- none

## For the human reviewers

- none
