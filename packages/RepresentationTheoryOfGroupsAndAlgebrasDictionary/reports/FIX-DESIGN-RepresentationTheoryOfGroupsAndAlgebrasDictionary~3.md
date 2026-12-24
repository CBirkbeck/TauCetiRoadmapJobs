# Repair of the design of RepresentationTheoryOfGroupsAndAlgebrasDictionary, round 3

One review: `REV-DESIGN-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2`. It has findings F01 and F02,
small corrections C01 and C02, no format note, and one question for the author. Files changed:
`design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

Verified against AG15. For affine `Z`, `IndCoh_Y(Z) ≃ Ind(Coh_Y(Z))` (Corollary 4.3.3, AG15 line 1597).
For a stack, `IndCoh_Y` is the limit (8.4) over smooth affine charts (AG15 line 3522). Compact
generation is open in general (§8.2.11, Remark 8.2.13; lines 3595–3608) and is proved for global
complete intersections (Corollaries 9.2.7–9.2.8; lines 4080, 4135). I checked the review's
counterexample, the disjoint union of countably many points: `(e, e, …)` is compact in `Ind(Coh)`
but not in `∏_n Vect`.

Change (§7.8). Old: "`IndCoh(𝒴)` the ind-completion of `Coh(𝒴)` … extended by smooth descent";
"`IndCoh_N(𝒴)` is the ind-completion of `Coh_N(𝒴)`". New: `IndCoh` and `IndCoh_N` are limits over
smooth affine charts (AG15, (8.3) and (8.4)); on charts they are `Ind(Coh_N)`, and on global complete
intersection stacks too (Corollaries 9.2.7–9.2.8). The disjoint-points Check is added.

Pattern: the same descent defect also affected `IndCoh(𝒴)` itself and the singular support of coherent
complexes on stacks. Both are repaired: singular support is now defined on affine charts (Definition
4.1.4, Lemma 4.1.7), and "singular support in `N`" on `𝒴` means lying in `IndCoh_N(𝒴)`. That is the
sense §7.9 uses. The zero-section comparison is re-cited to Theorem 4.2.6 and Corollary 8.2.8. §7.8
names the two stacks the roadmap uses as global complete intersections:
- `(pt ×_ǧ pt)/Ǧ`, with `U = X = pt/Ǧ` and `V = ǧ/Ǧ` in §9.1.1;
- `LS_Ǧ`, by Proposition 10.6.6 and §11.1.6.

So §7.1's derived Satake statement and §7.9 read the same as before. The limit of categories is now
cited on §7.8's *Needs:* line and in the Layer 7 Dependencies paragraph as EnhancedDerivedSheaves
E5:presentability.2, which is already a supplier of §§7.5, 7.6 and 7.10. `plan.json` §7.8 is updated
(statement, locator, API `gci`, test `disjoint_points`, prerequisite).

## F02 (P2) — applied

Verified. One vertex, loops `x, y`, `W = x² + x w`, `w = xy + y²`, `φ(x) = x − w/2`:
`φ(W) ∼ x² − x·wy/2 − w²/4 + w²y/4`. In general,
`λ(x − δ)² + (x − δ)(w + w′) ∼ λx² + x w′ − (4λ)⁻¹w² − (2λ)⁻¹ w w′` with `δ = (2λ)⁻¹w`. This is the
analogue of `S₁` in the proof of DWZ08, Lemma 4.8 (DWZ08 lines 616–645).

Change (§5.7, step (ii)). Old: "into `λ_l x_l² − (4λ_l)⁻¹ w_l² + x_l w̃_l` with
`w̃_l ∈ 𝔪^{2d+1}`". New: "into `λ_l x_l² + x_l w′_l + S_{1,l}`", with `w′_l = φ(w_l) − w_l ∈ 𝔪^{2d+1}`
(DWZ08, (2.4)) and `S_{1,l} = −(4λ_l)⁻¹ w_l² − (2λ_l)⁻¹ w_l w′_l ∈ 𝔪^{2d+2}`, regrouped with DWZ08's
`S₁`. "`d`-split" is defined in place, and the instance is added as a Check.

Pattern: no other place states this identity (I searched the README and `plan.json` for `w̃`, `2d+1`
and `d-split`). `plan.json` §5.7 gains the locator (2.4) and the test `split_step`. The statement of
the splitting theorem with loops is unchanged.

## Small corrections

Both are applied.
- **C01.** §1.6 cites the definition of families to Lusztig, *Characters of reductive groups over a
  finite field* (1984), §4.2. That is the locator Lus14 §0.1 gives (Lus14 line 14), and BDT20 §1.2
  gives "[47, §4]". Lus14 §0.1 and BDT20 §1.2 are kept for the use of the partition.
- **C01, pattern.** §1.4 cites `a_E` to the same book's §4.1 (Lus14 line 31), in place of Lus14.
- **C01, source.** `sources fetch` found no legal copy: the De Gruyter landing page is on a host in
  no licence class. The book is recorded as `Lus84`, `uncertified`, with the DOI and those locators,
  as DM20, GM20 and Car85 were. Lus14's `cited_for` is now `["1.6"]`.
- **C02.** §4.1 now cites EM10 §2.2 (EM10 lines 237–242) and §4.2's PBW bullet cites EM10,
  Proposition 3.5 (line 656). `plan.json` (4.1 had "Definition 2.3", which is the definition of a
  reflection group) and the EM10 manifest locator follow.

## Adversarial pass on the new and changed statements

| statement | instances | computed | result | change |
|---|---|---|---|---|
| §7.8 `IndCoh(𝒴)` as a limit over smooth affine charts | `⊔_n pt`; `pt/G`; `Spec e[ε]` | `∏_n Vect`; `Rep(G) = QCoh(pt/G)`; `Ind(Coh)` | agrees with AG15 (8.3); the old "ind-completion of `Coh(𝒴)`" fails on `⊔_n pt` | rewritten |
| §7.8 `IndCoh_N` by (8.4) | `N = Sing(𝒴)`; zero section; `⊔_n pt` with `c = (e, e, …)` | all of `IndCoh`; `Ξ(QCoh)` (Cor. 8.2.8); `Hom(c, ⊕δ_n) = ∏_n e` against `colim = ⊕_n e` | `c` not compact in `IndCoh`, compact in `Ind(Coh)` | Check added |
| §7.8 global complete intersection ⇒ `Ind(Coh_N)` | `(pt ×_ǧ pt)/Ǧ`; `⊔_n pt` | `pt/Ǧ ×_{ǧ/Ǧ} pt/Ǧ` is `U ×_V X` with `U = X = pt/Ǧ`, quasi-compact with affine diagonal; `⊔_n pt` is not quasi-compact, so it is outside §9 | no clash with the new Check; `Ξ` keeps compacts (`Ψ` continuous), so `(IndCoh_N)^c = IndCoh_N ∩ Coh`, as Cor. 9.2.8 says | stated, cited |
| §7.8 singular support on charts | `Spec e[ε]`: `e`, `O` | `Ext^*(e, e) = e[η]`, `deg η = 2`, support `𝔸¹`; `End(O) = e`, `η` acts by `0`, support `{0}` | agrees with Check 2 | — |
| §7.8 Check 1 (smooth) | smooth affine `Z`; `pt/G` | `Coh = Perf`, `Ind(Perf) = QCoh`, limits agree | holds under the limit definition | — |
| §7.9 tempered ideal (uses §7.8) | `G = T` | nilpotent cone `0`, `IndCoh_Nilp = IndCoh_{0} = QCoh`, so `H^{sph,temp} = H^sph` | agrees with Ber21 Example 1.4.4 | — |
| §5.7 step (ii) | review's `W = x² + x(xy + y²)` | `w′ = −wy/2`, `S₁ = −w²/4 + w²y/4` (contains `y⁵/4`) | equals the direct computation | corrected, Check added |
| §5.7 step (ii) | `𝔽₃`, `W = x² + x³`, `w = x²`, `φ(x) = x + x²` | `w′ = 2x³ + x⁴`; `S₁ = 2x⁴ + 2x⁵ + x⁶`; `x² + x w′ + S₁ = x² + x⁴ + x⁶`; directly `(x+x²)² + (x+x²)³ = x² + x⁴ + x⁶` | agrees; `x⁴ + x⁶ = x·(x³ + x⁵)`, `2`-split | — |
| §5.7 depth | any `d`-split `W` | `φ(x_l) − x_l = −(2λ_l)⁻¹ w_l ∈ 𝔪^{d+1}`; `w_l w′_l ∈ 𝔪^{3d+2} ⊆ 𝔪^{2d+2}` | as stated | — |
| §4.1 locator | `ℤ/2` on `ℂ` | EM10 §2.2: `rank(1 − s) = 1`, `diag(λ, 1, …)`; README `diag(λ_s⁻¹, …)` with `λ_s = −1` | consistent | locator |
| §4.2 PBW | EM10 Prop. 3.5 | `ξ_t : ℂG ⋉ ℂ[𝔥 ⊕ 𝔥*] → gr(H_{t,c})` iso ⇔ PBW basis | same statement | locator |
| §1.6 families | `B₂`, `A₁` | Checks unchanged (`{1}`, `{sgn}`, `{ρ, ε′, ε″}`) | citation change only | — |

## Checks

Dependency check:

```
candidate: RepresentationTheoryOfGroupsAndAlgebrasDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 504 edges, 0 problem(s)
```

Sections check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- `roadmaps resolve` on the edited README finds no cross-roadmap citation and no Lean name "found
  nowhere".
- The worker's `validate_plan` returns `[]` (7 layers, 49 targets, 159 tests, 2 gaps for suppliers).
- A design has no `Suggested.lean`, so the `#check` pass does not apply.
- No gate failures were listed.
- No `needs-references.toml` was written: the fetch of Lusztig 1984 ran without `--missing-out`, and
  that work is cited by locator as `uncertified`.

