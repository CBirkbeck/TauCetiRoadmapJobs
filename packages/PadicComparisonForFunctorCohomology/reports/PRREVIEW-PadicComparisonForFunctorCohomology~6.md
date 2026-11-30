# Review of PadicComparisonForFunctorCohomology (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 373 changed lines since `30bd232`. The new Layer 8 and the *In standard terms* paragraphs are mathematically sound, so the folder is accepted. Specifically, the transport of 5.3, 5.5, 6.5 and 7.6 along the comparison of CohomologyOfFunctorsOnTestRings §8.3, the placement of the weight-`h` vectors in the Hodge–Tate decomposition, the `B_cris` form of crystallinity and of the Frobenius relation, and the description of `𝔡` and `Env` through divided powers were each checked by computation, and so were their citations into the supplier roadmaps and the sampled Scholze (2013) locators. There are three small corrections, none blocking: 8.1 (a) restates étale finiteness and continuity with a hypothesis the standard theorem does not need; the new remark on *v-descent* in 2.1 leaves out the perfect-scheme form that its own Origin line cites; and, in untouched text, the locator in 5.5's Origin line is wrong. There is also one format note, and one question of scope is left for the human reviewers.

## C01 — 8.1 (a) asks for finiteness and continuity of `Hⁿ_ét(Y_Ω, ℚ_p)` under a chartedness hypothesis that the standard theorem does not need, and does not say that the theorem is owned elsewhere

A reader of 8.1 (a) (line 1273), and of the Summary's "finite-dimensional with a continuous Galois action when `Y` is charted over `Ω`" (line 64), will think that chartedness matters for étale cohomology and that the clause is a new target. In fact CohomologyOfFunctorsOnTestRings §8.3 (b), which 8.1 itself cites for `ι_Y`, already states that for every proper `X` the space `Vⁿ(X)` is the `p`-adic étale cohomology and that it is finite-dimensional, through EtaleCohomologyFoundations §§F.3, F.4.4. Continuity of the Galois action on geometric cohomology is EtaleCohomologyFoundations §F.4.6. Neither of these needs charts.

The smallest repair is to add one sentence to 8.1 (a): "For étale cohomology both hold for every proper `Y` (CohomologyOfFunctorsOnTestRings §8.3 (b); EtaleCohomologyFoundations §§F.4.4, F.4.6); (a) records what 5.3 gives through `ι_Y`." In the Summary, drop "when `Y` is charted over `Ω`" or say that this is the case 5.3 proves.

## C02 — The new remark on the name *v-descent* in 2.1 says that the literature's v-descent concerns perfectoid spaces, but the Origin line of the same section cites a published v-descent for perfect schemes

The paragraph at lines 337–340 says that "in the literature, v-descent and the vanishing, exact or almost, of higher v-cohomology are statements about sheaves for the v-topology on perfectoid spaces". This points the reader away from the published statement closest to (b) and (c), which are about perfect algebras. The Origin line (line 303) cites Bhatt and Scholze (2017), Theorem 4.1. That theorem (arXiv 1507.06490v3, Theorem 4.1 (i), p. 15) gives, for an affine perfect scheme `Spec A` and a vector bundle on `W_n(Spec A)` with module `M`, that `RΓ_v` is `M`: v-descent with exact vanishing on perfect schemes.

A repair: "… on perfectoid spaces (DiamondsAndVStacks §§D2.7, D2.8) and on perfect schemes (Bhatt and Scholze (2017), Theorem 4.1); (b) and (c) are statements about `Ext` groups of functors …". The paragraph's actual contrast, sheaves against `Ext` of functors, stands as it is.

## C03 — Untouched text: README.md, 5.5, Origin line (line 724): the locator given for the period isomorphism states only the primitive comparison

