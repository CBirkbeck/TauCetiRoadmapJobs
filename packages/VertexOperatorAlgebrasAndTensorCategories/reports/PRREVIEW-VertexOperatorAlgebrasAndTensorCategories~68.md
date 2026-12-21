# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #7632 at cbec3f4)

**Verdict:** accepted

**Summary.** The incremental re-review finds no blocking defect: the coefficient dictionary now has an accurate commit-specific citation, and both previous remarks are repaired. There are no small corrections and one nonblocking grammar note. The previously identified code-reuse licence question remains for human review.

## N01 — The dictionary sentence needs a relative clause

In `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/README.md`, lines 3412–3413, “provides … and … preserve” needs “, which preserve” after the second declaration name.

## Previous findings

The previous report had no blocking findings.

- C01 — repaired: README lines 3409–3414 locate both coefficient dictionaries at Tau Ceti `234714a1a489a8e5fb9e014c0882eb7973da31ee`, in `TauCeti/Algebra/Vertex/Comparison/Fields.lean`; both declarations and their coefficient laws occur there.
- N01 — repaired: README lines 3388–3391 name the existing maintained-source subsection; the closing receipt, acceptance-procedure and contributor-credit paragraphs have been removed from the charter.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Coefficient preservation and mode indexing at the newly specified commit | Over ℂ, Y(a,0)=a·id, Y(a,−2)=2a·id, all other coefficients zero; a=1 | Original coefficients at (0,−2): (id,2id); native coefficients: (id,2id). Modes (−1,0,1,2): (id,0,2id,0) on both sides. | Equal; truncation bound N=2 | Citation repaired |
| The cited equivalence preserves coefficients in both directions | Same Y; zero family; forward/reverse conversion | Y returns coefficients (id,2id); native field returns modes (id,0,2id,0); zero returns zero in both directions. | Both inverse laws hold | No mathematical change |

Untouched statements and their adversarial rows stand as in the previous review of `0139ccf`.

- Source verification: the one revised source locator resolves in the local Git object at `234714a`; `IsRegular` (line 50), `toNativeFields` (84), coefficient laws (96, 102), inverse laws (130, 137), and `regularCoefficientsEquivNativeFields` (152) were read in `TauCeti/Algebra/Vertex/Comparison/Fields.lean`. This is explicitly not the dependency pin `f98bd9c`.
- Changed passages: 11 insertions and 26 deletions, README only; no target, source work, layer, supplier or Lean declaration added or removed. The eight seeded targets and their dependent mathematical statements are untouched. The renamed prose reference resolves to the heading at README line 3343.
- Cross-roadmap supplier citations in changed passages: 0; no supplier table is due. Ownership and the closest-roadmap audit are unchanged from the previous review; no file changes outside this folder.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; fingerprint report has 0 transitions and 0 record problems. No failures set aside.
- Independent dependency output: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD block)`.
- Independent `lake env lean` elaboration: exit 0, no diagnostics. Suggested.lean is unchanged and has 0 declarations, so signature comparisons and one-tactic probes are inapplicable; `core = true` remains present.
- Pull request title and description match this head: the commit-specific dictionary citation and relocation of working procedures and credit are stated; mathematical targets, Suggested.lean and metadata are unchanged. `git diff --check` passes.
- Filed text: none found.

Overlap check: the previous audit read TensorGroupActionsAndEquivariantization, AffineLieAlgebraTensorCategories, FiniteTypeAVOARealization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; its no-shared-ownership conclusion stands for these editorial repairs. No ownership claim or supplier citation changes.

Source independence: changed passages only; 1 mathematical passage compared with 1 source, the cited Tau Ceti file at `234714a`; no copied expression introduced. That file supplies the change's sole revised locator. The other changes replace procedural prose and an internal pointer; no layer is added, removed or reordered, so the previous arrangement comparison stands.

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change concerns porting the field calculus (Layers 0–1) they rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

Scope: mainstream mathematics — the change adds no target; its one new source is Frenkel, Séminaire Bourbaki exposé 875 (1999–2000), read on arXiv with the seminar's heading. Headline sources as before: Huang, Commun. Contemp. Math. 10 (2008); Zhu, J. Amer. Math. Soc. 9 (1996), venues verified earlier in publisher records.

## Not verifiable

- None within the incremental review's scope; the author's historical validation receipts were not independently reproduced.

## Source issues

- none

## For the human reviewers

- Licence: README's charter directs porting proof blocks from `jcguu95/Lean_VOA`, an Apache-2.0 fork of Popov–Rastelli's repository owned by the pull request's author. Compatibility of that code reuse with the project's licence remains for human review.
