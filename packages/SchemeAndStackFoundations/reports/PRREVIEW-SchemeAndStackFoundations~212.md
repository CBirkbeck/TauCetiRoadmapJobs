# Review of SchemeAndStackFoundations (pull request #9800 at a882d7d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 66 changed lines since `9ba955a`. The change adds one section, §3.9, at the end of Layer 3, and one References entry for Tate 1968. I recomputed every clause and Check of §3.9 on `ℙ¹` with one and with two points removed, read Tate 1968 at both locators, opened JacobianChallenge §B.2 on `main` and the two Tau Ceti declarations at the pin, and reran the dependency check, the section check and the elaboration. The mathematics holds as written: accepted, with two small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The JacobianChallenge entry of the supplier contracts and Layer 3's Dependencies do not record that §3.9 uses JacobianChallenge §B.2

A reader who plans Layer 3 from these two lists does not see that it now waits on JacobianChallenge §B.2. The contract (in `## Exact supplier contracts`, line 11079) lists Layers C–F and says that "the objects of its Layers A–B … are consumed from Tau Ceti"; Layer 3's Dependencies (line 7495) name "JacobianChallenge Layers C–F (§§3.6–3.8)". The *Needs:* line of §3.9 (line 7461) cites JacobianChallenge §B.2 itself (the trace as a sum of residues, the residue theorem, `serreDuality_exists_trace`), together with `TauCeti.finsum_repartitionDualComponent_eq_zero` and `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`.

Would append a sentence to the contract's JacobianChallenge entry, such as "§3.9 uses JacobianChallenge §B.2 (the residue trace, the residue theorem and Serre duality through the trace)", and "JacobianChallenge §B.2 (for §3.9)" at the end of Layer 3's Dependencies.

## C02 — The description names three open pull requests that add a §3.9 to Layer 3; there are four

