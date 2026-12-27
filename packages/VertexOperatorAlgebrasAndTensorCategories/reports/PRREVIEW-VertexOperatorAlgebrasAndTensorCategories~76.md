# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at 6f6331f)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the description's validation paragraph, the one point that review left open, now describes this head (fourteen fingerprint transitions, eleven editorial and three strengthened, and the new prerequisites of §1.6 and §1.6b). One small correction, not blocking: the description speaks of "Suggested.lean's three declarations" without saying which of the two files it means. There are no format notes and nothing is left for a human to decide.

## C01 — "Suggested.lean's three declarations" does not say which file, and this roadmap's file has none

The description's validation paragraph says "Suggested.lean's three declarations remain admitted roadmap signatures." The pull request touches two roadmaps. `TauCetiRoadmap/FiniteTypeAVOARealization/Suggested.lean` has three theorems (the prime progression and the two signed-sequence statements); `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` declares nothing, its docstring saying which carriers the headline theorems lack. A reader of the sentence could take the revised VOA roadmap to carry three admitted statements.

Naming the file would settle it: "The three declarations of FiniteTypeAVOARealization's Suggested.lean remain admitted roadmap signatures; the VOA roadmap's Suggested.lean is unchanged and states none."

## Previous findings

The previous report had no finding; its one small correction is accounted for here.

- C01 — repaired: the description now reads "Self-check of `6f6331f…`", "classifies all fourteen base-to-head transitions as eleven editorial layer changes and three strengthened interfaces (§§4.0a, 5.3a and 7.3)", and "Section 1.6 now needs §§1.3, 1.3a, 1.3b and 1.6a; §1.6b now needs §§1.6 and 1.6a".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §10.4, strongly rational implies moderately rational (the section the description names as supplied) | V=ℂ1 with ω=0; rank-one Heisenberg VOA | ℂ1: simple, V′≅V, modules are vector spaces so completely reducible, C₂(V)=0 so dim V/C₂=1: both predicates hold. Heisenberg: V/C₂(V)≅ℂ[x], infinite-dimensional: both fail | implication holds; the predicate drops only CFT type | none |
| needs of §10.4 as the description gives them ("simplicity, contragredient and transport sections") | each listed id against its heading | §§0.2 (simple), 0.2a (carrier), 1.1, 1.2, 1.2a (transport along isomorphisms), 1.3, 1.3a (contragredient), 4.0 (C₂): all earlier than Layer 10; none needs 10.4 | acyclic, each used by the text | none |
| description: §4.0d needs §4.0c, §7.3 needs §7.2 | the two `*Needs:*` lines at this head | 4.0d: "§4.0c; JetSchemesAndArcSpaces §§0.2, 1.1–1.5, 2.4"; 7.3: "§7.2; the prerequisites at the start of this layer" | as described | none |
| description: fourteen transitions, eleven editorial, three strengthened | the two record files and the check on the merge with `main` | record: 3 strengthened sections + 4 editorial sections (Layers 0–3) + 1 roadmap entry covering 7 (Layers 4–10) = 14; check: 11 editorial, 3 strengthened, 0 unclassified, 0 problems | as described | none |
| description: Lean files unchanged since `f2b3b7c` | diff of every `.lean` file, the manifest and the toolchain between that commit and the head | 0 files differ | as described | none |

Rows for untouched statements stand as in the previous review, of `6f6331f`.

No section changed since the previous review, so no table of supplier citations is owed.

- Incremental scope: 0 changed lines in the folder since `6f6331f`; no section, target, source or Lean declaration added. No target of the seeded sample falls in a changed passage.
- The pull request's text against the head: title and every sentence of the description about this folder checked; 114 headings added and 0 removed against the base, 11 layers kept with ids and titles, 79 added `*Needs:*` lines (the description counts 76 formerly unlabelled ones, the rest being changed lines), §10.4 present with its reference in the References, no supplier roadmap added or dropped (JetSchemesAndArcSpaces, ModularFormsPartII and VectorValuedModularFunctions are cited at the base as well). The commit the description calls the pull request's base is a later commit of `main` than the merge base `eb98a10`; the README is identical at both.
- Source locators checked against the text: 0 new. Library declarations opened: 0. Cross-roadmap citations resolved: 1 (the §4.0d line above, unchanged since the previous review).
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Dependency check: `depcheck: 168 roadmaps, 955 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exited 0 with no output; the file has no declaration to probe.
- Outside the folder: only the pull request's own FiniteTypeAVOARealization folder and its two fingerprint record files. `metadata.toml` keeps `topic = "math.QA"` and `core = true`.
- Filed text: none found.

Overlap check: read TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms; nothing shared. The two other open revisions of this folder merge cleanly with this head and drop no cited id.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); no layer added, removed or reordered, so the arrangement was not compared again and the largest share was not recounted.

Research link: the endpoints are Huang's modular tensor category theorem for strongly rational VOAs and the Huang–Lepowsky–Zhang logarithmic tensor theory; 10.4 is the class of VOAs in which Creutzig–Gannon–Yang (2026 preprint) realise modular fusion categories of sl_N type. Rests on the README's summary and the paper read.

Scope: mainstream mathematics — the change adds one predicate, a conjunction of the standard notions simple, self-contragredient, rational, C₂-cofinite, which the README's refereed sources (Huang, J. Pure Appl. Algebra 100 (1995), J. Algebra 182 (1996), as its References give them) use; its name is from the arXiv preprint 2611.41450v2, read there, unpublished; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The description's reports of the author's own runs (the section checker against the stated base, `gen_goals.py --validate`, `git diff --check`, the linked build) were not rerun as the author ran them; the section check and the elaboration run here agree with them.
- Source statements outside the changed passages were not certified again.

## Source issues

- none

## For the human reviewers

- none
