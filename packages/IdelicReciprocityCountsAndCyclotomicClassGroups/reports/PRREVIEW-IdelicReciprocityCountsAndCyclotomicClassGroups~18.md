# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3429 at 08d5774)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `85c96fe`, so this round reads the pull request's title and description against the head and checks the folder's citations against the supplier sections that did change. Every use of "potentially crystalline" in Layers 5 and 11 remains true under the supplier's new convention (crystalline over one common finite extension), because the lattices are free of finite rank. Accepted, with no finding, two small corrections (one sentence of the description is out of date; one sentence of 5.1 is wider than the supplier theorem that now carries it) and one format note; the scope of the family's main source is left to the human reviewers.

## C01 — The description names Caruso's radius-indexed Frobenius isomorphisms as the injectivity route, and the head uses Brinon's proof

The description says "The supplier now cites Caruso’s radius-indexed Frobenius isomorphisms as the injectivity proof route." At this head PadicPeriodRings §4.1 (README line 423) reads "For Frobenius injectivity, follow Brinon, *On the injectivity of Frobenius on p-adic period rings*, Lemmas 1–3 and Proposition 1", through `A_max/p ≅ (O_C^♭/p^♭)[x]` and `φ(x) = p^(p−1)x^p`; Caruso stays in the References (line 610) only for the radius-indexed rings and `A_1 = A_max`. A reader of the description expects a proof route the supplier no longer plans.

The sentence would be right as: "The supplier proves Frobenius injectivity on `A_max` by Brinon's direct argument (Lemmas 1–3 and Proposition 1 of *On the injectivity of Frobenius on p-adic period rings*), and cites Caruso only for the radius-indexed rings."

## C02 — Untouched text: "A lattice in a class is potentially crystalline" (5.1 (2), line 998) is stated for every `ℤ_p`-algebra `O`, and the supplier proves the step only over a coefficient field

Since the supplier reserved "potentially crystalline" for crystallinity over one common finite extension (CrystallineRepresentationsAndKisinModules §3.1, lines 608–612), this sentence is no longer a restatement of admissibility near `1`: it needs the passage from near-`1` spanning to one extension, which §7.2 (g) (lines 1790–1793) proves for `V` of finite dimension over a field `E ⊇ ℚ_p`. Definition (2) allows any `ℤ_p`-algebra `O` (line 989); for `O = ℤ_p[x]` the rational representation is not finite-dimensional over a field, so the supplier's statement does not apply as written. The sentence is still true: the `r` vectors `1 ⊗ e_i` of an `O`-basis need finitely many periods fixed near `1`, one `G_L` fixes them, their `O`-multiples are fixed by the same `G_L` and span, and §7.2 (g) gives crystallinity over `L`. Everything proved afterwards takes `O` a domain finite over `ℤ_p`, where `E = ℚ_p` suffices.

A clause would close the gap, for example: "A lattice in a class is potentially crystalline, being finitely generated over `O` (the argument of CrystallineRepresentationsAndKisinModules §7.2 (g))."

## N01 — Untouched text: README, 3.1 and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 (line 648) and the group of allowed local cocycles in the table of symbols, and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## Previous findings

