# Review of SchemeAndStackFoundations (pull request #9800 at 0cf6c37)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `9ba955a`. The change adds one section, §3.9, at the end of Layer 3. I recomputed each clause and each Check of it on `ℙ¹` with one point and with two points removed, read Tate 1968 at both of its locators, opened JacobianChallenge §B.2 on `main` and the two Tau Ceti declarations at the pin, and reran the dependency check, the section check, the supplier-gap check and the elaboration. The mathematics holds as written and nothing blocks: accepted, with three small corrections and two format notes. The corrections are that the Tate citation has no References entry, that the supplier contract and Layer 3's Dependencies do not record §3.9's use of JacobianChallenge §B.2, and that three open pull requests, which this one's merge order puts first, also add a §3.9. Nothing is left for a human to decide.

## C01 — "Tate 1968", cited twice in the route of §3.9, has no entry in this README's References

A reader of this README cannot resolve the key. `## References` (from line 11114) lists no work by Tate, and the change adds no entry. The consumer's README has one. Would add, for example: "Tate 1968: J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), 149–159, https://www.numdam.org/item/ASENS_1968_4_1_1_149_0/." I checked both locators against that text: Section 3, Theorem 3 and its Corollary, p. 155; Section 4, Theorem 5, p. 158, and its Corollary, p. 159.

## C02 — The JacobianChallenge entry of the supplier contracts says this roadmap takes JacobianChallenge's Layers A–B from Tau Ceti, and Layer 3's Dependencies name JacobianChallenge Layers C–F only, but §3.9 cites JacobianChallenge §B.2

The contract (from line 11079) lists Layers C–F and says that "the objects of its Layers A–B … are consumed from Tau Ceti". Layer 3's Dependencies (line 7490) name "JacobianChallenge Layers C–F (§§3.6–3.8)". The *Needs:* line of §3.9 cites three things that neither list names:
- JacobianChallenge §B.2: the trace as a sum of Tate's residues, the residue theorem and `serreDuality_exists_trace`, which are targets of that roadmap;
- `TauCeti.finsum_repartitionDualComponent_eq_zero`;
- `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`.

A reader who plans from these lists does not see that Layer 3 now waits on JacobianChallenge §B.2. Would append a sentence to the contract's JacobianChallenge entry, such as "§3.9 uses JacobianChallenge §B.2 (the residue trace, the residue theorem and `serreDuality_exists_trace`)", and list the two Tau Ceti declarations with the other Tau Ceti items there. Would also append "JacobianChallenge §B.2 (for §3.9)" to Layer 3's Dependencies.

## C03 — Three open pull requests that this one's merge order puts first also add a §3.9 to this README, on other subjects

