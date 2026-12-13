# Review of OrdinaryAutomorphicFormsAndModularityLiftingPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The change replaces four citations of layer AG2.3 of AutomorphicGaloisRepresentationsPartII by its sections §AG2.3.1 and §AG2.3.13. Both sections exist on main and state what §§2.3 and 3.3 use from them at ℓ = 2, including the multiplier `ε^{1−n}δ^n_{F/F⁺}`. No layer, item or Lean declaration is removed, and the previous review left no finding open. Accepted with three small corrections and no format notes: the Scope list now leaves out §AG2.3.13; the switch to section ids is incomplete, although the description says it is complete; and nine supplier gaps inherited from main remain in untouched text. Nothing is left for a human to decide.

## C01 — The Scope list of imports now names only §AG2.3.1 from layer AG2.3, so the polarization sign §AG2.3.13 that 2.3(ii′) and 3.3 import is no longer listed there

Before the change, the bullet "Galois representations of conjugate self-dual cuspidal representations at every prime, …" in `## Scope and ownership` (line 694) cited layer AG2.3, which covered both sections that this roadmap uses. After the change it cites only §AG2.3.1. The route of 2.3 (line 188), the *Needs:* of 3.3 (line 270) and the supplier contract (line 766) all import §AG2.3.13 as well. A reader who takes the Scope section as the list of imports misses the input that fixes the multiplier at p = 2. The same edit also leaves the bullet calling a section a layer ("Layers AG2.2 (…), §AG2.3.1 (…) and AG2.5").

One way to fix both: "…: AutomorphicGaloisRepresentationsPartII, Layers AG2.2 (*Twisting an essentially self-dual form into unitary type*) and AG2.5 (…), and §§AG2.3.1 (*Arbitrary regular conjugate-self-dual existence*) and AG2.3.13 (*The polarization sign of the constructed system*)". The bold subject could also mention the polarization sign.

## C02 — The description says that every citation naming a single section's title now names that section, but in this README several such citations are still layer citations

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this README that holds only for the AG2.3 citations. The following still cite a layer while naming a single section by its title:

- "AG2.2, *Twisting an essentially self-dual form into unitary type*" is §AG2.2.3 (lines 188, 694 and 766);
- "AG2.5 (*Caraiani's full away-prime compatibility* …)" is §AG2.5.3 (line 188, and with *Temperedness of regular unitary-type cuspidal forms*, which is §AG2.5.12, at lines 694 and 767);
- the *Needs:* of 2.3 (line 198) still cites "AG2.3 (*Arbitrary regular conjugate-self-dual existence*, and *The polarization sign of the constructed system* for (ii′))", while the route paragraph of the same section, which the change edits, now cites §AG2.3.1 and §AG2.3.13.

Nothing resolves to the wrong place, because a layer citation reaches every section of the layer. However, 2.3 now cites the same two inputs in two forms, and the description overstates what was done here.

Either convert these citations as well (§AG2.2.3, §AG2.5.3, §AG2.5.12, and "§AG2.3.1 (…) and §AG2.3.13 (… for (ii′))" in line 198), after which the sentence holds, or qualify the sentence: "…now name that section where the pull request edits them; citations of other sections of the same supplier in the same READMEs may remain layer citations".

## C03 — Untouched text: nine supplier contracts are still stated as gaps

`## Exact supplier contracts` (lines 746–748, 753, 768, 782 and 791–793) and the *Needs:* lines that cite them state nine requirements as "What … must provide (gap:…)" contracts. These lines are inherited from main, and this change does not touch them.

The smallest repair is a separate pull request that states each requirement as a new section at the end of the supplier layer named here, and then cites that section:

- dyadic-flag-ring-dimension and dyadic-flag-ring-special-fibre: LocalGaloisDeformationRings, at the end of the layer holding §6.24;
- gsp4-semisimple-taylor-wiles-places: LocalGaloisDeformationRings, at the end of the layer holding §2.17;
- two-adic-polarized-presentation: GlobalGaloisDeformations, at the end of the layer holding §8.4;
- inertial-types-and-block-levels: SmoothRepresentationsOfLocalGroups, at the end of the layer holding §SR.3.2;
- gsp4-galois-representations-totally-real: AutomorphicGaloisRepresentationsPartII, after its GSp₄ construction and normalization;
- hilbert-siegel-hida-module-free, hilbert-siegel-taylor-wiles-coinvariants and hilbert-siegel-ordinary-classicality: AutomorphicBundles Layer 12.

