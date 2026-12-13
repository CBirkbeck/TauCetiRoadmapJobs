# Review of IgusaVarietiesAndTorsionConcentration (pull request #4629 at 233ef48)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 28 changed lines since `66d1f26`. The 14 rewritten citations all resolve to the right sections: §§AG2.6.12–AG2.6.14 of AutomorphicGaloisRepresentationsPartII (on main, carrying the titles quoted) and AdicCoefficientsAndComparisons §L5.3 (numbered by this pull request). One finding (P2) blocks acceptance. Section 3.0f, one of the lines rewritten, gives the imported Hecke functor as `p₂♮(p₁*A ⊗ S_V)` with 3.0e's perverse kernel. Fargues–Scholze, the supplier and the roadmap's own 3.0h all use the dual kernel `D(S_V)^∨`, and the formula as written is off by `[2δ_μ](δ_μ)`. There is also one small correction on untouched text and one format note, none of them blocking, and nothing is left for a human to decide.

## R01 (P2) — 3.0f states the imported Hecke functor with the perverse Satake kernel in the `♮`-formula, which shifts it by `[2δ_μ](δ_μ)`

An implementer who reads 3.0f literally gets a Hecke transform that disagrees with its supplier and with this roadmap's own normalization in 3.0h. The line rewritten in 3.0f (line 1351) says that §AG2.6.12 supplies "`T_V(A) = p₂♮(p₁*A ⊗ S_V)` … Its kernels `S_V` are 3.0e's". The kernels of 3.0e are the perverse ULA Satake sheaves, normalized by `[δ_μ](δ_μ/2)` (line 1336; its Check at line 1343 gives `Λ[1](1/2)` on `ℙ¹` for `GL₂`). The `♮`-formula needs the solid kernel `D(S_V)^∨` instead:

- Fargues–Scholze define `T_V(A) = p₂♮(p₁*A ⊗ S′_V)`, where `S′_V` comes from `S_V` by `A ↦ D(A)^∨` with Verdier duality relative to `Hck^I_G → [(Div¹)^I/L⁺G]` (§IX.2, p. 311; fs lines 12150–12177).
- §AG2.6.12 does the same (its lines 2537 and 2542). Its Check at line 2576 states that putting the perverse kernel into the `♮`-formula shifts the transform by `2d` and twists it by `d`.
- GeometricSatakeAndFusion §4.25, which 3.0f names in the same sentence, gives the value `D(S_V)^∨` (its line 2176).
- HeckeStacksAndLocalShtukas, citing the same section, writes `S′_V` (its line 597).

Computed for `GL₂`, `μ = (1,0)`, `δ_μ = 1`, on the minuscule fibre `ℙ¹`, using `f♮ = Rf_!(− ⊗ Λ[2](1))`:

- as written: `f♮(Λ[1](1/2)) = RΓ(ℙ¹)[3](3/2)`;
- supplier: `f♮(Λ[−1](−1/2)) = RΓ(ℙ¹)[1](1/2)`, which is the shift 3.0h's Check requires (line 1391).

The contract bullet at line 2362, also rewritten, repeats the formula with `S_V` undefined. The same sentences stand on main, so the slip predates the change of citation, but it lies in the lines this change rewrites and attributes to §AG2.6.12 a formula that section does not state.

Smallest repair:

- In 3.0f, write `T_V(A) = p₂♮(p₁*A ⊗ S′_V)` with `S′_V = D(S_V)^∨` (Verdier duality relative to `Hck^I_G → [(Div¹_E)^I/L⁺G]`, the value of GeometricSatakeAndFusion §4.25), "equivalently `Rp₂!(p₁*A ⊗ S_V)` for `ℓ`-power torsion `Λ`". The sentence "Its kernels `S_V` are 3.0e's" is then true as it stands.
- Make the same change in the bullet at line 2362.

## C01 — Untouched text: README, lines 1269, 1273, 1812, 2303, 2359 and 2364: VectorBundlesAndIsocrystals is cited by ids `VB−1`, `VB1`–`VB4` that it does not have

A reader who looks for "VB3" in VectorBundlesAndIsocrystals finds nothing. That roadmap numbers its layers 0 to 6, both at this head and on main, and no roadmap defines the `VB−n` ids. The contents the contract bullet at line 2364 attaches to them fit the supplier's layers as follows:

