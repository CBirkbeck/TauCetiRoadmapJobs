# Review of GaloisActionOnEtaleCohomology (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `cb36662`. Five citations of AdicSpacesPartIV now name §R4.3, and that section on `main` holds *proetale-site-functoriality*. It covers an arbitrary morphism of locally noetherian analytic adic spaces, the comparison `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` and composition. This is what §1.1 (setting (b), the coherence `a^{-1}p^{-1} ≅ (p∘a)^{-1}`) and §1.2 (the `ν`-equivariance, along the non-finite-type `pr_C`) use. The pull request's text agrees with the head. Accepted with no findings: one small correction and two format notes, all on untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §4.4 states a theorem that it says belongs to ClassicalAdicEtaleCohomology Layer 11, which is on `main` and open to additions

This remark is carried from earlier reviews. In §4.4, line 449, the finiteness theorem for quasi-compact quasi-separated adic spaces locally of finite type over `Spa(C, 𝒪_C)` without an algebraic presentation ends with "the theorem belongs with it in Layer 11 of that roadmap". ClassicalAdicEtaleCohomology is an active roadmap on `main`, and its Layer 11 holds §§11.1–11.3. That means the statement would be added there as §11.4 and cited from here. Stating it here is the course for a completed supplier or one that is still a pull request. A separate pull request could do this. It changes no statement.

## N01 — Untouched text: three citations still name AdicSpacesPartIV by its layer "R4"

This pull request fixes the four places the earlier note named, plus §1.1 (b). Three more remain: the definition of `c_a` in §1.1 (line 105), the last bullet of §1.2 (line 135, "AdicSpacesPartIV R4: `ν ∘ f_proét ≅ f_ét ∘ ν`") and the Layer 1 Dependencies (line 191). Each uses a clause of §R4.3, so "§R4.3" would fit there too.

## N02 — Untouched text: 45 lines of the README locate sources by line numbers of a text extraction

This remark is carried from earlier reviews, and the description leaves it out on purpose. A reader of the published texts cannot resolve these locators. For example, "(dejongvanderput1996, §3.6, lines 1481–1488.)" in §§1.1 and 1.2 is printed page 36 of that article.

## Previous findings

