# FIX-RT-FunctionFieldLeadingTermsPartII~2: red-team round 2 repaired

Reviews: `RT-FunctionFieldLeadingTermsPartII~2a` (needs_changes: F01, C01) and `RT-FunctionFieldLeadingTermsPartII~2b`
(needs_changes: F01, C01, N01). The two F01 are the same finding and are settled once below. Files changed:
`packages/FunctionFieldLeadingTermsPartII/README.md` and the unit
`packages/FunctionFieldLeadingTermsPartII/additions/nm-connected-neron-localization-open-curve.md` (one source
clause). `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-FunctionFieldLeadingTermsPartII~2a/F01, RT-FunctionFieldLeadingTermsPartII~2b/F01 (P2) — applied

Old → new: `FunctionFieldLeadingTerms (its section §1.27, clause (a))` → `FunctionFieldLeadingTerms §1.27 (clause
(a))`, and likewise for all 17 *Needs:* citations of FunctionFieldLeadingTerms (1.1, 1.2, 1.3, 1.4, 1.23, 2.6, 2.7,
3.9, 3.10, 3.11, 3.12, 4.16, 4.17, 4.18) and CrystalsAndSyntomicWindows (1.4, 4.13, 4.16). The Conventions bullet
"Citations of other roadmaps" now names only CrystalsAndSyntomicWindowsPartVII as cited in parentheses.

Verified. Both roadmaps are now open roadmap pull requests (FunctionFieldLeadingTerms #9842 at 6edec2e,
CrystalsAndSyntomicWindows #9840 at 6a693d6), so the reason the round-1 repair gave for leaving them
parenthetical no longer holds. Before the change the section check read seven roadmaps at their heads and not
these two (output of the unedited README: the seven-name list, `0 finding(s)`). Every cited section was
opened at those heads and states what is used: FunctionFieldLeadingTerms §1.27 (a) families over a window
(dual pair of projective abelian schemes, Néron models, Cartesian arrows), (b) the unique generic arrows
and the generic triple; §5.17 (b) fibres, shifts and products of good frames are good; §5.18 (b) wide
map and ends frame short exact, (c) goodness of the frame of a sound condition, (d) the wide map is
bijective on `Hⁱ` for `i ≥ 2`; CrystalsAndSyntomicWindows §1.1 (a) returning elements, `ℓ`, `φ = a⁻¹`;
§2.3 (g) tangent bases indexed by `{1, …, d}`.

Evidence the signed form is read (probe copy of the edited README, four controls added): exactly these four
lines and no other finding.

    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:192: FunctionFieldLeadingTerms §9.99: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:340: CrystalsAndSyntomicWindows §9.98: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:503: NeronModelsAndHeights §9.97: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:715: NeronModelsAndHeights §9.96: not in the README

The third and fourth controls test the line breaks: a roadmap name ending one line with its `§9.97` on the
next line, and `§§2.2 and` / `9.96` broken across lines. Both are read. So the breaks of that kind that
remain elsewhere (for instance `NeronModelsAndHeights §§2.2 and` / `3.4` in 4.17) lose no edge. While
rewrapping 3.10 I still put each roadmap name on the same line as its sign.

Pattern: the review asked that the Conventions sentence "the three roadmaps named first in that form as well"
be changed too. It now reads "the sections of CrystalsAndSyntomicWindowsPartVII by the sign and the id as
well", which is true of the Dependencies paragraphs and the contracts (for example Layer 4 Dependencies,
"CrystalsAndSyntomicWindowsPartVII §1.1 (clauses (a), (f), (g))"). After the change, no other roadmap is cited
in parentheses on a *Needs:* line. The only exceptions are the by-title citations of a section another
roadmap adds (`SchemeAndStackFoundations Layer 2 (its section on …)`), which the Conventions describe and which
the check reads as layer citations. The Dependencies paragraphs and `## Exact supplier contracts` already
cited FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows in the signed form and are unchanged.
CrystalsAndSyntomicWindowsPartVII is still neither on main nor an open roadmap pull request (`roadmaps
resolve`: "no roadmap CrystalsAndSyntomicWindowsPartVII on main or in an open pull request"), so its twelve
citations stay parenthetical, as both reviews say.

