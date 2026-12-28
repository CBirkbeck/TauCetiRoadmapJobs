# Review of GaussManinAndKatzPCurvature (pull request #9836 at f95e1f4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 59 changed lines since `8c4420f`. The change adds §2.5 at the end of Layer 2 as a supplier addition (the logarithmic sequence of units over a ring with a unit `p`-basis, which CrystalsAndSyntomicWindowsPartII cites); its five clauses, its route and both Checks, recomputed at `p = 2` and `p = 3` on `𝔽_p[T, T⁻¹]`, `𝔽_2[ε]/(ε²)` and a local ring of `𝔽_3[T]`, hold, and the three PCurvature sections it cites state what it uses. Accepted with no finding, with three small corrections (the PCurvature supplier contract does not name the sections §2.5 uses, §2.4's editorial fingerprint change has no record, and an untouched *Needs* line is carried over from the last review) and two format notes, none blocking. Nothing is left for the human reviewers.

## C01 — The supplier contract "From PCurvature" does not name the three PCurvature sections that the new §2.5 rests on

The contracts are meant to list everything this roadmap takes from each supplier, so a reader of them does not learn that §2.5 depends on PCurvature's rank-one results. §2.5's *Needs* line (line 594) cites PCurvature §§0.3, 1.4 and 2.3. Its route uses them for three things: Hochschild's formula, Jacobson's formula in rank one with conjugation by a unit, and the horizontal-unit criterion over a local ring. The paragraph under "From PCurvature" (lines 1155–1162) names only §§1.1–1.3, §1.5 and §§2.0–2.2. Section 2.3 here already cited §§0.3 and 1.4; PCurvature §2.3 is cited for the first time by this change.

The smallest repair is to append a sentence to line 1162 ("… use smoothness."), for example: "Section 2.5 uses §0.3 (Hochschild's formula), §1.4 (Jacobson's formula in rank one and conjugation by a unit) and §2.3 (horizontal units in one variable over a local ring); none of them assumes smoothness."

## C02 — §2.4's fingerprint changes and the pull request has no record classifying it; the change is editorial

Without a classification, the content repository's check refuses the change, and a completion recorded for §2.4 would not carry over. Only the thematic break `---` moved. It used to close §2.4's own text and now closes §2.5's (lines 545–547 and 606). §2.4's statements, its *Needs* line and its Check are unchanged, so its fingerprint changes (`ae1656722cf9` → `f491d3b70eb8`) although the section asks for nothing new. The repair is to add the record under `goals/fingerprint-changes/` with `tauceti-roadmap fingerprints --pr 9836 --kinds FILE` and to classify `GaussManinAndKatzPCurvature.2.4` as `editorial`.

## C03 — Untouched text: README §0.1, *Needs* line (lines 180–181): it leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

This is for a separate pull request. An implementer of §0.1 who follows the line would build `Ω^q_{X/S}` again from Mathlib's `exteriorPower`, although the library already has the sheaf-level construction. The line reads "Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21". At the pin, `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean` declares, for a scheme over `Spec R`:

- `TauCeti.AlgebraicGeometry.differentialForms`, the sheaf `Ω^p_{X/R}` in `X.Modules`;
- `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_differentialForms_apply`, rank `n.choose p` in relative dimension `n`;
- `TauCeti.AlgebraicGeometry.isZero_differentialForms`, zero for `p > n`;
- `TauCeti.AlgebraicGeometry.differentialFormsBaseChangeIso`, base change along `R → S`.

The repair is to append these four names to the line, with "(the case `S = Spec R`)".

## N01 — In the hypothesis of §2.5 (lines 549–551), `R^p` means two things

It is the set of `p`-tuples in "`(c_0, …, c_(p−1)) ∈ R^p`", and one line later, and in the route, it is the subring of `p`-th powers. Writing "for exactly one `p`-tuple `(c_0, …, c_(p−1))` of elements of `R`" would remove the clash.

## N02 — §2.5's *Needs* line (line 594) names no library input

