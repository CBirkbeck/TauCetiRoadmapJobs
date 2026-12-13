# Review of ModularityAndLanglandsExtensionsPartII (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 69 lines changed since `b9c2d6d`. The one finding of the previous review is repaired: for `p = 2` the reductions of §§9.1 and 12.1 now take `K = F(√−1)`, so the dyadic Taylor–Wiles places split in `K`, and §9.6 carries the detection argument and the counts; I recomputed each step and the supplier sections cited state what is used. No finding remains; there are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: two supplier gaps that `main` already had are still declared

The supplier contracts under GlobalGaloisDeformations (line 2545, used in §12.3) and CompletedCohomologyAndLocalGlobalCompatibility (line 2688, used in §6.9) still describe the tensor Taylor–Wiles prime selection of Newton–Thorne 2026 §4 and the Steinberg-detection inputs of Thorne 2024 only as what a supplier "must provide". No roadmap states them, so an implementer of §§6.9, 12.3 and 12.6 has nothing to cite. In particular the dyadic count that §12.1 (14) now prepares for (`K = F(√−1)`) is carried out nowhere for the tensor case.

The repair is the one this pull request applies elsewhere: state each as a new section at the end of the layer its contract names and cite it, or state it here if it is special to this roadmap (as §§9.5–9.6 do for the symmetric-power case). The text predates this pull request; a separate one may do it.

## C02 — The description's paragraph on this roadmap does not say that the reductions of §§9.1 and 12.1 changed

The paragraph of the description on ModularityAndLanglandsExtensionsPartII says that §§9.5–9.6 choose the Taylor–Wiles primes "from GlobalGaloisDeformations §§5.3–5.4 and 5.6". At this head the roadmap also changes two stated reductions: for `p = 2`, (11) of §9.1 and (14) of §12.1 fix `K = F(√−1)`, which is stronger than what Newton–Thorne ask, and §9.6 newly rests on ArithmeticGaloisRepresentations §4.7 and ArithmeticGaloisDuality §R02.2.2. A reader of the description would not learn that a hypothesis of the set-up differs from the source.

One sentence would do, for instance: "For `p = 2`, reduction (11) of §9.1 and (14) of §12.1 take `K = F(√−1)`, so that the dyadic Taylor–Wiles places of GlobalGaloisDeformations §§5.3–5.4 split in `K`; §9.6 gives the detection argument, with ArithmeticGaloisRepresentations §4.7 and ArithmeticGaloisDuality §R02.2.2."

## N01 — §12.1 (14) says the dyadic count of §12.6 needs `K = F(√−1)`, but the *Needs:* line of §12.6 (line 1437) does not list §12.1; naming it there would let a reader trace the dependence.

## Previous findings

