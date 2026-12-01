# Review of PlanarOrientationDynamics (pull request #3396 at 288ba4f)

**Verdict:** needs changes

**Summary.** Changes are still needed. This head changes only the flow passages (PO1.2 and the Tau Ceti supplier subsection), and that change is correct: every newly cited declaration exists at the pinned Tau Ceti with the stated content. The three findings of the previous review are untouched and remain: PO5.2 consumes a roadmap that exists nowhere, no statement carries a source locator, and `Suggested.lean` omits the statable headlines. There are five small corrections (three carried, two from the new text) and one format note; the same questions as before are left to the human reviewers.

## R01 (P1) — PO5.2 rests on ExteriorStokesResistance ES7.2, a section of a roadmap that does not exist

An implementer of PO5.2 has nothing to import: the spheroid torque law is the whole content of the target and its supplier cannot be read. At this head no roadmap named ExteriorStokesResistance is on main or among the open roadmap pull requests (searched by name over both; the only hits are this README and PlanarDeformingSwimmers, which also only cites it), and the description still says it is not submitted. The citation stands in PO5.2 (line 180), the Summary (lines 13–15), Scope and ownership (line 203) and the supplier subsection (lines 251–254).

The smallest change that makes the text true: state PO5.2 conditionally and without a supplier ("if the heading θ of a body obeys `θ' = Γ/2*(1-B cos(2θ))` with |B|<1, then with `r = sqrt((1+B)/(1-B))` the conclusions of PO3.2 and PO5.1 hold"), cite the physical law by locator only (Jeffery 1922; Walker et al. 2022, Eqs. (16)–(17)) as motivation, and remove the `### From ExteriorStokesResistance` subsection and the three sentences naming it as a supplier. If the torque law is to be a target it must be owned: stated here with its hypotheses, or cited from a roadmap that is at least an open pull request.

## R02 (P2) — No statement in the README carries a locator

The thirteen targets PO1.1–PO5.2 still give no theorem, equation, section or page of any source, and the three works under References are cited nowhere in the text. A reader cannot tell which statements come from the literature, with which conventions, and which are this roadmap's own.

Locators the text could carry, as read in the previous round: the forced equation of PO4.1 is Gaffney et al. 2022, Eq. (4), p. L022101-5, its averaged coefficients are the two displays after Eq. (5), pp. L022101-5 to L022101-6, and the form `Γ/2*(1-B cos(2θ+δ))` of PO2.2 is the display on p. L022101-6; the background flow of PO5.2 is on p. L022101-2. The amplitude factor of PO4.2 and the antiperiodic case of PO4.3 are Walker et al. 2022, Eqs. (25)–(26) and Section III with Appendix C (arXiv v1 numbering); the Jeffery equation and `r = sqrt((1+B)/(1-B))` of PO5.1 are its Eqs. (16)–(17). Both papers argue by formal multiple scales, so they support the coefficient formulas and not the error bounds, which rest on PeriodicAveragingForODEs; the classification of Layer 3 needs a textbook locator or a sentence saying it is proved here from PO3.1.

## R03 (P2) — `Suggested.lean` states one fragment of the classification and nothing of Layer 4, though the headlines are statable

The file is unchanged at this head. It is the acceptance test, yet a library could pass it without proving what the Summary announces: of the classification it states only that the lift advances by ±π after `directorPeriod` (`flow_after_directorPeriod`), and of the averaging layer only the definition `averagedCoefficients`, which no theorem uses. The module docstring calls the signatures "selected interfaces" and names no headline as not statable.

Each of these is statable now with `flow`, `amplitude`, `phase` and Mathlib's `⨍`, and is absent: minimality of the director period in PO3.2; the alignment theorem of PO3.3 (for `|c| < amplitude a b`, convergence to the attracting lift at rate `2*sqrt(R²-c²)`); the critical rate of PO3.4 (`t*(θ(t)-θ*) → -1/(2c)`); and the amplitude statement of PO4.2 (constant η, χ and continuous periodic G: the averaged amplitude is at most `|γ|*sqrt(η²+χ²)`, with equality iff G is constant or that quantity is zero). State them with `sorry`; if the comparison of PO4.1 is judged not statable before PeriodicAveragingForODEs is in the library, say so in the docstring with the missing carrier.

