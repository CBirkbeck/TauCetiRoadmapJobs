# Review of PadicComparisonForFunctorCohomology (pull request #3429 at 85c96fe)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `fc041d6`: the wording on `MaxAdmissible` and crystallinity in the Summary, the Conventions, 8.1, 8.3 and the scope list, and the display of the Hodge–Tate decomposition in 6.5. Every changed sentence was checked against PadicPeriodRings §§1.1–1.4, 3, 4.1–4.3, CrystallineRepresentationsAndKisinModules §§3.1, 3.7, 7.1, 7.2 and PadicHodgeTheory §§0.1, 0.4, 8.1 as this pull request leaves them, and is correct; the folder is accepted. No finding; one small correction (the rewritten scope list and the sections it points to now name different owners for two imports) and no format note. One question of scope is left for the human reviewers.

## C01 — The rewritten scope list and the sections it points to name different sections for the same two imports

The scope list now reads "The Galois invariants of `ℂ_p(r)`: PadicPeriodRings §§1.1, 1.4 (8.2)" (line 1494), but 8.2 itself cites PadicHodgeTheory §0.1 for them, in its Origin, its route and its *Needs:* line (lines 1307, 1318, 1342), and PadicPeriodRings is in no line of 8.2. In the same way the list gives the crystalline carriers to PadicPeriodRings §§3, 4.1 "(Conventions, …)" (lines 1494–1496), while the Conventions and the table of symbols say that `A_cris` and `B_cris` "are those of PadicHodgeTheory §0.4" (lines 127, 162); PadicHodgeTheory §§0.1 and 0.4 are no longer in the scope list at all. A reader who goes from the list to 8.2 or to the Conventions finds another owner than the one promised. Nothing is false: at this head PadicHodgeTheory §0.1 and §0.4 import exactly these objects from PadicPeriodRings, so both citations resolve.

Of the two sections named for the invariants, §1.1 of PadicPeriodRings is the Galois action on `ℂ_p`; `ℂ_p^{G_F} = F` is its §1.2 (Ax–Sen–Tate) and the vanishing of `ℂ_p(r)^{G_F}` for `r ≠ 0` is the `H⁰` statement of its §1.4.

The smallest change: in 8.2 (three places), "PadicPeriodRings §§1.2, 1.4" for "PadicHodgeTheory §0.1", and "§§1.2, 1.4" in the scope list; in lines 127 and 162, "PadicPeriodRings §§3, 4.1" for "PadicHodgeTheory §0.4". Keeping the PadicHodgeTheory citations and adding them back to the scope list would do as well.

## Previous findings

The previous report had no finding (no R01). Its other remarks:

- C01 — repaired: the Summary now says "the auxiliary `B_max` condition `MaxAdmissible` is equivalent to crystallinity"; the opening of Layer 8 and the scope list say `MaxAdmissible`; the route and *Needs:* of 8.1 (d) name §7.2(g).
- C02 — repaired: the *Needs:* line of 8.3 names PadicPeriodRings §§4.1, 4.3, the route of 8.3 (a) names §4.3 for the dimension equality, and the scope list gives the carriers and the predicate to PadicPeriodRings. The repair left the mismatch of C01 above.
- N01 — repaired: "the maximal unramified subfield `K_0` of `K_Γ`"; the general-filter sentence now names `MaxAdmissibleAlong` and `PotentiallyMaxAdmissible` with their section.
- N02 — repaired: 8.1 says "carried along `ι_Y`", the map of 8.3 is `ι_max`, and 6.5 displays the decomposition on `H^i_ét(Y_Ω, ℚ_p)`.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the supplier or source side | Result |
|---|---|---|---|---|
| Summary, changed: `MaxAdmissible` ⇔ crystalline (8.3) | `T = 0`; `ℚ_p(1)`; `ℚ_p(η)`, `η` ramified of finite order | both hold; `t⁻¹⊗e` spans, both hold; `D_max = D_cris = 0`, both fail | CrystallineRepresentationsAndKisinModules §7.2 (g): no finite dimension or continuity assumed | true |
| Conventions, changed: `MaxAdmissibleAlong`, near-`1` case `PotentiallyMaxAdmissible` (§3.1) | filter `{Γ}`; filter "near `1`" | `{Γ}` gives `MaxAdmissible`; near `1` gives the potential condition | §3.1 lines 593–600: `Fix_F(B_max⊗T)` spans; the two specialisations as stated | citation resolves |
| 6.5, changed display: `ℂ_p ⊗ H^i_ét(Y_Ω, ℚ_p) ≅ ⊕_a ℂ_p(−a) ⊗_F H^{i−a}(Y_F, Ω^a)` | `i = 0`: `ℂ_p = ℂ_p ⊗_F F`; `Y = ℙ¹`, `i = 2`: `ℂ_p(−1)` on both sides; curve of genus `g`, `i = 1`: `2g = g + g` | twist `−a` on the summand of Hodge degree `a`; `Y` proper smooth in 6.5; agrees with 8.2's display | PadicHodgeTheory §8.1: `C⊗Vⁱ = ⊕_a C(−a)⊗Hⁱ⁻ᵃ(X,Ωᵃ)`; Scholze2013 lines 141–148 (Corollary 1.8) same twist | true |
| 8.1 (d) route, changed: fixed elements ⇒ `MaxAdmissible` ⇒ crystalline by §7.2 (g) | `1 ⊗ ι_Y` equivariant `B_max`-linear isomorphism; `Vⁿ(Y) = 0` | carries fixed elements onto fixed elements, spanning preserved; zero case trivial | §7.2 (g) holds for any rational representation of `(Γ, j)` | proves (d) as stated |
| 8.3 (a) route, changed: comparison-map predicate ⇒ `dim_{F_0} D_cris = dim_{ℚ_p} Vⁿ(Y)` | `ρ∘j⁻¹` on `G_F`, continuous by 5.3 (b), finite-dimensional by 5.3 (a); `ℚ_p(1)`: 1 = 1 | `α` bijective, so ranks over `B_cris` agree | PadicPeriodRings §4.3: for continuous finite-dimensional `V`, `IsCrystalline` iff the dimension equality; `K = F`, `K₀ = F_0` | proves (a) as stated |
| 8.3 (b) route, changed only in the name `ι_max` | `γ_2(ξ) ↦ 2(ξ/p)²` for `p = 2` | injective, `φ`- and `G_p`-compatible | PadicPeriodRings §4.1 (`A_cris → A_max` injective); §7.1 (c), (d) | unchanged mathematics |
| Scope list, changed: invariants of `ℂ_p(r)` at PadicPeriodRings §§1.1, 1.4 | `r = 0`: `F`; `r ≠ 0`: 0 | 8.2 uses both values | §1.2 `ℂ_p^{G_K} = K`; §1.4 `H⁰(G_K, ℂ_p(i)) = 0` for `i ≠ 0`; §1.1 is the action only | resolves; section numbers imprecise (C01) |