- R01 — repaired: "As `K = F(√−1)` lies in `F_m` (reduction (11) of §9.1), every place of `Q_m` splits in `K`, so `Q_m` is a Taylor–Wiles datum of §9.3 of level `N`" (§9.6), with the detection argument written out. No new problem found.
- C01 (previous) — not repaired: lines 2545 and 2688 still open "What … must provide". Written again as C01.
- N01 (previous) — repaired: lines 278 and 1237 now read "(FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43)".
- N02 (previous) — repaired: the level of the Kummer extension is now `m` (`Q_m`, `F_m`, `F̃_m`, `m > n₀`, `m ≥ N + 2`); `n` is only the symmetric power.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.1 (11), `p = 2`: `F(√−1)/F` is CM, unramified at finite places, `S`-split once `−1` is a square on `S` | odd `v`; `v ∣ 2`; `ℚ_2(√7)` | `−1` a unit at odd `v`; split at `v ∈ S ⊇ S_2`; `−7 ≡ 1 mod 8` so `ℚ_2(√7) = ℚ_2(√−1)`: a totally real step exists | true |
| §9.1: `q_v ≡ 1 mod 4` implies `v` splits in `F(√−1)` | `q_v = 5`; `q_v = 3` | `−1` a square in `𝔽_5` (`2² = 4`); not in `𝔽_3` | true; converse not claimed |
| §9.1 sketch: completions at `S` containing `√−1` compatible with (6)–(10) | `F_v ⊇ ℚ_2(i)` ramified over `ℚ_2` | (8) concerns `π_v`, not `F_v`; (10) already forces arbitrary base change at `p`; PotentialModularityAndCompatibleSystems §2.16 keeps real places real | compatible |
| §9.6 sketch: classes zero on `G_{LF̃_m}` are scalar-valued, inflated from `Gal(F̃_m/F)` | `Gal(L/F) = SL_2(𝔽_{2^a})` simple, `F̃_m/F` soluble | `L ∩ F̃_m = F`; `H¹(SL_2 × A, ad) = Hom(A, ad^{SL_2}) = Hom(A, Z)` as `H¹(SL_2, ad) = 0` | true |
| §9.6 sketch: detection after replacing `σ` by `τσ` | `σ ↦ diag(t, t^{−1})` on `M_2` | eigenvalues `1, 1, t², t^{−2}`; `(σ − 1) ad` = off-diagonal, meets scalars in `0`; `φ(τσ) = φ(τ) + τφ(σ) = φ(τ) + φ(σ)`; span of `φ(G_{LF̃_m})` is `G_F`-stable, contains `Z` | true |
| §9.6 sketch: `Q_m` is a datum of §9.3 of level `N` with the counts of Lemma 2.9 | `m ≥ N + 2`, `m ≥ 2` | `q_v ≡ 1 mod 2^m`, so mod `2^N`; `K ⊂ F(μ_4) ⊂ F_m`; `ℤ/2^{m−2} ↠ ℤ/2^N`; order of `t²` is `2^a − 1 ≥ 2n − 1 ≥ n` | true |
| §9.6 sketch: `g = 2q + 1`, `γ = 2 − |S ∪ S_∞| + q` | supplier's (1), (3), (5), (7) | `2 + 2q − 1 = 2q + 1`; `t = 2 − |S| + |Q|` with `S ∋ ∞` | agrees with the statement |
| §9.6 new Check: `F = ℚ(√5, √21)`, `K = F(√−3)` | places above `2`, `3`, `7` | `F_v = ℚ_2(√5) = ℚ_4 ∋ √−3` (split); `K = F(√−7)`, so unramified above `3` and `7`; `ℚ_4(√−1)`, `ℚ_4(√2)`, `ℚ_4(√−2)` ramified, so `K ⊄ F_m`; residual `≥ 3`, tangent `≥ 3 + 2q − 1 = 2q + 2 > 2q + 1` | true; `4 ∣ [F : ℚ]` holds |
| §9.6 new Check: `χ_K · 1` is a non-zero class | coboundary `gA − A = χ_K(g)` | `A` mod `Z` invariant, so `A ∈ Z`, so `χ_K = 0` | true |
| §12.1 (14), `p = 2`: `K = F(√−1)` compatible with (15)–(16) | base change `E/F` | `KE = E(√−1)`; `X`, `Y` obtained by composing with norms; `K(ζ_{2^∞}) = F(ζ_{2^∞})` | compatible |
| Title: "Close 54 declared supplier gaps" | items of the description | `35 + 2 + 4 + 6 + 4 + 1 + 2 = 54` | agrees |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | ModularityAndLanglandsExtensions §§0.2, 1.7 | yes, `main` | yes | §0.2: automorphy of `ρ` as `r_{π,ι}` for RAESDC or RAECSDC `π`; §1.7: the sandwich condition with `#k = p^a > max(5, 2n − 1)` |
| §9.1 | PotentialAutomorphyInfrastructurePartII Layer 0 ("Soluble base change and descent of polarized automorphy") | yes, `main`, as §0.9 | yes | automorphy of `(r, µ)` equivalent to that of its restriction to soluble `M`, `r|G_M` irreducible |
| §9.1 | PotentialAutomorphyInfrastructure §2.5 | yes, `main` | yes | cyclic extensions of prescribed degree, split at `S`, disjoint from an avoidance field, CM when `F` is |
| §9.1 | PotentialModularityAndCompatibleSystems §2.16 | yes, `main` | yes | prescribed soluble local extensions at a finite set, real places kept real; used for the completions containing `√−1` |
| §9.1 | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes, `main` | yes | prime-degree cyclic base change matches the local maps at every place |
| §9.2 | PotentialAutomorphyInfrastructurePartII Layer 9 ("Semistable conjugate self-dual pseudodeformation rings") | yes, `main`, as §9.4 | yes | `R^{[a,b]}_{D̄,S}` with its universal property; the generator bound `g₀(S, D̄, q)` |
| §9.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.20, R07.4.43 | yes; §R07.4.20 on `main`, §R07.4.43 at this head | yes | weights `{0, 1}` crystalline lattices from `p`-divisible groups, every `p`; finite flat torsion representations as their quotients |
| §9.2 | LocalGaloisDeformationRings §8.14 | yes, `main` and this head | yes | torsion semistable weight-two objects form a stable condition, closed under subobjects, quotients, sums |
| §9.2 | ArithmeticGaloisRepresentations §7.1 | yes, `main` | yes | quotient symmetric power `Sym[A]^d M`, no `d!` inverted |
| §9.2 | PadicHodgeTheory §§3.1–3.2 | yes, `main` | yes | admissibility preserved by symmetric and tensor powers; weights add under tensor |
| §9.6 | GL2ModularityLifting §§6.1, 6.6, 6.7 | yes, `main` | yes | dyadic patching data, free determinant torus action, torsor structure; items unchanged, as in the previous review |
| §9.6 | GlobalGaloisDeformations §§4.6, 4.11, 5.3–5.4 | yes, `main` | yes | §§5.3–5.4: `F_n`, `F̃_n`, `n₀`; (1)–(7): places split in `F̃_n`, residual `2`, `2|Q| + 1` generators, `G_n/2^{n−2}`; §§4.6, 4.11 unchanged |
| §9.6 | DeformationAndDerivedPatchingAlgebra §§5.2–5.4 | yes, at this head | yes | finite decorated data, diagonal extraction, limit actions; unchanged item |
| §9.6 | ArithmeticGaloisRepresentations §4.7 | yes, `main` | yes | "Characteristic two": submodules `0, Z, Ad⁰, Ad`; `H⁰(Ad/Z) = 0 = H¹(Ad)`; coefficients `F ⊇ F_0`, `r ≥ 2` |
| §9.6 | ArithmeticGaloisDuality §§R02.2.2, R02.3.5 | yes, `main` | yes | §R02.2.2: inflation–restriction; §R02.3.5 (Kummer fields) unchanged |
| §9.6 | §9.1 (this roadmap) | yes | yes | reduction (11) |
| §12.1 | PotentialAutomorphyInfrastructurePartII Layer 0 ("Soluble base change and descent of polarized automorphy"; "Algebraic characters with prescribed conjugate norm and local behaviour") | yes, `main`, as §§0.9, 0.11 | yes | soluble descent as for §9.1; `θ` with `θθ^c = χ` and prescribed inertial restrictions, for `X`, `Y` of (15) |
| §12.1 | PotentialAutomorphyInfrastructure §2.5 | yes, `main` | yes | as for §9.1 |
| §12.1 | PotentialModularityAndCompatibleSystems §2.16 | yes, `main` | yes | as for §9.1, with the completions at `S` containing `√−1` |
| §12.1 | GL2ModularityLifting Layer 2 | yes, `main` | yes | auxiliary levels at Taylor–Wiles places; unchanged item, named on the *Needs:* line only |
| §12.2 | LocalGaloisDeformationRings §§8.12, 8.14 | yes, `main` and this head | yes | §8.12: the semistable quotients at `p` after the soluble base change; §8.14: the stable torsion-semistable condition |
| §12.2 | PotentialAutomorphyInfrastructurePartII Layer 9 ("Semistable conjugate self-dual pseudodeformation rings") | yes, `main`, as §9.4 | yes | as for §9.2 |
| §12.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.20, R07.4.43 | yes, as for §9.2 | yes | as for §9.2 |
| §12.2 | PadicHodgeTheory §§3.1–3.2 | yes, `main` | yes | tensor products of admissible representations; weights are the pairwise sums |
| Layer 9 Dependencies; supplier contracts | ArithmeticGaloisRepresentations §4.7 | yes, `main` | yes | names only what §9.6 uses |