## For the maintainer

- **No changes for other roadmaps.** No section id changed or was added, no name other roadmaps cite
  changed, and the planned supplier additions (`completed-path-algebra`, `hessian-corank`) are
  untouched. §7.8 gains EnhancedDerivedSheaves E5:presentability.2 on its *Needs:* line, a supplier
  edge the roadmap already had.
- **Ownership.** No new object is introduced, so no ownership check against open pull requests was
  needed beyond the previous rounds.
- **The question for the author (§7.10, Tannakian conditions).** I left §7.10 unchanged.
  - AGKRRV §4.1.1 states the description with "right t-exact symmetric monoidal functors" (AGKRRV
    line 2400).
  - AG15 §10.2.1 also lists continuity and flatness (lines 4343–4356). Continuity is the standing
    convention for functors between these presentable DG categories. AG15 Remark 10.2.4 (lines
    4365–4369) shows that the compact objects of the heart go to locally free sheaves of finite rank.
    With continuity, flatness of filtered colimits of those follows.
  - On that reading the shorter list suffices. I did not check this further than those lines.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Lusztig a-invariant of a character | §1.4 | same statement; citation of Lusztig's `a_E` now Lusztig 1984, §4.1 (C01) |
| Lusztig family of Weyl-group representations | §1.6 | same statement; definition now cited to Lusztig 1984, §4.2, with Lus14 and BDT20 kept for its use (C01) |
| Rational Cherednik algebra | §4.2 | same statement; PBW locator now EM10, Proposition 3.5 (C02) |
| Reduced part of a quiver with potential | §5.7 | corrected: F02 of the round-2 repair (filed: the splitting theorem cited for loops when `char k ≠ 2`; carried as a target with its route). This round's F02 corrects only step (ii) of that route; the statement and the filed Checks are unchanged |
| Tempered part of a spherical module category | §7.9 | same; its Needs "Ind-coherent sheaf; Singular support of a coherent complex" are §7.8, now defined by smooth descent (F01), which on `(pt ×_ǧ pt)/Ǧ` gives the ind-completion as before |

## Beyond the filed text

- §7.8: `IndCoh` and `IndCoh_N` of a stack as limits over smooth affine charts, and the global
  complete intersection clause with its two instances (AG15, Corollaries 9.2.7–9.2.8, Proposition
  10.6.6). New Check: the disjoint union of countably many points.
- §5.7: the Check pinning step (ii) on `W = x² + x(xy + y²)`.
- Sources: `Lus84` (Lusztig, *Characters of reductive groups over a finite field*, 1984), uncertified,
  cited only by the locators Lus14 §0.1 gives.
