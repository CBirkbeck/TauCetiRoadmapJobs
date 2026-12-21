# Repair of the design review of RankGapsOnThickCrossesPartII (round 3)

Review: REV-DESIGN-RankGapsOnThickCrossesPartII~2 at head a97dd61. Files changed: `packages/RankGapsOnThickCrossesPartII/design/README.md` and `design/plan.json`. `sources.toml` is unchanged. There is no `Suggested.lean` at the design stage, so nothing was elaborated and no Lean command was run. No supplier addition is proposed, and the plan's `gaps` list stays empty.

## F01 (P1) — applied

Old → new: 9.4(d) said "μ_b on [R]² × {∗} matches μ_b on [R]² × I". It now says "μ_b on [R]² × I matches μ_b on [R]² × {∗}", naming m₀ and ι₀ of 9.1. The route names the bijection ((p, ∗), i) ↦ (p, i), with α = I. A new Check, "The direction of matching", is added (README and plan). The plan statement and the `margin_lies` API state the direction.

Evidence: 9.1 says m on ι matches m₀ on ι₀ when a bijection ι₀ × α → ι carries m₀ to m. Take R = 2 and #I = 2. The written direction needs 8·#α = 4, which is impossible. The route's bijection has 4·2 = 8, so it proves the corrected direction, which also holds for I empty (4·0 = 0).

Same pattern elsewhere: every other use of matching was checked and is already in the corrected direction.

- 14.1 (gap): m on ι matches m₀ on the vacuum's ι₀.
- 14.2 (gap): the same.
- 15.5 Check: the margin on [2]² × I matches the one on [2]² × {∗}.
- 15.8: "μ_b on [R]² × {∗} matched by μ_b on ι", with ι = [R]² × M^J, so α = M^J.
- Plan 14.1: "m matching m₀".

None needed a change.

## F02 (P2) — applied

Old → new: the 15.5 Check "Margins" now begins "For R = 2 and I nonempty". It adds one sentence: "For I empty the margin on [2]² × I has no entries and matches every margin, with α = ∅." The plan test reads "R = 2, I nonempty: …" and adds the same sentence. The transfer theorem 15.5 is unchanged.

Evidence:

- For #I = 1 and b = 0, the margin is (0, 0, 0, 1): one entry in 4 equals 1.
- For #I = 2, two entries in 8 equal 1.
- Every repetition of the constant margin 0 has no entry equal to 1, so for nonempty I the negative clause holds.
- For I empty, the unique bijection ([2]² × {∗}) × ∅ → ∅ makes the empty margin match the constant margin. The negative clause is false there, as the review says.

## F03 (P2) — applied

Old → new: the plan's 15.1 test "Frobenius" read "absolute Frobenius of 𝔸²: x^a y^b, a, b < p, a basis of rank p²". It now reads "absolute Frobenius of 𝔸² over a perfect field of characteristic p: …". The README Check of 15.1 already had this hypothesis.

Evidence:

- For k = 𝔽₂(s), k[x, y] over k²[x², y²] has the basis s^a x^b y^c with a, b, c ∈ {0, 1}, which has 8 elements, not 4.
- For k = 𝔽₂ the rank is 4 = p², and for k = 𝔽₃ it is 9 = p².

Same pattern elsewhere: the other plan statements of a Frobenius rank are over a perfect or algebraically closed field.

- 8.3 plan test "over k needed": "over a perfect k".
- 14.2 test "the Frobenius has rank p^{2e}": k is algebraically closed there.
- 15.2: uses ρ_e = p^{2e}·[k : k^p]^e.
- README 14.2, "rank p^{2e}": k is algebraically closed.

None needed a change.

## Small corrections

