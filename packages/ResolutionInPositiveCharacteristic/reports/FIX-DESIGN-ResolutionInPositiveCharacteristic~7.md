# FIX-DESIGN-ResolutionInPositiveCharacteristic~7

This repairs the review REV-DESIGN-ResolutionInPositiveCharacteristic~6 of 6a4920c. The review has one finding, F01 (P2). It re-raises the F01 that the repairs of rounds 4, 5 and 6 disputed. It also has one small correction, C01, and no format notes. The review finds the mathematics sound: it tests all 25 targets and all eight planned supplier units, and asks for "no new mathematical rewrite".

**Files changed:** none of `design/README.md`, `design/plan.json` or `sources.toml`. This report is the only new file.

## F01 (P2) — disputed

**What changed:** nothing. F01 asks for the eight supplier units as `additions/<slug>.md` files, with records in `additions.json`. This lane cannot write those files, and the board forbids the other two answers. The review foresees this: "If the repair lane cannot do that, a maintainer must resolve the staging conflict." It repeats the point under "For the human reviewers".

**Evidence.** Each point was checked again this round, in the installed worker.

- **This lane cannot deliver the units.**
  - `board._allowed_paths` gives a design job its report, the sources manifest, `design/README.md` and `design/plan.json`.
  - `board.allowed_paths` adds the addition paths only when `board.writes_package(job)` holds. That is the case for `kind == "package"`, or for a fix whose artefact is `PKG`. This job is a fix of `DESIGN`.
  - This round's brief agrees: "What you may edit" lists the same three files, then "Nothing else".
- **"Not actionable" is refused for this finding.** `additions.gap_left_unanswered` refuses `not actionable in this package` when the finding speaks of a supplier gap and names a roadmap on main. F01 names four.
- **Stating the units here would go against the design rule and the review.**
  - The design rule for planned additions says each entry "must belong to the supplier", whose roadmap is "on main under the active directory".
  - It calls the `gap:<slug>` entry "planning, not a contract", which "the package … writes … as a supplier addition".
  - The four suppliers are active roadmaps on main: SchemeAndStackFoundations, LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII and StableReduction. None is under `Completed/`, and every unit is general.
  - The review asks to "retain their mathematics and supplier ownership".
- **The design is in the form the design stage prescribes.**
  - This round's brief lists the eight entries under "The statements the design planned for suppliers".
  - Each entry carries its unit, written in full in its supplier's form, in `gaps[].detail`.
  - The README cites each unit by the id it takes on main, as the addition rule asks.
- **The units are still ready to deliver.**
  - `git diff 0cd4930 df766df` over the four supplier folders is empty. Main was 0cd4930 for round 6 and is df766df now.
  - So round 6's check still holds: `additions.package_problems` gave `[]`, and `additions.supplier_addition` gave no problems and no renumbering for each supplier.
  - The open heads add none of the eight ids to these suppliers, except #4629's unrelated §0.32 (C01). This was checked with `roadmaps grep` on the heading ids.

Nothing in F01 is a mathematical defect. The adversarial pass below recomputes the eight units on new instances. The open question is one of staging only, and is for the maintainer (last section).

## C01 (small correction) — applied differently

No text changed. The correction is true: open pull request #4629 adds an unrelated "0.32 G-rings under strict henselization" to SchemeAndStackFoundations (its README line 2661). This unit keeps §0.32, the next free id on main, as the addition rule requires. If #4629 merges first, the port renumbers this unit and its five citations (README lines 23, 685, 782, 805, 886). This roadmap does not depend on #4629.

## Supplier citations

No section changed. This is the state at main df766df. "Planned" means three things:

- the unit is written out in `gaps[].detail`;
- it applies to the supplier on main with no problems;
- once it is applied, the citation resolves.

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

