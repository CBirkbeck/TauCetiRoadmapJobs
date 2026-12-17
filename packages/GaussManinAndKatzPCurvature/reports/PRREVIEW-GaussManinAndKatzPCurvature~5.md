# Review of GaussManinAndKatzPCurvature (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `cb36662`. The change moves SchemeAndStackFoundations §2.18 out of the *Needs* line of §0.1, which does not use it, and into the *Needs* line of §4.1, whose spreading-out argument uses Tor-independent base change for the Hodge sheaves of a smooth projective family. This repairs the only remark left open by the previous review. All 13 supplier citations on the two rewritten lines resolve on `main` and state what is used, and the cited Stacks lemma has hypotheses that a smooth projective `π` satisfies. Accepted, with one small correction and no format notes, none blocking; nothing is left for the human reviewers.

## C01 — The *Needs* line of §0.1, which this change rewrites, leaves out the pinned Tau Ceti sheaves of relative `p`-forms, which already build §0.1(2) over an affine base

An implementer of §0.1 who follows its *Needs* line would build the sheaves `Ω^q_{X/S}` again from Mathlib's module-level `exteriorPower`, even though the sheaf-level construction is already in the library. The line now reads "Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`; DerivedDeRhamCohomology §§2.12, 2.19–2.21" (lines 180–181). At the pin, `TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean` declares the following, each for a scheme over `Spec R`:

- `TauCeti.AlgebraicGeometry.differentialForms`: the sheaf `Ω^p_{X/R}` in `X.Modules`, the sheaf exterior power of `Scheme.relativeDifferentials`.
- `FiniteLocallyFreeSheaf.rank_differentialForms_apply`: rank `n.choose p` for `X` smooth of relative dimension `n`.
- `isZero_differentialForms`: `Ω^p_{X/R} = 0` for `p > n`.
- `differentialFormsBaseChangeIso`: base change along any `R → S`.

Together these are §0.1(2)'s sheaves and three of its API bullets (smooth rank, vanishing above the relative dimension, arbitrary base change) in the case `S = Spec R`, without the differential. Mathlib has only the exterior power of a module. The sheaf version, `SheafOfModules.exteriorPower`, is Tau Ceti's (`TauCeti/Algebra/Category/ModuleCat/Sheaf/ExteriorPower/Basic.lean`).

The omission predates this change. The smallest repair: append to the line "Tau Ceti `TauCeti.AlgebraicGeometry.differentialForms`, `differentialFormsBaseChangeIso`, `isZero_differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply` (the case `S = Spec R`)".

## Previous findings

The previous review had no finding. Its three small corrections:

