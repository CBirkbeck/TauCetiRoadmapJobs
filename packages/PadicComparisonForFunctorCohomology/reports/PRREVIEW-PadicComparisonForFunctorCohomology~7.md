# Review of PadicComparisonForFunctorCohomology (pull request #3298 at 2e0177e)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 373 changed lines since `30bd232`. The folder is accepted: the new Layer 8 and the *In standard terms* paragraphs were recomputed statement by statement (transport of 5.3, 5.5, 6.5 and 7.6 along the comparison with étale cohomology, the weight-`h` vectors in the Hodge–Tate decomposition, the `B_cris` form of crystallinity and of the Frobenius relation, `𝔡` and `Env` through divided powers), their citations into the supplier roadmaps were resolved at this head and on main, and the sampled locators of Scholze (2013) and Bhatt–Scholze (2017) were read. The folder's text is the one the previous review read, so its three small corrections and its format note stand unrepaired, none blocking; there is one more small correction, on the pull request's description, which does not name the three suppliers this roadmap gains. One question of scope is left for the human reviewers.

## C01 — 8.1 (a) asks for finiteness and continuity of `Hⁿ_ét(Y_Ω, ℚ_p)` under a chartedness hypothesis that the standard theorem does not need, and does not say that the theorem is owned elsewhere

A reader of 8.1 (a) (line 1273), and of the Summary's "finite-dimensional with a continuous Galois action when `Y` is charted over `Ω`" (lines 64–65), will take chartedness to matter for étale cohomology and the clause to be a new target. CohomologyOfFunctorsOnTestRings §8.3 (b), which 8.1 cites for `ι_Y`, already states for every proper `X` that `Vⁿ(X)` is the `ℓ`-adic étale cohomology, "a finite-dimensional `ℚ_ℓ`-vector space", through EtaleCohomologyFoundations §§F.3, F.4.4; continuity of the Galois action on geometric cohomology is EtaleCohomologyFoundations §F.4.6. Neither needs charts.

The smallest repair is one sentence in 8.1 (a): "For étale cohomology both hold for every proper `Y` (CohomologyOfFunctorsOnTestRings §8.3 (b); EtaleCohomologyFoundations §§F.4.4, F.4.6); (a) records what 5.3 gives through `ι_Y`." In the Summary, drop "when `Y` is charted over `Ω`" or say that this is the case 5.3 proves.

## C02 — The remark on the name *v-descent* in 2.1 says that the literature's v-descent concerns perfectoid spaces, while the Origin line of the same section cites a published v-descent for perfect schemes

The paragraph at lines 337–341 says that in the literature v-descent and the vanishing of higher v-cohomology "are statements about sheaves for the v-topology on perfectoid spaces". That points the reader away from the published statement closest to (b) and (c), which concern perfect algebras: the Origin line (line 303) cites Bhatt and Scholze (2017), Theorem 4.1, and that theorem (arXiv 1507.06490v3, Theorem 4.1 (i), p. 15) says that for an affine perfect scheme `Spec A` and a vector bundle on `W_n(Spec A)` with module `M`, `RΓ_v` is `M`: v-descent with exact vanishing, on perfect schemes.

A repair: "… on perfectoid spaces (DiamondsAndVStacks §§D2.7, D2.8) and on perfect schemes (Bhatt and Scholze (2017), Theorem 4.1); (b) and (c) are statements about `Ext` groups of functors …". The paragraph's contrast, sheaves against `Ext` of functors, stands.

## C03 — Untouched text: README.md, 5.5, Origin line (lines 724–725): the locator given for the period isomorphism states only the primitive comparison

Scholze (2013), Theorem 1.3 (p. 3) and Theorem 5.1 (p. 28), are the primitive comparison: an almost isomorphism with `O⁺/p` coefficients. The period isomorphism with `B_dR⁺` coefficients is Theorem 1.6 (p. 4), proved as Theorem 8.4 (p. 48), in the numbering of arXiv 1205.3463v2. A repair: "(Scholze (2013), Theorems 1.3 and 5.1 for the primitive comparison, Theorem 8.4 for the period isomorphism)". The passage is outside the change and belongs in a separate pull request.

## C04 — The description does not say that this roadmap gains three suppliers

The description lists the suppliers gained by six of the 22 roadmaps and is silent on this one, so a reader takes its supplier list to be unchanged. At the merge base no *Needs:* line of this README names EtaleCohomologyFoundations, PadicHodgeTheory or DerivedDeRhamCohomology (each is only mentioned as "not used"); at this head the *Needs:* lines of 8.2, 8.3 and 8.4 do. All three are on main, and no section of Layers 1–7 needs them.

