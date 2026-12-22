# Answer to human review: ZerosOfEllipticLFunctions (pull request 7622, head 992367a → a88d793)

One comment (CBirkbeck, comment-7960485204) with one request, numbered H01: add one item to
`## Downstream consumers`. Its opening sentences set the scope of the comment and ask for nothing. The
item is added to `TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md`. Nothing else changes, and
`Suggested.lean` is untouched.

## H01 (CBirkbeck) — applied

`TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md` lines 1052–1057, a new fourth bullet under
`## Downstream consumers`. It says that a derivation of the tent hypothesis uses 4.2 and 6.3 to give the
statements on zeros: every zero of `Λ(E, s)` has real part `1` (2.2), and, under `(CFE_m)` of 6.2, every
zero of `Λ(Sym^m E, s)/Λ_0(s − m/2)^(e_m)` has real part `(m + 1)/2`. It says that roadmaps of the
family restating OAI26lib, among them ArithmeticTensorProductFormula, name the statement on zeros of 2.2
among the end results of their programme, reached from inputs they name, and that this roadmap relies
on none of them.

The item also names the tent hypothesis of 6.3 for `Sym^m E` and the hypothesis `(CFE_m)`. For
`m ≥ 2`, 6.3 takes its own hypothesis and not that of 4.1, which is its case `m = 1` (README line 1005).
So "the tent hypothesis of 4.1 feeds 6.3" alone would not be accurate.

Evidence:
- ArithmeticTensorProductFormula has an open roadmap pull request. Its README, line 3 at head
  `f8019b2`, opens its Summary with the three results its programme ends in, the first being "every zero
  of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1
  (ZerosOfEllipticLFunctions)".
- That README also calls itself the first of ten parts restating the formal library behind the
  manuscript's tensor chapter, read at commit 25d68c0, the commit of `[OAI26lib]` here.
- No other roadmap is named, and ArithmeticTensorProductFormula has no folder on main.
- Neither `README.md` nor `Suggested.lean` of this roadmap cites ArithmeticTensorProductFormula or any
  roadmap of that family, by grep. The dependency check has no edge to them.

## The same defect elsewhere

The README's other mentions of the derivation agree with the new item and need no change:
- the paragraph after the Summary bullets (lines 32–35): the manuscript asserts the tent bound, and that
  derivation is not part of the roadmap;
- the `Not proved here` paragraph of `## Scope and ownership` (lines 1136–1148).

The README has no other place where a consumer of the statement on zeros is recorded or left out.

Not a finding of this roadmap, for the operator: other open pull requests name this roadmap by its
former name, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions. They are
ArithmeticTensorProductFormulaPartII (README line 3), ArithmeticTensorProductFormulaPartIII (README
line 3) and MetricUltraproductsOfNormedRings (README line 9). The merge order also lists the former name.
ArithmeticTensorProductFormula, BooleanCircuitsAndBitArithmetic and NoPatchRuleByDiagonalization use the
current name.

## Citations in the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (H01) | ArithmeticTensorProductFormula (Summary) | yes, open pull request at head f8019b2 | not used: named as a consumer, no `*Needs:*` edge | Summary line 3 names the statement on zeros (ZerosOfEllipticLFunctions) among its programme's three end results |

The new item has no `*Needs:*` clause and cites no supplier. Its own ids (2.2, 4.1, 4.2, 6.2, 6.3) exist
and say what the item says of them (see the table below). `tauceti-roadmap signs` reports 0 problems.

## Adversarial pass on the added sentences

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| The tent hypothesis of 4.1 gives the hypothesis of 4.2 | `h₀ = 1/10`; `h₀ = 5 > log 2` | Take `h = h₀/2 = 1/20` or `h = (log 2)/2 ≈ 0.347`, in `(0, log 2]` and below `h₀`. If `\|T_(E,h)\| ≤ B` on `[0, ∞)`, then `∫_0^∞ \|T_(E,h)(d)\| e^(−εd) dd ≤ B/ε < ∞` for every `ε > 0` | agrees with 4.2, "In particular the tent hypothesis of 4.1 implies it" (line 538) | none |
| 4.2's conclusion is the statement on zeros of 2.2 | 2.2, 4.2 | 4.2 gives the elliptic Riemann hypothesis, every zero of `Λ(E, s)` on `Re s = 1`, which is what 2.2 defines | agrees | none |
| 6.3 gives zeros of `Λ(Sym^m E, s)/Λ_0(s − m/2)^(e_m)` on `Re s = (m + 1)/2` | `m = 1`, `m = 4` with CM (`y² = x³ − x`) | `s = u + m/2` sends `Re u = 1/2` to `Re s = (m + 1)/2`. At `m = 1`: `e_1 = 0` (`4 ∤ 1`) and the line is `Re s = 1`, the case of 4.2 (6.3 Check). At `m = 4` with CM: `e_4 = 1`, and the quotient is by `Λ_0(s − 2)`, on `Re s = 5/2` | agrees with the first bullet of 6.3 (lines 1008–1009) | none |
| 6.3 needs `(CFE_m)` and the tent hypothesis for `Sym^m E`, not that of 4.1 | 6.3, `m = 2` | 6.3's hypothesis bounds `T_h[n ↦ c_m(n)/√n]` with `c_2(p^j) = (log p)(b_2(p^j) − e_2)`, a different weight from `Λ_E(n)/n` | the reviewer's wording needs this precision | the item names both tent hypotheses and `(CFE_m)` |
| ArithmeticTensorProductFormula names the statement on zeros of 2.2 as an end result | its README line 3 at f8019b2 | "every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions)", with "reached … from named inputs" | agrees | none |
| This roadmap relies on none of them | grep of `README.md` and `Suggested.lean`; depcheck | 0 hits for ArithmeticTensorProductFormula, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets, TateShafarevichFiniteness; depcheck lists no edge to them | agrees | none |
| The named roadmap has an open pull request or a folder on main | `gh pr view 7719` (read only); `git ls-tree origin/main` | state OPEN; no folder on main | agrees with the reviewer's condition | none |

`Suggested.lean` is unchanged, so no `#check @name` pass was rerun. The elaborated signatures in the
job's `signatures.md` stand, and the build below elaborates the unchanged file.

## Build

`lake build TauCetiRoadmap.ZerosOfEllipticLFunctions.Suggested`: `Build completed successfully (9220
jobs).` It gave only the expected `declaration uses 'sorry'` warnings (e.g. lines 146, 174, 188, 207,
229, 243, 254).

## Gate

    gate ZerosOfEllipticLFunctions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 12317da)

Dependency check (`gate --depcheck … --movable --pr 7622`):

    depcheck: 80 roadmaps, 298 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line for this roadmap.

Section check (`gate --sections … --pr 7622 --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 12317da)
    sections: 0 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Commit: `a88d79320 ZerosOfEllipticLFunctions: review repairs (downstream consumers: tent-hypothesis
derivations and the OAI26lib family's end goal)`. Not pushed.

## Filed text

Filed text: none found.