No statement was added or changed. F01 concerns the eight units, so each one is recomputed below on instances that neither the review nor rounds 5–6 used.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SSF §0.32 | (i) `Spec k[x]_(x) → 𝔸¹_k`; (ii) the cusp normalisation `Spec k[t] → Spec k[t², t³]` | (i) A flat monomorphism that is not open. Its local maps are `k[x]_(x) → k[x]_(x)` and `k(x) → k(x)`, both the identity. (ii) The fibre over the cusp is `k[t]/(t²)`, of length 2, while the generic rank is 1, so the map is not flat. `(k[t]/t²) ⊗_k (k[t]/t²)` has dimension 4 and `k[t]/t²` has dimension 2, so the fibre's diagonal is not an isomorphism and the map is not a monomorphism. The local map misses t. | (i) satisfies hypothesis and conclusion. (ii) satisfies neither, so the unit is consistent. | none |
| LU §0.5 (a), (c) | `X = ℙ¹_k`, `U = Spec k[x]`; points 1, ∞ and the generic point | `k[x] ⊆ k[x]_(x−1)`, and 1 ∈ U. `x = (x⁻¹)⁻¹ ∉ k[x⁻¹]_(x⁻¹)`, so `k[x] ⊄ 𝒪_{X,∞}`, and ∞ ∉ U. `k[x] ⊆ k(x)`, and the generic point is in U. For (a) with `T = k[x]_(x−1)`: `m_T ∩ k[x] = (x−1)`, the point 1. | The membership criterion of (c) holds in all three cases. | none |
| LU §2.6 (a), (b), (e) | `A = k[x]`, `M = A + A·x⁻¹ = x⁻¹A`; charts at x⁻¹, at 1 and at `(x+1)/x` | The three charts are `A`, `k[x, x⁻¹]` and `k[x, (x+1)⁻¹]`. All are localisations of A, so the blow-up points are the `A_𝔭`: blowing up an invertible module changes nothing. Minimality at `R = A_(x)`: a local `S ⊇ A` that R dominates has `A ∖ (x) ⊆ S^×`, so `S = R`. | (b) and (e) hold, and minimality is not vacuous. | none |
| ICII §6.8 (a), (b) | `A = k[x]`, `M₁ = (x)`, `M₂ = x⁻¹A`; degree (2, 1); `R = k[x]_(x)`, `g₁ = x`, `g₂ = x⁻¹` | Degree-(2,1) part: `M₁²M₂ = xA`, and `(xt₁)²(x⁻¹t₂) = x·t₁²t₂`. Over R: `(xt₁)^a(x⁻¹t₂)^b = x^(a−b)t₁^a t₂^b`, with distinct t-monomials, so the generators are algebraically independent. | Both clauses hold. | none |
| ICII §6.9 (a), (b) | `A = k[x, y]`, `𝔦 = (x², xy) = x·(x, y)`, which is not 𝔪-primary | `𝔦ⁿ = xⁿ(x, y)ⁿ`. If `z(x, y)^m ⊆ x^d(x, y)^(d+m)`, then `x^d` divides z, by primality of x against `y^m`, and the cofactor lies in `(x, y)^d`. So the colon is `𝔦^d` and N = 0. A chart `A[𝔦/(xh)]` equals `A[(x, y)/h]`, an affine open of the blow-up of a regular surface at a point, hence normal. For example, `h = x + y²` gives `k[h, y/h]`, a polynomial ring. (b) then gives every `𝔦^d` integrally closed: locally a principal ideal times a power of a maximal ideal. | Both clauses hold. | none |
| ICII §10.4 (a), (b) | `A = k[x, y]`, `M = Ax + Ay`; `S = {xⁿ}` | gcd(x, y) = 1, so `(A : M) = A`, d = 1, and `(A : M)(A : (A : M)) = A`. But `M·(A : M) = (x, y) ≠ A`, so the unit's choice of product is the right one. With S: `S⁻¹M = S⁻¹A`, and both sides are `k[x, x⁻¹, y]`. | Both clauses hold. The tempting wrong form, `M(A : M) = A`, fails. | none |
| StableReduction §2.9 (d) | `S = Spec k`, `Y = ℙ¹_k`; X the line with a doubled origin, compactified (not separated), and `X = ℙ¹ × ℙ¹` | Doubled case: Y → X onto one copy is an open immersion. Its image misses the second origin 0′, which lies in its closure, so the map is not universally closed, not proper, and by (a) not H-projective. Separated case: the diagonal `ℙ¹ → ℙ¹ × ℙ¹` is a closed immersion, which (b) makes H-projective. | Separatedness in (d) is needed. | none |
| SSF §4.26 (c) | `Y = 𝔸²_k`, `I = (x²y)`; `M = {(x), (xy)}` and `M = {(x + y)}` | First M: at the origin `I = (x)·(xy)`. At `(x, y − c)` with c ≠ 0, y is a unit and `I = (x²)`. At `(x − c, y)`, `I = (y)`. SNC(V(xy), M) holds with t₁ = x, t₂ = y. Second M: substituting `y = −x` turns x²y into `−x³ ≠ 0`, so `x²y ∉ (x + y)` and the hypothesis fails. SNC fails as well, since `x + y` is prime and associate to neither x nor y. | Hypothesis and conclusion agree in both cases. | none |

