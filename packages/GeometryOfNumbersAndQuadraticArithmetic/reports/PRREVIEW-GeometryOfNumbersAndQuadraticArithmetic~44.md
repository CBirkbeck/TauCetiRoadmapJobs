# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 397 changed lines since `2eed295`. Checked: the previous review's remarks (its correction, the `gap:finite-quadratic-arf` tokens, is repaired: the overview, §6.8 and the GeometricTopology contract now cite GeometricTopology Layer 4.3.1, **Finite quadratic Arf algebra**; its format note concerned narrowed spectra-comparison citations that this head does not contain), every statement, Check and supplier citation of the twenty new sections and of the extended 2.9.2, 35 source locators, and the two new Lean declarations with the elaboration. The mathematics of the new sections holds up; the one finding is that nineteen of the twenty new sections, the extended 2.9.2 and both new Lean declarations restate, section by section, theorems that HermitianFormsAndLattices owns on `main` and that other roadmaps cite there, and this pull request does not move that ownership. There are two small corrections and two format notes, none blocking, and one licence question in untouched text is left for the human reviewers.

## R01 (P2) — The new hermitian sections duplicate HermitianFormsAndLattices on `main`

After the merge, `main` would have two owners for Landherr's theorem, the hermitian Witt theory, the local classification, the hermitian lattice theory over local fields, special genera, neighbours and hermitian local densities. A consumer could then cite either copy, and the two copies would drift apart.

`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md` is on `main` at the merge base, and this pull request leaves it unchanged. It owns the theorems in the right-hand column below, and each section in the left-hand column restates one of them, mostly clause for clause (for 2.9.3a even the Checks nearly coincide). Of the new sections, only 2a.5 restates nothing there: §5.9 of that roadmap is a special case of it.

| new section here | HermitianFormsAndLattices on `main` |
|---|---|
| 2.9.3a Witt's theorems | §1.1 |
| 2.9.2 as extended (multiplicative on sums, every field with involution) | §1.4 |
| 2.12.1 Witt decomposition | §1.2 |
| 2.12.2 Jacobson's theorem | §1.3 |
| 2.12.3 local classification | §2.1 |
| 2.12.4 Witt index formula | §2.4 |
| 2a.1 "Landherr's theorem: the Hasse principle" | §3.1, same heading |
| 2a.2 "Landherr's theorem: existence with prescribed local invariants" | §3.2, same heading |
| 2a.3 "Coherent and incoherent collections" | §3.4, same heading |
| 2a.4 | §3.5 |
| 2.2.6 gluing, 2.7.4 dual, scale, norm and volume | §4.0, including its gluing items (f), (g) |
| 2.5.7 index over a DVR | §4.0b |
| 2.7.5 Jordan splittings | §4.1 |
| 2.7.6 unimodular lattices | §4.2 |
| 2.7.7 norm-maximal lattices | §4.4 |
| 2.4.7 special genera | §5.3 |
| 2.4.8 neighbours | §5.4 |
| 3.2.8 local densities | §6.1 |
| 3.2.9 their values | §6.1a |

The Lean targets are duplicated too. HermitianFormsAndLattices' `Suggested.lean` on `main` already declares `hermitian_congr_iff_forall_place` and `exists_hermitian_localizations_iff`. Up to the names of the variables (F, H, P there; K, M, B here), their statements are those of the two declarations this pull request adds to section `Landherr`.

Other roadmaps on `main` consume these sections at HermitianFormsAndLattices:
- `ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms` cites its §3.1 for Landherr's theorem (lines 70, 749, 769, 774, 812 and its *Needs:* at 818);
- HermitianFormsAndLattices' own Scope and ownership names §3.1–3.2 as what PELModuliPartII takes from it, and §2.1(a), (b) as what EndoscopicTransferAndUnitaryTraceComparisonPartII takes.

Meanwhile this README's Scope and ownership now claims the special genera, Kneser's neighbours, Layer 2a, the hermitian Witt theory, the Jordan, unimodular and norm-maximal lattices and the hermitian local densities.

