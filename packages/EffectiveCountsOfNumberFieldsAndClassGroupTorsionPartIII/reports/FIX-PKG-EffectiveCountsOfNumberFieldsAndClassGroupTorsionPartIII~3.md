# FIX-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~3: repair report

The review `REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2` raises one finding, F01 (P2). In its table F01 is also called "R01". It also has one format note, N01, and one question for the author.

- F01 is applied.
- N01 is not applied: the worker's required section check would refuse the package (evidence below).
- The question is answered under "For the maintainer".

Only `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md` changed, in two lines (168 and 199). These files are unchanged:
- `Suggested.lean`
- `metadata.toml`
- `sources.toml`
- `design/plan.json`
- `additions.json`

There are no files under `additions/`.

## F01 (P2) — applied

README line 168, the first Check of 15.2: "U(2, 6) has eight elements, …" → "For algebraically closed A, U(2, 6) has eight elements, …". A negative control is appended: the count depends on A, the bound does not. At A = ℝ it is ℚ, ℚ(√2), ℚ(√3), ℚ(√6), of discriminants 1, 8, 12, 24; at A = ℚ it is ℚ alone. Pattern repair: line 199, the Layer 15 example "#U(2, 30) = 16", now says "for algebraically closed A" and lists the fields.

## N01 (format note) — not actionable in this package: the signed form gives a blocking UNRESOLVED line in the worker's required section check while EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII exists only as a board design

The note is right about the sign rule. Applied, it adds `UNRESOLVED: …README.md:338: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4: no roadmap has that name`. The worker counts that as a gate failure and refuses the submission. No edit of this package clears it before Part II is a roadmap pull request. That decision belongs to the maintainer, so lines 338 and 383 keep the bare form.

## Evidence for N01

I checked scratch copies of the README with `gate --sections` against content main `a47988c64e2e`:

| variant of lines 338 and 383 | section check |
|---|---|
| as now, `…PartII 13.4` | `sections: 0 finding(s)` |
| signed, `…PartII §13.4` (N01) | `UNRESOLVED: …README.md:338: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4: no roadmap has that name`, then `sections: 1 finding(s)` |
| bare, with a name no roadmap has (`NonexistentRoadmapXyz 13.4`) | 0 findings: an absent roadmap's bare citation is ignored |
| bare, with a roadmap on main (`EffectiveCountsOfNumberFieldsAndClassGroupTorsion 9.9`) | `UNRESOLVED: … EffectiveCountsOfNumberFieldsAndClassGroupTorsion §9.9: not in the README`: a present roadmap's bare citation is read as its section |

Why the worker refuses the signed form:
- The fix lane runs the package gate again after the agent. That gate includes the section check (`require_section_check` defaults to true), and `section-needs` is a substance rule.
- The check reads only roadmaps on content main. It also reads roadmaps that an open pull request adds, at that pull request's head (`overlaps.added_suppliers`).
- Part II is neither. On the board's main, its folder holds `design/`, `reports/`, `sources.toml` and `target.md` only. It is line 134 of `merge-order/ORDER.txt`, and this roadmap is line 317.

The reviewer's point holds in part. While Part II is absent, the content check ignores the bare citation, so the 17.2 → Part II §13.4 edge is invisible to that check. The worker's merge-order reader still records it: `depgraph.supplier_edges` keys on the cited name, and depcheck shows no change. Restore the `§` once Part II is a roadmap pull request. From then on the check reads its head and resolves §13.4.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 15.2 Check, U(2, 6) for algebraically closed A | A = ℂ (any algebraically closed A of char 0) | quadratic ℚ(√δ), δ ∈ {−1, ±2, ±3, ±6}: discriminants −4, 8, −8, 12, −3, 24, −24; with ℚ (disc 1), 8 fields; max abs(disc) 24 = N_2(6) = 6·2^(2·⌊log₂2⌋)·3^(2·⌊log₃2⌋) = 6·4·1 | exact count and attainment hold | qualifier added |
| same, at A = ℝ | real quadratic fields unramified outside 6 | δ ∈ {2, 3, 6}: discriminants 8, 12, 24; with ℚ, 4 fields; max 24 = N_2(6) | 4 ≤ H(24); bound still attained | negative control added |
| same, at A = ℚ | the only intermediate field of ℚ/ℚ | 1 field, disc 1 < 24 | 1 ≤ H(24) (log₂ H(24) = 146.1); "eight" fails, as F01 says | negative control added |
| 15.2 theorem, generality kept | elaborated type of `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` | binders `[Field A] [CharZero A]`, `1 ≤ d`, `1 ≤ m`; no `IsAlgClosed` | upper bounds hold for every A (Conventions: H(N) bounds embedded fields in any char-0 A) | none |
| Layer 15 example, #U(2, 30) | A algebraically closed; A = ℚ | δ ≠ 1 a divisor of 30 up to sign: 15 fields (discriminants of absolute value 3 to 120, e.g. −4, 5, −15, 60, ±120), plus ℚ: 16; max abs(disc) 120 = N_2(30) = 30·2²; at A = ℚ: 1 | 16 ≤ H(120) (log₂ 437.0); ambient now stated | qualifier added |
| 15.2 Check, d = 1 or m = 1 | A = ℚ, ℝ, ℂ | U(1, m) = {ℚ} in every A (ℚ ⊆ A); U(d, 1) = {ℚ} (base §1.2(ii), Minkowski) | holds for every char-0 A | none |
| Other exact counts (pattern search) | lines 242, 316, 393, 413, 429, 450–455 | all in Layers 16–18, which the Conventions put over algebraically closed A; #U(2, m) = 1, 4, 2, 8, 16 at m = 1, 2, 3, 6, 30 there | consistent with the new 15.2 values (8 at m = 6, 16 at m = 30) | none |