## Small corrections and format notes (applied, no dispute)

- **2a/C01** (CrystalsAndSyntomicWindowsPartVII citations stay unread until that roadmap has a pull request):
  true, and it asks for no edit now. It is listed under the maintainer's notes below.
- **2b/C01** applied. In the unit's source sentence, "for an open subscheme, II, Lemma 5.5 and (5.5.1)" →
  "for an abelian scheme over an open subscheme (clause (d)), II, Lemma 5.5 and (5.5.1)". Verified: Milne's
  II §5 opens with "Let A be an abelian scheme over U" (MilneADT line 7234, printed p. 197). The proof of
  Lemma 5.5 uses the injectivity of `H¹(K_v, A) → H¹(K_v^un, A)` from I 3.8 under good reduction (MilneADT
  lines 7372–7376). So it is the source of clause (d) only. Clauses (a)–(c) rest on the unit's own route.
  The References entry and `sources.toml` give the locator with no such qualifier and are unchanged.
- **2b/N01** applied. Check of 3.12: "For `u = (T, 1)` at the two ends" → "For the local units
  `u = (ι_0(T), 1)` at the two ends (the series variable at `0`, the unit `1` at `∞`)". `T` is not an
  element of `L_p`. No other place in the README pairs `T` with an element of `L_p`: I searched for `(T, `
  and `, T)`.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| *Needs:* lines of the 15 sections (form only) | each cited section opened at the head the check reads | FFLT §1.27(a),(b); §5.17(b); §5.18(b)–(d); CSW §1.1(a); §2.3(g): each heading and clause found, content as listed above | same sections and clauses as before; 17 edges now read (probe: 4 controls → 4 UNRESOLVED, real citations 0) | form only |
| Conventions, citation bullet | every *Needs:* line scanned for `(its section` | what remains is CSW VII on the twelve *Needs:* lines of 1.1, 1.5, 2.24, 3.10, 4.13, 4.14, 4.16–4.20 and 4.25 (README lines 193, 396, 657, 754, 914, 973, 1071, 1102, 1128, 1152, 1179, 1228) or a by-title `Layer 2 (its section on …)`; Layer 4 Dependencies cites CSW VII signed | true as worded | reworded |
| 3.12 Check, calibration | `u = (ι_0(T), 1)`; global `cT^i`, `i = 1`, `n = 4` | `ord_0(u) = 1`, `ord_∞(1) = 0`, sum `1`, so `tr(cup_n(endPair u)) = frac_n(1)` by step (3); `ι_0(cT^i) = c·u^i`, `ι_∞(cT^i) = c·u^(−i)`, sum `i − i = 0`; difference `2i = 2`, `frac_4(2) = 1/2 ≠ 0` | true; agrees with step (3) and step (5) of 3.12 and with AbelianDualityOnTori §2.8(c) (`endPair` of a global unit is `0`) | reworded |
| unit 6.16, source sentence | Milne II §5 hypothesis; `U = B`; `A` with bad reduction at some `v ∈ U` | II §5 assumes an abelian scheme over `U`, so (5.5.1) covers only `Φ_v = 0` for all `v ∈ U`, which is clause (d); III 9.2 at `U = B` is still the source for `U = B`; for `Φ_v ≠ 0` the unit's route (component sequence plus Lang) gives (a)–(c) | locator now matches what it supports | reworded |

`Suggested.lean` is unchanged. I re-elaborated it and printed the three types with `#check @geomFrob`,
`#check @geoUnits` and `#check @unitCondition_sound` in one scratch copy. Each still carries `(p : ℕ)
[Fact (Nat.Prime p)]`, and `unitCondition_sound` has the injectivity clause, the fixed-point clause and
the two clauses for every `n > 0`, as 1.5(c) states. No change.

