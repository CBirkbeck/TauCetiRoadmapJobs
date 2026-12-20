# Review of SurfaceSubgroupsOfHyperbolicThreeManifolds (pull request #7242 at afa0c82)
**Verdict:** needs changes

**Summary.** Changes are still needed: the two findings of the previous review stand word for word at this head, the existence of skew pants and of the holomorphic family on a domain that contains degenerate half-lengths (§§1.2–1.3), and the sign in the definition of formal feet (§2.2). The 20 lines changed since `3159cf2` are correct: the citation of RelativelyHyperbolicGroupsAndDehnFilling §6.4 for Hruska's Theorem 10.5 resolves and states what §11.7 uses, and the consumer removed from the list was not one. Five small corrections and three format notes are carried over, none blocking; nothing is left for a human to decide.

## R01 (P2) — §1.2 asserts a skew pair of pants for every `(h₀, h₁, h₂)` with `sinh h_i ≠ 0`, and §1.3 a holomorphic family on all of `(ℂ_{Re > 0})^𝒞 × ℂ^𝒞`; both fail where the hexagon degenerates

An implementer is asked to prove existence and uniqueness at parameters where no skew pants exists, and §§3.8 and 8.3 take their families from this statement.

The second bullet of §1.2 (line 188) is unchanged: "for every `(h₀, h₁, h₂) ∈ (ℂ/2πiℤ)³` with `sinh h_i ≠ 0` there is a skew pair of pants with `hl(γ_i) = h_i`, unique up to conjugacy". Take `h = (1 + iπ, 2, 1)`; all three `sinh h_i` are nonzero. Since `cosh(1 + iπ) = −cosh 1`, the cosine law gives for the side between `γ₁` and `γ₂`

    cosh a₀ = (cosh 2 cosh 1 − cosh 1)/(sinh 2 sinh 1) = 2 sinh² 1 · cosh 1/(2 sinh² 1 · cosh 1) = 1,

and likewise `cosh a₁ = −1`, `cosh a₂ = 1` (recomputed numerically: `1.0000`, `−1.0000`, `1.0000`). The three axes coincide, there are no orthogeodesics `η_i`, and the half-lengths are not defined. In general

    cosh² h₀ + cosh² h₁ + cosh² h₂ + 2 cosh h₀ cosh h₁ cosh h₂ − 1
      = (cosh h₀ + cosh(h₁ − h₂)) (cosh h₀ + cosh(h₁ + h₂)),

which vanishes exactly when `h₀ ≡ ±(h₁ ± h₂) + iπ`. This locus meets `Re h_i > 0`, so the family of §1.3 (line 217), "holomorphic in `(z, w) ∈ (ℂ_{Re > 0})^𝒞 × ℂ^𝒞`, of viable representations", is not viable at such `z`.

The smallest change: in §1.2 add the hypothesis that the displayed expression is nonzero; in §1.3 state the family for `(z, w) ∈ Z × ℂ^𝒞` with `Z` a simply connected open set of half-lengths at which no pants of the decomposition is degenerate, for instance `{|z_C − R| < 1 for all C}` with `R > 2` (there the imaginary part of `h₀ ∓ (h₁ ± h₂)` is below `3 < π`). §3.8 uses only the disc `hl = R + tε₀ζ` and §8.3 changes only `w`, so both are covered. The example `(1 + iπ, 2, 1)` would make a negative-control Check.

## R02 (P2) — The formal feet of §2.2 are defined with the wrong sign, so they exist only when `α₊ − α₋ = hl(γ)` already

Formal feet enter the matching condition of §2.4 and so every good assembly with a hamster wheel; as written, a good hamster wheel has no formal feet in general.

