# Review of IgusaVarietiesAndTorsionConcentration (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `66d1f26`. The previous review's one finding is repaired: 3.0f and the supplier-contract bullet now give the imported Hecke functor as `p₂♮(p₁*A ⊗ S′_V)` with the dual kernel `S′_V = D(S_V)^∨`, which agrees with Fargues–Scholze §IX.2, with AutomorphicGaloisRepresentationsPartII §AG2.6.12 and with the shift in 3.0h's Check; the two new source locators and the new citation of GeometricSatakeAndFusion §4.25 were checked and are right, as are the 14 rewritten citations. No finding remains; there are one small correction and one format note, both on untouched text and neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README, lines 1269, 1273, 1812, 2303, 2359 and 2364: VectorBundlesAndIsocrystals is cited by ids `VB−1`, `VB1`–`VB4` that it does not have

A reader who looks for "VB3" in VectorBundlesAndIsocrystals finds nothing: that roadmap numbers its layers 0 to 6, at this head and on main, and no roadmap defines the `VB` ids. By the contents the contract bullet at line 2364 attaches to them, `VB−1` is Layer 0, `VB1` Layer 2, `VB2` Layer 3 (and "VB2 classification" Layer 4), `VB3` Layer 5 and `VB4` Layer 6. Lines 1288 and 1307 already cite the supplier by its layer numbers; citing by layer number everywhere would fix it, in a separate pull request.

## N01 — Untouched text: README, 3.0e (line 1334) and the GeometricSatakeAndFusion contract bullet (line 2361) attribute names to that roadmap which it does not use

