# Review of ComplexComparisonPartII (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `61d121e`: six `*Needs:*` lines (C3.2d.5 and C6.2–C6.6) now cite ModularCurves and EtaleCohomologyFoundations by the ids their section headings carry, and the supplier contract names the module that declares `TauCeti.leviForm`. Accepted: every new id is a heading of the cited roadmap and that section states what is used, no statement changed, and the file elaborates. There is no finding and no small correction; the two small corrections of the previous review are repaired, and two format notes remain, neither blocking. Nothing is left for a human to decide.

## N01 — "Given the continuity of evaluation, both are Hilbert-space theory" (C7.9, line 5541)

Separability does not come from the continuity of evaluation: it is inherited from the ambient `L²(B, e^{−φ}dλ)`. The sentence could read "separability is inherited from `L²`; the kernel identity is Parseval for the evaluation functional".

## N02 — C3.2d.5 names one ModularCurves section in two ways

The `*Needs:*` line of C3.2d.5 (line 1823) now cites "ModularCurves §0.2", while the proof paragraph above it (line 1821), the scope entry (line 6223) and the supplier contracts (lines 6580 and 6741) still write "§0B". Both resolve: ModularCurves' table of labels used by other roadmaps maps Layer 0B to Layer 0.2. The four older places would read more easily as "§0.2".

## Previous findings

The previous report had no finding; its three remarks are accounted for.

- C01 (module of `TauCeti.leviForm`) — repaired: "`TauCeti.leviForm` in `TauCeti.Analysis.Complex.LeviForm.Basic`" (line 6581); that file declares `leviForm` at the pin and `Suggested.lean` imports it.
- C02 (description omits C3.2d.3) — repaired: the description now says "In ComplexComparisonPartII, C3.2d.3 takes the valuative criterion from Mathlib's `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` … in place of SchemeAndStackFoundations §1.20", which is what line 1787 does.
- N01 (C7.9, "both are Hilbert-space theory") — not repaired: the sentence stands at line 5541; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| C3.2d.5, Cartier duality against ModularCurves §0.2 | `M = (ℤ/N)_S`; `N = p` over a base of characteristic `p`; `N = 1` | `D(ℤ/N) = μ_N`, rank `N` both sides; `N = p`: `μ_p` infinitesimal of rank `p`, `ℤ/p` étale of rank `p`, so rank is preserved and étaleness is not; `N = 1`: trivial group both sides | §0.2 states the anti-equivalence over an arbitrary base with biduality, rank and base change, and these two dualities |
| C6.4 `artinComparisonCompactSupport`, against EtaleCohomologyFoundations §F.2.1 `VanishingCycles.properBaseChange` | `f : P¹ → Spec ℂ`, `K = ℤ/n`; `f` the identity | étale `Rf_*`: `ℤ/n`, `0`, `ℤ/n(−1)` in degrees 0, 1, 2; topological `H*(S²; ℤ/n)`: `ℤ/n`, `0`, `ℤ/n`; identity: the exchange is the identity | §F.2.1 states proper base change for arbitrary torsion with no Noetherian or invertibility hypothesis, with its stalk form |
| C6.2 `riemannExistence`, against EtaleCohomologyFoundations §F.0.2 | `X = G_m`, degree-`n` covers | finite étale connected covers `z ↦ zⁿ`, group `μ_n`; topological covers of `ℂ*` of degree `n`: one, group `ℤ/n`; profinite completion of `ℤ` on both sides | §F.0.2 states `VanishingCycles.finiteEtaleGaloisCategory`, §F.0.1 `VanishingCycles.constructibleEtale` |

