# Review of PotentialAutomorphyInfrastructure (pull request #7284 at 265343c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. The change repoints four citations (the `*Needs:*` line of soluble base change and descent in Layer 2, the Layer 2 Dependencies, one sentence of the scope section and one row of the supplier contracts) from the whole layer AL.3 to named sections, and writes the Galois-representation supplier with its full name; every repointed section exists on `main` and at this head, and the one a proof route uses (strong multiplicity one, §AL.3.7.1) states what the route uses with hypotheses that cover it. Accepted, with one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The scope sentence now names, for "local factors", two sections that nothing in this roadmap uses, and no longer names the one it does use

In the scope section (line 2204) the sentence on what belongs to AutomorphicLFunctionsAndLocalFactors now reads "local factors to **AutomorphicLFunctionsAndLocalFactors**, §§AL.3.2.3 and AL.3.3.2". Those two sections are the Rankin–Selberg local L-factor and the local Rankin–Selberg functional equation. As an ownership statement that is true, but the README has no other mention of them: the only thing Layer 2 takes from that roadmap is number-field strong multiplicity one, which the `*Needs:*` line of soluble base change and descent (line 712), the Layer 2 Dependencies (line 1026) and the contract row (line 2295) all cite as §AL.3.7.1. A reader who compares the scope section with the needs finds two different lists of what is imported from the same supplier.

The smallest change is to make the scope sentence say what the other three places say: "and strong multiplicity one for cuspidal representations of `GL_n` over a number field to **AutomorphicLFunctionsAndLocalFactors**, §AL.3.7.1". If the Rankin–Selberg local factors are meant as well, the section that uses them would cite them on its `*Needs:*` line.

## N01 — Layer ids written with a section sign

The Layer 2 Dependencies (line 1027) cite "AutomorphicGaloisRepresentationsPartII §§AG2.0, AG2.2, AG2.5, AG2.6 and AG2.7"; these five ids are layers of that roadmap ("Layer AG2.0", …), so the form for them is "AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.2, AG2.5, AG2.6 and AG2.7". The citation resolves as written.

## Verified sound

Citations of the changed passages, each opened in the cited roadmap on `main` and at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 soluble base change and descent, `*Needs:*` | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes, heading "AL.3.7.1 The analytic proof of strong multiplicity one" | yes | cuspidal `π₁,π₂` of `GL_n(𝔸_K)`, K a number field, isomorphic at all finite places outside a finite set ⇒ `π₁≅π₂`; the route applies it to `Π^σ` and `Π` over E |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | same use |
| Layer 2 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.0, AG2.2, AG2.5, AG2.6, AG2.7 | yes, five layer headings | yes | AG2.2.5 states attachment under cuspidal solvable base change, as the route of 2.3 uses; ids are layers (N01) |
| Scope sentence | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2 | yes | owns Rankin–Selberg local L-factor and local functional equation; not used here | C01 |
| Contract row | AutomorphicLFunctionsAndLocalFactors, Representation prerequisites, Archimedean `GLₙ` parameters; §AL.3.7.1 | yes (AL.R.2 under "Representation prerequisites"; AL.3.7.1) | yes | row text "number-field strong multiplicity one for cuspidal representations" matches AL.3.7.1 |

Adversarial table (the diff changes no statement; rows for the statement the changed text cites and its supplier):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3 soluble base change and descent | E = F (trivial group); cyclic prime degree with generator σ | E = F: `π_E = π`, `λ_E = λ`, restriction to `W_{E_w}=W_{F_v}` is the identity, both sides equal; the Layer 2 Examples say the same. Prime degree: `Π^σ_w = Π_{σ⁻¹w}`, equal to `Π_w` at all unramified w since `r_ι(Π)` extends to `G_F`; finite exceptional set | consistent | none |
| AL.3.7.1 as used by 2.3 | n = 1; n ≥ 2 cuspidal; hypothesis on infinite places | n = 1: two Hecke characters equal on almost all `K_v^×` are equal (weak approximation), holds. n ≥ 2: statement requires agreement only at finite places outside a finite set, agreement at infinity is a conclusion; 2.3 supplies exactly that for `Π^σ, Π` over the number field E | hypotheses cover the use | none |
| 2.3 route, isobaric versus cuspidal | `Π` cuspidal in part (2) by hypothesis; `Π^σ` | `Π^σ` is cuspidal when Π is (automorphism of `GL_n(𝔸_E)`), so the cuspidal form AL.3.7.1 suffices and the isobaric form AL.3.7.2 is not needed | consistent | none |

- Cross-roadmap citations resolved: 5 (table above), each on `main` and at this head; AL.3.7.1, AL.3.2.3, AL.3.3.2 and AL.R.2 are not altered by this pull request's change to the supplier.
- Record comparison with the README at the merge base: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed.
- Dependency check: `depcheck: 52 roadmaps, 201 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: no output, exit 0; the file (36 lines, unchanged) states no declaration, has no `sorry` and no `set_option`. The worker's automatic checks all passed.
- Changes outside the folder: only the other roadmap folders this pull request lists as its own.
- Seeded sample: none of its fifteen targets lies in a changed or affected passage; no source locator was changed, so none was opened.
- Pull-request text: the title and the first bullet (whole-layer citations of AL.0–AL.5 replaced by specific results) describe this folder's change; no sentence is contradicted by the head.
- Downstream-use check: not made (a review of a change that alters no statement).

Overlap check: read PotentialAutomorphyInfrastructurePartII, CrystallineLocalGlobalCompatibilityCM, AutomorphicGaloisRepresentationsPartII, PotentialModularityAndCompatibleSystems; the change adds no object, and strong multiplicity one stays with AutomorphicLFunctionsAndLocalFactors, attachment under solvable base change with AutomorphicGaloisRepresentationsPartII (AG2.2.5), soluble base change and descent with this roadmap (2.3, cited by PotentialAutomorphyInfrastructurePartII). The other open pull request the overlap list names conflicts with this one only in files of other folders.

Source independence: changed passages only; 4 passages compared with 0 sources (the changed text is citations of other roadmaps, no source wording); largest share of locators not recounted and contents not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap supplies the inputs to the two automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023) for `GLₙ` over CM fields, and the soluble base change and compatible-system lemmas of potential automorphy; from the README's summary and its reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are those of Allen et al., Potential automorphy over CM fields, Annals of Mathematics 197 (2023), 897–1113, the venue as the README's reference list gives it (cited pages 1070–1072 lie in that range); not opened at the publisher.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