`satakeCategory`, `heckeConvolution`, `fusionProduct`, `drinfeldFibreRealization` and `normalizedSatakeEquivalence` occur in no other roadmap, and `chevalleyInvolution` is a Tau Ceti Lie-algebra declaration, a different object, so a reader who searches for them finds nothing. Citing the sections of GeometricSatakeAndFusion instead, as 3.0f now does with §4.25, would fix it in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.0f, imported Hecke functor (l.1351) | `GL₂`, `μ=(1,0)`, `δ_μ=1`, fibre `ℙ¹`, `f♮=Rf!(−⊗Λ[2](1))` | `S_V=Λ[1](1/2)`, `S′_V=Λ[−1](−1/2)`; `f♮S′_V=RΓ(ℙ¹)[1](1/2)`; 3.0h Check requires `[1](1/2)`; §AG2.6.12 Check the same | agrees (was off by `[2](1)`) | none |
| 3.0f, torsion form `Rp₂!(p₁*A⊗S_V)` (l.1351) | same fibre, `Λ=ℤ/ℓ^n` | `Rf!(Λ[1](1/2))=RΓ(ℙ¹)[1](1/2)`, equal to the `♮` side; FS VII.5.2 needs `S_V` ULA of bounded Tor-amplitude, true for finite projective `V` | agrees | none |
| 3.0f, kernel `S′_V` against FS and suppliers | FS §IX.2; §AG2.6.12; GeometricSatakeAndFusion §4.25 | FS: `A↦D(A)^∨` relative to `Hck^I_G→[(Div¹)^I/L⁺G]` (fs l.12152–12177); §AG2.6.12 `S_V^hom=D_rel(S_V^Sat)^∨`; §4.25 value `D(S_V)^∨` | same object in all four | none |
| 3.0f, maps `p₁`, `p₂` | §AG2.6.12 | `p₁=E₁` to `Bun_G`, `p₂=(E₂,(D_i))` to `Bun_G×(Div¹_K)^I`; 3.0f's source and target categories match | agrees | none |
| 3.0f, unit | `V=𝟙`, `I=∅` and `I={∗}` | `D(𝟙)^∨=𝟙`, `T=pr*`; identity only for `I=∅` (3.0f Check; §AG2.6.12 Check) | agrees | none |
| Contract bullet (l.2362) | formula, torsion comparison, ids against titles | `p₂♮(p₁*A⊗S′_V)≅Rp₂!(p₁*A⊗S_V)` is §AG2.6.12's comparison word for word in content; §§AG2.6.12–14 at supplier l.2497, 2596, 2675 | agrees | none |
| 3.0g, tower (l.1366) | `GL₁`, `μ=1`; trivial `μ` | §AG2.6.14: nonempty only at `b=π⁻¹`, `K^×/U`; trivial `μ`: `b=1`, `G(K)/U`; 3.0g Checks the same | agrees | none |
| 3.0h, realization (l.1383) | `GL₂`, `μ=(1,0)`; `GL₁` | `d_μ=⟨2ρ,μ⟩`: 1 and 0; shifts `[1](1/2)` and none on both sides | agrees | none |
| 3.0i, prime hypotheses (l.1398) | `GL_n`; `SL₂`, `ℓ=2` | `π₀Z(GL_n)=1`; `|π₀Z(SL₂)|=2` excluded; FS IX.5.2 (p.319): `ℓ` invertible or very good | agrees | none |
| 3.6a (l.1524), sampled | unramified PEL datum, `E=ℚ_p` | §AG2.6.14 states `localShimuraTower` for finite `K/ℚ_p`; SW Berkeley 24.2.5 p.227, 24.3.4 p.230, 24.3.5 p.231 at sw-berkeley l.8658, 8791, 8802 | agrees | none |
| 4.6, citation §L5.3 (l.1937) | one branch, `Λ=𝔽_ℓ`, pullback `t↦t^ℓ` | `(R^q j_*Λ)_x̄≅⋀^q(Λ(−1)^r)`; degree-`q` generator multiplied by `ℓ^q`; colimit mod `ℓ`: `Λ` in degree 0, zero above | supports 4.6(1) | none |
| 7.9a, unnormalized induction (l.2161) | `GL₂⊃T`, `χ₁⊗χ₂` | `δ_B^{−1/2}(diag(a,b))=|a|^{−1/2}|b|^{1/2}`; Frobenius multiplier `diag(√q,√q⁻¹)` | agrees | none |
| 7.10a (l.2205), sampled | Koshikawa §9; FS V.6.2, IX.5.2, IX.5.3 | Lemma 9.1 p.15: dualizing complex `κ⁻¹[−2d]` on the ordinary stratum (kos21 l.595); V.6.2 p.179 (fs l.6890); IX.5.2, IX.5.3 p.319 (fs l.12454, 12478); zero complex: empty support, zero Ext | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0f | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes, l.2497 (head = main) | yes: `HeckeFunctor` with `S_V^hom=D_rel(S_V^Sat)^∨`, `p₁`, `p₂`, torsion comparison | repaired |
| 3.0f | GeometricSatakeAndFusion §4.25 | yes, l.2167 at this head and on main | yes: perfect-complex extension with value `D(S_V)^∨` | repaired |
| 3.0f | VStackSheavesAndLisseCategories VS3.2–VS3.4, VS4.2–VS4.4 | yes, l.938, 982, 1034, 1157, 1198, 1235 | yes | — |
| 3.0f | EnhancedDerivedSheaves E0–E5 | yes | layer citation | — |
| 3.0f | SmoothRepresentationsOfLocalGroups SR.6 | yes, l.4565 | yes | — |
| 3.0g | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes | — |
| 3.0g | EndoscopicTransferAndUnitaryTraceComparison §§12.3–12.9, 12.17 | yes | yes | — |
| 3.0g | RelativeFarguesFontaine §7.7 | yes | yes | — |
| 3.0g | PerfectoidSpaces P1–P3; DiamondsAndVStacks D3–D6; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.6 | yes | layer citations | — |
| 3.0h | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes (`localShimuraCohomology`, `localShimuraHeckeRealization`, shift `d_μ`) | — |
| 3.0h | VStackSheavesAndLisseCategories VS4.2, VS4.4 | yes | yes | — |
| 3.0h | SmoothRepresentationsOfLocalGroups SR.0d, SR.1–SR.2 | yes | yes | — |
| 3.0i | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, l.2596 | yes, same prime hypotheses | — |
| 3.0i | VStackSheavesAndLisseCategories VS4.2 | yes | yes | — |
| 3.0i | SmoothRepresentationsOfLocalGroups SR.1, SR.4, SR.6 | yes | yes | — |
| 3.6a | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes (tower for finite `K/ℚ_p`) | — |
| 4.6 | AdicCoefficientsAndComparisons §L5.3 | yes, numbered by this pull request | yes | — |
| 4.6 | ShimuraCompactifications §§7.3, 7.6 | yes | yes | — |
| 7.9a | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, l.2596 | yes (`semisimpleParameter` over any algebraically closed field) | — |
| 7.9a | VStackSheavesAndLisseCategories VS4.2; ReductiveGroupsPartII RG2.5; SmoothRepresentationsOfLocalGroups SR.2–SR.6; EndoscopicTransferAndUnitaryTraceComparison §§10.3, 10.26–10.32 | yes | yes | — |
| 7.10a | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, l.2596 | yes (centre over `O_L`) | — |
| 7.10a | VStackSheavesAndLisseCategories VS4.2–VS4.4, VS5.1 | yes | yes (reflexivity criterion) | — |
| contract bullet (l.2362) | AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.14 | yes, l.2497, 2596, 2675 | yes, kernel and comparison as the supplier states them | repaired |

