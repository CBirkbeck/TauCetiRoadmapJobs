# Review of PlanarOrientationDynamics (pull request #3396 at 0c7b228)

**Verdict:** needs changes

**Summary.** Changes are needed, though no stated formula was found false: every identity, period, rate and Check was recomputed and holds. Three findings block: PO5.2 consumes a section of a roadmap, ExteriorStokesResistance, that exists neither on main nor in any open pull request; no statement of the README carries a source locator; and `Suggested.lean` states only one fragment of the classification and nothing of Layer 4, while five of its nine theorems are already proved in the file. There are three small corrections and two format notes. The human reviewers are asked about the scope and about the declared dependency on an unsubmitted roadmap.

## R01 (P1) — PO5.2 rests on ExteriorStokesResistance ES7.2, a section of a roadmap that does not exist

An implementer of PO5.2 has nothing to import: the spheroid torque law is the whole content of the target, and its supplier cannot be read. No roadmap named ExteriorStokesResistance is on main or among the open roadmap pull requests (searched by name and by "Jeffery" and "Stokes resistance" over both), and the pull request's description says it has not been submitted. The citation occurs in PO5.2 (line 180), in the Summary (lines 13–15), in Scope and ownership (line 203) and in the supplier subsection (lines 250–253). The dependency check reports no upward or cyclic edge, but only because it does not know the name.

The smallest change that makes the text true: state PO5.2 conditionally, without a supplier, as "if the heading θ of a body obeys `θ' = Γ/2*(1-B cos(2θ))` with |B|<1, then with r = sqrt((1+B)/(1-B)) the conclusions of PO3.2 and PO5.1 hold", cite the physical law by locator only (Jeffery 1922; Walker et al. 2022, Eqs. (16)–(17)) as motivation, and remove the `### From ExteriorStokesResistance` subsection and the three sentences that name it as a supplier. If the torque law is to be a target, it must be owned: either stated here with its hypotheses, or cited from a roadmap that is at least an open pull request.

## R02 (P2) — No statement in the README carries a locator

The thirteen targets PO1.1–PO5.2 give no theorem, equation, section or page of any source; the three works under References are never cited in the text. A reader cannot tell which statements are taken from the literature (and with which conventions) and which are this roadmap's own.

