# Review of SchemeAndStackFoundations (pull request #2450 at 92bb039)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 169 changed lines since `3102341`. The two sections the pull request adds to this folder, §1.28 (effective descent along a compatibly descended relatively ample module) and §1.29 (twists by torsors), were checked in full with their Checks, their route, their scope and contract text and every library name they cite, and the SGA 1 locator was read in the text; the mathematics is sound and nothing blocks. Accepted, with two small corrections (a sentence of the description that the merge of WeightedBlowUps has overtaken, and a missing source locator in §1.29) and one format note; nothing is left for a human to decide.

## C01 — The description still calls WeightedBlowUps an open pull request that will add §§1.26–1.27

The description says the two sections "take the numbers 1.28 and 1.29 because the open pull request #4787 (WeightedBlowUps), earlier in the merge order of that README, adds sections numbered 1.26 and 1.27 to it". That pull request has merged: `main`, and this head since it merged `main`, have §1.26 (coarse moduli of quotients by finite locally free groupoids) and §1.27 (graded quasi-coherent algebras on stacks) in Layer 1, so a reader looking for an open pull request to wait for finds none. The sentence would be right as: "The two sections take the numbers 1.28 and 1.29, after §§1.26–1.27 of the README on main; main's §1.31 and §1.32 follow them."

## C02 — §1.29 gives no source for the twist of a quasi-projective scheme by a torsor

*contractedProduct_quasiProjective* (§1.29, line 4572) is stated with a full route but no locator, so a reader cannot tell which part is in the literature and which is the roadmap's derivation from §1.28. Poonen 2017, which §1.16 already cites, states the two cases the section generalises: §5.12.5.2 (p. 155), the contracted product of a torsor with a quasi-projective variety over a field, and §6.5.6.3 (p. 182), the contracted product with a scheme affine over an arbitrary base, with the same construct-after-fppf-base-change-and-descend idea (§6.5.6, p. 182). Adding "(Poonen 2017, §5.12.5.2 over a field and §6.5.6.3 for `X` affine over `S`; the general case by the route below, from §1.28)" after the statement would do; Poonen uses a right torsor and the action `(t, x) ↦ (tg⁻¹, gx)`, which is the diagonal quotient of §1.16 after inverting.

## N01 — Two Checks use sections their targets' *Needs:* lines do not list

The conic Check of §1.28 (line 4555) uses Riemann–Roch in genus zero from §3.3, a later layer, and the `GLₙ` Check of §1.29 (line 4647) uses the relative Proj of §0.3; neither *Needs:* line (lines 4541, 4624) lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- The previous review (at `7b34289`) had no finding and no small correction. Its format note N01 is not repaired (the two *Needs:* lines are unchanged) and is N01 above.
- Since `7b34289` the folder's `README.md` changed only by the merge of `main`: the 135 changed lines are exactly `main`'s (§§1.26–1.27 of WeightedBlowUps and an *In Tau Ceti:* line); §§1.28–1.29, the scope and contract text and `Suggested.lean` are unchanged.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.28 *Descent.effective_of_relativelyAmple* against SGA1 VIII 7.8 | hypotheses side by side | source: `g` fpqc, `X′/S′` with descent datum, `L′` `S′`-ample with compatible datum ⇒ effective, `L` `S`-ample; README: the same, in action form | agrees; `SGA1` line 6972, printed p. 174 (PDF page 190 = 174 + 16) | none |
| §1.28 Check, `p` an isomorphism | `S′ ×_S X′ ≅ X′` | pinned `DescentDatum.lift_act`: `lift ≫ act = 𝟙`, `lift` an isomorphism, so `act = lift⁻¹`, the canonical datum; `X = X′` | true | none |
| §1.28 Check, conic over `ℝ` | `O(2)`, `O(1)` on `ℙ¹_ℂ` | `O_{ℙ²}(1)\|_C` has degree 2, pulls back to `O(2)`; a degree-1 module on `C`: `h⁰ = 1 + 1 = 2 > 0`, zero divisor of degree 1 = real point; `C(ℝ) = ∅` | true; tells effective descent of `X′` from descent of every `L′` | none |
| §1.28 Check, affine case | `L′ = O_{X′}` | `isRelativelyAmple_of_isAffineHom` and `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` exist at the pin with these hypotheses | agrees | none |
| §1.29 linearization cocycle | sources and targets of each term | `(id×a)^*φ : (a∘(id×a))^*L → (a∘pr₂₃)^*L`; `pr₂₃^*φ : (a∘pr₂₃)^*L → pr₃^*L`; `(μ×id)^*φ : (a∘(μ×id))^*L → pr₃^*L`; `a∘(μ×id) = a∘(id×a)` | composable, the standard condition | none |
| §1.29 *contractedProduct_quasiProjective* | trivial torsor; trivial group; `X` affine | `P = G`: `Y = X`, `L_P = L`; `G = 1`: `P = S`, `Y = X`; `X` affine: pinned affine representability, `L = O_X` | consistent | C02 (locator) |
| §1.29 route | covering step; finiteness transfer | fppf maps open (`UniversallyOpen.of_flat`), `U` quasi-compact ⇒ finite affine `U′`, fpqc over `U`; flat and lfp descend (pinned instances), qc and qs from relative ampleness ⇒ finite presentation | every input a pinned declaration or §§1.1, 1.15, 1.16, 1.28 | none |
| §1.29 Check, `ℤ/2` and `ℚ(i)` | well-definedness under the diagonal action of §1.16 | `[hp, hg] ↦ (hg)⁻¹hp = g⁻¹p`; inverse `p ↦ [p, 1]`; `Y = Spec ℚ(i)`: 0 rational points, `X`: 2 | true | none |
| §1.29 Check, `GLₙ` and the frame torsor | `g·ψ = ψ∘g⁻¹` | `[gψ, gv] ↦ ψ(g⁻¹gv) = ψ(v)`; lines of `E` = `Proj Sym E^∨` | true, same convention as `picEquiv` of §1.15 | none |
| §1.29 over a field | `G₀`, `X₀` of finite type over `k`, `S = Spec R` | flat over a field; finite presentation as `k` is Noetherian; `isRelativelyAmple_iff_isAmple` needs `IsAffine S`, which holds | `Y` quasi-projective over `R` follows | none |
| Scope sentence on §1.28 | the three cited roadmaps on main | StableReduction §2.8: étale; ModularCurves §0.5 (label 0E): projective relative curves; AlgebraicModuliForArithmeticGeometry §3.5: proper fp along fppf covers, `polarizedDescentComparison` | as described; cases of §1.28 when the cover is quasi-compact | none |

