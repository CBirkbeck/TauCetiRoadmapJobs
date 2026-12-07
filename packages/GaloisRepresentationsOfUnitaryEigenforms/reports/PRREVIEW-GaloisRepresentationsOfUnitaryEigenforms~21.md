# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 313 changed lines since `c5393aa`. The folder is the text the previous review read; what changed since is the supplier CrystallineRepresentationsAndKisinModules, which has its Layer 7 again, and the family index. Every changed passage was read again and its mathematics recomputed (the semisimplicity of the Conventions with 2.1 (f), (g) and 10.1; the tame exponent of 8.4 through Tau Ceti's Kummer character; the *In standard terms* paragraphs of 1.2, 1.5, 2.3, 5.1, 6.4, 8.3, 8.4, 9.1; the route of 10.4), and every citation of the supplier was resolved at this head. The previous review had no finding; its remark on the description is settled by this head, the other two stand. No finding: one small correction and one format note, neither blocking; one scope fact is listed for the human reviewers.

## C01 — Read literally, the new sentence in 1.2 says that a killing polynomial which equals the characteristic polynomial forces `r(s)` to be non-derogatory, which is false

The sentence (lines 206–207) says that a monic polynomial of degree `n` that kills `r(s)` "is the characteristic polynomial of `r(s)` only where `r(s)` is non-derogatory". For `r(s) = I₂` the polynomial `(X − 1)²` kills `r(s)` and is its characteristic polynomial, although `I₂` is derogatory. What is true, and what 4.1 needs, is that the killing condition determines the characteristic polynomial exactly where `r(s)` is non-derogatory: at `I₂`, `(X − 1)(X − 2)` kills it as well. "is forced to be the characteristic polynomial of `r(s)` only where …" says this.

## N01 — 8.4 reads `TauCeti.inertiaKummerCharacter` "for the local field `E_w` with algebraic closure `ℚ̄_p`", but the declaration takes values in `AlgebraicClosure K`

