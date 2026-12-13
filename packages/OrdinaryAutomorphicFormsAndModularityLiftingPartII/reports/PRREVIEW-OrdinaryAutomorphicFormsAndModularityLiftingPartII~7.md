# Review of OrdinaryAutomorphicFormsAndModularityLiftingPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The folder is identical to the head the previous review read: four citations of layer AG2.3 of AutomorphicGaloisRepresentationsPartII now name its sections §AG2.3.1 and §AG2.3.13, both of which exist on main and state what §§2.3 and 3.3 use at ℓ = 2, including the multiplier `ε^{1−n}δ^n_{F/F⁺}`. No layer, item or Lean declaration is removed, and the previous review left no finding. Accepted with three small corrections and no format notes; the three are those of the previous review, none repaired at this head, none blocking. Nothing is left for a human to decide.

## C01 — The Scope list of imports names only §AG2.3.1 from layer AG2.3, so the polarization sign §AG2.3.13 that 2.3(ii′) and 3.3 import is no longer listed there

Before the change, the bullet "Galois representations of conjugate self-dual cuspidal representations at every prime, …" in `## Scope and ownership` (line 694) cited layer AG2.3, which covered both sections this roadmap uses. It now cites only §AG2.3.1, while the route of 2.3 (line 188), the *Needs:* of 3.3 (line 270) and the supplier contract (line 766) all import §AG2.3.13 as well. A reader who takes the Scope section as the list of imports misses the input that fixes the multiplier at p = 2. The same edit leaves the bullet calling a section a layer ("Layers AG2.2 (…), §AG2.3.1 (…) and AG2.5").

One wording that fixes both: "…: AutomorphicGaloisRepresentationsPartII, Layers AG2.2 (*Twisting an essentially self-dual form into unitary type*) and AG2.5 (…), and §§AG2.3.1 (*Arbitrary regular conjugate-self-dual existence*) and AG2.3.13 (*The polarization sign of the constructed system*)".

## C02 — The description says that citations naming a single section's title now name that section unless an entry says otherwise, but this README keeps several such layer citations and has no entry

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise; the rest stay layer citations". The description has no entry for this roadmap, and here the sentence holds only for four of the AG2.3 citations. Still in layer form while naming one section by its title:

- "AG2.2, *Twisting an essentially self-dual form into unitary type*", which is §AG2.2.3 (lines 188, 694 and 766);
- "AG2.5 (*Caraiani's full away-prime compatibility* …)", which is §AG2.5.3 (line 188), and with *Temperedness of regular unitary-type cuspidal forms*, which is §AG2.5.12 (lines 694 and 767);
- the *Needs:* of 2.3 (line 198), "AG2.3 (*Arbitrary regular conjugate-self-dual existence*, and *The polarization sign of the constructed system* for (ii′))", while the route paragraph of the same section now cites §AG2.3.1 and §AG2.3.13.

Nothing resolves to the wrong place, since a layer citation reaches every section of the layer; but 2.3 cites the same two inputs in two forms, and the description overstates what was done here. Either convert these (§AG2.2.3, §AG2.5.3, §AG2.5.12, and "§AG2.3.1 (…) and §AG2.3.13 (… for (ii′))" at line 198), or add an entry to the description: "OrdinaryAutomorphicFormsAndModularityLiftingPartII: no layer is divided; four citations of AutomorphicGaloisRepresentationsPartII AG2.3 name §AG2.3.1 and §AG2.3.13; its other citations of AG2.2, AG2.3 and AG2.5 stay layer citations, among them those that name a section's title".

## C03 — Untouched text: nine supplier contracts in `## Exact supplier contracts` of the README are still stated as gaps

Lines 746–748, 753, 768, 782 and 791–793, and the *Needs:* lines that cite them, state nine requirements as "What … must provide (gap:…)" contracts. They are inherited from main and this change does not touch them. The repair, for a separate pull request, is to state each as a new section at the end of the supplier layer named here and cite that section:

- dyadic-flag-ring-dimension and dyadic-flag-ring-special-fibre: LocalGaloisDeformationRings, the layer holding §6.24;
- gsp4-semisimple-taylor-wiles-places: LocalGaloisDeformationRings, the layer holding §2.17;
- two-adic-polarized-presentation: GlobalGaloisDeformations, the layer holding §8.4;
- inertial-types-and-block-levels: SmoothRepresentationsOfLocalGroups, the layer holding §SR.3.2;
- gsp4-galois-representations-totally-real: AutomorphicGaloisRepresentationsPartII, after its GSp₄ construction and normalization;
- hilbert-siegel-hida-module-free, hilbert-siegel-taylor-wiles-coinvariants and hilbert-siegel-ordinary-classicality: AutomorphicBundles Layer 12.

