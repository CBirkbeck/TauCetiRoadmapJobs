# FIX-DESIGN-ResolutionInPositiveCharacteristicPartIV~2 — repair report

One review was settled: REV-DESIGN-ResolutionInPositiveCharacteristicPartIV, of head 547044f. It has one blocking finding, F01 (P2). The review's body calls it R01, and the name of its section below says so. The review also has seven small corrections (C01–C07), four format notes (N01–N04) and two questions for the author. I applied every small correction and every note, and disputed none.

Files changed:
- `packages/ResolutionInPositiveCharacteristicPartIV/design/README.md`
- `packages/ResolutionInPositiveCharacteristicPartIV/design/plan.json`
- `packages/ResolutionInPositiveCharacteristicPartIV/sources.toml`

## F01 (P2) — applied

(The review's R01.) The Cartier coefficients are now defined by citing their owner, ResolutionInPositiveCharacteristicPartV §2.1, in its open pull request #7897. That roadmap is new, earlier in the merge order, and no open pull request changes it.

**Old → new.** "The Cartier coefficients of the p-basis `r` map …" → "The Cartier coefficients `C_e` of the p-basis `r` (Conventions, from ResolutionInPositiveCharacteristicPartV §2.1: `y = Σ_e C_e(y)^p·r^e`) map …".

The p-bases bullet of the Conventions now defines `C_e(y)` as the `p`-th root of the coordinate of `y` at `x^e`. It also states additivity and `C_e(c^p·y) = c·C_e(y)`.

**Pattern.** Every use of the coefficients now points to this definition:
- **README.** The citation was added to:
  - the *Needs:* lines of 8.2 and 8.3;
  - the Layer 8 Dependencies;
  - a new `### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV` contract;
  - the Scope.
- **plan.json.** The prerequisite `roadmap:ResolutionInPositiveCharacteristicPartV §2.1` was added to 8.2 and 8.3, with a supplier entry and the 8.2 statement.

**Truth check, on the review's instance.** Take `D = 𝔽_p(s) ⊆ L = 𝔽_p(s, t)` and `r = (s, t)`, with the second axis vertical.
- `y = s·t^p` lies in `W_D(p)`, and `C_(1,0)(y) = t ∈ W_D(1)`, as (ii) asks.
- The wrong reading, which takes the coordinate itself, gives `t^p ∉ W_D(1)`.
- For `N = 0`, `C_(k mod p, 0)(s^k) = s^⌊k/p⌋ ∈ D = W_D(0)` in its vertical part.

**Agreement with the other texts.**
- The OAI26lib reading agrees: its `IsPBasis.coeff` (FR/PBasis.lean) inverts `pSum`, which takes the p-th roots.
- The second Check of 8.2 and route step 2 of 8.3 (`C_e(j^p x) = j·C_e(x)`) hold with this reading.

## Small corrections and format notes (all applied)

**C01. The Summary's description of a defect field.** It now places the defect field in any ultrametric field `Z`:
- `F` is the closure of `k(t)` in `Z`;
- the residue field of `F` has no `n` p-independent elements;
- `F` has no potent arc of radius one;
- `F` has a metric ultrapower inside `Z`.

"Complete" is gone. Completeness and algebraic closedness of `Z` now appear only where 7.3 and 9.1 ask for them, in the fourth headline and in the sentence on named statements.

**C02. The fourth headline.** It now carries every hypothesis of 7.3:
- `Z` of characteristic `p`, complete and algebraically closed;
- a complete `L` between `F` and the ultrapower, with an orthonormal p-basis `b` of length `n`;
- twisted reductions at the `b_i`.

The clause "For `Z` of characteristic `p`" was also added to the defect-clause sentence, which is 7.2's hypothesis. The Summary is now 521 words (494 before). To make room, "of which wound stabilisers are the functorial form" was dropped and the build list compressed.

**C03. The expected id of the addition to PadicFunctionalAnalysis.** At their heads, #7833 and #8480 each add a `1.5` to PadicFunctionalAnalysis Layer 1 ("Descent of max-norm distances" and "Distances for weighted max-norms"). Neither states the shear form.
- **README.** The addition is now cited by layer and title everywhere: Conventions, 8.2 route, Layer 8 Dependencies, Scope and the contracts heading. No `PadicFunctionalAnalysis §1.5` remains, so the overlap tool no longer reads #7833 and #8480 as dependencies.
- **plan.json.** The `gaps[0]` entry's `section` now reads "new section at the end of the layer". Its out-of-date `detail` sentence now names both pull requests and the renumbering. The supplier entry's sections are now "Layer 1".

**C04. Locators.**
- **8.3** now names `CartierFrame.InSpan`, `CartierFrame`, `CartierFrame.exists_cover_of_finite`, `CartierFrame.nonempty` and `CartierFrame.exists_integral_coordinates`. I read all five through the sources service; it now reads the file (sha 9e049a…). Their hypotheses agree with the README: `[CompleteSpace Z]`, `CharP Z p`, a complete coordinate basis, and `T ⊆ allCoordinateRing`, which is `k[t]`. The bound `degree_ge` is `d ≥ np + p + 1`.
- **7.2** now names the structure field `DefectField.defect` and `fullResidueRank_iff`.
- **Pattern repaired in 6.4.** "The construction of the diagonal filter" became `Saturation.Ultrapower.exists_diagonalStable_internal` and `Saturation.Ultrapower.exists_diagonalStable`, built on the file's `diagonalFilter` and `ultrapowerDiagonal`. I read these in NA/Saturation/Diagonal.lean.
- The `version_note` in `sources.toml` and the plan locators of 7.2, 8.3 and 6.4 were updated to match.

**C05. The ring sentence of 3.5(d).** OAI26lib states the source at ring generality: `IsPSpanning.boundedSeries_ext'` over `[CommRing R] [CharP R p]` in FR/NormedLift.lean. So I kept the ring form rather than narrowing it to fields.
- The sentence now defines a p-spanning finite family `z` of a commutative ring `S` of characteristic `p`, and states uniqueness for ring maps `S → B(A)`.
- The route says why the induction applies: `p = 0` in `B(A)`, as the image of `p = 0` in `S`.
- The Scope sentence no longer says that p-bases of rings are "planned by Part II". It now says they belong to DerivedDeRhamCohomology Layer 0 (its section on p-bases of local rings), which is §0.27 at the head of #7897. That section is cited by title, and from prose only, so it adds no edge.

**C06. Statements that hold by unfolding a definition.** Both now open with "*A check of the definition.*", and their ids are kept.
- 5.6(a) adds that `K = M` meets the hypothesis of (b). Its route sentence moved into the statement.
- 5.2(c) adds "the definition read through the inclusion of polynomials in power series".

The ids were kept so that 5.6(b), which the Conventions and the plan cite, keeps its label.

**C07. The Cartier frames of an algebra.** These are now pointed to ResolutionInPositiveCharacteristicPartV §2.1 in the Conventions bullet, in 8.3 and in the Scope. Formal motions stay with Part II.

**N01. Process words.**
- Every "*Status (as filed):*" became "*Status:*". No status changed.
- These sentences were reworded:
  - the Statuses convention;
  - 3.1 ("(b) and (c) have the complete routes above");
  - 3.4(b);
  - 3.5 and 3.6 (the "not filed as a separate statement" clauses dropped);
  - 5.4 ("T1 from 4.1, 5.2 and 5.3");
  - 7.2 ("The definition in 7.1 …");
  - 8.3.
- No "filed" or "filing" remains in the README.

**N02. The valuation.** 7.2 now says that `NormedField.valuation` is the multiplicative valuation `x ↦ ‖x‖` with values in `ℝ≥0`, and that `−log‖·‖` is its additive form. This matches the pin, `Mathlib/Topology/Algebra/Valued/NormedValued.lean:52`. The same pattern in 9.2's prose became "valued by its norm (`NormedField.valuation`)", and the plan statement of 7.2 was changed to match.

**N03. 9.2's second Check.** The Layer 9 Dependencies now read "its second Check also uses 3.2(b)". The *Needs:* line is unchanged, since only a Check uses 3.2.

**N04. Specialisation of polynomial norms in 6.1.** The text now reads "lies in the closure, for pointwise convergence, … : on every finite set of polynomials it is approximated to every `ε > 0` by one of them". This is the quantifier form of MetricUltraproductsOfNormedRings §6.4 at #7675.

## Questions for the author (answers; no finding)

**The formal motions of ResolutionInPositiveCharacteristicPartII.** The sentence states what Part II's filed text says: its §3(a) defines a formal motion as "an infinite-order Hasse–Schmidt derivation of K over k (JSA §0.2) preserving A". Part II has no design that a reader can open, so the sentence rests on that filing. I left it unchanged.

**What makes the residue ring a field.** Tau Ceti has the instance `TauCeti.isMaximal_unitBallIdeal` for `[NormedField K] [IsUltrametricDist K]`, with `TauCeti.maximalIdeal_unitClosedBall` (`TauCeti/Analysis/Normed/Ring/UnitBall.lean`, section Field). With Mathlib's `Ideal.Quotient.field`, the quotient is a field. The Conventions and the Tau Ceti contract now name the instance.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: Cartier coefficients | `𝔽_p(t)`, `x = (t)`, `y = t^(p+1)`; `c = t`, `y = t`; empty p-basis of a perfect field | `y = (t)^p·t`: `C_1 = t`, `C_0 = 0`, and `Σ C_e^p x^e = y`; `C_1(t^p·t) = t = t·C_1(t)`; `C_∅(y) = y^(1/p)` | p-th-root reading consistent with ResolutionInPositiveCharacteristicPartV §2.1(a) and its API | definition cited |
| 8.2(ii) | `𝔽_p(s) ⊆ 𝔽_p(s, t)`, `y = s·t^p`; `N = 0`, `y = s^k` | `C_(1,0)(y) = t ∈ W_D(1)`, against `t^p ∉ W_D(1)` for the coordinate; `C_(k mod p,0)(s^k) = s^⌊k/p⌋ ∈ D` | true only with the p-th-root reading, which is now fixed | F01 |
| 8.3 route step 2 | `j = 1`; `j = cJ` | `C_e(1^p x) = C_e(x)`; `C_e(j^p x) = j·C_e(x)` by semilinearity | consistent | none |
| 3.5(d), ring clause | `S = 𝔽_p[t]`, `z = (t)`; `S = 𝔽_p(s, t)`, `z = (t)`; `S = 𝔽_p`, empty `z` | `f = Σ_e (Σ_q a_(pq+e) t^q)^p t^e`, so p-spanning, and maps agreeing at `t` agree; Taylor map `s ↦ s + T`, `t ↦ t` against `C`: same constant term, agree on `t`, differ, since `z` does not p-span (`[S : S^p] = p²`); `c = (c^(1/p))^p`, maps agree | p-spanning necessary; zero ring excluded by characteristic `p` | C05 |
| 5.6(a) (now a check) | `K = M` | every `z_i ∈ M = K`, at distance `0 ≤ 1` | holds by definition | C06 |
| 5.2(c) (now a check) | trivial action of `U_2` over `𝔽_p`; path `e₀₁(X)` against `e₀₁(T)` | both forms say "no wound stabiliser" | consistent | C06 |
| 7.2 valuation | `𝔽_p((t))`, `‖t‖ = 1/2` | `v(t) = 1/2 ∈ ℝ≥0`, `−log v(t) = log 2`; `Γ = 2^ℤ`, `(Γ : Γ^p) = p`, as in its second Check | wording matches the pin | N02 |
| 6.1 specialisation | `Ω = E` with `y = z`; MetricUltraproductsOfNormedRings §6.4 form | difference `0 < ε` for every finite set of `P` | the closure reading equals the cited ε-form | N04 |
| Summary, defect field | 7.1 with `Z` not complete | `F` is the closure of `k(t)` in `Z`, complete only when `Z` is | no completeness claimed | C01 |
| Summary, strict bound | 7.3's seven clauses | `Z` algebraically closed, complete, of characteristic `p`; `L`; `b`; the twist; Tate on the `t_i`; constant on the markers; twisted at the `b_i` | the Summary states each | C02 |
| Conventions, residue field | `ℚ_p`; `𝔽_p((t))` | `ℤ_p/pℤ_p = 𝔽_p`; `𝔽_p[[t]]/(t) = 𝔽_p`; the instance needs a normed field and ultrametricity | as cited | Q2 |
| 6.4 locator | Diagonal.lean | `exists_diagonalStable_internal` gives one datum preserving every internal subfield; `exists_diagonalStable` gives one `D` | names exist | C04 pattern |

## Ownership

- **Cartier coefficients** are owned by ResolutionInPositiveCharacteristicPartV §2.1 (open, new roadmap, #7897). They are cited, not planned here. The Conventions sentence only says which object is meant.
- **The Cartier frames of an algebra** are also there; 8.3's Cartier data are another object.
- **p-bases of rings** are DerivedDeRhamCohomology §0.27 at the same head, cited by title in prose.

## Checks

**Dependency check** (`gate --candidate`). No UPWARD or CYCLE line. There is one edge more than the review recorded (642), the new supplier ResolutionInPositiveCharacteristicPartV. The output:

```
candidate: ResolutionInPositiveCharacteristicPartIV is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 134 roadmaps, 643 edges, 0 problem(s)
```

**Section check** (`gate --sections`). No finding. The output:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against 9c4a59c3b500 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**
- `lanes.design.validate_plan`: no problems. Summary line: "design of ResolutionInPositiveCharacteristicPartIV: 9 layers, 33 targets, 70 tests, 3 gaps (3 for suppliers)".
- `depgraph.sign_problems`: none.
- `sources check sources.toml`: 0 problems.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name is found nowhere.

## For the maintainer

- **A new dependency.** ResolutionInPositiveCharacteristicPartV (#7897) is now a supplier, through §2.1, beside MetricUltraproductsOfNormedRings (#7675). Name it in the merge-order paragraph.
- **The addition to PadicFunctionalAnalysis.** The planned shear-form section carries no id in the README. The package should give it the next free id of PadicFunctionalAnalysis Layer 1 when it writes the unit: `1.5` on main, but #7833 and #8480 each add a `1.5`.
- **Names other roadmaps cite.** None changed. 5.6(b) and 5.2(c) keep their labels.
- **No Lean file.** None exists at this stage, so nothing was elaborated.

## Beyond the filed text

- The definition of the Cartier coefficients, in the Conventions, cited from ResolutionInPositiveCharacteristicPartV §2.1.
- The definition of a p-spanning finite family of a commutative ring of characteristic `p`, inside 3.5(d), together with its route remark.
- `TauCeti.isMaximal_unitBallIdeal`, in the Conventions and the Tau Ceti contract.
- The declaration names of the 6.4 and 7.2 locators.

## Doubts about the filed text

The earlier doubt is resolved: AR/CartierFrame.lean was unreadable before, and now its declarations agree with §13 as filed. No new doubt.

## Filed text

| filed | where | carried |
|---|---|---|
| Preamble (statuses) | Conventions; every *Status:* line | reworded: "(as filed)" and "the filing" removed; every status unchanged |
| End goal / Summary | Summary | reworded (C01, C02): the defect field is in any ultrametric `Z`, and the strict bound carries 7.3's hypotheses |
| §3 Needs: addition to PFA §1.3 | addition at the end of PadicFunctionalAnalysis Layer 1, cited by layer and title | moved, as before; the expected id is no longer written (C03) |
| §4(a) | 6.1 | reworded (N04): specialisation in its closure form |
| §4(ii) | 6.4 | same; the locator now names declarations |
| §5(ii) | 7.2 | reworded: the valuation described as multiplicative (N02); the locator names `DefectField.defect` and `fullResidueRank_iff` (C04) |
| §9 ((ii)–(iii) → 5.2) | 5.2(c) | same statement, marked as a check of the definition (C06) |
| §9(d) | 5.6 (definition) | same; the design's 5.6(a) marked as a check of the definition (C06) |
| §12 | 8.2 | reworded (F01): (ii) and (iii) unchanged, the Cartier coefficients cited from ResolutionInPositiveCharacteristicPartV §2.1; the route of (v) cites the planned addition by title |
| §13 | 8.3 | reworded: the filed "Cartier frames of an algebra, Part II §3 and Part III §5" follows that text to ResolutionInPositiveCharacteristicPartV §2.1, where Part V's design placed it (C07); the locator names the five declarations (C04); statements same |
| Owned elsewhere (Part II's additions to DerivedDeRhamCohomology) | Scope | reworded (C05): p-bases of rings now point to DerivedDeRhamCohomology Layer 0 (its section on p-bases of local rings), where the board placed them |
