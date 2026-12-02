# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3429 at fc041d6)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `e5bfa10`, all in the introduction of Layer 5. The rewritten sentences were read against the three supplier sections they cite at this head (CrystallineRepresentationsAndKisinModules §3.1 and §7.2, PadicPeriodRings §4.3) and against 5.1, 5.2 and 11.2, which depend on them; each is true, and the four small corrections of the previous review are repaired. Accepted, with no finding, one small correction and one format note (on untouched text); the scope of the family's main source is left to the human reviewers.

## C01 — The introduction of Layer 5 speaks of hypotheses "along arbitrary filters in 5.1 and 5.2", but 5.2 has none

The new sentence (README line 973) reads "Hypotheses along arbitrary filters in 5.1 and 5.2 use `MaxAdmissibleAlong`". Only 5.1 (2) has such a hypothesis (admissibility along the supremum of `F` and the neighbourhoods of `1`, line 995); 5.2 assumes only that `L` and `L′` are potentially crystalline lattices (line 1051), which is the near-`1` specialization the second half of the sentence already covers. A reader looking for a filter in 5.2 finds nothing. "The hypothesis along a filter in 5.1 (2) uses …" would be exact.

## N01 — Untouched text: README, 3.1 and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 (line 648) and the group of allowed local cocycles in the table of symbols, and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## Previous findings

- The previous review, of `e5bfa10`, had no finding (no R-numbered remark); its small corrections and format note are accounted for below.
- C01 — repaired: the sentence now reads "the auxiliary `B_max` criterion proved equivalent by CrystallineRepresentationsAndKisinModules §7.2(g)"; that part exists at this head and states the equivalence.
- C02 — repaired: "Hypotheses along arbitrary filters … use `MaxAdmissibleAlong` of CrystallineRepresentationsAndKisinModules §3.1; its specializations … are compared with crystalline and potentially crystalline representations in §7.2." The repair names 5.2 as well, which has no filter (C01 above).
- C03 — repaired: this head changes `TauCetiRoadmap/PadicPeriodRings/` (§4.1 now has `A_max`, `B_max⁺`, `B_max`) and `TauCetiRoadmap/PadicHodgeTheory/README.md` (§0.5 consumes them), as the description says.
- C04 — repaired: the description names the other open revision of the family and states that neither depends on the other and that the later one is rebased onto main.
- N01 — not repaired, in untouched text; written again above as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| Layer 5 introduction: "the crystalline predicate imported from PadicPeriodRings §4.3 … uses the comparison map and needs neither finite `ℚ_p`-dimension nor a chosen coefficient field" | §4.3 at this head; `V = ℚ̄_p` trivial; `V = 0` | §4.3 defines the predicate by `α_cris,V` an isomorphism, no dimension or field parameter; `D_cris = K₀ ⊗ ℚ̄_p`, `α` = associativity; zero map of zero spaces | sentence agrees with the supplier; predicate true in both instances |
| "the auxiliary `B_max` criterion proved equivalent by … §7.2(g)" | `V = ℚ_p(1)`, `K = ℚ_p`; `V = ℚ_p(η)`, `η` ramified of finite order | `t⁻¹ ⊗ e` fixed and spanning, `α_cris` onto: both true. No nonzero fixed period, `D_cris = 0`, `α_cris` not onto: both false | equivalence holds on both instances |
| Converse step of 7.2(g) that the sentence relies on | `1 ⊗ v = Σ b_i d_i`, `b_i ∈ B_max`, `d_i` fixed | `φ ⊗ 1` fixes `1 ⊗ v`; `φ(b_i) ∈ B_cris`, `(φ ⊗ 1)(d_i) ∈ (B_cris ⊗ V)^{G_K}`; so `1 ⊗ v` is in the image of `α_cris` | surjectivity follows; no surjectivity of `φ` used |
| "its specializations to all elements and to elements near `1`" | `η` as above | `F = {Γ}`: no spanning; near `1`: `1 ⊗ e` fixed by `ker η`, spans | the two specializations differ, as the sentence presumes |
| 5.1 (2), "A lattice in a class is potentially crystalline", under the imported predicate | `Y` free of rank `r` over a `ℤ_p`-algebra `O` not finite over `ℤ_p`; `O` killed by `p` | `Fix_{F ⊔ 𝓝(1)} ⊂ Fix_{𝓝(1)}`; the `r` generators need finitely many fixed periods, fixed by one `G_L`, `O`-translates too; 7.2(g) over `L`. Torsion `O`: `B_max ⊗ Y = 0`, zero representation | still true after the change |
| 5.2 hypotheses against the new sentence | `L` free of finite rank over `O`, `Γ` open in `G_{ℚ_ℓ}` | no filter in 5.2; "potentially crystalline" is the near-`1` case, finite-dimensional over `ℚ_ℓ`, covered by 7.2 (c), (e), (g) | meaning of 5.2 unchanged; C01 on the wording |

The rows of the previous review for untouched statements stand as in that review, of `e5bfa10`.

- Changed passage: one hunk (README lines 970–976); no statement, hypothesis, formula, *Needs:* line, heading or Lean declaration changes.
- Cross-roadmap citations resolved at this head: 4 (CrystallineRepresentationsAndKisinModules §3.1, where `MaxAdmissibleAlong` is defined at README line 581, §7.2 and its part (g) at line 1742; PadicPeriodRings §4.3, line 486).
- Affected untouched passages read: 5.1, 5.2, the introduction of Layer 11 and the hypotheses of 11.2; none contradicted.
- Seeded sample: none of the fifteen targets lies in the changed or affected passages.
- Record: 11 layers at the merge base and at the head, none removed, retitled or added.
- Lean: `Suggested.lean` declares nothing (its docstring names the headlines as not statable); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: all in the six sibling folders and the family index that are the pull request's own; nothing else changes.

Overlap check: read CrystallineRepresentationsAndKisinModules (§§3.1, 7.2), PadicPeriodRings (§4.3), and the scope of GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists as in the previous review; nothing shared. The crystalline predicate is PadicPeriodRings §4.3's, the auxiliary admissibility along a filter is CrystallineRepresentationsAndKisinModules §3.1's; this roadmap cites both and owns neither.

Source independence: changed passages only; 1 passage compared (the rewritten sentences, cross-references with no source locator) with the wording of the two supplier sections they cite and with no source text, none shared; largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states one divisibility of local Tate duality for Bloch–Kato crystalline cocycles; 10.2–10.7 adapt Kolyvagin's method for Gauss sums and Voronoi's congruence to class groups of cyclotomic CM fields; Layer 11 relates the counts to the Greenberg–Wiles formula. Rests on the README.

## Not verifiable

- The fifteen sampled targets were not opened: the change neither touches nor affects them.
- Caruso (2019), Theorem 4.3.6, which the supplier's §7.2 cites, was not opened: it is the supplier's locator, not this folder's.
- [ShortProof] was not opened this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; the changed sentences carry no locator into it.