## C01 — Five of the nine theorems in `Suggested.lean` are proved in the file, so they ask an implementer for nothing

`shift_angularField`, `hasDerivAt_flow` (one library term), `generator_square`, `bretherton_one` and `bretherton_range` carry complete proofs and restate PO2.1, PO1.2, the display of PO3.1 and two bullets of PO5.1. `Director` and `generator` are then used by no sorried statement. Would move these to the README as the statements they already are, or mark them as sanity checks of the definitions.

## C02 — The transformed coefficient pair of PO4.1 is also derived in PeriodicAveragingForODEs, Layer 5, and neither text cites the other

PO4.1 proves the pair `(η cos(2G)+χ sin(2G), χ cos(2G)-η sin(2G))` and its means; the open roadmap PeriodicAveragingForODEs derives the same pair as a worked example of its PA4.3 (its README lines 201–202 at its present head, with a, b for η, χ). Ownership is not in doubt, but a reader meets the computation twice. One sentence in PO4.1 or in `### From PeriodicAveragingForODEs` would settle it: this roadmap owns the coefficient formulas and that example is the supplier's test of its interface.

## C03 — PO5.2 does not say from which axis θ is measured, and the sign of B depends on it

"Has torque-free angular velocity Γ/2*(1-B(r)cos(2θ))" (line 183) holds when θ is the anticlockwise angle from `eX` to the symmetry axis: Jeffery's rate for `u = κ y e_x` is `-(κ/(r²+1))(r² sin²θ + cos²θ) = -(κ/2)(1-B cos 2θ)`, and κ = -Γ gives the stated law. Measured from `eY` the same body has `1+B cos(2θ)`. Add the convention, and as a Check that a prolate body (r>1) turns slowest when aligned with the flow.

## C04 — The README now builds the flow from `TauCeti.flowOfLipschitz`, while `Suggested.lean` still defines `flow` from `ODE.globalSolution` and the README calls that file "the prototype"

PO1.2 (line 52) says to use `TauCeti.flowOfLipschitz`; `flow` in `Suggested.lean` (line 49) is `ODE.globalSolution … θ₀` and the file does not import `TauCeti.Dynamics.Flow.OfLipschitz`. The two are the same function: `(flowOfLipschitz v hv) t θ₀ = ODE.globalSolution v hv θ₀ t` holds by `rfl` (`TauCeti.flowOfLipschitz_apply`, OfLipschitz.lean line 67; checked by elaboration on `angularField`), so no statement is affected, but a reader matching PO1.2 to the Lean has to find that out. The sentence "The prototype's real orbit uses this API" (line 237) also uses a word the README defines nowhere. Either define `flow` as the orbit of `TauCeti.flowOfLipschitz` (adding that import), or replace the sentence by "`flow` in `Suggested.lean` is the orbit map of this `Flow`, by `flowOfLipschitz_apply`".

## C05 — "A compatibility layer owned by PA" names something PeriodicAveragingForODEs no longer has

The new sentence (lines 241–242) says this roadmap owns "not a second generic flow or a compatibility layer owned by PA". At the present head of PeriodicAveragingForODEs, PA2.1 says it too uses the existing `TauCeti.flowOfLipschitz` and owns no "second generic flow or compatibility construction" (its README lines 83–86), so there is no such layer for the phrase to point at, and the wording can be read as PA owning one. Would end the sentence at "not a second generic flow", or say "the generic flow is `TauCeti.flowOfLipschitz`, for this roadmap as for PeriodicAveragingForODEs PA2.1".

## N01 — Form of `Suggested.lean`

