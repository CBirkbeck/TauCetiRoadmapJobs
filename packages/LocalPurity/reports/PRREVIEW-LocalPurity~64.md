# Review of LocalPurity (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `88b1f7a`. The change adds §2.3, which is SGA 2, Exposé XIV, Corollary 1.19 (restriction of finite étale covers across a closed subset that is nowhere dense in the fibres of a flat morphism with geometrically reduced fibres), together with its entries in the supplier contracts, the references, the Stacks table and the downstream consumers. I checked the statement and its three Checks against the source and by computation, checked that the cited Mathlib and Tau Ceti names exist at the pins, and elaborated a Lean statement of §2.3. Nothing blocks: there are three small corrections (the locator of the conclusion, a misleading qualifier on depth one, and one sentence in untouched text) and two format notes. One scope fact is left for the human reviewers.

## C01 — The conclusion of §2.3 is Corollary 1.19 read through Corollary 1.4, not Corollary 1.19 alone

A reader who opens the locator finds a statement about étale depth, not about finite étale covers. Corollary 1.19 of SGA 2, Exposé XIV (printed p. 176) concludes that the étale depth of `X` along `Y` is at least 2. Corollary 1.4 of the same Exposé (printed pp. 163–164) shows that this condition holds exactly when restricting étale covers to `X ∖ Y` is fully faithful over every `X′` étale over `X`. §2.3 states this full faithfulness for `X′ = X`. So the sentence at line 630, "The statement is taken from SGA 2, Exposé XIV, Corollary 1.19", leaves out the step that turns the source's conclusion into this one. The locator at line 622 and the References entry at line 993 have the same gap.

The fix would be to cite "Corollaries 1.19 and 1.4". Alternatively, keep the citation of 1.19 alone and say at line 630 that 1.19 gives étale depth at least 2 along `Y`, which is the stated full faithfulness.

## C02 — Depth one along `Y` needs a nonreduced base only under clause (a), not under clause (b)

Lines 630–632 say "over a nonreduced base the local rings of `X` along `Y` can have depth one". This suggests that over a reduced base §2.3 is a case of §2.2's *restrictOpen_fullyFaithful_of_depth*. Under clause (b) that is false over every base. Take `S = Spec k`, `X = 𝔸¹_k` and `Y` the origin: clause (b) holds, but `k[x]_(x)` has depth 1.

Under clause (a) the qualifier is right. If `S` is reduced, no point of `f(Y)` is a generic point of `S`, so `depth 𝒪_{S,s} ≥ 1`. The fibres are reduced and no point of `Y` is generic in its fibre, so `depth 𝒪_{X_s,y} ≥ 1`. Flatness then gives `depth 𝒪_{X,y} = depth 𝒪_{S,s} + depth 𝒪_{X_s,y} ≥ 2`. A more accurate sentence: "under clause (b) the local rings of `X` along `Y` can have depth one over any base, for instance at the origin of `𝔸¹` over a field; under clause (a) this needs a nonreduced base (Checks)."

## C03 — Untouched text: the Summary still says the proof follows the Stacks Project (README, Summary, line 36)

The sentence "The proof follows the Stacks Project and has two layers." presents the plan as a source's sequence. The README already cites every step at its tag, so the sentence adds nothing. It is the last of the five sentences an earlier review asked to remove; the other four are gone. For a separate pull request: "The proof has two layers."

## N01 — In the third Check of §2.3 (line 654), "`Y` its closed point `(ε, x)`" reads as if `𝔸¹_S` had only one closed point; "`Y` the closed point `(ε, x)`" or "the origin" would be clearer.

