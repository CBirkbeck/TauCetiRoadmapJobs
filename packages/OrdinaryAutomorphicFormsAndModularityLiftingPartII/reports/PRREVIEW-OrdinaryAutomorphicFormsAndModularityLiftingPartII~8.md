# Review of OrdinaryAutomorphicFormsAndModularityLiftingPartII (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `e08abbd`. Five README lines now cite AutomorphicGaloisRepresentationsPartII by section (§AG2.2.3, §AG2.3.1, §AG2.3.13, §AG2.5.3, §AG2.5.12) where they cited layers; each section exists on main and states what 2.3, the Scope list and the supplier contracts use, at every prime including 2. This repairs the previous review's C01 and C02. The other changed files, `PROGRESS.md` and `STATUS.md`, are main's generated files brought in by the merge. No finding; one small correction, carried from the previous review (the nine supplier gaps inherited from main), not blocking; no format note. Nothing is left for a human to decide.

## C01 — Untouched text: nine supplier contracts in `## Exact supplier contracts` of the README are still stated as gaps

The contracts "What … must provide (gap:…)" in `## Exact supplier contracts`, and the *Needs:* lines that cite them (for example 3.2 at line 254 and 3.4 at line 284), state nine requirements that no supplier section states. They are inherited from main and this change does not touch them. The repair, for a separate pull request, is to state each as a new section at the end of the supplier layer named here and cite that section:

- dyadic-flag-ring-dimension and dyadic-flag-ring-special-fibre: LocalGaloisDeformationRings, the layer holding §6.24;
- gsp4-semisimple-taylor-wiles-places: LocalGaloisDeformationRings, the layer holding §2.17;
- two-adic-polarized-presentation: GlobalGaloisDeformations, the layer holding §8.4;
- inertial-types-and-block-levels: SmoothRepresentationsOfLocalGroups, the layer holding §SR.3.2;
- gsp4-galois-representations-totally-real: AutomorphicGaloisRepresentationsPartII, after its GSp₄ construction and normalization;
- hilbert-siegel-hida-module-free, hilbert-siegel-taylor-wiles-coinvariants and hilbert-siegel-ordinary-classicality: AutomorphicBundles Layer 12.

A statement special to this roadmap would be stated here instead.

## Previous findings

The previous review (at `e08abbd`) had no finding; its three small corrections:

- C01 — repaired: the Scope bullet (line 694) now reads "§§AG2.2.3 (…), AG2.3.1 (…), AG2.3.13 (*The polarization sign of the constructed system*), AG2.5.3 (…) and AG2.5.12 (…)".
- C02 — repaired: the citations naming one section's title now name it (§AG2.2.3 and §AG2.5.3 at line 188; "§AG2.2.3, §AG2.3.1 (…), §AG2.3.13 (…) for (ii′), §AG2.5.3" at line 198; §AG2.5.3 and §AG2.5.12 at lines 766–767).
- C03 — not repaired: the nine "must provide (gap:…)" contracts stand as on main; raised again as C01 above.

## Verified sound

| Statement | Instances tried | Computed value | Required or competing value | Result / change |
|---|---|---|---|---|
| 2.3 route: twist via §AG2.2.3 (changed citation) | polarized pair (π, χ), ψψ^c = χ∘N; n = 1 | §AG2.2.3: π ⊗ ψ⁻¹∘det conjugate self-dual, r = r₀ ⊗ r(ψ); no condition on ℓ | 2.3 needs essentially CSD twists of σ_i at ℓ = 2 | Agrees |
| 2.3(i),(iv) via §AG2.5.3 (changed citation) | n = 1, 2; ℓ = 2, v ∤ 2 | §AG2.5.3: "every prime ℓ", twist `|det|^{(1−n)/2}`: n = 1 exponent 0, n = 2 exponent −1/2; CM L, RACSDC | Contract line 767: rec(π_w ⊗ `|det|^{(1−n)/2}`), every p incl. 2: 0 and −1/2 | Agrees |
| 2.3(ii′) via §AG2.3.13 (citation form changed in *Needs:*) | n = 1, 2, 3 at complex conjugation c | µ = ε^{1−n}δ^n: µ(c) = −1, −1, −1 | Competing ε^{1−n}δ^{n+1}: +1, +1, +1; §AG2.3.13 states totally odd | Agrees |
| Contract line 767: temperedness via §AG2.5.12 (changed) | n = 1 vs n ≥ 2 | §AG2.5.12: all finite places; n ≥ 2 by Corollary 5.9, n = 1 by class field theory | README: π_w tempered, RACSDC, every n | Agrees |
| Scope bullet line 694 (changed) | sections of AG2.2, AG2.3, AG2.5 named in changed lines 188, 198, 766, 767 | 5 (AG2.2.3, AG2.3.1, AG2.3.13, AG2.5.3, AG2.5.12) | 5 listed in the bullet | Agrees; previous C01 repaired |
| Description sentence on single-section citations vs README | remaining layer-form AG2 citations that carry one section's title | 0 (lines 206, 254, 268, 270, 276, 284, 312, 321, 329 name layers without a title) | Description: 0 unless an entry says so | Agrees; previous C02 repaired |

