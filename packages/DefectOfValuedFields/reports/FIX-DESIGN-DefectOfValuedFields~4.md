# FIX-DESIGN-DefectOfValuedFields~4

Round 4 repair of the design `packages/DefectOfValuedFields/design/README.md` and
`packages/DefectOfValuedFields/design/plan.json` against the review `REV-DESIGN-DefectOfValuedFields~3`
(1 finding, 1 small correction, 1 format note). The finding was verified and applied, and so were the
correction and the note. This is a design package, so there is no `Suggested.lean`, and nothing was
elaborated or `#check`ed.

## F01 (P2) — applied

I checked the claim against K16. Theorem 3.10 assumes only "nontrivially valued, characteristic `p`"
(K16 lines 722–729). Its proof takes 1) ⇔ 2) from Lemma 2.17(a) (line 730), and that lemma assumes
`K` henselian (lines 444–446). KK09 Proposition 2.14 has no henselian hypothesis and no
characteristic hypothesis (KK09 lines 412–414, with `p` the residue characteristic exponent, line
111).

I also checked the reviewer's instance. Fix prolongations `v` (`t`-adic) and `w` (`(t − 1)`-adic) to
`M = 𝔽_p(t)ˢ`, and let `K = Fix(D_w)`. The henselization of `(K, v)` is `Fix(D_v ∩ D_w)`. That field
is henselian for both restrictions, which are rank one and distinct, hence independent, so by F. K.
Schmidt's theorem it equals `M`. Hence `Kʰ = Kᵗ = Kˢ`. `K` is not henselian for `v`, because
otherwise it would be separably closed, and its residue field for `w` is `𝔽_p`. So condition 1)
fails and condition 2) holds.

Change, §6.3. Old: "For nontrivially valued `K` of characteristic `p`, … (K16 Theorem 3.10); the last
equivalence holds for every nontrivially valued `K` (… KK09 Proposition 2.14)". New: "For
nontrivially valued henselian `K` of characteristic `p`, … (K16 Theorem 3.10, whose first
equivalence is K16 Lemma 2.17(a), stated for henselian fields). The last equivalence holds for every
nontrivially valued `K`, henselian or not and of any characteristic (… KK09 Proposition 2.14), since
a separable-algebraically maximal field is henselian (§2.4)."

The reviewer's instance is added as a negative-control Check in §6.3. In plan target 6.3 the
statement now lists the henselian characteristic-`p` chain and the KK09 equivalence separately, and
the hypotheses are split into three entries (the Theorem 3.2 list, the Theorem 3.10 list, KK09). The
locator gains "Lemma 2.17(a)", and the test `decomposition_field` is added.

Pattern search. I looked for other statements that take an equivalence with `Kᵗ = Kˢ` or `Kᵃ = Kᵗ`,
or a source result stated for henselian fields, without the henselian hypothesis:

- §6.1: the equivalence there is already "for henselian `V`".
- §6.2 and the K16 Theorem 3.2 list in §6.3 both already say "henselian".
- K16 Corollary 3.4 (§6.3, equal characteristic) is stated by K16 for arbitrary valued fields (lines
  607–612). It is true because algebraically maximal and tame fields are henselian.
- §2.3 (tame lifting, K16 Theorem 2.22) already says "for henselian `K`".
- §6.5 already says "henselian" (RS).
- §7.1 cites KR23 Proposition 3.8, which needs no henselian hypothesis (KR23 lines 1046–1053).

None of these changed.

## C01 (correction) — applied

I checked KN. Lemma 2.7 assumes a unique prolongation (KN line 263). §2.3 defines the defect of an
h-finite extension as `d(Lʰ/Kʰ)` for a fixed prolongation to `K̃` (lines 361–372). (20) and (21) are
the completion-defect formulas.

Change, §1.2. Old: "KN Lemma 2.7, (20), (21) for the general case". New: "KN §2.3 with Lemma 2.7 for
the general case". The same change is made in the plan locator of target 1.2 ("KN §2.3, Lemma 2.7").
No other part of the roadmap cites KN (20) or (21), so the two equations are also dropped from KN's
`locator` in `sources.toml`. (9) and (10), which §§1.1 and 1.4 cite, stay.

