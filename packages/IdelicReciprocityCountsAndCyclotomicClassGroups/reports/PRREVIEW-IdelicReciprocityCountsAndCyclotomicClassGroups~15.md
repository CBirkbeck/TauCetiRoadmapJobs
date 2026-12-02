# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3429 at e5bfa10)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `059d4e2`. The one changed sentence, in the introduction of Layer 5, was read against the three sections it cites at this head (CrystallineRepresentationsAndKisinModules §3.1 and §7.2, PadicPeriodRings §4.3) and against the statements of 5.1 and 5.2 that depend on it; no statement, hypothesis or *Needs:* line changes, and nothing it says is false. Accepted, with no finding, four small corrections (two on the sentence, two on the pull request's description) and one format note on untouched text; the scope of the family's main source is left to the human reviewers.

## C01 — "§7.2 of that roadmap" in the introduction of Layer 5 points, as written, at PadicPeriodRings, which has no §7

The new sentence (README line 971) reads "the crystalline predicate imported from PadicPeriodRings §4.3 and the auxiliary `B_max` criterion proved equivalent by §7.2 of that roadmap". The nearest roadmap named is PadicPeriodRings, whose sections at this head are 0 to 4; the equivalence is 7.2 (b)–(e) of CrystallineRepresentationsAndKisinModules. Writing "by CrystallineRepresentationsAndKisinModules §7.2" removes the ambiguity.

## C02 — The new sentence does not say which predicate the hypotheses of 5.1 and 5.2 use, and the imported one is not defined for all of them

After the change a reader takes "admissible" and "potentially crystalline" in 5.1 (2) and 5.2 to be the predicate of PadicPeriodRings §4.3. They are not: 5.1 (2) asks for admissibility along the supremum of a filter `F` and the neighbourhoods of `1` ("its periods fixed by almost all elements span", line 991), which is the auxiliary condition along a filter of CrystallineRepresentationsAndKisinModules §3.1, and that section says at this head that such hypotheses on general coefficient modules "refer to `MaxAdmissible` and `PotentiallyMaxAdmissible`". The predicate of PadicPeriodRings §4.3 is a dimension equality for a continuous finite-dimensional `ℚ_p`-representation of `G_K`; it has no version along a filter, and §7.2 identifies the two only for `F = {Γ}` and `F` = "near `1`", on modules of finite rank over `ℤ_p` or `ℚ_p` (7.2 (b), (c), (e)). For a ramified character `η` of finite order of `G_{ℚ_p}`, the two ends differ: no nonzero period is fixed by all of `G_{ℚ_p}`, while `1 ⊗ e` is fixed by `ker η`.

The smallest change is one clause: the hypotheses of this layer are the auxiliary admissibility conditions of CrystallineRepresentationsAndKisinModules §3.1 (defined through `B_max`), which its §7.2 (b)–(e) identifies, for lattices of finite rank over `ℤ_p`, with the crystalline and potentially crystalline predicates of PadicPeriodRings §4.3.

## C03 — The description says the pull request moves `A_max`, `B_max⁺` and `B_max` to PadicPeriodRings §4.1 and updates PadicHodgeTheory §0.5; this head changes neither roadmap

The description's second and third items ("Put A_max, B_max⁺ and B_max … in PadicPeriodRings §4.1. Update PadicHodgeTheory §0.5 …", "gives the period rings a single owner roadmap in PadicPeriodRings") describe changes the head does not contain: its seven changed files are all under `TauCetiRoadmap/ShortGRH/`, PadicPeriodRings does not mention `B_max` at this head, and CrystallineRepresentationsAndKisinModules 1.3 (line 216) still identifies its rings with those "of PadicHodgeTheory §0.5". For this folder the description would be right as: "IdelicReciprocityCountsAndCyclotomicClassGroups: one sentence in the introduction of Layer 5 now cites the crystalline predicate of PadicPeriodRings §4.3 and the equivalence of CrystallineRepresentationsAndKisinModules §7.2; no statement changes." Either the two items are dropped or the commits that carry them are pushed.

## C04 — This head and the open revision "ShortGRH: descriptive names for further notions of the route" conflict, and neither states an order

Both pull requests change this roadmap's README (the other one in 10.1 (1) and in the docstring of `Suggested.lean`, without conflict there), and their heads conflict in `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/Suggested.lean` and `TauCetiRoadmap/ShortGRH/README.md`. One is rebased on the other before either merges; the description would say which.

