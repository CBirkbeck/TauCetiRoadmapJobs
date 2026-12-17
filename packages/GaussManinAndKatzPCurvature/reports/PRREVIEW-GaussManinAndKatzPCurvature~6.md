# Review of GaussManinAndKatzPCurvature (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `cb36662`. The folder's text is the same as at the head the previous review read: SchemeAndStackFoundations §2.18 moves from the *Needs* line of §0.1, which does not use it, to that of §4.1, whose spreading-out argument uses Tor-independent base change. All 13 supplier citations on the two rewritten lines were resolved again on `main` and state what is used; the dependency check and the elaboration pass. Accepted, with one small correction (the one the previous review left open, not yet applied) and no format notes, none blocking; nothing is left for the human reviewers.

## C01 — The *Needs* line of §0.1, which this change rewrites, leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

An implementer of §0.1 who follows its *Needs* line would build the sheaves `Ω^q_{X/S}` again from Mathlib's module-level `exteriorPower`, although the sheaf-level construction is in the library. The line reads "Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21" (lines 180–181). At the pin, `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean` declares, for a scheme over `Spec R`:

- `TauCeti.AlgebraicGeometry.differentialForms`: the sheaf `Ω^p_{X/R}` in `X.Modules`;
- `FiniteLocallyFreeSheaf.rank_differentialForms_apply`: rank `n.choose p` for `X` smooth of relative dimension `n`;
- `isZero_differentialForms`: `Ω^p_{X/R} = 0` for `p > n`;
- `differentialFormsBaseChangeIso`: base change along a ring map `R → S`.

These are §0.1(2)'s sheaves and three of its API bullets (smooth rank, vanishing above the relative dimension, base change) in the case `S = Spec R`, without the differential. The sheaf exterior power they use, `SheafOfModules.exteriorPower`, is Tau Ceti's (`TauCeti/Algebra/Category/ModuleCat/Sheaf/ExteriorPower/Basic.lean`); Mathlib has only the exterior power of a module.

The smallest repair: append to the line "Tau Ceti `TauCeti.AlgebraicGeometry.differentialForms`, `differentialFormsBaseChangeIso`, `isZero_differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply` (the case `S = Spec R`)".

## Previous findings

The previous review had no finding. Its one small correction, C01 (the *Needs* line of §0.1 omits the pinned Tau Ceti sheaves of `p`-forms): not repaired. Lines 180–181 still read "*Needs:* Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21." It is raised again as C01 above and does not block.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.1(3) through SchemeAndStackFoundations §2.18 `torIndependent_baseChange` (the added citation) | `π: ℙ¹_S → S`, `g: Spec κ(𝔭) → S`, `E = Ω¹` | `Lg^*Rπ_*Ω¹ = κ[−1]`; `Rπ'_*Ω¹_{ℙ¹_κ} = κ[−1]` (`H⁰ = 0`, `H¹ = κ`); `π` flat, so Tor-independent | agree | none |
| same, negative control | `f = g: Spec 𝔽_p → Spec ℤ` | `H^{−1}(Lg^*Rf_*𝒪) = Tor_1^ℤ(𝔽_p,𝔽_p) = 𝔽_p`; `Rf'_*𝒪` has `H^{−1} = 0` | Tor-independence is needed; flatness of `π` supplies it | none |
| §0.1 base change and smooth rank (the *Needs* line without §2.18) | `X = 𝔸²_S`, any `u: S' → S` | `Ω¹` free on `dx, dy` pulls back to free on `dx', dy'`; ranks `1, 2, 1, 0` for `q = 0..3` on both sides | underived statements; no derived base change used | none |
| §0.1 Non-example 1 | `B = 𝔽_2[x]`, `f = x^n` | `d²(x^n t^m) = n(n−1)x^{n−2}t^{m+2} = 0`, `n(n−1)` even; `t² ≠ 0` | holds | none |
| §4.1(1) and its Degeneration check, both directions | `[k —1→ k]`, `[k —0→ k]` in degrees 0, 1 | first: `d_1 = 1`, `H¹(F¹K) = k → H¹(K) = 0` not injective; second: `d_1 = 0`, `k → k` an isomorphism | both conditions fail, then both hold | none |
| §4.1(2) `gr^i ≅ R^{m−i}π_*Ω^i`, `F^{m+1} = 0` | `ℙ¹`, `m = 2`; an elliptic curve, `m = 1` | `ℙ¹`: `gr⁰ = R²𝒪 = 0`, `gr¹ = R¹Ω¹` rank 1, `gr² = R⁰Ω² = 0`, total 1; curve: `1 + 1 = 2` | consistent | none |
| §4.3(4) nilpotence bound (headline) | Legendre fibre `p = 5`, `λ = 2`, `m = 1` | `ψ = [[1,1],[4,4]] ≠ 0`; `ψ² = [[5,5],[20,20]] ≡ 0` mod 5 | exponent 2, within the bound 2 | none |
| §2.2(3) Cartier isomorphism (headline) | `𝔸¹_{𝔽_3}` | `dx` exact, `C(dx) = 0`; `x²dx` not exact (the `x²` coefficient of `d(Σa_k x^k)` is `3a_3 = 0`), `C(x²dx) = dx'` | holds | none |
| §3.2 constant family (headline) | `X = ℙ¹_T ×_T S` | `ℋ²_dR(X/S) = 𝒪_S` with `∇_GM = d`, `ψ_p = 0` | matches the pulled-back trivial connection | none |
| §5.2 sign (headline) through §0.4(3) | `p = 3`, `x = t`, `D = ∂_t` | `D²(t²) − t²D³(t) = 2`; `−(Dt)³ = −1 = 2` in `𝔽_3` | holds | none |
| Description: "§2.18 moves from the *Needs* line of §0.1 … to that of §4.1" | the diff at lines 181 and 738 | "; SchemeAndStackFoundations §2.18" removed at 181; "2.18" inserted between "2.6" and "4.9" at 738 | agree; no target statement changes | none |
| §0.1 *Needs* line against the pinned Tau Ceti | `differentialForms` and its lemmas | over `Spec R`: `Ω^p_{X/R}`, rank `n.choose p`, zero for `p > n`, base change | library input not cited | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | DerivedDeRhamCohomology §2.12 | yes | yes: the ordinary algebraic de Rham complex | |
| §0.1 | DerivedDeRhamCohomology §2.19 | yes | yes: the functorial map of ordinary de Rham complexes | |
| §0.1 | DerivedDeRhamCohomology §2.20 | yes | yes: `Ω•_(B/A) ⊗_A A′ ≃ Ω•_(B′/A′)` | its Künneth is for polynomial algebras; §0.1's general Künneth is §0.1's own API ([SP, Tag 0FMA]) |
| §0.1 | DerivedDeRhamCohomology §2.21 | yes | yes: the universal differential graded algebra | |
| §4.1 | SchemeAndStackFoundations §0.8 | yes | yes: `generic_fibre_spreading`, étale coordinates | |
| §4.1 | SchemeAndStackFoundations §0.9 | yes | yes: limits, Noetherian approximation, `spreading_out_models` | |
| §4.1 | SchemeAndStackFoundations §2.6 | yes | yes: quasi-coherent cohomology, flat base change | |
| §4.1 | SchemeAndStackFoundations §2.18 | yes | yes: `torIndependent_baseChange` and `projectionFormula` | the citation this change adds |
| §4.1 | SchemeAndStackFoundations §4.9 | yes | yes: `theorem_on_formal_functions` | |
| §4.1 | SchemeAndStackFoundations §4.12 | yes | yes: `generic_flatness` | |
| §4.1 | JacobianChallenge §C.1 | yes | yes: coherent higher direct images under proper morphisms | |
| §4.1 | JacobianChallenge §C.2 | yes | yes: flat base change, semicontinuity, cohomology and base change | |
| §4.1 | ComplexComparisonPartII §C5.3 | yes | yes: `relativeHodgeBundles`, smooth proper over a `ℚ`-scheme | |