- `VB−1` is Layer 0;
- `VB1` is Layer 2;
- `VB2` is Layer 3, and "VB2 classification" is Layer 4;
- `VB3` is Layer 5;
- `VB4` is Layer 6.

Lines 1288 and 1307 already cite the supplier by its layer numbers. Citing by layer number everywhere would fix it, in a separate pull request.

## N01 — 3.0f (line 1351) names a declaration `perfectSatakeFunctor` as GS4's, but no roadmap declares or uses that name

GeometricSatakeAndFusion states the perfect-complex extension as §4.25 without this name, so a reader who searches for the name finds nothing. "GeometricSatakeAndFusion §4.25" would point to the right place. The other names that 3.0e (line 1334) and the contract bullet (line 2361) attribute to GS are untouched text; a search for them in every roadmap on main and at the heads of the open roadmap pull requests gives:

- `satakeCategory`, `heckeConvolution`, `fusionProduct`, `drinfeldFibreRealization` and `normalizedSatakeEquivalence` occur in no other roadmap;
- `chevalleyInvolution` is a Tau Ceti Lie-algebra declaration named in ChevalleyGroups and ReductiveGroups, a different object.

The same change could be made to those lines in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.0f, imported Hecke functor (l.1351) | `GL₂`, `μ=(1,0)`, fibre `ℙ¹` | as written `RΓ(ℙ¹)[3](3/2)`; FS/§AG2.6.12 `RΓ(ℙ¹)[1](1/2)`; 3.0h Check `[1](1/2)` | off by `[2δ_μ](δ_μ)` | R01 |
| 3.0f, unit | `V=𝟙`, `I=∅` and `I={∗}` | kernel is the unit under either kernel, `T=pr*`; identity only for `I=∅` (3.0f Check; §AG2.6.12 Check) | agrees | none |
| 3.0f, adapter categories | VS3.2 l.938, VS3.3 l.982, VS4.2 l.1157, VS4.3 l.1198, VS4.4 l.1235 | VS4.2 gives `D_et(Bun_G^b,Λ)≃D_sm(J_b(E),Λ)`; VS4.3 gives `L_b` and compact generators | agrees | none |
| 3.0g, tower (l.1366) | `GL₁`, `μ=1`; trivial `μ` | §AG2.6.14: nonempty only at `b=π⁻¹`, `K^×/U`; trivial `μ`: `b=1`, `G(K)/U`; 3.0g Checks: `G(E)/K`, nontrivial `b` empty | agrees | none |
| 3.0g, direction | `b∈B(G,μ⁻¹)` versus FS `B(G,μ)` | §AG2.6.14 fixes `B(G,μ⁻¹)` and inverts `μ` against FS §IX.3; 3.0g(1) uses the same dictionary | agrees | none |
| 3.0h, realization (l.1383) | `GL₂`, `μ=(1,0)`; `GL₁` | `d_μ=⟨2ρ,μ⟩`: 1 and 0; shifts `[1](1/2)` and none in §AG2.6.14 and 3.0h Checks | agrees | none |
| 3.0i, prime hypotheses (l.1398) | `GL_n`; `SL₂`, `ℓ=2`; `PGL_ℓ` | `π₀Z(GL_n)=1`, every `ℓ` very good for `GL_n` (fs l.1406); `|π₀Z(SL₂)|=2` excluded; §AG2.6.13 Check: `PGL_ℓ` 1, `SL_ℓ` `μ_ℓ` | agrees | none |
| 3.6a (l.1524) | unramified PEL datum, `E=ℚ_p` | `localShimuraTower` stated in §AG2.6.14 for finite `K/ℚ_p`; `K=ℚ_p` within it | agrees | none |
| 4.6, citation §L5.3 (l.1937) | one branch, `Λ=𝔽_ℓ`, pullback `t↦t^ℓ` | L5.3: `(R^q j_*Λ)_x̄≅⋀^q(Λ(−1)^r)`; degree-`q` generator multiplied by `ℓ^q`; colimit mod `ℓ`: `Λ` in degree 0, zero above | supports 4.6(1) | none |
| 7.9a, unnormalized induction (l.2161) | `GL₂⊃T`, `χ₁⊗χ₂` | `δ_B^{−1/2}(diag(a,b))=|a|^{−1/2}|b|^{1/2}`; at geometric Frobenius multiplier `diag(√q,√q⁻¹)=(2ρ)(√q)^1` | agrees with the formula | none |
| 7.9a, 7.10a, citation §AG2.6.13 | Schur-irreducible object over `𝔽̄_ℓ`; `O_L`-centre | §AG2.6.13 gives `semisimpleParameter` over any algebraically closed field over `ℤ_ℓ[√q]`; centre under `ℓ∤|π₀Z(G)|` | covers both uses | none |
| Contract bullet (l.2362) | ids against titles | §§AG2.6.12–14 ↔ titles at supplier l.2497, 2596, 2675, in order; formula's `S_V` undefined | ids right | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0f | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes, l.2497 (head = main = base) | the functor and its properties yes; not the kernel 3.0f gives it | R01 |
| 3.0f | VStackSheavesAndLisseCategories VS3.2–VS3.4, VS4.2–VS4.4 | yes, l.938, 982, 1034, 1157, 1198; VS4.4 a bold label in VS4.3, l.1235 | yes | ids unchanged by this PR |
| 3.0f | GeometricSatakeAndFusion GS4 (perfect-complex Satake extension) | yes, §4.25 l.2167 | yes; its value is `D(S_V)^∨` | N01 |
| 3.0f | EnhancedDerivedSheaves E0–E5 | yes, layers from l.87 to l.3000 | layer citation | — |
| 3.0f | SmoothRepresentationsOfLocalGroups SR.6 | yes, layer at l.4565 | yes (excursion relations used in 3.0i) | — |
| 3.0g | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes | — |
| 3.0g | EndoscopicTransferAndUnitaryTraceComparison §§12.3–12.9, 12.17 | yes, l.4485, 4633, 4818 | yes | — |
| 3.0g | RelativeFarguesFontaine §7.7 | yes, l.2572 | yes | — |
| 3.0g | PerfectoidSpaces P1–P3 | yes, l.2929, 5381, 7518 | layer citation | — |
| 3.0g | DiamondsAndVStacks D3–D6 | yes, l.3785, 5013, 6109, 7902 | layer citation | — |
| 3.0g | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.6 | yes, l.7934 | layer citation | — |
| 3.0h | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes (`localShimuraCohomology`, `localShimuraHeckeRealization`, shift `d_μ`) | — |
| 3.0h | VStackSheavesAndLisseCategories VS4.2, VS4.4 | yes, l.1157, 1235 | yes (stratum functors) | — |
| 3.0h | SmoothRepresentationsOfLocalGroups SR.0d, SR.1–SR.2 | yes, l.1265, 640, 1506 | yes (derived smooth category, Hecke algebras, compact induction) | — |
| 3.0i | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, l.2596 | yes, same prime hypotheses | — |
| 3.0i | VStackSheavesAndLisseCategories VS4.2 | yes, l.1157 | yes (stratum categories for `Ψ_G^b`) | — |
| 3.0i | SmoothRepresentationsOfLocalGroups SR.1, SR.4, SR.6 (SR.6.1–SR.6.3 in the text) | yes, l.640, 2782, 4565; SR.6.1–SR.6.3 at l.4573, 4660, 4736 | yes (excursion algebra) | — |
| 3.6a | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes, l.2675 | yes (tower for finite `K/ℚ_p`) | — |
| 4.6 | AdicCoefficientsAndComparisons §L5.3 | yes, l.1713, numbered by this PR | yes | — |
| 4.6 | ShimuraCompactifications §§7.3, 7.6 | yes (l.2329, 2401) | yes | — |
| 7.9a | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, l.2596 | yes (`semisimpleParameter` over any algebraically closed field) | — |
| 7.9a | VStackSheavesAndLisseCategories VS4.2 | yes, l.1157 | yes | — |
| 7.9a | ReductiveGroupsPartII RG2.5 | yes, l.6448 | yes (dual group) | — |
| 7.9a | SmoothRepresentationsOfLocalGroups SR.2–SR.6 | yes, layers from l.1506 to l.4565 | yes | — |
| 7.9a | EndoscopicTransferAndUnitaryTraceComparison §§10.3, 10.26–10.32 | yes, l.3550, 4026, 4150 | yes | — |
| 7.10a | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, l.2596 | yes (centre over `O_L`) | — |
| 7.10a | VStackSheavesAndLisseCategories VS4.2–VS4.4, VS5.1 | yes, l.1157, 1198, 1235, 1265 | yes (reflexivity criterion l.1289) | — |
| contract bullet (l.2362) | AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.14 | yes, l.2497, 2596, 2675 | ids and titles right; kernel as in 3.0f | R01 |
| contract bullet (l.2362) | VStackSheavesAndLisseCategories VS3–VS4 | yes | yes | — |

