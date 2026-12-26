# Review of AdicSpacesPartII (pull request #9165 at 973b775)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `8afd7be`. The change adds one supplier section, §R0.23 (the product seminorm over an arbitrary nonarchimedean field), at the end of Layer R0. I recomputed its four clauses, its proof sketch and both Checks: all hold at the generality stated. The Tau Ceti declarations it cites exist at the pin with the hypotheses it gives, and the four statements elaborate against Tau Ceti's `productSeminorm`. There are no findings. Three small corrections concern the new section: an unused *Needs:* item, a missing cross-reference to TropicalAndBerkovichArithmetic §0.17a, and the id R0.23, which #4629 also adds. One small correction and four format notes concern untouched text. None of them blocks, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §R0.23 lists R0.18, which neither its statement nor its route uses

The *Needs:* lines schedule the work. As written, R0.23 waits for R0.18, and so do ResolutionInPositiveCharacteristicPartVI 2.3 and 5.3, which cite R0.23. R0.18's kernel and strictness clauses go through a countable-type reduction that R0.23 never uses. The proof sketch of (a)–(d) rests on Tau Ceti's `productSeminorm` and `productSeminorm_tmul_le`, on `exists_isTOrthogonalFamily_span_image_Iio_eq`, on `Module.Dual` and on (a) itself. R0.18 appears only in the sentence "These extend the cross norm and the injectivity of *banach-completed-tensor-field-exactness* (R0.18)" (line 8219), which makes R0.18 a special case of (b) and (d), not an input. Dropping "R0.18;" from the *Needs:* line (line 8237) and keeping that sentence would make the line list exactly what the route needs.

## C02 — The comparison sentence of §R0.23 does not name TropicalAndBerkovichArithmetic §0.17a, which states the trivially valued case of (d)

TropicalAndBerkovichArithmetic §0.17a on main ("Faithful scalar extension over trivial bases") has the following hypotheses: K a complete trivially valued field, B a Banach K-space and L a complete isometric extension. It proves that the nonarchimedean projective tensor seminorm on `B ⊗_K L` is separated, and its scope section says it owns this case. That is clause (d) with `V = B` and `W = L`. A reader of R0.23 cannot see that this case is already stated elsewhere, and an implementer could prove it twice. Clause (d) is strictly more general (any complete K, any normed V and W), so nothing is restated. Adding "and the separation clause of TropicalAndBerkovichArithmetic §0.17a (a trivially valued K, a Banach space tensored with a complete isometric field extension)" to the sentence at line 8219 would record the relation. ResolutionInPositiveCharacteristicPartVI already notes it in its own scope list.

## C03 — Pull request #4629 adds a different AdicSpacesPartII §R0.23 at the same place

#4629 adds "R0.23 pseudoaffinoid algebras over a complete discrete valuation ring" right after R0.22, DiamondsAndVStacksPartII D10.7 cites it, and the two heads conflict in this README. Whichever pull request merges second renumbers its addition and its citations. If this one merges second, that means ResolutionInPositiveCharacteristicPartVI 2.3, 5.3 and the entries of its scope and supplier lists. The description already says this, so nothing needs to change before one of them merges.

## C04 — Untouched text: `Suggested.lean` admits 87 `example`s with `sorry` (the first at line 112)

An example closed by `sorry` asks nothing of an implementer and tests nothing. The rule for `Suggested.lean` keeps a proved example only when it tests a kept definition. The examples would be proved where that is quick, or moved to the README as Checks. #4629 removes them; otherwise this belongs in a separate pull request.

## N01 — Untouched text: README, "From the analytic suppliers" (lines 11464–11466)

The links to RigidAnalyticGeometry, PadicFunctionalAnalysis and RestrictedPowerSeries point at blobs pinned to commits, so they show old texts. Relative paths on main (`../RigidAnalyticGeometry/README.md`) would stay current.

## N02 — Untouched text: README R0.22 (lines 8157–8158)

The suggested names `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` are in code font, but no file declares them. Prose would mark them as proposals.

## N03 — Untouched text: README R0.1a (lines 392–393) and `Suggested.lean` (lines 46–47)

