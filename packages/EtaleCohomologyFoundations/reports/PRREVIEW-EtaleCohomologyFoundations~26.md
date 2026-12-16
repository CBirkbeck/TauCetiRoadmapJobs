# Review of EtaleCohomologyFoundations (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 121 changed lines since `2eed295`. The two new sections are mathematically sound: §F.2.5a (the compact-support cohomology of a quotient by a finite group) and §F.10.4a (equivariant perfectness for a free action). I checked their statements, routes, Checks, locators, Tau Ceti declarations and supplier citations. One finding blocks. FiniteReductiveGroups, which is on `main` (nested under `RiemannHypothesisForDirichletLFunctions/`), already states and claims both results as its §3.2 (c) and (d). This part of #3027 does not carry the change that points those statements at §§F.2.5a and F.10.4a, so once it merges, `main` has two owners for each result. There are also three small corrections and one format note, none blocking, and one fact is left for the human reviewers.

## R01 (P2) — §§F.2.5a and F.10.4a restate results that FiniteReductiveGroups on main owns as its §3.2 (c), (d), and this pull request leaves that roadmap unchanged

Once this pull request merges, `main` has two plans for the quotient isomorphism `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ` and for the perfectness of `RΓ_c(X, ℤ/ℓ^ν)` over `(ℤ/ℓ^ν)[Γ]` for a free action. Each plan comes with its own route, so an implementer cannot tell which one to build.

Here is how I know. `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md` is the same on `main` as at the merge base, and this pull request does not touch it:

- **§3.2 (c), line 932:** states the existence and finiteness of the quotient and `H^i_c(X/Γ) ≅ H^i_c(X)^Γ`, "compatibly with every automorphism of `X` commuting with `Γ`".
- **§3.2 (d), line 935:** states the perfectness over `Λ[Γ]`, the reductions to `ℤ/ℓ^μ` and the perfect `ℤ_ℓ[Γ]` limit. Both (c) and (d) are over `k̄ = 𝔽̄_q`.
- **Route of (d), line 959:** says that §F.10.4's argument "is made here over the quasi-projective base `X/Γ`", which is the argument §F.10.4a now makes.
- **Scope, line 2302:** claims these results as FiniteReductiveGroups' own Layer 3.
- **§4.1 (a), line 1065:** uses its own 3.2(c), not §F.2.5a.

This README claims the same two results in its scope (line 2355). Its consumer note at line 2351 says that §§F.2.5a and F.10.4a supply "FiniteReductiveGroups 3.2" and that "FiniteReductiveGroups 4.1 … take §F.2.5a". That holds only for the FiniteReductiveGroups at the head of #3027, whose §3.2 sends (c) and (d) to §§F.2.5a and F.10.4a. FiniteReductiveGroups consumes this roadmap (its supplier table lists §§F.2.4, F.2.5, F.2.7, F.3, F.4.5). So this roadmap, whose sections hold over every algebraically closed field, is the right owner, and it cannot cite FiniteReductiveGroups without creating a cycle.

The smallest fix is to carry into this pull request the part of #3027's change to FiniteReductiveGroups that covers these two results:

- §3.2 (c) and (d) keep their statements, as the record of a roadmap on `main` requires, but become corollaries of §§F.2.5a and F.10.4a.
- §4.1's two references to the quotient of 3.2(c) cite §F.2.5a.
- Its scope stops claiming the two results.

The consumer note at line 2351 is then true as written.

## C01 — The route of §F.10.4a cites, for the `ℤ_ℓ[Γ]` clause, the theorem the section is meant to prove

The sentence "The `ℤ_ℓ[Γ]` limit is Illusie and Zheng's Theorem 3.2 (b), cited" (line 2291) gives this clause no route. An implementer is sent back to the source, although the section already supplies what is needed.

The finite levels are proved perfect above, with compatible derived reductions. Finitely generated projective modules, their maps and homotopies lift along `(ℤ/ℓ^{ν+1})[Γ] → (ℤ/ℓ^ν)[Γ]`. So the limit of §F.4.4 is perfect over the `ℓ`-adically complete ring `ℤ_ℓ[Γ]`. That is the argument the route of FiniteReductiveGroups 3.2(d) gives on `main` (line 959 onward). Would the author put that sentence in place of the citation, keeping Illusie–Zheng as the locator?

## C02 — "Of finite order" in §F.2.5a is used neither by the route nor by its consumers

§F.2.5a states compatibility only with automorphisms "of finite order that commutes with `Γ`" (line 1723). The route ("an automorphism commuting with `Γ` descends to `X/Γ` by the universal property and acts compatibly") uses no finiteness of order. Two citing texts already read the section as covering every automorphism commuting with the group:

