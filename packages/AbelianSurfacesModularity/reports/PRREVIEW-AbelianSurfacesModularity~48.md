# Review of AbelianSurfacesModularity (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `b25317f`. The change replaces two layer citations in §7.1 (the weight sentence and the *Needs:* paragraph) by citations of AutomorphicGaloisRepresentationsPartII §AG2.0.4 and §AG2.P.2; both sections exist and state what §7.1 uses, the weight argument was recomputed, and the dependency check, the section check and the elaboration of `Suggested.lean` pass. There is no finding and no small correction; two format notes stand from the previous review and do not block. The ten supplier gaps inherited from `main` are closed at this head. One fact about the main source's publication status is left for the human reviewers.

## N01 — §7.1 and the supplier contracts still cite the layers AG2.0 and AG2.P for facts that §AG2.0.4 and §AG2.P.2 state

Line 870 ("AG2.P"), the second citation of line 872 and line 883 ("AG2.0"), the scope paragraph at line 1088 and the contract at line 1211 cite the layer where the *Needs:* paragraph of §7.1 (line 885) now names the section. Every one resolves; writing the section ids there would make the prose and the contracts name what the *Needs:* paragraph names.

## N02 — Untouched text: line-number locators in Layers 7–9, the library contracts and the References

Some lines give a line of a text extraction or a line number after a library file (for example "§10.2, pp. 213–214, line 9896" in §7.1, line 866; "(line 95)" after `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`, line 1102; "lines 12056–12072" in the BCGP21 entry of the References, line 1260). A reader of the arXiv version cannot resolve the first kind, and the second drifts with the next commit. Keep the theorem, the printed page, the declaration and the file; drop the line numbers.

## Deferred findings

- D01 — resolved: the README at this head has no "must provide" contract; the ten contracts were replaced by section citations in the text `main` now has.

## Previous findings

The previous report, of `7bbc75a`, had no finding (no R-numbered remark). Its other remarks, at this head:

- N01 (mixed layer and section citations) — not repaired: "AG2.P" at line 870, "AG2.0" at lines 872, 883, 1088 and 1211; N01 above.
- N02 (line-number locators) — not repaired: the lines stand; N02 above.
- The ten inherited "must provide" contracts — closed: a search of the README for "must provide", "to be provided" and `gap:` finds nothing.

The 164 lines by which the folder differs from `7bbc75a` are `main`'s text (new §§1.6 and 2.7, the rewritten routes of §§0.1 and 0.3, the closed contracts, `core = true` in `metadata.toml`), taken by the merge of `main`; against the merge base the pull request's own change is the two lines of §7.1.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes (line 433 of that README, "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight"; the folder has no change against `main`) | yes | States a_τ+a_τ′=wt(χ) when τ and τ′ restrict to c-conjugate embeddings of the maximal CM or totally real subfield F₀, with c=id when F₀ is totally real, and wt(χ) even then. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (line 115, "AG2.P.2 Finite-coefficient periods, descent and geometric comparison") | yes | Finite-coefficient period functors with strict comparisons inherited by commuting idempotent images, which gives the de Rham property of a direct summand of ρ restricted to G_K. |
| §7.1 | ArithmeticGaloisRepresentations §5.12 | yes ("5.12 Potentially abelian representations"; folder unchanged against `main`) | yes | Irreducible ρ with ρ(G_L) abelian: ρ restricted to G_L is ⊕χ_i^(⊕a), ab=n, one Gal(L/F)-orbit, ρ induced from the stabiliser field of degree b; b=1 iff finite projective image. Any field F, so F=ℚ, n=4 is covered. |
| §7.1 | ArithmeticGaloisRepresentations §7.1 | yes ("7.1 Powers, tensor induction, restriction of scalars", paragraph **Tensor induction**) | yes | Defines As(ρ)=⊗-Ind for K/F quadratic and its η-twist, with characteristic polynomials on both cosets. The tensor induction (flip without sign) is what §7.1 here calls As⁺; that section does not use the symbol. |
| §7.1 | ArithmeticGaloisRepresentations §7.6 | yes ("7.6 Zariski closures, strong irreducibility, projective lifting", paragraph **Projective lifting**) | yes | Every continuous P into H(ℚ̄_ℓ) lifts through a finite central stage, specialised to GL_n → PGL_n; two lifts differ by a character. Finite projective image therefore gives finite up to twist, as used for b=1 and b=2. |
| §7.1 | AutomorphicGaloisRepresentations §3.13 | yes ("3.13 Geometric characters and algebraic Hecke characters"; this pull request changes that README elsewhere, not this section) | yes | A continuous character of G_K, unramified outside a finite set and de Rham above ℓ, is the avatar of an algebraic Hecke character. §7.1 checks the ramification hypothesis before applying it. |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §13.3 | yes ("13.3 Automorphic induction of a quadratic Hecke character"; folder unchanged against `main`) | yes | Cuspidal AI_(K/F)(ψ) for quadratic K/F and ψ with distinct conjugates; §7.1 supplies ψ≠ψ∘σ from irreducibility. |
| §7.1 | ModularityAndLanglandsExtensions §1.9 | yes ("1.9 The odd Artin conjecture over totally real fields (Pilloni–Stroh), as used for `A₅` images"; section untouched by this pull request) | yes | Odd finite-image two-dimensional representations over totally real E satisfy strong Artin; used for the odd Artin factors of the b=2 branch. |
| §7.1 | ModularityAndLanglandsExtensions §1.11 | yes ("1.11 Ramakrishnan: the automorphic tensor product `GL₂ × GL₂ → GL₄`") | yes | Isobaric π⊠π′ on GL₄ with factors at every finite place and a cuspidality criterion, including the dihedral case; used for the tensor products of the b=2 branch. |
| §7.1 | ModularityAndLanglandsExtensions, Automorphic induction and its cuspidality criterion | yes (the `####` heading of that title, which carries no id) | yes | For cyclic L/F and unitary cuspidal σ, rec(AI(σ)_v)=⊕_(w∣v) Ind rec(σ_w) at every place; extended to essentially unitary cuspidals by a norm twist, which covers the algebraic ψ. |
| §7.1 | GL2AutomorphicRepresentationsAndTransfer R17.5.1 and R17.5.4–R17.5.7 | yes (headings R17.5.1, R17.5.4, R17.5.5, R17.5.6, R17.5.7; folder unchanged against `main`) | yes | Dihedral, tetrahedral and octahedral Artin automorphy at every place, finite-image projective lifting and the all-place upgrade, over any number field F. The citation carries no § sign, as on `main`. |

