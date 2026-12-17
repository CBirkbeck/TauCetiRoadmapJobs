# Review of GaloisActionOnEtaleCohomology (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `cb36662`. Five citations of AdicSpacesPartIV now name §R4.3; that section on `main` holds *proetale-site-functoriality* for an arbitrary morphism of locally noetherian analytic adic spaces, with `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` and composition, which is what §1.1 (setting (b)) and §1.2 use. The folder is unchanged since the head the previous review read, the build and the dependency check pass, and the pull request's text agrees with the head. Accepted with no findings: one small correction and two format notes, all on untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §4.4 states a theorem that it says belongs to ClassicalAdicEtaleCohomology Layer 11, which is on `main` and open to additions

In §4.4, line 449, the finiteness theorem for quasi-compact quasi-separated adic spaces locally of finite type over `Spa(C, 𝒪_C)` without an algebraic presentation ends with "the theorem belongs with it in Layer 11 of that roadmap". ClassicalAdicEtaleCohomology is on `main` and its Layer 11 holds §§11.1–11.3, so the statement would be added there as §11.4 and cited from here; stating it in the consumer is the course for a supplier that is completed or still a pull request. A separate pull request could do this. It changes no statement.

## N01 — Untouched text: three citations still name AdicSpacesPartIV by its layer "R4"

The definition of `c_a` in §1.1 (line 105), the last bullet of §1.2 (line 135) and the Layer 1 Dependencies (line 191) each use a clause of §R4.3 (composition, or `ν ∘ f_proét ≅ f_ét ∘ ν`), so "§R4.3" would fit there as in the five places this pull request changes.

## N02 — Untouched text: 45 lines of the README locate sources by line numbers of a text extraction

A reader of the published texts cannot resolve them. For example "(dejongvanderput1996, §3.6, lines 1481–1488.)" in §§1.1 and 1.2 is printed page 36 of that article, as the References already say. The description leaves this out on purpose.

## Previous findings

The previous review (of this pull request at `56298b1`) had no findings, and the folder has not changed since that head. Its remarks, at this head:

- C01 (the §4.4 theorem belongs in ClassicalAdicEtaleCohomology Layer 11): stands, in untouched text (C01 here).
- N01 (three citations of AdicSpacesPartIV as "R4" at lines 105, 135, 191): stands, in untouched text (N01 here).
- N02 (line-number locators): stands, in untouched text; the description defers it (N02 here).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 (b): `c_a` from §R4.3's `(g∘f)_proét ≅ g_proét ∘ f_proét` | `X = Spa(ℚ_2, ℤ_2)`, `Y = Spa(C, 𝒪_C)`, `a = Spa(σ̂)`, `M = μ_5`; `f = a`, `g = p` | pullbacks: `(p∘a)^{-1} ≅ a^{-1}p^{-1}`; `H⁰ = μ_5(C)`; Frobenius lift gives `a^♮(ζ) = ζ²` (2 has order 4 mod 5) | agrees with the first Check of §1.1 | none |
| §1.1 (b), degenerate | `a = id` | `id^{-1}p^{-1} ≅ p^{-1}` is the identity; `a^♮ = id` | agrees | none |
| §1.1 Check, wrong-convention control | `(a^{-1})^♮` in place of `a^♮`, `σ(ζ) = ζ²` | `σ^{-1}(ζ) = ζ³` since `2·3 ≡ 1 mod 5`; `ζ³ ≠ ζ²` | Check separates the conventions | none |
| §1.2: `ν`-equivariance via §R4.3 `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | `f = σ_X` on `X_C`, `X = Spa(ℚ_2, ℤ_2)`, `M = μ_5` | étale side `μ_5(C)`, `ζ ↦ ζ²`; pro-étale `H⁰(ν^*μ_5) = μ_5(C)`, `ζ ↦ ζ²` | equivariant | none |
| §R4.3's hypotheses cover the use | `pr_C : X_C → X`, `C/K` infinite; `σ_X` not `C`-linear | neither is locally of finite type; §R4.3 says "`f` arbitrary"; `X_C` locally noetherian (`C⟨T_1..T_n⟩` noetherian) | covered | none |
| Contract bullet, line 559, against §R4.3 | its three clauses | base change for arbitrary `f`; `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X`; `(g∘f)_proét ≅ g_proét ∘ f_proét`: each in §R4.3 | matches | none |
| Headline `exists_galois_continuousAut_equiv` (unchanged) | `σ = 1`; `K = ℂ_p` | `e 1` extends `id` on dense `K̄`, so `e 1 = id`; `G_K = 1` and `Aut_cont(C/K) = {id}` | bijection of singletons; holds | none |
| C01: §4.4 finiteness, degenerate | `Z = Spa(C, 𝒪_C)`, `F = ℤ/n` | `H⁰ = ℤ/n`, `H^{q>0} = 0` | finite; agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*) | yes, on `main` (heading "R4.3 the pro-étale site and `ν`") | yes: arbitrary `f` between locally noetherian analytic adic spaces, composition | changed citation |
| §1.1 | AdicEtaleGeometry A1.6 | yes | yes: the étale site, its base change and coherence | — |
| §1.1 | AdicSpacesPartII §R0.7 (*fibre-products-existence*) | yes | yes: fibre products, for the base-change case | — |
| §1.1 | ClassicalAdicEtaleCohomology §§1.1, 1.3 | yes | yes: module sheaves and derived direct images; the étale/pro-étale comparison | — |
| §1.1 | SchemeAndStackFoundations §§1.10, 2.1 | yes | yes: small étale site functoriality; pullback on sites | — |
| §1.1 | EnhancedDerivedSheaves §§0.1–0.4 | yes | yes: enhanced categories, replacements, tensor and limits, coherent derived functors | — |
| §1.1 | EtaleCohomologyFoundations §F.1 | yes | yes: derived sheaves and coherent diagrams | — |
| §1.2 | AdicSpacesPartIV §R4.3 | yes | yes: `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | changed citation |
| §1.2 | AdicSpacesPartII §R0.7; AdicEtaleGeometry A1.6; ClassicalAdicEtaleCohomology §§1.1, 1.3; EnhancedDerivedSheaves §0.1 | yes | yes, as in §1.1 | — |

