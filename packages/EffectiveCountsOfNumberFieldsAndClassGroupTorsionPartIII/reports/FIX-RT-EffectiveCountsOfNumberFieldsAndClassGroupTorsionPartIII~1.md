# FIX-RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1: repair report

Two red-team passes reviewed head 4757421.

- Pass a (`RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a`) accepted, with no finding. It has three small corrections (C01–C03) and two format notes (N01, N02).
- Pass b (`RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b`) asked for changes. It has one finding (F01, P2), three small corrections (C01–C03) and one format note (N01).

Overlaps between the passes:
- a/C01 re-raises the same point as b/F01 (the missing section sign on Part II's §13.4).
- a/C03 and b/C02 are the same point (`d ≥ 1` is not needed).

Each overlap is settled once below.

Files changed:
- `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md`
- `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean`
- `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/sources.toml`

Unchanged:
- `metadata.toml`
- `design/plan.json`
- `additions.json`

There are no files under `additions/`.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b/F01, RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a/C01 (P2) — applied

Two citations changed from `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4` to `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4`:
- the `*Needs:*` line of 17.2;
- the 17.2 sentence of Layer 17's Dependencies.

Why the earlier reason no longer holds: the previous repair kept the bare form because the second part existed only as a board design. It is now an open pull request that adds its folder. I read its head, and `### 13.4 (d) Malle's upper bound with an explicit constant` states what 17.2 uses: given 𝒮, for a, n ≥ 1 and real X ≥ 1, at most A(d, n)·X^(1/a+1/n) embedded fields of degree ≤ d with abs(disc K) ≤ X satisfy Ind(a).

The section check now reads the citation against that head and reports 0 findings.

Pattern search: no other citation in the README lacks its sign.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a/C02 (small correction) — applied

The 16.2 headline in `Suggested.lean` is replaced by the Summary's form, which has content beyond unfolding: it needs G_K ≠ 1, which comes from transitivity (16.1(i)).

- Old: `satisfiesIndexCondition_iff_forall_le_permIndex`, with hypothesis `FiniteDimensional ℚ K`, stating Ind(a) ↔ ∀ g ∈ G_K, g ≠ 1 → a ≤ permIndex g.
- New: `satisfiesIndexCondition_iff_le_malleIndex`, with hypothesis `2 ≤ Module.finrank ℚ K`, stating Ind(a) ↔ a ≤ malleIndex G_K.

Other places updated to match:
- the README's 16.2 "Lean:" line;
- the "Formal statements" convention;
- the module docstring.

The prose statement of 16.2 already carried both forms and is unchanged.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a/C03, RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b/C02 (small correction) — applied

`hd : 1 ≤ d` is dropped from both theorems:
- 15.2: `d m : ℕ`, only `hm` remains;
- 17.3: `{d} (hd)` becomes `(d : ℕ)`.

README changes:
- 15.2 now reads "For a natural d and a natural m ≥ 1 …, N_0(m) = 1". Its route opens with the case d = 0, where U(0, m) = ∅. Its Check now covers d = 0.
- 17.3 now reads "For every natural d"; its Check becomes "d ≤ 1".
- The Summary now reads "for every natural d and every natural m ≥ 1".

Pattern repair: 18.6 changes from "For every d ≥ 1 and l ≥ 1" to "For every natural d and every l ≥ 1". Its statement is vacuous at d = 0.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a/N01 (format note) — applied

The term "the tree" is now defined:
- in the Conventions ("Comparisons"): "The tree means the other roadmaps of Tau Ceti's roadmap repository";
- at its first use, in the Summary: "the tree (the other roadmaps of Tau Ceti)".

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1a/N02 (format note) — applied

17.1 changes from "For naturals d, l and a real ε" to "For naturals d and l ≥ 1 and a real ε". This matches h_l of ArithmeticStatisticsPartIV §3.1 and the range "every l ≥ 1 in (e′)" of the second part's §13.6, which I checked at its head.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b/C01 (small correction) — applied

At the pin, `TauCeti.Multiquadratic.not_isSquare_discr` is `(hK : Module.finrank ℚ K = 2) : ¬ IsSquare (NumberField.discr K)`, in TauCeti/NumberTheory/Multiquadratic/Quadratic/Discriminant.lean, namespace `TauCeti.Multiquadratic`, with `[Field K] [NumberField K]`. That is exactly D′ = disc F for a quadratic F.

It is now cited in four places:
- the route of 18.3, where the case analysis is kept as the reason;
- 18.3's `*Needs:*` line;
- the 18.3 Dependencies sentence ("with Mathlib and Tau Ceti");
- "From Tau Ceti", as a new bullet, and the "already in Tau Ceti" list of the scope.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b/C03 (small correction) — applied

In `sources.toml`, the LSABC26 entry changes as follows:
- Its `locator` adds src/New/Vojta/TangentVectors/Main.lean (`LogTangent.hasBoundedHeightRelation_or_hasShortFamily`).
- Its `version_note` now says that url and sha256 record the README.md at the commit, and that the three cited files are read at the same commit, at the raw URL pattern given there.

In the References, [LSABC26] "Files cited" adds src/New/Vojta/TangentVectors/Main.lean.

I did not change `url` or `sha256`, which the sources service recorded. I checked the file at the commit: it declares `hasBoundedHeightRelation_or_hasShortFamily` in namespace `LogTangent`.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~1b/N01 (format note) — disputed

The note asks to add Part II sections to five `*Needs:*` lines:
- §10.1 to 14.2;
- §13.3 to 15.3;
- §§12.2, 12.3 and 13.6 to 17.1;
- §§13.1–13.4 to 18.1;
- §13.5 to 18.6.

None of these is a prerequisite. Each statement writes the compared bound out in full:
- 14.2(a): log rd(K) + (1/[K:ℚ])·Σ log N(v) + log lcm(1, …, n);
- 18.1: A(d, n′)·m^(1/n′), …;
- 18.6(i): B(d, l, 1)·abs(disc K).

Naming Part II's section is a remark, and no route uses it. The brief is explicit on both points:
- "A `*Needs:*` paragraph holds prerequisites only … remarks are ordinary prose outside it."
- Needs list what the statement and route need, "so that an implementer who proves it another way is not blocked behind an unrelated layer".

Listing them would hold back unconditional results behind Part II's conditional Layer 13 and its chain through Layers 7–12. For example, 18.1, the count of quadratic fields, would wait on those layers.

The edges are already visible to readers and tools:
- "From TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII" names each section with its use ("compared in 14.2", "stated for d ≤ 2 without 𝒮 in 18.1", "named in 18.6(i)").
- The merge-order edge to Part II is recorded, and depcheck counts it.

17.2's real need, §13.4, is now signed (F01).

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 16.2 new Lean form, A algebraically closed | K quadratic, a = 0, 1, 2 | G_K = S₂; permIndex(swap) = 2 − 1 = 1 = malleIndex; Ind(0), Ind(1) true, and 0, 1 ≤ 1; Ind(2) false (ind 1 ∉ {0} ∪ [2, ∞)), and 2 ≤ 1 false | agree | stated |
| same | K = ℚ(ζ₇+ζ₇⁻¹), a = 2, 3 | G_K = C₃; 3-cycle index 3 − 1 = 2 = malleIndex; Ind(2) true and 2 ≤ 2; Ind(3) false and 3 ≤ 2 false | agree | — |
| same | K = ℚ(∛2), a = 2 | G_K = S₃ contains a transposition of index 1, so malleIndex = 1; Ind(2) false, 2 ≤ 1 false | agree | — |
| same, hypothesis 2 ≤ [K:ℚ] | K = ℚ (degree 1), a = 1 | G_K = 1, malleIndex = sInf ∅ = 0; left true (every ind = 1 − 1 = 0), right 1 ≤ 0 false | hypothesis needed (README: "For K = ℚ … holds for every a") | kept |
| same, `IsAlgClosed` | A = K = ℚ(∛2), a = 1 | Hom(K, A) = {id}, G_K = 1, malleIndex 0; ind(K, id) = 3 − 1 = 2 ≠ 0, so Ind(1) true; right 1 ≤ 0 false | hypothesis needed, present | — |
| 15.2, d = 0 | m = 1, 6 | U(0, m) = ∅ (FiniteDimensional ⇒ finrank ≥ 1); N_0(m) = rad^(0−1 = 0)·∏p^(0·⌊log_p 0⌋) = 1 in Lean, 1 in README; 0 ≤ H(1) = 81; (0:ℝ) ≤ 2^(2·(0 + 3)³) = 2^54; README display 0 ≤ 54 ≤ 54 (log 0 = 0 convention) | true | `hd` dropped |
| 15.2, d = 1 | m = 6 | U(1, 6) = {ℚ}; N_1(6) = 6⁰·2^(1·0)·3^(1·0) = 1; 1 ≤ 81; 1 ≤ 2^(2·(log₂ 6 + 3)³) = 2^(2·174.2) | true | — |
| 15.2, d = 2 (unchanged values) | m = 6 | N_2(6) = 6·2^(2·1)·3^(2·0) = 24 ≤ (6·2)² = 144; #U(2, 6) = 8 ≤ H(24), log₂ H(24) = 146.1 | true | — |
| 15.2 Check, m = 1 | d = 0, 1, 3 | N_0(1) = 1, U(0, 1) = ∅; N_1(1) = N_3(1) = 1 (empty product), U = {ℚ} by base §1.2(ii) for d ≥ 1 | Check restricted to "m = 1 and d ≥ 1" | Check edited |
| 17.3, d = 0 | ε = 1 | left: set ⊆ embeddedFields A 0 = ∅, ncard 0 ≤ 0·X^(1/a+1) with C = 0; right: no m with 2 ≤ m ≤ 0 | both true | `hd` dropped |
| 17.3, d = 1 | ε = 1/2, a = 3, X = 5 | only ℚ: disc 1 ≤ 5, ind(ℚ, γ) = 1 − 1 = 0, so Ind(3); 1 ≤ 1·5^(1/3+1/2) = 3.82; right vacuous | both true | Check "d ≤ 1" |
| 17.1, Tor with l ≥ 1 | l = 1, d = 2 | h_1 = 1 ≤ C·D^ε forces ε ≥ 0 (Check unchanged); l = 0 now outside the range, where c^0 = 1 for every c would make h_0 = h_K | consistent with Part II §13.6 (l ≥ 1) | range stated |
| 18.3 route, Tau Ceti citation | D′ = −23, −4, 5, 8; 49 | none is a square; 49 = 7² is not a quadratic field's discriminant (cyclic cubic, Check), so it lies outside the lemma's hypothesis | consistent with the Checks | cited |
| 18.6, d = 0, 1 | K of degree ≤ 0; K = ℚ | vacuous; h = 1 ≤ 4¹·1 = 4 ≤ B(1, l, 1) | true | range widened |
| "the tree" | line 537 "No roadmap of the tree cites this one"; line 564 "No other roadmap of the tree" | both read correctly with "the other roadmaps of Tau Ceti's roadmap repository" | consistent | defined |

## Checks

- **Elaboration.** I ran `lake env lean` on `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean` from the content checkout. It exits 0 with exactly seven warnings, `declaration uses 'sorry'`, at lines 238, 255, 273, 305, 341, 353 and 367. No `TauCeti.*` object file was missing. The file has no `set_option`, no `lemma`, no `#eval`/`#print` and no sorry'd data.
- **Signatures.** I elaborated a scratch copy with `#check @name` for all 32 declarations. It exits 0 with the same seven warnings, and all 32 names resolved. Three elaborated types changed, and each matches its README statement:
  - `satisfiesIndexCondition_iff_le_malleIndex : ∀ (A) [Field A] [IsAlgClosed A] [CharZero A] (K : IntermediateField ℚ A), 2 ≤ Module.finrank ℚ ↥K → ∀ (a : ℕ), SatisfiesIndexCondition K a ↔ a ≤ malleIndex (galoisGroupOnEmbeddings K)`
  - `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound : ∀ (A) [Field A] [CharZero A] (d m : ℕ), 1 ≤ m → …`
  - `forall_malleCountBound_iff_forall_malleWeakUpper : ∀ (A) [Field A] [IsAlgClosed A] [CharZero A] (d : ℕ), …`

  No binder was lost; the file has no `variable` or `include`.
- **Dependency check** (`gate --depcheck … --movable`), verbatim: `depcheck: 56 roadmaps, 197 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`), verbatim:
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at 96e24ea)`
  - `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Citations** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found nowhere.