The *Needs:* paragraph of §7.1 changes only in its two AutomorphicGaloisRepresentationsPartII items; the nine other rows are citations unchanged from `main`, opened at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1 weight sentence: K₀ totally real gives 2a_τ=wt(ψ), wt even (via §AG2.0.4) | K=ℚ(2^(1/4)), K₀=ℚ(√2); K totally real quartic with ψ=‖·‖_K | ℚ(2^(1/4)): c=id on K₀, τ′=τ allowed, so a_τ+a_τ=wt at all four τ. ‖·‖_K: a_τ=−1, wt=−2, 2·(−1)=−2, even | true | none |
| §7.1, next sentence: then ψ is finite order times a power of the norm | a_τ=m=wt/2 at every τ | ψ·‖·‖^m has exponents m+m·(−1)=0, so it is trivial on the identity component at infinity: finite order | true | none |
| §7.1, K₀ imaginary CM: K₀=K with E=K⁺, or K₀=E imaginary quadratic; K/E quadratic | K=ℚ(√(1+i)) (non-CM, only subfield ℚ(i)); K=ℚ(ζ₅) | ℚ(√(1+i)): K₀=ℚ(i)=E, [K:E]=2. ℚ(ζ₅): K₀=K, E=ℚ(√5), [K:E]=2 | true | none |
| §7.1 last Check: quartic CM, exponents 0 and 1 on each conjugate pair | K quartic CM | a_τ+a_τ̄=0+1=1=wt, odd; a_τ≠wt/2, so not parallel and not excluded by the totally real case | true | none |

- Source locators checked against the text: 0 new. None of the 15 seeded targets (0.1, 0.2, 0.3, 1.5, 1.6, 2.6, 2.7, 3.1, 4.4, 4.11, 4.12, 6.3, 6.5, 6.6, 9.1) lies in a passage the change adds, alters or affects; the two changed lines carry no source locator.
- Cross-roadmap citations resolved: 11 (the table above: the 2 the change rewrites and the 9 other items of the same *Needs:* paragraph), each opened in the supplier's README at this head.
- Library declarations opened: 0 new; `Suggested.lean` (45 lines) declares nothing, so no signature comparison or one-tactic probe applies. Its docstring names each headline of Layers 0–9 as not statable with the carrier it lacks; unchanged by this pull request.
- Record against the merge base `b25317f`: 10 layers, none removed, retitled or added; headings 0 removed, 0 added; Lean declarations 0 removed, 0 added; 2 insertions and 2 deletions, both in §7.1 (lines 872 and 885).
- Supplier order: `depcheck: 108 roadmaps, 521 edges, 0 problem(s)`, no UPWARD or CYCLE line. Sections: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaborating `Suggested.lean` gives no output and exit code 0; no `sorry`, no `set_option`. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Pull request text: the title and description were read against this head. The description has no entry for this roadmap; its sentence "In the other changed READMEs only citations change" holds here (two citations). "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file": the diff against `main` lists exactly 91, 15 and the one record file, and nothing outside `TauCetiRoadmap/` but that file.
- Overlaps: #7284 also changes this README (citations of AutomorphicLFunctionsAndLocalFactors in §§0.1, 0.3, 7.3 and the contracts, 19 lines against `main`), none of them the two lines of §7.1; the description's shared-folders paragraph states the order (the second to merge is rebased). No id this README cites is dropped by an open pull request; this pull request drops none. The ids two pull requests both add (ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are cited nowhere in this README.
- Filed text: none found.

Downstream use: not repeated; a review of a change, and no statement changed.

Overlap check: read GSp4NonregularModularityLifting, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensionsPartII, ModularityAndLanglandsExtensions, EllipticCurveModularityTotallyReal (the third list is empty); nothing shared. None states the potentially abelian case of §7.1; the first two name this roadmap as a consumer.

Source independence: changed passages only; the 2 changed lines alter two citations of another roadmap and no wording set beside a source, so 0 passages compared with 0 sources. Largest share of locators BCGP25, as in earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as an earlier review read it.

Scope: mainstream mathematics — number theory. Headlines: Boxer–Calegari–Gee–Pilloni, arXiv:2502.20645v1 (2025), a preprint, counted with refereed literature stating its notions: the same authors' potential modularity paper (arXiv listing: to appear in Publ. Math. IHÉS, 2021) and Thorne, Math. Z. 285 (2017). No cited author is the pull request's author.

The change adds no section, no target and no source, so the `Scope:` line is the previous report's and the check was not repeated.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report was available for this head, so the kinds the pull request's record file gives for this folder's units were not checked.
- KIS99, THORNE17 and FC90: settled as uncertified, no text; none is cited by a passage this pull request changes.
- The description's counts of fingerprint changes (2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) were not recomputed.

## Source issues

- none

## For the human reviewers

- BCGP25, the source with the largest share of the locators and the carrier of the headline theorems, is cited as arXiv v1 (2025); the README's References (line 1259) give no journal reference for it.
