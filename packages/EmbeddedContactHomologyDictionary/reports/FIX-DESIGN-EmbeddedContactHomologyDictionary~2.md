# FIX-DESIGN-EmbeddedContactHomologyDictionary~2

The review raised one finding (F01, P2), seven small corrections and two format notes. All of them hold, and all are applied.
This is a design: there is no `Suggested.lean`, so no Lean file was elaborated and no `#check` scratch was run.
The files changed are `packages/EmbeddedContactHomologyDictionary/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

1.4 defines positively transverse loops (`λ(K̇) > 0`), including Reeb orbits and `d·γ₀`.
`T(K)` (2.1), braids (2.2), admissible representatives (2.3), `c_τ` (3.1) and `Q_τ` (3.2) are stated for weighted links of such loops.
3.1 and 3.2 gain additivity and reversal (Hut02, proof of Proposition 1.6(b)), giving the twisted identity of 3.3, which gains a Check with `γ₀` off the orbits.

## C01 (small correction) — applied

The 3.4 Check and the Layer 3 Examples now place the exceptional sphere in the blow-up of `ℂP²` at a point.
They also add that no class of `ℂP²` has square `−1`, since its intersection form is `(1)`. The plan test `exceptional` is updated to match.

## C02 (small correction) — applied

The 8.2 bullet now reads "For a monotone `(φ, Γ)`, the value `c_σ` … (CGHS §3.3, observations 1–2, for `Σ = S²`, where every class is monotone)". The plan api `pfhSpectralInvariant_mem` is updated to match.

## C03 (small correction) — applied

The Tau Ceti contract now gives the full paths: `TauCeti/Geometry/Symplectic/Manifold/TwoForm.lean` for `TauCeti.SmoothTwoForm.Tames` (line 346) and `TauCeti/Geometry/Symplectic/Manifold/JHolomorphic.lean` for `TauCeti.IsPseudoholomorphic` (line 109). Both were checked at the pin.
Pattern sweep: every other file path in that contract exists at the pin.

## C04 (small correction) — applied

The 5.3 bullet "generic `J` is regular (HS05 §2; LT12 §1.1)" now states what each source gives:
- LT12 gives a residual set in its class (1.6), which preserves `V` only along the orbits, and notes that admissible `J` may fall outside it (LT12 line 300).
- HS05 needs `d`-regularity.
- CGHS footnote 14 drops local linearity.

## C05 (small correction) — applied

The first option was taken: the citations now name the local notions.
- 4.1's *Needs* cites §4.6b for a somewhere injective point and §4.6e for the local intersection multiplicities that weight `δ(C)`.
- 4.1 now defines `δ(C)` (Hut09, Proposition 4.9).
- The Summary, Scope and HeegaardFloer contract are reworded the same way, and the stray "(4.1, 4.2)" became "(4.1)".

## C06 (small correction) — applied

AlgebraicTopology §6.5 is dropped everywhere: 1.4 *Needs*, 3.2 *Needs*, the Layer 1 and Layer 3 Dependencies, the Scope, the supplier contract, and plan prerequisites and suppliers. §6.4 is cited for Poincaré duality, from which the Conventions define `A · Γ`.

## C07 (small correction) — applied

The Conventions gain the sentence "DGFloer grades its Layer 7.C by `μ = −CZ_HF` (its Conventions, Floer grading), which is `+1` on that path, the ECH sign." This was checked against DGFloer on main (README line 159–163).

## N01 (format note) — applied

"No roadmap on main or in an open pull request consumes these sections" became "No other roadmap consumes these sections."

## N02 (format note) — applied

The Monotonicity convention now says that LT12, Definition 1.1, writes `[w_f] = −λ c_Γ` with real `λ ≠ 0` (positive monotone when `λ > 0`), and that (6.4) with (6.6) uses `κ`. LT12's factor is `−ρ`.
Checked at LT12 line 97–104 and line 3106.

## Evidence and pattern sweep for F01

- Hut09 §3.3 (Hut09 line 579–583) treats transversal links with a framing, meaning a homotopy class of symplectic trivializations of ξ along the link.
- Hut02's proof of Proposition 1.6(b) (Hut02 line 537–543) adds `c₁` and `Q` across a common end.
- CGHS (22) (CGHS line 1171–1192) takes `γ₀` to be any section, so the reference cycle need not be an orbit.
- The same pattern is repaired in the Conventions (Trivializations), in 5.1 (the reference cycle is a weighted link), in 5.3 (`γ₀` is positively transverse and need not be a Reeb orbit) and in the Scope.
- The other uses of the twisted grading (4.2 twisted currents and the 8.2 reference shift) now rest on 3.1–3.3 as generalized, so they need no change.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4 positively transverse | Reeb orbit; `γ₀` on `Y_φ`; reversed orbit | `λ(γ̇) = T·λ(R) = T > 0`; `dt(γ̇₀) > 0`; reversed `λ(γ̇) = −T < 0` | orbits and `γ₀` qualify; the reversed orbit is excluded | new definition |
| 1.4 orientation of ξ along K | `K̇ = aR + v`, `a > 0` | `det(K̇, e₁, e₂) = a·det(R, e₁, e₂) > 0` | normal orientation is that of ω on ξ | stated |
| 3.1 additivity | `∂E(1, √2)`, `γ₁γ₂ → γ₂ → ∅` | `c(γ₁γ₂, ∅) = 2`, `c(γ₂, ∅) = 1`, so `c(γ₁γ₂, γ₂) = 1` | consistent with the index below | new bullet |
| 3.2 additivity | same chain | `Q(γ₁γ₂, ∅) = 2`, `Q(γ₂, ∅) = 0`, so `Q(γ₁γ₂, γ₂) = 2`; `I = 1 + 2 + 4 − 3 = 4 = 8 − 4` | agrees with the 4.2 Check (excess `2`) | new bullet |
| 3.2 reversal | `Z` from `γ₁γ₂` to `∅` | `c(−Z) = −2`, `Q(−Z) = −2`, `I(∅, γ₁γ₂, −Z) = −2 − 2 − 4 = −8` | `= −I(Z)` | new bullet |
| 3.3 twisted, `τ` over `α` | one unit at `m = 1, 2` | `1 + 1 − 2 = 0`; `2 + 4 − 6 = 0` | independent | stated |
| 3.3 twisted, `τ₀` over `ρ` | weight `d = 1, 2` | changes `−(d² + d) = −2, −6` | depends on `τ₀` by even shifts | stated (CGHS §3.3) |
| 3.3 twisted, `ρ = ∅` | `Γ = 0` | `I(α, Z) = I(α, ∅, Z)` | agrees with the absolute grading | none |
| 3.3 Check, `γ₀` off the orbits | rotation by `2πθ`, `0 < θ < 1`, `d = 1` | `CZ(γ₊) = 2⌊θ⌋ + 1 = 1`, `CZ(γ₋) = 2⌊−θ⌋ + 1 = −1`; `c = Q = 0` on annuli; `I = 1, −1`, difference `2 = 0 + 0 + 1 + 1` | identity holds; both odd (CGHS (24)) | new Check |
| 8.2 shift on that instance | `Z ↦ Z + [S²]` | `c` `+2`, `Q` `+2d = 2`, total `4` | agrees with the 8.2 Check | none |
| 3.4 (C01) | blow-up of `ℂP²`; `ℂP²` | `⟨c₁, E⟩ = 0 − E·E = 1`, `I = 1 − 1 = 0`; `(aH)² = a² ≥ 0` | `−1` is impossible in `ℂP²` | Check reworded |
| 8.2 attainment (C02) | genus 2, `d = 1`; `S²` | `⟨c(Γ), [Σ]⟩ = 0` while `∫_Σ ω = A`: actions `A(α, Z) + kA`, `k ∈ ℤ`, in one grading; `S²`: `ρ = A/(2 + 2d)` | finiteness fails without monotonicity | hypothesis added |
| 5.3 regular `J` (C04) | LT12 (1.6) vs (3′); HS05 `d`-regular | LT12 asks `JV = V` only on the orbits; HS05 asks local linearity | the bare "generic `J`" claim was over-stated | bullet rewritten |
| 4.1 `δ(C)` (C05) | ellipsoid plane; one transverse double point | `1 = 1 + 0 + 0 − 0` (`δ = 0`); `δ = 1` | matches Hut09, Proposition 4.9 | stated |
| Conventions (C07) | `exp(εtJ₀)` | `CZ_HF = −1`, so `μ = +1 = CZ_ECH` | agrees | sentence added |
| Monotonicity (N02) | `S²`, `d ≥ 0` | `ρ = A/(2 + 2d) > 0`, LT12 `λ = −ρ < 0`: negative monotone, `d > g − 1 = −1` (LT12 line 676–679) | agrees | wording |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | AlgebraicTopology §2.1 | yes, "Relative chain quotients" | yes | relative homology of pairs |
| 1.4, 3.2 | AlgebraicTopology §6.4 | yes, "Poincaré–Lefschetz duality" | yes | the cap with a fundamental class is bijective; the pairing is defined from it here |
| 4.1 | HeegaardFloer §4.6b (F2.6b) | yes | yes, the local notion | somewhere injectivity; its sphere factorization is not used |
| 4.1 | HeegaardFloer §4.6e (F2.6e) | yes | yes | positive local intersection multiplicities and the perturbation to an immersion |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes | yes | unchanged |
| 5.3 | MorseNovikov §1.1 | yes, "Completion coefficients and convolution" | yes | unchanged |
| Conventions | DGFloer Conventions (Floer grading) | yes | compared only | `μ = −CZ_HF` in Layer 7.C |
| Conventions | HeegaardFloer §3.4, SymplecticFieldTheory §1.1 | yes | compared only | unchanged |

## Checks run

- Dependency check, run after the last edit:
  ```
  candidate: EmbeddedContactHomologyDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
  depcheck: 28 roadmaps, 113 edges, 0 problem(s)
  ```
  There is no UPWARD and no CYCLE line. The unedited head gives the same counts; the review's 27 roadmaps reflects the corpus at that time.
- `roadmaps resolve` reports no cross-roadmap citation and no Lean name that is found nowhere. Mathlib and Tau Ceti names were checked by hand at the pin (C03).
- `plan.json` passes `validate_plan` (`[]`) and keeps its `indent=1` format. It mirrors the README: new hypotheses for 1.4–3.3; api `relativeChern_add` and `relativeIntersection_add`; test `reference_off_orbits`; §6.5 is dropped.
- No source was fetched; every locator was read in the cached extractions. `sources.toml` gains locators: Hut09 §3.3; Hut02 §3.3 and Proposition 1.6(b); LT12 (1.6) and §2.2; CGHS footnote 14.

## For the maintainer

- No gate failures were listed, no names that other roadmaps cite changed, and there are no supplier additions or gaps.
- Ownership: the extension to transverse links concerns this roadmap's own objects, and a search of main and the open heads finds no other owner of ECH relative classes or pairings.
- The review's question about LT12 numbering is not a finding. The README already cites LT12 Corollary 1.3 (arXiv v3) and records that CGHS cites it as Corollary 1.1. Only the arXiv versions were readable.
- 5.3 still defines PFC for admissible PFH-regular `J`. The cited existence results produce regular `J` in wider classes, except CGHS on `S²`. The rewritten bullet now says so rather than claiming it.