These lines write `TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical`. At the pin both are in the root namespace as `IsAdic.…` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`). This is N01 of the previous report, in text this pull request does not touch.

## N04 — Untouched text: `Suggested.lean`, R0.1a–R0.1b block

`IsAdicRing.ideal` picks its ideal with `Classical.choose` (line 189), and `IsAdicRing.adicCompletion` puts a `letI` into its statement (line 202). An explicit argument or a named instance would state the same thing without choice in a definition or a signature. #4629 removes this block.

## Previous findings

- The previous report (round 26) reviewed pull request #4629 at a634f00 and had no finding.
- Its C01 concerned #4629's description, which is not this pull request's text.
- Its N01 (the `TauCeti.IsAdic.*` prefixes) is not repaired: the text is untouched at this head and is restated as N03 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.23(a), projection lemma | `E = 0`; `E = V`; `k = 0`; one `v₁ ∉ E`; `v₁ − v₂ ∈ E`; `‖v_j‖ = 0` (seminormed); trivial `|·|` | step `σ(u) = u − λ(u)λ(v_j)⁻¹v_j`: `‖σ(v_i)‖ ≤ max(‖v_i‖, |λ(v_i)|‖v_j‖/|λ(v_j)|) ≤ ‖v_i‖` by the minimality of `j`; `E = 0`: `π = 0` | true; same statement as openai/math `exists_projection_on_finset` | none |
| R0.23(b), cross seminorm | `v = 0`; `v ≠ 0`, `‖v‖ = 0`; `K = ℚ`, `V = W = ℚ_p`, `v = w = 1`; R0.18 Check `‖x‖ = (3/4)|x|₂` | `‖v‖‖w‖ ≤ max_i |c_i|‖v‖‖w_i‖ ≤ max_i ‖v_i‖‖w_i‖ < r`; empty presentation forces `w = 0`; ℚ₂ case `3/4 = (3/4)·1` | true; agrees with the R0.18 Check and the R0.5 Check `|1⊗a + b⊗1| = |a+b|` | none |
| R0.23(c), isometric injections | `V = 0`; `f = id`; `f(V)` a proper subspace | ≤: each term's cost is kept; ≥: project the factors onto `f(V)`, `g(W)` by (a); `f ⊗ g` is injective over a field, so `z = Σ v′_i ⊗ w′_i` with costs ≤ the originals | true; openai/math `norm_map` | none |
| R0.23(d), definiteness | `ℚ_p`; `𝔽_p` trivial; `ℚ` incomplete (Check 1); seminormed V with a null `v ≠ 0` | t-orthogonal bases `(e_a)`, `(f_b)`: `|c_ab|‖e_a‖‖f_b‖ ≤ t⁻² max_i ‖v_i‖‖w_i‖`; null `v`: `|v⊗w| = 0` but `v⊗w ≠ 0`, so "normed" is needed | true; both hypotheses needed; openai/math `zero_of_norm_zero` | none |
| R0.23 Check 1 (completeness needed) | `a ∈ ℚ_p ∖ ℚ`, rationals `a_m → a` | `a_m⊗1 = 1⊗a_m` gives `z = (a−a_m)⊗1 − 1⊗(a−a_m)`; `|z|_π ≤ |a−a_m|_p → 0`; `z ≠ 0`, since `1, a` are ℚ-independent | true; negative control for (d) | none |
| R0.23 Check 2 (trivial field) | `𝔽_p`, `‖x‖ = 2` for `x ≠ 0` | ultrametric, `‖ax‖ = |a|‖x‖`; every presentation of `1⊗1` has a term with both factors nonzero, of cost 4; `1⊗1` itself costs 4 | true; `4 = ‖1‖‖1‖` | none |
| comparison sentence (line 8219) | `#check` at the pin | `productSeminorm_tmul` and `_eq_zero_iff` take `[NontriviallyNormedField L] [CompleteSpace L]` and normed V, W; R0.18 takes a complete nontrivial K | true as written; omits T&BA §0.17a | C02 |
| *Needs:* line (line 8237) | the route of (a)–(d), item by item | uses `productSeminorm`, `productSeminorm_tmul_le`, `exists_isTOrthogonalFamily_span_image_Iio_eq`, `Module.Dual`; R0.18 is never used | extra edge | C01 |
| T&BA §0.17a against (d) | complete trivially valued K, Banach B, complete isometric field L | §0.17a separation = (d) with `V = B`, `W = L`; (d) also covers incomplete V, W that is not a field, and nontrivial K | special case, not a restatement | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | R0.5 (own section) | yes, line 2465 | yes: the product seminorm `inf max_i |v_i|·|w_i|` | definition only; Tau Ceti `productSeminorm` realises it |
| R0.23 | R0.18 (own section) | yes, *banach-completed-tensor-field-exactness* | not used by the route | C01 |

