# Review of DiamondsAndVStacksPartII (pull request #4629 at d6ad8f0)

**Verdict:** needs changes

**Summary.** Changes are needed: an incremental re-review of the 76 lines changed since `161049f`, with one finding. The change closes the seven inherited supplier gaps by citing new supplier sections and a new lemma D7.12; six of the seven citations hold and D7.12 is correct, but D9.7 takes the pre-adic space `t(𝔛)` of a formal scheme of finite ideal type, and its full faithfulness, from AdicSpacesPartIII R2.15, which at this head states only the affine specialization of `Spa(A, A)` onto `Spf A` and no functor on formal schemes. There are one small correction and one format note, neither blocking; the licence note for a human is unchanged.

## R01 (P2) — D9.7 cites AdicSpacesPartIII R2.15 for a fully faithful functor from formal schemes of finite ideal type to pre-adic spaces, which R2.15 does not state

The theorem of D9.7 is about `𝔛^ad = t(𝔛)` for a separated, possibly non-affine and non-noetherian formal scheme 𝔛, so an implementer needs the functor `t` before the statement can be written; the README sends them to a section that does not contain it. In D9.7 (line 762) the text reads "the fully faithful pre-adic comparison t is AdicSpacesPartIII R2.15 (*finite-ideal-pre-adic-comparison*)", the supplier contract (line 1828) says R2.15 "supplies, for formal schemes of finite ideal type over ℤ_p without noetherian hypotheses, the fully faithful functor to pre-adic spaces", and Scope and ownership (line 1760) says R2.15 owns "the extension of R2.3's comparison to that generality".

At this head R2.15 of `TauCetiRoadmap/AdicSpacesPartIII/README.md` is titled "the specialization of `Spa(A, A)` onto `Spf A` for an adic ring of finite ideal type" and carries the name *finite-ideal-spa-specialization*; the name *finite-ideal-pre-adic-comparison* occurs nowhere in the repository. For one adic ring A it states the maps `sp` and `ι`, (i) that each point specializes to `ι(sp(x))`, (ii) that the rational localization at `{|g| = 1}` is `(A_{g}, A_{g})`, (iii) naturality of `ι` in A, and (iv) agreement with R2.3 for noetherian A. It states no gluing over a formal scheme, no functor on morphisms of formal schemes and no full faithfulness; the only fully faithful `t` in that README is R2.3's, for locally noetherian formal schemes. The pull request's description says the same of R2.15 ("it states no functor from formal schemes to adic spaces"). Test instance: for 𝔛 the formal projective line over `O_C`, which is neither affine nor noetherian, no cited section defines `t(𝔛)`. The uses in D11.4 (the specialization formula "elements of value less than 1") and in the Check on `Spf ℤ_p` are covered by R2.15 as it stands.

Smallest repair, either of two. State the functor in this roadmap, in D9.7: define `t(𝔛)` by gluing the `Spa(A, A)` of affine opens along the subsets `{|g| = 1}`, using R2.15 (ii) for the charts and (iii) with F0.3's description of morphisms for functoriality, and take full faithfulness from SW13 Proposition 2.2.1, which D9.7's locator line already cites; then name R2.15 by its own label and reword the contract and the scope sentence to what R2.15 states. Or add that functor to AdicSpacesPartIII as a new section at the end of Layer R2 and cite it. If full faithfulness of `t` is used nowhere in D9–D11, dropping the words "fully faithful" shortens the first repair to the gluing alone.

## C01 — The contract for SchemeAndStackFoundations §0.34 says it supplies seminormal rings and schemes, which that section does not define

The supplier contract (line 1810) begins "§0.34 supplies seminormal, weakly normal and absolutely weakly normal rings and schemes". At this head §0.34 defines the square–cube condition, weak normality and absolute weak normality, and says the square–cube condition alone is seminormality, equivalent to the affine predicate of DiamondsAndVStacks D6.9, used there "only as a clause of these two definitions". A reader looking in §0.34 for a seminormality predicate finds none. Write "§0.34 supplies weakly normal and absolutely weakly normal rings and schemes (seminormality being DiamondsAndVStacks D6.9's)".

## N01 — Untouched text: the *Needs:* line of D11.15 (line 1668) omits D11.8, which the proof sketch invokes for Huber's density theorem.

## Previous findings

The previous report (at `161049f`) had no finding (no R-numbered remark). Its other remarks:

