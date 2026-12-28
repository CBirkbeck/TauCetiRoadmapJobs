# FIX-DESIGN-FunctionFieldLeadingTermsPartIII~2

Repair of the design of FunctionFieldLeadingTermsPartIII after REV-DESIGN-FunctionFieldLeadingTermsPartIII
(two findings, three small corrections, one format note). Files changed:
`packages/FunctionFieldLeadingTermsPartIII/design/README.md` and
`packages/FunctionFieldLeadingTermsPartIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — not actionable in this package: admitting FunctionFieldLeadingTermsPartII (an open board design) and TransferToTheTorus (triage only) to the merge order is the intake's decision

Since the review, FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartV and CrystalsAndSyntomicWindowsPartVII were accepted (board main ORDER 564, 560, 562). Every cited clause was checked (Evidence for F01). Applied the interim request: 3.12(b), (c) name the ten home theorems as hypotheses; the Summary sentence says what remains; the class of cells is cited through FunctionFieldLeadingTerms §2.25.

## F02 (P2) — applied

Route of 1.3(a): kernel "`image(bd) ∩ T[ℓ^m] = image(bd)` (killed by `ℓ^c`)" → "`= image(bd)[ℓ^∞]` (the image of `Q[ℓ^∞]`, killed by `ℓ^c`)", of `ℓ`-length `len image(bd) = len Q − len image(loc)`, as the filed route reads it. The review's instance (`ℓ = 2`, `Q = T = ℤ/3`) is a new Check. No other route makes this claim.

## C01 (small correction) — applied

Planned section: "(a Dwork operator in the sense of §RD.6.6 when `R` is a dagger algebra)" → "(the identity that defines a Dwork operator in §RD.6.6, there over a dagger algebra with a Frobenius lift)". 2.5(a): `θ` now acts on vectors of overconvergent Laurent series over `ℚ_p`, a Dwork operator for that dagger algebra's Frobenius lift `T ↦ T^p`.

## C02 (small correction) — applied

Acceptance-test paragraph of the Conventions: "3.9(a), (c)" → "3.9(c)" among the statements the pins cannot carry. New sentence: 3.9(a), 2.6(d) and 2.8(a) are statable on the carriers of 1.1(b) and 2.5, but they are steps of the routes of 3.9(c) and 2.8(b), not headlines, so they stay in the README.

## C03 (small correction) — applied

The `*Needs:*` line of 2.5 now includes FunctionFieldLeadingTerms §3.10. The Layer 2 Dependencies paragraph now says that 2.5 needs its inversion cost. Plan target 2.5e gained the prerequisite `roadmap:FunctionFieldLeadingTerms §3.10`.

## N01 (format note) — applied differently

There is no Lean file at the design stage. The Names paragraph of the Conventions now says that `fro`, `fred`, `floorCost`, `weight`, `win M`, `cupMod_n`, `KT(f)` and `Splits(d)` are mathematical notation for the objects their sections define, not proposed Lean names. The package decides whether to declare them; notation in code font is the house style.

## Evidence for F01

State on board origin/main, fetched in this round:

- FunctionFieldLeadingTerms: design accepted, ORDER line 564 (directly after AbelianDualityOnTori).
- CrystalsAndSyntomicWindowsPartV: design accepted, ORDER line 560.
- CrystalsAndSyntomicWindowsPartVII: design accepted, ORDER line 562 (board commit `9e61abbe0`).
- FunctionFieldLeadingTermsPartII: design open as a board design pull request (head `d817cff`), last review
  needs_changes; not in ORDER.
- TransferToTheTorus: triage only (`packages/TransferToTheTorus/target.md`); there is no design pull request.

The finding's own remedy is the admission of the suppliers ("No rewording of this README repairs this"),
which is the intake's. Ownership stays as filed: TransferToTheTorus supplies Parts I and II, and moving its
families, fractions or `KT(f)` here would make it cite this part (a cycle). Its triage fixes the ids
`§§1.1–1.6` = filed `§1(a)–(f)`.

The review's two questions, answered from the texts:

- FunctionFieldLeadingTermsPartII at head `d817cff` states §3.12(b) "The class of the arithmetic package
  holds". It takes (a)'s five classes from their homes: (HS) by its 1.23, the class on `Ш` by
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, (Rig) by AbelianSchemesAndArithmeticModuli §A0.3,
  duality by AbelianDualityOnToriPartII §3.12(b), and height calibration by its 2.24. Its §4.21(b) states
  "The depth package holds … with no hypothesis". So 3.12(b) cites both as theorems, as before.
- The class of cells (FunctionFieldLeadingTerms §2.7(e)) is a class. FunctionFieldLeadingTerms proves its
  instance in the route of §2.7(e), through the cells of a cut of the torus (§2.25), and §2.7 records "its
  instance a known theorem, by the route above through 2.25". §5.20(c) derives the twisted length test from
  that class alone. 3.12(b), its route, its Needs line, the Dependencies paragraph, the supplier contracts
  and Scope now cite §2.25 beside §2.7.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.10 | TransferToTheTorus §§1.1–1.5 | no README (triage only) | not verifiable | ids as its triage fixes them; not actionable |
| Conventions, 2.4, 2.6 | FunctionFieldLeadingTerms §§1.1, 1.2 | yes (board main) | yes | 1.1(b) Newton's recurrence and ghost laws; 1.2 `gh_n(Det A) = −tr(A^n)` |
| 2.8, 3.10, 3.12 | FunctionFieldLeadingTerms §1.3 | yes | yes | (a) leads, `a ≠ 0`; (b) `v_ℓ(L(1 + ℓ^m)) = v_ℓ(a) + r·m` for large `m`; (c) growth bound |
| 3.10 | FunctionFieldLeadingTerms §1.5 | yes | yes | (a) rationality class, with `IsL`; (b) sign class `a > 0` |
| Conventions, 2.4, 2.5, 2.7, 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost; (a) kernel length `v_ℓ(det A)` at cost `n`; (b) length of a square at cost `⌊n/2⌋` |
| Conventions, 1.2, 3.10 | FunctionFieldLeadingTerms §5.16 | yes | yes | `T(F, v)`, `TΦ`, twist, probe `1 + ℓ^m`, tame, passes with value `w` |
| 3.10 | FunctionFieldLeadingTerms §5.20(a) | yes | yes | (tame) and (length) clauses, value `padicValRat_ℓ(L(1 + ℓ^m))` |
| 3.12 | FunctionFieldLeadingTerms §§2.7(e), 2.25, 4.23(d), 5.20(c) | yes | yes | class of cells and its instance through the cut; `IsL(p, A, L(𝕋_p, A))` for every `A` over `𝕋_p`; test from cells alone |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9, 4.13 | yes (design pull request head `d817cff`) | yes | 3.9(b) package for sound, near-zero conditions with torsion-free kernel; 4.13 `Good`, `#Q = vol·p^((2j−1)d)`, (eventual), (kills) at `C·m²` |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12(b), 4.21(b) | yes (same head) | yes | both classes hold, as quoted above |
| 3.10, 3.12 | CrystalsAndSyntomicWindowsPartV §2.2(e) | yes (board main) | yes | trace identity for every crystal theory, "given the six inputs" (FP), (Det), (Isog), (AS), (UV), (Mod), as 3.12's status says |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1(h) | yes (board main) | yes | the deep condition `deep_b(j)` at both ends |
| 3.10, 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7(e) | yes | yes | class of deep tails: `C` with `Tail(c, deep_b(j), n, j)` for `j ≥ C·n`; "takes no class argument" |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7(g) | yes (board main) | yes | comparison with `C = a + 2b + 2`, inputs supplied by their homes |
| 3.12 | AbelianDualityAndLiftingPartII §3.9 | yes (board main) | yes | models over henselian `(R, pR)`; "(Mod) follows … with no named class" |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a) | yes (its open roadmap pull request) | yes | "Prove … `Ш(A/K)` is torsion" |

