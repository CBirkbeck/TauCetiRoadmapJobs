# Review of DiscSelfMapsAndDenjoyWolff (pull request #3340 at 62350ae)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the README and of `Suggested.lean` was recomputed on degenerate and extremal instances and read against Abate's text at its locator; the one place where the source is wrong (the equality clause of Lemma 1.2.4 at `z = 0`) is already repaired in 1.5. There are two small corrections (a cross-reference in 4.2 that needs 3.2 as well as 3.1, and two cases the route of 3.4 leaves out of its equality clause) and one format note, none blocking. Two licence observations about outside repositories are left to the human reviewers.

## C01 — In 4.2, the agreement of the source's clause with the roadmap's needs 3.2, not only 3.1

The locator paragraph of 4.2 (line 397–398) says that Abate phrases the last clause with the angular limit of `|f′|` in place of `β(σ)` and that "by 3.1 these agree when either is finite". Theorem 3.1 gives one direction only: it assumes `β(σ)` finite and returns the angular limit of `f′`. For the other direction (angular limit `σ` of `f` and a finite angular limit of `|f′|` imply `β(σ)` finite and equal to it) one needs 3.2, whose hypothesis `limsup |f(rσ)| = 1` holds because `f(rσ) → σ`; this is why the source's proof of Corollary 1.2.16 cites Proposition 1.2.8 beside Theorem 1.2.7 (Abate1989-1-2 line 745–746). An implementer who wants the source's form from the roadmap's would look for it in 3.1 and not find it. Write "by 3.1 and 3.2".

## C02 — The route of 3.4 does not treat the equality clause when a coefficient is infinite or `τ₁ = τ₂`

The route (line 323–324) sets these cases aside "for the inequality" and then proves "equality iff automorphism" only for finite coefficients and `τ₁ ≠ τ₂`, while the statement and `two_point_boundarySchwarz` assert the equivalence in all cases. It holds there, with both sides false: if some `β(σⱼ) = ∞` the right side is `∞` (the other coefficient is positive by 1.4) and the left side is finite; if `τ₁ = τ₂` the left side is `0` and the right side is positive; and an automorphism has finite coefficients and, being a Möbius map injective on the closed disc, distinct radial limits at distinct points. One sentence saying so closes the route.

## N01 — Two passages narrate how the text was produced