Unchanged: the header imports six `Mathlib.<submodule>` modules and `Mathlib.Tactic` instead of the single line `import Mathlib` followed by the `TauCeti.*` modules used; the namespace is `PlanarOrientationDynamics` rather than `TauCetiRoadmap.PlanarOrientationDynamics`; most declarations have no docstring; there are no layer section comments.

## Previous findings

- R01 — not repaired: line 180 still reads "Consume ExteriorStokesResistance ES7.2", and lines 13–15, 203, 251–254 still name it as a supplier; the roadmap exists nowhere. Carried as R01.
- R02 — not repaired: no target carries a locator; the three References are cited nowhere in the text. Carried as R02.
- R03 — not repaired: `Suggested.lean` is unchanged; it has four sorried theorems, none for PO3.3, PO3.4 or Layer 4. Carried as R03.
- C01 — not repaired: the five proved theorems are still in the file. Carried as C01.
- C02 — not repaired: neither PO4.1 nor the supplier subsection mentions the worked example of PeriodicAveragingForODEs. Carried as C02.
- C03 — not repaired: line 183 gives the law with no angle convention. Carried as C03.
- N01 — not repaired: imports, namespace and docstrings as before. Carried as N01.
- N02 — repaired: the Mathlib pull-request link is gone; lines 238–242 now cite `TauCeti/Dynamics/Flow/OfLipschitz.lean` and `TauCeti.flowOfLipschitz`, which exist at the pin. The repair's wording gives C04 and C05.

The pull request's title and description were read against this head: no sentence is contradicted (four admitted targets, PeriodicAveragingForODEs as the open supplier, ExteriorStokesResistance not submitted), and the change of this head drops no supplier.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| PO1.2 global flow via `TauCeti.flowOfLipschitz` (changed) | E=ℝ, field `angularField c a b`; a=b=0; shift by π | `flowOfLipschitz v hv t x = globalSolution v hv x t` by `rfl` (elaborated); a=b=0: K=0, orbit `θ₀+ct`; `v(θ+π)=v(θ)`, so `θ+π` is the orbit from `θ₀+π` by `eq_flowOfLipschitz` | holds; README and Lean `flow` agree definitionally | C04 |
| PO1.2 "reuse" list (changed) | each item against OfLipschitz.lean | witness independence `flowOfLipschitz_congr` (l.72); initial value and flow law are `Flow` fields (l.62–64); derivative l.96; uniqueness l.106; joint continuity `cont'` l.61 | all present at the pin | none |
| Supplier subsection, `lipschitzWith_flowOfLipschitz` (changed) | t=0; K=0 | constant `exp(K|t|)`: t=0 gives 1 (identity map); K=0 gives 1 (translation `θ₀+ct`) | present, l.171, consistent | none |
| PO5.2 spheroid law (R01, C03) | `u=κy e_x`, κ=-Γ; r=1 | `r² sin²θ+cos²θ=(r²+1)/2·(1-B cos2θ)`, so rate `-(κ/2)(1-B cos2θ)=Γ/2(1-B cos2θ)`; r=1: Γ/2 | true with θ from eX; supplier absent | R01, C03 |
| PO3.2 / `flow_after_directorPeriod` (R03) | c=-1,R=0; c>R | c=-1: `θ₀-t`, at t=π gives `θ₀-π`, Lean's `-1*π`; `∫₀^π dφ/(c-R cos2φ)=π/sqrt(c²-R²)` | holds; minimality not in Lean | R03 |
| PO3.3 alignment (R03) | c=0,a=1,b=0 | `v=-cos2θ`, `v'=2 sin2θ`: -2 at -π/4, +2 at π/4; `2 sqrt(R²-c²)=2` | holds; absent from Lean | R03 |
| PO3.4 critical rate (R03) | c=a=1,b=0 | `θ'=2 sin²θ≈2θ²`, `θ≈-1/(2t)`, `tθ→-1/2=-1/(2c)` | holds; absent from Lean | R03 |
| PO4.2 amplitude (R03) | G constant; G=(π/2)cos s | constant: `|mean e^{-2iG}|=1`; second: sine mean 0, cosine mean `J₀(π)≈-0.304`, modulus 0.304<1 | holds; absent from Lean | R03 |
| PO4.1 coefficient pair (C02) | θ=θ̄+G | cos2θ̄ coefficient `η cos2G+χ sin2G`, sin2θ̄ coefficient `χ cos2G-η sin2G`; same pair in PeriodicAveragingForODEs Layer 5 | holds; stated twice | C02 |

