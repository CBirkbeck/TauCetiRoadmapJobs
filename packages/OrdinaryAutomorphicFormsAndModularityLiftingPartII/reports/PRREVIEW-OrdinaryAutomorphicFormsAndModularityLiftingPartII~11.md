# Review of OrdinaryAutomorphicFormsAndModularityLiftingPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `70f8b4d`. In the *Needs:* paragraph of 2.3 the citation of §AG2.5.3 now carries its roadmap's name after the clause "for (ii′)", so it no longer reads as needed for (ii′) only; the section exists and states what 2.3(i) and (iv) use. `metadata.toml` has `core = true`, which is right for a number-theory roadmap and is main's text. No finding; two small corrections (the nine supplier gaps inherited from main, and a layer cited without its roadmap's name in 3.3), neither blocking; no format note. Nothing is left for a human to decide.

## C01 — Untouched text: nine supplier contracts in `## Exact supplier contracts` of the README are still stated as gaps

The contracts "What … must provide (gap:…)" in `## Exact supplier contracts`, and the *Needs:* lines that cite them (for example 3.2 at line 254 and 3.4 at line 284), state nine requirements that no supplier section states. They are inherited from main and this change does not touch them. The repair, for a separate pull request, is to state each as a new section at the end of the supplier layer named here and cite that section:

- dyadic-flag-ring-dimension and dyadic-flag-ring-special-fibre: LocalGaloisDeformationRings, the layer holding §6.24;
- gsp4-semisimple-taylor-wiles-places: LocalGaloisDeformationRings, the layer holding §2.17;
- two-adic-polarized-presentation: GlobalGaloisDeformations, the layer holding §8.4;
- inertial-types-and-block-levels: SmoothRepresentationsOfLocalGroups, the layer holding §SR.3.2;
- gsp4-galois-representations-totally-real: AutomorphicGaloisRepresentationsPartII, after its GSp₄ construction and normalization;
- hilbert-siegel-hida-module-free, hilbert-siegel-taylor-wiles-coinvariants and hilbert-siegel-ordinary-classicality: AutomorphicBundles Layer 12.

A statement special to this roadmap would be stated here instead.

## C02 — The *Needs:* paragraph of 3.3 cites the layer AG2.5 of another roadmap without that roadmap's name or the word "Layer"

In the *Needs:* paragraph of 3.3 (line 270) the list reads "AutomorphicGaloisRepresentationsPartII §AG2.3.13 (*The polarization sign of the constructed system*) and AG2.5". Since this pull request made the first item a section, the second stands as a bare id after a section citation, which a reader, and the tools that schedule work from these lines, can take for a section of this roadmap or lose. It resolves today, because this roadmap has no unit AG2.5. Writing "AutomorphicGaloisRepresentationsPartII §AG2.3.13 (…); AutomorphicGaloisRepresentationsPartII Layer AG2.5" would make it unambiguous; if the Check of 3.3 uses only the away-prime compatibility, §AG2.5.3 is the section to name, as 2.3 now does.

## Previous findings

The previous review (at `70f8b4d`) had no finding; its one small correction:

- C01 — not repaired: the nine "must provide (gap:…)" contracts stand as on main (9 occurrences of "must provide" in the README); it is text this pull request does not change, raised again as C01 above.

## Verified sound

