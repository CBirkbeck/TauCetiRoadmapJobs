# Review of DivisibilityOfThetaDerivatives (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 240 changed lines since `30bd232`. I checked the ten new paragraphs *In standard terms*, the new Layer 6 and the new lines in the overview and scope against ThetaFunctionsAndUnitsOfCMLattices Layer 6 and WeilRepresentationsOnBanachSpacesOfData Layer 10 at this head, and recomputed their formulas. The mathematics of the change is correct. One finding blocks: 6.1 (a) states the formal group law of `y` and "Owned here" claims it, but ThetaFunctionsAndUnitsOfCMLattices §6.4 (b) already states the same law, so the law has two owners. There are also two small corrections and one format note, none blocking. For the human reviewers: the three published texts that the new passages cite could not be read legally.

## R01 (P2) — The formal group law of `y` has two owners: 6.1 (a) states it and "Owned here" claims it, while ThetaFunctionsAndUnitsOfCMLattices §6.4 (b) states the same law

As written, an implementer builds the law twice: here as `F_y`, from ThetaFunctionsAndUnitsOfCMLattices §3.6 (b), and in that roadmap as `Ê^y_C`, from the formal group of the Weierstrass curve. 6.1 (c) then has to prove that the two are equal. The README also disagrees with itself about the owner.

6.1 (a) (line 1620) asserts that there is exactly one `F_y ∈ 𝒪[[Y₀, Y₁]]` with `y(z₀ + z₁) = F_y(y(z₀), y(z₁))` and that it is a commutative formal group law over `𝒪`. ThetaFunctionsAndUnitsOfCMLattices §6.4 (b) at this head states `y(z₀ + z₁) = Ê^y_C(y(z₀), y(z₁))`, where `Ê^y_C` is a formal group law over `ℤ[a₁]` whose image under `ι` is integral. 6.1 (c) says itself that `F_y` is this series read through `ι_p`. The bullet under "Owned here" (line 1690) claims "the formal group law of `y` over `𝒪`". The introduction to Layer 6 (line 1583) gives "the ring `𝒪[[y]]`, its group law and the formal parameter `T`" to that roadmap's §6.4.

The smallest repair has two parts:
- In 6.1 (a), take the law from ThetaFunctionsAndUnitsOfCMLattices §6.4 (b) (`F_y := Ê^y_C` read through `ι_p`). The remark on uniqueness can stay. This section keeps as its own the clauses on the exponential, the invariant differential `dz` and the invariant derivation `d/dz`, and all of (b).
- Reword the bullet, for instance to: "the invariant derivation `d/dz` of the formal group law of `y` of ThetaFunctionsAndUnitsOfCMLattices §6.4, and the rate `γ_p` for the invariant derivatives of its functions (Layer 6)".

The *Needs:* line of 6.1 already cites §6.4 (b).

## C01 — The References list no longer matches the new citations of Shimura and Katz

The Shimura (1971) entry (line 1749) still says that Theorem 5.4 is used in 4.7 "without the reciprocity law". The new paragraph of 4.7 (line 1146) states the result with the Artin map, through ThetaFunctionsAndUnitsOfCMLattices §6.5. The Katz (1981) entry (line 1744) lists only 5.2, but the *Origin:* line of 6.1 also cites it.

Suggested wording: "(4.7: the section without the reciprocity law; its paragraph *In standard terms* with it, through ThetaFunctionsAndUnitsOfCMLattices §6.5)" for Shimura, and "5.2, 6.1" for Katz.

## C02 — The description says that every section other roadmaps use gains a paragraph *In standard terms*, but 5.5 does not

The description says: "Sections that other roadmaps use gain a paragraph **In standard terms.**" Here, NormsOfThetaLiftsAndExchangeIdentities uses 5.5 (Downstream consumers, lines 1668–1670). Its objects belong to the route: the least valuations `val₁₂` of products of copies of `θ` along a tight frame, with series of `𝒪[[y]]`. Yet 5.5 has no such paragraph.

Either add one to 5.5 (its reading is that of 5.2 through 6.1, and that of `θ` through 2.1), or qualify the sentence, for example: "Sections whose objects are particular to the route and that other roadmaps use gain …".

## N01 — In 6.1 the letter `g` names an arbitrary element of `𝒪[[y]]`, but 2.1 and the table of symbols fix `g := −log θ`