Lines 337–338 are unchanged: "the unique `α′_±` with `α′_+ − α_+ = α′_− − α_−` of modulus less than `1` and `α′_+ − α′_− = hl(γ)`". If both feet move by the same amount `d`, then `α′_+ − α′_− = α_+ − α_−`, so the second condition holds only when `α_+ − α_− = hl(γ)`, and then every `d` works. For `α_+ = 0`, `α_− = −R − 0.1`, `hl(γ) = R` there is no solution. Kahn–Wright §2.9 (read again this round, in the paragraph that introduces formal feet) move the feet in opposite directions: `α′_+ − α_+ = α_− − α′_−`, which here gives `d = −0.05`, `α′_+ = −0.05`, `α′_− = −R − 0.05`, uniquely. Replace the first condition by `α′_+ − α_+ = α_− − α′_−`.

## C01 — "`(R, 0)`-good" in the Checks of §§2.4 and 3.3 names a class that the definitions make empty

Goodness is defined by strict inequalities (`|hl(γ_i) − R| < ε`, §2.1), so no representation is `(R, 0)`-good. In the first Check of §2.4 (line 408) say "is `(R, ε)`-good for every `ε > 0`"; in the Check of §3.3 (line 472, "hold with `ε = 0`") say that the five comparisons of Theorem A.25 are exact for the perfect wheel.

## C02 — In §8.4, "not commensurable, even after conjugation in `Γ`" reads as false for conjugate subgroups

Line 1232: two distinct conjugates `H` and `γHγ⁻¹` of a maximal quasi-Fuchsian surface subgroup are distinct maximal subgroups that become equal after conjugation. What the argument proves, and what §8.5 uses, is: if `γH₁γ⁻¹` is commensurable with `H₂` and both are maximal, then `γH₁γ⁻¹ = H₂`. Say that.

## C03 — The constant of Lemma 2.6 in §11.2 is not the source's

Line 1573 has `R̂ = π/sinh(ε/4) + 2`. Cooper–Futer's Lemma 2.6 (p. 7) has `R̂ = π/sinh(ε/4) + ε/2`, and the area argument gives `+2` only for `ε ≤ 4`. Write `ε/2`.

## C04 — §8.3 describes Lemmas 3.1–3.3 of the counting paper as three bilipschitz lemmas; the third is not one

Lines 1204–1205. Lemma 3.3 (p. 12) bounds, for a sparsely bent pleated plane with bending angles in `[π/4, 3π/4]`, the distance from points of the bending lines and of other geodesics to the two boundary components of the convex hull; it is the input to Theorem 3.3. Say so, so that the route for Theorem 3.3 has its lemma.

## C05 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GT"`. The roadmap is geometry and topology, a core area; without the key it is passed over by workers that choose core roadmaps.

## N01 — Three sentences say that a layer follows a source

"following the appendix of Kahn–Wright" (line 49), "This layer follows Kahn–Wright, Appendix A" (line 419), "This layer follows Cooper–Futer §§2–4" (line 1524). The layers are not arranged as those sources are; "the route is that of …" says what is meant.

## N02 — The Dependencies paragraph of Layer 11 cites whole layers of a supplier

Line 2125 has "GeometricallyFiniteKleinianGroups Layers 3, 4, 5 and 10", while the *Needs:* lines of §§11.1–11.8 use §§3.1, 3.3, 4.1, 4.3, 4.4, 5.3, 5.4 and 10.1 only.

## N03 — Two helper definitions of the Lean file are not named in the README

`surfaceSubgroupsUpTo` and `ConjInΓ` appear in `Suggested.lean` and nowhere in §8.2 or §8.5.

## Previous findings

- R01 — not repaired: line 188 still reads "for every `(h₀, h₁, h₂) ∈ (ℂ/2πiℤ)³` with `sinh h_i ≠ 0` there is a skew pair of pants", and line 217 "holomorphic in `(z, w) ∈ (ℂ_{Re > 0})^𝒞 × ℂ^𝒞`". Raised again as R01.
- R02 — not repaired: lines 337–338 still read "the unique `α′_±` with `α′_+ − α_+ = α′_− − α_−` of modulus less than `1` and `α′_+ − α′_− = hl(γ)`". Raised again as R02.
- C01–C05 and N01–N03 of the previous review: unchanged at this head; written again above under the same numbers.