- Source locators checked against the text: 1, dejongvanderput1996 §3.6 (dejongvanderput1996 lines 1476–1488, printed page 36), the locator of §§1.1 and 1.2: the action through the morphism of `X_K` over `σ` and its compatibility with the projection. No README locator is flagged unverified. Of the seeded sample, §§1.1 and 1.2 hold the changed text; the other targets are untouched and unaffected.
- Library declarations opened: none named by the diff. The three declarations of `Suggested.lean` were compared with their elaborated types; none lost a binder.
- Cross-roadmap citations resolved: 15 items of the two changed *Needs* lines, plus the Scope and contract bullets, all on `main`.
- Automatic checks: all passed (the bare `import Mathlib` gets no remark). Elaboration of `Suggested.lean`: one `sorry` warning at line 120 and nothing else.
- Dependency check: `depcheck: 41 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base no layer, heading, item or Lean declaration is removed or retitled. Every file the pull request changes lies in a folder it names as its own. The other open pull request touching this folder (#5417) merges cleanly with this one.
- Pull request text: the folder's row ("Five citations … name §R4.3 instead of the whole layer R4"), "Nothing here changes what a target states" and the deferral of the line-number locators agree with the head.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; nothing newly shared. ClassicalAdicEtaleCohomology §1.11 leaves the geometric Galois action to this roadmap's §3.1, EtaleCohomologyFoundations §F.4.6 owns the scheme action §2.6 compares with, and the change moves no ownership.

Source independence: changed passages only. 5 changed passages compared with 1 source (dejongvanderput1996 §3.6), none shared: they are citations of a roadmap section. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness; Hansen–Zavyalov (2023, Theorems 3.3.1–3.3.2) study these representations and §4.4 follows Huber (2007, Corollary 5.6). Rests on README §§3.1, 4.4 and its References.

Scope: mainstream mathematics — de Jong–van der Put, Doc. Math. 1 (1996); Berkovich, Publ. Math. IHÉS 78 (1993); Huber, Ann. Inst. Fourier 57 (2007): venues read on the articles' first pages. Scholze (Forum Math. Pi 2013) read as arXiv v2 only; Hansen–Zavyalov is a preprint beside these.

## Not verifiable

- The description's runs of `check_sections.py`, `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py` were not rerun.
- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified; their texts were not read, and none is cited in the changed text.

## Source issues

- none

## For the human reviewers

- none