The previous review (of pull request #6716 at `1b9f476`) had no findings. Its remarks, at this head:

- N01 (AdicSpacesPartIV cited as "R4 (*proetale-site-functoriality*)" at lines 126, 144, 512, 559): repaired at those four lines and at line 103, which now read "AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*)". Three further layer-level citations remain in untouched text (N01 here).
- N02 (line-number locators): not repaired. The text is untouched and the description defers it on purpose (N02 here).
- N03 (the stale generated merge-order block of #6716's description): does not apply. This pull request's description has no such block.
- D01 (the §4.4 theorem belongs in ClassicalAdicEtaleCohomology Layer 11): stands, in untouched text (C01 here).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 (b): `c_a` from §R4.3's composition `(f ≫ g)* ≅ g* ⋙ f*` | `X = Spa(ℚ_2, ℤ_2)`, `Y = Spa(C, 𝒪_C)`, `a = Spa(σ̂)`, `M = μ_5`, `f = a`, `g = p` | `(p∘a)^{-1} ≅ a^{-1}p^{-1}`; `H⁰ = μ_5(C)`; Frobenius lift: `a^♮(ζ) = ζ²` | agrees with §1.1 first Check | none |
| §1.1 (b), degenerate | `a = id` | coherence `id^{-1}p^{-1} ≅ p^{-1}` is the identity; `a^♮ = id` | agrees with `id^♮ = id` | none |
| §1.2 last bullet: `ν`-equivariance via §R4.3 `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | `f = σ_X` on `X_C`, `X = Spa(ℚ_2, ℤ_2)`, `M = μ_5` | étale side `μ_5(C)`, `ζ ↦ ζ²`; pro-étale `H⁰(ν^*μ_5) = μ_5(C)`, `ζ ↦ ζ²` | equivariant | none |
| §R4.3 hypotheses cover the use | `pr_C : X_C → X`, `C/K` infinite | `pr_C` not locally of finite type; §R4.3 allows `f` arbitrary; `X_C` locally noetherian (`C⟨T_1..T_n⟩` noetherian) | covered | none |
| Contract bullet, line 559, vs §R4.3 | three clauses | base change for arbitrary `f`; `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X`; `(g∘f)_proét ≅ g_proét ∘ f_proét`: all in AdicSpacesPartIV §R4.3 | matches | none |
| Headline `exists_galois_continuousAut_equiv` (unchanged) | `K = ℚ_p`; `σ = 1`; `K = ℂ_p` | `C = ℂ_p`; `e 1 = id` (extends id on dense `K̄`); `G_K = 1`, `Aut_cont = {id}` | bijection of singletons; holds | none |
| C01: §4.4 finiteness, degenerate | `Z = Spa(C, 𝒪_C)`, `B = ℤ/n`, `F = ℤ/n` | `H⁰ = ℤ/n`, `H^{q>0} = 0` | finite; agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*) | yes, on `main` | yes: arbitrary `f` between locally noetherian analytic spaces, composition | changed citation |
| §1.1 | AdicEtaleGeometry A1.6 | yes | yes: `smallEtale.map`, `etaleSheafPullback`, `smallEtale.mapComp` named in A1.6 | — |
| §1.1 | AdicSpacesPartII §R0.7 (*fibre-products-existence*) | yes | yes: fibre products for the base-change case | — |
| §1.1 | ClassicalAdicEtaleCohomology §§1.1, 1.3 | yes | yes: module sheaves, `Ra_*` unit, `ν` adjunction; étale/pro-étale comparison | — |
| §1.1 | SchemeAndStackFoundations §§1.10, 2.1 | yes | yes: `smallEtale_map_comp`; pullback on sites | — |
| §1.1 | EnhancedDerivedSheaves §§0.1–0.4 | yes | yes: enhanced category, replacements, tensor, coherent functors | — |
| §1.1 | EtaleCohomologyFoundations §F.1 | yes | yes: finite-coefficient cohomology and cup products on schemes | — |
| §1.2 | AdicSpacesPartIV §R4.3 | yes | yes: `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | changed citation |
| §1.2 | AdicSpacesPartII §R0.7; AdicEtaleGeometry A1.6; ClassicalAdicEtaleCohomology §§1.1, 1.3; EnhancedDerivedSheaves §0.1 | yes | yes, as in §1.1 | — |

- Source locators checked against the text: dejongvanderput1996 §3.6 (dejongvanderput1996 lines 1476–1488, printed page 36), the locator of §§1.1 and 1.2. It supports the action through the morphism `X_K → X_K` over `σ` and the identification `α ∘ Φ_σ = α`. No README locator is flagged unverified. Of the seeded sample, §§1.1 and 1.2 fall in the changed text and the rest is untouched.
- Library declarations opened: none named by the diff. The pinned Tau Ceti has no étale site on adic spaces (searched for `smallEtale` and `EtaleSite` under adic), so the docstring's "not statable" list stands.
- Cross-roadmap citations resolved: 15 items of the two changed *Needs* lines (9 in §1.1, 6 in §1.2), plus the Scope and contract bullets, all on `main` (AdicSpacesPartIV `R4.3` heading at line 254 of its README, *proetale-site-functoriality* inside it).
- Automatic checks: all passed. The bare `import Mathlib` note gets no remark. Elaboration of `Suggested.lean`: one `sorry` warning at line 120 and nothing else.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Repository section check on this roadmap against `origin/main`: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
- Record: against the merge base no layer, heading, item or Lean declaration is removed. Nothing changes outside the folders the pull request names as its own. The other open pull request touching this folder (#5417) adds one line to `metadata.toml` and merges cleanly.
- Pull request text: the folder's row ("Five citations … name §R4.3 instead of the whole layer R4") and the deferral of the line-number locators agree with the head. So does "Nothing here changes what a target states".

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology. Nothing is newly shared: ClassicalAdicEtaleCohomology §1.11 defers the geometric Galois action to this roadmap's §3.1, and EtaleCohomologyFoundations §F.4.6 owns the scheme action that §2.6 compares with. The change moves no ownership.

Source independence: changed passages only. 5 changed passages compared with 1 source (dejongvanderput1996 §3.6, the source of their sections); they are citations of a roadmap section and share no wording. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness. Hansen–Zavyalov (2023, Theorem 3.3.2) study inertia on these groups, and §4.4 rests on Huber (2007, Corollary 5.6). This rests on README §§3.1, 4.4 and both sources as read in earlier rounds.

## Not verifiable

- The description's runs of `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py` were not rerun. Its `check_sections.py` sentence was rerun for this roadmap and agrees.
- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified. Their texts were not read, and none is cited in the changed text.

## Source issues

- none

## For the human reviewers

- none
