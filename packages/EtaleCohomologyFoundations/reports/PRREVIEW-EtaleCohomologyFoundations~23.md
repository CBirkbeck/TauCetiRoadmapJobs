# Review of EtaleCohomologyFoundations (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 107 changed lines since `8703658`. Accepted: the two new sections, §F.2.5a (compact-support cohomology of a quotient by a finite group) and §F.10.4a (equivariant perfectness for a free action), were recomputed on degenerate cases and on their four Checks, their eight source locators were read at the text, the six Tau Ceti declarations they name were opened at the pin, and both supplier citations resolve on main; nothing false was found. There are two small corrections (the pinned Tau Ceti already glues the quotient that §F.2.5a and §F.10.4a build from affine charts; one on untouched text) and one format note, none blocking. One fact about the source of §F.2.5a is left for the human reviewers.

## C01 — The pinned Tau Ceti already glues the quotient `X/Γ` and proves the free-action torsor globally; §§F.2.5a and F.10.4a name only the affine declarations

An implementer who follows the two routes would glue the affine invariant quotients again, and would redo the passage from the affine torsor square to the global one, although the library at the pin of `lake-manifest.json` has both. In `TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Basic.lean` the quotient `TauCeti.InvariantQuotient.quotient` and its projection `TauCeti.InvariantQuotient.projection` are constructed for a finite group acting on a scheme whose invariant affine opens cover it (`TauCeti.InvariantQuotient.HasInvariantAffineCover`), with the projection integral and surjective, its field-valued fibres the orbits (`exists_comp_eq_of_comp_projection_eq`) and the universal property (`existsUnique_projection_comp_eq`). In `Glued/Fppf.lean`, for an action that is free on a covering family of invariant affine opens, `TauCeti.InvariantQuotient.etale_projection_of_free`, `isFinite_projection_of_free` and `isPullback_projection_of_free` give the finite étale torsor that the first paragraph of §F.10.4a's route derives chart by chart.

The statements are unaffected: the library does not prove that a quasi-projective `X` has such a cover, that `π` is finite without freeness, or that `X/Γ` is quasi-projective, and these stay targets of §F.2.5a. The smallest change is to name the glued declarations in the two routes and `*Needs:*` lines (§F.2.5a, lines 1729–1741; §F.10.4a, lines 2263–2270 and 2283–2288), in the tenth item of the list of packages in "Scope and ownership" (line 2345, which says "the affine invariant quotient of a ring") and in the sentence the change adds to the Tau Ceti row of the supplier table (line 2383), so that what is left to prove is the invariant affine cover of a quasi-projective scheme, finiteness and quasi-projectivity.

## C02 — Untouched text: `README.md`, supplier table, the two pin labels name commits other than the pins

The rows "Mathlib, pinned at `1b1ccf4…`" and "Tau Ceti, pinned at `2fd255d…`" (lines 2382–2383) disagree with `lake-manifest.json`, which pins Mathlib at `9a422c5…` and Tau Ceti at `f98bd9c…`. The six declarations the change adds to the Tau Ceti row exist at both commits, so nothing the change says is wrong; but at `2fd255d` the directory `Quotient/FiniteGroup/` has no `Glued/`, which is how C01 can go unnoticed by a reader who trusts the label. The labels are main's text; a separate change would bring them to the manifest's commits.

## N01 — The list of consumer roadmaps does not name DeligneLusztigTheory, which the bullet below it does

The sentence "The consumer roadmaps include …" (line 2331), which the change extends by EtaleDualityAndPerverseSheaves, ReductiveGroups and FiniteReductiveGroups, omits DeligneLusztigTheory, although the new bullet at line 2339 gives its Layer 1 as a consumer of §F.2.5a. The list says "include", so nothing is false; adding the name keeps the two in step.

## Previous findings

