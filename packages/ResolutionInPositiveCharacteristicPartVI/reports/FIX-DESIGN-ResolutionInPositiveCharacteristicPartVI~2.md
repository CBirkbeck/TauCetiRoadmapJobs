# FIX-DESIGN-ResolutionInPositiveCharacteristicPartVI~2 — repair of the design review

Review answered: REV-DESIGN-ResolutionInPositiveCharacteristicPartVI (of 277ba44), findings F01–F04,
small corrections C01–C03, format notes N01–N02. Files changed:
`packages/ResolutionInPositiveCharacteristicPartVI/design/README.md`, `design/plan.json`,
`packages/ResolutionInPositiveCharacteristicPartVI/sources.toml` (version note only).

## F01 (P2) — not actionable in this package: it asks for an order decision (ResolutionInPositiveCharacteristicPartIV accepted and placed in the merge order before this roadmap); moving Part IV's notions here would re-plan its sections

No edit of this README can make a board design consumable. As the review asks, the ids were
confirmed at the head of Part IV's design (board commit 547044f, its README read read-only): every
cited section exists, §§1.1, 1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1,
7.3, 8.1 and 8.3, and so do the two places this round newly relies on, §7.1(b) (a spherically
complete `D` of a coordinate basis has an orthonormal p-basis of length `|X|`, used in step 2 of
10.1) and §3.1 (orthonormal p-bases, now on the needs of 9.1). §3.5(c) and (d) state what 4.2, 4.3
and 9.2 use (existence of contractive perturbations over a complete target, with the map `e` that
fixes the constant term; the unique lift into power series, bounded and contractive for distortion
`1`). The board review of that design (needs_changes) asks for no renumbering. The section check
lists these citations as UNRESOLVED (60 lines, below) until Part IV is placed.

## F02 (P2) — applied

2.1: "ultrametric normed commutative ring with `‖1‖ = 1`" → "ultrametric seminormed commutative
ring (submultiplicative) with `‖1‖ = 1`, no completeness or separation", route through the separated
completion of TropicalAndBerkovichArithmetic §0.12 (Needs §0.7 → §0.12); Conventions spectrum
"seminormed"; 5.3 step 1 states `M ⊗_K M` is ultrametric with `|1 ⊗ 1| = 1`; new Check `ℚ ⊆ ℚ_p`.

Evidence checked: TropicalAndBerkovichArithmetic §0.12 (main) defines the seminormed category and
states that restriction from the separated completion is a homeomorphism of spectra; §0.13 is
seminormed. OAI26lib NA/BerkovichSpectrum/SpectralRadius.lean, exists_hom_attaining_spectralRadius
(OAI26lib line 110 of that file's text): `SeminormedCommRing`, `IsUltrametricDist`, `NormOneClass`;
Basic.lean line 33: the spectrum of a seminormed ring. The locator of 2.1 now names that theorem.
Pattern searched: the only use of 2.1 on a non-separated ring is 5.3 (3.2 applies 2.1(b) to
`R{X_σ}` with `R` normed; 3.3 to a complete pushout).

## F03 (P2) — applied

9.1 now has (a) the Newton step (unchanged) and (b) "for `K` ultrametric of characteristic `p` with a
finite orthonormal p-basis and `A` integral, `T_A` is a Tate subring at `p`", with route, locators and
needs (+ Part IV §3.1). The Check asserting it became a computed one (`K` perfect,
`A = (0, X + X^p)`); 10.1 step 2 says where both p-bases come from.

Evidence: AS/Projection.lean ball_induction (OAI26lib line 199) asks a normed field, ultrametric,
`CharP K p`, `A` integral, a finite family with `IsPBasis` and `PMonomialBound p x 1`; no
completeness. AR/FrameRatioCriterion.lean isTateSubring_of_basis (line 130) packages it for an
`IsOrthonormalPBasis`, and isTateSubring_source / isTateSubring_target (lines 135, 139) use the
orthonormal p-basis of `D` from the complete coordinate basis and the p-basis of the Cartier data —
the sentence added to step 2 of 10.1 (Part IV §7.1(b); the axis `a`). Other uses: 9.3 now cites
"9.1(a)" for the tube induction; 10.2 uses (b) only through 10.1.

## F04 (P2) — applied

New `gaps` entry `ddr-pbasis-lifting-prank` (DerivedDeRhamCohomology, Layer 0, expected §0.27),
listed under that supplier with statement (lifting along a p-basis of a field; `[L : L^p]` under
finite extensions; p-bases in algebraic extensions), route and three Checks; cited by layer and
title on the needs of 4.2, 4.3, 5.4 and 9.2 beside Part IV §3.5; step 1 of 5.4 kept.

The routes now show the use. In 4.2 the two perturbations agree on `H` because a ring map out of `H`
into power series is fixed by its constant term and its values on a p-basis: this is the Lean's own
argument (AR/FrameRatios.lean, perturb, through disc_eq and IsPSpanning.mvPowerSeries_ext). 4.3 is
added beyond the review's list because its step 2 repeats the perturbation of 4.2 (the Lean's
detect, shared by both). In 9.2 the clause gives existence and uniqueness of the lift into power
series and Part IV §3.5(d) its bounds. Ownership: nothing on main or at an open head states these
facts (`roadmaps grep` for lifting along a p-basis, the p-rank under finite or algebraic extensions:
no match); Tau Ceti has `TauCeti.IsPBasis.finrank_fieldRange_frobenius` only, Mathlib nothing. The
open pull request of ResolutionInPositiveCharacteristicPartV adds a different DerivedDeRhamCohomology
§0.27 (p-bases of local rings: formal smoothness, regular parameters, a regularity criterion), not
these statements. The Scope and ownership paragraph on p-bases was rewritten accordingly; it keeps a
clause that ResolutionInPositiveCharacteristicPartII plans the ring form of these facts (its filed
addition to DerivedDeRhamCohomology, clauses (d) and (f)).