- **Previous review.** R01 (P2), the perverse kernel in the `♮`-formula of 3.0f and of the contract bullet: repaired in both places ("`T_V(A) = p₂♮(p₁*A ⊗ S′_V)` … `S′_V = D(S_V)^∨` is the solid kernel of the perverse Satake sheaf `S_V`"). C01 (untouched `VB` ids): not changed, carried as C01. N01: its part in 3.0f is repaired (the name is replaced by GeometricSatakeAndFusion §4.25); the untouched lines are carried as N01.
- **Change against the merge base.** 14 lines change, all in the README: 12 citation rewrites and the two corrected passages. Headings, layers and ids are the same at the merge base and at this head (0 removed, 0 retitled, 0 added). AutomorphicGaloisRepresentationsPartII's README is identical at this head and on main.
- **Source locators checked against the text: 12.** fs (arXiv v1, printed pages): Proposition VII.5.2 p.259 (new), §IX.2 p.311 with the kernel `D(S_V)^∨` (new), IX.2 formula for `T_V` pp.311–312, V.6.2 p.179, IX.5.2 and IX.5.3 p.319. sw-berkeley: 24.2.5 p.227, 24.3.4 p.230, 24.3.5 p.231. kos21 (arXiv v1): §4 from p.5, §9 pp.14–16, Lemma 9.1 p.15. All correct. Of the seeded sample, 3.6a and 7.10a fall in changed lines and were checked; the other thirteen targets lie in untouched, unaffected text.
- **Cross-roadmap citations resolved:** the 23 rows above (43 items), at this head and on main.
- **Library declarations opened:** none. The change names none; `Suggested.lean` is unchanged and declares nothing (its docstring says no headline is statable at the pins), so there is no `#check` comparison and no one-tactic probe.
- **Dependency check:** `depcheck: 29 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Automatic checks, rerun:** all pass, except that the check that a pull request changes nothing outside the roadmap folder under review, run by hand without the list of this pull request's folders, lists the other 86 READMEs; each is this pull request's own and has its own review. No file outside `TauCetiRoadmap/` changes.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives no output and exit 0.
- **The pull request's text.** The description's entry for this roadmap states the citation rewrites, the corrected kernel in 3.0f and in the supplier contract, and the citation of GeometricSatakeAndFusion §4.25; each agrees with the head.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentrationPartII and EndoscopicTransferAndUnitaryTraceComparison for the objects of the change (Hecke functor and its kernel, spectral centre, local Shimura towers, normal-crossing comparison). The owners are AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.14, GeometricSatakeAndFusion §4.25 and AdicCoefficientsAndComparisons §L5.3; this roadmap and HeckeStacksAndLocalShtukas cite them, and nothing is owned twice. The other open pull request that changes this folder (the marking of core roadmaps) merges cleanly with this one and drops no cited id.

Source independence: changed passages only. 7 changed passages (3.0f statement and Source line, 3.0g, 3.0h, 3.0i, 7.9a, the contract bullet) compared with 3 sources (fs §§VII.5 and IX.2–IX.5, sw-berkeley Lecture 24, kos21 §9); nothing is shared beyond notation and the formula for `T_V`, which can be written in one way only. Largest share csnc, as in the earlier reviews (81 of about 204 locators). The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layer 7 states Koshikawa's generic vanishing (2021), which removes hypotheses of Caraiani–Scholze (2017, 2019). It is the input to Caraiani–Newton (2023) for modularity over imaginary quadratic fields and to automorphy lifting over CM fields (Allen et al., 2023). This rests on the README's summary and its sources kos21, cs17, cn23 and acc23.

## Not verifiable

- none in the changed passages: every locator on a changed line was read at its place.

Automatic checks set aside as false positives: the citation lead that "IntegralHeckeAndGaloisDeterminants Layer 3" (line 2001) resolves nowhere, since the line reads "Layer 3a", a layer that exists on main; and the rule that a pull request changes no file outside the roadmap folder under review (it protects other roadmaps from unreviewed edits), which, run by hand, lists 86 other READMEs: each is one of this pull request's own folders and has a review of its own, so none is a change outside it.

## Source issues

- none

## For the human reviewers

- none