The declaration is `inertiaSubgroup K →* rootsOfUnity m (AlgebraicClosure K)` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`). A clause saying that the value is transported along an `E_w`-isomorphism `ℚ̄_p ≅ AlgebraicClosure E_w`, on which it does not depend (it is `σ(α)/α`), would tell an implementer what to formalise (line 1550).

## Questions for the author

- In 1.2, is there a representation satisfying the hypotheses of 4.1 at which `r(s)` is derogatory for infinitely many Frobenius data? The new sentence says non-derogatoriness "need not hold at all but finitely many places". That is clear outside those hypotheses (the trivial representation); inside them I found no instance, and the motivation for the filter rests on one.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
|---|---|---|---|---|
| Conventions: semisimple = Mathlib's notion; char 0 trace-form criterion | char `p`, trivial rank `p`; `ℚ`, `ℤ/2` by swap; `ℚ`, `U = [[1,1],[0,1]]` | trivial: complemented, `tr(1·1) = p = 0`; swap: Gram `diag(2,2)`, det 4; `U`: Gram `[[2,0],[0,0]]`, `⟨e₁⟩` uncomplemented | agrees with 2.1 (f), (g), 10.1 | none |
| 2.1 (f), any field | `x` in the radical; char 2, `n = 1` | `xa` nilpotent so `tr(xa) = 0`, `x = 0`; `tr(1) = 1 ≠ 0`, semisimple | holds | none |
| 2.1 (g), char 0 | `A ⊗ k̄ = Π M_{d_i}`, multiplicities `m_i` | `tr(xy) = Σ m_i tr(x_iy_i)`, `m_i ≥ 1` invertible; char `p` with `m_i = p`: degenerate, so char 0 needed | both directions hold | none |
| 2.1 library paragraph | the three Tau Ceti and one Mathlib declarations | `[CharZero k]` on the uniqueness and on the iff; the one-way form without it | names and hypotheses as stated | none |
| 1.2 new sentence | `r(s) = I₂` | `(X−1)²` kills and is the charpoly; `(X−1)(X−2)` kills, is not | literal reading false, intended true | C01 |
| 2.3 *In standard terms* | `n = 0`; `n = 1`, `G = ℤ/2`, `T = (1, −1)` | `n = 0`: `T = 0`; `n = 1`: `T(g)² − T(1) = 0`, `ρ` = sign | consistent with IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2 | none |
| 5.1 new sentence | theta lift of 7.3 | Hecke polynomial has character factors, base change not cuspidal; 6.4 (d) uses 5.9 off `∅` | true | none |
| 6.4, AG2.6 in rank one | `θ` of weight `a_τ = −n_τ`; cyclotomic | AG2.0: `HT_τ = {a_τ}` for `n = 1`; cyclotomic weight `−1` in §16.1, jump `−1` here | matches | none |
| 8.4 `κ_A` and presentation | `π` uniformiser, `z^m = π`, `s ∈ I_A` | `(s(z)/z)^m = s(π)/π = 1`; `e(s(z)/z) = j(s)(e(z))/e(z)` | well defined; independent of `π`, `e` | N01 |
| 8.4 `q_w`-power ambiguity | `E_w = ℚ_p`, `h = 1, 2` | `h = 1`: `m = p − 1`, `p ≡ 1`, `a` unique; `h = 2`: `a ↦ pa` mod `p² − 1` | true | none |
| 9.1 `ζ_ℓ` in every stabiliser | `ℓ ∈ {2, 3, 5, 7}`, `5040 = 2⁴·3²·5·7` | `ζζ̄ = 1`, scalar unit, central: in `gK₀g⁻¹` for all `g`; order `ℓ` | true | none |
| 10.1 (a), (b) | merge base against head | same statements; now equal to 2.1 (f), (g) | record kept | none |
| 10.3 (b) citations | supplier at this head | §3.1 (a) comparison criterion; §3.4 (h) jump `u` = weight `−u`, (i) `ℚ̄_p` coefficients; §3.5 (d), (e), (f); §3.7 (g), (h) `β = r_D` | all resolve, state what is cited | none |
| 10.4 route (b), Satake | `n = 2`, `j = 1`; general `j` | coefficient `q^{1/2}e₁`; `j(j−1)/2 + j(n−j)/2 = j(n−1)/2` | `H_{q,n}(t) = Π(X − q^{(n−1)/2}α_i)` | none |
| 10.4 route (c), weights | `n = 2`, `λ_v = (3, 1)` | `{i−1−λ_i} = {−3, 0}`; `a = −w₀λ = (−1, −3)`, `HT = {0, −3}`; other embedding `{4, 1}` | match | none |
| Headline 7.3 | head against merge base | statement unchanged; the derivation (i)–(iv) is the route of 10.4 (a)–(c), result in 10.4 (d) | consistent | none |
| Headlines 5.9, 8.2, 9.1 (b) | diff | statements untouched; added text is commentary checked above | unchanged | none |

- Source locators checked against a text: none; the change adds no literature locator, and the seeded targets it touches (6.4, 7.3, 10.2) change in roadmap citations only.
- Library declarations opened at the pins (8): Mathlib `Representation.IsSemisimpleRepresentation`, `Representation.isSemisimpleRepresentation_iff_isSemisimpleModule_asModule` (`Mathlib/RepresentationTheory/Semisimple.lean`); Tau Ceti `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/Semisimple.lean`), `TauCeti.isSemisimpleRing_of_nondegenerate_regularTraceForm`, `TauCeti.isSemisimpleRing_iff_nondegenerate_regularTraceForm` (`TauCeti/RingTheory/Semisimple/Trace/Form.lean`), `TauCeti.inertiaKummerCharacter`, `TauCeti.coe_inertiaKummerCharacter_apply`, `TauCeti.inertiaKummerCharacter_eq_of_isUniformizer` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`).
- Cross-roadmap citations resolved (22): CrystallineRepresentationsAndKisinModules §3.1 (a), §3.4 (h), (i), §3.5 (d)–(f), §3.7 (g), (h) at this head (its commit since the last review leaves these statements in place and rewords only the end of §3.4 (h)); IdelicReciprocityCountsAndCyclotomicClassGroups §§1.3, 1.4, 2.1 and AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 at this head; on main AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.5, AG2.6 by item title, IntegralHeckeAndGaloisDeterminants §§0.5, 1.2, PotentialAutomorphyInfrastructurePartII §§3.4, 3.6, 4.1, PadicLocalLanglandsForGL2Qp §0.3, BaseChangeAndGaloisRepresentationsForUnitaryGroups §§14.1, 15.1, 16.1.
- Earlier remarks: the previous review had no finding. Its remark that the description contradicts the head on Layer 7 of CrystallineRepresentationsAndKisinModules is settled: that roadmap has Layer 7 with sections 7.1–7.6 at this head, as the description says. Its two other remarks are C01 and N01 above (text unchanged).
- Record against the merge base: no heading removed or retitled; every lettered statement kept; 2.1 (f), (g) new. The steps (i)–(iv) after 7.3 are the route of 10.4.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 257 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged by the pull request and declares nothing; `lake env lean` exits 0 with no message. No `#check` comparison applies. Downstream use: not run (review of a change).
- Overlap check: read BaseChangeAndGaloisRepresentationsForUnitaryGroups, CrystallineRepresentationsAndKisinModules, CongruencesOfTwistedThetaLifts; nothing shared (the comparison of `p`-adic notions is the supplier's §§3.1–3.7 and is cited; 2.1 (f), (g) and the tame exponent of 8.4 are owned here; the Kummer character is Tau Ceti's).

Source independence: changed passages only; 8 passages compared with 6 texts (CrystallineRepresentationsAndKisinModules §§3.1, 3.4, 3.5, 3.7; AutomorphicGaloisRepresentationsPartII AG2.0, AG2.6; PotentialAutomorphyInfrastructurePartII §4.1; PadicLocalLanglandsForGL2Qp §0.3; the Tau Ceti docstrings of `Tame/Character.lean` and `Trace/Form.lean`), none shared beyond forced mathematics; no literature locator added. Largest share `[ShortProof]`, most of the locators; its text was not read. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 6–8 adapt Chenevier–Harris (2013), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014) to definite unitary groups; Layer 10 derives the results from those standard theorems as assembled in BaseChangeAndGaloisRepresentationsForUnitaryGroups (README *Origin* lines of 6.4, 7.3, 8.2 and 10.4; README only).

## Not verifiable

- The literature locators of the seeded targets outside the change (1.4, 2.4, 4.4, 5.3, 6.1, 7.1, 7.2, 8.1, 9.3, 10.6, 10.8, and the unchanged parts of 6.4, 7.3, 8.4, 10.2): untouched and unaffected, and the sources cache holds no text for this roadmap.
- `[ShortProof]`, cited by source path in every section: no copy available, not opened.

## Source issues

- none

## For the human reviewers

- Scope: the route is `[ShortProof]`, a machine-checked proof cited by source path in every section (Conventions), not a refereed publication; the stated goal is the Riemann hypothesis for Dirichlet `L`-functions (README, first sentence). Unchanged by this pull request.
- Not tested: `[ShortProof]`, the source with the largest share of locators, was not read; the change adds or reorders no layer, so the arrangement check did not apply.
