# Review of LocalPurity (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `88b1f7a`. The change adds §2.3 (SGA 2, Exposé XIV, Corollary 1.19: restriction of finite étale covers across a closed subset nowhere dense in the fibres of a flat morphism with geometrically reduced fibres) with its entries in the supplier contracts, the references, the Stacks table and the downstream consumers; the folder's text is the one the previous review read. I read the statement against the source, recomputed its three Checks, opened the cited Mathlib and Tau Ceti declarations at the pins and elaborated a Lean statement of §2.3. Nothing blocks: three small corrections (the locator of the conclusion, a misleading qualifier on depth one, one sentence of untouched text) and two format notes. One fact about a neighbouring roadmap is left for the human reviewers.

## C01 — The conclusion of §2.3 is Corollary 1.19 read through Corollary 1.4, not Corollary 1.19 alone

A reader who opens the locator finds a statement about étale depth, not about finite étale covers. Corollary 1.19 of SGA 2, Exposé XIV (printed pp. 176–177) concludes that the étale depth of `X` along `Y` is at least 2. The last sentence of Corollary 1.4 of the same Exposé (printed p. 163) says that this holds exactly when restriction of étale covers to the complement is fully faithful over every `X′` étale over `X`; §2.3 states it for `X′ = X`. So the sentence in §2.3 (line 630) "The statement is taken from SGA 2, Exposé XIV, Corollary 1.19" leaves out the step that turns the source's conclusion into this one, and so do the locator at line 622 and the References entry at line 993.

The smallest change: cite "Corollaries 1.19 and 1.4", or keep 1.19 and say at line 630 that it gives étale depth at least 2 along `Y`, which by Corollary 1.4 is the stated full faithfulness.

## C02 — Depth one along `Y` needs a nonreduced base only under clause (a), not under clause (b)

§2.3 (lines 630–632) says "over a nonreduced base the local rings of `X` along `Y` can have depth one". The sentence is true, but it suggests that over a reduced base §2.3 is a case of *restrictOpen_fullyFaithful_of_depth*. Under clause (b) it is not, over any base: for `S = Spec k`, `X = 𝔸¹_k` and `Y` the origin, clause (b) holds and `k[x]_(x)` has depth 1.

Under clause (a) the qualifier is right: for `S` reduced no point of `f(Y)` is generic in `S`, so `depth 𝒪_{S,s} ≥ 1`; the fibres are reduced and no point of `Y` is generic in its fibre, so `depth 𝒪_{X_s,y} ≥ 1`; flatness gives `depth 𝒪_{X,y} = depth 𝒪_{S,s} + depth 𝒪_{X_s,y} ≥ 2`. A sentence that says both: "under clause (b) the local rings of `X` along `Y` can have depth one over any base, for instance at the origin of `𝔸¹` over a field; under clause (a) this needs a nonreduced base (Checks)."

## C03 — Untouched text: the Summary says the proof follows the Stacks Project (README, Summary, line 36)

"The proof follows the Stacks Project and has two layers." presents the plan as a source's sequence, while every step is already cited at its tag. For a separate pull request: "The proof has two layers."

## N01 — In the third Check of §2.3 (line 654), "`Y` its closed point `(ε, x)`" reads as if `𝔸¹_S` had one closed point; "`Y` the closed point `(ε, x)`" or "the origin" would be clearer.