- Source locators checked against the text: 0 this round. The two changed passages are *Needs* lines and carry no source locator; the folder's text is unchanged since the previous review, which checked the Stacks lemma behind §2.18.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms`, `differentialFormsBaseChangeIso` in `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`; `SheafOfModules.exteriorPower` in `TauCeti/Algebra/Category/ModuleCat/Sheaf/ExteriorPower/Basic.lean`.
- Cross-roadmap citations resolved: 13, on `main` (table above). `main` has changed SchemeAndStackFoundations and ComplexComparisonPartII since the merge base, in none of the cited sections.
- Dependency check: `depcheck: 39 roadmaps, 130 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` (unchanged by this pull request) elaborates with no message, exit 0. It declares nothing; its docstring names the four headlines (§2.2(3), §3.2, §4.3(4), §5.2) as not statable, and a search of the pinned Tau Ceti found no exterior differential on scheme forms.
- Record: no layer, heading or Lean declaration removed, retitled or added against the merge base.
- Changes outside the folder: only the fourteen other folders the pull request owns.
- Description against this head: the row for this roadmap agrees with the diff. At this head the branch still changes SolvingPolynomialEquationsByRadicals, which the description lists as left out, and lacks the PolynomialsOverFiniteFields change the description lists; later commits on the branch remove the first and add the second, so no correction is asked.

Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII. Affine `p`-curvature is PCurvature's and is cited here; affine connection carriers are CrystallineCohomology's and are cited; the characteristic-zero Gauss–Manin interface is ComplexComparisonPartII §C5.2's, and `relativeHodgeBundles` is its §C5.3's and is cited. The change shares nothing new.

Source independence: changed passages only. The 2 changed passages (two *Needs* lines) hold only roadmap names and section numbers, so no source wording can be shared; largest share of the locators Kat72, 69 of 128. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. Layer 4 carries Katz 1970's nilpotence bound (Corollary 7.5). This rests on the README and its sources.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Katz's formula; Katz, Publ. Math. IHÉS 39 (1970), the nilpotence bound; Katz–Oda, J. Math. Kyoto Univ. 8 (1968), Gauss–Manin. Kat70's venue was read from its Numdam header; Kat72's and KO68's from DOI registry metadata.

## Not verifiable

- The source locators of §0.1 and §4.1 were not reopened: the change touches none of them, and the text of Kat72 is behind a paywall.

Automatic checks set aside as false positives: the 466 reports of TeX-style subscripts and superscripts outside code all lie inside inline code spans that wrap over a line end.

## Source issues

- none

## For the human reviewers

- none