Text that would be right: "PadicComparisonForFunctorCohomology gains three suppliers, all on main, which only the *Needs:* lines of its Layer 8 name: EtaleCohomologyFoundations (§F.2.2; §§F.3, F.4.2, F.4.4–F.4.6 in the Conventions and the paragraphs *In standard terms*), PadicHodgeTheory (§§0.1, 0.4, 0.5, 8.1) and DerivedDeRhamCohomology (§§PD.5, PD.6). It also cites the sections this pull request adds to CohomologyOfFunctorsOnTestRings (§§8.2, 8.3) and CrystallineRepresentationsAndKisinModules (§§7.1, 7.2)."

## N01 — Symbols reused in the changed text

`ι` names three maps: `ι_S` of 6.1; `ι_Y` of 8.1, whose proof route says "carried along `ι`" (line 1258); and `B_cris → B_max` in the proof route of 8.3 (line 1346), where `ι ⊗ 1` can be misread as `1 ⊗ ι_Y`. The sentence of 6.5 at line 953 writes the Hodge–Tate decomposition with `Vⁱ`, this roadmap's symbol for `Vⁿ(Y)`, where étale cohomology is meant. One option: `ι_Y` in 8.1's route, another letter for `B_cris → B_max`, and `Hⁱ_ét` in 6.5.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the source or library side | Result |
|---|---|---|---|---|
| 8.1 `ι_Y`, hypotheses | `ℓ = p`, `Ω′ = Ω`, `Y` proper over any ring `R` | `Y` qcqs; `Ω` of characteristic 0, so `p` invertible; `Y_Ω` separated of finite type | CohomologyOfFunctorsOnTestRings §8.3 (b): exactly these hypotheses; natural, compatible with `R`-automorphisms of `Ω′` | true |
| 8.1 (a) finiteness, continuity | `Y` a point; `ℙ¹`, `n = 2` | `ℚ_p`; `ℚ_p(−1)`, dimension 1, action `χ⁻¹`, continuous | §8.3 (b) gives finite dimension for every proper `X`; EtaleCohomologyFoundations §F.4.6 continuity | true; C01 |
| 8.1 (b), (c) | `f = id`; `g ∈ D_A`; `W = Y`, `u = id` | equivariance of `ι_Y` gives `(j(g)⊗g)v_ét = χ(j(g))^{−h}v_ét`; `Θ_ét(v_ét) = Θ(v)` | 5.5 (a), (b); 6.5 (a), (b) | true |
| 8.1 (d) | a `B_max`-linear `D_A`-equivariant isomorphism | fixed elements go onto fixed elements, spans preserved, `β_i` intertwined | CrystallineRepresentationsAndKisinModules §§3.1, 3.7 | true |
| 8.2 (a) weight-`h` vectors | `ℙ¹`, `i = 2`: `(q,h) = (1,1), (2,0), (0,2)` | coefficient `c′t^{h−a}` must be `G_F`-invariant in `ℂ_p(h−a)`: `a = h`, `c′ ∈ F`. `(1,1)`: `F(−1)`; `(2,0)`, `(0,2)`: `0` | PadicHodgeTheory §8.1 decomposition, "weight −a"; §0.1 `H⁰(G_K, C(η)) = 0` for infinite inertia image, `H⁰(G_K, C) = K`; Scholze (2013) Cor. 1.8, twist `(−j)` | true |
| 8.2 (b) | `Y` a point, `h = 1`, `q = 0` | `H⁰(Ω¹) = 0` gives `v_ét = 0`, so `λ_1(u^*x) = Θ_ét(0) = 0` | agrees with `V¹(point) = 0` | true |
| 8.2 `F = ℚ_p(e(E))` | `E = ℚ`; `E = ℚ(√p)` | fixed field of the subgroup fixing `e(E)` is `ℚ_p(e(E))`: `ℚ_p`; `ℚ_p(√p)`; finite because `j(D_A)` is open | CRKM Conventions: `K_Γ` fixed by `j(Γ)`, finite over `ℚ_p` | true |
| 8.3 (a) | `ℙ¹`, `n = 2`; `n = 3` | `D_cris(ℚ_p(−1))` of dimension 1 over `F_0`; `0 = 0` | CRKM §7.2 (b): 3.1-crystalline iff `dim_{K_0} D_cris = dim V`; (d) transport through `j` | true |
| 8.3 (b) `f ∣ a_i`, equivalence | `f = 2`, `a = 1, 2`; `a = 0` | `x^p = x` on `𝔽_{p²}` fails, `x^{p²} = x` holds; on fixed elements `β_i = φ^{a_i} ⊗ 1`; both directions checked | CRKM §7.1 (c), (d): `ι` injective, compatible with `φ`, `G_p`; §7.2 (a): `ι⊗1` maps `D_cris` onto `D_max`; fixed elements span by 7.6 (a) | true |
| 8.3 (c) | `e(R) ⊆ e(K) ∩ O_{ℚ̄_p}` | `e(R) ⊆ F ∩ O_{ℚ̄_p} = O_F`; base change of proper smooth is proper smooth | PadicHodgeTheory §8.1: `D_cris(Vⁱ) = Hⁱ_cris(𝔛_k/W(k))[1/p]`, "no unramifiedness condition" | true |
| 8.4 (a) | `ℤ_p` (`p = 2, 3`), `ℚ`, zero ring, `ℤ/4` | `v_p(pⁿ/n!) ≥ 1`, so `𝔡(ℤ_p) = pℤ_p` (units fail at `n = p`); `𝔡(ℚ) = ℚ`; `ℤ/4` has `p` a zero-divisor, excluded | Mathlib `DividedPowers` (extension by zero: `dpow_null`); DerivedDeRhamCohomology §PD.5: canonical `γ_n(p) = pⁿ/n!`, `ℤ/4` Check | true; hypothesis needed |
| 8.4 (b) | `S = ℤ_p`, `T = ℤ_p[x]`, `J = {x}`; `T = S/pS`, `J = ∅` | universal property recomputed: maps to `p`-complete torsion-free `C` factor through `D_J`, its torsion-free quotient, its completion; `ℤ_p⟨x⟩` torsion-free; second: `D_J = S/pS ≠ 0`, `Env = 0` | DerivedDeRhamCohomology §PD.6 universal envelope and generation by divided powers; 7.3 (d) | true |
| Conventions, *Standard objects* | `Γ = D_A`; `T` finite-dimensional | `D_cris(T)` over `B_cris^{j(Γ)} = K_{Γ,0}`; agreement of the two notions for `ρ = ρ′∘j` | CRKM Conventions (image of `j` open); §7.2 (b), (d); PadicHodgeTheory §0.4 `A_cris`, `B_cris` | true |
| 7.1 Koszul paragraph | `X₂ = ℚ`, `g = 2`, `i = id` | Koszul-exact (fixed points `{0}`, `g − 1 = id` onto) yet `(g−1)∘i ≠ 0`: hypothesis "g fixes the image of i" needed, and stated | definition of Koszul-exact in 7.1 | true |
| 7.3, 7.4 remarks citing 8.4 | `D` a `p`-complete torsion-free `A_max`-algebra | integers prime to `p` are units (`cc′ = 1 + pa`), `p` a non-zero-divisor: 8.4 (a) applies | 7.4 definition takes `D` `p`-complete torsion-free | true |
| 5.2, 5.3, 5.5, 6.3, 6.5, 7.6 *In standard terms*; Summary (1)–(4) | as rows above | each agrees with 8.1–8.3; headline statements unchanged | CohomologyOfFunctorsOnTestRings §8.2 (a), (c) (qcqs, torsion `Λ`, any `Ω′`); Scholze (2013) Thm 1.3: almost isomorphism, `O⁺/p` | true |
| 2.1 new paragraph | Bhatt–Scholze (2017) | "perfectoid spaces" only | Thm 4.1 (i), p. 15: perfect schemes, exact | C02 |
| 5.5 Origin locator (sample, untouched) | Scholze (2013) | "period isomorphism" at Thms 1.3, 5.1 | those are primitive only; `B_dR⁺` is Thm 1.6 p. 4, Thm 8.4 p. 48 | C03 |
| 7.1 Origin (sample) | Scholze (2013) Lemma 5.5 | Koszul complexes for toric towers | Lemma 5.5 p. 30: `H^q_cont(ℤ_p^n, R/p^m)` of the perfectoid torus, exterior powers | true |
| Headlines 5.2, 5.5 with 5.3, 6.5, 7.6 | carriers at the pin | none statable | `Suggested.lean` docstring names all four and what each lacks; no declaration | consistent |