- The previous report (of `e47c8ec`) had no finding and no small correction.
- N01 (format note) — not repaired: line 2331 still omits DeligneLusztigTheory. Written again above as N01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.5a | SchemeAndStackFoundations §1.17 (`finiteGroupQuotient_projective`, affine invariant quotients) | yes, on main (README line 3558, statement at 3587) | yes | §1.17 takes `S` Noetherian, `Y → S` projective, any finite `Γ`, no freeness: covers `X̄ → Spec k`; gives `q` finite, surjective, `Y/Γ` projective |
| §F.10.4a | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main (headings 0.1–0.4, lines 296–454) | yes | enhanced derived sheaf categories, replacements, tensor and coherent derived functors; the same contract as §F.10.4 |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.5a, `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ` | `𝔾_m`, `x ↦ −x`, `p ≠ 2` | quotient `𝔾_m` by `x²`; action trivial on `H¹_c` (fixes 0, ∞) and `H²_c`; both sides dimension 0,1,1 in degrees 0,1,2 | agrees | none |
| §F.2.5a, same | `𝔾_m`, `x ↦ x⁻¹` (also `p = 2`) | swaps 0, ∞: `−1` on `H¹_c`, `+1` on `H²_c`; invariants 0,0,1; quotient `𝔸¹`: `H_c` = 0,0,1 | agrees; tells invariants from the whole space | none |
| §F.2.5a, degenerate | `Γ = 1`; `X = ∅`; non-faithful action; `Γ = S₃` | identity; `0 = 0`; invariants of the image group; `γ ↦ (γ⁻¹)^*` is a left action: `((γδ)⁻¹)^* = (γ⁻¹)^*(δ⁻¹)^*` | consistent | none |
| §F.2.5a, stalk step | fibre an orbit `Γ/Γ_x`, coefficients `E` | `Γ`-invariant functions on a transitive `Γ`-set are constants: rank 1 | `(π_*ℚ̄_ℓ)^Γ = ℚ̄_ℓ`; exactness of invariants needs `|Γ|` invertible, true over `ℚ̄_ℓ` | none |
| §F.2.5a, existence route | `X → ∏_γ ℙ^N`, `x ↦ (γx)_γ` | first projection is the given immersion, so the map is an immersion; `g` sends the `γ` coordinate to the `γg` one; `π(X̄∖X)` closed | `X` open and `Γ`-stable in `X̄`; image open in `X̄/Γ` | none |
| §F.10.4a, perfectness | trivial torsor `Γ × Y` | `RΓc = Λ[Γ] ⊗_Λ RΓc(Y, Λ)`, `RΓc(Y, Λ)` perfect over `Λ` | perfect over `Λ[Γ]` | none |
| §F.10.4a, freeness needed | point, trivial `C_ℓ`, `Λ = 𝔽_ℓ` | `Tor_i^{𝔽_ℓ[C_ℓ]}(𝔽_ℓ, 𝔽_ℓ) = H_i(C_ℓ, 𝔽_ℓ) = 𝔽_ℓ` for all `i ≥ 0` | not perfect; for `ℓ = 2` it is §F.10.4's Check (present, line 2240) | none |
| §F.10.4a, derived reduction | `N = (ℤ/ℓ^μ)[Γ]` | `N ⊗_{Λ[Γ]} π_*Λ = π_*(ℤ/ℓ^μ)`; right side `RΓc(X, ℤ/ℓ^μ)` | as stated | none |
| §F.10.4a, freeness hypothesis | `A` of finite type over `k = k̄`, `g ≠ 1` | `g` fixes the closed point `x` iff `ga − a ∈ 𝔪_x` for all `a`; ideal is the unit ideal iff no closed point fixed | the gloss of the Tau Ceti hypothesis is right | none |
| §F.10.4a, Tor step | complex with finite cohomology in `[0, 2 dim X]` for every finitely generated `N` | Tor amplitude in `[0, 2 dim X]`; finitely presented flat over the Noetherian ring `Λ[Γ]` is projective | bounded finite projective representative | none |
| "ten packages" (Scope) | count of the list's items | 10 | agrees | none |