Scholze (2013), Theorems 1.3 (p. 3) and 5.1 (p. 28), are the primitive comparison (an almost isomorphism with `O⁺/p` coefficients). The period isomorphism with `B_dR⁺` is Theorem 1.6 (p. 4), proved as Theorem 8.4 (p. 48); the numbering is that of arXiv 1205.3463v2. A repair: "(Scholze (2013), Theorems 1.3 and 5.1 for the primitive comparison, Theorem 8.4 for the period isomorphism)". This passage is outside the change and belongs in a separate pull request.

## N01 — Symbols reused in the changed text

`ι` names three different maps: `ι_S` of 6.1; `ι_Y` of 8.1, whose proof route says "carried along `ι`" (line 1258); and the inclusion `B_cris → B_max` in the proof route of 8.3 (line 1346), where a reader may take its `ι ⊗ 1` for `1 ⊗ ι_Y`. Separately, the changed sentence of 6.5 (line 953) writes the Hodge–Tate decomposition with `Vⁱ`, this roadmap's symbol for `Vⁿ(Y)`, where étale cohomology is meant. One option: write `ι_Y` in 8.1's route, use another letter for `B_cris → B_max`, and write `Hⁱ_ét` in 6.5.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the source or library side | Result |
|---|---|---|---|---|
| 8.1 (a) finiteness, continuity | `Y` a point; `Y = ℙ¹_ℤ`, `n = 2` | `H⁰ = ℚ_p`; `H² = ℚ_p(−1)`, dimension 1, action through `χ⁻¹`, continuous | CohomologyOfFunctorsOnTestRings §8.3 (b): finite-dimensional for every proper `X`; EtaleCohomologyFoundations §F.4.6 continuity | true; C01 |
| 8.1 (b) period map | `f = id`; `g ∈ Γ` | `J_Y∘(1⊗ι_Y)⁻¹` natural and equivariant because `ι_Y` is natural and `Γ`-equivariant | CohomologyOfFunctorsOnTestRings §8.3 (b): natural in `X`, compatible with `R`-automorphisms of `Ω` | true |
| 8.1 (c) weights | `W = Y`, `u = id` | `λ_h(x) = Θ(v) = Θ_ét(v_ét)`; `1⊗ι_Y` equivariant, so weight `h` is kept | 6.5 (a), (b) | true |
| 8.1 (d) crystalline, `β` | `D_A`-equivariant `B_max`-linear isomorphism | fixed elements go onto fixed elements; `β_i` intertwined | CRKM §3.7 (c): needs equivariance near `1` and at `s`, target potentially crystalline; both hold | true |
| 8.2 (a) weight-`h` vectors | `ℙ¹`: `(q, h) = (1, 1)`, `(0, 2)` | `(1,1)`: `F(−1) ⊗ H¹(Ω¹) = F(−1)`, weight 1; `(0,2)`: would need `ℂ_p(1)^{G_F} ≠ 0` | Tate `ℂ_p(r)^{G_F} = 0`, `r ≠ 0` (PadicHodgeTheory §0.1); Scholze (2013) Cor. 1.8 p. 4, twist `(−j)` | true |
| 8.2 (b) vanishing | `Y` a point, `h = 1`; `h > d` | `H⁰(Ω¹) = 0` gives `λ_1 = 0`; `V¹(point) = 0` already forces `v = 0` | agrees with 6.5 | true |
| 8.2 convention sentence | `ℚ_p(−1) = H²(ℙ¹)` | index 1 is CRKM weight 1 | PadicHodgeTheory Conventions: weight `−1`, jump 1; §8.1 Check on `ℙ¹` | true |
| 8.3 (a) Fontaine crystalline | `ℙ¹`, `n = 2`; `n = 3` | `D_cris(ℚ_p(−1))` has dimension 1 over `F_0`; `n = 3`: `0 = 0` | CRKM §7.2 (b), (d); a group over `G_p` has open image (CRKM Conventions) | true |
| 8.3 (b) `f ∣ a_i`, equivalence | `F = ℚ_{p²}` (`f = 2`), `a = 1, 2` | `a = 1` would need `x^p = x` on `𝔽_{p²}`: impossible; `a = 2`: `φ²` trivial on `W(𝔽_{p²})` | CRKM §3.1 Weil pairs `x ↦ x^{p^{−m}}`; §7.1 (c), (d) `ι` injective; §7.2 (a) | true |
| 8.3 (c) good reduction | `e(R) ⊆ e(K) ∩ O_{ℚ̄_p}` | `e(R) ⊆ O_F`; `Y ×_R O_F` proper and smooth | PadicHodgeTheory §8.1: `D_cris = H_cris[1/p]`, no unramifiedness condition | true |
| 8.4 (a) largest divided power ideal | `ℤ_p` (`p = 2, 3`), `ℚ`, `ℤ/4` | `𝔡(ℤ_p) = pℤ_p` (`v_p(pⁿ/n!) ≥ 1`; units fail at `n = p`); `𝔡(ℚ) = ℚ`; `ℤ/4` excluded | Mathlib `DividedPowers.RatAlgebra.dividedPowers_unique`; DerivedDeRhamCohomology §PD.5 Check: two structures on `(2) ⊂ ℤ/4` | true; hypothesis needed |
| 8.4 (b) envelope | `S = ℤ_p`, `T = ℤ_p[x]`, `J = {x}`; `T = S/pS`, `J = ∅` | divided power polynomial ring, torsion-free, so `Env = D_J^`; `D_J = S/pS ≠ 0`, `Env = 0` | DerivedDeRhamCohomology §PD.6: universal property; generation by `γ̄_n` of `J + IB` | true |
| Conventions: crystalline in Fontaine's sense | `Γ` with open image; `G_{ℚ_p^{ur}}` | open image gives `K_Γ` finite and `B_cris^{j(Γ)} = K_{Γ,0}` | CRKM Conventions require open image, which excludes `G_{ℚ_p^{ur}}` | true |
| 7.1 Koszul paragraph | `X₂ = ℚ`, `g = 2`, `i = id` | Koszul-exact, yet `(g − 1)∘i = id ≠ 0`, so the stated hypothesis "g fixes the image of i" is needed | the paragraph assumes it | true |
| 5.2 *In standard terms* | `Ω → ℂ_p` forces characteristic 0 | `p` invertible, `Y_Ω` proper | CohomologyOfFunctorsOnTestRings §8.2 (a), (c) (qcqs, torsion); EtaleCohomologyFoundations §F.3 proper finiteness | true |
| 5.3, 5.5, 6.5, 7.6 *In standard terms*; headlines (1)–(4) | as rows above | each reading agrees with 8.1–8.3; headlines unchanged | Suggested.lean docstring names all four as not statable (no test rings, no `B_cris` at the pin) | true |
| Sample: 5.2, 5.3, 6.3, 6.5 locators | Scholze (2013) | primitive comparison; finiteness; Hodge–Tate decomposition | Thm 1.3 p. 3, Thm 5.1 p. 28; Thm 1.1 p. 2; Cor. 1.8 p. 4 | true |
| Sample: 5.5 Origin locator | Scholze (2013) | "period isomorphism" | Thms 1.3, 5.1 are primitive only; `B_dR⁺` is Thm 1.6 p. 4, Thm 8.4 p. 48 | C03 |
| Sample: 7.1 Origin | Scholze (2013) | toric tower Koszul complexes | Lemma 5.5: `H^q_cont(ℤ_p^n, R)`, Koszul; Lemma 4.5 towers | true |
| 2.1 new paragraph | Bhatt–Scholze (2017) | "perfectoid spaces" only | Thm 4.1 (i) p. 15: perfect schemes, exact | C02 |

