# Review of AdicSpacesPartII (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `3bb30fc` (0 changed lines), and the pull request's change to it is still the one supplier section §R0.23 at the end of Layer R0. This round read the pull request's title and description against the head: every sentence about this folder and about the other supplier folders agrees with the diff, so there is no remark on them. There are no findings. Four small corrections (three on §R0.23, carried over unrepaired, and one on untouched text) and four format notes on untouched text remain; none blocks, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §R0.23 lists R0.18, which neither its statement nor its route uses

The *Needs:* lines schedule the work, so R0.23, and with it ResolutionInPositiveCharacteristicPartVI's sections that cite it, waits for R0.18, whose kernel and strictness clauses go through a countable-type reduction that R0.23 never touches. The route of (a)–(d) uses a linear form (`Module.Dual`), `productSeminorm_tmul_le`, clause (a) itself and `exists_isTOrthogonalFamily_span_image_Iio_eq`. R0.18 appears only in the sentence "These extend the cross norm and the injectivity of *banach-completed-tensor-field-exactness* (R0.18)" (line 8219), where it is a special case of (b) and (d), not an input. Dropping "R0.18;" from the *Needs:* line (line 8237) and keeping the sentence would make the line list what the route needs.

## C02 — The comparison sentence of §R0.23 does not name TropicalAndBerkovichArithmetic §0.17a, which states the trivially valued case of (d)

TropicalAndBerkovichArithmetic §0.17a on main takes a complete trivially valued K, a Banach K-space B and a complete isometric extension L, and proves that the nonarchimedean projective tensor seminorm on `B ⊗_K L` is separated. That is clause (d) with `V = B`, `W = L`. Clause (d) is strictly more general, so nothing is restated, but a reader of R0.23 cannot see that the case is stated elsewhere and an implementer could prove it twice. Adding "and the separation clause of TropicalAndBerkovichArithmetic §0.17a (a trivially valued K, a Banach space tensored with a complete isometric field extension)" to the sentence at line 8219 would record the relation.

## C03 — Pull request #4629 adds a different AdicSpacesPartII §R0.23 at the same place

At its head #4629 has "R0.23 pseudoaffinoid algebras over a complete discrete valuation ring" right after R0.22, and the two heads conflict in this README. The second to merge renumbers its addition and its citations; for this pull request those are the four citations in ResolutionInPositiveCharacteristicPartVI's README. The description already says so; nothing changes before one of them merges.

## C04 — Untouched text: `Suggested.lean` admits its `example`s with `sorry` (the first at line 112)

An example closed by `sorry` tests nothing and asks an implementer for nothing. They would be proved where that is quick, or moved to the README as Checks. This is for a separate pull request.

## N01 — Untouched text: README, the analytic suppliers' links (lines 11464–11466)

The links to RigidAnalyticGeometry, PadicFunctionalAnalysis and RestrictedPowerSeries point at files pinned to commits, so they show old texts; relative paths (`../RigidAnalyticGeometry/README.md`) would stay current.

## N02 — Untouched text: README R0.22 (lines 8157–8158)

The suggested names `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` are in code font and declared nowhere; prose would mark them as proposals.

## N03 — Untouched text: README R0.1a (lines 392–393) and `Suggested.lean` (lines 46–47)

`TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical` are, at the pin, in the root namespace `IsAdic` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`).

## N04 — Untouched text: `Suggested.lean`, the adic-ring block

`IsAdicRing.ideal` picks its ideal with `Classical.choose` (line 189), and `IsAdicRing.adicCompletion` has a `letI` in its statement (line 202); an explicit argument or a named instance would state the same.

## Previous findings

- The previous review (at 3bb30fc) had no finding. The folder has not changed since that head.
- Its C01 (R0.18 on the *Needs:* line, "*Needs:* R0.5; R0.18; Tau Ceti …"), C02 (no mention of TropicalAndBerkovichArithmetic §0.17a) and C03 (the id shared with #4629): not repaired; restated above under the same numbers.
- Its C04 and N01–N04 concern untouched text and stand as before.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.5, the product seminorm `inf max_i |v_i|·|w_i|`, as TropicalAndBerkovichArithmetic's new §0.33 and its new supplier sentence cite it | `z = 0`; `A = B = C = ℤ` with the usual absolute value, `z = n·(1⊗1)`; R0.23's Check on `𝔽_p` | empty decomposition: 0; `n = Σ` of `n` copies of `1⊗1`, cost `max = 1`, so `|n|_π ≤ 1 < n`: ultrametric although ℤ is not; `𝔽_p`: 4 = 2·2 | the formula R0.5 states (KL15 Def. 2.1.10) is the one cited; "Banach modules over a complete Tate ring" describes R0.5 correctly | none |
| R0.23 *Needs:* line (C01) | route item by item | inputs: `Module.Dual`, `productSeminorm_tmul_le`, (a), `exists_isTOrthogonalFamily_span_image_Iio_eq`; R0.18 unused | one extra edge | C01 |
| R0.23 comparison sentence (C02) | §0.17a on main | (d) with `V = B`, `W = L`, K trivially valued and complete: the separation clause of §0.17a | special case stated elsewhere | C02 |

The rows for the untouched statements (R0.23 (a)–(d) and its two Checks) stand as in the previous review, of `3bb30fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | R0.5 (this roadmap) | yes | yes: the product seminorm `inf max_i |v_i|·|w_i|` | no other roadmap is cited on the *Needs:* line |
| R0.23 | R0.18 (this roadmap) | yes | not used by the route | C01 |

- Pull request text: 9 statements checked against the diff from the merge base: one section added to this folder and nothing else (50 insertions, one heading, after R0.22 and before `### Examples`); new sections DefectOfValuedFields 4.2, ProfiniteCohomologyPartII 1.7 with one consumer entry naming §1.1, SchemeAndStackFoundations 0.32 with three signatures and three Mathlib imports, TropicalAndBerkovichArithmetic 0.33 with a sentence on §R0.5 and two new library entries; DerivedDeRhamCohomology unchanged against the base; no path outside the named folders; the shared ids R0.23 and 0.32. All agree with the head.
- Library declarations opened at the pin: 3 (`productSeminorm`, `isNonarchimedean_productSeminorm`, `productSeminorm_tmul_le` in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`), over an arbitrary commutative ring `A`, as the citing texts say.
- Cross-roadmap citations resolved: TropicalAndBerkovichArithmetic §0.17a on main; #4629's R0.23 at its head; ResolutionInPositiveCharacteristicPartVI cites §R0.23 four times by name.
- Source locators: none reread; no sampled target lies in or is affected by a changed passage, and R0.23 cites no source.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, 158 `sorry` warnings, no other message.
- Dependency check: `depcheck: 165 roadmaps, 915 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`. No unit of the folder changes fingerprint. `metadata.toml` has `core = true`.
- The record: no layer or heading removed or retitled against the merge base; one heading added.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks and TropicalAndBerkovichArithmetic; the only shared statement is TropicalAndBerkovichArithmetic §0.17a, a special case of (d) owned there, the general statement owned here (C02).

Source independence: changed passages only; the folder has no changed passage since `3bb30fc`, so no passage was compared at this head (the previous review compared six passages of §R0.23 with the docstrings of Tau Ceti's `ProductSeminorm.lean`, none shared); arrangement not compared, as no layer is added, removed or reordered.

Research link: §R0.23 extends the product seminorm and cross norm of Kedlaya–Liu 2015 (Def. 2.1.10, Lemma 2.2.9, cited in R0.5 and R0.18) to incomplete and trivially valued fields, for ResolutionInPositiveCharacteristicPartVI 2.3 and 5.3; the roadmap otherwise builds Huber's adic spaces. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets …") meets the published, personal and fit tests for §R0.23: its clauses are openai/math 25d68c0 `exists_projection_on_finset`, `norm_tmul`, `norm_map`, `zero_of_norm_zero`. Field: nonarchimedean functional analysis. The roadmap rests on Huber, Math. Z. 217 (1994) and Vieweg 1996. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- A refereed statement of (a)–(d) over incomplete or trivially valued fields was not located; the scope rests on decision 1.
- Huber96 is not readable legally here; the sampled locators, all in text the change neither touches nor affects, were not reread.

Automatic checks set aside as false positives: none; the scanner hits (commit-pinned links, admitted examples, choice in a definition and `letI` in a signature, two undeclared names in code font) are real, lie in untouched text, and are C04 and N01, N02, N04.

## Source issues

- none

## For the human reviewers

- none
