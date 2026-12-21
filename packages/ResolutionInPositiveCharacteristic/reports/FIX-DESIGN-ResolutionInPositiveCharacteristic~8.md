# FIX-DESIGN-ResolutionInPositiveCharacteristic~8

This repairs the review REV-DESIGN-ResolutionInPositiveCharacteristic~7 of 2e6508b. That review has one finding, F01 (P2), and one small correction, C01. F01 re-raises the F01 that rounds 4 to 7 disputed. The review again finds the mathematics sound and asks for "no new mathematical rewrite". It ends: "If the repair lane cannot do that, a maintainer must resolve the staging conflict."

**Files changed:** none of `design/README.md`, `design/plan.json` or `sources.toml`. This report is the only new file.

## F01 (P2) — disputed

**What changed:** nothing. F01 asks for the eight units as `additions/<slug>.md` files with records in `additions.json`. This lane may not write those files. The worker refuses "not actionable" for a gap finding. Stating the eight general units here would contradict the addition rule and the review's own request to "retain … supplier ownership". This is a staging decision for the maintainer.

**Evidence.** Each point was checked again this round, against the installed worker and main 8c9484b.

- **This lane cannot deliver the units.** This round's brief lists the files that may be edited: `design/README.md`, `design/plan.json`, `sources.toml`, "Nothing else". In the worker:
  - `board._allowed_paths` gives a design-fix job only its report, the manifest and the two design files.
  - `board.allowed_paths` adds `additions.json` and `additions/*.md|.lean` only when `board.writes_package(job)` holds, that is for `kind == "package"` or for a fix of the `PKG` artefact. This job fixes `DESIGN`.
- **"Not actionable" is refused for this finding.** `additions.gap_left_unanswered` rejects `not actionable in this package` and `outside this folder` for a finding that speaks of a supplier gap and names a roadmap on main. F01 names four. `intake.stuck_findings` parks a roadmap for a human only when a re-raised finding was marked not actionable. So a disputed F01 can never park, and the loop has no exit inside the board.
- **Stating the units here would be wrong, not just heavy.**
  - The addition rule sends a general statement to its supplier when that supplier is a roadmap on main. It allows stating one here only when the supplier is completed, still in a pull request, or the statement is special to this roadmap.
  - The four suppliers are active roadmaps on main, none under `Completed/`: SchemeAndStackFoundations, LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII and StableReduction.
  - Every unit is general. Examples are flat monomorphisms of arbitrary schemes, colons over arbitrary domains and H-projectivity over arbitrary bases.
  - The review asks to "retain their mathematics and supplier ownership". A local restatement would also mean eight new sections and 24 rewritten citations, against "repair the sentence, not the document".
- **The design is in the form the design stage prescribes.**
  - The README has no `gap:` token (`grep gap` finds nothing).
  - `plan.json` `gaps` holds the eight entries the brief lists under "The statements the design planned for suppliers". Each `detail` carries the full unit as the package writes it into the supplier.
  - The README cites each unit by the id it takes on main.
- **The units still apply to main unchanged.**
  - `git diff df766df 8c9484b1` over the four supplier folders is empty. Main was df766df in round 7.
  - The layer ends are still SchemeAndStackFoundations §0.31 (Layer 0) and §4.25 (Layer 4), LocalUniformization §0.4 and §2.5, IntegralClosureOfIdealsAndReductionsPartII §6.7 and §10.3, and StableReduction §2.8. So §0.32, §4.26, §0.5, §2.6, §6.8, §6.9, §10.4 and §2.9 remain the next free ids. The `HS Proposition 6.8.x` locators in IntegralClosureOfIdealsAndReductionsPartII are source locators and longer tokens, so they force no skip.
  - No open pull request changes LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII or StableReduction (`roadmaps list`).
  - Of the five open pull requests that touch SchemeAndStackFoundations, only #4629 adds a planned id: its unrelated §0.32 (C01). The citation lead file confirms that none of #2450, #4629, #5447, #6898 and #7182 adds §4.26.

## C01 (small correction) — applied differently

True, and no text changes. Open pull request #4629 adds "0.32 G-rings under strict henselization" to SchemeAndStackFoundations. The flat-monomorphism unit keeps §0.32, the next free id on main, as the addition rule requires. Whichever merges second renumbers its unit and its citations: here, README lines 23, 685, 782, 805 and 886. This roadmap does not depend on #4629. The overlap lead "that pull request must merge first" is a false positive: it matches the id, not the content.