The Check of 4.3 says the iterate formula was "checked exactly for `n = 5`" (line 453), and the Prior formalization paragraph reports a search ("was found in the repositories searched", "read at commit …", lines 511–538). The formula `f^[n](z) = 1 + (z − 1)/2ⁿ` holds for every `n` because `f(z) − 1 = (z − 1)/2`; the Check would say that instead. The prior-work paragraph would read as timeless if it stated what each repository contains at the named commit.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 Horocycles | general `R`, `σ = 1`; `z_ν = (ν−1)σ/(ν+1)`; `R ≤ 0` | Both sides expand to `(1+R)|z|² − 2x + 1 − R`; quantity `4/(4ν) = 1/ν`; quantity `> 0` on D so empty | true |
| 1.2 Stolz regions | `M ≤ 1`; `σ = 1` | `|σ−z| ≥ 1−|z|` gives empty; `stolzRegion 1 M = Complex.stolzSet M` closes by `rfl` at the pin | true |
| 1.3 Angular limits | `M ≤ 1`; `M > 1`, `z = rσ` | filter `𝓝[∅] σ = ⊥`, condition empty; `|σ − rσ| = 1−r < M(1−r)`, so `σ` in the closure | true |
| 1.4 Dilation coefficient | `(1+z)/2`; `3z²/4`; `z²`; rotation | radial quotient `1/2` and lower bound `1/2`; quotient `≥ (1/4)/(1−|z|) → ∞`; `1+|z| → 2`; `1` | true |
| 1.5 Boundary Schwarz | `z/2` at `0` and `1/2`; rotation; general chain | sides `1, 1` at `0` (not a rotation); `3/2 > 1`; `1 = 1`; `1−t = (1−|a|)(1−|z|)/(1+|a||z|)` | true; `z ≠ 0` needed |
| 2.1 Julia's lemma | `(1+z)/2`, `σ=τ=1`, `β=1/2`; uniqueness | defect `|1−z|²(1−2x+|z|²)/8 = |1−z|⁴/8 ≥ 0`; discs of diameter `d < |τ₁−τ₂|/2` disjoint | true |
| 2.2 Equality case | `φ = (2z+1)/(z+2)`; `(1+z)/2`; sign of `Re G` | `β = φ′(1) = 1/3`, equality identically; defect `|1−z|⁴/8 ≠ 0` on D; `Re G = 1/(βq_σ) − 1/q_τ(f) ≤ 0` | true both ways |
| 2.3 Best horocycle constant | `(1+z)/2`; `3z²/4`; the sequence `z_ν` | sup at `τ=1` is `1/2 = β`; every sup `∞ = β`; quotient `≤ B′(ν+1)/(B′+ν) → B′` | true incl. `∞` |
| 3.1 Julia–Wolff–Carathéodory | `iz`, `σ=1`, `τ=i`; `φ` at `1`; `(1+3z²)/(3+z²)` at `−1` | quotient `≡ i = βτσ̄` (conjugate convention gives `−i`); `φ′(1) = 1/3`; `f′(−1) = −1 = 1·1·(−1)` | true |
| 3.2 Radial derivative | `3z²/4`; `z²`; `β = ∞` branch | `limsup|f| = 3/4`, `β = ∞ ≠ 3/2`; `2r → 2 = β`; `|τ − f(rσ)| ≤ M′(1−r)` gives `β ≤ M′` | true; hypothesis needed |
| 3.3 Interior fixed point | `z²`; `iz`; closest point of closed horocycle | `β = 2 > 1`; `β = 1`, `f = τσ̄z`; `|z₀| = 1/(1+R) − R/(1+R) = (1−R)/(1+R)` | true |
| 3.4 Two-point inequality | `φ` at `±1`; `z²` at `1, i`; `τ₁=τ₂`; a `β = ∞` | `1 = (1/3)·3`; `2 < 4`; `0 <` product, not automorphism; `∞ ≠` finite, not automorphism; discs meet iff `ab ≥ 1` | true; see C02 |
| 4.1 Wolff's lemma | `φ` at `1` and `−1`; `(1+z)/2`; tangency | `E(1,R) → E(1,R/3)`; `β(−1) = 3`, not invariant; `ρ = |τ−τ₁|/(2+|τ−τ₁|) ∈ (0,1/2]`, `|p| ≤ 1−ρ` | true, unique |
| 4.2 Wolff point | `φ`; `(1+3z²)/(3+z²)`; radius `rτ` | `β(1)=1/3 = (1−½)/(1+½)`, `β(−1)=3`; fixed points roots of `(z−1)³`, `f′(1)=16/16=1`; quantity `(1−r)/(1+r)` | true; see C01 |
| 4.3 Denjoy–Wolff | `(1+z)/2`; `φ`; parabolic non-automorphism | `f^[n] = 1 + (z−1)/2ⁿ → 1`; horocycle radii `R/3ⁿ → 0`; `|3+z²|² − |1+3z²|² = 8(1−|z|⁴)` | true |
| 4.4 Interior case | `z/2`; `iz`; identity; `z²` | `z/2ⁿ → 0`; `iⁿz` diverges, excluded as bijective; identity excluded; `z²` not injective, iterates `→ 0` | true; hypothesis needed |