## Verified sound

Abbreviations: KW Kahn–Wright (arXiv 1809.07211v2), HR Hruska (arXiv 0801.4596v3), RHG RelativelyHyperbolicGroupsAndDehnFilling.

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.2 existence of skew pants | `h = (1 + iπ, 2, 1)` | `cosh a₀ = 1.0000`, `cosh a₁ = −1.0000`, `cosh a₂ = 1.0000`; axes coincide | R01 |
| 1.3 holomorphic family | same `z` inside `Re z > 0` | factor `cosh h₀ + cosh(h₁ − h₂) = −cosh 1 + cosh 1 = 0` | R01 |
| 2.2 formal feet | `α₊ = 0`, `α₋ = −R − 0.1`, `hl = R`; KW §2.9 (KahnWright lines 531–538) | README: `α′₊ − α′₋ = R + 0.1 ≠ R`, no solution; KW: `d = −0.05` | R02 |
| 11.7 undistortion (changed) | HR Cor. 1.6, Cor. 1.3, Thm 10.5 (Hruska lines 194–201, 1734–1746, 1870–1876); `ℤ ≤ ℤ²` | (1) ⇒ (3) through (2) and Thm 10.5; `f(n) ≃ n` for subgroups of `ℤ²`, so `Δ ≼ f̄ ≃ n` | holds |
| 11.7 "finitely generated" in the route (changed) | geometrically finite `H ≤ Γ` | Thm 10.5 assumes a finite generating set `T` of `H`; geometrically finite groups are finitely generated (HR Cor. 1.6 (3)) | holds |
| RHG §6.4 as cited | `P = ∅`; `ℤ ≤ ℤ²` | first consequence there: members of `O` undistorted, or `P` virtually abelian, gives `H` undistorted; `O = ∅` gives Short's theorem | holds |

