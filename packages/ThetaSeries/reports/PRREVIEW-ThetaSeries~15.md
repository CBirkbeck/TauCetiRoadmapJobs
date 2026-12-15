# Review of ThetaSeries (pull request #6292 at 1393351)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `c50442c`. The one changed passage, the LatticePackingsAndPerfectForms entry of *Downstream consumers*, was checked against LatticePackingsAndPerfectForms §§5.8–5.10 at this head: the twenty ThetaSeries sections it names are exactly the union of the three *Needs:* lines there, each exists and states what is used of it, and the statements cited were recomputed on `A₂`, `ℤ²` and `√2 ℤ²`. Accepted with no finding; three small corrections and one format note, all on untouched text and none blocking. Nothing is left for a human beyond the books the README cites, which were not read and which the changed text does not use.

## C01 — Untouched text: the *In Tau Ceti:* line of §4.4 names a declaration that is not at the pin

A reader looking for the `S²` consistency law finds nothing under the name given. The *In Tau Ceti:* line of §4.4 (README line 899) names `ZLattice.thetaSeries_slash_S_slash_S`, which occurs nowhere in the pinned Tau Ceti. The declaration that proves `Θ_L ∣[k] S² = (-1)^k Θ_L` is `ZLattice.thetaSeries_slash_S_mul_S` (TauCeti/NumberTheory/ModularForms/ThetaSeries/Inversion.lean). Replacing the name would repair the line.

## C02 — Untouched text: the pinned Tau Ceti proves the Layer 6–8 headline theorems that `Suggested.lean` still states with `sorry`

An implementer would take ten proved theorems for open targets. The README (line 111) and the module docstring of `Suggested.lean` say that the file states the headline theorems the pin does not prove. At this pin Tau Ceti has, under TauCeti/NumberTheory/ModularForms/ThetaSeries/:

- §6.2: `ZLattice.IsEven.gaussSum_eq_mul_dualGaussSum` (Reciprocity.lean);
- §6.3: `ZLattice.IsEven.sum_discriminantQuadraticChar` (Milgram.lean);
- §6.5: `ZLattice.IsEven.gaussSum_eq_sqrt_card_mul_jacobiSym` (GaussSum.lean);
- §6.6: `ZLattice.IsEven.conductor_kroneckerChar_signedDiscr_dvd_level` (GaussSum.lean) and `ZLattice.IsEven.nebentypus` (Nebentypus.lean), of which the `def nebentypus` of `Suggested.lean` is a second copy;
- §7.3: `ZLattice.IsEven.thetaSeries_slash_of_mem_Gamma0` (GeneralLevel.lean);
- §7.4: `ZLattice.thetaFormOfLevel`, `ZLattice.coe_thetaFormOfLevel`, `ZLattice.thetaFormOfLevel_mem_modFormCharSpace` (GeneralLevel.lean);
- §7.5: `ZLattice.IsEven.thetaCoset_slash_of_mem_Gamma`, with the binders and conclusion of the `Suggested.lean` statement, and `ZLattice.thetaCosetForm`, `ZLattice.coe_thetaCosetForm` (PrincipalCongruence.lean);
- §8.6: `TauCeti.IntegralLattice.representationNumber_typeARootLattice_two_mul` (A2.lean) and `TauCeti.IntegralLattice.representationNumber_checkerboardLattice_four_two_mul` (D4.lean), on the rational lattice.

The repair follows the roadmap's own practice: name these on *In Tau Ceti:* lines in §§6.2, 6.3, 6.5, 6.6, 7.3, 7.4, 7.5 and 8.6, keeping every statement; drop the restatements (and the local `nebentypus`) from `Suggested.lean`; and change the sentence at line 111 and the docstring to match.

## C03 — Untouched text: the LatticePackingsAndPerfectForms entry of *Downstream consumers* leaves out that roadmap's older uses

The entry (line 1705) now lists sections for §§5.8–5.10, so a reader may take the whole entry as complete. Its first clause, as on `main`, names only Layer 1 and Layer 7. LatticePackingsAndPerfectForms also uses §§2.1, 2.4 and 2.7 in its §§0.4–0.5 (their *Needs:* lines cite 2A, 2D, 2G), Layer 5 in its §5.6, and §8.2 (its supplier contract lists 8B, `r_{E₈}(2) = 240`). One clause would cover them, for example "its forms dictionary (its §§0.4–0.5) consumes §§2.1, 2.4, 2.7, and its §5.6 and Scope consume Layer 5 and §8.2".

## N01 — Untouched text: *Scope and ownership* lists theta series with spherical coefficients as not a target, without naming their owner

