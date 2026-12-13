# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `66d1f26`. The change replaces layer citations of `AutomorphicGaloisRepresentationsPartII` with section ids in 6.4, 7.3, 8.2, 10.2, 10.4, 10.5 and the list of results taken from other roadmaps; each new id exists in that supplier, which is the same on `main` and at this head, carries the title quoted beside it, and states what the passage uses, so no statement of this roadmap changes. Accepted, with no finding, two small corrections and no format note: one citation names three supplier sections but gives only two ids, and the description says the conversion to section ids is complete when, in this folder, it is not. One fact about the goal source, unchanged from `main`, is left for the human reviewers.

## Previous findings

- The previous report on this folder reviewed another pull request and had no finding, small correction or format note, so there is nothing to repair.

## C01 — The list of results taken from other roadmaps names three sections of AutomorphicGaloisRepresentationsPartII but gives the ids of only two

A reader who follows the ids to find the ℓ-adic character of an algebraic Hecke character, which 6.4 (e) uses in standard terms, finds two sections that do not contain it. On `main` the layer citation "AG2.0" covered all three. In "Results taken from other roadmaps" (line 2464) the change writes "§§AG2.0.6, AG2.0.8" and follows it with three titles: the good-place attachment, the Hodge–Tate multiset, and "The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character". In the supplier these are §AG2.0.8, §AG2.0.6 and §AG2.0.4 (its headings at lines 508, 474 and 433). The titles also run in the opposite order to the ids. 6.4 itself (line 1336) cites §AG2.0.4 correctly, so no stated result is affected. Write "§§AG2.0.4, AG2.0.6, AG2.0.8", and if you like put the titles in the same order.

## C02 — The description says that citations naming a single section now cite that section, but in this folder several still cite the whole layer

The description states: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this folder the following citations each give one section's title but still cite the layer:

- AG2.2 (Twisting an essentially self-dual form into unitary type), which is §AG2.2.3: lines 2085, 2153, 2172, 2248 and 2467, all of them lines this change edits.
- AG2.6 (Polarized admissibility at the coefficient prime), which is §AG2.6.3: lines 1449 and 2155. Route (c) of the same section 10.4 cites it as §AG2.6.3 at line 2115.
- AG2.0 (Automorphic specialization of the integral Hecke polynomial), which is §AG2.0.7: lines 2091 and 2151.
- AG2.0 (The Hodge–Tate multiset), which is §AG2.0.6: line 174. Lines 2098 and 2152 cite it as §AG2.0.6.
- AG2.6 (Nonselfdual de Rham comparison at `ℓ`), which is §AG2.6.23: line 1338.

