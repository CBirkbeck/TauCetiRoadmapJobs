# Review of LocalAnabelianGeometryPartII (pull request #9705 at afb6f2c)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental AI review. The folder is unchanged since `d85e53f`, and the current title and description accurately identify its scope and reference edits. One small correction and one format note remain on text this pull request does not touch; they belong in a separate change. The earlier source-access limitations and question about higher-dimensional coverage remain for human reviewers.

## C01 — Untouched text: `Suggested.lean`, line 71, duplicates the pinned absolute upper filtration

The headline theorems use a second copy of a library object. `TauCetiRoadmap/LocalAnabelianGeometryPartII/Suggested.lean`, line 71, defines `localAbsoluteUpperRamificationGroup`; README line 100 says it “keeps a copy”. The pin already defines `TauCeti.localAbsoluteUpperRamificationGroup` in `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`, line 115. Unfolding its finite-level adapter (`TauCeti/NumberTheory/LocalField/Herbrand/FiniteGalois.lean`, line 61) gives the same construction. In a separate change, import the library module, use its declaration in the headline theorems, and remove the duplicate definition and the wording about keeping a copy.

## N01 — Untouched text: README §3.3, line 532, uses two undefined residue indices

In `TauCetiRoadmap/LocalAnabelianGeometryPartII/README.md`, define `n₁₂` and `n₂₁` as the representatives of `n₁ − n₂` and `n₂ − n₁` in `[0, N₀)`, as in Abrashkin 2010, §5.2 before Proposition 5.2.

## Previous findings

The review of `d85e53f` had no findings. Its remaining minor remarks:

- C01 — not repaired: `Suggested.lean` still defines the copy at line 71; carried as C01 above, for a separate change.
- N01 — not repaired: §3.3 still writes `n = min(n₁₂, n₂₁)` without defining those indices; carried as N01 above.
- N02 — not repaired: README line 125 still cites “§1.4, p. 8”. Not re-raised: the available arXiv version has different pagination, so the proposed published-page correction was not independently verified.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.5, cited in the PR description: conjugation induces the filtered isomorphism | `K = K′ = 𝔽_p((t))`, `p = 2, 3`; `G = id`, `e = e₀ = id` | `G(τ)(y) = τ(y) = e(τ(e⁻¹(y)))`; `G(G_K(v)) = G_K(v)` for every `v` | Identity satisfies every clause in both cases | none |
| C01: the absolute upper filtration definition | Identity automorphism, every finite Galois `M`, any allowed `v` | Both definitions restrict `1` to `1 ∈ G_M(v)`; both membership conditions are `∀ M, τ∣M ∈ G_M(v)` | Same intersection after unfolding the adapter | Separate cleanup |
| N01: residue indices before Proposition 5.3 | `N₀ = 5`; `(n₁,n₂) = (0,−1)` and `(0,0)` | Residues `(1,4)`, minimum `1`; residues `(0,0)`, minimum `0` | The suggested definitions give the intended residues | Separate clarification |

The rows for untouched statements stand as in the previous review, of `d85e53f`.

- Incremental diff: 0 lines; all 15 seeded targets unchanged. Against the merge base: only the Scope item and References entry change; 12 layers and all Lean declarations retained.
- Source checks: no new locator; two earlier notes inspected against Abrashkin 2010, arXiv 0907.3035v1, §1.4 and §5.2. No published-page correction inferred from preprint pagination.
- Pinned declarations opened: absolute filtration (`TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean:115`) and its adapter (`TauCeti/NumberTheory/LocalField/Herbrand/FiniteGalois.lean:61`); all six elaborated signatures read, including both retained `Invertible 2` binders.
- Cross-roadmap checks: both named consumers retain the stated ownership; all eight Part II ids referenced by Part III exist. No changed section has a supplier citation requiring a new citation table.
- Dependency check: `depcheck: 160 roadmaps, 1074 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration and the targeted build both passed with only three `sorry` warnings, at lines 101, 128 and 174.
- Automatic checks report no build, dependency, section or supplier-gap failure; the TeX scan is addressed below. No changed fingerprint, no changes outside the three declared roadmap folders, and `core = true` remains present.
- Filed text: none found.

PR text check: the title describes the two added roadmaps; the description explicitly says this existing roadmap's Scope item and References entry now point to them. That is the entire change to this folder. No section, target, Lean declaration or supplier is removed or added here; no correction to the PR text is needed for this folder.

Overlap check: read FieldOfNorms, FilteredLocalGaloisGroups, LocalAnabelianGeometry and RamificationOfCompleteDiscretelyValuedFields, including the listed open revisions, and the two companion roadmaps. Their respective ownership remains APF fields of norms, filtered-group packaging, Mochizuki/Hyeon reconstruction, general complete discrete valuation ramification, higher ramification, and higher anabelian reconstruction. Part II's two descriptive edits create no competing owner; no cited id is dropped in the overlap results.

Source independence: changed passages only: 0 new passages and 0 new source comparisons since `d85e53f`; the earlier comparison stands. Largest share remains Abrashkin 2010, 50 of 106 locators as recorded previously. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: the headline targets are Theorem A of Abrashkin (2010) and Theorems A′ and B of Abrashkin (2000), the local analogue of the Grothendieck conjecture, extending Mochizuki (1997), with Deligne's (1984) truncated equivalence as input; Abrashkin (2003, 2007) continue it in higher dimension. Rests on the README and Abrashkin 2010's abstract.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Abrashkin, J. Théor. Nombres Bordeaux 22 (2010), read as arXiv 0907.3035 (journal copy read by the earlier review); Abrashkin, Internat. J. Math. 11 (2000), venue from the README only, text not readable.

## Not verifiable

- Abrashkin 2000 and Deligne 1984: earlier legal-access limitations remain; no newly changed passage rests on them.
- Abrashkin 2003 and 2007: original texts not opened in this review; the scope and reference pointers were checked against the two companion READMEs, reviewed separately.
- Previous N02: the supplied arXiv 0907.3035v1 places the reciprocity paragraph on printed p. 6; it cannot certify the proposed correction of the published page number.

Automatic checks set aside as false positives: the TeX scan flags the fenced formula for `F_γ` in §2.1 and the multiline inline code in the Layer 4 sign Check and Layer 10 quotient Check; all flagged expressions are inside code.

## Source issues

- none

## For the human reviewers

- **Not tested.** [Abrashkin 2000] (Layers 7–9 and 11) and [Deligne 1984] (Layer 10) remain unread, as the earlier reviews recorded; this change does not touch those layers.
- **Scope.** The analogue of Theorem A for local fields of dimension `≥ 3` is owned by no roadmap, as README line 1313 now says (LocalAnabelianGeometryPartIII, Scope: “not in this roadmap”); whether that is wanted is for the maintainers.
