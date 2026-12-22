# Answer to human review: ZerosOfEllipticLFunctions (pull request 7622, head 3cbc086 → 992367a)

One comment (CBirkbeck, comment-7957438617) with three requests, numbered H01–H03 in the order of its
bullets. Its opening sentence states the scope of the comment and asks for nothing. All three are
applied in `TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md`, `## Scope and ownership`. Nothing
else changes, and `Suggested.lean` is untouched.

## H01 (CBirkbeck) — applied

`TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md` line 1064: "No other roadmap states these: the
nearest are" → "Nearby statements in other roadmaps:". The list after it stays word for word: the five
roadmaps (PositivityOfDirichletSeriesWithKernels Layer 6, GeneralizedRiemannHypothesisFromWindowBounds
Layers 1–3, RiemannHypothesisStatementsAndConsequences §8.4a, ZerosOfLFunctions §8.4,
AnalyticNumberTheoryPartI §1.8), what each has, and the comparison of 5.2 with AnalyticNumberTheoryPartI
§1.8. "Nearest" is also dropped, because it is a ranking over all roadmaps and goes stale in the same
way.

## H02 (CBirkbeck) — applied

`TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md` lines 1116–1124: "is stated as a hypothesis because
no roadmap states it in every case" → "For every `m ≥ 1` and every `E`, this roadmap takes the
continuation and functional equation of the quotient `Q_m(u) = Λ(Sym^m E, u + m/2) / Λ_0(u)^(e_m)` as a
hypothesis, `(CFE_m)` of 6.2. The cited roadmaps supply it in these cases: …"; and "the continuation of
the quotient by `Λ_0^(e_m)` is assembled by no roadmap" → "this roadmap does not derive from that
decomposition the continuation of `Q_m`". The cases stay as they were: `m = 1` from
EllipticCurveModularity Layer R29.6 (2.1), and non-CM `m ≥ 2` from ModularityAndLanglandsExtensionsPartII
§§14.6 and 13.13 through ModularityAndLanglandsExtensions §4.17. In the CM case,
ModularityAndLanglandsExtensions §4.13 gives the decomposition. The old "its continuation" referred to
`Λ(Sym^m E, s)`, but `(CFE_m)` concerns the quotient `Q_m`. The new text writes `Q_m` out exactly as 6.2
(line 968) defines it.

## H03 (CBirkbeck) — applied