- Source locators checked against the text: 20 of 20 (Abate, chapters 1.2 and 1.3; printed pages 37–52 and 64–67), all at the stated theorem, equation and page.
- Library declarations opened at the pins: 5 in Mathlib (`AbelLimit.lean:49`, `Schwarz.lean:234` and `:334`, `AbsMax.lean:283`, `LocallyUniformConvergence.lean:272`) and 9 in Tau Ceti (`SchwarzPick/Basic.lean:120`, `Hyperbolic/ClosedForm.lean:86` and `:186`, `Hyperbolic/Distance.lean:131`, `SchwarzPick/Derivative.lean:100`, `Poincare/SchwarzPick.lean:224`, `Poincare/Isometry/Classification.lean:182`, `Inverse/Function.lean:49`, `Montel/Basic.lean:58`, `Rouche.lean:370`); each matches its contract. The two-fixed-points theorem named in the scope is at `SchwarzPick/FixedPoint.lean:51`.
- Duplication by object: no horocycle of the disc, Julia or Wolff lemma, angular derivative or Denjoy–Wolff statement in the pinned Mathlib or Tau Ceti (the only horodiscs are those of the upper half-plane cusp files); none in any roadmap on main or open.
- Cross-roadmap citations: none made; no roadmap is a supplier.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/DiscSelfMapsAndDenjoyWolff/Suggested.lean`: 12 `sorry` warnings and nothing else. All 16 elaborated signatures compared with the README: every theorem carries `hf`, `hmaps` and its norm-one hypotheses explicitly; nothing changed.
- One-tactic probe (`rfl`, `simp`) on a scratch copy: closes none of the 12 theorems. Headlines (2.1, 2.2, 3.1, 4.1, 4.2, 4.3, 4.4) all stated.
- The automatic checks all passed on this head.

Overlap check: read BlochLandauAndSchottky, NevanlinnaPickInterpolation, ConformalMapping, ConformalMappingPartII, DiracScatteringAndNonlinearFourierTransform; nothing shared (DiracScatteringAndNonlinearFourierTransform §2.3 owns non-tangential limits on the upper half-plane through cones at real points, a different carrier; NevanlinnaPickInterpolation leaves boundary interpolation untreated).

Source independence: 9 passages compared with 1 source (the statements and routes of 1.2, 1.5, 2.1, 2.3, 3.2, 3.3, 4.1 and two docstrings), none shared beyond formulas and one forced clause; largest share Abate, 20 of 20 locators; contents compared with Abate §§1.2.1, 1.2.2, 1.3.1, 1.3.2: independent (§1.2.1 is split over Layers 1–3 with Stolz regions and angular limits moved ahead of Julia's lemma; Layer 4 joins parts of §1.2.2, §1.3.2 and §1.3.1 in another order; the order Julia → angular derivative → Wolff point → iteration is forced by the Needs lines of 3.1, 4.2 and 4.3).

Research link: The headline targets are the Julia, Wolff, Carathéodory and Denjoy theorems as stated in Abate (1989), who uses them for automorphism groups of hyperbolic Riemann surfaces (Theorems 1.2.18–1.2.22) and common fixed points of commuting maps (§1.3.4); the README's scope names Valiron's and Pommerenke's models and composition operators as continuations. Rests on the source read and the README.

## Not verifiable

- The statements about outside repositories in the Prior formalization paragraph (lean-CA, lean-CKMA, atlas-lean, lemma, at the named commits; their licences; the shape of `CKMA.HasNontangentialLimit`): those repositories were not opened.
- The PR description's account of numerical and symbolic experiments: not rerun; the identities the README itself states were recomputed by hand (table above).

## Source issues

- **Error** in Abate1989-1-2 at Lemma 1.2.4, printed page 40: the source says equality in the lower bound at any one point forces `f` to be a rotation; it should be restricted to points `z ≠ 0`, since at `z = 0` equality holds exactly when `f(0) = 0` (for instance `z/2`); affects a stated result.
- **Misprint** in Abate1989-1-2 at the proof of Theorem 1.2.11, printed page 47: the source says `g(0)` lies in the two open horocycles of radii `β_g(±1)`; it should be their closures, since `0` is on the boundary of `E(±1, 1)`; affects the proof.

## For the human reviewers

- **Licence.** `HasNontangentialLimit` in `TauCetiRoadmap/DiscSelfMapsAndDenjoyWolff/Suggested.lean` line 40 shares its name with `CKMA.HasNontangentialLimit` of lean-CKMA (README line 526–531, which gives Apache-2.0 and says the definition differs); that repository was not opened.
- **Licence.** README line 532–533 records that atlas-lean's licence restricts use for machine-learning development; the README says nothing is taken from it; not checked here.
