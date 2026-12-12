# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 105 lines changed since `6370523`, and of the pull request's title and description against this head. The change is a merge of `main`, which now has its own §2.17 (twisted weighted orbital terms, moved up from §11.0a); the section this pull request adds on relatively compact support of orbital integrals on a maximal torus is therefore §2.22, placed after §§2.18–2.21 with its text unchanged, and every citation of it, in this README and in ExcursionOperatorsAndSpectralActionPartII, names §2.22. The description states the renumbering. No finding and no small correction; the two format notes of the previous review are carried, neither blocking; one licence question is left for the human reviewers.

## N01 — Two dependencies of the new units are still missing from the dependency lists

The Needs line of §6.30 (line 2768) does not list §1.8, whose CM field `F = F⁺F₀` part `(c)` uses, and Layer 2's Dependencies (line 1112) do not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs.

## N02 — The AdelicAlgebraicGroups contract still gives the range §§2.1–2.4, of which only §§2.2 and 2.4 are cited

No section of the README cites AdelicAlgebraicGroups §2.1 or §2.3, while the supplier contract (line 5686) keeps "§§2.1–2.4 and 4.1". Writing "§§2.2, 2.4 and 4.1" would match the parenthesis that follows it.

## Previous findings

- none: the previous report (of `6370523`) had no finding and no small correction. Its format notes N01 and N02 are not applied and are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.22 (formerly numbered 2.17): `T(F)_Ω` has compact closure in `T(F)` | `GL₂`, diagonal `T`, `Ω = GL₂(𝒪)`; `SL₂(ℚ₃)`, `γ = [[0,−1],[1,0]]` | char. poly in `𝒪[x]`, unit constant term: `a, b ∈ 𝒪^×`, `T(F)_K = T(𝒪)`. `dγd⁻¹ = [[0,−3^(2m)],[3^(−2m),0]]` for `d = diag(3^m,3^(−m))`; `−1` nonsquare in `ℚ₃`, centralizer compact | text identical to the section the previous review read; only the number changed |
| §2.17 at this head (from `main`): the bound `N(G) = sup(ψ(rank G), dim G)` that §4.10b and §§11.0a–11.0c now cite as "of §2.17" | `GL₂`: rank 2, dim 4 | `φ(6) = 2`, `φ(d) > 2` for `d > 6`: `ψ(2) = 6`; `N = sup(6, 4) = 6` | the definition stands in §2.17; the citations at lines 2036, 4369, 4408 resolve to it, none to §2.22 |
| Scope sentence, line 5642: §2.22 support, §2.19 inversion, §2.20 `I(G)`, §2.21 descent | each number against its heading | 2.18 tori classes, 2.19 inversion, 2.20 Kazhdan and `I(G)`, 2.21 cuspidal classes, 2.22 torus support | every number names the section described |