The rows for untouched statements stand as in the previous review, of `fc041d6`.

- Changed passages reviewed: 9 hunks (Summary line 23–25; Conventions lines 130, 136–138; 6.5 lines 957–960; Layer 8 opening; 8.1 route and *Needs:*; 8.3 route and *Needs:*; three scope-list entries). Text depending on them read: 6.5 in full, 8.1, 8.2, 8.3 in full, table of symbols.
- Cross-roadmap citations resolved at this head (14): PadicPeriodRings §§1.1, 1.2, 1.4, 3, 4.1, 4.2, 4.3; CrystallineRepresentationsAndKisinModules §§3.1, 3.7 (a), (c), 7.1 (c), (d), 7.2 (a), (d), (g); PadicHodgeTheory §§0.1, 0.4, 8.1.
- Published locators read against the text: 1 (Scholze2013 line 141, Corollary 1.8, the Origin of 6.5, against the changed display). Of the seeded sample, 6.5 and 8.1 fall in the changed text; the diff changes no published locator.
- Merge base against head: 8 layers keep id and title; no heading, item or Lean declaration removed, added or restated.
- Supplier order: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no upward line, no cycle.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (unchanged since `fc041d6`: a module docstring and `import Mathlib`, no declaration) exits 0 with no warning; nothing to compare by `#check` and nothing to probe for padding. Every headline is named in the docstring as not statable.
- Changes outside the folder: none beyond the folders the pull request owns and the family's index. The pull request's description is not contradicted by this folder at this head.
- Overlap check: read CrystallineRepresentationsAndKisinModules, CohomologyOfFunctorsOnTestRings, PerfectoidQuotientsPartII; shared with the changed text: the crystalline predicate (owner PadicPeriodRings §4.3, cited), `MaxAdmissible` and its comparison (owner CrystallineRepresentationsAndKisinModules §§3.1, 7.2, cited), `A_max`, `B_max`, `A_cris → A_max` (owner PadicPeriodRings §4.1, cited); the other two share nothing with it. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages compared with 1 published source (Scholze2013 line 141) and with the wording of PadicPeriodRings §4.3 and CrystallineRepresentationsAndKisinModules §3.1 in the same pull request, none shared beyond the decomposition formula, which the mathematics forces; largest share Scholze (2013), 6 of about 31 published-source citations (count of an earlier review; the change alters none); the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018), and a Frobenius congruence relation after Scholl (1990) and Katz–Messing (1974); rests on the README's Summary and Origin lines.

## Not verifiable

- The sampled targets outside the changed passages (1.2, 1.3, 2.1, 3.1, 4.2, 5.3, 5.5, 6.3, 7.1, 7.3, 7.4, 8.2 statement, 8.4) were not read again: the change does not touch them.
- The published locators that PadicPeriodRings §§1.2, 1.4, 4.1–4.3 give (Brinon–Conrad, Fontaine–Ouyang, Colmez) were not read here: they belong to that folder's review.

## Source issues

- none

## For the human reviewers

- Scope: the subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Scholl 1990). The family it serves follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication (README Summary and References).
