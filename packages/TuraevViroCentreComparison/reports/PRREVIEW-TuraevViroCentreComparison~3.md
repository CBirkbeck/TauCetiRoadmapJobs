# Review of TuraevViroCentreComparison (pull request #6718 at 930351e)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review of the unchanged folder. There are three small corrections and two format notes, including an explicit statement that the pull request adds a new roadmap. The previous source-access limitations and observations for human reviewers remain.

## C01 — The core-area metadata key is still missing

`TauCetiRoadmap/TuraevViroCentreComparison/metadata.toml`, line 1, contains only `topic = "math.GT"`. This topology and tensor-category roadmap is skipped by workers selecting core work. Add `core = true`.

## C02 — Preservation of the distinguished rank follows from ribbon equivalence

In §3.1, README lines 373–375, “a ribbon equivalence of their inherited centres that preserves the distinguished rank” imposes a redundant premise. By §0.1, D is the Gauss sum Δ₊; ribbon equivalence preserves simple dimensions and twists, hence D. Write “a ribbon equivalence of their inherited centres (which preserves the distinguished rank)” and retain the following caution about braided-only equivalences.

## C03 — The description should say that this adds a new roadmap

The opening “Specify the natural monoidal comparison” and the subsequent account of repairs do not explicitly say whether this revises a roadmap on main. Against the merge base, all three files in `TauCetiRoadmap/TuraevViroCentreComparison/` are additions: 505 README lines, 44 Lean lines and one metadata line. Open with “Add a new TuraevViroCentreComparison roadmap for the natural monoidal comparison of the TV state-sum TQFT with the surgery TQFT of its inherited ribbon centre.”

## N01 — The geometric prerequisites could be named directly

The needs lines of §§2.1–2.2, README lines 301–304 and 332–334, reach the geometric gluing inputs through §0.2. Naming `GeometricTopology §§1.3 and 5.2` there would make those inputs explicit.

## N02 — Two library names omit their namespace

In README line 478, write `CategoryTheory.Center` and `CategoryTheory.Center.forget`; those are the declarations in `Mathlib/CategoryTheory/Monoidal/Center.lean`, lines 72 and 325.

## Previous findings

The preceding report had no blocking findings; the three repairs it recorded remain present:

- R01 — repaired: §0.2, lines 97–103, imports the surgery functor and its descent from ModularFunctorsAndAnomalyReconstruction and specializes them to Z(C).
- R02 — repaired: §1.1, lines 161–208, states enriched-diagram presentation, isotopy completeness and the typed-coupon adapters as construction targets.
- R03 — repaired: `Suggested.lean`, lines 31–42, constructs `imageEquiv` and proves its application identity; neither body contains `sorry`.
- C01 — not repaired: metadata still has only the topic; carried as C01.
- C02 — not repaired: §3.1 still separately assumes preservation of the distinguished rank; carried as C02.
- N01 — not repaired: §§2.1–2.2 still refer to geometry through §0.2; carried as N01.
- N02 — not repaired: the supplier paragraph still uses the unqualified centre names; carried as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 range transport, described in the PR; `imageEquiv_apply` | Over ℚ: p = [[1,0],[0,0]], T = [[1,0],[1,2]], q = [[1,0],[1,0]], x = (3,0) | Tp = qT = [[1,0],[1,0]]; p²=p, q²=q; transported x = Tx = (3,3), and q(Tx)=(3,3) | specified intertwiner preserves the ranges | none |
| §3.1 rank preservation (C02) | Toric-code dimensions (1,1,1,1), twists (1,1,1,−1); relabel simples by (4,2,1,3) | Before: 1+1+1−1=2; after: −1+1+1+1=2; both equal D | consistent with rank being a ribbon invariant | C02 |

The remaining adversarial rows stand as in the previous review of `930351e`; no mathematical statement changed.

- Sources: 0 new locators or changed sampled targets; the seven-target seeded sample stands as reviewed at `930351e`.
- Library: reopened `CategoryTheory.Center` and `CategoryTheory.Center.forget`, `Mathlib/CategoryTheory/Monoidal/Center.lean`, lines 72 and 325.
- Cross-roadmap citations: no changed citations; the previous 20-row audit stands. No outside-folder changes or fingerprint transitions.
- Dependency check: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against d5c1847be2bf`; open suppliers resolved at TuraevViroStateSum a90209d, ModularFunctorsAndAnomalyReconstruction 793ff6f and ReshetikhinTuraevSurgeryInvariants 25ff4f0.
- Automatic checks: full gate rerun: all checks OK, including dependency, supplier-gap and section checks; supplied targeted-build result passed. No false positives set aside.
- Elaboration: `Suggested.lean` passes with no errors or warnings; a separate `#check @name` probe of both declarations also passes, and its types retain all field/module binders and the intertwining hypothesis. No signatures changed.
- Filed text: none found.

Overlap check: unchanged from the previous review, which read ModularFunctorsAndAnomalyReconstruction, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, GradedCentresAndHQFTComparison, BraidedFusionAndModularData and DiagrammaticCoherence. The surgery functor belongs to ModularFunctorsAndAnomalyReconstruction; the centre Gauss value, decorated state sums and comparison belong here. No new overlap is introduced.

Source independence: changed passages only; 0 roadmap passages changed, so no new source-text comparison was needed. Layers and their order are unchanged; the previous comparison with TV (largest locator share, about two thirds) stands. The earlier inability to read [Tu] remains a limitation of this review.

Research link: The headline is Turaev–Virelizier's theorem (arXiv:1006.3501, Theorems 11.1–11.2, 2010/2013) that the state-sum TQFT of a spherical fusion category is the Reshetikhin–Turaev TQFT of its centre, resting on Müger's modularity of the centre; EGNO (2015) §8.27.9 records it. Rests on the sources read and the README.

Scope: mainstream mathematics — the comparison is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, §8.27.9 (read in the authors' copy); its proof is the arXiv preprint 1006.3501; diagram moves in Turaev, Publ. Math. IHÉS 77 (1993) (read on Numdam); surgery TQFT in Turaev, de Gruyter 2010 (publisher's DOI page resolved, text not read). No cited work is the pull request author's.

## Not verifiable

- Carried from the previous review: [Tu], *Quantum Invariants of Knots and 3-Manifolds* (2010), III.3, IV.1.4, IV.1.8–1.9, IV.2.1.3, IV.6.6, IV.9.2.1, IX.3.1 and IX.8.2 were not checked against the book itself; only its publisher page was accessible.
- Carried from the previous review: TV Figure 9 and T93 Figures 14–16 were absent from the text extraction; pre-twist changes were checked in surrounding prose. The author's description of obtaining and inspecting PDFs is not independent source verification by this review.

## Source issues

- **Misprint** in TV at Lemma 15.1, proof, printed page 64: the source says the centre Hom space is the image of an involutive endomorphism π; it should be idempotent, as Lemma 10.2 states; affects nothing.

## For the human reviewers

- Not tested: Turaev's 2010 book, cited for the comparison criterion (III.3), handle modules and nondegeneracy (IV) and enriched diagrams (IX), could not be read; its locators in §§0.2, 1.1 and 3.1 are unchecked against its text.
- Scope: the README restricts to characteristic zero (Conventions) while TV Theorems 11.1–11.2 hold over any algebraically closed field with `dim C ≠ 0`; the README states this and attributes it to the suppliers' hypotheses.
- The README's last line and the module docstring of `Suggested.lean` carry a credit to AI tools, and the docstring an author e-mail address.