What the sources I could read support, with locators the text could carry: the forced equation of PO4.1 is Gaffney et al. 2022, Eq. (4), p. L022101-5, and its averaged coefficients are the two displays that follow Eq. (5), pp. L022101-5 to L022101-6 (gaffney2022 lines 283, 307–328); the form `Γ/2*(1-B cos(2θ+δ))` of PO2.2 is the display on p. L022101-6 (line 328); the background flow of PO5.2 is on p. L022101-2 (line 103). The amplitude factor of PO4.2 and the antiperiodic case of PO4.3 are Walker et al. 2022, Eqs. (25)–(26) and Section III with Appendix C (walker2022 lines 415–428, 1083–1092; arXiv v1 numbering, not compared with the journal's); the Jeffery equation and `r = sqrt((1+B)/(1-B))` of PO5.1 are its Eqs. (16)–(17) (lines 324–345). Both papers argue by formal multiple scales, so they support the coefficient formulas, not the error bounds, which rest on PeriodicAveragingForODEs; the classification of Layer 3 is in neither beyond the remark at walker2022 lines 330–331 and needs either a textbook locator or a sentence saying it is proved here from PO3.1.

## R03 (P2) — `Suggested.lean` states one fragment of the classification and nothing of Layer 4, though the headlines are statable

The file is the acceptance test, yet a library could pass it without proving the theorems the Summary announces. Of the classification it states only that the lift advances by ±π after `directorPeriod` (`flow_after_directorPeriod`); of the averaging layer it has the definition `averagedCoefficients`, which no theorem uses. The module docstring calls the signatures "selected interfaces" and names no headline as not statable.

Each of the following is statable now with `flow`, `amplitude`, `phase` and Mathlib's `⨍`, and is absent: minimality of the director period in PO3.2 (no `0 < t < directorPeriod` returns the director); the alignment theorem of PO3.3 (for `|c| < amplitude a b`, convergence of `flow c a b θ₀` to the attracting lift with the rate `2*sqrt(R²-c²)`); the critical rate of PO3.4 (`t*(θ(t)-θ*) → -1/(2c)`); and the amplitude statement of PO4.2 (for constant η, χ and continuous periodic G the amplitude of the last two components of `averagedCoefficients` is at most `|γ|*sqrt(η²+χ²)`, with equality iff G is constant or that quantity is zero). State these with `sorry`; if the comparison of PO4.1 is judged not statable before PeriodicAveragingForODEs is in the library, say so in the docstring with the missing carrier.

## C01 — Five of the nine theorems in `Suggested.lean` are proved in the file, so they ask an implementer for nothing

`shift_angularField` (two tactics), `hasDerivAt_flow` (one library term, `ODE.hasDerivAt_globalSolution`), `generator_square`, `bretherton_one` (`norm_num`) and `bretherton_range` carry complete proofs. They restate PO2.1, PO1.2, the display of PO3.1 and two bullets of PO5.1, which the README already has. `Director` and `generator` are then used by no sorried statement. Would move these to the README as the statements they already are, or mark them as sanity checks of the definitions; keep only the definitions the headline statements of R03 need.

## C02 — The transformed coefficient pair of PO4.1 is also derived in PeriodicAveragingForODEs, Layer 5 item 4, and neither text cites the other

PO4.1 says it proves, for the field `γ[ξ-η cos(2θ)-χ sin(2θ)]`, the boundedness and Lipschitz hypotheses and the pair `(η cos(2G)+χ sin(2G), χ cos(2G)-η sin(2G))` with its means. The open roadmap PeriodicAveragingForODEs states the same derivation as its fourth worked example (its README lines 185–189, with a, b in place of η, χ), including the drift and zero cases. Its scope section does not claim the object, so ownership is not in doubt, but a reader meets the computation twice. One sentence in PO4.1 or in the `### From PeriodicAveragingForODEs` subsection would settle it: this roadmap owns the coefficient formulas and that example is the supplier's test of its interface.

## C03 — PO5.2 does not say from which axis θ is measured, and the sign of B depends on it

"Has torque-free angular velocity Γ/2*(1-B(r)cos(2θ))" (line 183) is true when θ is the anticlockwise angle from `eX` to the symmetry axis: Jeffery's rate for `u = κ y e_x` is `-(κ/(r²+1))(r² sin²θ + cos²θ) = -(κ/2)(1-B cos 2θ)`, and κ = -Γ gives the stated law; a prolate body (B>0) is then slowest at θ=0, along the flow. Measured from `eY` the same body has `1+B cos(2θ)`. Add "θ the anticlockwise angle from `eX` to the symmetry axis" (the convention of Gaffney et al. 2022, p. L022101-2), and, as a Check, that r>1 turns slowest when aligned with the flow.

## N01 — Form of `Suggested.lean`

The header imports six `Mathlib.<submodule>` modules and `Mathlib.Tactic` instead of the single line `import Mathlib` followed by `TauCeti.Analysis.ODE.GlobalSolution`; the namespace is `PlanarOrientationDynamics` rather than `TauCetiRoadmap.PlanarOrientationDynamics`; most declarations have no docstring; there are no layer section comments.

## N02 — A Mathlib pull request is linked in the supplier contracts

The `### From Tau Ceti` subsection (lines 238–240) links a Mathlib pull request by number as "the `LipschitzWith.flow` proposal". The README is timeless and does not wait for Mathlib: name the object ("a `Flow ℝ ℝ` packaging, supplied by PeriodicAveragingForODEs PA2.1") and drop the link.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, PO2.2 normal form | R>0 general; R=0 | `R cos(2θ+δ)=R(cos2θ·a/R+sin2θ·b/R)=a cos2θ+b sin2θ`; R=0: `arg 0=0`, both sides c | holds, also in Lean for all a,b | none |
| PO1.1 derivative, Lipschitz | general | `v'=2a sin2θ-2b cos2θ`, `|v'|≤2R≤2(|a|+|b|)`; field difference ≤ `|Δc|+|Δa|+|Δb|` | holds | none |
| PO1.2 / `flow_add_pi` | shift by π | field π-periodic, so `θ+π` solves with start `θ₀+π`; uniqueness | holds | none |
| PO2.1 / `shift_angularField` | θ=φ+q | cos2φ coefficient `a cos2q+b sin2q`, sin2φ coefficient `b cos2q-a sin2q`; R² preserved | holds (proved in file) | C01 |
| PO3.1 generator | y=(ρcosφ,ρsinφ) | `φ'=((c-R)x²+(c+R)z²)/ρ²=c-R cos2φ`; `A²=(R²-c²)I`; `ρ'/ρ=-R sin2φ`; tr A=0 so det exp=1 | holds | C01 |
| PO3.2 / `flow_after_directorPeriod` | `|c|>R`; R=0; c<0 | `∫₀^π dφ/(c-R cos2φ)=sign(c)·π/sqrt(c²-R²)`; `exp(tA)=-I` first at `t=π/κ`; R=0: `π/|c|` | holds; minimality absent from Lean | R03 |
| PO3.3 alignment | c=0,a=1,b=0 | equilibria ±π/4; `v'=2 sin2θ` gives -2 at -π/4, +2 at π/4; general `±2 sqrt(R²-c²)`; 1-D rate exact | holds | R03 |
| PO3.4 critical | c=R=1; c=-R | `φ'=2c sin²φ`, `φ≈-1/(2ct)`; c=-R: `ψ'=2c sin²ψ`, ψ=φ-π/2, same limit `-1/(2c)` | holds, both signs | R03 |
| PO4.1 coefficients | substitution θ=θ̄+G | cos2θ̄ coefficient `η cos2G+χ sin2G`, sin2θ̄ coefficient `χ cos2G-η sin2G`; matches gaffney2022 lines 310–314; `averagedCoefficients` matches with d | holds | R02, C02 |
| PO4.2 amplitude | constant η,χ; G constant; G=(π/2)cos | `Re z, Im z` equal the two integrands; factor `|mean e^{-2iG}|`=1 iff 2G constant mod 2π iff G constant (continuity) | holds | R03 |
| PO4.3 symmetry | `G(T+P/2)=-G(T)`; G=(π/2)cos s | sin2G antiperiodic, mean 0; mean cos(π cos s)=J₀(π)≈-0.30<0 | holds; negative factor real | none |
| PO5.1 aspect ratio | r=1, 1/r, r→∞ | B(1)=0; `B(1/r)=(1-r²)/(1+r²)`; `(1+B)/(1-B)=r²`; `Tdir=(π/|Γ|)(r+1/r)`, polar 2Tdir = Jeffery's `2π(r+1/r)/|Γ|` | holds | C01 |
| PO5.2 spheroid law | sign against Jeffery for `u=κy e_x`, κ=-Γ | `-(κ/2)(1-B cos2θ)=Γ/2(1-B cos2θ)` with θ from eX | holds given the angle convention; supplier absent | R01, C03 |
| Checks (lines 188–194) | all six | c=1: periods π, 2π; -π/4 attracting; c=a=1: `θ'=2 sin²θ`; r→∞: B→1 | all true | none |

- Source locators checked against the text: 0 in the README (none given); 9 passages located in 2 sources (gaffney2022 lines 103, 107, 283, 299–304, 307–328; walker2022 lines 324–345, 415–428, 433, 1083–1092).
- Library declarations opened at the pin: `ODE.globalSolution`, `hasDerivAt_globalSolution`, `eq_globalSolution`, `globalSolution_congr`, `globalSolution_add` (TauCeti/Analysis/ODE/GlobalSolution.lean lines 207, 229, 247, 256, 264); `Real.lipschitzWith_sin`, `Real.lipschitzWith_cos` (Trigonometric/Bounds.lean 274, 277); `Complex.sin_arg`, `Complex.cos_arg` (Complex/Arg.lean 34, 39; the second needs `x ≠ 0` as the README says); `Matrix.exp_add_of_commute`, `Matrix.exp_neg` (MatrixExponential.lean 128, 175); `Real.Angle` normed group (Angle.lean 34); `Flow` (Dynamics/Flow.lean 85). No library statement of the harmonic field, its classification or a Jeffery orbit found.
- Cross-roadmap citations resolved: PA1.1–PA1.3, PA2.1, PA3.3, PA4.1, PA4.2, PA4.3 all exist with the cited content at the head of the open PeriodicAveragingForODEs pull request; ES7.2 resolves nowhere.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; the 18 elaborated signatures were compared with the README, no binder lost. No `set_option`, no sorried data. One-tactic probe: five theorems are already closed in the file (C01); the four sorried ones are genuine.
- Automatic checks: only the three import-form checks failed, and they are real (N01).
- Overlap check: read PeriodicAveragingForODEs, PlanarDeformingSwimmers, LangevinAndHamiltonianMonteCarlo; the transformed coefficient pair is shared with PeriodicAveragingForODEs (Layer 5 item 4, a worked example there; owner PlanarOrientationDynamics PO4.1, see C02); the flow compatibility layer is owned by PeriodicAveragingForODEs PA2.1 and cited here; PlanarDeformingSwimmers only consumes PO; nothing shared with LangevinAndHamiltonianMonteCarlo.
- Source independence: 9 passages compared with 2 sources, none shared (the roadmap writes `z=(η+iχ)exp(-2iG)` where walker2022 uses the mean of `exp 2iG`); largest share: none, 0 of 0 locators (gaffney2022 is the closest source); contents compared with gaffney2022, an unsectioned letter, and walker2022 Sections II–IV: independent. Jeffery 1922 could not be read.
- Research link: Layer 4 makes rigorous the averaged equation of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and the effective Bretherton constant of Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022); Layers 3 and 5 are Jeffery's (1922) planar orbit. Rests on the two sources read and the README's References.

## Not verifiable

- Jeffery 1922: the publisher's page refuses automated access and no open copy was found; the torque law of PO5.2 was checked against the form restated in Walker et al. 2022, Eq. (16), and Gaffney et al. 2022.
- The Supplemental Material of Gaffney et al. 2022 (the drift d of PO4.1): not in the open copy read.
- The content of the linked Mathlib pull request in the `### From Tau Ceti` subsection: not opened.
- Ownership against open pull requests was checked through the search over all open heads; only the two neighbouring roadmaps were read in full.

## Source issues

- none

## For the human reviewers

- Scope: the subject is applied (microswimmer orientation in shear flow); all three sources are refereed physics papers (Proc. R. Soc. A 1922, Phys. Rev. Fluids 2022) arguing formally; Layers 1–3 are a scalar ODE classification no cited source states as a theorem.
- Scope: the description says the pull request "is not ready to merge as a complete dependency package" and that ExteriorStokesResistance awaits an outside reply (a project-intentions issue it links); whether to hold this roadmap for it is yours.
- Not tested: Jeffery 1922 could not be read; wording and arrangement were compared with the two 2022 papers only.