## Checks

**Dependency check** on the README:

    candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 63 roadmaps, 226 edges, 0 problem(s)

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
sections: 24 finding(s) against df766df584c9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 24 lines are the review's list, line for line. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Each line is a Needs citation of a planned id, which the addition rule prescribes ("Cite it from this roadmap as `<Supplier> §<id>`"). The check applies no units, so these lines go away when the units are delivered (F01).

**Citations and overlaps.** `roadmaps resolve` finds four citations nowhere: SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. All four are planned ids. `roadmaps overlaps` reports SchemeAndStackFoundations §0.32 as defined only by #4629. That is the number collision of C01, so as a supply edge it is a false positive. No open pull request changes this roadmap or drops an id it cites.

**Ownership.** No construction was added. Ownership against main and the listed open heads is as the review records it.

**Lean.** This is a design, with no `Suggested.lean`. No elaboration and no `#check` file were run.

## For the maintainer

- **Decision needed: no repair round can end this loop.** The fifth review in a row raises F01, and this is the fourth repair in a row to dispute it. Three board rules close every other exit:
  - the design fix lane cannot write `additions/` (`board.allowed_paths` and `board.writes_package`);
  - "not actionable" is refused for a gap finding (`additions.gap_left_unanswered`);
  - the board parks a roadmap only when a review re-raises findings that the repair marked not actionable (`intake.stuck_findings`), so a disputed F01 never parks it.

  The review asks for the same decision. Either let a design fix write `additions.json` and `additions/`, or tell design reviews that a unit written in full in `gaps[].detail` is the design's form. Until then, park or close this loop by hand.
- **For the package stage.** Copy the eight units unchanged from `gaps[].detail` (after "Unit, as the package writes it into the supplier:") into `additions/<slug>.md`, with these records:

| supplier | layer | id | slug |
|---|---|---|---|
| SchemeAndStackFoundations | Layer 0: schemes and morphisms | 0.32 | flat-monomorphisms-local-rings |
| SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 4.26 | snc-monomial-stalks |
| LocalUniformization | Layer 0: valuations dominating Noetherian local domains | 0.5 | centres-of-local-subrings |
| LocalUniformization | Layer 2: local blow-ups along a valuation | 2.6 | blowup-points-of-submodules |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 6: graded and relative closure, Rees algebras and monomial ideals | 6.8 | multi-rees-grading |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 6: graded and relative closure, Rees algebras and monomial ideals | 6.9 | stable-large-powers |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 10: Krull domains and formally equidimensional local rings | 10.4 | colons-localisation-factorial |
| StableReduction | Layer 2: coherent curve theory, duality, and positivity | 2.9 | h-projective-morphisms |

- **The §0.32 collision** is C01. Do not name #4629 in a merge-order paragraph: this roadmap neither cites it nor depends on it.
- **Names changed:** none. No section changed its id or its subject.
- **Suspicious text:** none. The review holds no instruction to this lane beyond its findings.