The repair has to go in HermitianFormsAndLattices. That roadmap builds on this one (its lines 57–58 name this roadmap as the owner of hermitian spaces over a field with involution, and its 1.1 and 1.4 cite §2.9 and 2.9.2 here), so this README cannot cite it. HermitianFormsAndLattices' sections must rest on the new sections instead. Either of these would fix the finding:

- (a) Carry into this pull request the HermitianFormsAndLattices change that makes each listed section a corollary of its section here. It would keep that roadmap's ids, and keep its statements where consumers rely on them. Resolve the duplicate pair of Lean declarations: one copy states the target, and the other names it as its source or is removed. Add HermitianFormsAndLattices to this README's Downstream consumers.
- (b) Remove from this pull request the nineteen sections, the extension of 2.9.2, 2a.5 (which rests on 2a.1) and the matching ownership claims, and leave them for the change that moves the ownership.

Open #3027 contains this folder's README and `Suggested.lean` byte for byte, together with the HermitianFormsAndLattices conversion. There, §3.1 becomes a corollary of 2a.1 here, and the other listed sections get *Corollary of:* lines naming 2.2.6, 2.4.8, 2.5.7, 2.7.5–2.7.7, 2.9.2, 2.9.3a, 2.12.1, 2.12.3, 2.12.4, 2a.2–2a.5, 3.2.8 and 3.2.9. Merging that conversion in the same step as this pull request would repair the README part of the finding. It would not repair the duplicate Lean pair, because #3027 leaves HermitianFormsAndLattices' `Suggested.lean` declarations unchanged.

## C01 — ReductiveGroups §9D.10 is added by three open pull requests

Sections 2.4.7 and 2.4.8, the Layer 2 Dependencies and the supplier contracts cite ReductiveGroups 9D.10, "Unitary groups of Hermitian spaces". This pull request adds that section (ReductiveGroups README line 6269 at this head). #3027 adds the same section under the same id. #6318 uses 9D.10 for a different section, "Inner twists over an arbitrary field" (line 5819 at its head). The second to merge renumbers its addition and its citations.

## C02 — The description leaves out part of this folder's change

The description counts the twenty sections but leaves out the following changes to this folder:
- nineteen of the twenty sections restate the HermitianFormsAndLattices sections listed in R01;
- 2.9.2 is extended to every field with involution, with the determinant multiplicative on orthogonal sums;
- the §2.9 heading and its standing hypotheses become "over fields with involution and over local fields";
- 2.9.1 now needs Mathlib `Algebra.norm`;
- the `gap:finite-quadratic-arf` tokens are replaced by citations of GeometricTopology Layer 4.3.1.

Wording that would be right: "Adds twenty sections (2.2.6, 2.4.7, 2.4.8, 2.5.7, 2.7.4–2.7.7, 2.9.3a, 2.12.1–2.12.4, Layer 2a, 3.2.8, 3.2.9); all but 2a.5 take over sections HermitianFormsAndLattices owns on `main`. Extends 2.9.2 and the standing hypotheses of §2.9 to every field with involution. Replaces `gap:finite-quadratic-arf` by GeometricTopology Layer 4.3.1."

## N01 — "of one dimension" in the overview reads as "one-dimensional"

The overview (line 13) says Layer 2a treats "a family of local hermitian spaces of one dimension". It means one common dimension n, not dimension one, so it would read better as "of one common dimension n".

## N02 — The new *Needs* lines cite `localize` under 2.2 rather than 2.2.2

This pull request sharpens the *Needs* line of 2.2.5 to "2.2.2 `IntegralQuadraticLattice.localize`" (line 364). The two lines it adds, under 2.2.6 (line 373) and 2.7.4 (line 591), still write "2.2 `IntegralQuadraticLattice.localize`"; they would read 2.2.2. Untouched text: 2.2.3 and 2.2.4 (lines 344, 354) use the same older form.

## Questions for the author

- Is this pull request meant to land this folder's half of #3027 ahead of the HermitianFormsAndLattices half? If so, which pull request carries the conversion R01 asks for? The description says only that the rest of #3027 keeps the sections it adds to the RiemannHypothesisForDirichletLFunctions roadmaps.

## Verified sound