At line 1816 they are "not targets of this roadmap" and no owner is named, while the changed entry calls the same objects theta series "with harmonic coefficients" and places them in LatticePackingsAndPerfectForms §§5.8–5.10. The scope paragraph could name LatticePackingsAndPerfectForms §§5.6, 5.8–5.10 and use the same term.

## Previous findings

The previous review, of an earlier head with the same text of this folder, had no finding. Its three small corrections and one format note concern untouched text, which this head leaves as it was; they are C01–C03 and N01 above, checked again at this head.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|
| Changed entry: sections that LatticePackings §§5.8–5.10 consume | the three *Needs:* lines; the Dependencies rows (lettered ids) | 5.8 {2.1, 2.5, 2.7, 3.1, 3.3}; 5.9 {1.1, 2.3, 4.1–4.3}; 5.10 {2.4, 6.1, 6.3, 6.5, 6.6, 7.1–7.5}; union 20 = entry's 20 | true | none |
| Changed entry: "coordinate lattice of a positive definite Gram matrix" | `A = [[2,1],[1,2]]` | `ℤ²` with form `A`: full lattice, even, `det 3`, `3A⁻¹ = [[2,−1],[−1,2]]` integral with even diagonal, level 3 | true | none |
| §1.1 (sample; cited) | `ℤ`, Gaussian `e^{−πt x²}`, `t = 2` | `∑ e^{−2πn²} = 1.0037348855`; `t^{−1/2} ∑ e^{−πn²/2} = 1.0037348855` | true | none |
| §2.1, §2.5 (sample; cited) | `A₂` | norms `2x²+2xy+2y²` even; dual `A⁻¹ℤ²`, `A[A⁻¹e₁] = 2/3`; level 3 (above) | true | none |
| §3.1 (sample; cited) | `‖v‖² = 2`, `τ = i` | `|exp(πi·2·i)| = 0.0018674427 = e^{−2π}` | true | none |
| §4.1 (cited) | `A₂`, `γ = A⁻¹e₁`, `τ = 0.13+0.71i` | `θ_γ(τ+1) = −0.4924531+0.4740015i`; `e(1/3)θ_γ(τ)` the same | true | none |
| §4.2 (cited) | `ℤ²`, `τ = i` | `Θ(−1/i) = 1.1803405990`; `(−i)·i·Θ(i) = 1.1803405990` | true | none |
| §4.3 (cited) | `ℤ²`, `v = (0.3, 0.1)`, `τ = 0.13+0.71i` | both sides `0.7788669323 − 0.1175934350i` | true | none |
| §6.3 (sample; cited) | `A₂` discriminant group | `1 + 2e(1/3) = 1.7320508i`; `√3·e(2/8) = 1.7320508i` | true | none |
| §6.5 (sample; cited) | `√2 ℤ²`: `G(1,4)`, `G(3,4)`, `G(3,12)` | `8i = 4·2·i·(−4/1)`; `−8i = 4·2·i·(−4/3)`; `G(3,12) = 72i` with `gcd(3,12) = 3`, excluded by the hypothesis | true | none |
| §7.1 (sample; cited) | `M = !![−2,−3;3,4] ∈ Γ(3)` | `T³M = !![7,9;3,4]`, `a = 7` odd and positive, still in `Γ(3)` | true | none |
| §7.3, §7.4 (sample; headline; cited) | `A₂`, `!![2,1;3,2] ∈ Γ₀(3)`, `τ = 0.13+0.71i` | `Θ(Mτ) = −2.3957474 − 2.3517827i`; `(−3/2)(3τ+2)Θ(τ)`, `(−3/2) = −1`: the same | true | none |
| §7.5 (headline; cited) | `A₂`, `γ` as above; `!![1,0;3,1]`, `!![−2,−3;3,4]`, `!![7,9;3,4]` | `0.5092621+1.6621938i` both sides; `2.4794339+2.2306222i` both sides (twice) | true | none |
| §4.4 *In Tau Ceti:* (C01) | name lookup at the pin | `thetaSeries_slash_S_slash_S`: 0 hits; `thetaSeries_slash_S_mul_S` at Inversion.lean | name wrong | C01 |
| §7.5 `Suggested.lean` against the pin (C02) | binders compared | pinned `IsEven.thetaCoset_slash_of_mem_Gamma`: same `hL`, `hk`, `γ ∈ dual L`, `A ∈ Γ(level L)`, same conclusion | proved at the pin | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, LatticePackings entry | LatticePackingsAndPerfectForms §5.8 | yes, at this head | yes: its *Needs:* cites ThetaSeries §§2.1, 2.5, 2.7, 3.1, 3.3 | a consumer; section added by this pull request |
| Downstream consumers, LatticePackings entry | LatticePackingsAndPerfectForms §5.9 | yes, at this head | yes: ThetaSeries §§1.1, 2.3, 4.1, 4.2, 4.3 | a consumer; section added by this pull request |
| Downstream consumers, LatticePackings entry | LatticePackingsAndPerfectForms §5.10 | yes, at this head | yes: ThetaSeries §§2.4, 6.1, 6.3, 6.5, 6.6, 7.1–7.5 | a consumer; section added by this pull request |