The description says that TwistedBundlesAndHermitianPencilsPartIV, TwistedBundlesAndHermitianPencilsPartV and DivisorClassesOnSurfacesOverFiniteFieldsPartIII "each add a §3.9 on another subject to the same layer". NeronModelsAndHeightsPartII (#9835) adds a fourth, "§3.9 Picard groups of faithfully flat families", and its head conflicts with this one at the end of Layer 3. The description's own shared-folder order puts it after this pull request, so it is the one that renumbers against this section; the sentence would be complete as "… DivisorClassesOnSurfacesOverFiniteFieldsPartIII and NeronModelsAndHeightsPartII each add a §3.9 …".

## N01 — `## Downstream consumers` does not name AbelianDualityOnToriPartII, which uses §3.9

AbelianDualityOnToriPartII applies §3.9 to `ℙ¹` over `𝔽_p` with `S = {0, ∞}`, `E = O` and `ω₀ = dT/T`. A sentence such as "AbelianDualityOnToriPartII uses §3.9 for residue duality on the torus over `𝔽_p`" would record it.

## N02 — The second Check of §3.9 separates the two signs only when `char k ≠ 2`

The wrong-sign model pairs to `2`, which is `0` in characteristic 2. Would add "(for `char k ≠ 2`)" to that clause.

## Previous findings

The previous review (of this pull request at `0cf6c37`) had no finding. Its remarks:

- C01 (no References entry for Tate 1968): repaired. The head adds "Tate 1968: J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), 149–159, https://doi.org/10.24033/asens.1162; Section 3, Theorem 3 and its Corollary (p. 155), and Section 4, Theorem 5 (p. 158) and its Corollary (p. 159), for §3.9." The DOI resolves to the Numdam copy, and each locator is right (below).
- C02 (contract and Dependencies omit JacobianChallenge §B.2): not repaired; C01 above.
- C03 (colliding §3.9 additions unnamed in the description): repaired for the three named then; a fourth has appeared since (C02 above).
- N01, N02: not repaired; repeated above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `U` affine (§3.1) | `ℙ¹`, `S = {∞}`; `S = ∅` | `U = 𝔸¹` affine; `S = ∅` gives `U = X` proper, not affine | holds; `S ≠ ∅` needed and assumed | none |
| (i) injective, discrete image | `ℙ¹`, `S = {∞}`, `E = O`, `u = 1/t` | `k[t] ∩ u·k[[u]] = H⁰(O(−1)) = 0`; general: `H⁰(E(−nD))` decreasing, finite-dimensional, intersection `0` | holds | none |
| (i) fibre | same | `H⁰ = ker(k[t] → k((u))) = 0`; `H¹ = k((u))/k[t]`; `H^{≥2} = 0` (both affine) | holds, Zariski and étale by §2.10 | none |
| (i) `H¹_c = lim_n H¹(X, E(−nD))` | same, `n = 2, 3` | `k((u))/(k[t] + uⁿk[[u]])` has basis `u, …, u^{n−1}`: dim `n − 1 = h¹(O(−n))`; kernel `∩(G + Lₙ)/G = 0` (`G` closed); `lim¹ Lₙ = coker(V → lim V/Lₙ) = 0` | holds | none |
| route: sequence `0 → E(−nD) → j_*j^*E → ⊕ Ê_x/m_xⁿΛ_x → 0` | `ℙ¹`, `S = {∞}`, `n = 2` | `0 → k[t] → k((u))/u²k[[u]] → H¹(O(−2)) → 0`, cokernel spanned by `u`, dim `1` | holds | none |
| (ii) residue formula | rational point; `x^p = s` on `ℙ¹` over `𝔽_p(s)` | coefficient of `t⁻¹`; inseparable point: `res_P(η) = 1` while `Tr_{κ(P)/k} = 0` (JacobianChallenge §B.2 Check) | holds; "no such formula" true | none |
| (ii) vanishing on `Γ(U, E)` | `ℙ¹`, `S = {∞}`, `a = 1`, `ω = t^m dt` | `t^m dt = −u^{−m−2} du`, residue `0` for `m ≥ 0` | holds | none |
| (ii) bijection onto the full dual | `ℙ¹`, `S = {∞}` | `H¹_c ≅ ∏_m k·u^{m+1}`; `Hom_k(k[t]dt, k) ≅ k^ℕ`; pairing matrix `−δ_{m,m′}` | holds | none |
| (iii) `ℚ/ℤ` form | `k = 𝔽₄`, `V = k`; `V = k^{(I)}` | `Tr(ω) = ω + ω² = 1`; `#Hom_ℤ(𝔽₄, ℚ/ℤ) = 4 = #Hom_k(k, k)`; `Hom_{𝔽_p}(k^{(I)}, 𝔽_p) = ∏_I k` | holds for infinite-dimensional `V` | none |
| (iii) `E = O`, `ω₀` | `𝔾_m` over `𝔽_p`, `ω₀ = dt/t` | `z ↦ z·dt/t` is a bijection `k[t, t⁻¹] → k[t, t⁻¹]dt` | holds | none |
| Check 1 | `m, m′ ≥ 0` | `t^{m−m′−1} dt = −u^{m′−m−1} du`; residue `−1` iff `m = m′` | true | none |
| Check 2 | `a = (1, 0)`, `(1, 1)`, `z = 1` | `1`; `1 − 1 = 0`; wrong sign `2` (`= 0` if `char k = 2`) | true | N02 |
| Check 3 | `k = 𝔽_p`; any `k` | `#k^ℕ = 2^{ℵ₀}` against `#(K^h_∞/k[t]) = ℵ₀`; `K^h` algebraic over `k(t)`, `k((u))` not | true | none |
| Check 4 | `S = ∅`, genus `1`, `E = O` | quotient `0` against `dim H⁰(Ω¹) = 1` | true | none |
| References entry for Tate 1968 | the Numdam text | masthead: Ann. scient. É.N.S., 4e série, tome 1, no 1 (1968), pp. 149–159; Theorem 3 and Corollary on p. 155; Theorem 5 on p. 158, Corollary on p. 159 | true | none |
| placement and id | Layer 3 at the merge base | last unit §3.8, then `### Examples`; 66 insertions, 0 deletions | by the rule | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | JacobianChallenge §B.2 | yes (main) | yes: `tr_{X/k}` as `Σ_x res_x` on repartition classes at closed points of any residue field, the residue theorem, `serreDuality_exists_trace` for every quasi-coherent `F`, the separable-point formula | covers `E(−nD)` and inseparable points |
| 3.9 | §2.6 (own) | yes | yes: vanishing on affines, `R^p f_*` computed on affines | |
| 3.9 | §2.10 (own) | yes | yes: `quasiCoherent_topology_comparison` | |
| 3.9 | §3.1 (own) | yes | yes: `isAffine_or_isProper` | |

- Source locators: 2 of 2 checked against Tate 1968 (Numdam text, lines 256–266 for Section 3, Theorem 3 and Corollary, printed p. 155; lines 343–379 for Section 4, Theorem 5, p. 158, and Corollary, p. 159; the locally free form is stated on p. 158 before Theorem 5). Both locators are also given by JacobianChallenge §B.2 and by AbelianDualityOnToriPartII's README.
- Library declarations opened at the pin: `TauCeti.finsum_repartitionDualComponent_eq_zero` (`TauCeti/FieldTheory/FunctionField/Differential/LocalComponent.lean`; no hypothesis on the constant field) and `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent` (`TauCeti/AlgebraicGeometry/Modules/Differentials/SerreDuality/Quasicoherent.lean`; curve with DVR codimension-one stalks, invertible `Ω`, exact constants, all true of a smooth projective geometrically irreducible curve).
- Duplication by object: nothing on `main`, at the open heads or at the pins states the completed `H¹_c(U, E)` or its duality with `Γ(U, E^∨ ⊗ Ω¹)`. FunctionFieldArithmetic's repartition description of `H¹(X, O(D))` is the finite-level adelic statement for line bundles; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 is the adelic residue character.
- Seeded sample: none of the 15 sampled targets lies in the change or is affected by it; the three own sections §3.9 cites (§§2.6, 2.10, 3.1) were read instead.
- Record: no layer, item or old line removed or changed; `Suggested.lean` untouched. Added lines hold no hidden text, HTML or record line.
- Automatic checks, rerun: `depcheck: 165 roadmaps, 1137 edges, 0 problem(s)`; `sections: 0 finding(s) against 9ba955ae56d7`. `lake env lean` on `Suggested.lean`: exit 0, 66 warnings, all `declaration uses sorry`.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII (the list by results is empty); nothing shared with §3.9. The id §3.9 is also added by #8224, #8268, #8864 and #9835, on other subjects: the second to merge renumbers its addition and its citations (C02).

Source independence: 4 passages compared with 1 source (Tate 1968, Sections 3–4), changed passages only, none shared: clause (i) against the proof of Theorem 3, clause (ii) against the description of the dualizing stalk, the separable residue formula against Theorem 2, the References entry. Largest share: Tate 1968, 2 of 2 locators of the change. Arrangement not compared: no layer added, removed or reordered.

Research link: §3.9 is Tate's residue form of Serre duality (Tate 1968) on an affine curve with completed supports; AbelianDualityOnToriPartII uses it at `p` for its duality over the torus over `𝔽_p`, which serves Ш and Birch–Swinnerton-Dyer over function fields. Rests on the consumer's README and on Tate 1968.

Scope: mainstream mathematics — residue duality on curves is J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. (4) 1 (1968), 149–159; venue verified from the masthead of the Numdam copy. No statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
