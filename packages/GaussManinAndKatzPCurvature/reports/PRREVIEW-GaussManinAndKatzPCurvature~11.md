# Review of GaussManinAndKatzPCurvature (pull request #9836 at 7c16df9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 59 changed lines since `8c4420f`. The folder's text is the one the previous review read (the two commits since then change only CrystalsAndSyntomicWindowsPartII); the added §2.5 (the logarithmic sequence of units over a ring with a unit `p`-basis) was recomputed clause by clause, with its route and both Checks, and the three PCurvature sections it cites and the consumer's citations of it were resolved again at this head. Accepted with no finding; three small corrections (the PCurvature supplier contract does not name the sections §2.5 uses, §2.4's editorial fingerprint change has no record, and an untouched *Needs* line) and two format notes are carried over unrepaired, none blocking. Nothing is left for the human reviewers.

## C01 — The supplier contract "From PCurvature" does not name the three PCurvature sections that the new §2.5 rests on

A reader of the contracts does not learn that §2.5 depends on PCurvature's rank-one results. §2.5's *Needs* line (line 594) cites PCurvature §§0.3, 1.4 and 2.3, and its route uses them for Hochschild's formula, for Jacobson's formula in rank one with conjugation by a unit, and for the horizontal-unit criterion over a local ring. The paragraph under "From PCurvature" (lines 1155–1162) names only §§1.1–1.3, §1.5 and §§2.0–2.2; PCurvature §2.3 is cited for the first time by this change.

The smallest repair is a sentence appended to line 1162 ("… use smoothness."), for example: "Section 2.5 uses §0.3 (Hochschild's formula), §1.4 (Jacobson's formula in rank one and conjugation by a unit) and §2.3 (horizontal units in one variable over a local ring); none of them assumes smoothness."

## C02 — §2.4's fingerprint changes and the pull request has no record classifying it; the change is editorial

Without a classification the content repository's check refuses the change. Only the thematic break `---` moved: it used to close §2.4's text and now closes §2.5's (line 606). §2.4's statements, its *Needs* line and its Check are word for word those of the merge base, so its fingerprint changes (`ae1656722cf9` → `f491d3b70eb8`) while the section asks for nothing new. The repair is the record under `goals/fingerprint-changes/`, made with `tauceti-roadmap fingerprints --pr 9836 --kinds FILE`, classifying `GaussManinAndKatzPCurvature.2.4` as `editorial`.

## C03 — Untouched text: README §0.1, *Needs* line (lines 180–181): it leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

For a separate pull request. An implementer of §0.1 who follows the line ("Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21") would build `Ω^q_{X/S}` again, although the pin has, in `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`, `TauCeti.AlgebraicGeometry.differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms` and `differentialFormsBaseChangeIso` for a scheme over `Spec R`. The repair is to append these names to the line, with "(the case `S = Spec R`)".

## N01 — In the hypothesis of §2.5 (lines 549–551), `R^p` means two things

It is the set of `p`-tuples in "`(c_0, …, c_(p−1)) ∈ R^p`" and, one line later and in the route, the subring of `p`-th powers. "For exactly one `p`-tuple `(c_0, …, c_(p−1))` of elements of `R`" would remove the clash.

## N02 — §2.5's *Needs* line (line 594) names no library input

The statement uses strictly henselian local rings and projective modules of rank one, and the route uses Kähler differentials; the line would name Mathlib `KaehlerDifferential`, `HenselianLocalRing`, `Module.Projective`, Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, and, as §2.3 does, the Tau Ceti declarations that realise the cited PCurvature sections (`Derivation.pPow_smul`, `Derivation.add_mulLeft_pow_char`, `Derivation.sub_mulLeft_inv_mul_pow_expChar`, `Derivation.exists_unit_horizontal_iff`).

## Previous findings

