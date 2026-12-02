# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3429 at 85c96fe)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `fc041d6`, in the introduction of Layer 5. It now attributes the hypothesis along a filter to 5.1 (2) alone, which is what 5.1 and 5.2 say, and the supplier sections it cites still state what it claims at this head; the small correction of the previous review is repaired. Accepted, with no finding, no small correction and one format note (on untouched text); the scope of the family's main source is left to the human reviewers.

## N01 — Untouched text: README, 3.1 and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 (line 648) and the group of allowed local cocycles in the table of symbols, and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## Previous findings

- The previous review, of `fc041d6`, had no finding (no R-numbered remark); its small correction and format note are accounted for below.
- C01 — repaired: line 973 now reads "The hypothesis along a filter in 5.1 (2) uses `MaxAdmissibleAlong` of CrystallineRepresentationsAndKisinModules §3.1"; 5.1 (2) (line 994) is the only filter hypothesis, and 5.2 is no longer named.
- N01 — not repaired, in untouched text; written again above as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| Layer 5 introduction: "The hypothesis along a filter in 5.1 (2) uses `MaxAdmissibleAlong` of … §3.1" | 5.1 (2) with `F = ⊥`; with `F` the principal filter of `Γ`; `Y = ℤ_p(η)`, `η` ramified of finite order | `F ⊔ 𝓝(1) = 𝓝(1)`: `1 ⊗ e` fixed by `ker η`, spans, admissible. `F ⊔ 𝓝(1) = {Γ}`: no nonzero fixed period, not admissible | the hypothesis is §3.1's predicate at `F ⊔ 𝓝(1)` and depends on `F`; sentence true |
| The same sentence against 5.2 | hypotheses of 5.2 (line 1051) | no filter occurs; "potentially crystalline" lattices only, the near-`1` specialization named in the second half of the sentence | removing "and 5.2" is correct |
| "its specializations to all elements and to elements near `1` are compared with crystalline and potentially crystalline representations in §7.2" | §7.2 (e), (g) at this head; `V = ℚ_p(1)`; `V` over `E = ℚ̄_p` of finite dimension | (g): comparison map iso ⇔ `MaxAdmissible`, any rational representation; `t⁻¹ ⊗ e` fixed and spanning, both sides true. Near-`1` ⇔ potentially crystalline for finite `E`-dimension, `E/ℚ_p` not finite allowed | supplier states both comparisons; unchanged clause still true |
| 5.1 (2), "A lattice in a class is potentially crystalline" | `Y` free of rank `r` over `O`; `F` arbitrary | `Fix_{F ⊔ 𝓝(1)} ⊂ Fix_{𝓝(1)}`, so the near-`1` predicate holds; `r` generators need finitely many periods, one `G_L` fixes them | consistent with the rewritten sentence |

The rows of the previous review for untouched statements stand as in that review, of `fc041d6`.

- Changed passage: one sentence (README line 973); no statement, hypothesis, formula, *Needs:* line, heading or Lean declaration changes.
- Cross-roadmap citations resolved at this head: 4 (CrystallineRepresentationsAndKisinModules §3.1, where `MaxAdmissibleAlong` is defined at README line 594, §7.2 at line 1679 and its part (g) at line 1759; PadicPeriodRings §4.3, line 520, with the predicate at line 525).
- Affected untouched passages read: 5.1 (2) and the hypotheses of 5.2; neither contradicted.
- Seeded sample: 5.1 lies beside the changed sentence; its definition (2) was read against the sentence. Its source locators and the other fourteen targets are not touched or affected and were not reopened.
- Record: 11 layers at the merge base and at the head, none removed, retitled or added; the folder differs from the merge base by this one paragraph only.
- Lean: `Suggested.lean` declares nothing (its docstring names the headlines as not statable); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: all in the six sibling folders that are the pull request's own; nothing else changes. Pull request text: read against this head; the description covers the folder's change ("affected consumers") and states the order with the other open revision of the family; nothing contradicted.

Overlap check: read CrystallineRepresentationsAndKisinModules (§§3.1, 7.2), PadicPeriodRings (§4.3), and the scope of GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists as in the previous review; nothing shared. The crystalline predicate is PadicPeriodRings §4.3's, the auxiliary admissibility along a filter is CrystallineRepresentationsAndKisinModules §3.1's; this roadmap cites both and owns neither.

Source independence: changed passages only; 1 passage compared (the rewritten sentence, a cross-reference with no source locator) with the wording of the supplier section it cites and with no source text, none shared; largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states one divisibility of local Tate duality for Bloch–Kato crystalline cocycles; 10.2–10.7 adapt Kolyvagin's method for Gauss sums and Voronoi's congruence to class groups of cyclotomic CM fields; Layer 11 relates the counts to the Greenberg–Wiles formula. Rests on the README.

## Not verifiable

- The source locators of the fifteen sampled targets were not opened: the change neither touches nor affects them.
- [ShortProof] was not opened this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; the changed sentence carries no locator into it.