`TauCetiRoadmap/ZerosOfEllipticLFunctions/README.md` line 1130: "Not planned in any roadmap: the
derivation of the tent hypothesis." → "Not proved here: the derivation of the tent hypothesis." The rest
of the paragraph (the inputs OAI26RHE uses, with locators, and the sentence "this roadmap states both
directions of that equivalence and proves neither side") is unchanged.

## The same defect elsewhere

I searched the README and `Suggested.lean` for other claims of this kind ("no roadmap", "no other",
"any roadmap", "by no", "not planned", "nowhere", "nobody", "has no", "there is no", "absent",
"missing", "lacks"). The only matches are mathematical statements, such as "`Λ_W(1) = 0`: there is no
pair with `N𝔭^j = 1`" at line 165 and "`K_h` has no zero with `Re z > 0`" at line 447. The other match
is the remark at Conventions, lines 86–88, that the pins have no completed symmetric-power
L-function. That remark describes the pinned library, which this brief's `Suggested.lean` rules ask the
roadmap to give. The Summary (lines 33–35, "that derivation is not part of the roadmap") already says
what this roadmap does. Nothing else needed changing.

## Citations in the changed sentences

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (H02) | ModularityAndLanglandsExtensions §4.17 | yes, on main (heading "The completed symmetric power L-function `Λ(Sym^n E, s)`") | yes | the completed function in `Q_m` |
| Scope and ownership (H02) | EllipticCurveModularity Layer R29.6 | yes, on main ("The converse, modularity, and analytic continuation") | yes | gives `(CFE_1)` through 2.1; ModularityAndLanglandsExtensionsPartII §14.6's `n = 1` Check names the same layer |
| Scope and ownership (H02) | ModularityAndLanglandsExtensionsPartII §14.6 | yes, on main | yes | entireness of `Λ(Sym^n E, s)` for `E/ℚ` without CM and `n ≥ 2` |
| Scope and ownership (H02) | ModularityAndLanglandsExtensionsPartII §13.13 | yes, on main | yes | completed `L(s, Sym^n π)` entire with the expected functional equation, for `F` totally real and `π` non-CM; `F = ℚ` is totally real |
| Scope and ownership (H02) | ModularityAndLanglandsExtensions §4.13 | yes, on main | yes | CM case: decomposition of powers of a quadratic induction into induced characters |
| Scope and ownership (H01) | PositivityOfDirichletSeriesWithKernels Layer 6 | yes, on main (sub-roadmap under RiemannHypothesisForDirichletLFunctions) | not used; comparison only | heading "Landau's theorem for Laplace transforms, classical and windowed" |
| Scope and ownership (H01) | AnalyticNumberTheoryPartI §1.8 | yes, on main | not used; comparison only | heading "Weil's explicit formula (Mestre's formalism)" |

The citations of the H01 list that this round did not change (GeneralizedRiemannHypothesisFromWindowBounds
Layers 1–3, RiemannHypothesisStatementsAndConsequences §8.4a, ZerosOfLFunctions §8.4) are unchanged
text. The worker's citation index (`roadmaps resolve`) lists no cross-roadmap citation of this README
as found nowhere.

## Adversarial pass on the changed sentences

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `(CFE_m)` is taken as a hypothesis for every `m ≥ 1` and every `E` | 6.2 (line 968) and 6.3 (line 1005) | 6.2 defines `(CFE_m)` for `m ≥ 1`; 6.3 opens "Prove, for `m ≥ 1`" and assumes `(CFE_m)` in each bullet | agrees | none |
| `Q_m` as written | 6.2 line 968 | `Q_m(u) = Λ(Sym^m E, u + m/2) / Λ_0(u)^(e_m)` in both places, character for character | agrees | old "its continuation" (of `Λ(Sym^m E, s)`) narrowed to `Q_m` |
| `m = 1` case from EllipticCurveModularity Layer R29.6 (2.1) | `Q_1(u) = 2Λ(E, u + 1/2)` (6.2 Check, `e_1 = 0`) | `Q_1(1 − u) = 2Λ(E, 3/2 − u) = 2Λ(E, 2 − (u + 1/2)) = ±2Λ(E, u + 1/2) = ±Q_1(u)`, so `ε_1 = ±1` and `|ε_1| = 1` | agrees | none |
| non-CM `m ≥ 2` case | `e_m` (line 939: `1` only for CM and `4 | m`); §14.6 for `n ≥ 2`; §13.13 FE | for non-CM `E`, `e_m = 0`, so `Q_m(u) = Λ(Sym^m E, u + m/2)`; the FE `s ↦ m + 1 − s` at `s = u + m/2` is `u ↦ 1 − u` | agrees | none |
| non-CM `m ≥ 2` with `m = 1` excluded | §14.6 Checks | §14.6 states `n ≥ 2` and leaves `n = 1` to EllipticCurveModularity Layer R29.6, matching the split of the bullet | agrees | none |
| CM case: §4.13 decomposes `Sym^m` | §4.13 statement | `π_E` for CM `E/ℚ` is the automorphic induction of a Hecke character of an imaginary quadratic field, the hypothesis of §4.13 | agrees | the derivation is said not to be done here; nothing is claimed about other roadmaps |
| "Not proved here: the derivation of the tent hypothesis" | 4.1, 5.5, 6.3 | 4.1 and 6.3 define the tent hypotheses and take them as hypotheses; no section proves them; 5.5 makes the elliptic one equivalent to RH for `L(E, s)` | agrees | none |

## Build

`lake build TauCetiRoadmap.ZerosOfEllipticLFunctions.Suggested`: `Build completed successfully (9220
jobs).` The only messages are nine `declaration uses 'sorry'` warnings, one for each sorried headline.
`Suggested.lean` is unchanged, so its elaborated signatures are as the worker's `signatures.md` lists
them, and no `#check` comparison was needed.

## Gate

    gate ZerosOfEllipticLFunctions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 FAIL
      depcheck: NOT IN ORDER: ZerosOfEllipticLFunctions (insert it after its last supplier)
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)

The single failure, `depcheck=1`, is the line "NOT IN ORDER", and it is not a defect of this README.
`board/merge-order/ORDER.txt` (line 290) still lists the roadmap under its former name,
`TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`, from before the rename to
`ZerosOfEllipticLFunctions` in commit 8cae905. The README at 3cbc086, before this round, gives the same
line. The fix is to rename the entry in the merge-order file, which this round may not edit. There is
no UPWARD or CYCLE line.

Dependency check (`gate --depcheck … --movable --pr 7622`):

    NOT IN ORDER: ZerosOfEllipticLFunctions (insert it after its last supplier)
    depcheck: 79 roadmaps, 292 edges, 1 problem(s)

Section check (`gate --sections … --pr 7622 --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
    sections: 0 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Commit: `992367a ZerosOfEllipticLFunctions: review repairs (scope sentences say what this roadmap
assumes, not what no roadmap states)`. It is not pushed.

## Sources

No source was added, fetched or newly cited. The changed sentences cite no source, and the OAI26RHE
locators of the H03 paragraph are unchanged. `needs-references.toml` was not written.

## Beyond the filed text

Nothing: this round adds no target, Check, supplier contract or source.

## Filed text

Filed text: none found.
