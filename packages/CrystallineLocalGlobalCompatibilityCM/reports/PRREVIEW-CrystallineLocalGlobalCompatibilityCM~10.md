# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at d6ad8f0)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `c60dbbb`, with the pull request's title and description read against this head. The change repairs the previous small correction: the supplier contracts now carry a paragraph for SmoothRepresentationsOfLocalGroups §SR.3.4 and §SR.5.2, and I read the three targets it names in the supplier on main; each states what the paragraph says. Accepted with no finding, one small correction (the description has no entry for this folder, whose changes go beyond the renaming of citations that its general sentence covers) and no format note; nothing new is left for a human beyond the standing facts in the last section.

## C01 — The description does not say what this folder changes beyond the section ids

A reader of the description learns of this folder only from its general sentences: "Text is moved, not rewritten, except the *Needs:* paragraphs", and citations of a single section's title or object "now name that section, except where an entry below says otherwise". The author's list of entries passes from ClassicalSerreModularity to EllipticCohomology with none for this folder (I read the whole description, past the cut of the quoted copy; the folder occurs only in the generated list of changed roadmaps). At this head the folder has three changes those sentences do not cover: the Dependencies of Layer 4 (line 868) gain a citation, SmoothRepresentationsOfLocalGroups §SR.5.2, that was not there before; the *Needs:* line of §4.4a (line 852) no longer attributes "special blocks" to SR.2 and cites §SR.3.4 for the Steinberg representation and §SR.5.2 for segments and `L(Δ)`; and the supplier contracts gain a paragraph of new text (line 1683).

An entry in the style of its neighbours would make the description true, for example: "CrystallineLocalGlobalCompatibilityCM: no layer is divided. Its citations of AutomorphicGaloisRepresentationsPartII Layers AG2.2, AG2.3, AG2.4 and AG2.6 by a single section's title or object name §§AG2.2.4, AG2.3.1, AG2.4.1, AG2.6.3, AG2.6.6 and AG2.6.26. One citation is also corrected: §4.4a cites SmoothRepresentationsOfLocalGroups SR.2 for normalized induction only, §SR.3.4 for the Steinberg representation and §SR.5.2 for segments and the generalized Steinberg representations; Layer 4's Dependencies add §SR.5.2, and the supplier contracts gain a paragraph for §§SR.3.4 and SR.5.2."

## Previous findings

- The previous review, of `c60dbbb`, carried no finding (no R01).
- Its small correction C01 (the supplier contracts list neither §SR.3.4 nor §SR.5.2) — repaired: line 1683 reads "**SmoothRepresentationsOfLocalGroups:SR.3.4** (used in CL.4). Over ℂ, for a split connected reductive group … **SR.5.2** (used in CL.1, CL.4). In CL.1, the target *stable-operator* … In CL.4, the target *segment-representations*". The repair introduces no new problem.

## Verified sound

| Statement (cited by the changed paragraph) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Contract: irreducible `V` has `V^I ≠ 0` exactly when it is a subquotient of an unramified principal series (§SR.3.4) | GL₂(ℚ_p): trivial, Steinberg, a depth-zero supercuspidal | Trivial and St: `I`-invariants of dimension 1 each, both constituents of `Ind_B 1`. Supercuspidal: Jacquet module 0, so no `I`-invariants and no principal-series subquotient | Both directions agree with the supplier's *borel-casselman-block* (split `G`, ℂ, connected Iwahori); none |
| Contract: for stable `T`, the invertible summand is the direct limit along powers of `T` (§SR.5.2, *stable-operator*) | `T=0`; `T=id`; nilpotent ⊕ automorphism on `M₁⊕M₂` | `T=0`: summand 0, limit 0. `T=id`: summand `M`, limit `M`. Mixed: summand `M₂`, limit `M₂`. §1.3's "image of a large power": `T^c M = M₂` | Equal in each case; matches the supplier's Checks and §1.3 (line 329); none |
| Contract: "supplies none of the action, smoothness or injectivity statements of §1.3" | the supplier target's hypotheses | *stable-operator* has `A` commutative, `M` an `A`-module, `T` linear: no group, monoid or topology; §1.3's *Needs:* (line 347) says the same | True; none |
| Contract: `L(Δ)` the unique irreducible quotient of the normalised product of its segment, and generic (§SR.5.2, *segment-representations*) | `Δ=[x,x]_ρ`; `Δ=[−1/2,1/2]_1` in GL₂ | One term: `L=ρν^x`, cuspidal, generic. GL₂: quotient of `ν^{−1/2}×ν^{1/2}` is St, generic; the subrepresentation `Z(Δ)` is trivial, not generic | Agrees with the supplier and with §SR.3.4's St (subrepresentation of `i_B(δ_B^{1/2})`, hence quotient of `i_B(δ_B^{−1/2})`); "generic" separates `L` from `Z`; none |