- **Names.** `roadmaps grep` finds neither the new name `satisfiesIndexCondition_iff_le_malleIndex` nor the old one in any roadmap on main or in any open pull request. The new fully qualified name is in this roadmap's own namespace.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 (`*Needs:*` and Layer 17 Dependencies) | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | yes, at the head of the open pull request that adds that roadmap | yes | a, n ≥ 1, X ≥ 1 real; used at d = n, a = ind(G) ≥ 1 (G ≠ 1), n′ ≥ 1, x ≥ 1 |
| 15.2 (Check, unchanged citation) | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, main | yes | U(d, 1) = {ℚ} for d ≥ 1; the Check now applies it only for d ≥ 1 |
| 17.1 (range of l) | ArithmeticStatisticsPartIV §3.1 | yes, main | yes | h_m for m ≥ 1 |

## Gate failures

None were listed for this round. None arise from the changes: the section check shows 0 findings and the dependency check 0 problems.

## Ownership

No target, definition or construction was added, and no notion moved down. The one new citation is a Tau Ceti declaration at the pin. Part II is now an open new-roadmap pull request, earlier in the merge order, and it is the citation's sole new reading point. It is not a revision, so nothing goes under "only an open revision defines".

## For the maintainer

- **Renamed Lean name.** `satisfiesIndexCondition_iff_forall_le_permIndex` is now `satisfiesIndexCondition_iff_le_malleIndex`, and its statement now carries `2 ≤ Module.finrank ℚ K`. No roadmap cites either name.
- **Hypotheses removed.** `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` lost `hd`, and `forall_malleCountBound_iff_forall_malleWeakUpper` lost `hd`, with `d` now explicit.
- **Part II citation.** §13.4 is now read at the head of Part II's open pull request. A renumbering there would now show up in the section check.
- **Untrusted text.** Neither review contained an instruction to act outside this job.
