# Review of EtaleCohomologyFoundations (pull request #6701 at 11b3c3e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 132 changed lines since `ecfde0d`. Accepted: the two added sections, §F.2.5a (compact-support cohomology of a quotient by a finite group) and §F.10.4a (equivariant perfectness for a free action), were checked in their statements, routes, Checks, source locators, Tau Ceti declarations and supplier citations, and no finding remains. The three small corrections and the format note of the previous review are repaired, and its one finding is deferred to a change outside this folder. There are no small corrections and no format notes; one fact is left for the human reviewers.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 — repaired. The route of §F.10.4a now derives the `ℤ_ℓ[Γ]` clause: "The `ℤ_ℓ[Γ]` clause follows from the finite levels: … finitely generated projective modules, their maps and homotopies lift along `(ℤ/ℓ^{μ+1})[Γ] → (ℤ/ℓ^μ)[Γ]`, whose kernel is nilpotent."
- C02 — repaired. §F.2.5a now reads "every automorphism `g` of `X` that commutes with `Γ`", and its locator says that the source assumes finite order and "the route below uses neither the finite field nor the finite order".
- C03 — repaired, by the clause offered: "The section stops at quasi-projective `X` because its `Λ[Γ]`-structure is that of `π_*Λ` on the quotient scheme of §F.2.5a …". The clause describes Illusie–Zheng's reduction correctly (illusie-zheng-odds-and-ends lines 810, 817–818).
- N01 — repaired. The list of consumer roadmaps now ends "…, ReductiveGroups, FiniteReductiveGroups and DeligneLusztigTheory".

## Deferred findings