The rows for every other statement stand as in the previous review, of `3159cf2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.7 | RelativelyHyperbolicGroupsAndDehnFilling §6.4 | yes | yes | Hruska, Theorem 10.5 with `f ≼ Δ ≼ f̄`; consequence for virtually abelian peripherals |
| 11.7 | RelativelyHyperbolicGroupsAndDehnFilling §§6.1, 12.3 | yes | yes | relative quasiconvexity (Osin, cusped-space, Hruska forms); both hypotheses of the criterion |
| 11.7 | GeometricallyFiniteKleinianGroups §§4.4, 5.3 | yes | yes | headings present at its open head; content as in the previous review |
| 11.7 | CATZeroCubeComplexes §§8.1, 8.2 | yes | yes | `H`-walls; properness |
| Layer 11 Dependencies | RelativelyHyperbolicGroupsAndDehnFilling §§3.4, 6.1, 6.4, 12.3 | yes | yes | agrees with the *Needs:* lines of §§11.4 and 11.7 |

- Source locators checked against the text this round: 4 (HR Corollaries 1.3 and 1.6, Theorem 10.5; KW §2.9), plus the computation of R01.
- Cross-roadmap citations resolved: the 5 rows above, against the open heads of RelativelyHyperbolicGroupsAndDehnFilling, GeometricallyFiniteKleinianGroups and CATZeroCubeComplexes. The supplier's consumer list names this roadmap with (3.4), (6.1), (6.4) and (12.3), the same four sections the contract here now lists.
- Consumer list: the removed bullet named PositivityOfUniversalPairings; that roadmap's README (open) does not cite this roadmap or Agol's theorem as an input, so the removal is right.
- Elaboration: `lake env lean` of `Suggested.lean`: seven `sorry` warnings and nothing else. The diff touches no Lean statement.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 78 lines, all UNRESOLVED of the form "`<Supplier> §x`: no roadmap has that name", for the nine open suppliers and PlanarQuasiconformalMaps (33 GeometricallyFiniteKleinianGroups, 17 HomogeneousDynamicsOnHyperbolicManifolds, 11 GromovHyperbolicGroups, 5 RelativelyHyperbolicGroupsAndDehnFilling, 4 PlanarQuasiconformalMaps, 2 each for four others); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Nothing changes outside the roadmap folder. The title and description agree with this head: the description names RelativelyHyperbolicGroupsAndDehnFilling as a supplier already, and its two consumers are the two the README now lists.
- Overlap check: read RelativelyHyperbolicGroupsAndDehnFilling, GeometricallyFiniteKleinianGroups, VirtualPropertiesOfThreeManifoldGroups (open); TeichmullerGeometry, PlanarQuasiconformalMaps (main); HomogeneousDynamicsOnHyperbolicManifolds (results). Hruska's distortion theorem: owner RelativelyHyperbolicGroupsAndDehnFilling §6.4, now cited, with §11.7 stating only its Kleinian consequence. The other shared objects stand as in the previous review (walls of quasi-Fuchsian subgroups and peripheral walls: owner this roadmap; removability and modulus bounds: owner PlanarQuasiconformalMaps).

Source independence: changed passages only; 2 passages compared with 1 source (the two sentences of §11.7 on Hruska's Corollary 1.6 and Theorem 10.5), none shared beyond the statement the mathematics forces; largest share Kahn–Wright, 92 of about 225 source mentions, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared again: independent.

Research link: Layers 3–7 are Kahn–Markovic's surface subgroup theorem (2012), its cusped and ubiquitous forms (Kahn–Wright 2021; Cooper–Futer 2019) and the walls that Bergeron–Wise (2012) turn into cubulations, on the way to Agol's virtual Haken theorem. Layers 9–10 are the Ehrenpreis conjecture (Kahn–Markovic 2015). This rests on the README Summary and on KW §1.

Scope: mainstream mathematics — Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), and Geom. Topol. 16 (2012); Kahn–Wright, Duke Math. J. 170 (2021); Cooper–Futer, Geom. Topol. 23 (2019); Bergeron–Wise, Amer. J. Math. 134 (2012). Venues verified from Crossref and arXiv journal references. No cited author matches the pull request's author.

## Not verifiable

- Fenchel, *Elementary Geometry in Hyperbolic Space*, §VI.2; Kourouniotis; Tan (cited beside Kahn–Markovic in §§1.2–1.3): no legal copy was fetched, so what they prove about the domain of complex Fenchel–Nielsen coordinates was not read. R01 rests on the computed instance.
- The sampled sections outside the changed passages were not read again in this incremental re-review; they stand as the previous review left them.

Automatic checks set aside as false positives: the 78 unresolved-citation lines of the section check name sections of roadmaps that are open pull requests, or that reached main after this branch left it; each cited section exists at those heads, the new §6.4 among them.

## Source issues

Source ids: KahnWright = arXiv 1809.07211v2, KMCounting = arXiv 1012.2828v1, KMEhrenpreis = arXiv 1101.1330v4; pages are those printed in these versions.

- **Misprint** in KahnWright at §5.4, p. 45: the source says `h_T = 6 log R`; Theorem 4.15 assumes `h_T > 6 log R`, so it should be a larger `h_T` or `≥` there; affects the proof.
- **Error** in KMCounting at §1, p. 1: the source says `s₁` counts surface subgroups modulo commensurability, which is infinite; it should be modulo commensurability and conjugacy; affects a stated result.
- **Error** in KMCounting at §4.2, p. 19: the source says `g_n = n(2g₀ − 1)`; it should be `2n(g₀ − 1) + 1`, by Euler characteristic; affects the proof.
- **Error** in KMCounting at Theorem 4.3, p. 19: the source says maximal degree-`n` covers number `(n!)^{g₀−2}(1 + o(1))`; pairs of them then fall short of `(c g_n)^{2g_n}`, and the exponent should be `2g₀ − 2`; affects the proof.
- **Misprint** in KMEhrenpreis at §1, p. 1: the source says the model pants have cuffs of length `R`; with its §2's `hl(C) = R` they have length `2R`; affects nothing.

## For the human reviewers

- none