## Small corrections and format notes

All applied; none disputed.

- **C01.** The factorisation and Cartier-data headlines of the Summary now carry the hypotheses of
  8.4 and of 10.4(b), (c) (including those on `τ` and `f`, and the case in which the degree is
  bounded). The frame-gap headline had the same omission (the hypotheses on `D` and the ambient
  field of 4.3) and was completed too. The Summary is now 573 words, above the guide of about 500.
- **C02.** The sentence on the unread file is deleted; 1.1 names EntriesThrough.mul_sub, .mul,
  .inv (checked in the cached Superdiagonal.lean, lines 36–117), and the manifest's version note
  says the file was read.
- **C03.** Clause (c) of the planned SchemeAndStackFoundations section now concludes
  `AlgebraicGeometry.GeometricallyConnected` for `Spec S → Spec K` (pinned at
  `Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`, line 39), listed under From Mathlib and
  in the section's needs.
- **N01.** "Status (as filed)" → "Status" on every section; "by the filer" removed from thirteen
  routes; "The filing states …" in 7.1 reworded; the open-revision phrases removed with N02.
- **N02.** Expected ids changed to the next free ids on main: AdicSpacesPartII §R0.24 → §R0.23,
  SchemeAndStackFoundations §0.35 → §0.32 (Conventions, Layer 2, 2.2, 2.3, contracts, plan). Neither
  is mentioned on main.

## Checks

Dependency check:

```text
candidate: ResolutionInPositiveCharacteristicPartVI is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 134 roadmaps, 642 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (final run, after the last edit):

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:160: ResolutionInPositiveCharacteristicPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:192: ResolutionInPositiveCharacteristicPartIV §1.2: no roadmap has that name
… (57 more lines of the same form, for ResolutionInPositiveCharacteristicPartIV §§1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1, 8.3)
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:1588: ResolutionInPositiveCharacteristicPartIV §8.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 60 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 60 lines are citations of ResolutionInPositiveCharacteristicPartIV, the subject of F01; there is no
CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and the planned sections cited by layer resolve. The
count rose from 59 to 60 by the new need of 9.1 on Part IV §3.1.

`roadmaps resolve` lists two leads, both expected: ResolutionInPositiveCharacteristicPartIV §1.1
(F01) and ProfiniteCohomologyPartII §1.7 (a planned addition). There is no `Suggested.lean` at the
design stage, so no `#check` pass applies.