- Merge base against head: the seven layers keep their ids and titles, Layer 8 is added, no item is removed (the 27 deleted lines are rewordings); no *Needs:* line of Layers 1–7 cites a section of Layer 8.
- Cross-roadmap citations resolved (23): at this head, CohomologyOfFunctorsOnTestRings §§8.2, 8.3 and CrystallineRepresentationsAndKisinModules Conventions, §§3.1, 3.7, 7.1, 7.2; on main, PadicHodgeTheory §§0.1, 0.4, 0.5, 2.7, 8.1, EtaleCohomologyFoundations §§F.2.2, F.3, F.4.2, F.4.4, F.4.5, F.4.6, DerivedDeRhamCohomology §§PD.5, PD.6, DiamondsAndVStacks §§D2.7, D2.8. Since the previous review the supplier CohomologyOfFunctorsOnTestRings changed only in its §§8.5 and 8.9, which this roadmap does not cite.
- Published locators read (9): Scholze (2013) Theorems 1.1, 1.3, 1.6, 5.1, 8.4, Corollary 1.8, Lemmas 4.5, 5.5 (arXiv 1205.3463v2); Bhatt–Scholze (2017) Theorem 4.1 (arXiv 1507.06490v3).
- Library at the pin: Mathlib `DividedPowers` (Mathlib/RingTheory/DividedPowers/Basic.lean:77), `DividedPowers.RatAlgebra.dividedPowers_unique` (Mathlib/RingTheory/DividedPowers/RatAlgebra.lean:308).
- Supplier order: `depcheck: 45 roadmaps, 390 edges, 0 problem(s)`; no upward line and no cycle. CohomologyOfFunctorsOnTestRings §8.3 needs §3.1 of this roadmap and 8.1 here needs that §8.3; §3.1 needs only Mathlib and Tau Ceti, so no layer cycle arises (the two roadmaps already cite each other on main).
- Automatic checks: all pass with the pull request's own folders taken into account; `lake env lean` on `Suggested.lean` (unchanged by the pull request) exits 0 with no warning; the file has no declaration, so there was no signature to compare and nothing to probe for padding.
- Ownership against open pull requests: no open pull request changes this roadmap or drops an id it cites; the largest divided power ideal and the completed envelope modulo torsion have no other owner among the open heads searched in the previous round, and the text is unchanged since.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; shared: `Vⁿ` as `p`-adic étale cohomology (owner CohomologyOfFunctorsOnTestRings §8.3, cited by 8.1); `B_max`- against Fontaine-crystallinity (owner CrystallineRepresentationsAndKisinModules §7.2, cited by 8.3); PerfectoidQuotientsPartII shares nothing with the changed text.