A statement special to this roadmap would be stated here instead.

## Verified sound

Previous review (at 233ef48): accepted, no finding; its three small corrections C01–C03 are not repaired (the folder and its supplier AutomorphicGaloisRepresentationsPartII are byte-identical between 233ef48 and this head) and are raised again above. No layer, heading or item of the README at `66d1f26` is removed, retitled or reduced; `Suggested.lean` is unchanged (0 declarations).

| Statement | Instances tried | Computed value | Required or competing value | Result / change |
|---|---|---|---|---|
| 2.3(ii′) via §AG2.3.13 at ℓ = 2 (changed citation) | n = 1, 2, 3; µ = ε^{1−n}δ^n at complex conjugation c | ε(c) = −1, δ(c) = −1: µ(c) = −1, (−1)(+1) = −1, (+1)(−1) = −1 | Competing ε^{1−n}δ^{n+1}: +1, +1, +1; both trivial mod 2; Tho17 Lemma 2.2 proof gives α = ±µ(c₀) | Agrees: totally odd |
| 2.3 route: existence via §AG2.3.1 at ℓ = 2 (changed citation) | ℓ = 2 vs odd; n = 1; Speh on a character, n = 2 | §AG2.3.1 quantifies over "prime ℓ", no parity condition; n = 1 by class field theory; Speh(χ,2) gives 2 characters | 2.3 needs every ℓ incl. 2 and essentially CSD twists (§AG2.2.3 cited inside §AG2.3.1) | Agrees |
| 3.3 *Needs:* §AG2.3.13 (changed citation) | n = 2 | µ = ε^{−1}δ² = ε^{−1}, µ(c) = −1 | ε^{−1}δ: µ(c) = +1, excluded by the sign +1 statement | Agrees |
| Contract line 766: RACSDC multiplier `ε^{1−n}δ^n` | χ = δ^n vs χ = 1, n = 1..4 | χ = δ^n: −1, −1, −1, −1 | χ = 1: +1, −1, +1, −1 (not odd for n odd) | Agrees |
| Scope bullet, line 694 (changed) | Sections of AG2.3 the README imports | 2 (§AG2.3.1; §AG2.3.13 at lines 188, 270, 766) | 1 listed | C01 |
| Description sentence vs README | Layer-form citations naming one section's title | AG2.2: 3; AG2.5: 3; AG2.3 with two titles: 1 | Description: 0 unless an entry says so; entries for this roadmap: 0 | C02 |
| Sampled target 2.3 (locators in the affected passage) | Tho17 Lemma 2.2; Thm 3.2; Thm 4.1(i)(e); Ger19 Prop. 2.7.2 | Tho17 lines 199–210 (multiplier up to the character of Γ/Δ), 698 (p. 16), 846 (p. 19); Ger19 line 1065 | README: Lemma 2.2 up to δ; Thm 3.2 p. 16; 4.1(i)(e) p. 19 with ε^{1−n}δ^n | 4 of 4 as cited |
| Sampled target 3.3 | Supply through 2.3(ii′) and §AG2.3.13 | Layer AG2.3 ⊇ {§AG2.3.1, §AG2.3.13}: same content before and after | Statement text of 3.3 unchanged | No statement changed |
| Headlines 4.7, 4.8, 6.3, 6.4 | Supply chain through 2.3 and 3.3 | Same sections supplied; Lean declarations 0 before, 0 after | Docstring unchanged | No statement changed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes (main and this head, identical) | yes: any CM F, any prime ℓ, regular algebraic conjugate self-dual cuspidal, semisimple r attached at good places | route, line 188 |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: sign +1, totally odd multiplier `ε_ℓ^{1−n}r(χ)`, no restriction on ℓ | (ii′), line 188 |
| 2.3 | AutomorphicGaloisRepresentationsPartII AG2.2 (§AG2.2.3) | yes | yes: twist of a polarized pair to conjugate self-dual type and back | layer form, C02 |
| 2.3 | AutomorphicGaloisRepresentationsPartII AG2.5 (§AG2.5.3) | yes | yes: every ℓ, v ∤ ℓ, full Weil–Deligne compatibility with `|det|^{(1−n)/2}` | layer form, C02 |
| 2.3 | AutomorphicFormsOnReductiveGroups §7.5 | yes (this head; the pull request changes 2 lines of that folder, not this section's statement) | yes: for `G(F∞)/A∞` compact, finite stabilizers, `S(J,M) ≃ ⊕ M^{Γ_i}` and the comparison with automorphic forms with occurrence multiplicities, which give semisimplicity and admissibility | route and *Needs:*, lines 188, 198; unchanged text |
| 2.3 | PotentialAutomorphyInfrastructurePartII §0.2 | yes (this head) | yes: for any prime l and π_v generic at v ∣ l, ι-ordinarity iff π_v is the generic subquotient of a principal series with the stated valuations | route and *Needs:*, lines 188, 198; unchanged text |
| 2.3 | PotentialAutomorphyInfrastructurePartII §3.5 | yes (this head) | yes: parts (1) descent and (2) base change `π₁ ⊞ ⋯ ⊞ π_s` for `L/L⁺` unramified at all finite places; neither part restricts l, as 2.3 says | route and *Needs:*, lines 188, 198; unchanged text |
| 2.3 | PotentialAutomorphyInfrastructure §3.44 | yes (this head) | yes: defines ι-ordinary for any prime l by a nonzero ordinary part at some level `Iw(v^{b,b})`, no polarization assumed | route and *Needs:*, lines 188, 198; unchanged text |
| 2.3 | ArithmeticGaloisRepresentations §7.4 | yes (main; that folder is unchanged by this pull request) | yes: an irreducible r with `r^{γ₀} ≅ r^∨ ⊗ μ` extends to `𝒢_n` with multiplier μ or μδ according to its sign; used for (ii′) | *Needs:*, line 198 |
| 3.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: fixes the multiplier `ε^{1−n}δ^n` | *Needs:*, line 270 |
| 3.3 | AutomorphicGaloisRepresentationsPartII AG2.5 | yes | yes: §AG2.5.3, used by the fixed-vector Check | layer form |
| 3.3 | ArithmeticGaloisRepresentations §7.4 | yes | yes: polarized extension structure (also cited by §AG2.3.13) | unchanged text |
| Scope, contracts | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.3.13, AG2.2, AG2.5 (§AG2.5.3, §AG2.5.12) | yes | yes: §AG2.5.12 states temperedness at all finite places | lines 694, 766, 767 |

- Source locators checked against the text: 4 (Tho17 3, Ger19 1), in the passage the change edits. The other thirteen sampled targets lie outside the changed and affected text and were not re-read.
- Cross-roadmap citations resolved: 13 rows above; the supplier AutomorphicGaloisRepresentationsPartII is unchanged by this pull request (no diff against main).
- Library declarations: none touched; `Suggested.lean` has 0 declarations, so 0 binder checks and 0 one-tactic probes apply.
- Elaboration: `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; inherited gaps: 9 (C03). Files changed by the pull request: 87, every one a README in a folder the pull request owns.
- Pull-request text: title and prose compared with this folder's change; 1 sentence not borne out here (C02). The other open pull request that changes this roadmap, #5417, is named in the merge-order block and merges cleanly with this one.

Overlap check: read PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensionsPartII, AbelianSurfacesModularity and GlobalGaloisDeformations. Galois representations of constituents of algebraic modular forms: PotentialAutomorphyInfrastructurePartII §3.6 owns l odd, this roadmap's 2.3 owns l = 2 and cites §3.6. The polarization sign is owned by AutomorphicGaloisRepresentationsPartII §AG2.3.13 and cited. No dropped id, no second copy, no shared new id; the change adds no object.

Source independence: changed passages only; 4 changed lines compared with 2 sources (Tho17 Lemma 2.2, Theorems 3.2 and 4.1; Ger19 Proposition 2.7.2), none shared: the changed words are section ids and titles of a Tau Ceti roadmap. Largest share of locators: BCGP25. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layers 1–4 build the dyadic ordinary finiteness and reduced R = T theorem (BCGP25 Theorem 5.7.14), extending Geraghty (2019) and Thorne (2017) to p = 2; Layers 5–6 the ordinary GSp₄ R = T theorem (BCGP25 Theorem 6.3.4); both feed the modularity of abelian surfaces of Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's Summary.

## Not verifiable

- none for the changed passages.

## Source issues

- none

## For the human reviewers

- none