- D01 — stands

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.5a | SchemeAndStackFoundations §1.17 (affine invariant quotients, `finiteGroupQuotient_projective`) | yes, on main, `### 1.17 Categorical and geometric quotients` | yes | Noetherian `S`, projective `Y`, finite `Γ`; the route applies it to the closure of `X` in `∏ ℙ^N` over `Spec k` |
| §F.2.5a | Tau Ceti `TauCeti.InvariantQuotient.HasInvariantAffineCover`, `.quotient`, `.projection`, `.existsUnique_projection_comp_eq`, `.projection_of_forall_exists`, `.exists_comp_eq_of_comp_projection_eq`; `TauCeti.AffineInvariantQuotient.isFinite_projection_of_finiteType` | yes, at the pin `f98bd9c` (`AlgebraicGeometry/Quotient/FiniteGroup/Glued/Basic.lean`, `FiniteGroup/Affine.lean`) | yes | the fibre statement is for points in a field `K : Type u`, enough for geometric stalks |
| §F.10.4a | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes | the enhancement §F.10.4 uses |
| §F.10.4a | Tau Ceti `TauCeti.InvariantQuotient.isFinite_projection_of_free`, `.etale_projection_of_free`, `.isPullback_projection_of_free` | yes, at the pin (`FiniteGroup/Glued/Fppf.lean`) | yes | freeness is the unit-ideal condition on invariant affine opens |
| Downstream consumers | EtaleDualityAndPerverseSheaves §7.6 | yes, in this pull request | yes | (c) cites §F.2.5a for every automorphism commuting with the group, (d) cites §F.10.4a |
| Downstream consumers | DeligneLusztigTheory Layer 1 | yes, in this pull request | yes | its §§1.4, 1.5, 1.8 cite §F.2.5a |
| Downstream consumers | FiniteReductiveGroups 3.2 and 4.1 | yes, on main | no | D01 |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.5a, existence and finiteness of `X/Γ` | `𝔾_m`, `x ↦ −x`, `p ≠ 2`; `ℤ/p` on `𝔸¹` by `x ↦ x+1`, characteristic `p`; trivial `Γ` | `A^Γ = k[x², x⁻²]`, `A` free on `1, x`; `k[x]^Γ = k[x^p − x]`, rank `p`; `X/1 = X` | finite, quasi-projective | none |
| §F.2.5a, product-embedding route | `φ(x) = (γx)_γ`, `δ·(y_γ) = (y_{γδ})` | `φ(δx) = δ·φ(x)`; first coordinate an immersion, so `φ` is; `π⁻¹π(X) = X`, so the image is open | holds | none |
| §F.2.5a, `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ` | `ℤ/p` on `𝔸¹` (wild); `ℤ/2` swapping two points | `H²_c(𝔸¹)` invariant line `= H²_c(𝔸¹)`; `H⁰_c = ℚ̄_ℓ²`, invariants `ℚ̄_ℓ = H⁰(pt)` | holds | none |
| §F.2.5a, every commuting automorphism | translation `x ↦ x+1` on `𝔸¹`, characteristic `0`, trivial `Γ` | infinite order; descends; both sides `H²_c(𝔸¹)` with the same action | holds without finite order | none (C02 repaired) |
| §F.2.5a, Check 1 | `𝔾_m`, `x ↦ −x` | fixes `0, ∞`: trivial on `H¹_c = coker(ℚ̄_ℓ → ℚ̄_ℓ²)` and on `H²_c`; quotient `𝔾_m`: `1, 1` | true | none |
| §F.2.5a, Check 2 | `𝔾_m`, `x ↦ x⁻¹`, all `p` including `2` | swaps `0, ∞`: `−1` on `H¹_c`, `+1` on `H²_c`; invariants `0, 1`; quotient `𝔸¹`: `0, 1` | true | none |
| §F.10.4a, freeness criterion | `x ↦ −x` and `x ↦ x⁻¹` on `𝔾_m` | ideal contains `2x`, a unit for `p ≠ 2`: free; ideal `(x − x⁻¹)` vanishes at `x = ±1`: not free | matches "no fixed closed point" | none |
| §F.10.4a, perfectness at finite level | Kummer `t ↦ t^ℓ` on `𝔾_m`, `Λ = 𝔽_ℓ` | `[𝔽_ℓ[C_ℓ] →(σ−1) 𝔽_ℓ[C_ℓ]]` in degrees 1, 2: `H¹`, `H²` lines with trivial action; cohomology not projective, complex perfect | holds | none |
| §F.10.4a, `ℤ_ℓ[Γ]` clause by lifting | same Kummer cover, levels `μ` | `Q_μ = [(ℤ/ℓ^μ)[C_ℓ] →(σ−1) (ℤ/ℓ^μ)[C_ℓ]]`, `Q_{μ+1}/ℓ^μ = Q_μ`; limit has `H¹ = ℤ_ℓ·N`, `H² = ℤ_ℓ`, as `H^*_c(𝔾_m, ℤ_ℓ)` | holds | none (C01 repaired) |
| §F.10.4a, derived reductions | `N = (ℤ/ℓ^μ)[Γ]` | `N ⊗_{Λ[Γ]} π_*Λ = π_*(ℤ/ℓ^μ)`; `Λ[Γ] = ℤ_ℓ[Γ] ⊗_{ℤ_ℓ} Λ` | true | none |
| §F.10.4a, Checks | `X = Γ × Y`; point, trivial `C_ℓ`, `𝔽_ℓ` | `Λ[Γ] ⊗_Λ RΓ_c(Y)`; `𝔽_ℓ[C_ℓ] = 𝔽_ℓ[ε]/(ε^ℓ)`, `Tor_i(𝔽_ℓ, 𝔽_ℓ) = 𝔽_ℓ` for all `i ≥ 0`; §F.10.4 has the `C₂` Check | both true | none |
| §F.10.4a, scope clause | Illusie–Zheng 3.1, proof of 3.2 (b) | source: separated algebraic spaces of finite type; `X/G` an algebraic space; `RΓ_c` case reduced by induction on `dim X` | clause accurate | none (C03 repaired) |
| Scope paragraph, "ten packages" | count of the list | compactifications, Galois category, descent, strict henselization, representations, lattices, trace, point count, fixed field, quotients: 10 | true | none |
| Supplier-table pin labels | labels against the manifest | Mathlib `9a422c5…`, Tau Ceti `f98bd9c…` on both sides | equal | none |
| Headline: Artin vanishing (unchanged) | `𝔸¹`, `ℤ/p`, characteristic `p` | `H¹ = k[t]/{g^p − g} ≠ 0` at `q = 1 = dim`; `H² = 0` | consistent | none |
| Headline: cohomological dimension (unchanged) | `ℙ¹`, `ℤ/ℓ` | `H² ≠ 0` at `q = 2 dim`; `H³ = 0` | consistent | none |