Source independence: changed passages only; 7 passages compared with 2 sources (Scholze (2013): the *In standard terms* paragraphs of 5.2, 5.3, 5.5 and 6.5, the 6.3 remark and 8.2; Bhatt–Scholze (2017): the 2.1 remark), none shared beyond forced formulas and standard names; largest share Scholze (2013), 6 of about 31 published-source citations; contents compared with Scholze (2013) §§1–9: independent (Layer 8 corresponds to no section of it, and its order is forced by its *Needs:* lines: 8.2 and 8.3 need 8.1, 8.4 needs 7.3).

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013) and the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Faltings (1989), towards a Frobenius congruence relation in the line of Scholl (1990); rests on the README's Summary and Origin lines and on Scholze (2013), Theorem 1.3 and Corollary 1.8, read here.

## Not verifiable

- Sample targets 1.2, 1.3, 3.1, 4.1, 5.4, 6.4 and 7.2 are untouched and not affected by the change; their published locators were not read in this review. In 4.3, 6.3 and 7.3 only the added paragraphs were reviewed.
- Bhatt–Morrow–Scholze (2018), Theorem 1.1 (i), and Faltings (1988) were not read: the 7.4 remark and 8.3 (c) were compared with PadicHodgeTheory §8.1 on main, which states the crystalline comparison with that locator.

Automatic checks set aside as false positives: the rule that a pull request edits nothing outside the roadmap folder under review (it keeps other roadmaps from changing without a review of their own) flags the 21 sibling ShortGRH roadmaps when the checks are run without the list of folders this pull request owns; they are its own, each reviewed separately, and nothing outside the family is changed.

## Source issues

- none

## For the human reviewers

- Scope: this roadmap's subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Faltings). The family it serves (README Summary, lines 3–9; References) follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication.