The rows of the previous review for untouched statements stand as in the previous review, of `e08abbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.2.3 | yes (main; that folder is unchanged by this pull request) | yes: twist of a polarized pair into conjugate self-dual type and back, attachment preserved | route line 188, *Needs:* line 198 |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes: any CM F, any prime ℓ, semisimple r attached at good places | unchanged since the previous review |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: sign +1, totally odd multiplier `ε_ℓ^{1−n}r(χ)`, no restriction on ℓ | route and *Needs:* |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes: CM field, RACSDC, every ℓ, v ∤ ℓ, full Weil–Deligne compatibility with `|det|^{(1−n)/2}` | route and *Needs:* |
| 2.3 | AutomorphicFormsOnReductiveGroups §7.5; PotentialAutomorphyInfrastructurePartII §§0.2, 3.5; PotentialAutomorphyInfrastructure §3.44; ArithmeticGaloisRepresentations §7.4 | yes | yes, as resolved in the previous review; the text citing them is unchanged | lines 188, 198 |
| Scope, contracts | AutomorphicGaloisRepresentationsPartII §§AG2.2.3, AG2.3.1, AG2.3.13, AG2.5.3, AG2.5.12 | yes | yes: §AG2.5.12 states temperedness at all finite places for regular algebraic conjugate self-dual cuspidal π | lines 694, 766, 767 |

- Source locators checked against the text: 2, in the changed route paragraph of 2.3 (Tho17 Lemma 2.2, Tho17 line 199; Ger19 Proposition 2.7.2, Ger19 line 1065). No target of the seeded sample lies in a changed passage (the changed lines are in 2.3, the Scope list and the supplier contracts).
- Cross-roadmap citations resolved: 5 sections of AutomorphicGaloisRepresentationsPartII opened on main (headings at its README lines 1302, 1371, 1581, 1872, 2027), each with its statement read.
- Library declarations: none touched; `Suggested.lean` is unchanged with 0 declarations, so no binder check and no one-tactic probe applies.
- Elaboration: `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 37 roadmaps, 154 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; inherited gaps: 9 (C01). Against main the folder differs in `README.md` only (6 lines each way); `PROGRESS.md` and `STATUS.md` equal main's.
- Pull-request text: title and prose (read from the live description) compared with this folder's change; no sentence contradicted. No heading, layer or Lean declaration removed or added.
- Overlaps: no dropped id, no second copy; the other open pull request changing this roadmap (#5417) merges cleanly and is named in the description's merge-order block.

Overlap check: read PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensionsPartII, AbelianSurfacesModularity and GlobalGaloisDeformations (as in the previous review; the change adds no object); nothing newly shared. Galois representations of constituents of algebraic modular forms: PotentialAutomorphyInfrastructurePartII §3.6 owns l odd, this roadmap's 2.3 owns l = 2 and cites §3.6; the polarization sign is owned by AutomorphicGaloisRepresentationsPartII §AG2.3.13 and cited.

Source independence: changed passages only; 5 changed lines compared with 2 sources (Tho17 Lemma 2.2; Ger19 Proposition 2.7.2), none shared: the changed words are section ids and titles of a Tau Ceti roadmap. Largest share of locators: BCGP25. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layers 1–4 build the dyadic ordinary finiteness and reduced R = T theorem (BCGP25 Theorem 5.7.14), extending Geraghty (2019) and Thorne (2017) to p = 2; Layers 5–6 the ordinary GSp₄ R = T theorem (BCGP25 Theorem 6.3.4); both feed the modularity of abelian surfaces of Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's Summary.

## Not verifiable

- none for the changed passages.

## Source issues

- none

## For the human reviewers

- none