- Source locators read at the text: nt21b reductions (6)–(11), printed p. 6 (`nt21b` lines 242–255); Lemma 2.9 and its proof, pp. 18–19 (lines 860–876); nt26 reductions (10)–(16), pp. 26–27 (`nt26` lines 1218–1247).
- Of the 15 seeded targets, 9.1 lies in the change (read as above); 9.7, 12.3, 12.4 and 12.5 depend on changed text only through §§9.6 and 12.1 and are unchanged; the others are untouched.
- Cross-roadmap citations resolved: the 24 rows above, one per section and supplier, each opened on `main` or at this head.
- Dependency check: `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean` (unchanged since `b9c2d6d`): exit 0; the only warnings are `declaration uses sorry` at lines 103 and 123. Four signatures, none lost a binder.
- Automatic checks: all passed; the two inherited gaps are C01.
- Record: no heading, layer or Lean declaration removed or added against the merge base; changes outside the pull request's own 24 folders: none.
- Overlaps: no cited id is dropped or defined only by an open revision; the other pull requests touching this pull request's folders conflict in another folder only; the id three pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3; the second to merge renumbers its addition and its citations) is not cited here.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the objects the change touches (dyadic Taylor–Wiles sets, the characteristic-two adjoint module, the choice of the CM field) are owned by GlobalGaloisDeformations §§5.3–5.4 and ArithmeticGaloisRepresentations §4.7 and stated in none of the three; the reductions of §§9.1 and 12.1 are this roadmap's own; nothing shared.