A dependency check against board main's ORDER (scratch copy; it lists the three newly accepted suppliers)
places this roadmap after FunctionFieldLeadingTerms, with 0 problems (below).

## Checks

Dependency check, as the brief gives it (branch ORDER):

    candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
    depcheck: 163 roadmaps, 1042 edges, 0 problem(s)

No UPWARD or CYCLE line. The same check with board origin/main's ORDER (scratch copy) printed
"checked as if placed after FunctionFieldLeadingTerms" and "depcheck: 163 roadmaps, 1045 edges, 0 problem(s)".

Section check: 65 lines, every one of the form `UNRESOLVED: … <Roadmap> §x.y: no roadmap has that name`.
Counts by roadmap: FunctionFieldLeadingTerms 19, CrystalsAndSyntomicWindowsPartVI 14, CrystalsAndSyntomicWindows 5,
TransferToTheTorus 5, AbelianDualityAndLiftingPartII 4, FunctionFieldLeadingTermsPartII 4,
CrystalsAndSyntomicWindowsPartVII 3, NeronModelsAndHeightsPartII 3, AbelianDualityOnTori 2,
CrystalsAndSyntomicWindowsPartIV 2, CrystalsAndSyntomicWindowsPartV 2, CrystalsAndSyntomicWindowsPartIII 1,
NeronModelsAndHeights 1. Then:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 65 finding(s) against 313d6b98f063 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The review counted 63 lines. The two new ones are FunctionFieldLeadingTerms §3.10 on 2.5's line (C03) and
FunctionFieldLeadingTerms §2.25 on 3.12's line (F01). All 65 concern the thirteen suppliers that exist
only as board designs or a triage. The check resolves names against the content repository's main only,
so no edit of this README clears them while the suppliers are off main. There is no CYCLE, HELD, NO-NEEDS
or UNSECTIONED line.