## N02 — The "This roadmap owns" paragraph of Scope and ownership (lines 755–772) and the Layer 2 Dependencies do not mention §2.3 or the inputs it adds (flatness, geometrically reduced fibres, fibres, geometric unibranchness); a clause naming them would keep the two in step with the layer.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3 *restrictOpen_fullyFaithful_of_flat_geometricallyReduced* | `S = Spec k`, `X = 𝔸¹_k`, `Y = {0}`; `Y = ∅`; `U = X` | (b) holds, `X` normal, restriction fully faithful, depth of `k[x]_(x)` is 1; (a) over a point forces `Y = ∅`, restriction is the identity | true; not a case of §2.2 | C02 |
| §2.3 against SGA 2 XIV 1.19 | hypotheses one by one; Corollary 1.4; Remark 1.6 b); footnote on "rare" | flat, separable fibres (= geometrically reduced), locally Noetherian, `Y_s` with empty interior (closed, so nowhere dense), (a), (b) match; source concludes étale depth `≥ 2`; 1.4 gives full faithfulness | supported | C01 |
| §2.3 Check 1 (node over a field) | `X = Spec k[x,y]/(xy)`, `Y = {0}` | `f(Y)` is the whole base; two branches at 0; sections of `X ⊔ X`: 2 over connected `X`, `2² = 4` over `U` | correct negative control | none |
| §2.3 Check 2 (node over a DVR) | `Y = (π,x,y)`; `Y = V(x,y)` | basis `1, xⁱ, yʲ`, free. First: `f(Y)` closed point, nowhere dense; generic point of `V(x,y)` in `U`, `U` connected. Second: `f(Y) = Spec R`; `U = {x≠0} ⊔ {y≠0}`; 2 vs 4 sections | correct | none |
| §2.3 Check 3 (`𝔸¹` over `k[ε]`) | `Y = (ε, x)` | `x` regular; quotient `k[ε]` has depth 0 (`ε·(ε) = 0`); depth 1; fibre `𝔸¹_k` smooth, origin nowhere dense | correct | C02, N01 |
| §2.3, sentence for `S` a field | `S = Spec k` | closure of `f(Y)` nowhere dense in one point iff `f(Y) = ∅`; `X_s ≅ X` | correct | none |
| §2.2 `finiteEtale_extend_of_purity` (unchanged; cited by §2.3's contrast) | `U = X`; `X = Spec ℤ_(p)`, `U = Spec ℚ` | identity up to `Y ×_X X ≅ Y`; `ℤ_(p)[√p]` has discriminant `4p`, a non-unit, cover does not extend | correct | none |
| §2.2 `finiteEtale_extend_of_regular_codimTwo` (unchanged) | `𝔸³ ∖ L`; `𝔸² ∖ {x = 0}`, `t² = x` | stalk dimensions 2 and 3 along `L`; dimension 1 at the generic point of the line, excluded | correct | none |
| §2.1 `IsLocalRing.purityHolds_of_isRegularLocalRing` (unchanged) | `d = 1`: `ℤ_(p)`; `d = 2`: `k⟦x,y⟧` | `d = 1` fails (ramified `√p`); `d = 2` is the base case | bound `2 ≤ dim` needed | none |
| §2.1 `Algebra.etale_of_finiteNormal_of_isRegularLocalRing` (unchanged) | `B = A × A/𝔪`, `A = k⟦x,y⟧` | `x·(0,1) = 0`: not torsion free, not flat | excluded by torsion freeness | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | no roadmap; Tau Ceti `TauCeti.FiniteEtaleScheme.pullback`, `AlgebraicGeometry.Scheme.IsGeometricallyUnibranchAt` | yes, at the pin | yes | unibranchness of the local ring at the point |
| Downstream consumers (added line) | EtaleHomotopyTypes §3.8a, which cites LocalPurity §2.3 | yes, at this head (its Needs line and "From TauCetiRoadmap.LocalPurity") | yes | its paragraph restates §2.3 clause by clause; a consumer entry, not a supplier edge |

- Downstream use: EtaleHomotopyTypes §3.8a, relative Abhyankar step, 5 clauses: flat with geometrically reduced fibres → §2.3 hypothesis (Mathlib `Flat`, `GeometricallyReduced`); locally Noetherian → Mathlib `IsLocallyNoetherian`; fibrewise nowhere dense → Mathlib `IsNowhereDense` through `Scheme.Hom.fiberHomeo`; clause (a) or (b) → Tau Ceti `Scheme.IsGeometricallyUnibranchAt`; full faithfulness → `TauCeti.FiniteEtaleScheme.pullback U.ι`.
- Source locators checked against the cached texts: 19. SGA 2 XIV Corollary 1.19 (`sga2` line 6545, printed pp. 176–177), Corollary 1.4 (line 6016, printed p. 163), Definition 1.2 (line 5983), Remark 1.6 b) (line 6047); Stacks 0BM7, 0BM9, 0BLL, 0BLH, 0BLI, 0BM6, 0BLJ, 0BLS, 0BLM, 0BMA, 0EY7, 0EL8 (`stacks-0BMA` lines 2028–2604, lemma numbers as in the README), 0BQ5, 0EY3 (`stacks-0BQ5` lines 2571, 2627), 0EKS (`stacks-0EKS` line 2193).
- Library declarations opened at the pins: `AlgebraicGeometry.Flat` (`Mathlib/AlgebraicGeometry/Morphisms/Flat.lean`), `AlgebraicGeometry.GeometricallyReduced` (`Mathlib/AlgebraicGeometry/Geometrically/Reduced.lean`), `Scheme.Hom.fiber`, `Scheme.Hom.fiberHomeo` (`Mathlib/AlgebraicGeometry/Fiber.lean`), `IsNowhereDense` (`Mathlib/Topology/GDelta/Basic.lean`: the closure has empty interior), `AlgebraicGeometry.Scheme.IsGeometricallyUnibranchAt` (`TauCeti/AlgebraicGeometry/Scheme/Unibranch.lean`), `TauCeti.FiniteEtaleScheme.fullyFaithfulPullbackιOfTwoLeDepth` (`TauCeti/AlgebraicGeometry/FiniteEtale/FullyFaithful.lean`).
- Lean probe of §2.3 (a separate 13-line file, not committed): `[IsLocallyNoetherian X] [IsLocallyNoetherian S] [Flat f] [GeometricallyReduced f]`, the fibrewise condition through `f.fiberHomeo`, (a) ∨ (b), concluding `Full ∧ Faithful` of `TauCeti.FiniteEtaleScheme.pullback U.ι`; elaborates with `sorry` as its only warning and needs no hypothesis the README omits.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean TauCetiRoadmap/LocalPurity/Suggested.lean`: four `declaration uses sorry` warnings (lines 34, 45, 58, 69), nothing else; the four elaborated types keep every binder of their README statements. `Suggested.lean` is unchanged by the pull request. Every change outside the folder lies in a folder named as the pull request's own.
- Previous review (same folder text): it had no findings; its three small corrections and two format notes are not taken up at this head and are repeated above (C01–C03, N01–N02). Record: 2 layers at the merge base, none removed or retitled; §2.3 is appended after §2.2, before the layer's Examples, with the next free id.
- The pull request's text: its row "LocalPurity | §2.3 | EtaleHomotopyTypes" agrees with the head; no sentence of the description about this folder is contradicted.
- Overlap check: read PurityForFlatCohomology, PurityOfBranchLocus, AbhyankarLemma; nothing shared. SGA 2 XIV 1.19 is stated only in §2.3; the other roadmaps that mention it (EtaleHomotopyTypes on main and in two wide open pull requests) request or cite it.
- Source independence: changed passages only; 6 passages compared with 3 texts (SGA 2 Exposé XIV §1, Mathlib and Tau Ceti docstrings at the pins), none shared beyond forced phrases; largest share `stacks-0BMA`, about 49 of 125 locators; contents not compared, the change adds, removes or reorders no layer.
- Research link: Zariski–Nagata purity (SGA 1 X 3.3; SGA 2 X 3.4) and relative étale depth (SGA 2 XIV 1.19) feed purity for flat cohomology (Česnavičius–Scholze, through PurityForFlatCohomology) and the SGA 1 XIII homotopy sequence (EtaleHomotopyTypes §3.8a); rests on the README's sources and downstream consumers.

## Not verifiable

- SGA 4, Exposé XV, 4.1, which the proof of Corollary 1.19 cites for local 0-acyclicity: no text to hand; §2.3 takes the corollary with SGA 2's own hypotheses.
- The description as quoted to me is cut off after its table of declarations not closed; its notes for review were not read. Its LocalPurity row was.

## Source issues

- none

## For the human reviewers

- **Scope.** EtaleHomotopyTypes at this head ("From TauCetiRoadmap.LocalPurity") still requests SGA 2 XIV Corollary 1.20 (relative homotopical depth at least 3) from LocalPurity §2.2, as `gap:relative-homotopical-purity`; this README plans no such statement.