Any of these statements that is special to this roadmap would instead be stated here. This does not block the present change.

## Verified sound

Previous review (of an earlier pull request, at 1c1996f): accepted with no open finding, so there was nothing to re-check. No layer, heading or item of the README at `66d1f26` is removed, retitled or reduced, and `Suggested.lean` is unchanged (0 declarations).

| Statement | Instances tried | Computed value | Required or competing value | Result / change |
|---|---|---|---|---|
| 2.3(ii′) via §AG2.3.13 at ℓ = 2 (changed citation) | n = 1, 2, 3; µ = ε^{1−n}δ^n | µ(c) = δ(c) = −1; (−1)(+1) = −1; (+1)(−1) = −1 | Competing ε^{1−n}δ^{n+1}: +1, +1, +1; mod 2 both trivial; Tho17 Thm 3.2 p. 16, Thm 4.1(i)(e) p. 19 | Agrees; odd multiplier |
| 2.3 route: existence via §AG2.3.1 at ℓ = 2 (changed citation) | ℓ = 2 vs ℓ odd; n = 1; λ = 0, n = 2 (Speh) | §AG2.3.1 hypothesis "prime ℓ": covers 2; n = 1 by class field theory; Speh(1,2) gives a sum of 2 characters | 2.3 Check: `1 ⊕ ε̄^{−1}`, Eisenstein; Ger19 Prop. 2.7.2 items 1–3, 6 ↔ (i)–(iv) | Agrees |
| 3.3 *Needs:* §AG2.3.13 (changed citation) | n = 2; Ger19 Prop. 2.7.4(4) leaves δ^{µ_m}, µ_m ∈ ℤ/2 | §AG2.3.13 fixes µ_m ≡ n mod 2 = 0: ε^{−1}, µ(c) = −1 | ε^{−1}δ: µ(c) = +1, not the multiplier of S_χ (3.3 Check) | Agrees |
| Contract line 766: RACSDC multiplier ε^{1−n}δ^n | AG2.0.5: µ(c_v) = (−1)^{n−1+w}χ_v(−1), w = 0; χ = δ^n vs χ = 1 | χ = δ^n: −1 for n = 1, 2, 3, 4 | χ = 1: +1, −1, +1, −1 (even for n odd); AG2.0.3(v) requires χ_v(−1) = (−1)^n | Agrees |
| Scope bullet, line 694 (changed) | Sections of AG2.3 imported by the README | 2 imported (§AG2.3.1 at 188 and 766; §AG2.3.13 at 188, 270 and 766) | 1 listed | C01 |
| Description sentence vs README citations | Citations naming one section's title in layer form | AG2.2/§AG2.2.3: 3; AG2.5/§AG2.5.3: 3; AG2.3 with two titles: 1 | Description: 0 such citations remain | C02 |
| Sampled target 2.3 (locators) | Tho17 Lemma 2.2; Thm 3.2; Thm 4.1(i)(e); Ger19 Prop. 2.7.2; BCGP25 §5.7 | Tho17 lines 199–210, 698–699 (p. 16), 846 (p. 19); Ger19 lines 1065–1089 (p. 24); BCGP25 lines 6002–6022 (pp. 132–133) | README: Lemma 2.2 multiplier up to δ; Thm 3.2 p. 16; 4.1(i)(e) p. 19; A_λ pp. 132–133 | 5 of 5 found as cited |
| Sampled target 3.3 (locators) | BCGP25 Prop. 5.7.9; Ger19 §2.7, Props. 2.7.3–2.7.4; Tho17 Lemma 2.4, proof of Thm 4.1 | BCGP25 lines 6060–6075 (p. 134); Ger19 lines 990–1005 (p. 22), 1090–1150 (pp. 24–26); Tho17 lines 218, 865–892 | README: p. 134; p. 22; pp. 25–26; Lemma 2.4 for the lift; pp. 19–20 | Found as cited |
| Headlines 4.7, 4.8, 3.2(b), 6.3, 6.4, 5.3, 1.2(4) | Supply chain through 2.3 and 3.3 before and after the change | Layer AG2.3 ⊇ {§AG2.3.1, §AG2.3.13}: same content supplied | Suggested.lean: 0 declarations before and after, docstring unchanged | No statement changed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes (on main, unchanged here) | yes: any prime ℓ, CM field, regular algebraic conjugate self-dual cuspidal | route, line 188 |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: sign +1, multiplier ε_ℓ^{1−n}r(χ), no restriction on ℓ | (ii′), line 188 |
| 2.3 | AutomorphicGaloisRepresentationsPartII AG2.2 (§AG2.2.3) | yes | yes: twist to unitary type | layer form, C02 |
| 2.3 | AutomorphicGaloisRepresentationsPartII AG2.5 (§AG2.5.3) | yes | yes: every ℓ, v ∤ ℓ, full WD compatibility | layer form, C02 |
| 2.3 | AutomorphicFormsOnReductiveGroups §7.5 | yes | yes: automorphic realization | unchanged by this pull request in substance |
| 2.3 | PotentialAutomorphyInfrastructurePartII §§0.2, 3.5 | yes | yes: §3.5 (1)–(2) carry no condition on l | only its *Needs:* lines change here |
| 2.3 | PotentialAutomorphyInfrastructure §3.44 | yes | yes: ι-ordinarity | — |
| 2.3 | ArithmeticGaloisRepresentations §7.4 | yes | yes: polarized representations, 𝒢_n | — |
| 3.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: fixes the multiplier ε^{1−n}δ^n | *Needs:*, line 270 |
| 3.3 | AutomorphicGaloisRepresentationsPartII AG2.5 | yes | yes: §AG2.5.3, used in the fixed-vector Check | layer form |
| 3.3 | ArithmeticGaloisRepresentations §7.4 | yes | yes | — |