## N02 — The "This roadmap owns" paragraph of Scope and ownership (lines 755–772) and the Layer 2 Dependencies (line 673) do not mention §2.3 or the inputs it adds. A later revision could add "and full faithfulness of restriction across a closed subset nowhere dense in the fibres of a flat morphism with geometrically reduced fibres (SGA 2, Exposé XIV, Corollary 1.19)".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3 *restrictOpen_fullyFaithful_of_flat_geometricallyReduced* | `S = Spec k`, `X = 𝔸¹_k`, `Y = {0}`; `X = Spec k⟦t⟧` over `k`; `Y = ∅` | (b) holds; `X` normal, so restriction is fully faithful; depth of `𝒪_{X,0}` is 1. (a) holds only for `Y = ∅`, where restriction is the identity | true; hypotheses match SGA 2 XIV 1.19 | C01, C02 |
| §2.3 against the source | Corollary 1.19, its hypotheses one by one; Corollary 1.4; Remark 1.6 b) | flat, separable (= geometrically reduced) fibres, locally Noetherian, `Y_s` rare (= empty interior, closed), (a), (b) all match; the source concludes étale depth `≥ 2`, which 1.4 turns into full faithfulness | supported | C01 |
| §2.3 Check 1 (node over a field) | `X = Spec k[x,y]/(xy)`, `Y = {0}` | `f(Y)` is the whole base; two branches at 0; sections of `X ⊔ X`: 2 over `X`, `2² = 4` over `U` | correct negative control | none |
| §2.3 Check 2 (node over a DVR) | `Y` the closed point `(π,x,y)`; `Y = V(x,y)` | free basis `1, xⁱ, yʲ`. First `Y`: (a) holds, generic point of `V(x,y)` lies in `U`, `U` connected. Second `Y`: `f(Y) = Spec R`, `U` has two components, 2 sections vs 4 | correct | none |
| §2.3 Check 3 (`𝔸¹` over `k[ε]`) | `Y = (ε, x)` | `x` regular; `k[ε]` has depth 0 (`ε` killed by `(ε)`); depth `0 + 1 = 1`; dimension 1; fibre `𝔸¹_k` smooth | correct; depth one also occurs over a field | C02 |
| §2.3, sentence on depth one | (a) with `S` reduced; (b) over a field | (a): `depth ≥ 1 + 1 = 2` by flatness; (b): `k[x]_(x)` has depth 1 | true but misleading | C02 |
| §2.3, sentence for `S` a field | `S = Spec k` | closure of `f(Y)` is nowhere dense in a point only if `Y = ∅`; `X_s ≅ X` | correct | none |
| §2.1 `IsLocalRing.purityHolds_of_isRegularLocalRing` (unchanged) | `ℤ_(p)` (`d = 1`); `k⟦x,y⟧` | `ℤ_(p)[√p]` has discriminant `4p`, not a unit; dimension 2 is Tau Ceti's base case | the bound `2 ≤ dim` is needed | none |
| §2.1 `Algebra.etale_of_finiteNormal_of_isRegularLocalRing` (unchanged) | `B = A × A/𝔪` over `k⟦x,y⟧` | finite and normal, but `x·(0,1) = 0`, so not torsion free and not flat | excluded by torsion freeness | none |
| §2.2 `finiteEtale_extend_of_purity` (unchanged) | `U = X`; `X = Spec ℤ_(p)`, `U = Spec ℚ` | `U = X`: identity up to `Y ×_X X ≅ Y`. `Spec ℤ_(p)`: purity fails at `(p)`, `Spec ℚ(√p)` does not extend | correct | none |
| §2.2 `finiteEtale_extend_of_regular_codimTwo` (unchanged) | `𝔸³ ∖ L`; `𝔸² ∖ {x = 0}` | stalk dimensions 2 and 3 along `L`; `t² = x` ramified, stalk dimension 1, excluded | correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | no roadmap; Tau Ceti `TauCeti.FiniteEtaleScheme.pullback`, `AlgebraicGeometry.Scheme.IsGeometricallyUnibranchAt` | yes, at the pin | yes | `IsGeometricallyUnibranchAt` unfolds to Stacks 0BPZ, which is EGA's definition |
| Downstream consumers (added line) | EtaleHomotopyTypes §3.8a, which cites LocalPurity §2.3 | yes, at this head (§3.8a text, its Needs line, "From TauCetiRoadmap.LocalPurity") | yes | the root cover is flat with smooth (hence normal, geometrically unibranch) fibres; `Y′₁` is fibrewise a divisor, so nowhere dense |

