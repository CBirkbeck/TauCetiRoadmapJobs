# FIX-PKG-FunctionFieldLeadingTermsPartII~2

Repair of the package after REV-PKG-FunctionFieldLeadingTermsPartII (round 2, board pull request #48502
at ca8034c). The review has one finding (F01, P1), one small correction (C01) and no format notes.

## F01 (P1) — disputed

Both cited sections exist. Each is a supplier addition written by a board package that comes earlier in
the merge order. The review's materials lacked those packages' heads, which is why it did not find them
(its board-package index was empty). Both carry citations the filed text makes (§7 "HRPO §1.11a,
addition (5) of NeronModelsAndHeightsPartII §1"; §14 "NM §2.6, the congruence filtration", written by
CrystalsAndSyntomicWindowsPartVII). Here they follow those texts to the ids they have now. No duplication
and no weakening of 2.24.

Evidence, read at the heads:

- **HeightsRationalPointsAndObstructions §1.20.** The source is `packages/NeronModelsAndHeightsPartII/additions/hrpo-neron-tate-pairing-by-neron-models.md`,
  with `additions.json` record `{"supplier": "HeightsRationalPointsAndObstructions", "layer": "Layer 1:
  Mordell–Weil, local division and the trace", "id": "1.20"}`. It sits at the head b8c6103 of board pull
  request #48285 (NeronModelsAndHeightsPartII), which REV-PKG~3 accepted, as did red-team rounds
  RT~1a, ~1b and ~2a at that head. HRPO Layer 1 on main ends at `### 1.19` (main 8c4420f), so 1.20 is the
  next free id. No open roadmap pull request adds an HRPO §1.20 (`roadmaps grep '^### (1\.20|2\.11) '`:
  the only HRPO hit is #3027's §2.11, in Layer 2). NeronModelsAndHeightsPartII is line 555 of the merge
  order; this roadmap is 566.
  - What 2.24 uses: (a) `P` extends to a class `𝒫` on `N⁰ ×_X M⁰`, unique once rigidified along the zero section. (e) For `y ∈ A^∨(K)`, the row `P_y` extends to exactly one rigidified class `𝒫_y` on `N⁰`.
  - The unit's setting covers that use. It takes `K` the function field of a smooth projective geometrically connected curve over a finite field (here `ℙ¹_(𝔽_p)`, `K = 𝔽_p(T)`), any abelian variety `A` with its dual and rigidified Poincaré class (here the generic triple of FunctionFieldLeadingTerms §1.27(b)), and `N⁰`, `M⁰` the identity components of the Néron models (NeronModelsAndHeights §2.3(c)).
  - 2.7(c) cites the pairing by local orders of clause (e) as a comparison.
- **NeronModelsAndSemistableAbelianVarieties §2.11.** The source is `packages/CrystalsAndSyntomicWindowsPartVII/additions/congruence-filtration-smooth-group.md`, with record `{"supplier": "NeronModelsAndSemistableAbelianVarieties", "layer": "Layer 2: special fibres and component groups", "id": "2.11"}`. It sits at the head 04bfb83 of board pull request #48443 (CrystalsAndSyntomicWindowsPartVII).
  - Review status: REV-PKG-CrystalsAndSyntomicWindowsPartVII~2 reviewed all five clauses of that unit and found them sound (its rows "Addition §2.11(i)–(iii)", "(iii),(iv)", "(v)", and its supplier table "package addition §2.11 | yes"). Its one open finding is an additive-grid example of its own Layer 1.
  - Numbering: NM Layer 2 on main ends at `### 2.9`. NeronModelsAndHeights (#9780, now at f376c6a) adds §2.10, and nothing else adds a §2.11. CrystalsAndSyntomicWindowsPartVII is line 562 of the merge order.
  - How 4.14 uses it: its *Needs:* line cites CrystalsAndSyntomicWindowsPartVII §2.2, clauses (c), (e) and (f). Those clauses state smooth lifting, base change of tangent modules, levels, lattices and the sandwich, and their own needs line cites the NM §2.11 unit. The route of 4.14 names NM §2.11 only as the general form of those clauses.
- **The two calculations the review asks the contracts to keep:**
  - The zero family. The HRPO §1.20 Check "For A=0, N⁰=M⁰=X, 𝒫 is trivial and the pairing is 0" applies. In 2.24, `e = cT^i` has divisor `i·[0] − i·[∞]` of degree `0 = h`.
  - The smooth multiplicative group over `𝔽_3[[u]]`. NM §2.11(i) makes reduction onto `𝔽_3^×`, so the index of level 1 is `2 = (2/3)·3` (4.14(b)). NM §2.11(iii) with `j = i = 1` gives `G_1/G_2 ≅ Lie ⊗ (u)/(u²) ≅ 𝔽_3`, so the index of level 2 is `6 = (2/3)·9` (4.14(c), `l = 2`).

While checking clause (e) against 2.24, I found one step of the route that no cited section stated, and
repaired it on main's sources only. HRPO §1.20(e) extends the *generic* row. The route also needs the
extension to restrict over `𝕋_p` to the row `r_y` itself, whose frames form `E`.

Change, old → new. Old: "the row of `P` at `y` extends to exactly one line `𝒫_y`". New:

- `𝒫_y` is the unique rigidified extension of the row of `P_η` at `ratD(y)`.
- It restricts over `𝕋_p` to `r_y`. The proof extends `r_y` by the excision clause of SchemeAndStackFoundations §3.4, using that `N⁰` is regular and locally factorial with integral fibres (Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`). It then rigidifies by `π^*ℓ⁻¹` and applies the uniqueness of HRPO §1.20(e).
- The new inputs were added to 2.24's *Needs:* line, to the Layer 2 Dependencies, and to the supplier contracts (SchemeAndStackFoundations, Tau Ceti).

## Adversarial pass (changed text and the verified contracts)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.24: `𝒫_y` restricts to `r_y` over `𝕋_p` | constant family `E₀ × 𝕋_p`, `y ∈ E₀(𝔽_p)` | `r_y` = pull-back of `P|_(E₀×{y})`; `r̃` = its pull-back to `E₀ × ℙ¹`; `ℓ = O` (P rigidified); so `𝒫_y = pr^*P_y`, `s_x^*𝒫_y` trivial, `val_0(e) + val_∞(e) = i − i = 0` | agrees with the 2.24 Check | clause added |
| same, negative control (no rigidifying twist) | `r̃′ = r̃ ⊗ π^*O([0])`, also an extension of `r_y` | `ℓ′ = O([0])`, degree 1; `e = cT^i·f ⊗ 1_[0]` has divisor `(i+1)·[0] − i·[∞]`, degree `1 ≠ 0 = h` | the twist by `π^*ℓ⁻¹` is needed, and the text has it | none |
| same | zero family | `N⁰ = ℙ¹`, `r_y = O_(𝕋_p)`; any extension `O(a[0] + b[∞])` has `ℓ` equal to it, and `r̃ ⊗ ℓ⁻¹ = O`; `val_v = ord`, sum `0` | holds | none |
| excision hypotheses on `N⁰` | split multiplicative `I_2` at `0` | `N_0 = 𝔾_m × ℤ/2` (two components), `N⁰_0 = 𝔾_m` integral of codimension 1; `N⁰` flat over `ℙ¹` with integral generic fibre `A_η`, so `N⁰` is integral | the clause is applied to `N⁰`, whose fibres are integral | none |
| `ℓ` trivial over `𝕋_p` | any line on `ℙ¹_(𝔽_p)` | `ℓ ≅ O(d)`, restriction to `𝕋_p` is trivial; and `ℓ|_(𝕋_p)` is the zero-section pull-back of `r_y`, trivial by rigidification | holds | none |
| HRPO §1.20(a), (e) for 2.24 | `K = 𝔽_p(T)`, `X = ℙ¹_(𝔽_p)`; `A = 0` | the unit's hypotheses hold (smooth projective geometrically connected curve over a finite field); for `A = 0`, `𝒫` is trivial and the pairing is `0` | covers the use | none |
| NM §2.11(i), (iii) for 4.14(b), (c) | `𝔾_m` over `𝔽_3[[u]]`, `j = i = 1` | `#𝔽_3^× = 2`, `[Tan : u·Tan] = 3`, `[G_1 : G_2] = 3`; `[G : level_1] = 2 = (2/3)·3`, `[G : level_2] = 6 = (2/3)·9` | covers the use | none |
| NM §2.11(iii), the `i ≤ j` bound behind CSW VII §2.2(f) | `𝔾_m` over `ℤ_3`, `j = 1`, `i = 2` (the unit's Check) | `(1 + 3a)(1 + 3b) = 1 + 3(a + b) + 9ab`, so `x ↦ x − 1` modulo `27` is not additive on `G_1` | 4.14 uses only the levels and cells of CSW VII §2.2(f), with `3c < j` | none |

## Checks

- Elaboration: `lake env lean packages/FunctionFieldLeadingTermsPartII/Suggested.lean` (run from the
  content checkout) printed exactly one message, `Suggested.lean:78:8: warning: declaration uses
  'sorry'`. `Suggested.lean` is unchanged this round. Its three elaborated types (`geomFrob`,
  `geoUnits`, `unitCondition_sound`) each carry the binders `(p : ℕ) [Fact (Nat.Prime p)]`, the
  README's "for every prime `p`". Nothing was lost.
- Dependency check:

```text
depcheck: 157 roadmaps, 1040 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the edited README still gives the same 8 leads as before the edit: the seven
  board-only suppliers and HRPO §1.20. Each was opened at its board head (below). No Lean name was found
  nowhere, so both new Tau Ceti names resolve. Both were checked at the pin:
  `TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean:92` and
  `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117`.
- No code span in the changed lines crosses a line end.

Supplier citations of the changed section (2.24), at the heads named:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 (its section on the Néron–Tate pairing over a global function field by Néron models) | §1.20, NeronModelsAndHeightsPartII package, board #48285 at b8c6103 | yes: (a) rigidified extension of `P` to `N⁰ ×_X M⁰`, unique; (e) unique rigidified extension of the row | accepted package |
| 2.24 | SchemeAndStackFoundations §3.4 | main 8c4420f, heading line 7157 | yes: Pic(X) → Pic(U) onto for `X` integral, locally Noetherian, locally factorial and `U` the complement of an integral closed subscheme of codimension one | new citation |
| 2.24 | NeronModelsAndHeights §§2.2 and 2.3 | #9780 at f376c6a, headings lines 359, 620 | yes | head moved since the review |
| 2.24 | NeronModelsAndHeightsPartII (its section §3.3, clause (b)) | board #48285 at b8c6103, heading line 644 | yes: `IsHeight` | |
| 2.24 | AbelianDualityAndLifting (its section §3.6, clause (d)) | board #48261 at 88c399f, heading line 721 | yes: lifting criterion for row extensions | |
| 2.24 | AbelianDualityOnTori (its sections §1.5, clauses (b) and (c), and §3.9, clause (a)) | board #48332 at 4c34304, headings lines 392, 741 | yes: PID Picard group trivial; extensions at a point | |
| 2.24 | CrystalsAndSyntomicWindowsPartVII (its section §1.1, clause (g)) | board #48443 at 04bfb83, heading line 149 | yes: geometric series point at an end | |
| 4.14 (route, unchanged) | NeronModelsAndSemistableAbelianVarieties §2.11 | CrystalsAndSyntomicWindowsPartVII package unit, board #48443 at 04bfb83 | yes: (i) onto, (ii) completeness, (iii) graded quotients | through CSW VII §2.2 |

## Notes for the maintainer

- **C01 (NM §6.16 taken twice), applied with no edit.** Two units currently carry the id §6.16: DivisorClassesOnSurfacesOverFiniteFieldsPartIII's unit in content pull request #8864 (still open at f01f9a3; *The localization description over a Dedekind scheme of finite type over `ℤ`*) and this package's unit (*Connected Néron localization …*). Both are kept.
  - This package's unit and README name #8864's section by its title only, never by an id.
  - On main, NM Layer 6 ends at `### 6.15` and its README names no 6.16, so 6.16 is the only id the worker's id check accepts for this unit now. If #8864 merges first, the port gives this unit the next id and makes every citation here follow it: the second to merge renumbers, as the correction says.
  - The overlap lead "NM §6.16 only an open revision defines (#8864)" is the same collision. This README's citations of §6.16 mean this package's own unit.
- **The board heads the review asked about** ("Questions for the author"). Each is the head of its board package pull request:

  | roadmap | board pull request | state | head |
  |---|---|---|---|
  | FunctionFieldLeadingTerms | #48368 | open | 5469cc1 |
  | CrystalsAndSyntomicWindows | #48300 | open | 5b99b0e |
  | CrystalsAndSyntomicWindowsPartVI | #48297 | open | cc7530d |
  | CrystalsAndSyntomicWindowsPartVII | #48443 | open | 04bfb83 |
  | AbelianDualityOnTori | #48332 | open | 4c34304 |
  | AbelianDualityOnToriPartII | #48280 | merged | 070d32b (content pull request #9800) |
  | AbelianDualityAndLifting | #48261 | merged | 88c399f |
  | NeronModelsAndHeightsPartII | #48285 | open | b8c6103 |

  Every section this README cites from them was found at those heads, among them FunctionFieldLeadingTerms §§1.27, 5.17, 5.18; CrystalsAndSyntomicWindowsPartVII §§1.1, 1.10, 2.2, 2.3, 3.9; and NeronModelsAndHeightsPartII §3.3. A reviewer working without the board-package index can read them with `gh api …/contents/packages/<Name>/README.md?ref=<head>`.
- CrystalsAndSyntomicWindowsPartVII's package is still under review. If its repair renumbers or changes NM §2.11 or its §2.2, 4.14's route and the NM contract here follow it.
- Ownership: the excision clause is SchemeAndStackFoundations §3.4's (on main), cited and not restated. No name other roadmaps cite changed.
- Untrusted text: nothing in the review, the supplier heads or the roadmaps read asked for an action outside this job.

## Beyond the filed text

The route of 2.24 (itself a general form beside filed §7) gains the step that identifies the rigidified extension of the generic row with the row `r_y` over `𝕋_p`. It uses SchemeAndStackFoundations §3.4 (excision) and the Tau Ceti declarations `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` and `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`, now on 2.24's *Needs:* line, in the Layer 2 Dependencies and in the supplier contracts.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §7 (its "Known" note citing NeronModelsAndHeightsPartII's HRPO addition, clause (e)) | 2.7(c) and the route of 2.24 | same as the package: the citation follows that addition to HeightsRationalPointsAndObstructions §1.20, verified at NeronModelsAndHeightsPartII's board head; no departure |
| §14 (route citing CrystalsAndSyntomicWindowsPartVII's NM addition, the congruence filtration) | 4.14 | same as the package: the citation follows that addition to NeronModelsAndSemistableAbelianVarieties §2.11, verified at CrystalsAndSyntomicWindowsPartVII's board head; no departure |

No filed statement changed, and none carries a `corrected:` row.