`−log θ` is not in `𝒪[[y]]` at the primes that do not split (2.3 (c)). Another letter, such as `G` or `h`, would avoid the clash.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of the rate in Katz's theorem over an unramified base? If so, which statement and page should 6.1 cite? No legal copy of Katz (1981) could be found, so I could not check this.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 *In standard terms*: `θ` through `σ_W` | exponent of `T¹_tσ` plus the Gaussian | `−πzt̄/A − s₂tz − s₂z²/2 = −η(2t)z/2 − s₂z²/2`, `η(2t)/2 = s₂t + πt̄/A`; `ζ_W(t) = η(2t)/2` by oddness | holds | none |
| 2.1: `g″`, square of `σ_{W,t}` | second logarithmic derivative | `g″ = s₂ + ℘(z + t)`, `g″(0) = s₂ + ℘(t)`; `σ_{W,t}² = (℘ − ℘(t))σ_W²` (classical `σ_i² = ℘ − e_i`) | holds | none |
| 2.1, 6.1 (c): point `(0, 0)`, `ξ̂` | negation `(x, −y − a₁x)`; chord through `(x₀, y₀)`, `(0, 0)` | `(0, 0)` is fixed by negation, so it has order 2; `P + (0, 0) = (1/x₀, −y₀/x₀² − a₁/x₀)`, `−x/y = x₀/(y₀ + a₁x₀) = z + O(z²)` | holds | none |
| 6.1 (a) | `y = z + O(z²)`, `x′ = 2y + a₁x` | uniqueness by compositional inverse; `dx/(2y + a₁x) = dz`; `d/dz` invariant; `n`-th derivative `n!·coeff_n` | true; law duplicates ThetaFunctions §6.4 (b) | R01 |
| 6.1 (b), lower bound | `n = 0, 1`, general `n` | `n = 0`: `max(0, −1) = 0`; `n = 1`: `max(0, γ_p − 1) = 0`; `v(n!c_n) ≥ v(n!) − nρ_p ≥ nγ_p − ⌊log_p n⌋ − 1` | holds | none |
| 6.1 (b), bounds against each other | `p = 13` inert, `n = 169`; `p` split; `p = d`, `n = d` | 13: lower `13.08 − 3 = 10.08`, upper `13.08` (5.2 route gives `168γ = 13.0`); split: `0`, `0`; `d`: lower `0`, upper `≈ ½` | consistent | none |
| 6.1 closing: heights, `γ_p` | `p = 2, 3, 5, 7, 11` | `d ≡ 7 (mod 8)`: 2 splits; odd `p ∣ q₀/2`: `−d ≡ 1 (mod p)`, split; `γ_p = 0` there; inert `p/(p² − 1)`; `p = d`: `1/(2d − 2)` | holds | none |
| 4.1 *In standard terms*: scaling the measure | `μ ↦ cμ` | unit vacuum `φ_e/√c`; `⟨ϱ(x)φ_e/√c, φ⟩_{cμ} = √c·`old; so `ℐ_𝒳` gains `c^{1/2}`, `|𝔠_𝒳| = c^{1/2}` (Weil §10.6) | holds | none |
| 4.1: modulus one, not a unit | `(3 + 4i)/5`, `p = 5` | `(3 + 4i)(3 − 4i) = 25`; with `i ≡ 3 (mod 5)`, `v(3 + 4i) = 2`, so `v((3 + 4i)/5) = 1` | holds | none |
| 4.2 *In standard terms* | `d = 7`, `h = 1` | `γ + log 2π − Σχ(a)log Γ(a/7) = 0.015636`; class mean `1.426502` both sides; `4π·Im τ·|Δ(τ)|^{1/6} = 4.164107 = 7^{−1/2}∏Γ(a/7)^{χ(a)}` | holds | none |
| 4.2: `Ω` and the area | algebra with §6.6 (c) | `exp(γ − L′/L(1)) = (2π)^{−1}∏Γ^{χ/h}`; `Ω = rd_E^{−1}∏Γ(a/d)^{χ(a)/h}`; area·`|σ(u)|² = πd^{−1/2}∏Γ^{χ/h}` | holds | none |
| 4.7 *In standard terms* | ThetaFunctions §6.5 (b) | `β = (ϱκ)^{−1}`, `ϱ ∈ K^×`, Artin map trivial on `K^×`: `art(β^{−1}) = art(κ) = σ` | holds | C01 (References) |
| 4.6, 4.8 *In standard terms* | intertwining `ℐ_𝒳∘ϱ_𝒳 = ϱ∘ℐ_𝒳` | `ϱ_f(x)θ° = ℐ_𝒳(semi(x)ϱ_𝒳(finVec x)c_vac^nφ_vac)`; `θ°(finVec x) = c_vac^n𝔠_𝒳ϑ_𝒳(ϱ_𝒳(finVec x)φ_vac)` | holds | none |
| 4.10 *In standard terms*: counterexample | `p = 2`, `μ = dz`, `Q = z²`, `m = N = 1`, `H = 1` | `θ(dz)`: `−d²g″(0)`, integral (`√−d` unit at 2); `σ_{W,t}(dz)`: `−d²a₁²/12`, `v₂ = −2` (`a₁` unit as `|a₁⁴ − 64| = 1`) | holds | none |
| 4.10: derivative against coefficient | `Q = z^k` | jet `= k!·coeff_k`; coefficient bounds are those of (b), (c) less `v(k!)` | holds | none |
| 4.11, 5.6 *In standard terms* | data of the finite part | `F` = Taylor series of `Θ_f(c𝔱_E z)`, `Θ_f = 𝔠_𝒳e^{|z|²/2}ϑ_𝒳(ϱ_𝒳(z)φ)`; `Ψ_{𝔪,y₀} = v_1 ⊗ (Ψ̃·vac)` (Weil §§6.1, 10.4 (b)) | holds | none |
| 5.2 *In standard terms* | with 6.1 (b) | upper `nγ_p`, lower `nγ_p − ⌊log_p max(n, 1)⌋ − 1`: gap as stated | holds | none |
| Headline (1), 3.3 | read through 4.11's paragraph | statement unchanged; standard reading carries `𝔠_𝒳` into the normal form | consistent | none |
| Headline (2), 4.10–4.11 | rows above | bounds read on `𝔠_𝒳·e^{|z|²/2}ϑ_𝒳`; `v(ι_p𝔠_𝒳)` unknown, so the constant stays in, as the text says | holds | none |
| Headline (3), 5.6 (e) | upper bound with `𝔠_𝒳` | bounds `c_vac^{12}∏l_τ!·coeff` of `𝔠_𝒳e^{|z′|²/2}ϑ_𝒳`; dropping `𝔠_𝒳` would shift the bound by `v(ι_p𝔠_𝒳)` | holds as stated | none |
| Sample 4.4 (b), 2.4, 5.5, cited by changed text | consistency | 4.1's Taylor-series claim is 4.4 (b); 4.11 uses 2.4's normal form unchanged; 5.6's input is 5.5 | consistent | C02 (5.5) |

