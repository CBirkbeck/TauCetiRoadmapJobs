# Review of DGAndStableInfinityCategories (pull request #7173 at c5ebbba)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review. The title and description agree with the unchanged folder, and the previous description correction is repaired. There are no small corrections and two carried format notes, neither blocking; the earlier questions for human reviewers remain.

## N01 — The presentability sentence in §4.4 still creates a forward dependency

In `TauCetiRoadmap/DGAndStableInfinityCategories/README.md`, lines 647–649, moving the presentability consequence to §5.3, where it is used, would remove §4.4's need for §5.1. There is no cycle; this remains an optional scheduling improvement.

## N02 — The general results remain grouped inside broader sections

The general results in §§2.2, 3.1 and 5.1 could have sections of their own for independent scheduling and later replacement by supplier citations. This remains the previous report's optional suggestion.

## Previous findings

The previous report at `c5ebbba` had no R findings.

- C01 — repaired: the description now says LocalizationOfDGCategories cites these results here and merges afterward; its §§1.1, 1.3 and 1.4 confirm that ownership.
- N01 — not repaired: §4.4, lines 647–649, still derives presentability from §5.1; carried as N01.
- N02 — not repaired: the general results remain inside §§2.2, 3.1 and 5.1; carried as N02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 projective weak equivalences and fibrations, cited by the revised ownership paragraph | disk complex `D = (𝔽₂ →id 𝔽₂)` in degrees 0, 1; `D → 0` | `H⁰(D) = ker(id) = 0`; `H¹(D) = coker(id) = 0`; target cohomology zero; each component onto zero | quasi-isomorphism and degreewise surjection: trivial fibration under the stated structure | none |

The rows for untouched statements stand as in the previous review, of `c5ebbba`.

Overlap check: re-read LocalizationOfDGCategories (#3788), §§1.1, 1.3, 1.4 and its ownership paragraph; it consumes the model structures and Toën description owned here. Earlier scope comparisons with EnhancedDerivedSheaves, DerivedInfinityCategories, EnrichedHomotopyTheory, RealizationAndSimpleMindedCollections, MonoidalModelCategories, DGAInfinity and ModelCategories stand as in `c5ebbba`; no new object or ownership is introduced.

Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against 18f1497a6cb5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

- Change: zero changed folder lines since `c5ebbba`; exact head confirmed; no changes outside the folder against the PR base; worktree clean.
- PR text: addition of a new roadmap, seven layers, Lean targets, suppliers, exclusions and the two explicitly unsourced §4.4 steps agree with the head; C01 repaired.
- Ownership citations: three consumer sections re-read at #3788; all four cited supplier sections (§§1.1–1.3, 5.1) exist here and match the described supply.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; no failed check set aside.
- Elaboration: fresh `lake env lean` run succeeds with ten `sorry` warnings only; no declaration changed, so the prior signature and one-tactic reviews stand.
- Sources: zero new or changed mathematical passages; no seeded locator is newly in scope, and no new source verification is claimed.
- Filed text: none found.

Source independence: changed passages only: zero roadmap passages changed, so zero new source comparisons; the prior wording and reuse checks stand. Largest source share remains Cohn as recorded previously; no layer was added, removed or reordered, so the arrangement comparison stands.

Research link: Layer 5 is Cohn's comparison (arXiv, 2013) of Tabuada's Morita homotopy theory of dg categories (2005) with `Perf(k)`-linear idempotent-complete stable ∞-categories, the setting of Blumberg–Gepner–Tabuada (2013, 2014) and of Toën's derived Morita theory (2007). Rests on the README's sources and on Cohn §5, read.

Scope: mainstream mathematics — Faonte (Theory Appl. Categ. 32, 2017) and Blumberg–Gepner–Tabuada (Geom. Topol. 17, 2013), journal references read on arXiv's listings; Toën (Inventiones, per its arXiv comment); Keller (ICM 2006 proceedings). Cohn's comparison is an arXiv-only preprint, counted together with these refereed sources for its notions.

## Not verifiable

- Earlier limitations stand: Hovey, Bondal–Kapranov, the printed numbering of Schwede–Shipley, Haugseng, some journal venues and §4.4 item 3; no newly needed text was unavailable.

## Source issues

Carried from the previous review; no source text was rechecked this round.

- **Misprint** in HA at Proposition 4.8.2.4 (2), p. 717: the source says tensoring by `E` acts on every ∞-category `M`; it should be a left `C`-tensored ∞-category `M`; affects nothing.
- **Misprint** in HA at the paragraph following Proposition 4.8.2.7, p. 718: the source says the local-algebra condition is an equivalence `A → E ⊗ E`; it should be `A → E ⊗ A`; affects nothing.
- **Misprint** in [HA](https://www.math.ias.edu/~lurie/papers/HA.pdf) at the proof of Proposition 4.8.2.10, p. 719: the source says the free-module functor tensors with `F`; it should be tensoring with the algebra `A`; affects nothing.

## For the human reviewers

- §4.4 items 2–3 explicitly lack sources for Yoneda embeddings as morphisms of Cohn's Notation 3.20 and pointwise-cofibrant replacement compatible with the action. The comparison theorem of §5.3 depends on both.
- The comparison theorem's only source is Cohn's preprint arXiv:1308.2587v2 (dated 12 Sep 2016 on its first page, no journal reference); an earlier review recorded an arXiv administrators' note of text overlap with arXiv:1001.2282.
- Nine general results in §§2.1, 2.2, 3.1, 3.2 and 5.1 also occur in the open roadmaps StableInfinityCategories, DerivedInfinityCategories and PresentableNCategories, named under Scope and ownership. Whichever merges second would cite the other.