The rows for untouched statements stand as in the earlier reviews.

- **Previous review.** It had no findings. Its format note on 7.9b concerns text this change does not touch and is not repeated.
- **Change against the merge base.** 14 lines change; all are citation rewrites. The README at the merge base and at this head have the same headings, layers and ids (0 removed, 0 retitled, 0 added). The folder's diff against current main is the same 28 lines. AutomorphicGaloisRepresentationsPartII's README is identical at the merge base, this head and main.
- **Source locators checked against the text: 21.**
  - fs (arXiv v1, printed pages): §IV.7 pp.161–164; IX.2.1–IX.2.2 p.312; IX.2.3–IX.2.4 p.313; IX.3.1 p.314; IX.3.2 p.316; IX.4.1 and IX.5.1 p.317; IX.5.2 and IX.5.3 p.319; IX.7.1 p.324; IX.7.2 p.325; IX.7.3 p.328; V.6.2 p.179; VIII.4.1 stated on p.285, inside the cited range.
  - sw-berkeley: 23.1.4 p.217, 23.3.1–23.3.3 pp.218–220, 24.2.5 p.227, 24.3.4 p.230, 24.3.5 p.231.
  - All correct. None of the seeded sample's targets lies in the changed passages.
- **Cross-roadmap citations resolved:** 43 items of the changed *Needs:* lines and the contract bullet, at this head and on main.
- **Library declarations opened:** none. The change names none, and `Suggested.lean` is unchanged and declares nothing, so there is no `#check` comparison and no one-tactic probe.
- **Dependency check:** `depcheck: 35 roadmaps, 176 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Automatic checks, rerun:** all pass, except that the outside-folder check, run without the list of this PR's folders, lists the other 86 READMEs; each is this PR's own and reviewed separately.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives no output and exit 0.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentrationPartII and EndoscopicTransferAndUnitaryTraceComparison for the objects of the change (Hecke functor, spectral centre, local Shimura towers, normal-crossing comparison). The owners are AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.14 and AdicCoefficientsAndComparisons §L5.3; this roadmap and HeckeStacksAndLocalShtukas cite them, and nothing is owned twice. The other open pull request that changes this folder (meta marking) merges cleanly with this one and drops no cited id.

Source independence: changed passages only. 6 changed paragraphs (3.0f, 3.0g, 3.0h, 3.0i, 7.9a, the contract bullet) were compared with 2 sources (fs §§IX.2–IX.5, sw-berkeley Lectures 23–24); nothing is shared beyond notation and the one-way hypothesis of FS IX.5.2. The largest share is csnc, as in the previous review (81 of about 204 locators; 80 citations by key at this head). The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layer 7 states Koshikawa's generic vanishing (2021), which removes hypotheses of Caraiani–Scholze (2017, 2019). It is the input to Caraiani–Newton (2023) for modularity over imaginary quadratic fields and to automorphy lifting over CM fields (Allen et al., 2023). This rests on the README's summary and its sources kos21, cs17, cn23 and acc23.

## Not verifiable

- Koshikawa's locators on the rewritten Source lines of 3.0h, 7.9a and 7.10a were not checked against the text. They are unchanged by the diff and outside the seeded sample.

Automatic checks set aside as false positives: the citation lead that "IntegralHeckeAndGaloisDeterminants Layer 3" (line 2001) resolves nowhere. The line reads "Layer 3a", a layer that exists on main.

## Source issues

- none

## For the human reviewers

- none