- Source locators checked against the text: 8. Dudas–Michel Proposition 13.6(i) and the first line of its proof (dudas-michel-2015 lines 2636–2642); Illusie–Zheng 3.1, Theorem 3.2 (b), (3.2.1), (3.2.2) and the closing sentence on `RΓc` (illusie-zheng-odds-and-ends lines 790–818); SGA 1, Exposé V, Propositions 1.1 and 1.8, Corollaire 2.3, Proposition 2.6 (sga1 lines 3634, 3710, 3849, 3925). Each supports the use made of it.
- Library declarations opened at the pin of `lake-manifest.json`: 10. `TauCeti.AffineInvariantQuotient.projection` (`Quotient/Affine.lean`), `isFinite_projection_of_finiteType` and `exists_comp_specComap_eq` (`Quotient/FiniteGroup/Affine.lean`), `isFinite_projection_of_free` and `etale_projection` (`Free.lean`), `isPullback_of_free` (`Torsor.lean`): all present with the hypotheses the README gives. Also the three glued declarations and `HasInvariantAffineCover` of C01.
- Cross-roadmap citations resolved: 2 supplier citations (table above) and 4 consumer claims of the new bullet (EtaleDualityAndPerverseSheaves §7.6, FiniteReductiveGroups 3.2 and 4.1, DeligneLusztigTheory Layer 1: each cites §F.2.5a, and the first two §F.10.4a, at this head).
- Seeded sample (§§0.5–0.11): none of its targets lies in the changed or affected passages; not read again.
- Record against the merge base: 0 headings removed, 2 added, 6 lines replaced by longer ones (guide to the build, consumers, scope, packages count, two supplier rows); no layer or item removed or renumbered. `Suggested.lean` unchanged; the two new statements need compact-support cohomology, which its docstring already lists as not statable.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 163 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else.
- The pull request's text: its sentence on this roadmap (§F.2.5a over every algebraically closed field with the proof in the section; §F.10.4a for quasi-projective schemes rather than separated algebraic spaces of finite type) matches the head.
- Downstream use: FiniteReductiveGroups 3.2 (quotient formula and free-action perfectness), 4 clauses: quotient exists and is quasi-projective → §F.2.5a; `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ` with commuting `g` → §F.2.5a; `RΓc(X, ℤ/ℓ^ν)` perfect over the group ring → §F.10.4a; `ℤ_ℓ` limit → §F.10.4a with §F.4.4.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles; nothing shared. SchemeAndStackFoundations §1.17 owns projective quotients by finite groups and is cited; EtaleDualityAndPerverseSheaves §7.6 owns the Lefschetz numbers and cites §§F.2.5a and F.10.4a; no other roadmap, on main or open, states the compact-support quotient formula or the free-action perfectness over a general base. No other open pull request changes this folder.

Source independence: changed passages only; 6 passages compared with 3 sources (the two statements and the two routes against dudas-michel-2015 line 2636, illusie-zheng-odds-and-ends lines 796–818 and sga1 lines 3710, 3849, 3925), none shared beyond formulas; largest share among the changed passages sga1, 4 of 8 locators; the arrangement was not compared, as no layer was added, removed or reordered.

Research link: §§F.2.5a and F.10.4a are cohomological inputs of Deligne–Lusztig character theory (Deligne–Lusztig 1976, as presented in Dudas–Michel 2015, §13); §F.10.4a is Theorem 3.2 (b) of Illusie–Zheng (2013). The roadmap as a whole builds the foundations of SGA 4, SGA 4½ and Bhatt–Scholze (2015). Rests on the README's references and the two texts read.

## Not verifiable

- The published version of Illusie–Zheng (Int. Math. Res. Not. 2013) is behind a paywall; arXiv v3, which the README links, was read, and its numbering could not be compared with the printed one.
- SGA 4½ [Th. finitude], the locator of §F.3's finiteness that §F.10.4a uses through §F.3: no text held (untouched by this change).

## Source issues

- none

## For the human reviewers

- §F.2.5a's cohomological clause (README lines 1720–1723) is stated over every algebraically closed field. Its one locator, Dudas–Michel's 2015 lecture notes (dudas-michel-2015, an author's page, not refereed), covers only `𝔽̄_q`; the general case rests on the section's own route.
- The two recorded decisions concern roadmaps of the RiemannHypothesisForDirichletLFunctions family and name nothing in this folder; §§F.2.5a and F.10.4a, which FiniteReductiveGroups 3.2 now cites, do state what it cites.