A layer citation still reaches the section, so nothing is wrong mathematically. The problem is that a reader of the description expects the conversion to be complete. Either convert these citations to the ids given, or say in the description that some layer citations naming a single section remain.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.4 (e), in standard terms: `r_θ` has weight `−n_σ`, via §AG2.0.4 with `a_τ = −n_τ` | `θ` the finite part of `‖·‖` on a CM `E` | IdelicReciprocity §7.5 gives `θ(x)=∏τ(x)^{−1}`, so `n=1`. §AG2.0.4 gives `a=−1`, HT `{−1}` = `ε_ℓ`, weight `−1` | §AG2.0.4 states the local identity and the HT numbers in the same sign convention | none |
| 10.4 (c): the weights at `Φ_v` and at the other embedding, via §AG2.0.6 with `a=−w₀λ` | `n=2`, `λ=(3,1)`; `λ=(0,0)` | §16.1 gives `{−3,0}`; §AG2.0.6 with `a=(−1,−3)` gives `{0,−3}`. Other embedding: README `{4,1}`, §AG2.0.6 with `a=λ` gives `{4,1}`. For `λ=0`: `{0,1}`, `{1,0}` | agree | none |
| 10.4 (c) at split `w∣ℓ`: §AG2.6.3 (Iwahori case) and §AG2.5.1 | `n=1`, `χ` unramified with `χ(ϖ)=2` | `P_w(χ;X)=X−2`. `rec(χ)(Frob_geom)=2`. Spherical implies an Iwahori-fixed vector, so the Iwahori case of §AG2.6.3 applies | §AG2.6.3 states the WD comparison in the Iwahori case, and §AG2.5.1 the unramified case | none |
| 10.4 (b) and 7.3: blocks from §AG2.3.1 | regular algebraic polarized cuspidal block; `n=1` | §AG2.3.1 covers the conjugate self-dual case, and the polarized case by twisting and untwisting. `n=1` comes from class field theory (stated there) | covers the use | none |
| 8.2 and 10.5 (a) away from `ℓ`: §AG2.5.3 | `n=1`, `χ` conjugate self-dual | WD is `χ∘Art⁻¹` with `N=0`, and `rec^T(χ)=rec(χ)`. The hypothesis (CSD) is reached by the twist of AG2.2, which the README cites | covers the use | none |
| 10.4 (c), 10.5 (a): temperedness, §AG2.5.12 | the CSD twist of `π_i` by a unitary character; `n=1` | Twisting by a unitary character keeps temperedness. `n=1` is treated separately in §AG2.5.12 | covers the use | none |
| 10.2: `IsAttached` (§AG2.0.8) implies attachment at almost all places | `ι` against `ι⁻¹` | §AG2.0.8: `ι det = P_v` outside a finite `S`. README: `det = ι(P_w)` at prime norm only, for `ι⁻¹` | the stronger condition implies the weaker; directions agree | none |
| "Results taken" list, line 2464 (C01) | the three titles against the ids | titles are §AG2.0.8, §AG2.0.6 and §AG2.0.4 (headings at 508, 474, 433); ids given are §§AG2.0.6, AG2.0.8 | §AG2.0.4 is missing | C01 |
| 8.2, Origin (sampled): BLGGT, LGC II, Theorem 1.1 | `rec^T(Π_w)` with `N=0` | Thm 1.1: `ıWD^{F-ss} ≺ rec`, equal for Shin-regular weight. With `N=0` on the right, `≺` forces `N=0`, so the two are isomorphic | the source supports "adapted from" | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: the local identity for `v∤ℓ` and HT `{a_{ι∘τ}}` | changed id |
| 6.4 | CrystallineRepresentationsAndKisinModules §§4.4, 4.5 | yes | yes: 4.4 (c) gives potential crystallinity, trivial jumps and `X − ν(s)` killing for a character trivial on inertia near `1`; 4.5 (a)–(c) twists | supplier not edited; unchanged citation |
| 6.4 | IdelicReciprocityCountsAndCyclotomicClassGroups §§2.1, 7.5, 9.1 | yes | yes: 2.1 (b), (c) Artin symbols and norms; 7.5 algebraic Hecke characters; 9.1 (a) the avatar and its restriction, (b) a rank-one eigenform | only change there: one AG2 id in §9.1's comparison paragraph; unchanged citation |
| 7.3 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.5.1 | yes | yes | changed ids |
| 7.3 | IdelicReciprocityCountsAndCyclotomicClassGroups §§8.5, 9.1 | yes | yes: 8.5 (c) shows `θ_{k,j}(μ)` is algebraic and unramified at `w` when `ψ_w = ψ_{w̄} = 1`; 9.1 (a) gives avatars | statements as on main; unchanged citation |
| 8.2 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes: full WD compatibility at `v∤ℓ`, CSD | changed id |
| 8.2 | IdelicReciprocityCountsAndCyclotomicClassGroups §2.1 | yes | yes: 2.1 (b) gives `x` of valuation `k` with `Art_A(x)` the class of `s` whenever `s⁻¹` is a Frobenius for `q_w^k` | text as on main; unchanged citation |
| 8.2 | IntegralRepresentationsOfGeneralLinearGroups §§6.1, 6.5, 6.6, 6.7 | yes | yes: 6.1 (c) defines the torus character `ξ_θ` used in 8.2 and Iwahori eigenvectors; also 6.5 (b) Satake, 6.6 sorting, 6.7 (a) sorted unramified exponents | supplier not edited; unchanged citation |
| 10.2 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: `IsAttached` | changed id |
| 10.4 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes | heading as cited; text as on main | unchanged citation |
| 10.4 | AutomorphicFormsOnReductiveGroups §7.5 | yes | text identical to main | unchanged |
| 10.4 | EndoscopicTransferAndUnitaryTraceComparison §6.29, §10.26, §10.30 | yes | supplier not edited by this pull request | unchanged |
| 10.4 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes | this pull request edits only citation ids there | unchanged citation |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.0 (integral Hecke polynomial) | yes, §AG2.0.7 | yes: `P_v = ∏(X − q^{(n−1)/2}α_j)` | layer id (C02) |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.6 | yes | yes | changed id |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.2 (twisting) | yes, §AG2.2.3 | yes | layer id (C02) |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.5.1, §AG2.5.12 | yes | yes | changed ids |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.6 (polarized admissibility) | yes, §AG2.6.3 | yes | layer id (C02) |
| 10.4 | AutomorphicSpectralTheory §4.14a, §7.0b | yes | supplier not edited | unchanged |
| 10.4 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | supplier not edited | unchanged |
| 10.4 | PotentialAutomorphyInfrastructurePartII §3.6 | yes | this pull request edits only citation ids there | unchanged citation |
| 10.5 | IntegralRepresentationsOfGeneralLinearGroups §§4.4, 6.1, 6.2, 6.6 | yes | supplier not edited | unchanged |
| 10.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.4, 2.1 | yes | text identical to main | unchanged |
| 10.5 | SmoothRepresentationsOfLocalGroups §SR.2.2, §SR.3.3 | yes | supplier not edited | unchanged |
| 10.5 | EndoscopicTransferAndUnitaryTraceComparison §6.29, §10.26, §10.30 | yes | supplier not edited | unchanged |
| 10.5 | AutomorphicSpectralTheory §4.14a, §7.0b; AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | supplier not edited | unchanged |
| 10.5 | AutomorphicGaloisRepresentationsPartII AG2.2 (twisting) | yes, §AG2.2.3 | yes | layer id (C02) |
| 10.5 | AutomorphicGaloisRepresentationsPartII §AG2.5.3, §AG2.5.12 | yes | yes | changed ids |
| 10.5 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §§14.1, 15.1, 16.1 | yes | this pull request edits only citation ids there | unchanged citation |