- Source locators checked against the text: 7 (Dudas–Michel Proposition 13.6 (i) and the opening of its proof, dudas-michel-2015 lines 2636–2643; Illusie–Zheng 3.1, Theorem 3.2 (b), (3.2.1)–(3.2.2) and the remark on `RΓ_c`, illusie-zheng-odds-and-ends lines 790–818; the SGA 1 Exposé V locators as read in the previous review, whose text is unchanged).
- Library declarations opened at the Tau Ceti pin `f98bd9c`: 10, all present where the table says.
- Cross-roadmap citations resolved: 6 (the table above). No id this README cites is dropped by an open pull request, and the head drops none.
- Record against the merge base: 0 layers or items removed or retitled; 2 sections added. Since the head the previous review read, 27 lines of the README changed, all repairs of that review.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`. Elaboration of `Suggested.lean` (unchanged by the pull request): six `declaration uses sorry` warnings and nothing else; the 8 elaborated signatures show no lost binder.
- Seeded sample (§§0.5–0.11): none of its targets lies in the changed or affected passages.
- Changes outside the folder: none beyond the folders the pull request lists as its own. FiniteReductiveGroups on main is unchanged and cites neither new section (D01).
- The pull request's text: its line on this roadmap ("compact-support cohomology of finite quotients and equivariant perfectness") matches the head; it states that the parent pull request carries the same two sections and drops them once this part is on `main`, so the shared ids §F.2.5a and §F.10.4a need no renumbering.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves and LefschetzPencilsAndVanishingCycles (on main) and FiniteReductiveGroups (on main, found by object). The quotient isomorphism and free-action perfectness are shared with FiniteReductiveGroups §3.2 (c), (d); the owner should be EtaleCohomologyFoundations (D01). EtaleDualityAndPerverseSheaves §7.6 and DeligneLusztigTheory Layer 1 consume them. Nothing else is shared.

Source independence: changed passages only; 8 passages compared with 3 sources (dudas-michel-2015 Proposition 13.6 and proof; illusie-zheng-odds-and-ends 3.1–3.2 and proof; sga1 Exposé V), none shared beyond formulas and standard names; largest share the Stacks Project, about 99 of about 250 source mentions; contents not compared, since no layer is added, removed or reordered.

Research link: §§F.2.5a and F.10.4a are the cohomological inputs of Deligne–Lusztig character theory (as used in Dudas–Michel 2015, §13), and §F.10.4a is Illusie–Zheng (2013), Theorem 3.2 (b); the roadmap builds the foundations of SGA 4, SGA 4½ and Bhatt–Scholze. Rests on the README's references and the texts read.

Scope: mainstream mathematics — the added sections state Illusie–Zheng, Theorem 3.2 (b) (Int. Math. Res. Not. 2013, no. 1, 1–62, Oxford University Press; venue verified in Crossref's record) and the finite-quotient isomorphism of Deligne–Lusztig theory (Dudas–Michel's 2015 lecture notes, not refereed; quotient existence in SGA 1, Exposé V).

## Not verifiable

- Illusie–Zheng, Int. Math. Res. Not. 2013: the published text is behind a paywall; the arXiv v3 text the README links was read, and its numbering could not be compared with the printed one.
- SGA 4½ [Th. finitude], the source of §F.3's finiteness that §F.10.4a uses: no text is held; the passage is untouched by this change.

## Source issues

- none

## For the human reviewers

- §F.2.5a's cohomological clause is stated over every algebraically closed field and for every commuting automorphism; its one locator, Dudas–Michel's 2015 lecture notes (dudas-michel-2015, an author's page, not refereed), covers `𝔽̄_q` and finite order. The rest is the section's own route.