The rows for the untouched statements stand as in the previous review, of `6370523`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | ReductiveGroups Layer 7 | yes, on main | yes | structure theory: maximal tori and their transfer between inner forms |
| §1.6 | ReductiveGroups §§9B, 9B.3 and 9B.9 | yes, on main | yes | §9B.9 (`main`'s new unit) has the item on diagram automorphisms, obtained by applying §9B.3; §9B and §9B.3 unchanged |
| §1.6 | ReductiveGroupsPartII §RG2.1.1 | yes, on main | yes | quasi-split forms and the map to `Out(G)`; cited in the prose of the section |
| §1.6 | ReductiveGroupsPartII §RG2.1.5 | yes, on main | yes | `π₁`, `z`-extensions and the Kottwitz homomorphism |
| §1.6 | ProfiniteCohomology Layer 9 | yes, on main | yes | Hilbert 90 for the induced central torus |
| §1.12 | ReductiveGroupsPartII §RG2.1.5 | yes, on main | yes | field `z`-extensions |
| §1.12 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes | Lang's theorem and lifting |
| §1.12 | ReductiveGroupsPartII §RG2.4.2 | yes, on main | yes | the item *kottwitz-quotient* stands in §RG2.4.2 |
| §1.12 | ReductiveGroupsPartII §RG2.4.5 | yes, on main | yes | the item *kottwitz-rational-surjectivity* now stands in §RG2.4.5 (surjectivity of the Kottwitz map on rational points), as the changed line says |
| §2.17 | AutomorphicSpectralTheory §§6.10 and 6.15 | yes, on main | yes | §6.10 defines `J_M^G(γ,f)` with the convex-hull weight `v_M`; §6.15 the invariant `I_M^G` by subtraction over proper Levis; §2.17 extends both to twisted data |
| §3.3 | ReductiveGroups Layer 7 | yes, on main | yes | structure theory |
| §3.3 | ReductiveGroups Layer 2 | yes, on main | yes | Lie algebra and the adjoint representation |
| §3.3 | ReductiveGroups §§9B, 9B.3 and 9B.9 | yes, on main | yes | pinned groups, pinned comparison and diagram automorphisms; only the id 9B.9 is new in the line |
| §3.4 | ReductiveGroups §§9B, 9B.3 and 9B.9 | yes, on main | yes | as for §3.3 |
| §3.4 | ReductiveGroups Layer 2 | yes, on main | yes | Lie algebra and the adjoint representation |
| §6.4 | AutomorphicSpectralTheory §§7.0a–7.0b and §7.3 | yes, on main | yes | §7.0a: normalized twisted characters, with the quotient normalization for nongeneric unitary and residual Speh representations; §7.0b: local matching; §7.3: the Shintani identities |
| §6.4 | ReductiveGroupsPartII §RG2.5.1 | yes, on main | yes | the dual group and its Galois action |
| §6.12 | AutomorphicSpectralTheory §§7.0a–7.0b and 7.3 | yes, on main | yes | cyclic `GL_n` normalized characters, transfer and Shintani identities |
| §6.12 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes, on main | yes | tempered representations and the conditional Langlands classification |
| §7.1 | PELModuli §§M2.1, M2.3, M2.6, M2.8 and M2.9 | yes, on main | yes | rigidity, no automorphisms at neat level, formal smoothness at good primes, representability, the universal family |
| §7.1 | AbelianSchemesAndArithmeticModuli Layer A1 | yes, on main | yes | rigidity and normalized line bundles |
| §7.1 | AbelianSchemesAndArithmeticModuli §§A2.4, A2.5, A2.6 and A2.8 | yes, on main | yes | ample cohomology, polarizations, representatives, projective presentations |
| §7.1 | AlgebraicModuliForArithmeticGeometry §2.1 | yes, on main | yes | Hilbert families and graph parameters |
| §7.1 | SchemeAndStackFoundations §§1.2–1.6 and 1.14a | yes, on main | yes | algebraic spaces; §1.14a (Artin's bootstrap and fppf descent of algebraic spaces) is the id the changed line adds |
| §11.0a | AutomorphicSpectralTheory §§6.10 and 6.15 | yes, on main | yes | ordinary weighted integrals and invariantization |
| §11.0a | ReductiveGroupsPartII §RG2.3.6 | yes, on main | yes | Moy–Prasad lattices; the supplier's heading reads "Moy–Prasad filtrations" |
| §11.0b | AutomorphicSpectralTheory AS.6.10 and AS.6.15 | yes, on main (§§6.10, 6.15) | yes | weighted orbital integrals and the Levi recursion |
| §11.0c | AutomorphicSpectralTheory AS.6.6 and AS.6.12–AS.6.16 | yes, on main (§§6.6, 6.12–6.16) | yes | coarse trace formula, fine expansions, invariantization, invariant trace formula |
| §2.22 | ReductiveGroups Layer 7 | yes, on main | yes | structure theory: maximal tori, splitting fields, weights of a faithful representation |
| ExcursionOperatorsAndSpectralActionPartII §3.2 and Layer 3 Dependencies (lines 417, 445) | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes, at this head | yes | the compact closures `C_T` of orbital support; no citation of §2.17 for this fact remains |
| ExcursionOperatorsAndSpectralActionPartII (lines 33, 370, 397, 417, 425, 520, 681) | EndoscopicTransferAndUnitaryTraceComparison §§2.18, 2.20, 2.21 | yes, at this head | yes | numbers unchanged by the merge |
| Scope and ownership, line 5726 (from `main`) | §§2.17 and 11.0a | yes | yes | weighted terms now split between the two sections |

- Source locators read in the text: 0 new; the change adds or alters no source locator. The seeded-sample targets do not fall in the passages this pull request changes (§§2.14, 3.11, 3.12 and the others are untouched; §11.0a changed on `main`, not here).
- Change against `main` (`d39b787`, merge base `c62fffa`): 213 insertions, 10 deletions, the same count as at the previous head; 0 headings removed, 8 added (§§2.18–2.22, 3.20, 6.30, 12.23). Every other difference from `6370523` (ReductiveGroups §9B.9, ReductiveGroupsPartII §RG2.4.5, §7.3, §1.14a, the move of the weighted terms to §2.17) is `main`'s text and is absent from the pull request's diff.
- Cross-roadmap citations resolved: 32 rows above (every supplier citation of the sections whose lines differ from `6370523`, most of them changed on `main`; §4.10b cites no other roadmap); `main`'s README has `### 2.17 Twisted weighted orbital terms and weighted distributions` at line 964, and no section 2.22, so the new id is free.
- Dependency check: `depcheck: 36 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder. `Suggested.lean` is unchanged, declares nothing (its docstring says why no headline is statable) and elaborates with no error or warning; there is no declaration for `#check` or the one-tactic probe.
- Pull request text: title and the full live description read against the head. The table of new units gives this roadmap §§2.18–2.22, §3.20, §6.30 and §12.23; the merge-order notes say that `main` keeps §2.17 for the weighted terms, that this pull request's torus section is §2.22, and that its citations here and in ExcursionOperatorsAndSpectralActionPartII name §2.22. No sentence is contradicted by the head.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared. The other open revisions that add a §2.17 to this roadmap add the section `main` now has, so they no longer collide with this pull request's numbering.

Source independence: 1 passage compared with 1 source (changed passages only): §2.22, whose text is that of the section the previous review compared with Hansen 2026 §2.3; none shared. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.18–2.22 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets (§§1.9, 2.14, 3.11, 3.12, 6.1, 6.19, 6.22, 7.2, 8.8, 10.1, 10.6, 10.15, 11.0c, 11.2, 13.7) are not changed by this pull request since the head the previous review read and were not re-verified in a review of the change.
- Textual conflicts of this README with the other open pull requests that edit it were not recomputed; the description's statement of them was read, not rerun.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
