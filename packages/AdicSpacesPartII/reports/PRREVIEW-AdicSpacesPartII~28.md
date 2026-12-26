# Review of AdicSpacesPartII (pull request #9165 at 3bb30fc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `8afd7be`. The change is one supplier section, §R0.23 (the product seminorm over an arbitrary nonarchimedean field), at the end of Layer R0; the folder is the same as at the head the previous review read. I recomputed the four clauses, the proof sketch and both Checks, opened the cited Tau Ceti declarations at the pin and reran the elaboration and the dependency and section checks: there are no findings. Four small corrections (three on the new section, carried over unrepaired from the previous review, and one on untouched text) and four format notes on untouched text remain; none blocks, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §R0.23 lists R0.18, which neither its statement nor its route uses

The *Needs:* lines schedule the work, so R0.23, and with it ResolutionInPositiveCharacteristicPartVI 2.3 and 5.3, waits for R0.18, whose kernel and strictness clauses go through a countable-type reduction that R0.23 never touches. The route of (a)–(d) uses a linear form (`Module.Dual`), `productSeminorm_tmul_le`, clause (a) itself and `exists_isTOrthogonalFamily_span_image_Iio_eq`. R0.18 appears only in the sentence "These extend the cross norm and the injectivity of *banach-completed-tensor-field-exactness* (R0.18)" (line 8219), where it is a special case of (b) and (d), not an input. Dropping "R0.18;" from the *Needs:* line (line 8237) and keeping the sentence would make the line list what the route needs.

## C02 — The comparison sentence of §R0.23 does not name TropicalAndBerkovichArithmetic §0.17a, which states the trivially valued case of (d)

TropicalAndBerkovichArithmetic §0.17a on main takes a complete trivially valued K, a Banach K-space B and a complete isometric extension L, and proves that the nonarchimedean projective tensor seminorm on `B ⊗_K L` is separated; its scope paragraph says it owns that case. That is clause (d) with `V = B`, `W = L`. Clause (d) is strictly more general (any complete K, any normed V and W), so nothing is restated, but a reader of R0.23 cannot see that the case is stated elsewhere and an implementer could prove it twice. Adding "and the separation clause of TropicalAndBerkovichArithmetic §0.17a (a trivially valued K, a Banach space tensored with a complete isometric field extension)" to the sentence at line 8219 would record the relation.

## C03 — Pull request #4629 adds a different AdicSpacesPartII §R0.23 at the same place

At its head #4629 has "R0.23 pseudoaffinoid algebras over a complete discrete valuation ring" right after R0.22, and the two heads conflict in this README. The second to merge renumbers its addition and its citations; for this pull request those are ResolutionInPositiveCharacteristicPartVI 2.3, 5.3 and the entries of its scope and supplier lists. The description already says so; nothing changes before one of them merges.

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