- Source locators checked against the text: 11 (Tho17 5, Ger19 4, BCGP25 2), all at the cited theorem and printed page. No sampled target other than 2.3 and 3.3 lies in or is affected by the changed lines, so the other thirteen were not re-read.
- Cross-roadmap citations resolved: 11 rows above, plus §AG2.3.1 and §AG2.3.13 in the contract (line 766) and PotentialAutomorphyInfrastructurePartII §3.6. The supplier AutomorphicGaloisRepresentationsPartII is identical at this head and on main.
- Library declarations: none touched; `Suggested.lean` has 0 declarations, so 0 binder checks and 0 one-tactic probes apply.
- Elaboration: `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; inherited gaps: 9 (C03). Files changed outside the listed folders: 0 (87 READMEs, every one in a folder the brief names as the pull request's own).
- Pull-request text: title and every prose sentence compared with this folder's change; 1 sentence contradicted (C02); the merge-order block names #5417, the only other open pull request that changes this roadmap, which merges cleanly with this one.

Overlap check: read PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensionsPartII, AbelianSurfacesModularity and GlobalGaloisDeformations. Galois representations of constituents of algebraic modular forms: PotentialAutomorphyInfrastructurePartII §3.6 owns l odd and this roadmap's 2.3 owns l = 2, citing §3.6. ModularityAndLanglandsExtensionsPartII consumes §2.3 here and AbelianSurfacesModularity consumes §§1.3 and 5.2; neither restates them. The polarization sign is owned by AutomorphicGaloisRepresentationsPartII §AG2.3.13 and cited. The overlap facts list no dropped id, no second copy and no shared new id.

Source independence: changed passages only; 4 changed lines compared with 3 sources (Tho17 Lemma 2.2 and Theorems 3.2, 4.1; Ger19 Proposition 2.7.2; BCGP25 §5.7 and Proposition 5.7.9). None is shared: the changed words are section ids and titles of a Tau Ceti roadmap, and the longest shared run is under 6 words. Largest share: BCGP25, 77 of 184 source-key mentions. No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–4 build toward the dyadic ordinary finiteness and reduced R = T theorem (BCGP25 Theorem 5.7.14), which extends Geraghty (2019) and Thorne (2017) to p = 2. Layers 5–6 build toward the ordinary GSp₄ R = T theorem (BCGP25 Theorem 6.3.4). Both feed the modularity of abelian surfaces of Boxer–Calegari–Gee–Pilloni (2025). This rests on the README's Summary and the `Suggested.lean` docstring.

## Not verifiable

- none for the changed passages.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review, when run by hand without the list of folders this pull request owns, flags the READMEs of the other roadmaps it revises. Those folders are this pull request's own, each with its own review, so no change outside the folder is involved here; the run that had the list passed.

## Source issues

- none

## For the human reviewers

- none