The rows for untouched statements stand as in the previous review, of `c60dbbb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (new paragraph) | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes, main ("The split Iwahori block and nonsplit components"; targets *borel-casselman-block*, *steinberg*) | yes: block equivalence `V ↦ V^I`, subquotient criterion for irreducibles, Steinberg representation | the supplier's *steinberg* is stated for every connected reductive group; the paragraph's split scope is narrower, which covers CL.4's `GL_n` |
| Exact supplier contracts (new paragraph) | SmoothRepresentationsOfLocalGroups §SR.5.2, *stable-operator* | yes, main | yes: summand identified with the direct limit through its canonical map, modules over a commutative ring | used in CL.1 (§1.3, Layer 1 Dependencies) |
| Exact supplier contracts (new paragraph) | SmoothRepresentationsOfLocalGroups §SR.5.2, *segment-representations* | yes, main | yes: segments, `L(Δ)` unique irreducible quotient, generic, over ℂ | used in CL.4 (§4.4a, Layer 4 Dependencies) |

- Change: 2 README lines (one new paragraph and its blank line, in "Exact supplier contracts"). No heading, layer, item, Lean declaration, source or supplier added or removed; 10 layers at the merge base, 10 at the head.
- Uses named by the paragraph resolved in this README: §SR.3.4 in lines 852 and 868 (Layer 4); §SR.5.2 in lines 329, 347 and 470 (Layer 1) and 852, 868 (Layer 4). "CL.1, CL.4" is exact.
- Sources: no locator changed; the seeded sample lies wholly in untouched text and was not rechecked.
- Cross-roadmap citations resolved: 3 rows above, against main; SmoothRepresentationsOfLocalGroups is on main and earlier in the merge order.
- Library: the Lean file is unchanged; no library declaration is touched by the change.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark. Dependency check: `depcheck: 42 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request's text: title and description read in full against this head; the title holds (no layer of this folder is divided, and none of more than 8,000 characters is claimed to be); one small correction, C01. No section, declaration or supplier of this folder is added, removed or renumbered.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadraticPartII; nothing shared. The change adds no object. The other open pull request changing this folder merges cleanly with this one; no id this README cites is dropped. The ids of IgusaVarietiesAndTorsionConcentrationPartII and ReductiveGroups that this pull request and another both add are not cited by this folder.

Source independence: 1 passage compared with 0 sources, changed passages only, none shared (the new paragraph cites no source; set beside the three supplier targets it summarises, it is a paraphrase, with no run of shared words beyond the names of the objects); largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

Scope: mainstream mathematics — number theory. Headlines: Caraiani–Newton, arXiv:2301.10509 (preprint; no journal reference shown, v4 marked "accepted version"), counted with Allen et al., Annals of Mathematics 197 (2023), 897–1113, verified on the journal's page, which states the notions used. No cited author is the pull request's author.

## Not verifiable

- CN, ACC+, HLTT and the other sources of the untouched text were not reopened: the change does not touch what they are cited for.
- The journal references the README gives for AKT and the other sources beside ACC+ were not checked against their publishers' pages.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509). The README pins its numbering to v3; the arXiv page now shows a v4, marked "accepted version", with no journal reference.
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