- Merge base against head: all 7 layers kept with their titles, Layer 8 added, no item removed (the 27 deleted lines are rewordings); no *Needs:* line of Layers 1–7 cites Layer 8.
- Cross-roadmap citations resolved (23): CohomologyOfFunctorsOnTestRings §§8.2, 8.3 and CrystallineRepresentationsAndKisinModules Conventions, §§3.1, 3.7, 7.1, 7.2 at this head; on main, PadicHodgeTheory Conventions, §§0.1, 0.4, 0.5, 2.7, 8.1, EtaleCohomologyFoundations §§F.2.2, F.3, F.4.2, F.4.4, F.4.5, F.4.6, DerivedDeRhamCohomology §§PD.5, PD.6, DiamondsAndVStacks §§D2.7, D2.8.
- Published locators read (9): Scholze (2013) Theorems 1.1, 1.3, 1.6, 5.1, 8.4, Corollary 1.8, Lemmas 4.5, 5.5 (arXiv v2); Bhatt–Scholze (2017) Theorem 4.1 (arXiv v3).
- Library at the pin: Mathlib `DividedPowers` (Mathlib/RingTheory/DividedPowers/Basic.lean:77), `DividedPowers.RatAlgebra.dividedPowers_unique` (RatAlgebra.lean:308), `AlgebraicGeometry.Scheme.EllAdicCohomology` (AlgebraicGeometry/Sites/ElladicCohomology.lean:76); no `B_cris` in Mathlib or Tau Ceti.
- Dependency check: `depcheck: 45 roadmaps, 390 edges, 0 problem(s)`; no upward line, no cycle.
- Automatic checks: all pass; elaboration of `Suggested.lean` (unchanged by the change) with `lake env lean` exits 0 with no warnings; it has no declarations, so there was no signature to compare.
- Ownership against open pull requests: searched the open heads for `𝔡`, the largest divided power ideal and completed envelopes modulo torsion; no other owner.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; shared: `Vⁿ` as `p`-adic étale cohomology (owner CohomologyOfFunctorsOnTestRings §8.3, cited by 8.1), `B_max`- against Fontaine-crystallinity (owner CrystallineRepresentationsAndKisinModules §7.2, cited by 8.3); PerfectoidQuotientsPartII shares nothing with the changed text.

