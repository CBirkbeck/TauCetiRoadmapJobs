# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at 6f6331f)

**Verdict:** accepted

**Summary.** Accepted: the prerequisite lines of §1.6 and §1.6b now list the sections their text uses, without closing a cycle, and the fingerprint record classifies all fourteen changes against the base. One small correction remains, not blocking: the description's validation paragraph still describes the previous head. There are no format notes and nothing is left for a human to decide.

## C01 — The description's validation paragraph describes the previous head, not this one

A reader of the description is told the record holds something it no longer holds. The paragraph opens “Self-check of 0c236c6516436fe7505fcf071e4ea282e0fcaf91” and says the fingerprint checker “reports four editorial scheduling transitions”, and later that “This repair … records four editorial scheduling transitions”. At this head the two record files hold no such entries: `goals/fingerprint-changes/VertexOperatorAlgebrasAndTensorCategories-52a46c2b.toml` now classifies Layers 0–3 against the base, and the other file the three strengthened sections and Layers 4–10. The description also does not say that the prerequisite lines of §1.6 and §1.6b changed.

Restate the paragraph for this head: the record is cumulative against the base, fourteen transitions, eleven editorial and three strengthened (§§4.0a, 5.3a and 7.3); and add that §1.6 now needs §§1.3, 1.3a, 1.3b and 1.6a, and §1.6b needs §§1.6 and 1.6a.

## Previous findings

The previous report had no finding; its two small corrections are accounted for here.

- C01 — repaired: §1.6 reads “*Needs:* §§1.3, 1.3a, 1.3b, 1.6a; the prerequisites at the start of this layer.” and §1.6b reads “*Needs:* §§1.6, 1.6a; the prerequisites at the start of this layer.”
- C02 — repaired: the two record files now partition the fourteen base-to-head transitions (4.0a, 5.3a, 7.3 strengthened; Layers 0–3 by entry and Layers 4–10 by the roadmap entry, editorial), and the repository's check on the merge with `main` reads 11 editorial, 3 strengthened, 0 unclassified, 0 problems. The description's wording is C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| needs of §1.6 and §1.6b (changed lines) | follow each listed section's own needs and the inputs its text names | 1.6 → {1.3, 1.3a, 1.3b, 1.6a}; 1.3b → {1.2b, 1.3a}; 1.2b → 1.2; 1.6a → 1.2; 1.6b → {1.6, 1.6a}; none returns to 1.6 or 1.6b | acyclic; order 1.2, 1.2b, 1.3, 1.3a, 1.3b, 1.6a, 1.6, 1.6b | none |
| each added need is used by the text | §1.6: restricted-dual pairing, bidual, 1.6a mode convention; §1.6b: embedding of 1.6a's operators | A_r is defined through the 1.3 pairing and uses “1.3's actual bidual isomorphisms”; Ω_r coefficient “in the ordinary mode convention of 1.6a”; 1.6b embeds “the ordinary intertwiners of 1.6a” | every listed section is used; none listed idly | none |
| §1.6 Ω_r coefficient in the convention Y_n z^(−n−1) of §1.6a (cited by the new line) | expand exp(xL(−1))·Y(w₁,e^ζx)w₂ at x^(−m−1) | −n−1+j=−m−1 gives n=m+j, factor exp(−(m+j+1)ζ): the README's formula; m=−1, j=0 on commutative V: factor exp(0)=1, value ab on both sides | formula depends on 1.6a's convention only | none |
| §1.6a vacuum-coefficient equivalence I(V,A;B) ≃ Hom_V(A,B) (cited by both new lines) | V=ℂ, A=ℂᵃ, B=ℂᵇ; A=0 | L(−1)1=0 forces Y(1,z) constant, so only the mode −1 survives: I has dimension ab, Hom has dimension ab; A=0: both 0 | agrees; needs nothing of 1.6 or 1.6b | none |
| fingerprint record against the base | 14 changed units | Layer0 `9ff89349877f→f0d156f5bc54`, Layer1 `cbb238ac119a→28f534367ad5`, 7.3 `2e3d60de947d→deee7fbdef6e` in the files equal the computed transitions; 4+3+7=14 | 11 editorial, 3 strengthened, 0 unclassified | none |
| kind of Layer 1 (`editorial`) | the two changed lines | they name sections the paragraph of §1.6 and the last sentences of §1.6b already used at the base-to-head text; no hypothesis or conclusion changes | editorial is right | none |

Rows for untouched statements stand as in the previous review, of `0c236c6`.

No changed section cites another roadmap, so no table of supplier citations is owed.

- Incremental scope: 4 changed lines, the prerequisite lines of §1.6 and §1.6b; no section, target, source or Lean declaration added. No target of the seeded sample falls in the changed passages.
- Source locators checked against the text: 0 new (the diff adds or changes none).
- Cross-roadmap citations resolved: 0 in the changed passages. Library declarations opened: 0.
- Base comparison: 11 layers at the merge base, all kept with their ids and titles; 0 headings removed.
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Dependency check: `depcheck: 169 roadmaps, 955 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exited 0 with no output; the file is unchanged since the previous review and has no declaration to probe.
- Outside the folder: only the pull request's own FiniteTypeAVOARealization folder and its two fingerprint record files. `metadata.toml` keeps `topic = "math.QA"` and `core = true`.
- Filed text: none found.

Overlap check: read TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms; nothing shared. The diff changes no ownership; the two other open revisions of this folder merge cleanly with this head and drop no cited id.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are lists of this roadmap's own section numbers), none shared; no layer added, removed or reordered, so the arrangement was not compared again and the largest share was not recounted.

Research link: the endpoints are Huang's modular tensor category theorem for strongly rational VOAs and the Huang–Lepowsky–Zhang logarithmic tensor theory; 10.4 is the class of VOAs in which Creutzig–Gannon–Yang (2026 preprint) realise modular fusion categories of sl_N type. Rests on the README's summary and the paper read.

Scope: mainstream mathematics — the change adds one predicate, a conjunction of the standard notions simple, self-contragredient, rational, C₂-cofinite, which the README's refereed sources (Huang, J. Pure Appl. Algebra 100 (1995), J. Algebra 182 (1996), as its References give them) use; its name is from the arXiv preprint 2611.41450v2, read there, unpublished; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- none within the incremental scope; source statements outside the changed passages were not certified again.

## Source issues

- none

## For the human reviewers

- none