- Source locators checked against the text: 1 (SGA1, Exposé VIII, Proposition 7.8, p. 174, the sampled target §1.28); for C02, Poonen 2017 §5.12.5.2 (`poonen-2017` line 6494, p. 155), §6.5.6 and §6.5.6.3 (lines 7529, 7544, p. 182). The other 14 sampled targets lie in untouched text the change neither cites nor affects; no locator is flagged as unverified.
- Library declarations opened at the pins: 16. Tau Ceti: `TauCeti.DescentDatum` (`CategoryTheory/Limits/Shapes/Pullback/DescentDatum.lean`), `exists_baseChange_hom_isIso_of_isAmple` (`AlgebraicGeometry/Descent/Ample.lean`), `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` (`Descent/Fpqc.lean`), `LineBundleClass.IsAmple` (`LineBundle/Ample.lean`), `IsRelativelyAmple` with `.quasiCompact`, `.quasiSeparated`, `.of_isPullback`, `isRelativelyAmple_iff_isAmple`, `isRelativelyAmple_iff_of_iSup_eq_top`, `isRelativelyAmple_of_isAffineHom` (`LineBundle/RelativelyAmple.lean`), `contractedProductCompIsoOfSection`, `exists_isAffineHom_nonempty_contractedProduct_representableBy`, `Scheme.OpenCover.exists_hom_mem_nonempty_representableBy`, `Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`; Mathlib: `UniversallyOpen.of_flat`, the `DescendsAlong` instance for `LocallyOfFinitePresentation`. All present with the stated hypotheses. The pin has the local step of §1.28 only (affine `S`, `S′`, invariant sections given), not the theorem, and no twist beyond the affine case: no duplication.
- Cross-roadmap citations resolved: 5 (StableReduction §2.8, ModularCurves 0E through that README's label table, AlgebraicModuliForArithmeticGeometry §3.5, QuasicoherentSheavesOnPrestacks §8.4 at this head, which cites §1.29 in its *Needs:* and contracts; §§1.1, 1.13, 1.15, 1.16 of this README).
- Record: no layer or item removed, renumbered or retitled against the merge base; headings 0 removed, 2 added. The one deleted sentence is a deferral bullet of Scope and ownership (ample descent along finite locally free coverings, left to StableReduction and ModularCurves), replaced by ownership of §1.28 with those roadmaps named as special cases; the description states it.
- Changes outside the folder: none beyond the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups.
- Automatic checks: all passed. Dependency check: `depcheck: 40 roadmaps, 137 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 warnings, all `declaration uses sorry`, no error. The change adds, removes and restates no Lean declaration, so no signature comparison or one-tactic probe applies.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4, the contracted product `P ×^G X` for `G` of finite type over a field, `X` quasi-projective with a linearized ample module, 4 clauses: torsor → §1.15; contracted product → §1.16; representability, flatness, finite presentation and ampleness of the twist → §1.29 (over-a-field paragraph); descent input → §1.28.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII and EtaleCohomologyFoundations (main); nothing shared with them. Ample-sheaf descent: §1.28 owns the general statement, and StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 state special cases, as the scope records. Twists by torsors with a linearized relatively ample module: this roadmap alone. Of the other open pull requests that change this README, the three that touch it (the tree-wide marking of core roadmaps, the Kato citation repairs, §4.12a) merge cleanly with this head; the sectioning pull request conflicts with this pull request in other folders only.

Source independence: changed passages only; 5 passages compared with 2 sources (the statement of §1.28 and its sentence on the local step with SGA1 VIII 7.8 and the proof sketch after it; the statement, the route and the Checks of §1.29 with Poonen 2017 §§5.12.5.2, 6.5.6), none shared: §1.28 is in action form with the library's predicates and §1.29's route is the roadmap's own; largest share of the locators the change adds: SGA1, 1 of 1; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.28 is Grothendieck's effective descent theorem (SGA 1, 1971, Exposé VIII, 7.8); §1.29 is the twist QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero. Rests on README §§1.28–1.29, its consumer line and the SGA 1 text.

Scope: mainstream mathematics — §1.28 is SGA 1, Exposé VIII, Prop. 7.8 (Springer Lecture Notes in Math. 224, 1971; SMF reissue, read from its title page); §1.29 generalises Poonen, Rational Points on Varieties §§5.12.5.2, 6.5.6.3 (American Mathematical Society, 2017, read from its copyright page). No source is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
