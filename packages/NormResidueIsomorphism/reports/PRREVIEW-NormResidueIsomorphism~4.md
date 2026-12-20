# Review of NormResidueIsomorphism (pull request #7211 at 01a1800)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is sound. §5.1 now extends the `φᵢ` to pointed motivic spaces through the resolution and the motive of UnstableMotivicHomotopyTheory, with smooth simplicial schemes allowed infinite disjoint unions as terms, and §5.2 finds the constant `λ = 1` by a computation that I redid. There is one small correction (the resolution that takes values in smooth simplicial schemes is the radditive one of UnstableMotivicHomotopyTheory §0.3), no format note, one question carried over, and nothing for a human to decide.

## Deferred findings

- D01 — stands

## C01 — The resolution `L_*` of §0.2 has terms that are coproducts of representable presheaves, which are not smooth schemes; the one with values in smooth simplicial schemes is `L^res` of UnstableMotivicHomotopyTheory §0.3

The route of the last item of §5.1 (lines 832–836) says that `L_*` "takes values in simplicial objects whose terms are coproducts of representables, that is, in smooth simplicial schemes". A coproduct of representables taken in presheaves is not the presheaf of the disjoint union: on `U = U₁ ⊔ U₂`, `(h_c ⊔ h_d)(U)` has the two kinds of maps that send all of `U` to one of `c`, `d`, and `h_{c ⊔ d}(U)` has four. The two agree after the radditive reflection, and UnstableMotivicHomotopyTheory §0.3 (targets 6 and 7) states exactly this: `L^res = (L_*)^rad` takes values in simplicial objects of `(Sm/k)^ind`, with the coproducts taken in radditive presheaves, and `L^res X → X` is a functorial cofibrant replacement; the motive of its §5.1 is defined through `L^res`. The conclusion of the route stands. Write `L^res` of UnstableMotivicHomotopyTheory §0.3 for `L_*` of §0.2 in the route (or add "after the radditive reflection of §0.3"), and add §0.3 to the *Needs:* line of §5.1 and to the supplier contract.

## Questions for the author

- §7.4 passes to an imperfect `k` by a transfer along `X_{k′} → X` for `k′/k` finite purely inseparable. `X_{k′}` is not smooth over `k`, so this is not a finite correspondence in `Sm/k`. Is the push-forward of cycles on the Suslin–Voevodsky complexes meant, and which section states it? None on the *Needs:* line does (carried from the three previous reviews; §7.4 is unchanged).

## Previous findings

- R01 — repaired: §5.1 has a new last item, "the `φᵢ` extend to cohomology operations … on pointed motivic spaces, in the sense of MotivicSteenrodOperations §0.1", with a route through UnstableMotivicHomotopyTheory §§0.2, 5.1, 5.2; Conventions and §4.1 allow infinite disjoint unions.
- C01 — repaired: the *Needs:* line of §5.2 lists MotivicSteenrodOperations §§2.2 and 2.3 and MotivesAndAlgebraicCycles §4.12, and the route computes `λ = 1` from the coefficients of `u^{bℓ}`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, smooth simplicial scheme | `B_•(ℤ/ℓ)`; `L^res X` | terms finite unions of `Spec k`; terms infinite unions of smooth schemes, `R_tr` a direct sum; Voe11 §2 says "disjoint unions" | consistent | none |
| 4.1 presheaves over `∐ S_j` | two components; infinitely many | `Cor(S₁ ⊔ S₂)`: cycles lie in `∐ Y_j ×_{S_j} Y′_j`, so the category is a product; infinite case is the definition | holds | none |
| 5.1 extension to `H•(k)` | naturality through a localisation; base point; `φᵢ(0)` | functors on `C[W⁻¹]` embed fully faithfully in functors on `C`; `φᵢ(0·z) = 0^{i+1}φᵢ(z) = 0`, so kernels of restriction are kept | holds | C01 (which resolution) |
| 5.1 route, coproducts of representables | `U = U₁ ⊔ U₂`, `c`, `d` | `(h_c ⊔ h_d)(U)`: 2 kinds of maps; `h_{c⊔d}(U)`: 4 kinds; equal after `(−)^rad` | imprecise, conclusion holds | C01 |
| 5.2 `φ_V(x)`, `x = u^b α₁` | `γ = u^b ∈ H^{2b,b}`, `σ = α₁ ∈ H^{1,0}`, `i = ℓ − 1` | `γ^ℓ φ_V(α₁) = u^{bℓ} β(α₁)`, bidegree `(2bℓ + 2, bℓ)` both sides | holds | none |
| 5.2 `Pⁱ(u^b)` | `i = 0, 1, b`; `ℓ = 2`; `ℓ = 3, b = 2` | `u^b`; `b u^{b+ℓ−1}`; `C(b,b) u^{bℓ}`; `ℓ = 2`: `τ`-terms carry `Sq¹(u^j) = 0`; `P¹(u²) = 2u^{ℓ+1}`, `P²(u²) = u^{2ℓ}` as MotivicSteenrodOperations §2.3 Check | holds | none |
| 5.2 Cartan expansion of `βP^b(x)` | terms `i = b`, `i < b`; `ℓ = 2` `ρ`-term | `i = b`: `u^{bℓ} β(α₁)`; `i < b`: power `b + i(ℓ − 1) < bℓ`; `βPⁱ(u^b) = 0`; `ρ`-term has `Sq^{2i+1}(u^b) = 0` | coefficient of `u^{bℓ}` is `β(α₁)` | none |
| 5.2 `λ = 1` | `ℓ = 2`; `ℓ` odd; `N > bℓ` | `β(α₁) = α₁² ≠ 0` for `ℓ = 2`; generator of `H²(ℤ/ℓ, ℤ/ℓ) = ℤ/ℓ` for odd `ℓ`; `u^{bℓ} ≠ 0` as `bℓ ≤ N` | `λ β(α₁) = β(α₁)`, `λ = 1` | none |
| 5.2 instability for `u` | `(p, q) = (2, 1)`, `i ≥ 2`; `i = 1` | `q ≤ i` and `2 < 1 + i`: zero; `i = 1`: top power `u^ℓ` | holds | none |
| 7.3 (cited by the changed text through §6.4) | `ℝ`, `ℓ = 2` | both sides `ℤ/2` in every degree | holds | none |