- Source locators checked against the text: 1, BLGGT, *Local-global compatibility for l = p, II*, Theorem 1.1 (arXiv:1105.2242v1, printed p. 6), for the sampled section 8.2. The changed passages cite no other source. The other sampled targets lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved at this head: the 8 distinct new AutomorphicGaloisRepresentationsPartII ids (§§AG2.0.4, AG2.0.6, AG2.0.8, AG2.3.1, AG2.5.1, AG2.5.3, AG2.5.12, AG2.6.3), with that supplier's headings identical on `main` and here; and 29 distinct supplier sections cited in the *Needs:* lines of 10.2, 10.4 and 10.5, plus the five of 6.4's *Needs:* line that its changed paragraph relies on. All headings exist with the cited titles.
- Supplier sections this pull request edits that this roadmap cites: BaseChangeAndGaloisRepresentationsForUnitaryGroups §§14.1, 14.2, 15.1, 16.1; PotentialAutomorphyInfrastructurePartII §§3.5, 3.6; IdelicReciprocityCountsAndCyclotomicClassGroups §9.1. In each, the only change is a repointed AutomorphicGaloisRepresentationsPartII id, and no statement changes.
- Record against the merge base: no layer, heading, item or Lean declaration added, removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean` (unchanged by this pull request): no output, exit 0. It declares nothing, and its docstring names each headline as not statable at the pins with the missing carrier, so there was nothing for the one-tactic probe or the `#check @name` comparison.
- Library declarations opened: 0.
- Changes outside the folder: none beyond the folders that are the pull request's own. The ShortGRH family index files are unchanged. The description's count of 87 changed READMEs matches the diff against `main`.
- Overlap: no open pull request changes this roadmap or drops an id it cites. CongruencesOfTwistedThetaLifts cites §§2.1, 9.2, 10.2 (b) and 10.4 (b) here, whose ids and statements are unchanged.

Overlap check: read CongruencesOfTwistedThetaLifts, ShortGRH (the family index), BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared. The first consumes this roadmap, the third owns the standard-theory representations that Layer 10 compares with, and the change introduces no object.

Source independence: 21 passages compared (changed passages only, plus the Origin of 8.2 at its locator) with 1 source, none shared: the 20 changed lines are citations of another roadmap and carry no source wording. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups and compares them (Layer 10) with the standard theory: Clozel–Harris–Taylor (2008), Chenevier–Harris (2013), and Barnet-Lamb–Gee–Geraghty–Taylor (2014), Theorem 1.1, which was read here. This rests on the README's references and on that source.

## Not verifiable

- BLGGT, *Local-global compatibility for l = p, II*, published version (2014): not opened. Theorem 1.1 was read in arXiv:1105.2242v1, and whether the published numbering agrees was not confirmed.

## Source issues

- **Misprint** in BLGGT, *Local-global compatibility for l = p, II* (arXiv:1105.2242v1) at §1, printed p. 5: the source writes `n` for the rank `m` (in the shifted weights and in `GL_n`) and lower-case `π` for `Π` in the Hodge–Tate formula; it should be `m` and `Π`; affects nothing.

## For the human reviewers

- Scope: the README's goal source `[ShortProof]` is a public Lean repository (References, first entry) for a proof of the Riemann hypothesis for Dirichlet `L`-functions, not a refereed publication. This is so on `main`, and the change does not touch it.