The rows for the untouched statements stand as in the previous review, of `0c7b228`.

- Source locators checked against the text: 0 (the README gives none; the changed passages cite only library files).
- Library declarations opened at the pin: `TauCeti.flowOfLipschitz`, `flowOfLipschitz_apply`, `flowOfLipschitz_congr`, `hasDerivAt_flowOfLipschitz`, `eq_flowOfLipschitz`, `lipschitzWith_flowOfLipschitz` (TauCeti/Dynamics/Flow/OfLipschitz.lean lines 59, 67, 72, 96, 106, 171); `ODE.globalSolution`, `hasDerivAt_globalSolution`, `eq_globalSolution`, `globalSolution_congr`, `globalSolution_add` (TauCeti/Analysis/ODE/GlobalSolution.lean lines 207, 229, 247, 256, 264). All seven names of the changed subsection were also elaborated with `#check`.
- Cross-roadmap citations resolved: PA1.1–PA1.3, PA3.3, PA4.1–PA4.3 exist at the present head of the open PeriodicAveragingForODEs pull request; ES7.2 resolves nowhere.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; no `set_option`, no sorried data; the file is unchanged, so the signature comparison and the one-tactic probe of the previous review stand.
- Automatic checks: only the three import-form checks fail, and they are real (N01). No change outside the roadmap folder.
- Overlap check: read PeriodicAveragingForODEs, PlanarDeformingSwimmers, HardSphereDynamicsAndKineticLimits; the transformed coefficient pair is shared with PeriodicAveragingForODEs (a worked example there; owner PlanarOrientationDynamics PO4.1, see C02); the generic Lipschitz flow is owned by Tau Ceti and cited by both; PlanarDeformingSwimmers only consumes this roadmap; nothing shared with HardSphereDynamicsAndKineticLimits.
- Source independence: changed passages only; 2 passages compared with 0 literature sources and with the docstrings of the cited Tau Ceti file, none shared; largest share: none, 0 of 0 locators; no layer added, removed or reordered, so the arrangement was not compared again. Jeffery 1922 was not read.
- Research link: Layer 4 makes rigorous the averaged equation of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and the effective Bretherton constant of Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022); Layers 3 and 5 are Jeffery's (1922) planar orbit. Rests on the two sources read in the previous review and the README's References.

## Not verifiable

- Jeffery 1922: not read (no open copy found in the previous round); the law of PO5.2 was recomputed from its standard form.
- The Supplemental Material of Gaffney et al. 2022 (the drift d of PO4.1): not in the open copy read in the previous round.
- The two 2022 papers were not opened again in this round; the locators offered in R02 are those read in the previous round.

## Source issues

- none

## For the human reviewers

- Scope: the subject is applied (microswimmer orientation in shear flow); all three sources are refereed physics papers (Proc. R. Soc. A 1922, Phys. Rev. Fluids 2022) arguing formally; Layers 1–3 are a scalar ODE classification no cited source states as a theorem.
- Scope: the description says the pull request "is not ready to merge as a complete dependency package" and that ExteriorStokesResistance awaits an outside reply (a project-intentions issue it links); whether to hold this roadmap for it is yours.
- Not tested: Jeffery 1922 could not be read; wording and arrangement were compared with the two 2022 papers only, in the previous round.
