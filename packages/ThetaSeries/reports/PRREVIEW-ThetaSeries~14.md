# Review of ThetaSeries (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `c50442c`. The one changed passage, the LatticePackingsAndPerfectForms entry of *Downstream consumers*, names exactly the twenty sections that LatticePackingsAndPerfectForms §§5.8–5.10 cite: their *Needs:* lines, their Dependencies rows and the lettered ids in their text all give the same set. Each of those sections states what the citing section uses, and applies to `stdLattice A` because that is a full lattice in the sense of Convention 1. Accepted with no finding; three small corrections and one format note, all on untouched text and none blocking. The most useful of them for a follow-up pull request is C02: the pinned Tau Ceti now proves the Layer 6–8 headline theorems that `Suggested.lean` still states with `sorry`. Nothing is left for a human beyond the books the README cites, none of which the changed text uses.

## C01 — Untouched text: the *In Tau Ceti:* line of §4.4 names a declaration that is not at the pin

A reader looking for the `S²` consistency law finds nothing under the name given. The *In Tau Ceti:* line of §4.4 (README line 899) names `ZLattice.thetaSeries_slash_S_slash_S`, which occurs nowhere in the pinned Tau Ceti. The declaration that proves `Θ_L ∣[k] S² = (-1)^k Θ_L` is `ZLattice.thetaSeries_slash_S_mul_S` (TauCeti/NumberTheory/ModularForms/ThetaSeries/Inversion.lean), whose statement is `thetaSeries L ∣[k] (S * S) = (-1)^k • thetaSeries L`. Replacing the name would repair the line.

## C02 — Untouched text: the pinned Tau Ceti proves the Layer 6–8 headline theorems that `Suggested.lean` still states with `sorry`

An implementer would take ten proved theorems for open targets. The README (line 111) and the module docstring of `Suggested.lean` both say that the file states only the headline theorems the pin does not prove. At this pin, which is also `main`'s, Tau Ceti proves all of them:

- §6.2: `ZLattice.IsEven.gaussSum_eq_mul_dualGaussSum` (ThetaSeries/Reciprocity.lean). Its constant is `(covolume L)⁻¹`, which is `(√|L^∨/L|)⁻¹` by `ZLattice.IsIntegral.inv_covolume_eq_inv_sqrt_card_discriminantGroup`.
- §6.3: `ZLattice.IsEven.sum_discriminantQuadraticChar` (ThetaSeries/Milgram.lean).
- §6.5: `ZLattice.IsEven.gaussSum_eq_sqrt_card_mul_jacobiSym` (ThetaSeries/GaussSum.lean), with the same hypotheses.
- §6.6: `ZLattice.IsEven.conductor_kroneckerChar_signedDiscr_dvd_level` (ThetaSeries/GaussSum.lean). The nebentypus itself is `ZLattice.IsEven.nebentypus` (ThetaSeries/Nebentypus.lean), so the `def nebentypus` of `Suggested.lean` is a second copy of it.
- §7.3: `ZLattice.IsEven.thetaSeries_slash_of_mem_Gamma0` (ThetaSeries/GeneralLevel.lean).
- §7.4: `ZLattice.thetaFormOfLevel` with `ZLattice.coe_thetaFormOfLevel` and `ZLattice.thetaFormOfLevel_mem_modFormCharSpace` (ThetaSeries/GeneralLevel.lean).
- §7.5: `ZLattice.IsEven.thetaCoset_slash_of_mem_Gamma`, stated word for word as in `Suggested.lean`, and `ZLattice.thetaCosetForm` with `ZLattice.coe_thetaCosetForm` (ThetaSeries/PrincipalCongruence.lean).
- §8.6: `TauCeti.IntegralLattice.representationNumber_typeARootLattice_two_mul` (ThetaSeries/A2.lean) and `TauCeti.IntegralLattice.representationNumber_checkerboardLattice_four_two_mul` (ThetaSeries/D4.lean). These are stated on the rational lattice and are read on the real model through `TauCeti.IntegralLattice.representationNumber_realModel` (§2.4).