- The previous review, of `85c96fe`, had no finding (no R-numbered remark) and no small correction.
- N01 — not repaired, in untouched text; written again above as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 5.1 (2): "A lattice in a class is potentially crystalline", under the supplier's new meaning | `O = ℤ_p`, `Y = ℤ_p(η)`, `η` ramified of finite order; `L` the field cut out by `η` | `1 ⊗ e` fixed by `G_L`, `D_cris,L = L_0·(1 ⊗ e)`, comparison map an isomorphism over `L`; over `K` no nonzero fixed period | potentially crystalline, not crystalline; true |
| The same | `O = ℤ_p × ℤ_p`; `O = ℤ_p[x]`; `O = 𝔽_p` | `dim_{ℚ_p} V = 2r`, supplier applies with `E = ℚ_p`; `V` infinite-dimensional, `O[1/p]` no field, direct argument with `r` generators works; `B_max ⊗ Y = 0` | true in all; supplier's stated case misses `ℤ_p[x]` (C02) |
| 5.1 (b), jump of the Tate dual, against supplier §3.4 (e) (hypothesis now `PotentiallyMaxAdmissible`) | `L = ℤ_p(1)`, Tate dual `Hom(ℤ_p(1), ℤ_p(1))` trivial | jump of `L`: `−1`; dual: `0 = −(−1) − 1`; potentially crystalline implies the supplier's hypothesis (§3.1, line 612) | consistent |
| 11.2: "every potentially crystalline action on a finite free `ℤ_ℓ`-module is continuous (§7.2 (e))" | §7.2 (e) at this head; `T = ℤ_ℓ(η)` | hypothesis there: finite rank and `PotentiallyMaxAdmissible`; `ρ = ρ′∘j`, `ρ′` continuous; `η` of finite order is continuous on `G_K` | supplier states it; true |
| Layer 5 introduction: specializations "compared with crystalline and potentially crystalline representations in §7.2" | §7.2 (c), (g) at this head | (g): comparison map iso ⇔ `MaxAdmissible`, any rational representation; near-`1` ⇔ potentially crystalline for finite `E`-dimension | true |
| Description: "The supplier now cites Caruso’s radius-indexed Frobenius isomorphisms as the injectivity proof route" | PadicPeriodRings §4.1 line 423; References line 610 | route is Brinon's Lemmas 1–3, Proposition 1; Caruso cited for radius-indexed rings and `A_1 = A_max` only | contradicted (C01) |

The rows of the previous review for untouched statements stand as in that review, of `85c96fe`.

- Folder: 0 lines changed since `85c96fe`; against the merge base one paragraph (the introduction of Layer 5), 11 layers on both sides, none removed, retitled or added; no Lean declaration changes.
- Supplier changes since `85c96fe` read in full (four READMEs); those bearing on this folder: CrystallineRepresentationsAndKisinModules §§3.1, 3.2, 3.3 (b), 3.4 (e), 3.7, 4.4, 7.2 (e); PadicPeriodRings §§4.1, 4.3.
- Cross-roadmap citations of this folder resolved at this head: CrystallineRepresentationsAndKisinModules §§3.1–3.4, 3.6, 3.7, 4.1, 4.2, 4.4, 4.5, 7.2 (c)–(e), (g), 7.3, 7.5 (headings at lines 575–1907); PadicPeriodRings §4.3 (line 524).
- Uses of "potentially crystalline" in the folder read against the new convention: lines 998, 1008, 1016, 1021, 1038, 1051, 2095, 2098; all on lattices of finite rank.
- Seeded sample: 5.1 was reread with its supplier sections; the source locators of the fifteen targets are untouched and were not reopened.
- Lean: `Suggested.lean` declares nothing (its docstring names the headlines as not statable); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: all in the six sibling folders and the family index that are the pull request's own. Title and description read against the head: one sentence contradicted (C01); the rest stands, including the stated order with the other open revision of the family.

Overlap check: read CrystallineRepresentationsAndKisinModules (§§3.1–3.7, 7.2), PadicPeriodRings (§§4.1, 4.3), and the scope of GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists as in the previous review; nothing shared. The crystalline predicate is PadicPeriodRings §4.3's, the auxiliary admissibility along a filter is CrystallineRepresentationsAndKisinModules §3.1's; this roadmap cites both and owns neither. The other open revision of the family conflicts in the family index and a sibling's Lean file, not in this folder, and the description states the order.

Source independence: changed passages only; the folder has no changed passage this round, so 0 passages compared with 0 sources; largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states one divisibility of local Tate duality for Bloch–Kato crystalline cocycles; 10.2–10.7 adapt Kolyvagin's method for Gauss sums and Voronoi's congruence to class groups of cyclotomic CM fields; Layer 11 relates the counts to the Greenberg–Wiles formula. Rests on the README.

## Not verifiable

- The source locators of the fifteen sampled targets were not opened: nothing in the folder changed.
- Brinon's manuscript and Caruso's notes were not opened: C01 compares the description with the supplier's text, not with the sources.
- [ShortProof] was not opened this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: wording and arrangement were not compared with [ShortProof] this round; the folder has no changed passage.