The three sections are:
- "§3.9 Riemann–Roch along a divisor and interpolation of germs on curves", added by TwistedBundlesAndHermitianPencilsPartIV (#8224);
- "§3.9 Negative twists and kernel bundles on curves", followed by a §3.10, added by TwistedBundlesAndHermitianPencilsPartV (#8268);
- "§3.9 Surjectivity of Pic along flat monomorphisms", added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864).

Each of these heads conflicts with this one at the end of Layer 3. The second to merge renumbers its addition and its citations. The description's merge order lists all three before this pull request, so as it stands this section, and AbelianDualityOnToriPartII's citations of it, are the ones to move. The description's "new sections at the end of a layer" names neither the section nor the collision. It would be clearer as "SchemeAndStackFoundations §3.9 (completed cohomology with supports of a vector bundle on an affine curve, and its residue duality), at the end of Layer 3".

## N01 — `## Downstream consumers` does not name AbelianDualityOnToriPartII, which uses §3.9

AbelianDualityOnToriPartII applies §3.9 to `ℙ¹` over `𝔽_p` with `S = {0, ∞}`, `E = O` and `ω₀ = dT/T`. A sentence such as "AbelianDualityOnToriPartII uses §3.9 for residue duality on the torus over `𝔽_p`" would record this.

## N02 — The second Check of §3.9 tells the two signs apart only when `char k ≠ 2`

The wrong-sign model pairs to `2`, which is `0` in characteristic 2. Would add "(`char k ≠ 2`)" to that Check.

## Previous findings

The previous report reviewed a different pull request, #7685 at `5e30586`. None of its findings bears on this head, which carries neither that pull request's sections (§§0.33–0.35 and 2.27–2.30) nor its changes to generated files.

- R01 (the two generated lists under `goals/`): not applicable. This head changes nothing under `goals/`.
- C01 (the count of colliding pull requests in #7685's description): not applicable.
- N01 (`## Downstream consumers` and RankGapsOnThickCrosses): not applicable. RankGapsOnThickCrosses' sections are not in this head, and the README does not mention it.
- N02 (`GL_I(O_X)` in §2.28): not applicable. This head has no §2.28, and the notation occurs nowhere in the README.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `U` affine (§3.1) | `ℙ¹`, `S = {∞}`; `S = ∅` | `U = 𝔸¹` affine; for `S = ∅`, `U = X` proper and not affine | holds; nonemptiness of `S` needed | none |
| (i) injective with discrete image | `ℙ¹`, `S = {∞}`, `E = O` | `k[t] ∩ u·k[[u]] = H⁰(O(−1)) = 0` (`u = 1/t`), so `0` is isolated | holds | none |
| (i) fibre identification | same | `H⁰ = ker(k[t] → k((u))) = 0`, `H¹ = k((u))/k[t]`, `H^{≥2} = 0` since `H^{>0}(𝔸¹, O) = 0` | holds, Zariski and étale (§2.10) | none |
| (i) `H¹_c = lim_n H¹(X, E(−nD))` | same, `n = 2, 3` | `k((u))/(k[t] + uⁿk[[u]])` spanned by `u, …, u^{n−1}`: dim `n − 1 = h¹(O(−n))`; limit `u·k[[u]]` | holds; transitions onto, `G ∩ Lₙ = 0` eventually, so `lim¹ = 0` | none |
| route: principal-parts sequence | `ℙ¹`, `S = {∞}`, `E = O`, `n = 2` | `0 → k[t] → k((u))/u²k[[u]] → H¹(O(−2)) → 0`; cokernel spanned by `u`, dim `1` | holds | none |
| (ii) residue formula | rational point; the point `x^p = s` of `ℙ¹` over `𝔽_p(s)` (JacobianChallenge §B.2 Check) | coefficient of `t⁻¹`; inseparable point: `res_P(η) = 1` while `Tr_{κ(P)/k} = 0` | holds; "no such formula" at inseparable points is true | none |
| (ii) vanishing on `Γ(U, E)` | `ℙ¹`, `S = {∞}`, `a = 1`, `ω = t^m dt` | `t^m dt = −u^{−m−2} du`, residue `0` for `m ≥ 0` | holds | none |
| (ii) bijection onto the full dual | `ℙ¹`, `S = {∞}` | `H¹_c ≅ k^ℕ` (coefficients of `u^{m+1}`); `Hom_k(k[t]dt, k) ≅ k^ℕ`; matrix `−δ_{m,m′}` | holds | none |
| (iii) `ℚ/ℤ` form | `k = 𝔽₄`, `p = 2`, `V = k` | `Tr(ω) = ω + ω² = 1`; `f(1) = 1/2`; `|Hom_ℤ(𝔽₄, ℚ/ℤ)| = 4 = |Hom_k(k, k)|` | holds; separability of `𝔽_q/𝔽_p` used | none |
| (iii) `E = O`, `ω₀` | `ℙ¹` over `𝔽_p`, `S = {0, ∞}`, `ω₀ = dt/t` | `z ↦ z dt/t` bijective `k[t, t⁻¹] → Γ(𝔾_m, Ω¹)`, which is free on `dt` | holds | none |
| Check 1 | `m, m′ ≥ 0` | `t^{m−m′−1} dt = −u^{m′−m−1} du`, residue `−1` iff `m = m′` | true | none |
| Check 2 | `a = (1, 0)`, `(1, 1)`, `z = 1` | `1`; `1 − 1 = 0`; wrong sign `2` (`= 0` when `char k = 2`) | true | N02 |
| Check 3 | `k = 𝔽_p` | `|k^ℕ| = 2^{ℵ₀}` against `|K^h_∞/k[t]| = ℵ₀` | true; non-surjectivity holds for every `k` | none |
| Check 4 | `S = ∅`, genus `1`, `E = O` | quotient `0` against `dim H⁰(Ω¹) = 1` | true | none |
| placement and id | Layer 3 on `main` | last unit §3.8, then `### Examples`; no earlier use of "3.9" as an id; 63 insertions, 0 deletions | correct | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | JacobianChallenge §B.2 | yes (main) | yes: trace as a sum of Tate's residues at closed points of any residue field, residue theorem, `serreDuality_exists_trace` for every quasi-coherent `F` | covers `E(−nD)` and the inseparable points of (ii) |
| 3.9 | §2.6 (own) | yes | yes: quasi-coherent vanishing on affines, `R^p j_*` computed on affines | |
| 3.9 | §2.10 (own) | yes | yes: `quasiCoherent_topology_comparison` | |
| 3.9 | §3.1 (own) | yes | yes: `isAffine_or_isProper` | |

- Source locators: the change's two locators were checked against Tate 1968 on Numdam (tate-1968 lines 240–263 and 341–379). Section 3, Theorem 3 and its Corollary, p. 155, give the residue theorem. Section 4, Theorem 5, p. 158, and its Corollary, p. 159, give duality: the Corollary is stated for invertible sheaves, and the locally free form is the statement on p. 158 just before Theorem 5. Each supports its use.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `TauCeti.finsum_repartitionDualComponent_eq_zero` (`FieldTheory/FunctionField/Differential/LocalComponent.lean`) and `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent` (`AlgebraicGeometry/Modules/Differentials/SerreDuality/Quasicoherent.lean`). The latter assumes a curve with DVR codimension-one stalks, invertible `Ω` and exact constants, all of which hold for a smooth projective geometrically irreducible `X`.
- Duplication by object: no roadmap on `main` or at the open heads, and nothing at the pins, states the completed `H¹_c(U, E)` or its duality with `Γ(U, E^∨ ⊗ Ω¹)`. FormalLaurentPuiseux §3.4 is the local residue form on `R((t))`; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 gives adelic residue characters. The three colliding §3.9s are on other subjects.
- Seeded sample: none of the 15 sampled targets lies in the change or is affected by it. §3.9 cites §§2.6, 2.10 and 3.1, none of which is sampled; I read those three and they support the uses.
- Record: no layer or item is removed or retitled, no old line changes, and `Suggested.lean` is untouched, so it has no new declaration to compare.
- Automatic checks, rerun: `depcheck: 158 roadmaps, 1055 edges, 0 problem(s)`; `sections: 0 finding(s) against 9ba955ae56d7`. The full gate with the supplier-gap rule reports no gap and no other problem. Its check of changes outside the folder flagged only AbelianDualityOnToriPartII's three files, which belong to the pull request's own roadmap; the worker's run, which names that folder, passed. `lake env lean` on `Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the two vocabulary lists; the list by results is empty); none shares an object with §3.9. The id §3.9 is also added by #8224, #8268 and #8864, on other subjects: the second to merge renumbers (C03).

Source independence: 5 passages compared with 1 source (Tate 1968, Sections 3–4, pp. 154–159), changed passages only, none shared. The passages are (i) against the `V_S/(K + A_S)` argument, (ii) against the description of the dualizing stalk as a limit of duals, the route against the proof of Theorem 3, the separable residue formula against Theorem 2, and the definition of `res_x`. Largest share: tate-1968, 2 of 2 locators of the change. Arrangement not compared: no layer was added, removed or reordered.

Research link: §3.9 is Tate's residue form of Serre duality (Tate 1968) on an affine curve with completed supports. AbelianDualityOnToriPartII uses it at `p` in its duality for abelian schemes over the torus over `𝔽_p`, which serves Ш and Birch–Swinnerton-Dyer over function fields (Milne ADT; Suzuki 2020). This rests on the consumer's README and Tate 1968.

Scope: mainstream mathematics — residue duality on curves is Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), 149–159; I verified the venue from the Numdam copy's masthead. No statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