- **C01 — applied.** The Conventions paragraph "Formal statements" no longer lumps 0.11 in with the Godement and twisted-bundle statements. It now says:
  - 0.11 concerns ordinary quasi-coherent cohomology. Tau Ceti has this as `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (AlgebraicGeometry/Cohomology/Basic.lean, line 73). Mathlib supplies stalks, `AdicCompletion` (a `CommRing` and an algebra over the ring: RingTheory/AdicCompletion/Algebra.lean, lines 96 and 102) and nonzerodivisors.
  - The vanishing clause (b) needs nothing more and is to be stated in the Lean file.
  - (a) and (c) need two maps that neither pinned library constructs, so they stay README statements. One is the map from sections over U to Ê_s[1/f_s] through the punctured spectrum of Ô_s. The other is the map from ∏_s Ê_s[1/f_s] onto H¹(X, E). Tau Ceti has the localisation sequence with supports (`AlgebraicGeometry.Scheme.Modules.cohomologyWithSupportδ`, AlgebraicGeometry/Cohomology/Support.lean, line 243), but not the identification of H¹_S(X, E) with ⊕_s Ê_s[1/f_s]/Ê_s, which is the content of 0.11.

  Because this makes (b) a planned Lean statement, the adversarial pass added a negative-control Check to 0.11, "The elements f_s are needed for (b)", with a matching plan test. It shows that (b) is false without the f_s hypothesis (computed below). The name `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` was checked at the Tau Ceti pin f98bd9c, in the namespaces `TauCeti`, `AlgebraicGeometry` and `Scheme.Modules`.
- **C02 — applied.** The opening of 0.11 said "The numbering continues Layer 0 of RankGapsOnThickCrosses (§§0.1–0.10)". It now reads "Its id is this roadmap's own and is unrelated to the section of the same number in RankGapsOnThickCrosses." Part I's design at 4583d25 has §0.11 "Detection of cohomology on thickenings" (its line 567). No `*Needs:*` line, Dependencies paragraph or contract here cites Part I §0.11 (checked by search), so no citation changes. The ids 0.11–0.13 are kept.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.4(d), corrected direction | R = 2, #I = 2 | ι₀ = [2]² × {∗} (4), α = I (2), ι = [2]² × I (8): 4·2 = 8; m(e((p, ∗), i)) = b + c(p) = m₀(p, ∗) | holds | F01 |
| 9.4(d), written direction | R = 2, #I = 2 | needs (8)·#α = 4 | impossible for finite α | F01 |
| 9.4(d), empty index | R = 2, I = ∅ | corrected: 4·0 = 0, holds with α = ∅; written: 0·#α = 4, impossible | asymmetric; corrected form holds for all I | F01 Check |
| 9.4(d), trivial digits | R = 1, I = {∗}, c = 1 | μ_b = b on 1 entry each side; 1·1 = 1 both ways | both directions hold | none |
| 9.4(d), interval | R = 2 | c(p) ∈ {0, 1}: values (b, b, b, b + 1) | lies in [b, b + 1] | none |
| 14.1 use of matching | m₀ = (0, 0, 0, 1) on [2]² × {∗}, m its repetition over #α = 2 | per-coordinate vertical dims v(0) = a, v(1) = a′: (3a + a′)/4 against (6a + 2a′)/8 | normalised dims of V_m and V_{m₀} agree | none |
| 15.8 use of matching | ι = [R]² × M^J, #M = 2, #J = 1, R = 2 | ι₀ = [2]² × {∗} (4), α = M^J (2), ι (8): 4·2 = 8 | corrected direction is the one used | none |
| 15.5 Check, nonempty I | b = 0, #I = 1 and 2 | value-1 entries 1 of 4 and 2 of 8; constant margin 0 of 4·#α | digit margin matches, constant does not | F02 |
| 15.5 Check, empty I | b = 0, I = ∅ | 0 entries; ([2]² × {∗}) × ∅ → ∅ bijective, condition vacuous | matches every margin; old negative clause false | F02 |
| 15.1 plan test | k = 𝔽₂; k = 𝔽₃; k = 𝔽₂(s), p = 2 | ranks 4 = 2², 9 = 3²; 8 = 2·2² for 𝔽₂(s) (basis s^a x^b y^c) | perfect field needed for rank p² | F03 |
| 0.11(b) without f_s | X = 𝔸² with doubled origin over k, S = {second origin}, E = O | U = first 𝔸², affine; Mayer–Vietoris: H¹(U₁) ⊕ H¹(U₂) = 0 → H¹(𝔸² ∖ 0, O) → H²(X, O) → 0, so H²(X, O) ≅ H¹(𝔸² ∖ 0, O) ∋ x⁻¹y⁻¹ ≠ 0; Ô_s = k[[x, y]] has dimension 2, so no f with radical (f) = 𝔪 (Krull) | (b) needs the f_s hypothesis | new Check (C01) |
| 0.11(b) with f_s | ℙ¹, S = {∞}, f = u; double line in ℙ², f = u | Ô = k[[u]] and k[[u]][x″]/(x″²): radical (u) = 𝔪̂, u a nonzerodivisor; H² = 0 (dimension 1) | consistent with (b) | none |
| 0.11 statability | pins Mathlib 9a422c5, Tau Ceti f98bd9c | `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (Basic.lean:73); `AdicCompletion` CommRing/Algebra (Algebra.lean:96, 102); stalk modules as used by Tau Ceti `stalkDepth` (Modules/DepthAtPoint.lean:41); no map E(U) → Ê_s[1/f_s] and no H¹_S ≅ ⊕ Ê_s[1/f_s]/Ê_s at the pins | (b) statable; (a), (c) not | C01 |
| 0.11 numbering note | Part I design 4583d25 | Part I §§0.1–0.11 (§0.11 = detection); here §§0.11–0.13; no citation of Part I §0.11 here | old sentence false, new one true | C02 |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Formal statements) | RankTestsAndBlockApproximation §8.1 | yes (board design) | yes: slots, detector tests and scores | unchanged citation |
| Conventions (Formal statements) | RankGapsOnThickCrosses Layer 2 | yes (board design 4583d25) | yes: Godement cochain rings and twisted bundles | unchanged citation |
| 0.11 | SchemeAndStackFoundations §§2.6 and 2.7 | yes (main) | yes: affine vanishing; localisation triangle and excision | Needs unchanged |
| 9.4 | own 8.2, 9.1 only | — | — | Needs unchanged |
| 15.5 | own 8.3, 8.4, 9.1, 9.4, 9.5, 15.1, 15.4 only | — | — | Needs unchanged |