- **Change read.** One hunk of the README (*Downstream consumers*); no heading, layer, item or Lean declaration added, removed or renumbered (8 layers at the merge base and at the head); `Suggested.lean` is `main`'s. No file outside the folders the pull request owns differs from `main`.
- **Seeded sample.** Eight of the fifteen targets (§§1.1, 2.1, 2.5, 3.1, 6.3, 6.5, 7.1, 7.4) are cited by the changed entry and have rows above; the other seven (§§1.3, 1.4, 2.2, 2.9, 6.4, 8.3, 8.6) lie in untouched text the change does not affect. No locator is flagged as unverified. Source locators checked against a text: 0 (chapter-level citations of books, see *Not verifiable*).
- **Library declarations opened at the pin (Tau Ceti, 14).** Reciprocity.lean `gaussSum_eq_mul_dualGaussSum`; Milgram.lean `sum_discriminantQuadraticChar`; GaussSum.lean `gaussSum_eq_sqrt_card_mul_jacobiSym`, `conductor_kroneckerChar_signedDiscr_dvd_level`; Nebentypus.lean `nebentypus`; GeneralLevel.lean `thetaSeries_slash_of_mem_Gamma0`, `thetaFormOfLevel`, `coe_thetaFormOfLevel`, `thetaFormOfLevel_mem_modFormCharSpace`; PrincipalCongruence.lean `thetaCoset_slash_of_mem_Gamma`, `thetaCosetForm`, `coe_thetaCosetForm`; A2.lean and D4.lean, the two counts; Inversion.lean `thetaSeries_slash_S_mul_S`.
- **Cross-roadmap citations resolved.** 3 (LatticePackingsAndPerfectForms §§5.8–5.10 at this head) and the 20 ThetaSeries sections they cite back; LatticePackings' Ordering paragraph and supplier contract list the same 20.
- **Dependency check.** `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`: no UPWARD or CYCLE line. The change adds no supplier.
- **Automatic checks and elaboration.** Every automatic check passed; the one note is the bare `import Mathlib`. `lake env lean` on `Suggested.lean` gives 10 `sorry` warnings and nothing else. The elaborated types of the 11 declarations (unchanged from `main`) carry their binders explicitly; none lost a section binder.
- **Downstream use.** Not repeated: a review of the change, and the change alters no statement.
- **Description.** Its sentence on this folder ("ThetaSeries' Downstream consumers entry lists the sections §§5.8–5.10 cite; nothing else in ThetaSeries changes") is true at this head.

Overlap check: read HalfIntegralWeightModularForms, LatticePackingsAndPerfectForms and OrthogonalTamagawaAndLatticeMass; the change adds no object, so nothing shared. The nearest object, theta series with harmonic coefficients, is owned by LatticePackingsAndPerfectForms (§§5.6, 5.8–5.10). No cited id is dropped by an open pull request and this pull request drops none; the two other open pull requests that touch this pull request's folders do not conflict in this folder.

Source independence: changed passages only; 1 passage compared with 0 sources (the changed entry cites no source and repeats LatticePackingsAndPerfectForms' own *Needs:* lines); largest share of the README's locators Schoeneberg, in untouched text, its text not read; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 are the Hecke–Schoeneberg theory (Schoeneberg 1974, Ch. IX; Ebeling 2013, Ch. 3; Ogg 1969, Ch. VI); LatticePackingsAndPerfectForms §5.10 extends it to harmonic coefficients for the Borcherds-product divisor of GrossZagierAndArithmeticHeightsPartII §12.5. Rests on the README's references and the pull request's description.

## Not verifiable

- The README's sources (Serre, Ebeling, Ogg, Schoeneberg, Iwaniec, Milnor–Husemoller, Turaev and the others): publisher books and a journal article behind paywalls (Springer, AMS, Cambridge DOIs); no legal copy was read. The changed text cites none of them.
- The description beyond its paragraph on LatticePackingsAndPerfectForms §§5.8–5.10 concerns other folders and was read only for its sentence on this one.

## Source issues

- none

## For the human reviewers

- Not tested: none of the README's sources was read; Schoeneberg (Grundlehren 203), the work with the largest share of the locators, is a Springer book, and its contents were not compared. The change adds no layer and cites no source.