The repair follows the roadmap's own practice. Name these declarations on *In Tau Ceti:* lines in §§6.2, 6.3, 6.5, 6.6, 7.3, 7.4, 7.5 and 8.6, keeping every statement. Drop the restatements, including the local `nebentypus`, from `Suggested.lean`, and have its docstring say that every headline is proved at the pin. Then change the sentence at line 111 to match.

## C03 — Untouched text: the LatticePackingsAndPerfectForms entry of *Downstream consumers* does not list all the sections that roadmap uses

The entry (line 1705) now lists sections, so a reader takes it as complete. It leaves out LatticePackingsAndPerfectForms' older uses:

- §§2.1, 2.4 and 2.7, through its 0.4–0.5 (TS 2A, 2D, 2G);
- Layer 5, through its 5.6;
- §8.2, through its 5.7 (TS 8B).

These uses are on `main` and were not added by this pull request. One clause in the entry would cover them, for example "…, its forms dictionary (its §§0.4–0.5) §§2.1, 2.4, 2.7, and its Venkov layer (its §§5.6–5.7) Layer 5 and §8.2".

## N01 — Untouched text: *Scope and ownership* lists theta series with spherical coefficients as not a target, without naming their owner

At line 1816 they are "not targets of this roadmap", but no owner is named. The changed entry calls the same objects "harmonic coefficients" and places them in LatticePackingsAndPerfectForms §§5.8–5.10. The scope paragraph could name LatticePackingsAndPerfectForms §§5.6, 5.8–5.10 as the owner (and SiegelModularForms §5.3 for higher genus) and use the same term as the entry.

## Previous findings