## N01 — Untouched text: README, 3.1 and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 and the group of allowed local cocycles in the table of symbols, and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## Previous findings

- The previous review, of another pull request's head, had no finding and no small correction.
- N01 — not repaired, in untouched text: the letter `A` still names a place of `Ω` and a group of local cocycles; written again above as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| Layer 5 introduction, new sentence: crystalline predicate "imported from PadicPeriodRings §4.3" | the cited section at this head | §4.3 defines the crystalline, semistable and de Rham predicates by `dim D_B(V) = dim V`; §4.2 defines `D_cris` | citation resolves; supports the sentence |
| Same sentence: `B_max` criterion "proved equivalent by §7.2" (7.2 (b) of CrystallineRepresentationsAndKisinModules) | `V = ℚ_p(1)`, `K = ℚ_p` | `D_cris = K_0·(t⁻¹ ⊗ e)`, dimension `1 = dim V`; `t⁻¹ ⊗ e` spans `B_max ⊗ V`, `t` a unit | both sides true |
| Same | `V = ℚ_p(η)`, `η` ramified of finite order | `D_cris = 0` (a period lies in `L_0`, on which inertia is trivial), `0 ≠ 1`; fixed periods `0`, no span | both sides false |
| Same, potential version (7.2 (c)) | the same `η` | `1 ⊗ e` fixed by `ker η`, spans; `V` crystalline over the field of `η` | both true; differs from the row above, so the filter matters (C02) |
| Same, outside the domain of 7.2 | `T` killed by `p` | `B_max ⊗ T = 0`: auxiliary condition holds for every action; the predicate of §4.3 is not defined for `T` | equivalence is on finite-rank lattices only, as 7.2 says (C02) |
| 5.1 (2) against the new sentence | class `(F, K, U)` with general `F` | admissibility along `F ⊔ 𝓝(1)`; §4.3 has no predicate along a filter | hypotheses are the auxiliary ones (C02) |
| 5.2 hypotheses against 7.2 (e) | `Γ` open in `G_{ℚ_ℓ}`, `L` free of finite rank over `O`, hence over `ℤ_ℓ` | 7.2 (e) applies: action continuous, potentially crystalline in the sense of §4.3 | 5.2 unchanged in meaning |
| Docstring of `Suggested.lean`, line 40 ("neither library has the period ring `B_max`") | pinned Mathlib and Tau Ceti | no file mentions `B_max` or `BMax` as a period ring | still true after the change |

- Changed passage: one hunk (README lines 970–972); no statement, hypothesis, formula, *Needs:* line, heading or Lean declaration changes.
- Cross-roadmap citations resolved at this head: 3 (CrystallineRepresentationsAndKisinModules §3.1 and §7.2, PadicPeriodRings §4.3); PadicPeriodRings is on main and earlier in the merge order.
- Affected untouched passages read: 5.1, 5.2, the references to Layer 7 of the supplier in 5.1, 11.2 and the closing remark of 11.3 (lines 1013, 1933, 2092), the docstring of `Suggested.lean`; none contradicted.
- Seeded sample: none of the fifteen targets lies in the changed or affected passages.
- Record: 11 layers at the merge base and at the head, none removed, retitled or added.
- Lean: `Suggested.lean` declares nothing (its docstring names the headlines as not statable); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: six files, all in the four sibling folders and the family index, which are the pull request's own.

Overlap check: read CrystallineRepresentationsAndKisinModules (§§3.1, 7.2), PadicPeriodRings (§§4.1–4.3), GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists (scope) at this head; nothing shared. The crystalline predicate is PadicPeriodRings §4.3's, the auxiliary admissibility conditions are CrystallineRepresentationsAndKisinModules §3.1's; this roadmap cites both and owns neither.

Source independence: changed passages only; 1 passage compared (the new sentence, a cross-reference with no source locator) with the wording of the two supplier sections it cites and with no source text, none shared; largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states one divisibility of local Tate duality for Bloch–Kato crystalline cocycles; 10.2–10.7 adapt Kolyvagin's method for Gauss sums and Voronoi's congruence to class groups of cyclotomic CM fields; Layer 11 relates the counts to the Greenberg–Wiles formula. Rests on the README.

## Not verifiable

- The fifteen sampled targets were not opened: the change neither touches nor affects them.
- Caruso (2019), Theorem 4.3.6, which the supplier's §7.2 cites for the equivalence, was not opened: it is the supplier's locator, not this folder's.
- [ShortProof] was not opened this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; the changed sentence carries no locator into it.