- EtaleDualityAndPerverseSheaves §7.6 (c), in this pull request (its line 7508);
- FiniteReductiveGroups 3.2(c) on `main`.

Dropping "of finite order" makes both citations literally true. The restriction is Dudas–Michel's own (Proposition 13.6), so keeping it as their wording, with a clause saying the route does not need it, would also do.

## C03 — §F.10.4a is narrower than its source, and the general case for schemes follows from the stated one

Illusie–Zheng, Theorem 3.2 (b), holds for separated algebraic spaces of finite type. §F.10.4a assumes `X` quasi-projective, which it needs only so that `X/Γ` is a scheme. The perfectness of `RΓ_c(X, Λ)` over `Λ[Γ]` holds for every separated finite-type `k`-scheme with a free action, with no quotient in the statement:

- A dense affine open `V` gives the `Γ`-stable affine open `∩_γ γV`, which is affine because `X` is separated.
- Equivariant excision triangles, and the fact that perfect complexes form a thick subcategory, give the rest by Noetherian induction.

This is the reduction the source makes at the end of its proof of (b), "by induction on `dim X`". Would the author state that general form, keeping the quasi-projective case through `X/Γ` as the route? Alternatively, a clause could say why the section stops at quasi-projective schemes.

## N01 — The list of consumer roadmaps omits DeligneLusztigTheory, which the bullet below it names

The sentence "The consumer roadmaps include …" (line 2343) does not name DeligneLusztigTheory, which this pull request adds. The bullet at line 2351 gives its Layer 1 as a consumer of §F.2.5a. Adding the name keeps the two in step. (Carried over from the previous review, not repaired.)

## Previous findings

