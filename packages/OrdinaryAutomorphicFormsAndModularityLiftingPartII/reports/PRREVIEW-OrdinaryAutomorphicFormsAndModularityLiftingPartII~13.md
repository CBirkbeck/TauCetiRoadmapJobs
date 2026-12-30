# Review of OrdinaryAutomorphicFormsAndModularityLiftingPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review: since the previous review of `5ec944d` the folder changed only through a merge of `main`, which brought new text of the generated files `PROGRESS.md` and `STATUS.md` (42 lines); `README.md` and `Suggested.lean` are unchanged, so no statement, section, source or supplier changed. The pull request's own change to this roadmap is still six README lines that cite AutomorphicGaloisRepresentationsPartII by section, and the title and description agree with this head, including the counts of files and of fingerprint changes. No finding; the two small corrections of the previous review stand (the nine supplier gaps inherited from main, and a layer cited without its roadmap's name in 3.3), neither blocking; no format note. Nothing is left for a human to decide.

## C01 — Untouched text: nine supplier contracts in `## Exact supplier contracts` of the README are still stated as gaps

The contracts "What … must provide (gap:…)" in `## Exact supplier contracts`, and the *Needs:* lines that cite them (for example 3.2 at line 254 and 3.4 at line 284), state nine requirements that no supplier section states. They are inherited from main and this pull request does not touch them. The repair, for a separate pull request, is to state each as a new section at the end of the supplier layer named here and cite that section:

- dyadic-flag-ring-dimension and dyadic-flag-ring-special-fibre: LocalGaloisDeformationRings, the layer holding §6.24;
- gsp4-semisimple-taylor-wiles-places: LocalGaloisDeformationRings, the layer holding §2.17;
- two-adic-polarized-presentation: GlobalGaloisDeformations, the layer holding §8.4;
- inertial-types-and-block-levels: SmoothRepresentationsOfLocalGroups, the layer holding §SR.3.2;
- gsp4-galois-representations-totally-real: AutomorphicGaloisRepresentationsPartII, after its GSp₄ construction and normalization;
- hilbert-siegel-hida-module-free, hilbert-siegel-taylor-wiles-coinvariants and hilbert-siegel-ordinary-classicality: AutomorphicBundles Layer 12.

A statement special to this roadmap would be stated here instead.

## C02 — The *Needs:* paragraph of 3.3 cites the layer AG2.5 of another roadmap without that roadmap's name or the word "Layer"

In the *Needs:* paragraph of 3.3 (line 270) the list reads "AutomorphicGaloisRepresentationsPartII §AG2.3.13 (*The polarization sign of the constructed system*) and AG2.5". Since this pull request made the first item a section, the second stands as a bare id after a section citation, which a reader, and the tools that schedule work from these lines, can take for a section of this roadmap or lose. It resolves today, because this roadmap has no unit AG2.5. Writing "AutomorphicGaloisRepresentationsPartII §AG2.3.13 (…); AutomorphicGaloisRepresentationsPartII Layer AG2.5" would make it unambiguous; since the Check of 3.3 (line 268) uses the layer only for local–global compatibility away from 2, §AG2.5.3 is the section to name, as 2.3 now does.

## Previous findings

The previous review (at `5ec944d`) had no finding; its two small corrections:

- C01 — not repaired: the nine "must provide (gap:…)" contracts stand as on main (9 occurrences of "must provide" in the README); text this pull request does not change, raised again as C01 above.
- C02 — not repaired: line 270 still reads "AutomorphicGaloisRepresentationsPartII §AG2.3.13 (…) and AG2.5"; the pull request's own line, raised again as C02 above.

## Verified sound