Plan: `design.validate_plan` returns `[]`; `design_summary` reads "design of FunctionFieldLeadingTermsPartIII:
3 layers, 11 targets, 43 tests, 1 gap (1 for suppliers)". The `gaps` entry `dwork-trace-laurent-windows` is
unchanged. There is no `Suggested.lean` at the design stage, so no `#check` elaboration was run.

## Pattern searches

- `image(bd)` and `∩ T[` in the README and the plan: the only false equality was the one in the route of
  1.3(a). The route of 3.9(a) applies 1.3(a) only through its conclusion.
- "Dwork operator" and "dagger" in the README: 2.5(a) and the planned section were changed (C01). The
  Scope and contracts mention §RD.6.6 only as a citation and were left as they were.
- "class of cells" in the README and plan: 3.12(b) and its route, Needs, the Layer 3 Dependencies, the
  supplier contracts, Scope, and plan 3.12b plus the FunctionFieldLeadingTerms supplier entry now cite §2.25
  beside §2.7.
- "inversion cost": 2.4, 2.7 and 3.9 already cite FunctionFieldLeadingTerms §3.10. 2.5 was the only section
  missing it (C03).
- Statements that assume what "their homes prove": the Summary's fourth headline, How to read the build,
  Downstream consumers and Scope stay consistent with the restated 3.12(b), (c).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3(a), corrected route | `ℓ = 2`, `X = 0`, `Q = T = ℤ/3`, `bd = id`, `S = 0`, `c = t = 0`, `m = 1`; `Q = ℤ/12`, `ℓ = 2`, `c = 2`, `T = Q`, `bd = id`, `S = 0`, `m = 3`, `t = 0` | first: `image(bd)[2^∞] = 0 = image(bd) ∩ T[2]`, length `0 = 0 − 0`; second: `image(bd)[2^∞] = ℤ/4 ⊆ T[8]`, `len_2 = 2 = len_2 Q − 0`, `len_2 T[8] = 2 = 2 − 0 + 0` | route true; old equality fails on both (`ℤ/3 ≠ 0`, `ℤ/12 ≠ ℤ/4`) | F02 |