The previous review (at `f95e1f4`) had no finding. Its remarks are not repaired, because the folder is unchanged since that head: C01 (lines 1155–1162 still end "… all transposes through tangent/cotangent duality use smoothness." with no mention of §§0.3, 1.4, 2.3), C02 (the pull request still has no record file), C03 (lines 180–181 unchanged, untouched text), N01 and N02. Each is raised again above under the same number; none blocks.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.5 hypothesis, two forms | `𝔽_2[ε]/(ε²)`, `t = 1 + ε` | squares `(a+bε)² = a²`, so `𝔽_2`; `{1, t}` a basis; `0 = 0²·1 = ε²·1`; `1² = t²`, `1 ≠ t` | both forms fail, as Check 2 says | none |
| §2.5(1) | general `x = Σ c_i^p t^i`; `𝔽_3[T, T⁻¹]`, `x = T + T⁵` | `δ^(p−1)x = Σ_(i≠0) c_i^p t^i = x − c_0^p`; `π(x^p) = x`; `δx = T + 2T⁵`, `δ²x = T + T⁵ = x`, `πx = 0` | agree | none |
| §2.5(1), Leibniz on basis products | `c^p t^i · e^p t^j`, `i + j ≥ p` | left `(i+j)(ce)^p t^(i+j)`; right `(i+j−p)(cet)^p t^(i+j−p)`; equal in `𝔽_p` | agree | none |
| §2.5(2) | `da` for `a = Σ c_i^p t^i`; `b = T`, `p = 2, 3` | `da = Σ i c_i^p t^(i−1) dt = δa·dt/t`; `b − (πb)^p = δ(δ^(p−2)b)`; `C⁻¹((πb)dt/t) = (πb)^p t^(−p) t^(p−1) dt` | agree | none |
| §2.5(3), `π(a⁻¹δa) = a⁻¹δa` | route at general `p`, and `p = 2` sign | `(δ−b)^p = δ + (−b)^p − δ^(p−1)b = δ − b` gives `(πb)^p = b^p`; for `p = 2`, `(−b)² = −b²` | agree | none |
| §2.5(4), projective route | `∇ = δ − b`, `πb = b` | `∇^p = δ − b^p − b + b^p = ∇`; `∇(tx) = tx + t∇x`; `R ≅ M_0^p` over `R^p`, rank `p·r = p` | agree | none |
| §2.5(4), local case | `D = t⁻¹δ`, `a = −t⁻¹b` | `D^(p−1)(t⁻¹) = (p−1)!·t^(−p) = −t^(−p)`, so `D^p = t^(−p)δ − t^(−p)δ = 0`; `Dt = 1`; `(D + a)u = t⁻¹(δu − bu)` | PCurvature §2.3 applies | none |
| §2.5(5) and Check 1 | `𝔽_p[T, T⁻¹]`; strictly henselian `R` | `b = x^p`: `πb − b = x − x^p = c`; constant coefficient of `πb − b` is `b_0 − b_0 = 0`; `(X^p − X + c)′ = −1` | agree | none |
| Check 1, fixed points of `π` | `b = Σ b_j T^j`, finite support | `πb = b` gives `b_j = b_(pj)` for all `j`, so `b_j = 0` for `j ≠ 0`; `dlog(cTⁿ) = n` | agree | none |
| §2.4's fingerprint (C02) | text at the merge base and at the head | identical statements; only the closing `---` leaves the unit; `ae1656722cf9` → `f491d3b70eb8` | editorial, no record | C02 |
| "From PCurvature" (C01) | §2.5 *Needs* against lines 1155–1162 | *Needs*: §§0.3, 1.4, 2.3; contract: §§1.1–1.3, 1.5, 2.0–2.2 | three sections not named | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | PCurvature §0.3 | yes, on `main` | yes: Hochschild's formula `pPow p (a • D) = a^p • pPow p D + ((aD)^(p−1)(a)) • D` | gives `D^p = 0` for `D = t⁻¹δ` |
| 2.5 | PCurvature §1.4 | yes, on `main` | yes: `(D + a)^p = D^p + a^p + D^(p−1)(a)` in `End_R(A)`, and `D − D(u)/u = u ∘ D ∘ u⁻¹` | routes of (3) and (4) |
| 2.5 | PCurvature §2.3 | yes, on `main` | yes: local `A`, `D^[p] = 0`, `Dx = 1`: `D + a` has a horizontal unit iff `a^p + D^(p−1)(a) = 0` | local case of (4) |