The statement uses strictly henselian local rings and projective modules of rank one, and the route uses Kähler differentials. Most sections of this roadmap list such inputs. The line would name Mathlib `KaehlerDifferential`, `HenselianLocalRing`, `Module.Projective` and Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`. As §2.3 does, it would also name the Tau Ceti declarations that realise the PCurvature sections it cites: `Derivation.pPow_smul`, `Derivation.add_mulLeft_pow_char`, `Derivation.sub_mulLeft_inv_mul_pow_expChar` and `Derivation.exists_unit_horizontal_iff`.

## Previous findings

The previous review of this folder was made on another pull request, #7019 at `2d49d2d`. It had no finding. Its one small correction, C01 (the §0.1 *Needs* line omits the pinned Tau Ceti sheaves of `p`-forms), has not been repaired: lines 180–181 still read "*Needs:* Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21." The line is untouched text that the change does not affect, so it is raised again as C03 and does not block.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.5 hypothesis: unique expansions ⇔ reduced and `1, …, t^(p−1)` a basis over `R^p` | `𝔽_2[ε]/(ε²)`, `t = 1 + ε` | squares `= 𝔽_2`, `{1, t}` a basis; `0 = 0²·1 = ε²·1` two expansions; `1² = t² = 1`, `1 ≠ t` | both forms fail, as Check 2 says | none |
| §2.5(1) | `𝔽_3[T, T⁻¹]`, `x = 1 + T + T³ + T⁵` | coefficients `(1+T, 1, T)`, `πx = 1+T`; `δx = T+2T⁵ = T·x′`; `δ²x = T+T⁵ = x − (πx)³`; `δ³x = δx` | agree | none |
| §2.5(2), `b·dt/t − (πb)^p·dt/t` exact; `C⁻¹` | `b = T` on `𝔽_p[T, T⁻¹]`, `p = 3` and `p = 2` | `πb = 0`; `p = 3`: `d(δb) = dT = b·dt/t`; `p = 2`: `db = dT`; `C⁻¹(t⁻¹dt) = t⁻ᵖ·t^(p−1)dt = dt/t` | agree | none |
| §2.5(3), `π(a⁻¹δa) = a⁻¹δa` | `a = 1 + T` in `𝔽_3[T]_(T−1)` | `b = T/(1+T)`; `T(1+T)² = T³·1 + 1³·T + 2³·T²`, so `πb = T/(1+T) = b` | agree | none |
| §2.5(3), rank-one formula at `p = 2` | `𝔽_2[T, T⁻¹]`, `b = 1 = dlog T` | `(δ − 1)² = δ² + 1 = δ + 1`; `δ² − b² − δb = δ − 1 = δ + 1` | agree | none |
| §2.5(4), local case through PCurvature §2.3 | `D = t⁻¹δ`, `p = 3`, `b = 1`, `a = −t⁻¹` | `D(t⁻¹) = −t⁻²`, `D²(t⁻¹) = −t⁻³`, `D³ = 0`; `a³ + D²a = −t⁻³ + t⁻³ = 0 = (πb)³ − b³` | agree | none |
| §2.5(4), the identity `t^p(a^p + D^(p−1)a) = (πb)^p − b^p` | general `b`, via `(t⁻¹δ)^k(t⁻¹y) = t^(−k−1)(δ−1)⋯(δ−k)y` | `D^(p−1)a = −t⁻ᵖ(δ^(p−1) − 1)b = t⁻ᵖ(πb)^p`; `a^p = −t⁻ᵖb^p` | agree | none |
| §2.5(4), trivial Picard group | `𝔽_p[T, T⁻¹]` | fixed points of `π` are `𝔽_p`; `dlog(c·Tⁿ) = n`; `b = T`: `πT = 0 ≠ T`, and no unit has `dlog = T` | agree | none |
| §2.5(5) and Check 1 | `𝔽_p[T, T⁻¹]`; a strictly henselian `R` | `(πb − b)_0 = 0` always: `1` missed, `x^p − x = −1` rootless; `X^p − X + c` has derivative `−1` | agree | none |
| §2.5 at the zero ring | `R = 0` | the only expansion is `(0, …, 0)`; every clause holds trivially | agree | none |
| §2.4's fingerprint (C02) | its own text at the merge base and at the head | the base text ends "…smooth family.", a blank line and `---`; the head text ends "…smooth family."; `ae1656722cf9` → `f491d3b70eb8` | editorial, no record | C02 |
| "From PCurvature" (C01) | §2.5's *Needs* line against lines 1155–1162 | *Needs*: §§0.3, 1.4, 2.3; contract: §§1.1–1.3, 1.5, 2.0–2.2 | three sections not named | C01 |
| §0.1 *Needs* line (C03) | the pinned `differentialForms` and its lemmas | over `Spec R`: `Ω^p_{X/R}`, rank `n.choose p`, zero for `p > n`, base change | library input not cited | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | PCurvature §0.3 | yes, on `main` (heading 0.3); unchanged at the head of #6810 | yes: Hochschild's formula `pPow p (a•D) = a^p•pPow p D + ((aD)^(p−1) a)•D` (Tau Ceti `Derivation.pPow_smul`) | gives `D^p = 0` for `D = t⁻¹δ` |
| 2.5 | PCurvature §1.4 | yes, on `main` | yes: `(D + a)^p = D^[p] + a^p + D^(p−1)(a)` in `End_R(A)`, and `D − u⁻¹Du = u∘D∘u⁻¹` (`add_mulLeft_pow_char`, `sub_mulLeft_inv_mul_pow_expChar`) | routes of (3) and (4) |
| 2.5 | PCurvature §2.3 | yes, on `main` | yes: local `A`, `D^[p] = 0`, `Dx = 1`: `D + a` kills a unit iff `a^p + D^(p−1)(a) = 0` (`exists_unit_horizontal_iff`) | local case of (4); `D = t⁻¹δ`, `x = t` qualify |

- Filed text: none found.
- Source locators checked against the text: §2.5 cites none. Katz 1972 Proposition 7.1.2 and Corollary 7.1.3 (printed pp. 105–106, GDZ copy) were read for the comparison in §2.5(4) and for the Scope line.
- Library declarations opened at the pin: Tau Ceti `Derivation.add_mulLeft_pow_char`, `Derivation.rankOne_pCurvature_eq` and `Derivation.exists_unit_horizontal_iff` (`RingTheory/Derivation/PCurvature/RankOne.lean`); `Derivation.pPow_smul` and `Derivation.sub_mulLeft_inv_mul_pow_expChar` (`RingTheory/Derivation/PPow.lean`); `TauCeti.IsStrictlyHenselianLocalRing` (`RingTheory/Henselian/Strict.lean`); `TauCeti.IsPBasis`, which covers fields only (`FieldTheory/Frobenius/PBasis.lean`); the four `differentialForms` declarations of C03. Mathlib: `HenselianLocalRing`. Mathlib has no `p`-basis of a ring and no Cartier operator.
- Cross-roadmap citations resolved: the 3 in the table above. Each consumer citation of §2.5 in CrystalsAndSyntomicWindowsPartII (clauses (1), (3), (4) and (5)) points to a clause that exists. The content repository's reader gives §2.5 the edges §2.2 and PCurvature §§0.3, 1.4 and 2.3. It still reads "SchemeAndStackFoundations §§2.1–2.2, 2.5–2.6" on the *Needs* line of §0.0 as that roadmap's sections, not as this roadmap's §2.5.
- Automatic checks: dependency check `depcheck: 166 roadmaps, 1122 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8c4420fa5c26`; the supplier-gap check reports no gap; the text scan reports 466 TeX-style hits, none of them in §2.5.
- Elaboration: `Suggested.lean`, which the pull request does not change, elaborates with `lake env lean` with no message (exit 0). It declares nothing, and its docstring names the headline theorems as not statable at the pins (§§2.2(3), 3.2, 4.3(4), 5.2).
- Record: against the merge base, no layer, heading or Lean declaration is removed, retitled or renumbered. §2.5 takes the next free id; the README's two earlier mentions of "§2.5" cite SchemeAndStackFoundations, one after its name and one under its contract heading. A trial merge with `main` (`7ea9ce8`) is clean, and nothing changes outside the four folders the pull request names.
- Supplier addition: §2.5 ends Layer 2 in the form of §2.4. It carries no record line, adds no list line and cites no source. Its route derives it, completely, from §2.2 and PCurvature §§0.3, 1.4 and 2.3. Its setting, one unit `p`-basis with no finiteness, is the one-variable setting of PCurvature §2.3 and of the unit `p`-bases of the CrystalsAndSyntomicWindows family, and it narrows no statement of this roadmap. No signature is needed, because this roadmap's `Suggested.lean` declares nothing.

Downstream use: CrystalsAndSyntomicWindowsPartII 2.4(6)–(10) (the units case of its Cartier sequence), 5 clauses: `a ↦ a^p` injective on `R^×` → §2.5(3); kernel of `a ↦ a⁻¹δa` equals the `p`-th powers → §2.5(3) with §2.5(1); `(π − 1)∘dlog = 0` → §2.5(3); kernel of `π − 1` is the image of `dlog` for strictly henselian `R` → §2.5(4) (every local `R`); `π − 1` onto for strictly henselian `R` → §2.5(5).

Overlap check: read PCurvature, CrystallineCohomology and ComplexComparisonPartII, and also KTheoryFiniteLocalFields §3.0, HigherLocalClassFieldTheoryFoundations and DerivedDeRhamCohomology §0.27 at the heads of #9181 and #7897. Horizontal units in rank one over a local ring are PCurvature §2.3's, which §2.5 cites. The logarithmic sequence on regular locally Noetherian `𝔽_p`-schemes is CrystallineCohomology §CR.4.8's, and the field case in every degree is KTheoryFiniteLocalFields §3.0's; each meets §2.5 only in a common special case (a regular Noetherian strictly henselian ring, or a field, with a one-element unit `p`-basis), and neither implies §2.5. The one-element `p`-basis laws inside §2.5(1)–(2) are stated by DerivedDeRhamCohomology §0.27 only in open revisions, which a roadmap on `main` cannot cite. ComplexComparisonPartII shares nothing.

Source independence: changed passages only. 4 passages of §2.5 (its statements, its route, its Checks and its *Needs* line) were compared with 1 source, Katz 1972 §7.1 (Proposition 7.1.2, Corollary 7.1.3), the nearest text: they share no wording beyond formulas, and §2.5 cites no locator. The largest share of the README's locators is Kat72, 69 of 136 bracketed citations. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. The added §2.5 is the non-smooth, one-variable form of Katz 1972 Corollary 7.1.3 and is used by CrystalsAndSyntomicWindowsPartII's Cartier sequence. This rests on the README and on Katz 1972 §7.1, which was read.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Theorem 3.2; Katz, Publ. Math. IHÉS 39 (1970); Katz–Oda, J. Math. Kyoto Univ. 8 (1968). The added §2.5 is the non-smooth one-variable form of Katz 1972 Corollary 7.1.3 (GDZ copy, p. 106). Venues from the Numdam header and the DOI registry.

## Not verifiable

- none: §2.5 cites no locator, and the one source read for it (Katz 1972 §7.1) is in the sources cache.

Automatic checks set aside as false positives: the rule that TeX syntax stands only inside code, so that the rendered page shows no raw TeX, reported 466 subscripts and superscripts, but every one lies in an inline code span that wraps over a line end, in untouched text (§2.5 has none), and renders as code. When the automatic checks were run again by hand, the rule that a pull request changes nothing outside the roadmap folder under review, so that no other roadmap is altered unreviewed, reported the three files of CrystalsAndSyntomicWindowsPartII; they are the roadmap folder that this pull request itself adds, which has a review of its own.

## Source issues

- none

## For the human reviewers

- none