- C01 (seven inherited supplier gaps) — partly repaired: the README has no `gap:` token and no "must provide" line; six contracts now cite sections that state what is used, the seventh (formal schemes of finite ideal type) cites R2.15 for a functor it does not state: R01.
- N01 (Dependencies of Layer D7 omit AdicSpacesPartII R0.18) — repaired: line 287 reads "AdicSpacesPartII R0.13, R0.18, R0.21, R0.22, R1.7".
- N02 (D11.15 *Needs:* omits D11.8) — not repaired: line 1668 lists no D11.8; repeated as N01.

## Verified sound

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D7.12 (new; sample "Lemma"): K(x') algebraically closed ⇒ K(x') = K(x) | C = ℂ_p, L = completed ℂ_p(T), Gauss norm, α = T | d = inf max(1, \|c\|) = 1; ε = p, \|p\| < 1; \|T + p − c\| = \|T − c\|; i₁(T) = i₂(T) + p ≠ i₂(T): two points over one | holds | none |
| D7.12, need for algebraic closedness | C = ℚ_p, L = ℚ_p(√p) | d = p^(−1/2) > \|p\|, but √p ↦ √p + p sends a root of T² − p to a non-root: no automorphism; conclusion fails (L ≠ C) | control works | none |
| D7.12, route step i₁(α) = i₂(α) + ε | m ∈ M in L ⊗̂_M C' | m ⊗ 1 = 1 ⊗ σ(m), so i₁(α) = i₂(σα) = i₂(α) + ε; σ fixes C, so both are C-embeddings; e = b ⊗ 1 − 1 ⊗ i₁(b̄): χ₁(e) = 0, χ₂(e) ≠ 0 | holds | none |
| D7.12, valuation rings | f = identity; L = C | comap of K(x)⁺ along the identity is K(x')⁺ (`valuationSubring_comap_residueFieldMap`) | holds | none |
| D7.3 general case (changed) | T strictly totally disconnected, T♯ its untilt over X' | residue fields of T♯ algebraically closed; D7.12 applies over Spa(ℚ_p, ℤ_p); D6.4 gives X^♦ ×_(X'^♦) T; v-descent | route closed | none |
| D7.1 remark (sample "Residue fields at other points") | unramified quadratic L/ℚ_p, p = 2, 3 | one point; L ⊗ ℚ̄_p^∧ = two copies: two points; residue field ℚ_p not algebraically closed, so D7.12 does not apply | consistent | none |
| D9.7 → R2.15 | A = O_C; 𝔛 = formal P¹ over O_C | R2.15: Spa(O_C, O_C) = {η, s}, sp(η) = sp(s) = 𝔪_C (matches D9.7's Check, 1 → 1); non-affine 𝔛: no section defines t(𝔛) | affine case supplied, functor not | R01 |
| D11.4 specialization formula → R2.15 | x ∈ Spa(A, A) | R2.15: sp(x) = {a : \|a(x)\| < 1}; D11.4: "prime ideal of elements of value less than 1" | agree | none |
| D10.11 → §0.32 | R = ℤ_p | R^sh = integers of ℚ_p^ur, G-ring; completion W(𝔽̄_p), fibres 𝔽̄_p and a characteristic-0 field extension: regular | covered | none |
| D11.20 → §0.33 | Spec(B/π) → Spec(A/π) finite, k algebraically closed; control Spec ℂ → Spec ℝ | one k-point over each closed point ⇒ universally injective; control: ℂ ⊗_ℝ ℂ has two points, so k = k̄ needed, as D11.20 assumes | covered | none |
| D10.13, D11.20 → §0.34 | 𝔽_p[t]; k[t², t³]; A flat over O | 𝔽_p[t]: p^p·t = 0^p, t no p-th power: not a.w.n. (torsion-free needed, A is); cusp fails square–cube; (ii)+(iv) give B = A | covered | C01 (wording of the contract) |
| D10.7 → R0.23 | A = ℚ_p⟨T⟩; O⟦t⟧⟨π/t⟩[1/t] | (i) rational subsets pseudoaffinoid, (iii) maximal-support rank-one points dense, (iv) excellent ring of definition; second example has a point with \|π\| = 0 | covered | none |

The rows for untouched statements stand as in the previous review, of `161049f`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D7.12 | AdicSpacesPartII R0.18 *banach-completed-tensor-field-exactness* (a) | yes | yes: x ↦ w ⊗ x isometric for ‖w‖ = 1, over a complete nonarchimedean field | new |
| D7.12 | Tau Ceti `TauCeti.ValuationSpectrum.exists_mem_spa_supp_eq_of_isMaximal`, `TauCeti.PreAdicSpace.Hom.valuationSubring_comap_residueFieldMap` | yes, at the pin (`Spa/Support.lean`, `PreAdicSpace/Hom.lean`) | yes | new |
| D7.3 | DiamondsAndVStacks D1.9 | yes (main) | yes: strictly totally disconnected cover of an affinoid perfectoid space | new citation |
| D7.3 | DiamondsAndVStacks D6.4 | yes (main) | yes: diamond of an analytic pre-adic space, compatible with fibre products | new citation |
| D9.7 | AdicSpacesPartIII R2.15 | yes, under another name | no: affine specialization only, no functor, no full faithfulness | R01 |
| D9.7, D11.1 | AdicSpacesPartIII F0.11 | yes | yes: reduction, independence of the ideal, gluing, universal property | unchanged citation |
| D11.4 | AdicSpacesPartIII R2.15 | yes | yes: sp(x) = {a : \|a(x)\| < 1}, (iv) agreement with R2.3 | changed |
| D10.7 | AdicSpacesPartII R0.23 *pseudoaffinoid-jacobson* | yes | yes | changed |
| D10.11 | SchemeAndStackFoundations §0.32 | yes | yes | changed |
| D10.13 | SchemeAndStackFoundations §0.34 | yes | yes: definitions, (i) absolute weak normalization | changed |
| D11.20 | SchemeAndStackFoundations §0.33, §0.34 (ii), (iv) | yes | yes | changed |
| Layers D7, D9, D10, D11b Dependencies | the sections above | yes | as above | changed |

- Record: against the merge base the folder's change adds one heading (D7.12) and removes none; no layer, item or section tag is removed or retitled; `Suggested.lean` is identical to the merge base.
- Source locators checked against the text: 2 (SW20 §10.2, paragraph before Proposition 10.2.1, printed p. 77, SW20 lines 3113–3116, for D7.12 and the remark of D7.1; SW13 Proposition 2.2.1, SW13 line 561, for the repair of R01). The other targets of the seeded sample lie outside the changed passages and were not reopened.
- Library declarations opened at the pin: 2 (rows above).
- Cross-roadmap citations resolved: 12 rows above, each against the supplier's README at this head or on main.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74. The file is unchanged, so no padding probe was run.
- Pull request text: the title and the whole description were read against this head. The paragraph for this roadmap names the seven gaps, §§0.32–0.34 with their consumers D10.11, D10.13 and D11.20, R0.23 with D10.7, R2.15 with D9.7 and D11.4, D7.12 and the reduction of D7.3, and the §§L1.1, L1.3 citations; each agrees with the head, and its account of R2.15 is the supplier's, which is what R01 holds against the README. No heading or Lean declaration is removed and no supplier roadmap is added or dropped.
- Changes outside the folder: every file the pull request changes lies in one of the roadmap folders it owns; the sections added to SchemeAndStackFoundations, AdicSpacesPartII and AdicSpacesPartIII for this roadmap are read above as citations and reviewed in those folders' own reviews. Another open pull request (the core-roadmaps marking) also changes this folder and the two merge cleanly; merging main conflicts in no file of this folder.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; nothing shared. The functor of R01 has no owner at this head: R2.3 of AdicSpacesPartIII owns the locally noetherian case only.

Source independence: changed passages only: 5 passages (D7.12's statement, proof sketch and examples, the remark of D7.1, the contract sentences for §0.34 and R0.23) compared with 3 sources (SW20 §10.2, AGLR §2.2, LOU17 §4), none shared; largest share GLE, 52 of 75 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Scholze–Weinstein, Annals of Mathematics Studies 207, Princeton University Press 2020; Gleason, Mathematische Annalen 391 (2024); Anschütz–Gleason–Lourenço–Richarz, Annals of Mathematics 204 (2026); venues verified in Crossref's records; no cited author is the pull request's author; D7.12 specialises SW20 §10.2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- GLE and AGLR are cited in the References as arXiv preprints only; Crossref records them as Mathematische Annalen 391 (2024) and Annals of Mathematics 204 (2026). Whether the entries should carry the journal references is yours to decide.