Source independence: changed passages only. 4 passages (the additions to §§9.1, 9.6 and 12.1 and the new Check of §9.6) compared with 2 sources (nt21b pp. 6, 18–19; nt26 pp. 26–27), none shared beyond formulas; largest share nt26, as on `main`; no layer is added, removed or reordered, so the contents were not compared again.

Research link: §§9.5–9.7 are Lemmas 2.7, 2.9 and Propositions 2.6, 2.8 of Newton–Thorne (2021, part II), the patching behind their symmetric power functoriality for holomorphic modular forms, extended to Hilbert modular forms by Newton–Thorne (2026), which Layers 13–14 state. Rests on nt21b and nt26 as read.

## Not verifiable

- The description beyond the point where its quotation is cut (after the table of declarations that are not closed): not read, so C02 concerns the paragraph on this roadmap only.
- kw09 Lemma 5.10: settled as uncertified; the dyadic construction was read only as GlobalGaloisDeformations §§5.3–5.4 restates it.
- The dyadic count of the tensor case (nt26 Proposition 4.9): no roadmap states its prime selection (C01), so it was not recomputed.

## Source issues

- **Gap** in nt21b at the proof of Lemma 2.9, printed p. 19: the source says the lemma is contained in Khare–Wintenberger's dyadic lemma up to the stronger eigenvalue condition; it should also treat the scalar class of `K/F`, undetected at places split in `K` unless `K ⊂ F(μ_{2^∞})`; affects the proof.

## For the human reviewers

- none