- Downstream use: EtaleHomotopyTypes §3.8a, relative Abhyankar step, 5 clauses. Flat with geometrically reduced fibres → the root cover is smooth over `S′`. Locally Noetherian → `S′` local Noetherian by SchemeAndStackFoundations §0.9. Fibrewise nowhere dense → `Y′₁` is a relative divisor. Clause (b) → normal fibres (Tau Ceti `IsGeometricallyUnibranch.of_isNormalScheme`). Conclusion → LocalPurity §2.3. The consumer's contract on main (`gap:relative-etale-depth`) matches §2.3 clause by clause.
- Source locators checked against the cached texts: 12. SGA 2 XIV Corollary 1.19 (`sga2` line 6545, printed p. 176), Corollary 1.4 (line 6016), Definition 1.2 (line 5983), Remark 1.6 b) (line 6047). Stacks 0BM7, 0BLL, 0BLS, 0BLM, 0BMA, 0EY7 (`stacks-0BMA` lines 2357–2604). 0BQ5, 0EY3 (`stacks-0BQ5` lines 2571, 2627). All agree with the README.
- Library declarations opened at the pins: `AlgebraicGeometry.GeometricallyReduced` (`Mathlib/AlgebraicGeometry/Geometrically/Reduced.lean`); `Scheme.Hom.fiber` and `Scheme.Hom.fiberHomeo` (`Mathlib/AlgebraicGeometry/Fiber.lean`); `AlgebraicGeometry.Scheme.IsGeometricallyUnibranchAt` (`TauCeti/AlgebraicGeometry/Scheme/Unibranch.lean`); `IsLocalRing.IsGeometricallyUnibranch` (`TauCeti/RingTheory/LocalRing/Unibranch.lean`); `TauCeti.FiniteEtaleScheme.pullback` (`TauCeti/AlgebraicGeometry/FiniteEtale/Fiber.lean`).
- Lean probe of §2.3 (a 15-line separate file, not committed): with `[IsLocallyNoetherian X] [IsLocallyNoetherian S] [Flat f] [GeometricallyReduced f]`, the fibrewise condition through `f.fiberHomeo`, and (a) ∨ (b), concluding `Full ∧ Faithful` of `TauCeti.FiniteEtaleScheme.pullback U.ι`. It elaborates against the pins with only `sorry`, and needs no hypothesis the README omits.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `lake env lean TauCetiRoadmap/LocalPurity/Suggested.lean` gives four `declaration uses sorry` warnings (lines 34, 45, 58, 69) and nothing else. `Suggested.lean` is unchanged by the pull request. No change outside the folders named as the pull request's own.
- Previous review's findings: R01 is repaired (`subsingleton_cohomology_succ_of_isAffine`, lines 287, 428, 958). R02 is repaired (lines 344–346, 429, 437, 468–469, 844, 948). R03 is partly repaired: one sentence remains, line 36, now C03. R04 concerned the description of the earlier pull request that revised this folder and does not carry over.
- Overlap check: read PurityForFlatCohomology, PurityOfBranchLocus, AbhyankarLemma, EtaleHomotopyTypes, SchemeAndStackFoundations and EtaleCohomologyFoundations; nothing shared. SGA 2 XIV 1.19 is stated only in §2.3. PurityForFlatCohomology §6.3 owns absolute étale-depth bounds for local rings, a different object. The open heads that mention 1.19 (the EtaleHomotopyTypes folders of two wide pull requests) only request it.
- Source independence: changed passages only; 6 passages compared with 3 texts (SGA 2 Exposé XIV §1, Mathlib and Tau Ceti docstrings at the pins). Nothing is shared beyond forced phrases; the longest run is 8 words, from a Tau Ceti docstring. The source with the largest share of the locators is `stacks-0BMA`, about 49 of 125. The arrangement was not compared, since the change adds no layer.
- Research link: Zariski–Nagata purity for regular local rings (SGA 1 X 3.3; SGA 2 X 3.4) and relative étale depth (SGA 2 XIV 1.19) are inputs to purity for flat cohomology (Česnavičius–Scholze 2024, through PurityForFlatCohomology) and to SGA 1 XIII's homotopy sequence (through EtaleHomotopyTypes §3.8a). This rests on the README's sources and its downstream consumers.

## Not verifiable

- SGA 4, Exposé XV, 4.1: Corollary 1.19 cites it for the local 0-acyclicity of flat morphisms with geometrically reduced fibres. Its text was not available to read, and §2.3 is cited with SGA 2's own hypotheses.
- The description is cut off after the table of declarations not closed, so its notes for review could not be read; its LocalPurity row was read.

## Source issues

- none

## For the human reviewers

- **Scope.** EtaleHomotopyTypes at this head (supplier contracts, "From TauCetiRoadmap.LocalPurity") still asks LocalPurity §2.2 for SGA 2 XIV Corollary 1.20 (relative homotopical depth at least 3, an equivalence of finite étale covers), under `gap:relative-homotopical-purity`. This README plans no such statement.