## N01 (format) — applied

- Heading of §2.6. Old: "Comparisons with defectless hypotheses on main". New: "Comparisons with
  defectless hypotheses in other roadmaps".
- Downstream consumers, last bullet. Old: "Roadmaps on main that use defectless hypotheses (…) cannot
  import this roadmap". New: "Other roadmaps that use defectless hypotheses (…) precede this one and
  do not import it".
- Same pattern in Scope and ownership. Old: "notions that roadmaps on main state in a special
  setting". New: "notions that other roadmaps state in a special setting".

No "on main" is left in the README. Because the roadmap is a design and not yet on main, no anchor
needs to be kept.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §6.3 chain 1)–5), henselian, nontrivial, char `p` | `𝔽_p((t))` | `X^p − X − 1/t` purely wild with `e = p`, so `Kᵗ ≠ Kˢ`; `Γ = ℤ` not `p`-divisible; all five conditions false | consistent | none |
| same | `M = 𝔽_p(t)ˢ` with `v` | separably closed and henselian: `Kᵗ = Kˢ = M`; no proper separable extension; `Γ = ℚ`, residue field `𝔽̄_p`; all five conditions true | consistent | none |
| same, henselian hypothesis dropped | decomposition field `K = Fix(D_w)` with `v` | `Fix(D_v ∩ D_w) = M` (F. K. Schmidt), so `Kᵗ = Kˢ` is true; `K` is not henselian, so 1) is false | breaks without the hypothesis | henselian added; new Check |
| same, nontriviality dropped | trivially valued `𝔽_p(t)` | henselian, `Kᵗ = Kˢ`, separably tame; residue field `𝔽_p(t)` imperfect, so 5) false | hypothesis needed (existing Check) | none |
| KK09 equivalence, any `K` | decomposition field `K` | not separably tame; `Kʰ = Kˢ ≠ K` is immediate, so not separable-algebraically maximal: both sides false | holds | "henselian or not" added |
| same, non-henselian | `𝔽_p(t)`, `t`-adic | not henselian, so 1) false; `Kʰ ≠ K` immediate, so right side false | holds | none |
| same, char 0 | `ℚ_p`; `ℂ_p`; `ℚ((t))` (`p = 1`) | `Γ = ℤ`: both sides false; `Γ = ℚ`, residue field `𝔽̄_p`, algebraically maximal: both true; henselian with residue characteristic `0`, so defectless and algebraically maximal: both true | holds | "of any characteristic" added |
| New Check (§6.3) | `K = Fix(D_w)` | henselization `= Fix(D_v ∩ D_w)`; restrictions of rank one and distinct, hence independent; residue field for `w` is `𝔽_p` (henselization is immediate), not separably closed | true; tells "henselian" from "not henselian" | added |
| §6.1 against the Check | same `K` | `IsSeparablyTameField` holds for `v` ⇔ `Kʰ = M` is separably tame: true; ⇔ `Kˢ = Kᵗ`: true | consistent | none |
| §1.2 with the new locator | `M = L`; KN Example 2.14 | `d(M/L) = 1`, `d(M/K) = d(L/K)`; towers: `d(M/K) = d(Mʰ/Kʰ) = d(Mʰ/Lʰ)·d(Lʰ/Kʰ)`, using Lemma 2.7 over a henselian base; the compositum example is not a tower | holds | locator only |

## Checks run

Dependency check (on the edited README):

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

There is no UPWARD or CYCLE line.

`roadmaps resolve` on the edited README, checked against main and the 374 open heads: no
cross-roadmap citation and no Lean name was found missing.

`plan.json` round-trips byte for byte through `json.dumps(…, ensure_ascii=False, indent=1)`. The edit
script checked the old text of each field before replacing it.

There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check` file.

Ownership: no new target or construction was added. F. K. Schmidt's theorem is used only inside a
Check, named as a standard fact, and is not a prerequisite of any target.

No gate failures were listed for this round.

## For the maintainer

- No name that other roadmaps cite changed. The only heading changed is §2.6, and §2.6 keeps its
  number.
- §6.3 now says what K16 Theorem 3.10 needs. The source has the same slip, already listed among the
  review's "Source issues".