## Checks

- **Elaboration.** I ran `lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean` from the content checkout. The file is unchanged this round. It exits 0 with exactly seven warnings, `declaration uses 'sorry'`, at lines 238, 255, 272, 303, 340, 352 and 366. No `TauCeti.*` object file was missing.
- **Signatures.** A scratch copy with `#check @name` for all 32 declarations exits 0, with the same seven warnings and no errors. The types are unchanged. 15.2's theorem keeps `(A : Type u_1) [Field A] [CharZero A]`, `1 ≤ d` and `1 ≤ m`, and has no `IsAlgClosed`. That matches the README: the theorem is stated for every A, and the exact counts are scoped to algebraically closed A.
- **Dependency check** (`gate --depcheck … --movable`), verbatim: `depcheck: 55 roadmaps, 193 edges, 0 problem(s)`. There is no UPWARD and no CYCLE line.
- **Section check** (`gate --sections`), verbatim: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Citations** (`roadmaps resolve`): one lead, the same as last round. Line 53 has `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1` in prose. Part II is an accepted board design, earlier in the merge order, and its §10.1 exists in its design README. No Lean name was found nowhere.
- **Signs** (`depgraph.sign_problems`, against the README before this round): `[]`. Neither changed line is on a *Needs:* line or in a Dependencies paragraph.
- **Additions** (`additions.package_problems`): `[]`. The three in-roadmap records (14.1, 15.1, 16.1) are unchanged.

The changed lines cite one other roadmap:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 15.2 (Check d = 1 or m = 1, unchanged) | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | content main, `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md` §1.2 | yes | U(d, 1) = {ℚ}; the new controls use no supplier beyond §1.2's characterisation by discriminant primes |

## Gate failures

None were listed for this round, and none arise from the changes: the section check shows 0 findings and the dependency check 0 problems.

## Ownership

No target, definition or construction was added, and no notion moved down. I made no ownership check against open pull requests, because nothing new is owned.

## For the maintainer

- **N01 is held back by the gate.** Lines 338 and 383 cite `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4` without `§`. That is the only form the worker's section gate accepts while Part II is a board design. Two ways out:
  - have the section check hold, rather than refuse, a supplier that is earlier in the merge order but has no roadmap pull request;
  - restore the `§` once Part II is a roadmap pull request.

  Until then, the content check does not see the 17.2 → Part II §13.4 edge. The merge-order check does.
- **The author question (§18.3, line 451) is answered by computation; the README is unchanged.** I counted reduced binary quadratic forms, with composition for the 3- and 9-torsion:
  - D = −3299: h = 27, #Cl[3] = 9, #Cl[9] = 27, so Cl ≅ ℤ/3 × ℤ/9.
  - D = −4027: h = 9, #Cl[3] = 9, so Cl ≅ (ℤ/3)².
  - D = −23, −31, −59, −83, −107: h = 3 each.
  - D = 229: the narrow class number is 3, from 14 reduced indefinite forms in 3 cycles. Since 229 is a prime ≡ 1 mod 4, the fundamental unit has norm −1, so h = 3. This agrees with the cubic field of x³ − 4x + 1, of discriminant 229.

  The script was sanity-checked on h⁺ of 12, 60, 136 and 316, getting 2, 4, 4 and 6. The Check states computed values and needs no source.
- **Names.** No name or section id changed, and nothing other roadmaps cite was touched.
- **Review text.** It held no suspicious instructions.