| Statement | Instances tried | Computed value | Required or competing value | Result / change |
|---|---|---|---|---|
| 2.3 *Needs:* (changed line 198): items naming AutomorphicGaloisRepresentationsPartII | count of items, each with its own sign and a roadmap name before it | 4 (§AG2.2.3, §AG2.3.1, §AG2.3.13, §AG2.5.3); the name stands before the first three and again before §AG2.5.3 | at `70f8b4d`: the same 4, §AG2.5.3 after "for (ii′)," with no name | Agrees; no edge added or lost |
| 2.3(i),(iv) via §AG2.5.3 (the citation the change re-attaches) | n = 1, 2; ℓ = 2; v ∤ 2 | §AG2.5.3: every prime ℓ, CM field, regular algebraic conjugate self-dual cuspidal, twist exponent (1−n)/2: 0 and −1/2 | 2.3 route: every prime, used for (i) and (iv), not for (ii′) alone | Agrees: the new punctuation matches the route |
| 2.3(ii′) via §AG2.3.13 (qualifier "for (ii′)" kept on it) | n = 1, 2, 3 at complex conjugation | µ = ε^{1−n}δ^n: µ(c) = −1, −1, −1 | competing ε^{1−n}δ^{n+1}: +1, +1, +1; §AG2.3.13 states the multiplier totally odd | Agrees |
| `metadata.toml` (changed) | topic and core key | `topic = "math.NT"`, `core = true`; 2 lines, equal to main's file | number theory is a core area; `core = false` absent | Agrees |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.2.3 | yes (its README line 1302) | yes: twist of a polarized pair into conjugate self-dual type | text unchanged |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes (line 1371) | yes: any CM field, any prime ℓ | text unchanged |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes (line 1581) | yes: sign +1, totally odd multiplier `ε_ℓ^{1−n}r(χ)`, no restriction on ℓ | used for (ii′) |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes (line 1872) | yes: every ℓ, v ∤ ℓ, full Weil–Deligne compatibility with `|det|^{(1−n)/2}` | statement read again at this head |
| 2.3 | AutomorphicFormsOnReductiveGroups §7.5 | yes (line 1480) | yes, as resolved in the earlier reviews; text unchanged | |
| 2.3 | PotentialAutomorphyInfrastructurePartII §§0.2, 3.5 | yes (lines 88, 536) | yes, as resolved in the earlier reviews | |
| 2.3 | PotentialAutomorphyInfrastructure §3.44 | yes (line 1667) | yes, as resolved in the earlier reviews | |
| 2.3 | ArithmeticGaloisRepresentations §7.4 | yes (line 4613) | yes: polarised representations and oddness, for (ii′) | |

- Source locators checked against the text: 0 new; the changed lines carry no source locator, and no target of the seeded sample lies in a changed passage (the change is in the *Needs:* paragraph of 2.3 and in `metadata.toml`).
- Cross-roadmap citations resolved: 9 headings opened at this head (4 of AutomorphicGaloisRepresentationsPartII, with the statements of §AG2.5.3 and §AG2.3.13 read; 5 of the other four roadmaps); AutomorphicGaloisRepresentationsPartII is not changed by this pull request.
- Library declarations: none touched; `Suggested.lean` is unchanged with 0 declarations, so no binder check and no one-tactic probe applies.
- Elaboration: `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 152 roadmaps, 795 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed at this head; inherited gaps: 9 (C01). Against the merge base the folder differs in `README.md` only, 6 lines each way; no heading, layer or Lean declaration removed or added.
- Pull-request text: title and prose compared with this folder's change; the sentence "In the other changed READMEs only citations change" holds for this folder (five lines of citations of AutomorphicGaloisRepresentationsPartII); no sentence contradicted.
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensionsPartII, AbelianSurfacesModularity and GlobalGaloisDeformations (as in the earlier reviews; the change adds no object); nothing newly shared. Galois representations of constituents of algebraic modular forms: PotentialAutomorphyInfrastructurePartII §3.6 owns l odd, this roadmap's 2.3 owns l = 2 and cites §3.6; the polarization sign is owned by AutomorphicGaloisRepresentationsPartII §AG2.3.13 and cited. The other open pull request that changes this roadmap (#6810) merges cleanly with this one; no id dropped, no second copy.

Source independence: changed passages only; 1 changed README line compared with 2 sources (Tho17, Ger19), none shared: the changed words are a roadmap's name and punctuation. Largest share of locators: BCGP25. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layers 1–4 build the dyadic ordinary finiteness and reduced R = T theorem (BCGP25 Theorem 5.7.14), extending Geraghty (2019) and Thorne (2017) to p = 2; Layers 5–6 the ordinary GSp₄ R = T theorem (BCGP25 Theorem 6.3.4); both feed the modularity of abelian surfaces of Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's Summary.

Scope: mainstream mathematics — headlines are BCGP25 Theorems 5.7.14 and 6.3.4 (arXiv:2502.20645, a preprint), with refereed literature stating the notions: BCGP21, Publ. Math. IHÉS 134 (2021), read in the publisher's copy; Geraghty, Math. Ann. 373 (2019), and Thorne, Math. Z. 285 (2017), read as preprints. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` for this roadmap's units: no fingerprint report was available for this head, so the kinds were not checked and are not guessed here.
- The journal pages of Ger19 and Tho17 were not opened; the copies read are the authors' preprints, and their venues are stated as the README's references give them.

## Source issues

- none

## For the human reviewers

- none