| New Check of 1.3 | hypotheses of (a) on the first instance | exact at `Q` (`image(loc) = 0 = ker id`) and `T` (`ℤ/3 = ker(ℤ/3 → 0)`); `Q[2^∞] = 0`; `c + t = 0 < 1`; trigger `len S[2^∞] = 0 ≤ 0` | all hold; conclusion `0 = 0` | added |
| 2.5(a) Dwork remark | `V = T` (`U = T⁻¹`), `p = 2`, `a = T`, `w = 1` | `θ(σ(T)·1) = ψ(T⁻¹·T²) = ψ(T) = 0` and `T·θ(1) = T·ψ(T⁻¹) = 0`; `a = w = T`: `θ(σ(T)·T) = ψ(T²) = T = T·ψ(1) = T·θ(T)` | the identity of §RD.6.6 holds over the dagger algebra of overconvergent Laurent series over `ℚ_2` | C01 |
| Planned section, parenthesis | `R = ℤ`, `n = 1`: `R[T, T⁻¹]` | not weakly complete (`Σ 2^k T^k` lies in its weak completion, not in it) | "when `R` is a dagger algebra" misplaced; the new wording claims only the identity | C01 |
| Acceptance-test paragraph | 3.9(a), 2.6(d), 2.8(a) carriers | 3.9(a): abelian groups, `ℚ`, `ℤ/ℓ^m`, `ℚ/ℤ`; 2.6(d): window matrices over `ℚ_p`, `fred` via `Matrix.charpolyRev`; 2.8(a): horizontal matrices and inversion costs over `ℤ_p` | statable; steps of 3.9(c) (uses 3.9(a)) and of 2.8(b) (uses 2.8(a), which uses 2.6(d)) | C02 |
| 2.5 Needs | 2.5(e)'s conclusion | "inversion cost `n`" is FunctionFieldLeadingTerms §3.10's notion | the need is direct | C03 |
| 3.12(b) restated | the twelve classes of 3.10 minus the sign and the trace identity | ten homes listed: crystal (PartIV §3.4(h) from PartIII §1.1), PartVI §3.7(g), PartVII §3.7(e), (UV) §1.2(e), (Mod) §3.9, PartII §§3.12(b), 4.21(b), test §5.20(c) with cells, rationality §4.23(d), `Ш` §2.3(a): 10 | the count matches; each home states a theorem (Evidence table) | F01 |
| 3.12(c) ⇒ 3.10 | 3.10's twelve classes | the ten named in (b) are statements those classes assert; the trace identity and the sign are among them | 3.10 follows from (c) | none |
| 3.12 Check (sign invisible) | lead `(0, ±1/p)` for the constant curve | `v_ℓ(±1/p)` equal at every `ℓ` | unchanged by the rewording | none |
| Summary, fourth headline | its last sentence against 3.12(b), (c) | "ten classes … from the theorems that prove them"; remaining: trace identity (from six inputs at its owner) and sign | consistent with 3.12 and its status | F01 |

## Ownership

No new construction was introduced; the restated 3.12(b) cites the same owners as before, plus
FunctionFieldLeadingTerms §2.25. Ownership against open roadmap pull requests is unchanged from the design;
none of the edited sentences states an object another roadmap could own.

## Notes for the maintainer

- The design still cites FunctionFieldLeadingTermsPartII §§3.9, 3.12, 4.13 and 4.21 by the ids of its
  design pull request at head `d817cff`, and TransferToTheTorus §§1.1–1.5 by the ids of its triage. Both
  need admission (the intake) before this design can be placed. Once FunctionFieldLeadingTermsPartII and
  TransferToTheTorus are admitted, the dependency check places this roadmap after the last of them.
- No name another roadmap cites changed. Section ids are unchanged.

## Beyond the filed text

- 3.12(b), (c) (already beyond the filed text) now carry the home theorems as named hypotheses, and cite
  FunctionFieldLeadingTerms §2.25.
- One new Check in 1.3 (the review's instance with a second prime in `Q`).
- A sentence in the Conventions on notation (N01) and one on three statable non-headlines (C02).

## Doubts about the filed text

None new. The filed route of §3(a) was right ("kernel of length len image(bd)"); the design's added
equality was the error, now gone.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §3(a) | 1.3(a) | same statement; the route sentence is back to the filed reading (F02) |
| §5(a) | 2.5(a) | reworded: the Dwork-operator remark names the dagger algebra on which `θ` acts (C01) |
| §5(a)–(e) | 2.5, its `*Needs:*` line | reworded: FunctionFieldLeadingTerms §3.10 added (C03) |
| §6 Addition (home §RD.6.6) | planned section under Exact supplier contracts | reworded: the parenthesis on §RD.6.6 (C01); the statement is unchanged |
| §10 | 3.10 | none touched (3.12, beside it, is beyond the filed text) |
| Why it matters (end goal) | Summary | end-goal sentences unchanged; the fourth headline's last sentence restated (F01) |