Downstream use: ResolutionInPositiveCharacteristicPartVI 5.3 and 2.3, 3 clauses. `|1 ⊗ 1| = 1` on `M ⊗_K M` over an incomplete K → R0.23(b) with `‖1‖ = 1`. A K-linear `π : M → K` with `π(1) = 1`, contractive on finitely many factors → R0.23(a) with `E = K·1`. Definiteness on `S ⊗_K T` over a complete K, trivially valued allowed → R0.23(d).

- Source locators: R0.23 cites no locator. None of the fifteen seeded-sample targets lies in or is affected by the change, so they were not reread.
- Library declarations opened and `#check`ed at the pin: 8. From `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`: `productSeminorm`, `isNonarchimedean_productSeminorm`, `productSeminorm_tmul_le`, `productSeminorm_tmul`, `productSeminorm_eq_zero_iff`. From `.../Bases/CountableType.lean` and `TOrthogonal.lean`: `exists_isTOrthogonalFamily_span_image_Iio_eq` and `IsTOrthogonalFamily`. From Mathlib: `Module.Dual`.
- Probe: (a)–(d) were stated in a probe file against Tau Ceti's `productSeminorm` over `[NormedField K]` with seminormed ultrametric spaces; (d) adds `[CompleteSpace K]` and normed spaces. All four elaborate, with `sorry` as the only warning. openai/math files read: `NormedSpace/HahnBanach.lean`, `Tensor/Seminorm.lean` and `Tensor/Rank.lean`.
- Elaboration: `Suggested.lean` is unchanged. `lake env lean` exits 0 with 158 `sorry` warnings and no other message. The targeted build and the supplier-gap check passed.
- Dependency check: `depcheck: 154 roadmaps, 795 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- The record: no layer or heading is removed or retitled, one heading is added, and no unit changes fingerprint. Nothing changes outside the folder. R0.23 sits after R0.22, before `### Examples`, and the base README never mentions the id. The added lines carry no hidden characters, no HTML comment and no gap wording.
- Overlap check: read AdicSpacesPartIII, AdicSpacesPartIV, AdicEtaleGeometry, PerfectoidSpaces, DiamondsAndVStacks, PadicFunctionalAnalysis and TropicalAndBerkovichArithmetic. The only shared statement is T&BA §0.17a, a special case of (d); the general statement is owned here (C02). #4629's R0.23 is a different object, so that is an id collision (C03), not a second owner.
- Filed text: none found.

Source independence: changed passages only. Six passages of §R0.23 (the hypotheses, the clauses (a)–(d), the comparison sentence, the proof sketch, the two Checks) were compared with two texts: the docstrings of openai/math `HahnBanach.lean`, `Tensor/Seminorm.lean` and `Tensor/Rank.lean`, and Tau Ceti's `ProductSeminorm.lean` docstring. The longest shared run is two words. The route of (a) is the argument of the OAI section docstring, written anew. Largest share of the README's source keys: Huber96 (268 occurrences), not recounted as locators. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: §R0.23 extends the product seminorm and cross norm of Kedlaya–Liu 2015 (Def. 2.1.10, Lemma 2.2.9(a), cited in R0.5 and R0.18) to arbitrary nonarchimedean fields, in the form openai/math (2026) states them, for ResolutionInPositiveCharacteristicPartVI 2.3 and 5.3. The rest of the roadmap builds Huber's adic spaces (1993–1996). This rests on the README and on the OAI files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets …") meets the published, personal and fit tests for §R0.23: its clauses are openai/math 25d68c0 `exists_projection_on_finset`, `norm_tmul`, `norm_map`, `zero_of_norm_zero`. Field: nonarchimedean functional analysis. The roadmap rests on Huber, Math. Z. 217 (1994) and Vieweg 1996. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- I did not locate a refereed statement of (a)–(d) over incomplete or trivially valued fields. Decision 1 applies instead, through the openai/math files read.
- Huber96, a book not readable legally here: the seeded-sample locators were not reread. All of them lie in text the change neither touches nor affects.

## Source issues

- none

## For the human reviewers

- none