Source independence: changed passages only; 6 passages compared with 1 source (Scholze (2013): 5.2, 5.3, 5.5 and 6.5 *In standard terms*, the 6.3 remark, 8.2) and with the supplier roadmaps they cite; nothing shared beyond forced formulas and standard names ("almost isomorphism", "Hodge–Tate decomposition"); largest share Scholze (2013), 6 of about 31 published-source citations; contents compared with Scholze (2013) §§1–9: independent; Layer 8 corresponds to no chapter, and its order is forced by its *Needs:* lines (8.2 and 8.3 need 8.1, 8.4 needs 7.3).

Research link: Layers 5–8 restate, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013) and the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Faltings (1989), feeding a congruence relation in the line of Scholl (1990) and Katz–Messing (1974); rests on the README's Summary and Origin lines and on Scholze (2013), Theorem 1.3 and Corollary 1.8, which I read.

## Not verifiable

- Sample targets 1.1, 1.2, 1.3, 5.1, 6.1, 6.4 and 7.2 are untouched and not affected by the change; their published locators were not read again.
- Bhatt–Morrow–Scholze (2018), arXiv 1602.03148: for this identifier the sources service returned an unrelated operator-held text (a paper of Bannai and Kobayashi), so the 7.4 remark and 8.3 (c) were compared with PadicHodgeTheory §8.1, not with BMS Theorem 1.1 (i).

Automatic checks set aside as false positives: the rule that a pull request edits nothing outside the roadmap folder under review (it keeps other roadmaps from changing without a review of their own) flags the 21 sibling ShortGRH roadmaps when the checks are run without the list of folders this pull request owns; those folders are its own, each reviewed separately, and with that list the rule passes.

## Source issues

- none

## For the human reviewers

- Scope: this roadmap's subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Faltings). The family it serves (Summary, lines 3–9) follows a zero-free half-plane argument whose main source, [ShortProof], is a GitHub formalisation at a fixed commit, not a refereed publication.