- The previous review (at 973b775) had no finding. The folder has not changed since that head.
- Its C01 (R0.18 on the *Needs:* line, "*Needs:* R0.5; R0.18; Tau Ceti …"), C02 (no mention of TropicalAndBerkovichArithmetic §0.17a) and C03 (the id shared with #4629): not repaired; restated above under the same numbers.
- Its C04 and N01–N04 concern untouched text and stand as before.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.23(a), projection lemma | `k = 0`; all `v_i ∈ E`; `E = 0`; one `v₁ ∉ E`; `‖v_j‖ = 0`; trivial `|·|` | `σ(u) = u − λ(u)λ(v_j)⁻¹v_j`: `‖σ(v_i)‖ ≤ max(‖v_i‖, |λ(v_i)|·‖v_j‖/|λ(v_j)|) = ‖v_i‖` by minimality; `π′∘σ` fixes `E`, image `E` | true | none |
| R0.23(b), cross seminorm | `v = 0`; `v ≠ 0` with `‖v‖ = 0`; `K = ℚ`, `V = W = ℚ_p`; R0.18 Check `‖x‖ = (3/4)|x|₂` | `π(v_i) = c_i v`, `w = Σ c_i w_i`, `‖v‖‖w‖ ≤ max |c_i|‖v‖‖w_i‖ ≤ max ‖v_i‖‖w_i‖ < r`; ℚ₂ case `3/4 = (3/4)·1` | true; agrees with R0.18's Check | none |
| R0.23(c), isometric injections | `f = id`; `V = 0`; `f(V)` proper in `V′` | `(π⊗ρ)` fixes `(f⊗g)(z)`; `f⊗g` injective over a field gives `z = Σ v_i⊗w_i`, `‖v_i‖ = ‖πv′_i‖ ≤ ‖v′_i‖` | true | none |
| R0.23(d), definiteness | `ℚ_p`; `𝔽_p` trivial (complete); `ℚ` (Check 1); seminormed `V` with null `v ≠ 0` | `|c_ab|·‖e_a‖‖f_b‖ ≤ t⁻²·max_i ‖v_i‖‖w_i‖`; basis vectors nonzero so `c_ab = 0`; null `v`: `|v⊗w|_π = 0`, `v⊗w ≠ 0` | true; "complete" and "normed" both needed | none |
| Check 1 | `a ∈ ℚ_p ∖ ℚ`, rationals `a_m → a` | `a_m⊗1 = 1⊗a_m`; `|z|_π ≤ max(|a−a_m|·1, 1·|a−a_m|) → 0`; `z ≠ 0` | true | none |
| Check 2 | `𝔽_p`, `‖x‖ = 2` off zero; `p = 2` | `Σ v_i w_i = 1` forces a term with both factors nonzero, cost `2·2 = 4`; `1⊗1` costs 4 | true, `4 = ‖1‖·‖1‖` | none |
| comparison sentence (line 8219) | declarations at the pin | `productSeminorm_tmul`, `productSeminorm_eq_zero_iff`: `[NontriviallyNormedField L] [CompleteSpace L]`, normed ultrametric V, W; `isNonarchimedean_productSeminorm`: `[CommRing A]` | true as written | C02 |
| *Needs:* line (line 8237) | route item by item | inputs: `Module.Dual`, `productSeminorm_tmul_le`, (a), `exists_isTOrthogonalFamily_span_image_Iio_eq` (`[NormedField K] [CompleteSpace K]`, trivial allowed); R0.18 unused | one extra edge | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | R0.5 (this roadmap) | yes | yes: the product seminorm `inf max_i |v_i|·|w_i|` | no other roadmap is cited on the *Needs:* line |
| R0.23 | R0.18 (this roadmap) | yes | not used by the route | C01 |

- Library declarations opened at the pin: 7 (`productSeminorm`, `isNonarchimedean_productSeminorm`, `productSeminorm_tmul_le`, `productSeminorm_map_le`, `productSeminorm_tmul`, `productSeminorm_eq_zero_iff` in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`; `exists_isTOrthogonalFamily_span_image_Iio_eq` in `TauCeti/Analysis/Normed/Module/Bases/CountableType.lean`). The file has no projection lemma, no isometry statement for `f ⊗ g` and no cross norm or definiteness outside complete nontrivially normed fields, so (a)–(d) restate nothing.
- Cross-roadmap citations resolved: TropicalAndBerkovichArithmetic §0.17a on main (read); ResolutionInPositiveCharacteristicPartVI's twelve citations of §R0.23 use clauses (a), (b), (d) as stated; #4629's R0.23 read at its head.
- Source locators: R0.23 cites none; none of the fifteen sampled targets lies in or is affected by the change, so none was reread.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, 158 `sorry` warnings, no other message. The file is unchanged by the pull request.
- Dependency check: `depcheck: 164 roadmaps, 885 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- The record: no layer or heading removed or retitled, one heading added after R0.22 and before `### Examples`; the README at the merge base never mentions R0.23; no list line added; no hidden character, HTML comment or gap wording in the added lines; no record line on the new section.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks and TropicalAndBerkovichArithmetic; the only shared statement is TropicalAndBerkovichArithmetic §0.17a, a special case of (d) owned there, the general statement owned here (C02).
- Filed text: none found. Pull request text: its sentences about this folder (a new section at the end of a layer, nothing else changed, the shared id R0.23) agree with the head.

Source independence: changed passages only; six passages of §R0.23 (hypotheses, clauses, comparison sentence, proof sketch, two Checks) compared with the docstrings of Tau Ceti's `ProductSeminorm.lean`, none shared; the openai/math files were not reread at this head (the text is unchanged since the previous review compared them); arrangement not compared, as no layer is added, removed or reordered.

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
