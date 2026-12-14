# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `66d1f26`. The change replaces layer citations of `AutomorphicGaloisRepresentationsPartII` by section ids in 6.4, 7.3, 8.2, 10.2, 10.4, 10.5 and the list of results taken from other roadmaps; each of the eight new ids was opened in that supplier (identical on `main` and at this head), carries the title quoted beside it and states what the passage uses, so no statement of this roadmap changes. Accepted, with no finding, two small corrections and no format note. Both corrections were raised in the previous review and the folder has not changed since: one citation gives three titles and two ids, and the description says the conversion to section ids is complete when in this folder it is not. One fact about the goal source, unchanged from `main`, is left for the human reviewers.

## Previous findings

- The previous review had no finding. Its two small corrections are not repaired (the folder is byte for byte the one it read) and are C01 and C02 below.

## C01 — The list of results taken from other roadmaps gives three titles of AutomorphicGaloisRepresentationsPartII and the ids of only two

A reader who follows the ids to find the `ℓ`-adic character of an algebraic Hecke character, which 6.4 (e) uses in standard terms, lands on two sections that do not contain it; on `main` the layer citation "AG2.0" reached all three. In "Results taken from other roadmaps" (line 2464) the change writes "§§AG2.0.6, AG2.0.8" and then three titles: the good-place attachment, the Hodge–Tate multiset, and "The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character". In the supplier these are §AG2.0.8, §AG2.0.6 and §AG2.0.4. 6.4 itself (line 1336) cites §AG2.0.4, so no stated result is affected. Write "§§AG2.0.4, AG2.0.6, AG2.0.8"; the titles would also read more easily in the order of the ids.

## C02 — The description says that a citation naming one section's title now cites that section, but in this folder several still cite the layer

The description states: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this roadmap. In this folder these citations each give one section's title and still cite the layer:

- AG2.2 (Twisting an essentially self-dual form into unitary type), which is §AG2.2.3: lines 2085, 2153, 2172, 2248 and 2467.
- AG2.6 (Polarized admissibility at the coefficient prime), which is §AG2.6.3: lines 1449 and 2155; route (c) of the same section 10.4 cites it as §AG2.6.3 at line 2115.
- AG2.0 (Automorphic specialization of the integral Hecke polynomial), which is §AG2.0.7: lines 2091 and 2151.
- AG2.0 (The Hodge–Tate multiset attached to a weight), which is §AG2.0.6: line 174; lines 2098 and 2152 cite it as §AG2.0.6.
- AG2.6 (Nonselfdual de Rham comparison at `ℓ`), which is §AG2.6.23: line 1338.

