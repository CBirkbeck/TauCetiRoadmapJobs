# Review of ContinuousRankLatticesAndFiltrationsPartIII (pull request #7443 at c40d997)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings in this incremental re-review. The three added proof-route explanations are valid, both previous small corrections are repaired, and the title and description agree with this head. There are no small corrections and one carried format note, none blocking. The earlier source, formulation and licence questions remain for human reviewers.

## N01 — The needs line of 3.2 still lists a consequence as a prerequisite

In `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md`, line 256, the needs line lists `StrictMono.isModularLattice`, although the route at line 254 proves the interval statement directly and obtains that global case as a consequence. The library name could leave the needs line while remaining in the comparison at line 252.

## Questions for the author

- Which end theorem does this Part ultimately serve, and through which roadmaps? The Summary and Downstream consumers still name the lattice foundations and source applications without identifying an end theorem; the filed motivation likewise names the later filtration theory.

## Previous findings

The previous report had no R-numbered findings. Its two corrections and one format note are accounted for here.

- C01 — repaired: the pin is now Tau Ceti `cfcbe3f`; `TauCeti/Order/ModularLattice/Grade.lean`, lines 62–64, states `StrictMono.isModularLattice` with the claimed hypotheses.
- C02 — repaired: the description's `roadmap-summary` block says the base roadmap supplies special cases and attributes the general forms' filtration applications to the source development.
- N01 — not repaired: the needs line of 3.2, README line 256, still names `StrictMono.isModularLattice`; carried as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.1(a), new join route and linear-order comparison | K = subsets of {1,2}; A = {{1},{2}}, C = A ∪ {{1,2}} | finite nonempty joins = {{1},{2},{1,2}}; their supremum = {1,2} = sup A ∈ C | directed closure supplies the limit; C = A would fail join-closure | none |
| 5.1(a), new dual comparison | K = subsets of {1,2}; A = {{1},{2}}, C = A ∪ {∅}; also C = [1/4,3/4] | finite nonempty meets = {{1},{2},∅}; inf A = ∅ ∈ C; interval inf C = 1/4 ∈ C | dual route and complete-linear-order specialization hold | none |
| 5.3, new completeness route | L = [0,1], val = identity; S = [1/4,3/4]; x_n = 1/4 + n/(2(n+1)) | normalized bottom = 0, top = 1/2; d(x_n,3/4) = 1/(2(n+1)) → 0; singleton S gives rank 0 | inherited metric equals shifted rank distance; closedness supplies completeness | none |
| 3.2, carried needs note | chain 0 < 1 < 2, f = identity, x = 0, z = 1, y = 2 | (0 ∨ 2) ∧ 1 = 1 = 0 ∨ (2 ∧ 1) | consequence comparison remains valid | N01 only |

The rows for untouched statements stand as in the previous review of `3044083`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1, cited by the new route | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, on main | yes | real-valued-lattice axioms and completeness, §1.3(c) |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, on main | yes | continuous rank lattices and compatible complete-lattice structure, §1.3(d) |

- Sources: 2 locators reopened in LSABC26, `src/Lib/ValuedLattice/Closure.lean`: `IsClosed.sInf_mem_of_directedOn` and `CompleteMetricLattice.ofClosure`; narrower hypotheses remain acknowledged in README 5.1 and 5.3.
- Library: 4 cited Mathlib results opened at the pin: `Topology/Neighborhoods.lean:357`, `Topology/Order/IsLUB.lean:106`, `Topology/Order/Monotone.lean:324`, `Topology/UniformSpace/UniformEmbedding.lean:322`; also Tau Ceti `Order/ModularLattice/Grade.lean:62` and Mathlib's convergence-class and finite-join-closure definitions.
- Suppliers: the 2 affected citation groups above resolve on main; the supplier's §6.2 confirms the repaired description's direction of supply.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independently rerun dependency and section checks passed, with outputs below.
- Lean: direct elaboration succeeded with exactly 14 `sorry` warnings; a separate copy with `#check @name` for all 22 declarations also succeeded. The three affected types retain their hypotheses and match README 5.1 and 5.3; signatures are unchanged.
- Scope of change: 3 docstrings, no new section, target or source; no PR diff outside this folder, no existing-section fingerprint transition; `metadata.toml` has `core = true`. The intervening outside-folder changes came from merging main.
- PR text: title, prose and `roadmap-summary` compared with the addition of 7 layers and 22 declarations; no contradiction or omitted removal or supplier change.
- Filed text: 1 section compared, §5 of board issue 39751, for the changed routes concerning closed sets and closed sublattices; departures introduced by this update: none.

Dependency check output:

```text
depcheck: 159 roadmaps, 1120 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against 737d0e33b26f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: reread ContinuousRankLatticesAndFiltrations on main and at its open revision, ContinuousRankLatticesAndFiltrationsPartIV and DimensionModulesAndDefinableSubspaces; the base owns real-valued lattices, PartIII the general valuation and sorting criteria, PartIV their filtration applications, and DimensionModulesAndDefinableSubspaces their subspace applications. The changed routes introduce no ownership overlap.

Source independence: changed passages only — 3 docstrings compared with 2 sources, LSABC26 and pinned Mathlib; no copied expression found. Largest share remains LSABC26, 22 of 28 locators as counted at 3044083. No layer was added, removed or reordered, so the earlier independent-arrangement assessment stands.

Research link: Layers 2–4 are Birkhoff's metric lattices (Loc10, Definition 3 and Lemma 4, crediting Birkhoff's Lattice Theory); Layers 1 and 5–7 are the lattice lemmas the Lean development LSABC26 (Sernau, after Alpöge et al., 2026) uses for filtrations and subbundles. Rests on the README's sources and on LSABC26 as read.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: Layers 1 and 5–7 are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: lattice theory. Loc10 is arXiv 1005.5155v1, no journal. Sernau, Alpöge et al., Lochmann: none is the author of the pull request.

## Not verifiable

- The description's count of review rounds before the port remains unverified; the repository does not establish that history.

## Source issues

- none

## For the human reviewers

- Sources: 1.1, 1.2, 5.1–5.3, 6.2, 7.1 and 7.2 are located only in LSABC26, an unrefereed Lean rewriting of Alpöge et al.; the numbered maintainers' decision names AndrewVSutherland/alpoge-anon-claude, not this rewriting.
- Own formulations: the interval form of 3.2, 3.3, 4.1, 5.1 for preorders with (a)–(c), 5.4(b), uniqueness in 6.2 and the general rate in 7.2 have no cited source stating them; the README identifies these formulations.
- Licence: the Lean statements follow lsernau/abc-lean, `src/Lib/ValuedLattice`, with other names and binders; its README gives copyright to Anthropic PBC and Apache License 2.0, except where noted.