| statement | instances tried | README value | computed value | result | change |
|---|---|---|---|---|---|
| 2.2.6 gluing | R = ℤ, L = ℤ, `Λ_2 = 2ℤ_(2)`; `Λ_p = pℤ_(p)` at every p | 2ℤ; no lattice | `⋂ = {x : v_2 ≥ 1, v_p ≥ 0} = 2ℤ`; `⋂ = {x : v_p(x) ≥ 1 ∀p} = 0` | holds | R01 |
| 2.4.7 special genera | n = 1; n = 0, E = ℚ(i) | special genera = classes; n = 0 excluded | SU trivial at n = 1; `U(1)(ℚ)` countable, `U(1)(𝔸_f)` not, so det not onto | holds | R01 |
| 2.4.8 Check | split w, Λ′ in relative position (1, −1) | lengths 1 and 2 | `Λ/(Λ∩Λ′)` length 1, plus 1 from the duals `Λ^*`, `Λ′^*`: 2 | holds | R01 |
| 2.5.7 index | `A = R²`, `B = R ⊕ π²R`, `C = π^(−1)R ⊕ πR`; V = K | 2, −2, 0; `idx(R, πR) = 1` | 2; `0 − (1+1) = −2`; via `A∩C`: `1 − 1 = 0`; 1 | holds | R01 |
| 2.7.4 norms | hyperbolic plane over `ℚ₂(i)`, `ℚ₂(√−3)`; unramified line `H(e,e) = π` | `2ℤ₂`, `ℤ₂`; `L^∨ = π^(−1)L` | `Tr(a+bi) = 2a`: `2ℤ₂`; `Tr ω = −1`: `ℤ₂`; dual `π^(−1)L`, volume `πO` | holds | R01 |
| 2.7.5 Checks | ramified q odd, rank-one 𝔓-modular; plane over `ℚ₂(i)` | none exists; plane does not split | `v_𝔓(H(x,x))` even; every `H(x,x) ∈ 𝔫 = 2ℤ₂ ⊊ 𝔰 = O_F` | holds | R01 |
| 2.7.6 Checks | split line, bases e, `(π,1)e`; `ℚ₃(√−3)` residue forms; `diag(1, π)` unramified | dets 1, π; `x²+y²` anisotropic, `x²+2y²` isotropic; none | `N(π,1) = π`; −1 nonsquare mod 3, `1+2 = 0`; odd valuation | holds | R01 |
| 2.7.7 Checks | ramified q odd, `H(e,f) = π_F^(−1)`; `ℚ₂(i)`, `π_F = 1+i` | norm `O_{F₀}`, index q; norm in ℤ₂ | `Tr(𝔇^(−1)) = O_{F₀}`, `H(π_F e, f) = −1`, index `|k_F| = q`; `Tr(c(1+i)/2) = x − y ∈ ℤ₂` | holds | R01 |
| 2.9.2 determinant | ℍ; `ℍ^r ⊥ ⟨a⟩`; `⟨3⟩` over `ℚ(i)` | −1; `(−1)^r a`; nontrivial | `0·0 − 1·1 = −1`; block diagonal; 3 is not a sum of two rational squares | holds | R01 |
| 2.9.3a Witt | `𝔽₄/𝔽₂`, `(1,1)`; trivial involution; `ℂ/ℝ` skew line; `ℚ(i)` | `h = 0`; no orthogonal basis; `i|x|²`; `⟨2⟩ ≅ ⟨1⟩` | `1+1 = 0`; `x₁x₂ − x₂x₁ = 0`; `i x̄x`; `N(1+i) = 2` | holds | R01 |
| 2.9 (sampled target) | KSS §3.2; Kirschmer 2016 Def. 2.1.3 (5), Thm 2.1.4 | determinant modulo norms; orthogonal basis | Kirschmer p. 13 defines det in `K^×/N(E^×)`; Thm 2.1.4, p. 13, orthogonal basis | holds | none |
| 2.12.1 decomposition | `⟨1, −1⟩`; `⟨1, 1⟩` over `ℚ(i)` | isotropic `(1,1)`; anisotropic | `1 − 1 = 0`; `N(x) + N(y) ≥ 0` with equality only at 0 | holds | R01 |
| 2.12.2 Jacobson | `ℂ/ℝ`, `⟨1, −1⟩`; `ℚ(i)`, `⟨1⟩, ⟨2⟩, ⟨3⟩` | `⟨1,1,−1,−1⟩`; iso, iso, not | `⟨1,1⟩⊗⟨1,−1⟩`; `(x+y, x−y)`; `x²+y²` misses 3 over ℚ | holds | R01 |
| 2.12.3 local classification | inert `ℚ₃(i)`; dyadic `ℚ₂(i)` | −1 a norm, 3 not, `⟨1,3⟩` anisotropic; 3 not a norm | norms = even valuation; `−det = −3` not a norm; `(3, −1)₂ = −1` | holds | R01 |
| 2.12.4 sign | `ℍ^r`; n = 2 | `sgn = 1`; `χ(−det)` | `r(2r−1) ≡ r (mod 2)`; `(−1)^1 det` | holds | R01 |
| 2a.1 Checks | `ℚ(√−3)`: `⟨1,1⟩` vs `⟨1,2⟩`; `ℚ(i)`: `⟨1⟩` vs `⟨3⟩` | not isometric at 2 and 3; not isometric | 2 inert, odd valuation; `(2, −3)₃ = (2/3) = −1`; 3 not a norm at 3 | holds | R01 |
| 2a.2 Check | `ℚ(√−3)`, `⟨1, 2⟩`, n = 2 | classes nontrivial at 2 and 3, product 1 | `(2, −3)₂ = −1` (−3 ≡ 5 mod 8); `(2, −3)₃ = −1`; elsewhere 1 | holds | R01 |
| 2a.3 Check | `⟨1,1⟩` over `ℚ(i)`, then change ∞, then 2 | anisotropic at 2, hyperbolic at odd p; incoherent; coherent (ℍ) | `(−1, −1)₂ = −1`; −1 a norm at odd p; one change, then two | holds | R01 |
| 2a.4, 2a.5 Checks | `⟨1,1,−1⟩`, `⟨1,1,1⟩`; lines `Ee₁`, `E(e₁+e₂)`, `E(e₁+e₂+e₃)` | isotropic, not; same orbit, other orbit | `(1,0,1)` isotropic, definite at ∞; values 1, 2, 3; 3 not a norm at 3 | holds | R01 |
| `hermitian_congr_iff_forall_place` | n = 0; complex place; identical to HFL's declaration | both sides true; split there | empty matrices, det 1; `E ⊗ ℂ ≅ ℂ × ℂ`; same statement up to names | holds | R01 |
| `exists_hermitian_localizations_iff` | K = ℚ, E = ℚ(i), n = 1, `M_2 = M_3 = (3)`, else `(1)` | count even ⇒ global M | non-norm at 2 (`(3,−1)₂ = −1`) and 3 only: 2 places, M = (3) | holds | R01 |
| 3.2.8 Checks | ramified q odd `xx̄ ≡ 1`; unramified n = 1; `x̄y/3` over `ℚ₃(i)`, `X = 1 + 3^N` | `2q^N`, β = 2; `1 + q^(−1)`; valuation N − 1 | kernel `q^(2N)(1−1/q)/(q^N(1−1/q)/2) = 2q^N`; `(q+1)/q`; `(2·3^N + 3^(2N))/3` | holds | R01 |
| 3.2.9(a) unramified `ℚ₂(√−3)` | `⟨1⟩⊥⟨2⟩` mod 2, 4, 8; `⟨1,1⟩` mod 2, 4 | 48, 1152, 18432; 9/2; 9/8 | enumerated 48, 1152, 18432 (normalized 3, 9/2, 9/2); 18, 288 (9/8); `2·(3/2)² = 9/2` | holds | R01 |
| 3.2.9(a) rank 3 | `⟨1⟩⊥⟨2⟩⊥⟨4⟩` over `ℚ₂(√−3)` mod 8 | normalized 108 | enumerated 14495514624 solutions, `/2^27 = 108`; formula `w = 5`, `2^5(3/2)³ = 108` | holds | R01 |
| 3.2.9(a) split q = 3 | `⟨1, 9⟩`, `⟨3, 9⟩` mod 27 | 4, 108 | counts 2125764, 57395628, normalized 4, 108; `9(2/3)² = 4`, `243(2/3)² = 108` | holds | R01 |
| 3.2.9(b) ramified `ℚ₃(√−3)` | `⟨1,1⟩`, `⟨1,2⟩` mod 3, 9; `⟨1,1,1⟩` | 8/3, 4/3; 16/9 | counts 216, 17496 and 108, 8748; `|O₂^∓(𝔽₃)|/3`; `2(1 − 1/9)` | holds | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2a.1 | GlobalQuadraticForms 6.3, 4.3; 6.1 in a Check | yes | yes | Hasse–Minkowski isometry, the quadratic Hasse norm adapter, scalar representation |
| 2a.2, 2a.3 | GlobalQuadraticForms 4.1 item 3 | yes | yes | localized product formula and sign prescription; `TauCeti.hilbertSymbol_productFormula`, `exists_hilbertSymbol_eq_ite` resolve at the pin |
| 2.12.2 | QuadraticFormInvariants Layers 0 and 1 | yes | yes | diagonal calculus; Witt cancellation |
| 2.7.6, 2.12.3 | ClassFieldTheory §6.1 (Layer 6) | yes | yes | `localArtinEquiv`, `localArtinMap_unit_of_unramified`, `localArtinMap_eq_frobenius_pow_valuation` (ClassFieldTheory README, finite local reciprocity) |
| 2.4.7 | AdelicAlgebraicGroups Layer 1, §3.4 *class-number-finite*, §4.2 *strong-approximation-sufficiency* | yes | yes | §4.2's hypotheses (simply connected, absolutely almost simple, `G_S` noncompact) are the ones 2.4.7's proof verifies |
| 2.4.7, 2.4.8 | ReductiveGroups 9D.10 | yes, added by this pull request | yes | SU(V) simply connected form of `SL_n`, det smooth surjective; id collision (C01) |
| §6.8, GeometricTopology contract | GeometricTopology 4.3.1 | yes | yes | replaces `gap:finite-quadratic-arf` |
| 2.4.1 | GlobalQuadraticForms Layer 6 (6.3) | yes | yes | unchanged passage of the altered §2.4; isometry over a number field from isometry at every place |
| 2.4.1 | QuadraticFormInvariants Layer 6 | yes | yes | unchanged passage; classification over a nonarchimedean local field with 2 invertible |
| 2.4.2 | QuadraticFormInvariants Layer 6 (6A) | yes | yes | unchanged passage; odd residue characteristic square classes `1, u, π, uπ` |
| 2.4.5 (in 2.4) | SpinRepresentations Layer 2 (2.2), of the RepresentationTheory family | yes | yes | unchanged passage of the altered §2.4; `CliffordAlgebra.spinToSpecialOrthogonal Q` into SO(Q) over a commutative ring with 2 invertible, so at every finite place |
| 2.9.4 | QuadraticFormInvariants Layer 4 (4A) | yes | yes | unchanged passage of the altered §2.9; the Witt ring `W(K)` of a field with 2 invertible |
| 2.9.6 | QuadraticFormInvariants Layer 9 (9A) | yes | yes | unchanged passage; Scharlau transfer along a nonzero functional |
| 6.8 (`rationalFormationParity`) | QuadraticFormInvariants Layer 1 | yes | yes | unchanged passage of the altered §6.8; hyperbolic plane and Witt decomposition over ℚ |