## Supplier citations

No section changed. This is the state at main 8c9484b. "Planned" means three things: the unit is written in full in `plan.json` `gaps[].detail`, it applies to the supplier on main at that id, and the citation resolves once it is applied.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3, 3.4, 8.1, 8.2, 10.5 | SchemeAndStackFoundations §4.26 | planned | yes | monomial ideals, SNC(D, M), stalk criterion |
| 10.2 | SchemeAndStackFoundations §0.32 | planned | yes | local rings of flat monomorphisms; C01 |
| 7.1, 7.2, 7.3, 8.1 | LocalUniformization §0.5 | planned | yes | centres; uniqueness on separated X |
| 3.4, 6.5, 6.6, 7.3, 8.1 | LocalUniformization §2.6 | planned | yes | blow-up points and charts |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | planned | yes | grading; polynomial form over a local R |
| 6.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | planned | yes | stable colons; normal-chart criterion |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | planned | yes | localisation; factorial principality |
| 9.2, 10.2, 10.3, 10.4, 10.5 | StableReduction §2.9 | planned | yes | H-projectivity, graph argument |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral closure of an ideal |
| 2.1, 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | localisation of integral closure |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main | yes | strict normal crossings divisors |
| unit §0.5 | LocalUniformization §0.1 | main | yes | domination |
| unit §2.6 | LocalUniformization §2.1 | main | yes | local blow-ups |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes | multi-Rees algebras of ideals |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral dependence on an ideal |
| unit §2.9 | StableReduction §2.5 | main | yes | relative Proj, projective morphisms |

## Adversarial pass

No statement was added or changed. Each unit was still recomputed on an instance that neither the review nor rounds 5 to 7 used; k is any field.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SSF §0.32 | closed point `Spec k → 𝔸¹_k` at 0; generic point `Spec k(x) → 𝔸¹_k` | Closed point: a monomorphism, but `x` is a nonzerodivisor of `k[x]` that kills `k`, so `k` is not flat. The local map `k[x]_(x) → k` has kernel `(x) ≠ 0`. Generic point: a localisation, hence a flat monomorphism; the local map `k(x) → k(x)` is the identity. | Flatness is needed; the flat case gives an isomorphism. | none |
| LU §0.5 (a), (b), (c) | `X = 𝔸²_k`; T the valuation ring of the order valuation at the origin; `U = D(x)` | `m_T ∩ k[x, y] = (x, y)`, so the centre is the origin. The generic point and the point `(x)` are not centres: `v(1/x) = −1` and `v(1/y) = −1`, so their local rings are not in T. (c): `x⁻¹ ∉ k[x, y]_(x, y)`, and the origin is not in `D(x)`; `k[x, x⁻¹, y] ⊆ k[x, y]_(y)` because `x ∉ (y)`, and `(y) ∈ D(x)`. | One centre, and the membership criterion holds both ways. | none |
| LU §2.6 (c), (e) | `A = k[x, y]`, `M = (x, y²)`; S the order valuation ring | Chart at x: `k[x, y, u]` with `xu = y²`, the A₁ cone. Chart at y²: `k[y, w]` with `x = wy²`. `v(x) = 1 < v(y²) = 2`, so `MS = xS` and `S ⊇ k[x, y, u]`. Also `v(u) = 1`, so S dominates the localisation at `(x, y, u)`, the cone point. M² = (x², xy², y⁴): the chart at x² is `A[u, u²] = A[u]`, the chart of M at x. | (e) gives a blow-up point, which may be singular; (c) holds. | none |
| ICII §6.8 (a), (b) | `A = k[x, y]`, `M = (x, y)`; `R = k[x/y, y]_(x/y, y)` | Degree-2 part `(x², xy, y²)t²`. `x = (x/y)·y`, so `RM = yR`, and `xt = (x/y)·yt ∈ R[yt]`. So `R[Mt] = R[yt]`, and `yt` is transcendental over K. | Both clauses hold. | none |
| ICII §6.9 (a) | `A = k[x, y]/(xy)`, `𝔦 = (x + y)` versus `𝔦 = (x)` | `x + y` lies in neither minimal prime `(x)`, `(y)`, so it is a nonzerodivisor, and cancellation gives `(𝔦^{d+m} : 𝔦^m) = 𝔦^d`, N = 0. With `𝔦 = (x)`, y kills every element, so 𝔦 has no nonzerodivisor. `y·x = 0`, so `y ∈ (𝔦^{d+1} : 𝔦)`, but `y ∉ (x^d)` for every `d ≥ 1`. | The nonzerodivisor hypothesis is needed. | none |
| ICII §10.4 (b) | `A = ℤ`, `M = ℤ·(2/3) + ℤ·(4/9)` | b = 9, `aᵢ = 6, 4`, g = 2, so `(A : M) = (9/2)ℤ`. Check: `(9/2)(2/3) = 3`, `(9/2)(4/9) = 2`, while `(9/4)(2/3) = 3/2 ∉ ℤ`. Indeed `M = (2/9)ℤ`, so `(A : (A : M)) = (2/9)ℤ`, and the product is ℤ. | The formula `b·g⁻¹·A` agrees with the direct computation. | none |
| StableReduction §2.9 (b), (c) | `ℙ¹_{ℙ²_k} → ℙ²_k → Spec k`; `ℙ¹ × ℙ¹` over k | The Segre bound gives `nm + n + m = 1·2 + 1 + 2 = 5 = (1+1)(2+1) − 1`, so the composite embeds in ℙ⁵_k. `ℙ¹ × ℙ¹ ⊆ ℙ³_k` is projective over k, as in (c). | Composition and the comparison over a field agree. | none |
| SSF §4.26 (a), (b) | `R = k[x, y]_(x, y)`; `(x(x + y²))`; on `𝔸¹`, `SNC(∅, {(x)})` | Both x and `x + y²` have class x̄ in `m/m²`, so they are not independent. By (a), a monomial ideal's minimal primes are generated by independent parameters, so `(x(x + y²))` is not monomial: the two smooth components are tangent. `SNC(∅, {(x)})` fails: at 0, r = 0 forces `J(V) = Γ(V)`, but `(x)` is proper. `SNC(∅, {(1)})` holds. | The tangency and the D = ∅ case are excluded, as stated. | none |