- Source locators checked against the text: none. The three published sources the changed text cites are not legally readable.
- Cross-roadmap citations resolved (22 sections, all found): ThetaFunctionsAndUnitsOfCMLattices §§2.2 (d), 3.2 (a)(b), 3.5 (c), 3.6 (b), 4.3 (f), 5.2, 5.3, 5.5, 6.1 (a)–(c), 6.2 (a)(c), 6.4 (a)(b)(d)(e), 6.5 (b)(c), 6.6 (b)(c) and WeilRepresentationsOnBanachSpacesOfData §§6.1, 10.1 (b)(d), 10.2 (a)(c), 10.4 (b), 10.6 (b)(c), 10.7 (c), all at this head; ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 (a) and TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1 (e), on main.
- Library declarations opened: none needed. The change adds no Lean names, and `Suggested.lean` is unchanged.
- Record: all five layers of the README at `30bd232` are kept with their ids and titles; no item is removed; Layer 6 is new.
- Dependency check: 45 roadmaps, 386 edges, 0 problems (no upward or cyclic line).
- Elaboration: `Suggested.lean` elaborates with no messages (it states nothing; its docstring names the three headlines as not statable).
- Changes outside the roadmap folders of this pull request: none.
- Numerics: the Chowla–Selberg identities for `d = 7` (three values above).

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (shares the formal group law of `y`, whose owner should be its §6.4 (R01), and the comparisons of `σ`, `θ`, complex multiplication and Chowla–Selberg, owned there and cited here); WeilRepresentationsOnBanachSpacesOfData (shares the Schrödinger model, `ℐ_𝒳` and the theta distribution, owned in its Layer 10 and cited); DeterminantsOfThetaLiftChains (nothing shared; it uses Layer 1); RiemannHypothesisForDirichletLFunctions, open revision (its TaylorBoundsAndDepthsOnHeightTwoFormalGroups owns Legendre's bound, which is cited; its rate `γ_LT` for the height-two Lubin–Tate law is a different object from 6.1 (b)).

Source independence: changed passages only; 12 changed passages compared with the supplier texts they restate (ThetaFunctionsAndUnitsOfCMLattices Layer 6, WeilRepresentationsOnBanachSpacesOfData Layer 10, both project text), and with no external source, since Katz 1981, Chowla–Selberg 1967 and Shimura 1971 are not readable; no source wording found. Largest share of locators: [ShortProof], 36 section lines; no published source exceeds 6. Contents: Layer 6 has no counterpart in [ShortProof], which states no comparison; arrangement independent.

Research link: the change ties the route's objects to the classical theory of CM elliptic curves: Weierstrass σ, the formal group and divisibility of invariant derivatives (Katz 1981), Shimura's main theorem (1971), Chowla–Selberg (1967). The bounds sit beside Bannai–Kobayashi (2010) and Bannai–Kobayashi–Yasuda (2017). Rests on the README: overview, 2.3, 5.2, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found, so the attribution in the *Origin:* line of 6.1 is unchecked.
- Chowla and Selberg (1967), Crelle 227: only the publisher's landing page is reachable, so the description of their formula in 4.2's paragraph is unchecked against the text. It agrees with the d = 7 computation above.
- Shimura (1971), Theorem 5.4: a book with no legal copy. The Artin-map normalisation in 4.7's paragraph is checked only against ThetaFunctionsAndUnitsOfCMLattices §6.5.

Automatic checks set aside as false positives: the seven TeX-syntax hits at lines 632–633 lie inside one code span, the untouched formula for `D_p(κ)` in 3.1, which runs across a line break; the scanner reads it line by line.

## Source issues

- none

## For the human reviewers

- Not tested: the three published texts that the changed passages cite (Katz 1981; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally. Their wording and locators were not compared with the new text.
- Scope: every target "particular to this proof" takes as its reference [ShortProof] (References, line 1734). This is a Lean repository (github lsernau/grh-lean) described as a formalisation of RH and GRH, not a refereed publication. The change adds no such target.