- The previous review (of #3027 at `f9436a3`, the same text byte for byte) had no finding.
- N01 (format note): not repaired; line 2343 still omits DeligneLusztigTheory. Written again as N01.
- R01, C01, C02 and C03 are new. R01 arises from splitting #3027: FiniteReductiveGroups is re-pointed only in #3027.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.5a | SchemeAndStackFoundations §1.17 (affine invariant quotients, `finiteGroupQuotient_projective`) | yes, on main, `### 1.17` | yes | `finiteGroupQuotient_projective`: Noetherian `S`, projective `Y`, any finite `Γ`, invariant affine cover, glued `Y/Γ` projective, `q` finite; the route applies it to `X̄ ⊂ ∏ ℙ^N` over `Spec k` |
| §F.2.5a | Tau Ceti `TauCeti.InvariantQuotient.HasInvariantAffineCover`, `.quotient`, `.projection`, `.existsUnique_projection_comp_eq`, `.projection_of_forall_exists`, `.exists_comp_eq_of_comp_projection_eq`; `TauCeti.AffineInvariantQuotient.isFinite_projection_of_finiteType` | yes, at `f98bd9c` (`Quotient/FiniteGroup/Glued/Basic.lean`, `Quotient/FiniteGroup/Affine.lean`) | yes | fibre statement is for `K`-points with `K : Type u`, enough for geometric stalks; finiteness lemma needs `SMulCommClass G R A` and `Algebra.FiniteType R A`, true for `R = k` |
| §F.10.4a | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes | the same enhancement §F.10.4 uses |
| §F.10.4a | Tau Ceti `TauCeti.InvariantQuotient.isFinite_projection_of_free`, `.etale_projection_of_free`, `.isPullback_projection_of_free` | yes, at `f98bd9c` (`Glued/Fppf.lean`) | yes | freeness hypothesis is the unit-ideal condition on a cover by invariant affines, as the route says |
| Downstream consumers, line 2351 | EtaleDualityAndPerverseSheaves §7.6 | yes, this pull request | yes | (c) cites §F.2.5a, (d) cites §F.10.4a |
| Downstream consumers, line 2351 | DeligneLusztigTheory Layer 1 | yes, this pull request | yes | §§1.4, 1.5, 1.8 cite §F.2.5a |
| Downstream consumers, line 2351 | FiniteReductiveGroups 3.2 and 4.1 | yes, on main | no | 3.2 cites §F.10.4 and states (c), (d) itself; 4.1 uses its own 3.2(c): R01 |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.5a, existence and finiteness of `X/Γ` | `𝔾_m`, `μ₂`, `x ↦ −x`, `p ≠ 2`; trivial `Γ`; `ℤ/p` on `𝔸¹` by `x ↦ x+1` in characteristic `p` | `A^Γ = k[x², x⁻²]`, `A` free on `1, x`; `X/1 = X`; `k[x]^Γ = k[x^p − x]`, rank `p` | finite and quasi-projective in each | none |
| §F.2.5a, product-embedding route | `X ⊂ ℙ^N`, `φ(x) = (γx)_γ`, `δ·(y_γ) = (y_{γδ})` | `φ(δx) = δ·φ(x)`; first coordinate an immersion, so `φ` is one; quasi-compact, so open in its closure | route holds | none |
| §F.2.5a, `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ` | wild case `ℤ/p` on `𝔸¹`; `ℤ/2` swapping two points | `H²_c(𝔸¹)` trivial action, invariants `ℚ̄_ℓ = H²_c(𝔸¹)`; `H⁰_c = ℚ̄_ℓ²`, invariants `ℚ̄_ℓ = H⁰(pt)` | holds | none |
| §F.2.5a, Check 1 | `𝔾_m`, `x ↦ −x` | `H¹_c = coker(ℚ̄_ℓ → ℚ̄_ℓ²)`, action trivial (fixes `0, ∞`); `H²_c = H²(ℙ¹)` trivial; quotient `𝔾_m` has `1, 1` | true | none |
| §F.2.5a, Check 2 | `𝔾_m`, `x ↦ x⁻¹`, every `p`, including `p = 2` | swap gives `−1` on `H¹_c`, `+1` on `H²_c`; invariants `k[x+x⁻¹]` (every `xⁿ+x⁻ⁿ` monic in `t`), quotient `𝔸¹`: `0, 1` | true in all characteristics | none |
| §F.2.5a, "of finite order" (C02) | translation `x ↦ x+1` on `𝔸¹`, characteristic `0`, trivial `Γ` | infinite order, descends; both sides `H²_c(𝔸¹)`, compatible | holds without the clause | C02 |
| §F.10.4a, freeness criterion | `x ↦ −x` on `𝔾_m`; `x ↦ x⁻¹` on `𝔾_m` | `2x` in the ideal, a unit, so free; ideal `((x−1)²)` (`p = 2`) or `((x−1)(x+1))`, fixed points, so not free | matches "no fixed closed point" | none |
| §F.10.4a, perfectness at finite level | Kummer `t ↦ t^ℓ` on `𝔾_m`, `Λ = 𝔽_ℓ`; Artin–Schreier on `𝔸¹`, `ℓ ≠ p` | `[𝔽_ℓ[C_ℓ] →(σ−1) 𝔽_ℓ[C_ℓ]]` in degrees 1, 2: `H¹, H²` trivial lines; `χ = 0 = ℓ·0`. `𝔽_ℓ[−2]` projective over semisimple `𝔽_ℓ[ℤ/p]` | perfect; cohomology modules not projective | none |
| §F.10.4a, derived reductions | `N = (ℤ/ℓ^μ)[Γ]`; `ℤ_ℓ[Γ] → Λ[Γ]` | `N ⊗ π_*Λ = π_*(ℤ/ℓ^μ)`; `Λ[Γ] = ℤ_ℓ[Γ] ⊗_{ℤ_ℓ} Λ`, flat, so equals §F.4.4's reduction | true | none |
| §F.10.4a, `ℤ_ℓ[Γ]` limit (C01) | route against Illusie–Zheng 3.2(b) | source states (b) over `ℤ_ℓ[G]`; route cites it instead of deriving from finite levels | statement supported, route circular | C01 |
| §F.10.4a, Checks | `X = Γ × Y`; point, trivial `C_ℓ`, `𝔽_ℓ` | `Λ[Γ] ⊗_Λ RΓ_c(Y)`, `RΓ_c(Y)` perfect over `Λ`; `𝔽_ℓ[C_ℓ] = 𝔽_ℓ[ε]/(ε^ℓ)`, `Tor_i = 𝔽_ℓ` for all `i ≥ 0` | both true | none |
| §F.10.4a, generality (C03) | separated finite-type `X`, free `Γ` | `∩_γ γV` affine and `Γ`-stable; triangle `RΓ_c(U) → RΓ_c(X) → RΓ_c(Z)`; perfect complexes form a thick subcategory | general case follows | C03 |
| Ownership (R01) | FiniteReductiveGroups on main, lines 932, 935, 959, 1065, 2302 | (c), (d) over `𝔽̄_q` with own routes; scope claims them; this README's scope line 2355 claims them too | two owners | R01 |
| Scope, "ten packages" | count of the list, line 2357 | compactifications, finite étale Galois, descent, strict henselization, representations, lattices, trace, point count, fixed field, quotients: 10 | true | none |
| Supplier-table pin labels | labels against `lake-manifest.json` | Mathlib `9a422c5…`, Tau Ceti `f98bd9c…` in both | equal | none |
| Headline: Artin vanishing (unchanged) | `𝔸¹`, `ℤ/p`, characteristic `p` | `H¹ = k[t]/{g^p−g} ≠ 0` (`q = 1 = dim`), `H² = 0` | consistent | none |
| Headline: cohomological dimension (unchanged) | `ℙ¹`, `ℤ/ℓ` | `H² = ℤ/ℓ(−1) ≠ 0` at `q = 2 dim`, `H³ = 0` | consistent | none |

- Source locators checked against the text: 7. These were Dudas–Michel Proposition 13.6 (i) and the remark in its proof, p. 59 (dudas-michel-2015 lines 2636–2647); Illusie–Zheng 3.1, Theorem 3.2 (b), (3.2.1)–(3.2.2) and the closing remark on `RΓ_c`, p. 19 of arXiv v3 (illusie-zheng-odds-and-ends lines 790–818); and SGA 1, Exposé V, Propositions 1.1 and 1.8, Corollaire 2.3 and Proposition 2.6 (sga1 lines 3634–3713, 3849–3851, 3925–3934). All support the statements as written.
- Library declarations opened at the Tau Ceti pin: 10. Nine are the ones in the table. The tenth is `TauCeti.AffineInvariantQuotient.projection` (`Quotient/Affine.lean`). No Tau Ceti declaration gives the invariant affine cover or the quasi-projectivity of `X/Γ` for quasi-projective `X`, so those stay targets.
- Cross-roadmap citations resolved: 6. These were SchemeAndStackFoundations §1.17 and EnhancedDerivedSheaves §§0.1–0.4 on main; EtaleDualityAndPerverseSheaves §7.6 and DeligneLusztigTheory Layer 1 in this pull request; and FiniteReductiveGroups 3.2 and 4.1 on main (R01). No id this README cites is dropped by an open pull request, and the head drops none.
- Record against the merge base: 0 layers or items removed or retitled; 2 sections added inside Layers EC.6 and EC.8. The folder on `main` is identical to the merge base. The README is byte-identical to the copy at the head of #3027.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)`. Elaboration of `Suggested.lean` (unchanged): six `declaration uses sorry` warnings, nothing else. The 8 elaborated signatures were compared with their README statements and show no lost binder.
- Seeded sample (§§0.5–0.11): none of its targets lies in the changed or affected passages, so it was not read again.
- Changes outside the folder: none. Every changed file lies in a folder the pull request lists as its own.
- The pull request's text: its line on this roadmap ("compact-support cohomology of finite quotients and equivariant perfectness") matches the head. It does not say that FiniteReductiveGroups on main keeps its own statements of both results (R01).

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves and LefschetzPencilsAndVanishingCycles (on main), AdicCoefficientsAndComparisons (#4629), and FiniteReductiveGroups (on main, found by searching for the object). The quotient isomorphism and free-action perfectness are shared with FiniteReductiveGroups §3.2 (c), (d). Their owner should be EtaleCohomologyFoundations, the earlier roadmap and the general statement (R01). EtaleDualityAndPerverseSheaves §7.6 and DeligneLusztigTheory Layer 1 consume them. Nothing else is shared. #3027 and #5417 also change this roadmap and merge cleanly with this pull request.

Source independence: changed passages only. 8 passages were compared with 3 sources: dudas-michel-2015 §13.6 and its proof; illusie-zheng-odds-and-ends 3.1–3.2 and its proof; sga1 Exposé V 1.1, 1.8, 2.3, 2.6. No run of more than five shared words occurs beyond formulas and standard names. The largest share of the README's citations is the Stacks Project, about 99 of about 250 source mentions (a count of mentions, not of distinct locators). The arrangement was not compared, because no layer was added, removed or reordered.

Research link: §§F.2.5a and F.10.4a are the cohomological inputs of Deligne–Lusztig character theory (Deligne–Lusztig 1976, §3, as used in Dudas–Michel 2015, §13), and §F.10.4a is Illusie–Zheng (2013), Theorem 3.2 (b). The roadmap builds the foundations of SGA 4, SGA 4½ and Bhatt–Scholze (2015). This rests on the README's references and the texts read.

## Not verifiable

- Illusie–Zheng, Int. Math. Res. Not. 2013: the published version is behind a paywall. The arXiv v3 text the README links was read, but its numbering could not be compared with the printed one.
- SGA 4½ [Th. finitude], the source of §F.3's finiteness that §F.10.4a uses: no text is held, and the passage is untouched by this change.

## Source issues

- none

## For the human reviewers

- §F.2.5a's cohomological clause is stated over every algebraically closed field. Its one locator, Dudas–Michel's 2015 lecture notes (dudas-michel-2015, an author's page, not refereed), covers only `𝔽̄_q`; the general case rests on the section's own route.