- C01 (SchemeAndStackFoundations §2.18 on the *Needs* line of §0.1): repaired. Line 181 now reads "DerivedDeRhamCohomology §§2.12, 2.19–2.21." and line 738 reads "SchemeAndStackFoundations §§0.8–0.9, 2.6, 2.18, 4.9, 4.12;". §4.1(3) is a section that uses what the contract cites §2.18 for (line 1060).
- C02 and C03 (the description of the pull request that merged this roadmap): moot, because that pull request has merged. This description lists "items about the titles and descriptions of the merged pull requests" under what it leaves out.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.1(3) through SchemeAndStackFoundations §2.18 `torIndependent_baseChange` (the added citation) | `π: ℙ¹_S → S`, `g: Spec κ(𝔭) → S`, `E = Ω¹` | `Lg^*Rπ_*Ω¹ = κ[−1]`; `Rπ'_*Ω¹_{ℙ¹_κ} = κ[−1]`; `π` flat, so the square is Tor-independent | agree; qcqs, Tor-independence and `DQCoh` all hold for smooth projective `π` | none |
| same, negative control | `f = g: Spec 𝔽_p → Spec ℤ` | `H^{−1}(Lg^*Rf_*𝒪) = Tor_1^ℤ(𝔽_p,𝔽_p) = 𝔽_p`; `Rf'_*𝒪_{X'}` has `H^{−1} = 0` | Tor-independence is needed; smoothness of `π` supplies it | none |
| §0.1 base change and smooth rank (the *Needs* line without §2.18) | `X = 𝔸²_S`, any `u: S' → S` | `Ω¹` free on `dx, dy` pulls back to free on `dx', dy'`; ranks `1, 2, 1, 0` for `q = 0..3` on both sides | underived module statements; no derived base change used | none |
| §0.1 Non-example 1 | `B = 𝔽_2[x]`, `f = x^n` | `d²(x^n t^m) = n(n−1)x^{n−2}t^{m+2} = 0` since `n(n−1)` is even; `t² ≠ 0` | holds | none |
| §4.1(1) and its Degeneration check, both directions of the iff | `[k —1→ k]`, `[k —0→ k]` in degrees 0, 1 | first: `d_1 = 1`, `H¹(F¹K) = k → 0` not injective; second: `d_1 = 0`, `k → k` an isomorphism | both conditions fail, then both hold | none |
| §4.1(2) `gr^i ≅ R^{m−i}π_*Ω^i`, `F^{m+1} = 0` | `ℙ¹` (`d = 1`), `m = 2`; an elliptic curve, `m = 1` | `ℙ¹`: `gr⁰ = R²𝒪 = 0`, `gr¹ = R¹Ω¹` rank 1, `gr² = 0`, `ℋ²` rank 1; curve: `1 + 1 = 2` | consistent | none |
| §5.2 sign (headline), Legendre Check | `p = 5`, `λ = 2`, `D = ∂_λ` | `G_5` at `λ = 2` is `[[1,1],[4,4]]`; θ coefficient `4`; `−4^5 = 1`; `ψ(2ω) = 2ω + 3η = v` | Check agrees with the universal `−1` | none |
| §0.4(3) Hochschild identity (source of §5.2's sign) | `p = 3`, `x = t`; `p = 2`, any `x` | `D²(t²) − t²D³(t) = 2`, `−(Dt)³ = −1 = 2`; `p = 2`: `D(xDx) − xD²x = (Dx)² = −(Dx)²` | holds | none |
| §0.4 Check | `𝔽_3[x]`, `D = ∂_x`, `g = x` | `(xD)³x^n = n³x^n = n x^n`; `−x·D²(x²)·D = −2xD = xD` | holds | none |
| §4.3(4) nilpotence bound (headline) | Legendre fibre `λ = 2`, `m = 1`, `h(1) = 2` | `ψ = [[1,1],[4,4]] ≠ 0`; `ψ² = [[5,5],[20,20]] ≡ 0` mod 5 | exponent 2, within `h(1) = 2` | none |
| §2.2(3) Cartier isomorphism (headline), its Check | `𝔸¹_{𝔽_3}` | `dx = d(x)` exact, so `C = 0`; `x²dx` not exact (the `x²` coefficient of `d(Σa_k x^k)` is `3a_3 = 0`), `C(x²dx) = dx'` | holds | none |
| §3.2 constant family (headline) | `Y = ℙ¹_T`, `X = Y ×_T S` | `ℋ²_dR(X/S) = 𝒪_S` with `∇_GM = d`, `ψ_p = 0` | matches `(g^*ℋ²(Y/T), d ⊗ id)` | none |
| Description: "§2.18 moves from the *Needs* line of §0.1 … to that of §4.1" | the diff at lines 181 and 738 | "; SchemeAndStackFoundations §2.18" removed at 181; "2.18" inserted between "2.6" and "4.9" at 738 | agree; no target statement changes | none |
| §0.1 *Needs* line against the pinned Tau Ceti | `differentialForms` and its lemmas | over `Spec R`: `Ω^p_{X/R}`, rank `n.choose p`, zero for `p > n`, base change | library input not cited | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | DerivedDeRhamCohomology §2.12 | yes | yes: the ordinary complex `DeRham.complex A B` with wedge and graded Leibniz | |
| §0.1 | DerivedDeRhamCohomology §2.19 | yes | yes: functorial maps of ordinary complexes, preserving wedge | |
| §0.1 | DerivedDeRhamCohomology §2.20 | yes | yes for `Ω•_(B/A) ⊗_A A′ ≃ Ω•_(B′/A′)` | its Künneth is for polynomial algebras; §0.1's general Künneth is §0.1's own API ([SP, Tag 0FMA]) |
| §0.1 | DerivedDeRhamCohomology §2.21 | yes | yes: universal strictly graded-commutative DGA with odd squares zero | |
| §4.1 | SchemeAndStackFoundations §0.8 | yes | yes: `generic_fibre_spreading`, étale coordinates | |
| §4.1 | SchemeAndStackFoundations §0.9 | yes | yes: limits, Noetherian approximation, `spreading_out_models` | |
| §4.1 | SchemeAndStackFoundations §2.6 | yes | yes: qcqs higher direct images, flat base change | |
| §4.1 | SchemeAndStackFoundations §2.18 | yes | yes: `torIndependent_baseChange` (`f` qcqs, Tor-independent, `K ∈ DQCoh`) and `projectionFormula` | the citation this change adds; Stacks, Lemma 36.22.5 checked |
| §4.1 | SchemeAndStackFoundations §4.9 | yes | yes: `theorem_on_formal_functions` | |
| §4.1 | SchemeAndStackFoundations §4.12 | yes | yes: `generic_flatness` | |
| §4.1 | JacobianChallenge §C.1 | yes | yes: coherent higher direct images under proper morphisms | |
| §4.1 | JacobianChallenge §C.2 | yes | yes: flat base change, semicontinuity, cohomology and base change | |
| §4.1 | ComplexComparisonPartII §C5.3 | yes | yes: `relativeHodgeBundles` over any `ℚ`-scheme | |

- Source locators checked against the text: 1. The lemma behind the moved citation is Stacks, Derived Categories of Schemes, Lemma 36.22.5 (08IB), printed p. 52 (Stacks08IB line 2368): `f` qcqs, `X` and `S′` Tor-independent, `E ∈ D_QCoh`. Venues were confirmed from the Numdam header (Kat70) and from DOI metadata (Kat72, KO68).
- Library declarations opened at the pin: six Tau Ceti declarations (`differentialForms`, `FiniteLocallyFreeSheaf.rank_differentialForms_apply`, `isZero_differentialForms`, `differentialFormsBaseChangeIso`, `SheafOfModules.exteriorPower`, `Scheme.relativeDifferentials`). A search found no exterior differential on scheme forms at the pin.
- Cross-roadmap citations resolved: 13, all on `main` at `cb36662` (table above). The PCurvature edit in this pull request touches only its *Downstream consumers* and drops no id cited here.
- Dependency check: `depcheck: 42 roadmaps, 155 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` (unchanged by this pull request) elaborates with no message, exit 0. It declares nothing, and its docstring names the four headlines (§2.2(3), §3.2, §4.3(4), §5.2) as not statable, which the pin still bears out.
- Changes outside the folder: only the fourteen folders the pull request owns; nothing else.

Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII. Affine `p`-curvature is PCurvature's and is cited here; affine connection carriers are CrystallineCohomology's (§CR.1.3, cited); CrystallineCohomology's crystalline Gauss–Manin connection (CR.7.3) is a different object. The characteristic-zero `GaussManin` interface is shared with ComplexComparisonPartII §C5.2, and `relativeHodgeBundles` is ComplexComparisonPartII §C5.3's and is cited. The change shares nothing new.

Source independence: changed passages only. The 2 changed passages (two *Needs* lines) hold only roadmap names and section numbers, so no source wording can be shared. The largest share of locators is Kat72, 69 of 128 in-text citations. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 is Katz's `p`-curvature formula (Katz 1972, Theorem 3.2), the input to his proof of the Grothendieck `p`-curvature conjecture for Picard–Fuchs equations. Lam–Litt 2025 (Theorem 4.2.1) restate it. Layer 4 carries Katz 1970's nilpotence bound (Corollary 7.5) and Wedhorn 2008's de Rham `F`-zips. This rests on the README and on Kat70, opened this round.

Scope: mainstream mathematics — Katz, Invent. Math. 18 (1972), Katz's formula; Katz, Publ. Math. IHÉS 39 (1970), the nilpotence bound; Katz–Oda, J. Math. Kyoto Univ. 8 (1968), Gauss–Manin. Kat70's venue was read from its Numdam header; Kat72's and KO68's from DOI registry metadata.

## Not verifiable

- The text of Kat72: the sources service finds its DOI paywalled, so only its venue was confirmed this round. No changed passage cites it.
- The source locators of §0.1 and §4.1 other than Stacks 08IB were not reopened, because the change touches none of them.

Automatic checks set aside as false positives: the 466 reports of TeX-style subscripts and superscripts outside code all lie inside inline code spans that wrap over a line end; a recount that joins such spans finds none.

## Source issues

- none

## For the human reviewers

- none