## Checks

**Dependency check** on the README:

    candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 64 roadmaps, 229 edges, 0 problem(s)

It shows no UPWARD line and no CYCLE line.

**Section check** on the README:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:52: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:142: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:240: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:240: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:352: IntegralClosureOfIdealsAndReductionsPartII §10.4: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:387: IntegralClosureOfIdealsAndReductionsPartII §6.8: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:446: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:475: IntegralClosureOfIdealsAndReductionsPartII §6.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:475: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:512: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:531: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:552: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:552: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:587: LocalUniformization §0.5: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:587: LocalUniformization §2.6: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:587: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:609: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:648: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:685: SchemeAndStackFoundations §0.32: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:685: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:706: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:729: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:758: SchemeAndStackFoundations §4.26: not in the README
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:758: StableReduction §2.9: not in the README
sections: 24 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the review's 24 lines, line for line, with no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Each is a Needs citation of a planned id, as the addition rule prescribes. The check applies no planned unit, so the lines go away when the package delivers the units (F01).

There is no `Suggested.lean` at the design stage, so there was nothing to elaborate. No gate failures were listed in the brief.

## For the maintainer

This is the fifth identical round (rounds 4 to 8). The review asks for a human decision twice, in F01 and under "For the human reviewers". No repair lane at the design stage can settle F01, and the board cannot park the roadmap on a disputed finding. One of these is needed:

1. **Accept the design with its eight planned units in `plan.json` `gaps`.** The package job may write `additions/`, so it delivers them there. Precedent: LanglandsParametersAndPacketsDictionary, accepted at the design stage with planned supplier units (board commit acc96e2).
2. **Let a design fix write `additions.json` and `additions/`.** That means widening `board.writes_package` to fixes of `DESIGN` under `supplier_gaps = "add"`. The next round then delivers the eight units verbatim from `gaps[].detail`.
3. **Tell the design review stage** that a `plan.json` `gaps` entry whose unit is written in full is the design-stage form, not an undelivered supplier section.

Other roadmaps: nothing changes for them. No name or id that another roadmap cites has changed. The only open interaction is C01: whichever of this package and #4629 merges second renumbers its SchemeAndStackFoundations §0.32.

Ownership against open pull requests was checked through `roadmaps list`, `roadmaps grep` and the overlap and citation leads at the index of 2026-12-21T12:04:26Z. Nothing new turned up since round 7.