| Statement | Instances tried | Computed value | Required or competing value | Result / change |
|---|---|---|---|---|
| Change of the folder since `5ec944d` | diff of the two heads, per file | `README.md` 0 lines, `Suggested.lean` 0 lines; `PROGRESS.md` +9, `STATUS.md` +17 −16, both `main`'s generated text | a changed statement would need a row of its own | No statement changed |
| Description, "In the other changed READMEs only citations change" (this folder) | the folder's diff against the merge base `47be388` | 6 lines removed, 6 added, all in `README.md`; each differs only in citations of AutomorphicGaloisRepresentationsPartII; 0 headings, 0 declarations changed | a change of statement, section or supplier would need its own entry | Agrees; nothing unstated |
| Description, "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file list against the merge base | 107 files: 91 `README.md`, 15 `Suggested.lean`, 1 record file | 91, 15, 1 | Agrees |
| Description, "2470 sections in 86 roadmaps … 2422 editorial and 48 strengthened" | the repository's fingerprint check against `main`; the record file's entries | check: 2470 sections, 86 roadmaps, 2422 editorial, 48 strengthened, 0 unclassified, 0 problems; record: 85 roadmap entries summing to 2422, 48 section entries | 2470, 86, 2422, 48 | Agrees (this roadmap: one entry, 2 sections, editorial) |
| 3.3 *Needs:* (C02), citation of AutomorphicGaloisRepresentationsPartII | items with a sign and name; headings at this head | 1 signed item (§AG2.3.13, heading present); "AG2.5" unsigned; `## Layer AG2.5` exists, §AG2.5.3 states the compatibility for every ℓ, v ∤ ℓ | this roadmap's own units named AG2.5: 0 | Resolves today; C02 stands |
| 2.3(i),(iv) via §AG2.5.3 (a citation the pull request's text makes) | n = 1, 2; ℓ = 2; v ∤ 2 | §AG2.5.3: CM field, regular algebraic conjugate self-dual cuspidal, every prime ℓ, twist exponent (1−n)/2 = 0, −1/2 | 2.3: every prime including 2, same normalisation `|det|^{(1−n)/2}` | Agrees |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.2.3 | yes | yes: the twist of an essentially self-dual form into unitary type | unchanged since `5ec944d` |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes: existence for every ℓ, including 2 | unchanged since `5ec944d` |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: sign +1, used for (ii′) | unchanged since `5ec944d` |
| 2.3 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes: away-prime compatibility, every ℓ, v ∤ ℓ | statement reread at this head |
| 3.3 | AutomorphicGaloisRepresentationsPartII §AG2.3.13 | yes | yes: sign +1 and the totally odd multiplier, every ℓ | unchanged since `5ec944d` |
| 3.3 | AutomorphicGaloisRepresentationsPartII AG2.5 (layer) | yes, as a layer | yes: §AG2.5.3 in it states the compatibility the Check uses | C02: cite it with the name and "Layer", or as §AG2.5.3 |

- Source locators checked against the text: 0 new; no README passage changed since `5ec944d`, and no target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: 5 headings of AutomorphicGaloisRepresentationsPartII opened at this head (§AG2.2.3, §AG2.3.1, §AG2.3.13, §AG2.5.3, §AG2.5.12) and the statement of §AG2.5.3 read; that roadmap's README is the same as at `5ec944d` and is not changed by this pull request.
- Library declarations: none touched; `Suggested.lean` declares nothing (its docstring names each headline as not statable), so no binder check and no one-tactic probe applies.
- Elaboration: `lake env lean` on `Suggested.lean`: exit 0, no output.
- Dependency check: `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: passed in the worker's run at this head; my own run did not finish (see Not verifiable).
- Automatic checks: every check passed at this head; inherited gaps: 9 (C01). `metadata.toml`: `topic = "math.NT"`, `core = true`. The head merges with `main` without conflict.
- Pull-request text: title and prose read against this folder's change and the head; no sentence contradicted, no change of this folder left unstated (no section, headline, declaration or supplier added, removed or renumbered here).
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensionsPartII, AbelianSurfacesModularity and GlobalGaloisDeformations (as in the earlier reviews; no object added since); nothing newly shared. Galois representations of constituents of algebraic modular forms: PotentialAutomorphyInfrastructurePartII §3.6 owns l odd, this roadmap's 2.3 owns l = 2 and cites §3.6; the polarization sign is owned by AutomorphicGaloisRepresentationsPartII §AG2.3.13 and cited. The other open pull request that changes this roadmap (#6810) merges cleanly with this one; no id dropped, no second copy.

Source independence: changed passages only; no README or Lean passage changed since `5ec944d`, so 0 passages compared with 0 sources. Largest share of locators: BCGP25. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layers 1–4 build the dyadic ordinary finiteness and reduced R = T theorem (BCGP25 Theorem 5.7.14), extending Geraghty (2019) and Thorne (2017) to p = 2; Layers 5–6 the ordinary GSp₄ R = T theorem (BCGP25 Theorem 6.3.4); both feed the modularity of abelian surfaces of Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's Summary.

Scope: mainstream mathematics — headlines are BCGP25 Theorems 5.7.14 and 6.3.4 (arXiv:2502.20645, a preprint), with refereed literature stating the notions: BCGP21, Publ. Math. IHÉS 134 (2021), read in the publisher's copy; Geraghty, Math. Ann. 373 (2019), and Thorne, Math. Z. 285 (2017), read as preprints. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` for this roadmap's units: the worker's fingerprint report could not be made for this head, so the kinds are not judged here; only the counts were compared, with the repository's own check.
- The section check, when run again for this review, did not finish within its time limit and checked nothing; the worker's run of it at this head passed.
- The journal pages of Ger19 and Tho17 were not opened; the copies read are the authors' preprints, and their venues are stated as the README's references give them.

## Source issues

- none

## For the human reviewers

- none