## Adversarial pass (statements added or changed this round)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1(a), seminormed | `M ⊗_ℚ M`, `M = ℚ_p`, `a = z = α⊗1 − 1⊗α` (`α ∉ ℚ`); `a = 1⊗1`; zero ring | `|z|_π ≤ |α − α_m|_p → 0`, so `inf ‖zⁿ‖^(1/n) = 0 = |μ(z)|` for multiplication `μ`; `inf = 1 = |μ(1⊗1)|`; the zero ring has `‖1‖ = 0`, excluded | holds | seminormed; Check added |
| 2.1(b), seminormed | the same ring | every point vanishes at `z` (`x(z) ≤ |z|_π = 0`); `μ` realises a point into the complete algebraically closed `ℂ_p` after composing | holds | none |
| 5.3 step 1 | `|1⊗1|_π` | `= ‖1‖·‖1‖ = 1` by the cross norm of the planned AdicSpacesPartII section | 2.1 applies | sentence added |
| 9.1(b) | `K` perfect, `A = (0, X + X^p)`; `A = (1, X)`; `A` the identity | `y_A = c_0⁻¹(T − c_1 y_A^p) = T − y_A^p` with `c_0 = c_1 = 1`, `q = 1`; for `(1, X)`: `q = p`, `y_A = T^p ∈ S′`, `T_A` = Tate series (`‖a^p‖ → 0` iff `‖a‖ → 0`); identity: truncations converge | holds; the variant without `p`-th powers fails on `(0, X + X^p)` (`y_A` not Tate) | new clause, Check |
| 10.1 step 2 | complete coordinate basis | `D` spherically complete ⇒ orthonormal p-basis of length `|X|` (Part IV §7.1(b)); `L = D̂` has the axis `a` | hypotheses of 9.1(b) met for `P` and `Q` | sentence |
| DDR addition (a) | `K = 𝔽_p(t)`, `S = K[ε]/(ε²)`, `y = t + ε`; `S = K × K`; nilpotent tower | lift `c ↦ c + c′ε`: `t² ↦ t² + 2tε = (t+ε)²`, `t^p ↦ t^p = (t+ε)^p`; `K × K`: second component would kill `t`, no lift; `(J^(p^k))^p ⊆ J^(p^(k+1))` | holds; kernel hypothesis needed | Checks |
| DDR addition (b) | `𝔽_p(t^(1/p))/𝔽_p(t)`; `𝔽_(p²)/𝔽_p`; `𝔽_p(t_1, t_2, …)` and a finite extension | `p = p`; `1 = 1`; both infinite | holds | none |
| DDR addition (c) | `L = 𝔽_p(t^(1/p))`, `x = (t)`; `L = 𝔽_p(t, √(t+1))`, `p` odd | `t ∈ L^p`, not p-independent, not a p-basis; `√(t+1) = (√(t+1))^p / (t+1)^((p−1)/2)` lies in `L^p(t)`, and `[L : L^p] = p` by (b): `(t)` stays a p-basis | p-independence in `L` needed | Check |
| 4.2, agreement on `H` | `H = M`; the Lean's perturb | coprojections equal, perturbations equal; the second perturbation is built to match the first on the p-basis of `H`, then uniqueness | consistent with AR/FrameRatios.lean | route sentence |
| 4.3 step 2 | `C_k = D` | perturbations along `z` and `b` agree on `H` by the same uniqueness | consistent | route, need |
| 5.4 step 1 | `L/H` inside `M`, `x` orthonormal in `M` | `x` p-independent in `L` (`L^p ⊆ M^p`), so (c) gives a p-basis of `L` | holds | sentence, need |
| 9.2(a) | `τ = C`, `v = 1` | values on `a` constant, unique lift the constant map, `β = ι_*` | consistent with the Check | route, need |
| SSF addition (c) | `S = 0`; `K[x]/(x²)`; `ℚ(i)/ℚ` | `Spec 0 = ∅` is not connected (Mathlib's `ConnectedSpace` asks nonempty); `Ω[x]/(x²)` local; `ℚ(i) ⊗ ℚ(i) ≅ ℚ(i)²` disconnected | matches Mathlib's notion | wording |
| Summary headlines | against 4.3, 8.4, 10.3, 10.4 | each hypothesis of the sections appears; the degree bound only in the case of 10.4(c) | consistent | C01 |

## Filed text

| filed section | where | carried |
|---|---|---|
| Statuses | every section | statuses unchanged; label "Status (as filed)" → "Status" (N01) |
| §1 | 1.1, 1.2 | same; the sentence on an unread file removed, locators now name the checked declarations |
| §2(c), §2(iii) (realisation clauses) | Conventions; 2.1 | reworded, seminormed as filed: the design had narrowed them to normed rings (F02), which this repair removes |
| §2 Needs: addition to ASII §R0.18 | AdicSpacesPartII §R0.23 (planned) | moved; expected id changed (N02) |
| §2 Needs: addition to SSF §0.7 | SchemeAndStackFoundations §0.32 (planned) | moved; expected id changed (N02); (c) names Mathlib's geometrically connected morphisms (C03) |
| §4(ii) | 4.2 | reworded; "Part II's addition to DerivedDeRhamCohomology §0.23 (d)" carried as the planned DerivedDeRhamCohomology section (Layer 0, expected §0.27), recorded as this brief records a supplier gap: ResolutionInPositiveCharacteristicPartII is not on main, not a pull request and not in the merge order |
| §5 | 4.3 | same statement; its route, "as in §4(ii)", names the same lifting |
| §7(ii), (iii) | 5.4 | same; "Part II's addition (f)" carried as clause (c) of the planned section, step 1 of the route kept |
| §9 | 7.1 | same; status sentence reworded |
| §13 | 9.1(a), 9.1(b), 9.2 | (i) same, as 9.1(a); the filed parenthesis on `T_A` being a Tate subring at `p` when `L` has an orthonormal p-basis is now the result 9.1(b) (F03); (ii) in 9.2, "Part II's addition (d)" carried as the planned section |
| §14 | 10.1 | same; route step 2 says where the Tate subrings come from |
| §§12, 15, 16 | Summary | headline sentences completed (C01); statements unchanged |

## Beyond the filed text

9.1(b) as a stated result with a route; the planned DerivedDeRhamCohomology section in the
generality of fields (lifting through Frobenius-killed, nilpotent or complete kernels; finite and
algebraic extensions), with route and three Checks; the seminormed Check of 2.1 and the new Check of
9.1; the hypotheses added to the frame-gap headline.

## Doubts about the filed text

None new.

## For the maintainer

- **Order.** ResolutionInPositiveCharacteristicPartIV must be accepted and placed in the merge order
  before this roadmap (F01); its review asks for no renumbering of the eighteen ids cited here.
- **Ids taken by other open pull requests.** The expected ids are the next free ones on main, and
  open pull requests add other sections under the same numbers: AdicSpacesPartII §R0.23 (#4629),
  SchemeAndStackFoundations §0.32 (five open revisions), DerivedDeRhamCohomology §0.27 (the pull
  request of ResolutionInPositiveCharacteristicPartV). The second to merge renumbers its addition and
  its citations; every *Needs:* line here cites these sections by layer and title, so no edge depends
  on the number. ResolutionInPositiveCharacteristicPartVII is said to add its own section to
  DefectOfValuedFields Layer 4 beside the planned §4.2.
- **ResolutionInPositiveCharacteristicPartII** plans the ring form of the new DerivedDeRhamCohomology
  statements. If its section reaches main first, the package cites it instead of writing this one
  (step 1 of writing an addition) and drops the `gaps` entry.
- No name that another roadmap cites changed: this roadmap has no `Suggested.lean`, and the section
  ids of this README are unchanged.

## Sources

No new key. OAI26lib files read this round through the sources service into scratch manifests
(the package manifest keeps its one key): AS/Projection.lean, AR/FrameRatioCriterion.lean,
AR/FrameRatios.lean, NA/BerkovichSpectrum/SpectralRadius.lean and Basic.lean, and the cached
UT/Superdiagonal.lean. `sources.toml`: only the OAI26lib version note changed. No
`needs-references.toml` request.

## Untrusted text

The review and the files read asked for no action outside this job; nothing to report.