A layer citation still reaches its section, so nothing is wrong mathematically; a reader of the description expects the conversion to be complete. Either convert these to the ids given, or add an entry to the description: "GaloisRepresentationsOfUnitaryEigenforms: no layer is divided. Some of its citations of AutomorphicGaloisRepresentationsPartII name a section in place of the layers AG2.0, AG2.3, AG2.5 and AG2.6; others that name a single section's title stay layer citations."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.4 (e), in standard terms: `r_θ` has weight `−n_σ`, by §AG2.0.4 with `a_τ = −n_τ` | `θ` the finite part of `‖·‖`; general `(θ, n)` | Idelic §7.5: `θ(x)=∏τ(x)^{−n_τ}`, so `n=1`. §AG2.0.4: `χ_∞=∏τ^{−a_τ}`, triviality on `E^×` forces `a=−n=−1`; HT `{−1}`, `r=ε_ℓ` | same sign convention on both sides | none |
| 10.4 (c): weights at `Φ_v` and the other embedding, by §AG2.0.6 with `a=−w₀λ` | `n=2`, `λ=(3,1)`; `λ=(0,0)` | README `{i−1−λ_i}={−3,0}`; §AG2.0.6 with `a=(−1,−3)`: `{0,−3}`. Other embedding: `{4,1}` both sides. `λ=0`: `{0,1}`, `{1,0}` | agree | none |
| 10.4 (c) at split `w∣ℓ`: §AG2.6.3 (Iwahori case) with §AG2.5.1 | `n=1`, `χ` unramified, `χ(ϖ)=2` | §AG2.0.7: `P_w=X−q^0·2=X−2`; `rec(χ)(Frob_geom)=2`. Spherical gives an Iwahori-fixed vector, so the Iwahori clause applies | §AG2.6.3 states the Frobenius-semisimple WD comparison there | none |
| 7.3 and 10.4 (b): blocks from §AG2.3.1 | polarized cuspidal block; `n=1` | §AG2.3.1: conjugate self-dual case, polarized by twisting and untwisting (§AG2.2.3); `n=1` by class field theory, stated there | covers the use | none |
| 8.2 and 10.5 (a) away from `ℓ`: §AG2.5.3 | `n=1`, `χ` conjugate self-dual, `v∤ℓ` | WD is `χ_v∘Art⁻¹` with `N=0`; `rec^T(χ)=rec(χ)` as `(1−n)/2=0`. Hypothesis CSD reached by the twist of AG2.2, cited beside it | covers the use, `N` included | none |
| 10.4 (c), 10.5 (a): temperedness, §AG2.5.12 | CSD twist of `π_i` by a unitary character; `n=1` | unitary twist keeps temperedness; `n=1` treated separately in §AG2.5.12 | covers the use | none |
| 10.2: `IsAttached` (§AG2.0.8) gives attachment in the sense of 1.5 | direction of `ι` | §AG2.0.8: `ι det(X−r(Frob^geom))=P_v` outside a finite set, `ι: ℚ̄_ℓ≅ℂ`; README: the same at places of prime norm, for the inverse `ι` | stronger implies weaker; directions agree | none |
| List of results taken, line 2464 (C01) | three titles against two ids | titles are §AG2.0.8, §AG2.0.6, §AG2.0.4 (supplier headings); ids given §§AG2.0.6, AG2.0.8 | §AG2.0.4 missing | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: local identity at `v∤ℓ`, `HT_τ={a_{ι∘τ}}` | changed id; read |
| 6.4 (in standard terms) | AutomorphicGaloisRepresentationsPartII AG2.6 (Nonselfdual de Rham comparison), §AG2.6.23 | yes | yes: its `n=1` branch is unconditional, de Rham with `N=0` and WD `χ_v` | layer id (C02); read |
| 6.4 | IdelicReciprocityCountsAndCyclotomicClassGroups §§2.1, 7.5, 9.1 | yes | §7.5 read: the definition of `(θ, n)` used; §§2.1, 9.1 headings as cited | unchanged citation |
| 6.4 | CrystallineRepresentationsAndKisinModules §§4.4, 4.5 | yes | headings as cited (Characters trivial on inertia near `1`; Twists by characters) | supplier not edited; unchanged citation |
| 6.4 | ArithmeticGaloisRepresentations §5.1 | yes | heading "Density of Frobenius elements" | unchanged citation |
| 7.3 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.5.1 | yes | yes | changed ids; read |
| 7.3 (in standard terms) | AutomorphicGaloisRepresentationsPartII AG2.6 (Polarized admissibility), §AG2.6.3 | yes | yes | layer id (C02); read |
| 7.3 | IdelicReciprocityCountsAndCyclotomicClassGroups §§8.5, 9.1 | yes | headings as cited | unchanged citation |
| 8.2 (in standard terms) | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes: full WD compatibility at `v∤ℓ`, CSD | changed id; read |
| 8.2 (in standard terms) | BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 | yes | heading as cited | unchanged citation |
| 8.2 | IdelicReciprocityCountsAndCyclotomicClassGroups §2.1 | yes | yes: §2.1 read, the local Artin map `Art_A` at a place, geometric normalisation (uniformiser to inverse arithmetic Frobenius) | unchanged citation |
| 8.2 | IntegralRepresentationsOfGeneralLinearGroups §§6.1, 6.5, 6.6, 6.7 | yes | §6.1 (c) read: `ξ_θ(t) = ∏ θ_i(t_i)·|t_i|^{N−1−i}`, exponents, Iwahori eigenvectors; §§6.5–6.7 headings as cited (Satake's formula; sorting exponents; spherical vectors) | supplier not edited; unchanged citation |
| 10.2 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: `IsAttached` | changed id; read |
| 10.4 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes | heading as cited | unchanged citation |
| 10.4 | AutomorphicFormsOnReductiveGroups §7.5 | yes | heading as cited | unchanged citation |
| 10.4 | EndoscopicTransferAndUnitaryTraceComparison §6.29, §10.26, §10.30 | yes | headings as cited | unchanged citation |
| 10.4 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes | heading as cited | unchanged citation |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.0 (integral Hecke polynomial), §AG2.0.7 | yes | yes: `P_v=∏(X−q^{(n−1)/2}α_j)` | layer id (C02); read |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.6 | yes | yes | changed id; read |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.2 (twisting), §AG2.2.3 | yes | yes | layer id (C02); read |
| 10.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.5.1, §AG2.5.12 | yes | yes | changed ids; read |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.6 (polarized admissibility), §AG2.6.3 | yes | yes | layer id in *Needs:*, section id in the route |
| 10.4 | AutomorphicSpectralTheory §4.14a, §7.0b | yes | headings as cited | unchanged citation |
| 10.4 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | heading as cited | unchanged citation |
| 10.4 | PotentialAutomorphyInfrastructurePartII §3.6 | yes | heading as cited | unchanged citation |
| 10.5 | IntegralRepresentationsOfGeneralLinearGroups §§4.4, 6.1, 6.2, 6.6 | yes | headings as cited | unchanged citation |
| 10.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.4, 2.1 | yes | headings as cited | unchanged citation |
| 10.5 | SmoothRepresentationsOfLocalGroups §SR.2.2, §SR.3.3 | yes | headings as cited | unchanged citation |
| 10.5 | EndoscopicTransferAndUnitaryTraceComparison §6.29, §10.26, §10.30 | yes | headings as cited | unchanged citation |
| 10.5 | AutomorphicSpectralTheory §4.14a, §7.0b; AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | headings as cited | unchanged citation |
| 10.5 | AutomorphicGaloisRepresentationsPartII AG2.2 (twisting), §AG2.2.3 | yes | yes | layer id (C02); read |
| 10.5 | AutomorphicGaloisRepresentationsPartII §AG2.5.3, §AG2.5.12 | yes | yes | changed ids; read |
| 10.5 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §§14.1, 15.1, 16.1 | yes | headings as cited | unchanged citation |

For the rows marked "headings as cited" the section was found at this head under the title the README quotes; the statements there were not read again this round, since the change touches neither the citation nor the use made of it.

- Source locators checked against the text: 0. The 20 changed lines cite another roadmap only. Of the sampled targets, 6.4 and 7.3 contain changed lines, which are the roadmap citations resolved above; the others (1.6, 3.2, 3.3, 4.4, 4.5, 5.2, 6.1, 6.2, 6.3, 8.3, 8.4, 10.3, 10.7) lie in text the change neither touches nor affects. The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 11 sections of AutomorphicGaloisRepresentationsPartII read in full (§§AG2.0.4, AG2.0.6, AG2.0.7, AG2.0.8, AG2.2.3, AG2.3.1, AG2.5.1, AG2.5.3, AG2.5.12, AG2.6.3, AG2.6.23), that README being identical on `main` and here; IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 read; 27 further supplier headings found with the cited titles.
- Record against the merge base: no layer, heading, item or Lean declaration added, removed or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no output, exit 0. It declares nothing; its docstring names each headline (7.3; 8.2 and 8.4; 5.9 with 5.10 and 5.11; 9.1) as not statable at the pins with the missing carriers, so the one-tactic probe and the `#check @name` comparison had nothing to act on.
- Automatic checks: all passed. Library declarations opened: 0 (the change names none).
- Changes outside the folder: none beyond the folders that are the pull request's own; the ShortGRH family index files are unchanged against `main`. The description's count of 87 changed READMEs matches the diff against `main`.
- Overlap: no open pull request changes this roadmap, drops an id it cites, or adds an id it adds. Ownership against open pull requests: the change introduces no object, so there was nothing to search for.

Overlap check: read CongruencesOfTwistedThetaLifts, IdelicReciprocityCountsAndCyclotomicClassGroups, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared. The first consumes this roadmap, the second supplies it, the third owns the standard-theory representations that Layer 10 compares with.

Source independence: 20 passages compared (changed passages only) with 0 sources, none shared: every changed line is a citation of another roadmap by id and title and carries no source wording. The arrangement was not compared, since the change adds, removes and reorders no layer; the source with the largest share of locators was not recounted for the same reason.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups and compares them (Layer 10) with the standard theory of Chenevier–Harris (2013), Labesse (2011), Barnet-Lamb–Gee–Geraghty–Taylor (2014) and Caraiani, as cited in the Origins of 6.4, 7.3 and in the supplier sections read. Rests on the README.

## Not verifiable

- The Origin locators of the sampled sections 6.4 and 7.3 (Chenevier–Harris Theorem 3.2.3, Labesse Corollary 5.3, BLGGT Theorem 2.1.1) were not opened: they stand in untouched text that the change does not affect, and no source text is recorded for this roadmap in the worker's cache.

## Source issues

- none

## For the human reviewers

- Scope: the README's goal source `[ShortProof]` is a public Lean repository (References, first entry) for a proof of the Riemann hypothesis for Dirichlet `L`-functions, not a refereed publication. This is so on `main`; the change does not touch it.