## Supplier citations of the changed sections

Heads read: FunctionFieldLeadingTerms (#9842, 6edec2e) and CrystalsAndSyntomicWindows (#9840, 6a693d6), whose
citations this round changes, read clause by clause. The other rows are citations this round does not change.
At the heads checked out for this job, each heading was found. Their content was read in round 2a's table and
is unchanged. The section check resolves every one with no finding.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.6, 2.7, 3.9, 3.10, 4.16, 4.17, 4.18 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | (a) families over a window, (b) generic arrows and triple; changed to the signed form |
| 1.3, 1.4, 1.23 | FunctionFieldLeadingTerms §5.17 | open head 6edec2e | yes | clause (b), goodness of fibres, shifts, products; changed to the signed form |
| 1.2, 1.3, 3.11, 3.12 | FunctionFieldLeadingTerms §5.18 | open head 6edec2e | yes | clauses (b) wide map, (c) sound condition, (d) `i ≥ 2`; changed to the signed form |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | open head 6a693d6 | yes | clause (a): returning elements, `ℓ`, `φ = a⁻¹`; changed to the signed form |
| 4.13, 4.16 | CrystalsAndSyntomicWindows §2.3 | open head 6a693d6 | yes | clause (g): tangent bases indexed by `{1, …, d}`; changed to the signed form |
| 1.1, 3.10 | NeronModelsAndHeights §1.1 | open head 5ba7b08 | yes | the line, its torus and ends; unchanged |
| 2.6, 4.17 | NeronModelsAndHeights §2.2 | open head 5ba7b08 | yes | Néron models over a base; unchanged |
| 2.7 | NeronModelsAndHeights §2.3 | open head 5ba7b08 | yes | identity models; unchanged |
| 4.13, 4.16, 4.17 | NeronModelsAndHeights §3.4 | open head 5ba7b08 | yes | Lie bundle and volumes; unchanged |
| 1.1, 1.3, 1.4, 1.23, 3.9, 4.13, 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head bf1adea | yes | frames, conditions, compact frame, end classes; unchanged |
| 1.2, 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 | open head bf1adea | yes | clauses (a), (c); unchanged |
| 1.2 | AbelianDualityOnTori §1.5 | open head | yes | units and Pic of a principal ideal domain, for the Check; unchanged |
| 2.7 | AbelianDualityOnTori §1.5 | open head | yes | clause (c); unchanged |
| 3.9, 3.11 | AbelianDualityOnTori §2.6 | open head | yes | clause (b), `Splits`; unchanged |
| 1.3, 3.12 | AbelianDualityOnTori §2.8 | open head | yes | clause (c), for the Checks; unchanged |
| 3.12 | AbelianDualityOnTori §2.14 | open head | yes | the top class; unchanged |
| 2.7, 3.12 | AbelianDualityOnTori §3.9 | open head | yes | the duality class, clauses (a), (e); unchanged |
| 3.12 | AbelianDualityOnToriPartII §3.12 | open head | yes | clause (b); unchanged |
| 2.7, 3.12 | AbelianDualityAndLifting §3.6 | open head f3fbafb | yes | biextensions, clauses (a)–(d); unchanged |
| 4.16 | AbelianDualityAndLifting §1.1 | open head f3fbafb | yes | clause (g), tangent modules; unchanged |
| 2.7, 3.9 | NeronModelsAndHeightsPartII §3.3 | open head ec8eeec | yes | clause (b); unchanged |
| 1.2, 1.4, 3.9, 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head f01f9a3 | yes | sheaf of points, `Ш`; unchanged |
| 3.10, 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open head f01f9a3 | yes | clause (b), the window clause; unchanged |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models; unchanged |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6 | the unit of this package (6.16) | yes | by title; clause (d); unchanged |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (Rig); unchanged |
| 1.2, 1.23, 3.10 | SchemeAndStackFoundations Layer 2 | open head of RankGapsOnThickCrosses | yes | by title, Godement cochains; unchanged |
| 3.12 | SchemeAndStackFoundations Layer 2 | open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | by title, torsion above the non-torsion locus; unchanged |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 | open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII | yes | by title, Frobenius fibre sequence; unchanged |

## Checks

- Elaboration: `lake env lean packages/FunctionFieldLeadingTermsPartII/Suggested.lean` (from the content checkout)
  exits 0 with the one expected warning, `78:8: warning: declaration uses 'sorry'` (`unitCondition_sound`).
- Dependency check: `depcheck: 166 roadmaps, 1131 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FunctionFieldLeadingTerms (#9842 at 6edec2e); NeronModelsAndHeights (#9780 at 5ba7b08); CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityOnTori (#9832 at 0baf534); CrystalsAndSyntomicWindows (#9840 at 6a693d6); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeightsPartII (#9835 at ec8eeec); AbelianDualityOnToriPartII (#9800 at a882d7d)
      sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  It now reads nine roadmaps at their heads. Before this round it read seven; FunctionFieldLeadingTerms and
  CrystalsAndSyntomicWindows are the new two.
- The unit, applied by the worker's `additions.apply_package` to NeronModelsAndSemistableAbelianVarieties
  on main: placed as `### 6.16` after `### 6.15`, no problems. The section check on that README reads
  `sections: 0 finding(s) against ece7efb6978e`.

## For the maintainer

- The supplier edges to FunctionFieldLeadingTerms (#9842) and CrystalsAndSyntomicWindows (#9840) were already
  in the Dependencies paragraphs and the contracts. The *Needs:* lines now carry them too, so the section
  check holds this roadmap behind those two pull requests at the section level. Both are earlier in the merge
  order.
- CrystalsAndSyntomicWindowsPartVII (a board package with no roadmap pull request) is still cited in
  parentheses on twelve *Needs:* lines (1.1, 1.5, 2.24, 3.10, 4.13, 4.14, 4.16–4.20, 4.25). When it gets a pull
  request, those citations should take the signed form. The Conventions bullet that names it should then go
  (2a/C01).
- NeronModelsAndSemistableAbelianVarieties §6.16 is still added by this package and by
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864). The second to merge renumbers its addition and its
  citations. This README cites the other unit by title only.
- No name that another roadmap cites changed. No id changed.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Points near zero | 1.1 | reworded: *Needs:* citation form only |
| §2 The low-degree sequence of a condition | 1.2 | reworded: *Needs:* citation form only |
| §3 Maps of conditions; boundary against cup | 1.3 | reworded: *Needs:* citation form only |
| §4 The compact frame is good; setups | 1.4 | reworded: *Needs:* citation form only |
| §6 Rational points of a family | 2.6 | reworded: *Needs:* citation form only |
| §7 Height calibrations | 2.7 | reworded: *Needs:* citation form only |
| §9 The package and the class of the arithmetic package | 3.9 | reworded: *Needs:* citation form only |
| §10 Ш from the frame | 3.10; the unit NeronModelsAndSemistableAbelianVarieties §6.16 | reworded: *Needs:* citation form; the unit's source sentence scopes Milne II 5.5 to clause (d) (the filed text cites no source for the addition) |
| §11 The assembler | 3.11 | reworded: *Needs:* citation form only |
| §12 The instance | 3.12 | reworded: *Needs:* citation form; the calibration Check writes the local unit as `ι_0(T)` |
| §13 Good depths and the depth package | 4.13 | reworded: *Needs:* citation form only |
| §16 The Euler characteristic of the Lie bundle | 4.16 | reworded: *Needs:* citation form only |
| §17 Volume | 4.17 | reworded: *Needs:* citation form only |
| §18 Soundness and bijectivity on geometric groups | 4.18 | reworded: *Needs:* citation form only |

No statement, hypothesis, status or cited section of the filed text changed. 1.23, a general form beside
filed §4, changed its *Needs:* citation form only.

## Beyond the filed text

Nothing new this round. The source clause of the unit is a more exact locator for a statement that was
already there.