No `*Needs:*` line, Dependencies paragraph or supplier contract was changed.

## Checks

Dependency check (`gate --candidate … --only RankGapsOnThickCrossesPartII`), exit 0:

```
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 221 edges, 0 problem(s)
```

It prints no UPWARD and no CYCLE line.

Section check (`gate --sections … --name RankGapsOnThickCrossesPartII`), exit 1:

```
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:619: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:834: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:883: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1112: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1303: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1536: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1730: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1731: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1870: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1910: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1957: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1957: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1990: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: 17 finding(s) against 8e4da044f280 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 17 citations as in the previous round and in the review, which set them aside. Only their line numbers moved, because text was added above them. All are citations of RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic, whose accepted designs are on the board but not on main. No `*Needs:*` line was touched in this round. Editing a citation cannot clear them.

Other checks:

- Plan validator (`design.validate_plan`): `[]`. Design summary: "9 layers, 39 targets, 95 tests, 0 gaps". There were 93 tests; F01 and C01 add one test each.
- `roadmaps resolve` on the README lists no Lean names found nowhere. It lists three cross-roadmap leads, none of them new:
  - line 46, "RankGapsOnThickCrosses §k.n": the Conventions' description of the citation form, not a citation;
  - line 108, RankTestsAndBlockApproximation §8.1;
  - line 1752, PlanarPricesInPositiveCharacteristic §6.4.

  The last two exist in the board designs of those roadmaps. The tool did not check Lean names outside the roadmap repository on this host, so the new Tau Ceti name was checked at the pin by hand (above).
- The text added to the README was scanned for LaTeX delimiters and for process words. Nothing was found. No section anchor was added, changed or removed. No added line is over 100 characters.
- Ownership: no new notion is introduced. The new Check is a counterexample, and the paragraph change concerns where 0.11 is stated.

## For the maintainer

- **Matching direction (F01).** The corrected 9.4(d) is the direction that 14.1, 14.2 and 15.8 use. No consumer statement changes. TwistedBundlesAndHermitianPencilsPartV uses 14.3 and 15.3, which are unchanged.
- **Acceptance file (C01).** At the package stage, `Suggested.lean` should state 0.11(b) with all the hypotheses of 0.11, including the elements f_s. Without them (b) is false: see the new Check, the plane with a doubled origin. (a) and (c) are to be named in the module docstring as not statable, with the two missing maps.
- **Part I first.** As before, Part II cites Part I's numbered contracts from its board design. The latest is FIX-DESIGN-RankGapsOnThickCrosses~3, 4583d25. Its later review round, REV-DESIGN-RankGapsOnThickCrosses~4, has no repair yet. Accept Part II's design after Part I's, and recheck the cited ids if Part I's repair renumbers anything.
- **Licence**: unchanged from the review's note.