- Every Check bullet of the 20 new sections and the rewritten 2.9.2 was recomputed by hand. The proofs of 2.4.7, 2.4.8, 2.7.6, 2.7.7, 2.12.3 and 2a.2 were followed step by step.
- 14 congruence counts for 3.2.9 were recounted by exhaustive enumeration, over `ℚ₂(√−3)`, `ℚ₃(√−3)` and the split algebra at q = 3; the rank-3 count modulo 8 used the reduction of columns to `O/8 × O/4 × O/2`. The formula of 3.2.9(a) also agrees with the exponent of Kirschmer 2016, Theorem 4.2.4.
- 35 source locators in the changed passages were checked against the text: Kirschmer 2016, 27 (among them Def. 2.1.3, Thm 2.1.4, Prop. 2.1.5, Thm 2.4.1, Def. 4.2.2, Thm 4.2.4, Lemma 4.2.5, Cor. 5.1.4, Thm 5.4.14); Voight 2026, 4 (Thm 9.4.9, Lemma 9.5.3, Def. 9.6.1, Lemma 9.6.4); Stacks, 3 (02MG, 02MH, 02MI); KSS, 1 (§3.2).
- Library and roadmap names opened at the pins and on `main`: `TauCeti.hilbertSymbol_productFormula` and `exists_hilbertSymbol_eq_ite` (`NumberTheory/QuadraticForm/Global/`), `GlobalNumberFields.weakApproximation_denseRange` (`NumberField/Global/Approximation/Weak.lean`); 14 cross-roadmap citations resolved (table above).
- Two new Lean declarations: their statements render 2a.1 and 2a.2, every binder is explicit in the signature (the section has no `variable`), and neither closes by one tactic. `Suggested.lean` elaborates with 23 `sorry` warnings and no error.
- Automatic checks: all passed, the only note being a bare `import Mathlib` (form). Dependency check: `depcheck: 37 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Record kept: the merge-base README's 7 layers and every item keep their ids and subjects; the renamed §2.9 heading anchor is linked from nowhere on `main` or in an open pull request. No change outside the pull request's own folders.
- Open pull requests touching this folder: #2772 and #5417 merge cleanly; #4629 conflicts only in another folder; #3027 carries this folder's text unchanged. None drops an id this README cites.

Overlap check: read HermitianFormsAndLattices (on `main` and in #3027), HermitianKTheoryOfPoincareCategories and GeneralAlgebraicKTheory. Every object shared with HermitianFormsAndLattices is listed in R01 (Landherr's theorem, hermitian Witt theory, local classification, hermitian lattices over local fields, special genera, neighbours, hermitian local densities); its owner on `main` is HermitianFormsAndLattices. Nothing in the change is shared with the other two.

Source independence: changed passages only. A shared-phrase scan (nine words or more) against Kirschmer 2016, Voight 2026, KSS and Gan–Hanke–Yu 2001 found only bibliographic strings in common, and 14 passages were compared by hand with 4 sources, none shared. Kirschmer 2016 has the largest share of the changed locators, 27 of 35. Contents compared with Kirschmer 2016: the order of Layer 2a does not follow its chapters, and the order of 2.7.4–2.7.7 is fixed by their *Needs* lines.

Research link: Layer 4 ends in Oppenheim-type theorems (Margulis; Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (1988), and Layer 6 in Schlichting's hermitian K-theory (2010). The new Layer 2a and 2.4.7 supply Landherr's theorem (1936) and Shimura's special genera (1964), on which the masses of hermitian lattices rest (Gan–Hanke–Yu 2001; Kirschmer 2016). Rests on the README's summary and references and on Kirschmer 2016.

## Not verifiable

- Not read (no legal copy at hand; cited by locator only): Scharlau 1985, Knus 1991, Jacobowitz 1962, Jacobson 1940, Shimura 1964, Landherr 1936, Gan–Yu 2000, Hironaka 1998, Braun 1941, Kudla 1997, Harris–Kudla–Sweet 1996, Kneser 1957, Hoffmann 1991, Schiemann 1998, O'Meara 1963. Where Kirschmer 2016 quotes one of them (Gan–Yu 2000, Theorem 7.3; Shimura 1964, Theorems 5.24 and 5.27), the quoted statement was checked against the README.
- The count modulo 16 for `⟨1⟩ ⊥ ⟨2⟩ ⊥ ⟨4⟩` in the Checks of 3.2.9 was not enumerated: about 10⁹ column pairs. The count modulo 8, 108, was.
- Of the seeded sample, only 2.9 lies in the changed text. The other fourteen targets (2.1, 2.11, 3.3, 4.1, 4.2, 4.4, 6.1, 6.1b, 6.6, 6.6a, 6.7, 6.9, 6.10a, 6.12) lie in untouched text the change does not affect, and were not re-read this round.

## Source issues

- **Misprint** in Kirschmer2016 at Corollary 5.1.4(2), p. 74: the source says some lattice M in the special genus of L agrees with L away from p, which M = L satisfies trivially; it should be that every class in the special genus contains a lattice agreeing with L away from p, as the proof shows; affects nothing.

## For the human reviewers

- Licence: README line 2135 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's.