The previous review read the head of another pull request, one that adds a Layer 9 to this roadmap. It had no finding. Its two format notes (N01, the unnumbered targets of the Layer 9 Setting; N02, the *Needs:* line of §9.2) concern Layer 9, which neither this head nor `main` contains (the README has Layers 1–8), so they do not apply here.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|
| Changed entry: the TS sections LatticePackings §§5.8–5.10 consume | the three *Needs:* lines; the Dependencies rows; the lettered ids in the text | 5.8 {2.1, 2.5, 2.7, 3.1, 3.3}; 5.9 {1.1, 2.3, 4.1–4.3}; 5.10 {2.4, 6.1, 6.3, 6.5, 6.6, 7.1–7.5}: union of 20 = the entry's 20 | true | none |
| Changed entry: "coordinate lattice of a positive definite Gram matrix" | `A = [[2,1],[1,2]]` | `stdLattice A = ℤ²` in `FormSpace A` is a full lattice (Convention 1); even; `det 3`, covolume `√3`; `3A⁻¹ = [[2,−1],[−1,2]]`, so level `3` | true | none |
| §2.1 (sample; cited) | `A = [2]`, so `√2 ℤ` | `‖1‖² = 2` (even); dual `A⁻¹ℤ = ½ℤ` in coordinates, which is `(1/√2)ℤ` in norm; `≠ L`, so not unimodular | true | none |
| §2.3 (sample; cited) | `√2 ℤ²` (`A = 2I₂`) | `det Gram = 4`; covolume `2`; `[L^∨ : L] = 2² = 4`; the covolume is not the determinant | true | none |
| §3.1 (sample; cited) | `‖v‖² = 2`, `τ = i` | `|exp(πi·2·i)| = 0.0018674427 = e^{−2π}` | true | none |
| §4.2 (cited) | `ℤ²`, `τ = i` | `Θ(−1/i) = 1.1803405990`; `(−i)·i·Θ(i) = 1.1803405990` | true | none |
| §4.3 (sample; cited) | `ℤ²`, `v = (0.3, 0.1)`, `τ = 0.13 + 0.71i` | LHS `0.7788669323 − 0.1175934350i`; RHS `(−i)τ ∑ e(⟪v,m⟫) e^{πi‖m‖²τ}` equal to 10 digits | true | none |
| §4.1 (cited) | `A₂`, `γ = A⁻¹e₁` (`A[γ] = 2/3`) | `θ_γ(τ+1) = −0.4924531 + 0.4740015i = e(1/3) θ_γ(τ)` | true | none |
| §7.1 (sample; cited) | `!![−2,−3;3,4] ∈ Γ(3)` | `T³M = !![7,9;3,4] ∈ Γ(3)`; `TM = !![1,1;3,4]` has `b = 1 ≢ 0 (mod 3)`, so it is not in `Γ(3)` | true | none |
| §7.2 (sample; cited) | `A = S` (`a = d = 0`, `c = 1`) | `G(0,1;m) = 1` (one class); `((cτ+d)/(ic))^k = (τ/i)^k`; the right side is §4.2 | true | none |
| §7.3 headline (cited) | `A₂`, `M = !![2,1;3,2] ∈ Γ₀(3)`, `τ = 0.13 + 0.71i` | `Θ(Mτ) = −2.3957474 − 2.3517827i`; `(−3/2)(3τ+2)Θ(τ)` with `(−3/2) = −1`: the same value | true | none |
| §7.5 headline (cited) | `A₂`, `γ` as above; `!![1,0;3,1]`, `!![−2,−3;3,4]`, `!![7,9;3,4]` | `θ_γ(Mτ) = (cτ+d)θ_γ(τ)`: `0.5092621 + 1.6621938i` on both sides; `2.4794339 + 2.2306222i` on both sides (twice) | true | none |
| §6.5 headline (cited) | `√2 ℤ²`: `G(1,4)`, `G(3,4)`, `G(3,12)` | `8i = 4·2·i·1`; `−8i = 4·2·i·(−1)`; `G(3,12) = 72i` against the formula's `−24i` (`gcd = 3`, excluded) | true | none |
| §7.5 `Suggested.lean` against the pin (C02) | binders compared | `ZLattice.IsEven.thetaCoset_slash_of_mem_Gamma`: the same `hL`, `hk`, `γ ∈ dual L`, `A ∈ Γ(level L)` and conclusion | proved at the pin | C02 |
| §4.4 *In Tau Ceti:* (C01) | name lookup at the pin | `thetaSeries_slash_S_slash_S`: 0 hits; `thetaSeries_slash_S_mul_S`: `Θ ∣[k] (S*S) = (−1)^k • Θ` | name wrong | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, LatticePackings entry | LatticePackingsAndPerfectForms §5.8 | yes, at this head | yes: its *Needs:* cites ThetaSeries §§2.1, 2.5, 2.7, 3.1, 3.3 | a consumer, added by this pull request |
| Downstream consumers, LatticePackings entry | LatticePackingsAndPerfectForms §5.9 | yes, at this head | yes: ThetaSeries §§1.1, 2.3, 4.1, 4.2, 4.3 | a consumer, added by this pull request |
| Downstream consumers, LatticePackings entry | LatticePackingsAndPerfectForms §5.10 | yes, at this head | yes: ThetaSeries §§2.4, 6.1, 6.3, 6.5, 6.6, 7.1–7.5 | a consumer, added by this pull request |

