# Review of PotentialAutomorphyInfrastructure (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `265343c`. Both remarks of the previous review are repaired: the scope sentence now names strong multiplicity one for cuspidal representations of `GL_n` over a number field (AutomorphicLFunctionsAndLocalFactors §AL.3.7.1), as the `*Needs:*` line, the Layer 2 Dependencies and the contract row do, and the Layer 2 Dependencies cite the five layers of AutomorphicGaloisRepresentationsPartII as layers. Accepted, with one small correction in untouched text and no format note; nothing is left for a human to decide.

## C01 — Three supplier lists on `*Needs:*` lines carry no section sign

On the `*Needs:*` lines at lines 418 and 432 three lists of another roadmap's sections follow the roadmap's name with no sign: "ReductiveGroups L7 and L9", "IgusaVarietiesAndTorsionConcentration IG.5.1, IG.6.6a–IG.6.6b, IG.7.4, IG.7.6 and IG.7.14" and "ArithmeticLocallySymmetricSpaces ALS.1, ALS.4 and ALS.5a". The repository's reader of these lines is sure only of the first id of such a list; it would drop the later ones if this roadmap ever had a section of the same number, and the supplier edge would be lost silently. No section of this roadmap has such an id today (its sections are numbered 0.1–5.x), so no edge is lost at this head, and the text is untouched by this change.

The repair is a sign in each: "ReductiveGroups Layers 7 and 9" (or "§§L7 and L9" if those are its section ids), "IgusaVarietiesAndTorsionConcentration §§IG.5.1, IG.6.6a–IG.6.6b, IG.7.4, IG.7.6 and IG.7.14", "ArithmeticLocallySymmetricSpaces §§ALS.1, ALS.4 and ALS.5a".

## Previous findings

The previous report had no finding; its two non-blocking remarks:

- C01 (previous) — repaired: "and strong multiplicity one for cuspidal representations of `GL_n` over a number field to **AutomorphicLFunctionsAndLocalFactors**, §AL.3.7.1; Layer 2 owns their compatibility with the specified Galois representations and labelled weights."
- N01 (previous) — repaired: "AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.2, AG2.5, AG2.6 and AG2.7;"

## Verified sound

Citations of the changed passages, each opened in the cited roadmap on `main` and at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope sentence | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes, heading "AL.3.7.1 The analytic proof of strong multiplicity one" | yes | cuspidal `π₁,π₂` of `GL_n(𝔸_K)`, K a number field, isomorphic at all finite places outside a finite set ⇒ `π₁≅π₂`; the sentence's description matches the heading's statement |
| Layer 2 Dependencies | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.2, AG2.5, AG2.6, AG2.7 | yes, five headings "## Layer AG2.0", "AG2.2", "AG2.5", "AG2.6", "AG2.7" | yes | the same five ids as before, now written as layers; the contract rows name the same five |
| Layer 2 Dependencies (unchanged line beside it) | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | same use as the `*Needs:*` line of 2.3 |

Adversarial table (the diff changes no statement; rows for the statement the changed text cites):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| AL.3.7.1 as described in the scope sentence | n = 1; n ≥ 2; function field versus number field | n = 1: two Hecke characters agreeing on almost all `K_v^×` agree on a dense subgroup of the idele class group, so are equal. n ≥ 2: supplier requires agreement at finite places outside a finite set only; scope sentence says "over a number field", and the supplier restricts AL.3.7.1 to number fields | description agrees with supplier | none |
| 2.3 soluble base change and descent, the consumer of AL.3.7.1 | E = F; cyclic of prime degree with generator σ | E = F: base change is the identity on both sides. Prime degree: `Π^σ` cuspidal with `Π^σ_w ≅ Π_w` at all unramified w, a cofinite set of finite places, so the cuspidal form of AL.3.7.1 applies over E | hypotheses cover the use | none |
| Scope sentence "Layer 2 owns their compatibility…" after the change | antecedents of "their" | base change and descent (AS §7.1), all-place comparison (ET §§6.12, 6.24), strong multiplicity one (AL.3.7.1): 2.3 states the compatibility of the first two with `r_ι` and weights and uses the third in its route | true as written | none |

The rows for untouched statements stand as in the previous review, of `265343c`.

- Cross-roadmap citations resolved: 3 (table above), each on `main` and at this head; AL.3.7.1 is at the same heading in both, and this pull request's change to its folder does not alter it.
- Record comparison with the README at the merge base: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed.
- Dependency check: `depcheck: 66 roadmaps, 258 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: no output, exit 0; the file (36 lines, unchanged) states no declaration, has no `sorry` and no `set_option`.
- Changes outside the folder: only the other roadmap folders this pull request lists as its own, and its fingerprint-change record.
- Seeded sample: none of its fifteen targets lies in a changed or affected passage; no source locator changed, so none was opened.
- Pull-request text: the title and the first bullet (whole-layer citations of AL.0–AL.5 replaced by specific results) describe this folder's change; the merge-order paragraph names the one other open pull request whose head conflicts (in other folders); no sentence is contradicted by the head. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, CrystallineLocalGlobalCompatibilityCM, AutomorphicGaloisRepresentationsPartII, PotentialModularityAndCompatibleSystems; the change adds no object, and strong multiplicity one stays with AutomorphicLFunctionsAndLocalFactors, soluble base change and descent with this roadmap (2.3).

Source independence: changed passages only; 2 passages compared with 0 sources (the changed text is citations of other roadmaps, no source wording); largest share of locators not recounted and contents not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap supplies the inputs to the two automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023) for `GLₙ` over CM fields, and the soluble base change and compatible-system lemmas of potential automorphy; from the README's summary and its reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are those of Allen et al., Potential automorphy over CM fields, Annals of Mathematics 197 (2023), 897–1113, the venue as the README's reference list gives it (cited pages 1070–1072 lie in that range); not opened at the publisher.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds of the fingerprint changes in the pull request's record file: no fingerprint report could be made, because the head conflicts with the branch it merges into, so there is no merge to check the record against.

## Source issues

- none

## For the human reviewers

- none