The rows for the untouched statements stand as in the previous review, of `b04dcae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | MotivesAndAlgebraicCycles §§4.1–4.3, 4.6, 4.8a | main | yes | *Needs:* line unchanged |
| 5.1 | MotivicSteenrodOperations §0.1 | this pull request | yes | operations as natural transformations on `H•(k)` |
| 5.1 | MotivicSteenrodOperations §5.5 | this pull request | yes | even Tate objects, symmetric powers |
| 5.1 | UnstableMotivicHomotopyTheory §0.2 | this pull request | yes | `L_*`, targets 3 and 4; the scheme-valued form is §0.3: C01 |
| 5.1 | UnstableMotivicHomotopyTheory §5.1 | this pull request | yes | targets 1–3: `R_tr` keeps global weak equivalences on `(Sm/k)^ind`; the motive inverts `𝔸¹`-weak equivalences |
| 5.1 | UnstableMotivicHomotopyTheory §5.2 | this pull request | yes | target 4: reduced motivic cohomology of pointed spaces |
| 5.2 | MotivicSteenrodOperations §§0.1, 0.2, 2.1, 3.3 | this pull request | yes | |
| 5.2 | MotivicSteenrodOperations §2.2 | this pull request | yes | `P⁰ = id`, top power, instability |
| 5.2 | MotivicSteenrodOperations §2.3 | this pull request | yes | Cartan formula for `Pⁿ` and `βPⁿ`, both parities of `ℓ`, cup products |
| 5.2 | MotivesAndAlgebraicCycles §4.12 | main | yes | `M(ℙⁿ) ≅ ⊕ R(i)[2i]` over a perfect field |

- Source locators checked against the text this round: Voe11, the convention opening §2 (line 115) and the paragraph after Corollary 3.5 (lines 578–582); HW §6.1 (lines 3188–3263, simplicial Noetherian schemes). Seeded sample where it falls in changed passages: §§4.1 and 5.1.
- Cross-roadmap citations resolved: the 10 rows above; UnstableMotivicHomotopyTheory §§0.2, 0.3, 5.1, 5.2 and MotivicSteenrodOperations §§0.1, 2.2, 2.3 read at this head, MotivesAndAlgebraicCycles §4.12 on main.
- Automatic checks: all passed. Dependency check: "depcheck: 52 roadmaps, 178 edges, 0 problem(s)", no UPWARD or CYCLE line. Section check: "sections: 0 finding(s)".
- Elaboration: `lake env lean` on TauCetiRoadmap/NormResidueIsomorphism/Suggested.lean gives the one warning "declaration uses `sorry`"; the file is unchanged since `b04dcae`.
- Pull request text: read against this head; it states the new use of UnstableMotivicHomotopyTheory §§0.2, 5.1 and 5.2 and the extension of the `φᵢ`; nothing contradicted.
- Changes outside the folder: all in roadmap folders that are the pull request's own; the changes to MotivicSteenrodOperations since `b04dcae` are in its §6.6 and leave the sections cited here as they were.

Overlap check: read MotivesAndAlgebraicCycles (main), KTheoryFiniteLocalFields (main and this head), QuadraticFormInvariantsPartII (this head) and MotivicHomotopyAndCobordismDictionary (open) as in the previous review; the change adds no object. The extension of the `φᵢ` is stated here; the resolution and the motive of a motivic space stay with UnstableMotivicHomotopyTheory.

Source independence: changed passages only; 4 passages compared with 2 sources (Voe11, HW), none shared (longest run 5 words, the definition of a smooth simplicial scheme); largest share HW; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headlines are Voevodsky's norm residue and Beilinson–Lichtenbaum theorems (Voevodsky 2003, 2011; Haesemeyer–Weibel 2019; Suslin–Voevodsky 2000; Geisser–Levine 2001). KTheoryFiniteLocalFields, ArithmeticKTheory and QuadraticFormInvariantsPartII use them for Quillen–Lichtenbaum statements and the Milnor conjecture on quadratic forms. Rests on the README's Downstream consumers and the HW Introduction.

Scope: mainstream mathematics — algebraic K-theory and motivic cohomology; headlines in Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019 (authors' version read) and Voevodsky, Ann. of Math. 174 (2011), 401–438 (venue from HW's bibliography; arXiv text read), which also states the new §5.3 as its Theorem 2.1; no cited author is the pull request's author.

## Not verifiable

- That the statements of §§4.2–4.4 taken from HW, who state them for simplicial Noetherian schemes, hold with terms that are infinite disjoint unions: Voevodsky's *Motives over simplicial schemes*, where that generality is set up, was not read; Voe11 uses it in that generality.
- The venue of Voevodsky, *Motivic Eilenberg–MacLane spaces* (Publ. Math. IHÉS 112 (2010), as the README gives it): only the arXiv text was read.

## Source issues

- none

## For the human reviewers

- none