- **Change read.** One hunk of the README (*Downstream consumers*). No heading, layer, item or Lean declaration is added, removed or renumbered (8 layers at the merge base and at the head). `Suggested.lean` is identical to `main`. No file outside the folders the pull request owns differs from `main`.
- **Seeded sample.** Six of its fifteen targets (§§2.1, 2.3, 3.1, 4.3, 7.1, 7.2) are cited by the changed entry. Each was checked against what LatticePackings §§5.8–5.10 use, with the values above. None carries a source locator. The other nine lie in untouched text the change does not affect. No locator is flagged as unverified. Source locators checked against a text: 0.
- **Library declarations opened at the pin (Tau Ceti, 13).**
  - ThetaSeries/Reciprocity.lean:188 `gaussSum_eq_mul_dualGaussSum`
  - ThetaSeries/Milgram.lean:67 `sum_discriminantQuadraticChar`
  - ThetaSeries/GaussSum.lean:59 `gaussSum_eq_sqrt_card_mul_jacobiSym`, :151 `conductor_kroneckerChar_signedDiscr_dvd_level`
  - ThetaSeries/Nebentypus.lean:76 `nebentypus`
  - ThetaSeries/GeneralLevel.lean:93 `thetaSeries_slash_of_mem_Gamma0`, :151 `coe_thetaFormOfLevel`, :156 `thetaFormOfLevel_mem_modFormCharSpace`
  - ThetaSeries/PrincipalCongruence.lean:57 `thetaCoset_slash_of_mem_Gamma`, `thetaCosetForm`
  - ThetaSeries/A2.lean:262 and ThetaSeries/D4.lean:145, the two counts
  - ThetaSeries/Inversion.lean:139 `thetaSeries_slash_S_mul_S`
- **Cross-roadmap citations resolved.** 3 (LatticePackingsAndPerfectForms §§5.8–5.10 at this head), and the 20 ThetaSeries sections they cite back. LatticePackings' build guide lists the same 20.
- **Dependency check.** `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`: no UPWARD or CYCLE line. The change adds no supplier.
- **Automatic checks and elaboration.** Every automatic check passed; the one note is the bare `import Mathlib`. `lake env lean` on `Suggested.lean` gives 10 `sorry` warnings and nothing else. A `#check @name` file covering all 11 declarations elaborates, and each type carries its binders explicitly; no type changed.
- **Description.** Read against the head. Its sentence on ThetaSeries ("ThetaSeries' Downstream consumers entry lists the sections §§5.8–5.10 cite; nothing else in ThetaSeries changes") is true.

Overlap check: read HalfIntegralWeightModularForms, LatticePackingsAndPerfectForms and OrthogonalTamagawaAndLatticeMass (on main and at their open heads) and IntegralLattices (open); the change adds no object, so it shares none. The nearest object, theta series with harmonic coefficients, is owned by LatticePackingsAndPerfectForms (§§5.6, 5.8–5.10), and SiegelModularForms §5.3 has them in genus `g`. Two other open pull requests change this folder: one leaves its README as on main; the other adds a Layer 9 (Hermitian theta series) in hunks that do not touch the changed Downstream consumers entry, and conflicts with this pull request only in ArakelovGeometryAndAbelianHeights. No cited id is dropped, and this pull request drops none.

Source independence: changed passages only; 1 passage compared with 0 sources. The changed entry cites no source and shares no wording with one: it repeats LatticePackingsAndPerfectForms' own *Needs:* lines. Largest share of the README's locators: Schoeneberg, 10 mentions of the body's 28, all in untouched text. Contents not compared again (no layer added, removed or reordered).

Research link: Layers 6–7 are the Hecke–Schoeneberg theory (Schoeneberg 1974, Ch. IX; Ebeling 2013, Ch. 3; Ogg 1969, Ch. VI). LatticePackingsAndPerfectForms §5.10 extends it to harmonic coefficients for GrossZagierAndArithmeticHeightsPartII §12.5, the Borcherds-product divisor on unitary Shimura varieties. This rests on the README's references and LatticePackings' Downstream consumers.

## Not verifiable

- The description after its "Citations in other roadmaps" list: the copy read was cut off there. Its sentence on ThetaSeries comes before the cut and was read.
- The README's sources (Ebeling, Schoeneberg, Ogg, Serre, Conway–Sloane, Milnor–Husemoller, Iwaniec, Miyake): publisher books, none read. The changed text cites none of them.

## Source issues

- none

## For the human reviewers

- Not tested: none of the README's sources was read. Schoeneberg (Grundlehren 203), the work with the largest share of the locators, is a Springer book, and its contents were not compared. The change adds no layer and cites no source.