- Filed text: none found.
- Source locators checked against the text: §2.5 cites none (its statement is derived from §2.2 and the three PCurvature sections, and the derivation is complete in its route); none of the seeded sample's targets lies in changed or affected text.
- Library declarations opened at the pin: Tau Ceti `Derivation.pPow_smul` and `Derivation.sub_mulLeft_inv_mul_pow_expChar` (`TauCeti/RingTheory/Derivation/PPow.lean`), `Derivation.add_mulLeft_pow_char` and `Derivation.exists_unit_horizontal_iff` (`TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean`).
- Cross-roadmap citations resolved: the 3 in the table; §2.2(1) of this roadmap is stated for every `S`-scheme over an `𝔽_p`-scheme, so its use in §2.5(2) with no smoothness holds. The citations of §2.5 in CrystalsAndSyntomicWindowsPartII at this head (clauses (1), (3), (4), (5)) point at clauses that exist; the commits since the previous review changed none of them.
- Automatic checks: dependency check `depcheck: 168 roadmaps, 1154 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; 466 TeX-style hits, none in §2.5.
- Elaboration: `Suggested.lean` (unchanged by the pull request, declaring nothing; its docstring names §§2.2(3), 3.2, 4.3(4), 5.2 as not statable) elaborates with `lake env lean`, exit 0, no message.
- Record: no layer, heading or declaration is removed, retitled or renumbered against the merge base; §2.5 takes the next free id after §2.4, in its form; the two older mentions of "§2.5" (lines 145, 1117) cite SchemeAndStackFoundations. `metadata.toml` has `core = true`. A trial merge with `main` is clean; outside the four folders the pull request names, nothing changes.
- Supplier addition: §2.5 ends Layer 2, carries no record line and no source, adds no list line; its setting (one unit `p`-basis, no finiteness) is that of PCurvature §2.3, not a consumer's special case; no owner of the statement on `main` (DerivedDeRhamCohomology §0.23 on `main` treats `p`-bases of fields only).

Downstream use: CrystalsAndSyntomicWindowsPartII 2.4(6)–(10) (the `𝔾_m` case of its Cartier sequence), 5 clauses: `a ↦ a^p` injective on `R^×` → §2.5(3); kernel of `a ↦ a⁻¹δa` is the `p`-th powers → §2.5(3) with (1); `(π − 1)∘dlog = 0` → §2.5(3); `ker(π − 1) = im(dlog)` for local `R` → §2.5(4); `π − 1` onto for strictly henselian `R` → §2.5(5).

Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII; horizontal units in rank one over a local ring are PCurvature §2.3's, which §2.5 cites; CrystallineCohomology §CR.4.8 (regular locally Noetherian schemes) meets §2.5 only in a common special case and does not imply it; ComplexComparisonPartII shares nothing. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 4 passages of §2.5 (statements, route, Checks, *Needs*) compared with 1 source, Katz 1972 §7.1, the nearest text: none shared beyond formulas, and §2.5 cites no locator; largest share of the README's locators Kat72, 69 of 136; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. The added §2.5 is the non-smooth, one-variable form of Katz 1972 Corollary 7.1.3 and is used by CrystalsAndSyntomicWindowsPartII's Cartier sequence. Rests on the README and on Katz 1972 §7.1.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Theorem 3.2; Katz, Publ. Math. IHÉS 39 (1970); Katz–Oda, J. Math. Kyoto Univ. 8 (1968). The added §2.5 is the non-smooth one-variable form of Katz 1972 Corollary 7.1.3 (GDZ copy, p. 106). Venues from the Numdam header and the DOI registry.

## Not verifiable

- none: §2.5 cites no locator.

Automatic checks set aside as false positives: the rule that TeX syntax stands only inside code reported 466 subscripts and superscripts, every one inside an inline code span that wraps over a line end, in untouched text, rendering as code. Run again by hand, the rule that a pull request changes nothing outside the folder under review reported the three files of CrystalsAndSyntomicWindowsPartII, which is the roadmap folder this pull request itself adds and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
