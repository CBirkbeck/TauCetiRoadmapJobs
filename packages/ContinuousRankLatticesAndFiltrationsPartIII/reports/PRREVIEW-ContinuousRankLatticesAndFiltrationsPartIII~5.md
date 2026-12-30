# Review of ContinuousRankLatticesAndFiltrationsPartIII (pull request #7443 at 10dd52d)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of 7 changed lines of the README: the overview and the scope section no longer mention ContinuousRankLatticesAndFiltrationsPartII, and every sentence that remains is true of ContinuousRankLatticesAndFiltrations as it stands at its open head; no statement, target, `*Needs:*` line or Lean declaration changes, and the title and description still describe the head. Two points remain for the human reviewers: the unrefereed source that carries Layers 1 and 5–7, and the licence of the Lean development the statements follow.

## Previous findings

- The previous report had no finding (no R-numbered remark), no small correction and no format note; nothing is carried.

## Verified sound

The changed passages, against the head:

- Overview: "Three neighbours place the roadmap." is followed by three bullets (ContinuousRankLatticesAndFiltrations, Mathlib, Tau Ceti); the count agrees.
- Scope and ownership, first related-statements bullet: ownership of the class of val-preserving maps and of 6.1 and 6.2 is unchanged; 6.1(a) does derive f(⊥) = ⊥ from 3.1(a) and 6.1(b) the bound from 2.2(h) (README, routes of 6.1). ContinuousRankLatticesAndFiltrations §3.4 (open head 3a74aa8) lists "every monotone f with val′∘f = val and f(⊤) = ⊤ (C = 1)" as the first of three cases, notes f(⊥) = ⊥ there, and gives the class no name: the sentence is true.
- Second bullet: Layers 3–8 of ContinuousRankLatticesAndFiltrations are square-integrable filtrations and their operations, the joint rank measure, the L² distance, completeness and density, convolution, integrated degrees: the sentence is true.
- What the change removes: three sentences and one overview bullet about ContinuousRankLatticesAndFiltrationsPartII (a related roadmap, never a supplier; no section here needed one of its sections). No mention of it remains in README.md or Suggested.lean, the description names it nowhere, and its README at its open head does not cite this roadmap, so nothing dangles on either side. No ownership passes with the removal: the class and the facts of 6.1 and 6.2 stay here.
- The changed passages are in the overview and in `## Scope and ownership`; no changed section carries a `*Needs:*` citation of another roadmap, so no citation table is owed.

Adversarial table (the diff changes no statement; rows for the statements the changed text cites):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1(a): a val-preserving f has f(⊥) = ⊥ (via 3.1(a)) | chains {0<1}, val = id, f = id; [0,1] → [0,2] inclusion; f ≡ ⊤ on {0<1} | id: val′(f(0)) = 0, so f(0) = 0; inclusion: f(0) = 0 though f(⊤) = 1 ≠ 2; constant: val′(f(0)) = 1 ≠ 0, not val-preserving | holds; the constant map is excluded by val′∘f = val | none |
| 6.1(b): rd′(f(a), f(b)) ≤ rd(a, b) (via 2.2(h)) | subspaces of 𝔽₂², f sends every line to ℓ₁, fixes 0 and 𝔽₂² | (ℓ₂, ℓ₃): 0 against 2; (0, ℓ₂): 1 against 1; (ℓ₂, 𝔽₂²): 1 against 1 | holds, strict on (ℓ₂, ℓ₃), sharp on comparable pairs | none |
| ContinuousRankLatticesAndFiltrations §3.4, first case, as the scope bullet describes it | C = 1 in val′(f(a)) − val′(f(b)) ≤ C·(val(a) − val(b)) for b ≤ a | with val′∘f = val both sides equal val(a) − val(b): equality with C = 1 | "one case of its maps of controlled rank" is accurate | none |

The rows of the other statements stand as in the previous review, of `941929c`.

- Automatic checks at this head: all passed. Dependency check: `depcheck: 168 roadmaps, 1163 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`: 12 `sorry` warnings and nothing else (the file is unchanged since `941929c`).
- No file changes outside the folder; no fingerprint of an existing unit changes (the roadmap is new to main); `metadata.toml` is `math.RA`, `core = true`.
- Cross-roadmap citations resolved: 2 in the changed passages (ContinuousRankLatticesAndFiltrations §3.4 and Layers 3–8, both at its open head); none found nowhere; no open pull request drops an id this README cites, and none changes this roadmap.
- Seeded sample: none of its targets lies in a changed passage; the previous review's checks of them stand.
- Pull request's text: title and description read against the head; no sentence is contradicted and the change needs no statement in them (it removes mentions of a related roadmap the description never named).
- Filed text: changed passages only (the overview's list of neighbours and two scope bullets); the filed text names no ContinuousRankLatticesAndFiltrationsPartII, so nothing filed is touched; departures: none.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, VonNeumannAlgebras; the maps with val′∘f = val and f(⊤) = ⊤ are used in ContinuousRankLatticesAndFiltrations §3.4 and the class and its facts are owned here; modularity of projection lattices stays with VonNeumannAlgebras; nothing else shared.

Source independence: changed passages only — the three changed passages are the roadmap's own bookkeeping prose (a count of neighbours, two scope bullets) and cite no source, so no new comparison; the earlier result stands (9 passages compared with 2 sources, none shared; largest share LSABC26, 22 of 29 locators; contents compared with LSABC26: independent).

Research link: Layers 2–4 are Birkhoff's metric lattices and von Neumann's continuous geometries (Loc10, Definition 3 and Lemma 4, crediting Birkhoff's Lattice Theory); Layers 1 and 5–7 are the lattice lemmas the Lean development LSABC26 (Sernau, after Alpöge et al., 2026) uses for filtrations and subbundles. Rests on the README's sources.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: Layers 1 and 5–7 are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: lattice theory. Loc10 is arXiv 1005.5155v1, no journal. Sernau, Alpöge et al., Lochmann: none is the author of the pull request.

## Not verifiable

- The description's sentence on how many review rounds preceded the port: it concerns the process and not the change, and nothing in the repository shows it.
- Ownership against ContinuousRankLatticesAndFiltrationsPartIV: its scope was not read again in this round; the change adds no object another roadmap could own.

## Source issues

- none

## For the human reviewers

- Scope: 1.1, 1.2, 5.3, 6.2, 7.1 and 7.2 are located only in LSABC26, an unrefereed Lean repository; the uniqueness in 6.2, the general rate in 7.2 and sections 3.3 and 4.1 are the roadmap's own formulations.
- Licence: the Lean statements follow lsernau/abc-lean, src/Lib/ValuedLattice (Basic.lean, Closure.lean, OuterMeasure.lean), with other names and binders; its NOTICE says Apache 2.0, its README "Copyright 2026 Anthropic PBC".
