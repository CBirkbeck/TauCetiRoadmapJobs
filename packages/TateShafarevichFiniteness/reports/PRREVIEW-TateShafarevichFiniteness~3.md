# Review of TateShafarevichFiniteness (pull request #7619 at 2eda4ea)
**Verdict:** accepted

**Summary.** Accepted: the two-line repair introduces no mathematical change, and no blocking finding remains. The previous title and supply-description corrections are repaired; one small correction to the description and one inherited format note remain. The checks pass; the human reviewers retain the licence question, and a fresh source-wording comparison was unavailable.

## C01 — The description does not explicitly identify this as a new roadmap

A reader should be told whether this adds a roadmap or revises one. The description says “This roadmap reduces the Tate–Shafarevich finiteness conjecture”, but never states that `TauCetiRoadmap/TateShafarevichFiniteness/` is absent from the base: the change adds all three files, 698 lines. Start that sentence with “This pull request adds a new roadmap reducing the Tate–Shafarevich finiteness conjecture”.

## N01 — Three Checks and 3.2(a) still omit inputs from their Needs lines

In `TauCetiRoadmap/TateShafarevichFiniteness/README.md`, the Checks at lines 72, 137 and 246 use 1.1, 2.4 and 3.1 respectively; 3.2(a) uses `TauCeti.AddCommGroup.maxDivisible` (supplier entry, line 360). These could be added at lines 67, 130 and 242, identifying Check-only inputs. This is the previous N01, unchanged.

## Previous findings

The previous report had no R-findings.

- C01 — repaired: README line 3 now attributes the torsor points and pairing increments to the manuscript; the description no longer attributes them to the roadmap's title.
- C02 — repaired: the description now says “states results belonging to” the three earlier roadmaps' layers, rather than claiming to supply those roadmaps.
- N01 — not repaired: the three Needs lines remain unchanged; repeated above as a nonblocking format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 reduction cited by the revised Summary | zero abelian variety; empty product | Ш = 0; degree = n = empty lcm = 1; bound 1 kills 0 | consistent | none |
| 1.2 Check named in N01 | φ = [2], ψ = id; x of order 2 | φ_*(x) = 2x = 0; x belongs to Ш[2]; kernel bound equals 2 | consistent | N01 only |
| 2.1 symmetry Check named in N01 | E, L = O((P)), 2P ≠ 0 | inverse pullback = O((−P)); class difference corresponds to −2P ≠ 0; symmetry predicate false | consistent | N01 only |
| 3.2 first Check named in N01 | E: y² = x³ − x, p = 2; settled point and Ш inputs | (ℤ/2)² ⊗ ℚ₂/ℤ₂ = 0; Ш[2^∞] = 0; Sel = 0; corank = rank = 0 | consistent | N01 only |
| 3.2(a), maximal divisible subgroup named in N01 | split group S = ℚ₂/ℤ₂ ⊕ ℤ/2, D = first summand | Div(S) = D; S/D = ℤ/2, cardinality 2; second summand has no nonzero divisible subgroup | consistent | N01 only |

The untouched statement checks stand as in the previous review of `1d0454c`; the seeded sample contains no changed theorem or locator.

- Source locators: 0 freshly verified; the changed Summary adds no source or target, and manuscript retrieval did not provide text.
- Library declaration opened: `TauCeti.AddCommGroup.maxDivisible`, `TauCeti/GroupTheory/Divisible/MaxDivisible.lean:108`, is the supremum of divisible subgroups.
- Description citations: SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3, SelmerIwasawaCohomology Layer 2 resolved on main; KatoEulerSystems §7.9, lines 3015–3020, uses the abelian direct-limit Selmer group.
- Change checked: one Summary sentence repaired; Lean unchanged; three new files against the base; no outside-folder changes; `core = true` present.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; no fingerprint transition requires classification.
- Dependency check rerun: `depcheck: 63 roadmaps, 227 edges, 0 problem(s)`.
- Section check rerun: `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration rerun: `Suggested.lean` succeeds; only four `declaration uses sorry` warnings, at lines 161, 234, 244 and 289. No signatures changed.

Overlap check: read the main-branch scopes of EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AbelianVarietiesOverFiniteFields and CyclicCoverDescent; no new shared object. The previous ownership audit stands. Searching open and main roadmaps for pairing increments and mean flags found only this roadmap's exclusion and consumer discussion.

Source independence: changed passages only; one rewritten Summary sentence inspected, 0 passages compared with source text this round because OAI26TSF was unavailable. No layers were added, removed or reordered; the previous arrangement comparison stands (OAI26TSF, 17 of 25 source citations). No reused figure, table or Lean declaration was added.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OpenAI's 2026 manuscript OAI26TSF rests its claimed proof of the Tate–Shafarevich conjecture (Cassels; Tate, as its introduction cites them); Layer 3 is its Corollaries 1.8 and 30.1 on p^∞ descent. Rests on OAI26TSF §§1, 1.2, 1.5 and 30, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the headlines are OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1, an unrefereed preprint read in github.com/openai/math, built on its arithmetic tensor geometry (§1.3). Field: number theory. No author matches CBirkbeck.

## Not verifiable

- OAI26TSF: retrieval by author, exact title and year found no legal source; the changed Summary could not be compared freshly with its wording. Earlier locator verification is retained, not claimed as rerun.
- The previous limits remain: OAI26lib ShaAV/NoSimpleBad.lean, ShaAV/NoBad.lean and lean/docs/386.md were not read; OAI26ERH Theorem 1.1 and OAI26RHE Theorem 3.5 were checked only through OAI26TSF's citations.

## Source issues

- none

## For the human reviewers

- Licence: `specClosure`, `specGalois`, `GeometricPoints` and its Galois action in `TauCetiRoadmap/TateShafarevichFiniteness/Suggested.lean` are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0 (“The Formal Conjectures Authors”); a docstring credits it.
- Not tested this round: OAI26TSF, the most-cited source, could not be retrieved for the changed Summary's wording comparison. The previous review's source and contents comparison remains the evidence for unchanged passages.