The rows of the previous review, of `61d121e`, stand for every other statement: no statement, Check or Lean declaration changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C3.2d.5 | ModularCurves §0.2 | yes | yes | Cartier duality on `FiniteFlatCommGroupScheme S` over an arbitrary base, glued along `cartierDualBaseChangeIso`, with biduality, rank and base change |
| C3.2d.5 | AlgebraicModuliForArithmeticGeometry Layer 3 | yes | yes | effective descent; untouched |
| C3.2d.5 | SchemeAndStackFoundations §§2.3–2.4 and Layer 1 | yes | yes | torsor classes, abelian-extension boundaries; algebraic spaces; untouched |
| C6.2 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2 | yes | yes | seven headings; `constructibleEtale` in F.0.1, `finiteEtaleGaloisCategory` in F.0.2 |
| C6.2 | UniversalCovers Stages 0–2 | yes | yes | completed roadmap; universal cover, lifting criterion and Galois correspondence; untouched |
| C6.3 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3 | yes | yes | every id is a heading; F.1 derived categories, F.2.1–F.2.3 base change and local acyclicity, F.3.0 dimension, F.3 finiteness, F.2.6 Künneth |
| C6.3 | SchemeAndStackFoundations §§2.1–2.2 | yes | yes | site functors and Leray; untouched |
| C6.3 | EnhancedDerivedSheaves §§0.1–0.4; EtaleCohomologyFoundations §0.7 | yes | yes | `ClassicalAlgebraic.supportLocalization` is in §0.7; untouched |
| C6.4 | EtaleCohomologyFoundations §§G.1–G.3 | yes | yes | compactifications, Nagata, common refinements; only moved within the line |
| C6.4 | EtaleCohomologyFoundations §§F.2.1–F.2.7, F.3.0, F.3 | yes | yes | `etaleCompactSupports` F.2.4, `compactSupportCohomology` F.2.5, `etaleKunnethCompactSupport` F.2.7, `compactSupportFiniteness` F.3 |
| C6.4 | EtaleCohomologyFoundations §§0.7–0.8 with §F.2.1 | yes | yes | `properSupports` in §0.8; `properBaseChange` in F.2.1 |
| C6.5 | EtaleCohomologyFoundations §§F.2.1–F.2.7, F.3.0, F.3 | yes | yes | `smoothBaseChange` F.2.2, `localAcyclicity` F.2.3, `lisseDirectImageTransport` and `etaleFiniteness` F.3 |
| C6.5 | EnhancedDerivedSheaves §§0.1–0.4; EtaleCohomologyFoundations §§0.7–0.8 | yes | yes | untouched |
| C6.6 | EtaleCohomologyFoundations §§F.4.0–F.4.6 | yes | yes | seven headings; `normalizedAdicSystems` F.4.1, `classicalAdicRealization` F.4.2, `etaleProetaleAdicComparison` F.4.3, `adicFiniteness` F.4.4, `rationalAdicRealization` F.4.5, `adicFunctoriality` F.4.6 |
| C6.6 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3 | yes | yes | the finite-level operations, as for C6.3 |
| C6.6 | EnhancedDerivedSheaves §0.3 | yes | yes | tensor, internal Hom and derived limits; untouched |

- Changed passages: 6 `*Needs:*` lines (README lines 1823, 4740, 4801, 4887–4893, 4940, 5045–5051) and one supplier-contract entry (line 6581). The six `*Needs:*` lines carry the section ids of `main`'s text, which the merge brought in; against `main` the folder's change is unchanged in size (1583 insertions, 39 deletions; 0 layers or headings removed).
- Cross-roadmap citations resolved: 16 rows above, all found at this head (ModularCurves, SchemeAndStackFoundations, EnhancedDerivedSheaves and UniversalCovers as on `main`; EtaleCohomologyFoundations and AlgebraicModuliForArithmeticGeometry are this pull request's own folders). 19 `VanishingCycles.*` names located under the section each line cites.
- Library at the pin: `TauCeti/Analysis/Complex/LeviForm/Basic.lean` declares `leviForm`.
- Source locators: none in the changed lines. The seeded sample's targets in C6.2–C6.5 have their `*Needs:*` lines changed and their `*Source:*` lines untouched; those locators stand as read in the earlier full review (SGA 4 is cited by locator only).
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; the file is unchanged since `61d121e`.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Files outside the pull request's roadmap folders: none changed against `main`; those changed since `61d121e` are `main`'s, brought in by the merge, and the regenerated umbrella files were taken back out.
- Pull request text: read against this head; the paragraph on corrected `*Needs:*` lines now names C3.2d.3. The six re-cited lines need no sentence: they are `main`'s ids.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry and RealAnalyticGeometry in the earlier full review; the change touches no owned object, so nothing shared beyond what that review records (plurisubharmonic functions, multiplier ideals and the `L²` theorems owned here). No open pull request drops an id cited here, and none of the open pull requests that conflict with this one does so in this folder.

Source independence: changed passages only; 7 passages compared (six `*Needs:*` lines and one supplier-contract entry, which cite roadmap sections and a library module and no source), none shared; largest share Demailly's two books (demailly-agbook and demailly-analytic-methods), as in the previous review; arrangement not compared again: no layer added, removed or reordered.

Research link: Layer C7 states the `L²` theory that current work on multiplier ideals and positivity uses: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's constant (2013), Nadel 1990, Demailly 1992, Siu 1974, Guan–Zhou 2015. Rests on the README's references and on *Analytic Methods*.

## Not verifiable

- Nothing in the changed passages. The sources the earlier reviews could not read (Błocki 2013, Fornæss–Narasimhan 1980, Hörmander's *Introduction*, Lazarsfeld I–II, Guan–Zhou 2015 in print, and those cited by locator only) remain as listed there.

## Source issues

- none

## For the human reviewers

- none
