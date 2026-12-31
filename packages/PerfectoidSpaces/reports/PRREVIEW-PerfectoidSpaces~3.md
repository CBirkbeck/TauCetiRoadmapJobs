# Review of PerfectoidSpaces (pull request #10624 at 016903d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `0c7c5a9`. It checked the corrected P1.25 and `isPerfectoidTateRing_iff_integral`: the counterexample `(∏_n 𝒪_{ℂ_p})[1/t]`, `t = (p^n)_n`, recomputed, refutes the converse as `main` and [BMS] Lemma 3.20 state it; the new hypothesis (a pseudo-uniformizer `ϖ ∈ R⁺` with `ϖ^p | p` in `R⁺`) is supplied by the forward direction, so the statement is still an equivalence; the written-out converse holds step by step; and every use of the converse read, in this roadmap and in others, has such a `ϖ`. There are no findings; one small correction (a step of the new route that no cited section states) and three format notes on untouched text do not block, and nothing is left for a human to decide.

## C01 — In the route of P1.25's converse, the step "every element of `R⁺/pϖR⁺` is a `p`-th power" is stated by no section on the needs line, and the one section that states it assumes the conclusion

An implementer who follows the needs line finds the step only in P1.17(a) (line 4002), which begins "Let `R` be a perfectoid Tate ring". That is what the converse is proving. P1.24 gives compatible roots of a unit multiple of `ϖ` and bijectivity of `R⁺/ϖ → R⁺/ϖ^p`, but not this step. The step is [BMS] Lemma 3.9, implication (ii) ⇒ (i), applied to `ϖ`. It needs `R⁺` to be `ϖ`-adically complete, which *integral-elements-adically-complete* gives once `R` is uniform, as the route has just shown. One line also derives it from surjectivity of Frobenius on `R⁺/p`. Write `p = ϖ^p u`, `a = b^p + pc`, `c ≡ d^p` and `u ≡ f^p` modulo `p`. Then `a ≡ (b + ϖfd)^p` modulo `pϖR⁺`, since every middle binomial term is divisible by `pϖ`. The smallest repair puts the locator at the step (line 4483), for example "every element of `R⁺/pϖR⁺` is a `p`-th power ([BMS] Lemma 3.9 for the element `ϖ`, `R⁺` being `ϖ`-adically complete by *integral-elements-adically-complete*)".

## N01 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, line 20, imports another roadmap's module

The import is `TauCetiRoadmap.AdicSpacesPartII.Suggested`. A `Suggested.lean` imports only Mathlib and Tau Ceti modules. For a separate pull request.

## N02 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, `letI`/`haveI` in the signatures of nine theorems

The nine are `fontaineWintenberger_nonempty`, `isPerfectoidTateRing_rationalLocalization`, `isSousperfectoid_ratLoc`, `isUniform_ratLoc`, and the `IsSousperfectoid` theorems `finiteEtale`, `of_finiteEtale`, `of_finite_padic`, `of_etale` and `exists_fibreProduct_etale`. Instance binders or named instances would show these hypotheses in the statement. For a separate pull request.

## N03 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/README.md`, four anchor lines are the target of no link

No README of the tree at this head links to the anchors `p1-1`, `p1-30`, `p2-3` or `p6-17`. The other anchor lines are link targets. For a separate pull request.

## Earlier findings

The previous review of this folder was of another pull request (#8415 at `16cd648`) and had no finding. Its C01 and C02 concern §§P1.34–P1.35, which this pull request does not carry, so they do not apply here. Its C03 was about that pull request's description. Its format notes N01–N03 lie in untouched text that this change does not affect. All three still hold at this head and are N01–N03 above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| P1.25 converse, new hypothesis | `ℂ_p`, `R⁺ = 𝒪_{ℂ_p}`; `K × K♭`; `K♭` (`pR = 0`); `R = 0`; `ℚ_p ⊇ ℤ_p` | `ϖ = p^{1/p}`; `(ϖ_K, ϖ♭)` with `(ϖ_K^p, 0) ∣ (p, 0)`; `ϖ^p ∣ 0` vacuous; `ϖ = 0`; `ℤ_p` not integral perfectoid (P1.24 Check) | both sides agree in each | none |
| P1.25 forward, new clause | perfectoid `R`, any `R⁺` | P1.17(b) gives `ϖ ∈ R⁺`, `ϖ^p ∣ p` in `R⁺`; `ℂ_p`: `p^{1/p}`; rank-2 `K⁺`: `p^{1/p} ∈ K°° ⊆ K⁺` | holds; still an equivalence | none |
| Counterexample `A = ∏_{n≥1} 𝒪_{ℂ_p}`, `t = (p^n)`: hypotheses | completeness; `R°`; integral perfectoid | `t^mA = ∏ p^{nm}𝒪`, `⋂ = 0`; power-bounded ⇒ coordinates in `𝒪`, so `R° = A`; `π = p^{1/p}`, Frobenius onto `∏ 𝒪/p`, `ker θ = (ξ,ξ,…)` | as stated | none |
| Counterexample: no `ϖ` | `ϖ = (ϖ_n)`, `ϖ^p ∣ p`, `ϖ^k ∈ tA` | `v(ϖ_n) ≤ 1/p` and `k·v(ϖ_n) ≥ n` ∀n give `n ≤ k/p` ∀n | `R` not perfectoid, as stated | none |
| `p` a unit, not topologically nilpotent | the example | `p^{-1} = t^{-1}(p^{n−1})_n ∈ R`; `p^k ∈ tA` iff `k ≥ n` ∀n: never; `π = p^{1/p}`: `π^k ∈ tA` iff `k/p ≥ n` ∀n: never | true | none |
| `p` topologically nilpotent in perfectoid `R` | `p = ϖ^pu`, `u ∈ R°` | `p^k = ϖ^{pk}u^k`, `{u^k}` bounded, `ϖ^{pk} → 0` | true; `ℚ_p` shows the converse is not claimed | none |
| Route: unit change, `ϖ_1` | [BMS] Lemma 3.9 "moreover" for `ϖ` | `R⁺` `ϖ`-adically complete (P1.2(a), `R` uniform), Frobenius on `R⁺/p` onto; `uϖ` still a pseudo-uniformizer, `(uϖ)^p ∣ p` | holds | none |
| Route: `R⁺/pϖ` | `p = 2`, `p = 3` | `a ≡ b^p + (ϖfd)^p ≡ (b + ϖfd)^p` mod `pϖ`; at `p = 2` the middle term `2bϖfd ∈ 2ϖR⁺` | holds; provider not cited (C01) | C01 |
| Route: lift to `R°` | `x ∈ R°`, `ϖ = ϖ_1^p` | `ϖx ∈ R°° ⊆ R⁺`; `(y/ϖ_1)^p = y^p/ϖ = x − pz ∈ R°`; `R°` integrally closed ⇒ `y/ϖ_1 ∈ R°`; P1.1 `iff_frobenius_surjective_modP` closes | holds | none |
| "`π` need not be a unit; if a unit, need not be top. nilpotent" | `K × K♭`, `π = (π_K, 0)`; perfect `𝔽_p`-algebra, `π = 0`; the example | `(π_K, 0)` a zero divisor; `0` a unit only for `R = 0`; `p^{1/p}` unit, not top. nilpotent | true | none |
| [BMS] Lemma 3.20, last step | `π_0 = t`, `π♭ = (p♭^n)_n` | `θ([π♭^{1/p^m}]) = (p^{n/p^m})_n`; its `p`-th power divides `p` iff `n ≤ p^{m−1}` ∀n: no `m` | source error (Source issues) | none |
| `isPerfectoidTateRing_iff_integral` | elaboration; `simp`; binders | elaborated right side: bounded `∧` integral perfectoid `∧ ∃ ϖ, IsPseudoUniformizer ↑ϖ ∧ ϖ ^ p ∣ ↑p`; all eight instance binders present; `simp` leaves a goal | matches README; not padding | none |
| Lean, counterexample | `theta_kernel_principal` on `A` | `p` not a unit of `A`, `A` `p`-adically complete; `PreTilt` and `W` commute with products, kernel generated by constant `ξ` | old Lean statement false, new one consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| P1.25 | P1.1 | yes | yes | `IsPerfectoidTateRing.iff_frobenius_surjective_modP` closes the converse |
| P1.25 | P1.24 | yes | partly | compatible roots of a unit multiple of `ϖ`; the `R⁺/pϖ` step is not stated (C01) |
| P1.25 | *perfectoid-tate-ring-from-integral-perfectoid* (P1.20) | yes | yes | the comparison sentence |
| P1.25 | *frobenius-surjective-on-plus-ring* (P1.17) | yes | yes | (b) gives `ϖ` in the forward direction |
| P1.25 | *integral-elements-adically-complete* (P1.2) | yes | yes | `ϖ`-adic completeness of `R⁺` once `R` is uniform |

The change cites no other roadmap. The citations above are of this roadmap's own sections.

Downstream use: `isPerfectoidTateRing_iff_integral`, 6 clauses: complete Hausdorff Tate `R` → Tau Ceti `IsTateRing`, Mathlib `CompleteSpace`, `T2Space`; `R⁺` → Tau Ceti `Pair`; bounded → Tau Ceti `IsBounded`; integral perfectoid → P1.24 `IsIntegralPerfectoid`; `ϖ` → Tau Ceti `IsPseudoUniformizer` with divisibility in `P.plus`; perfectoid → P1.1 `IsPerfectoidTateRing`. Uses of the converse have their `ϖ`: P7.13 (`p ∈ ϖ^pA_∞⁺`), P7.14 (P5.1's compatible pseudo-uniformizer, `ϖ^p ∣ p` in every plus ring), PerfectoidQuotientsPartII Q6.6 (the adic element of a rank-one `p`-complete valuation ring), PerfectoidSpacesPartII's `A ↦ A[1/t]` (`t^p ∣ p` in `K°`).

Overlap check: read AdicEtaleGeometry, PerfectoidTowers, DiamondsAndVStacks and PerfectoidQuotientsPartII on main, and AdicSpacesPartII (open, by search), for the integral/Tate comparison and [BMS] Lemma 3.20. Nothing is shared: none states the comparison. PerfectoidTowers cites P1.24, and PerfectoidQuotientsPartII and CrystallineCohomology cite P1.25.

- Source locators checked against the text: [BMS] Definition 3.5 (p. 21), Lemma 3.9 (p. 22), Lemma 3.10(ii) (p. 22), and Lemma 3.20 with the text before it and its proof (pp. 26–27), arXiv v3. The venue, Publ. Math. IHÉS 128 (2018) 219–397, was checked against Crossref's record of the DOI.
- Library declarations opened at the pin: Tau Ceti `IsPseudoUniformizer` (RingTheory/Huber/Basic.lean), `IsRingOfIntegralElements` and `Pair` (RingTheory/Huber/Pair.lean), and `IsTateRing` (a Prop class). The roadmap's own `IsPerfectoidTateRing` and `IsIntegralPerfectoid` were read in `Suggested.lean`.
- Cross-roadmap: P1.25 is cited on main by CrystallineCohomology, PerfectoidQuotientsPartII, PerfectoidSpacesPartII, AInfCohomology, PurityForFlatCohomology, DirectSummandsAndBigCohenMacaulay, ArcTopologyAndDescent and the Prismatic roadmaps. Every use read is either the forward direction or the converse with a `ϖ`. The restatements in CrystallineCohomology (Needs line of its Witt-operator target) and PerfectoidQuotientsPartII (supplier list) keep the old wording; the description defers them to a later pull request. No Lean file outside this folder uses the theorem.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 100 warnings, all `sorry`. The scratch `#check` matches the README.
- Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 0c7c5a9b51dd`.
- Record: only P1.25 and its trailing paragraph change. No layer or item of the README at the merge base is removed or retitled. The fingerprint record classifies P1.25 `strengthened` (a hypothesis changes on both sides of the equivalence), and the check reads it so. `metadata.toml` has `core = true`.
- The description was checked sentence by sentence against the head and against the consumers on main. The live head is the reviewed head.
- Filed text: none found.

Source independence: changed passages only; 5 passages compared with 1 source ([BMS] Lemma 3.20 with its proof and the text before it, Lemma 3.9), none shared beyond forced formulas (longest common run five words, "Frobenius is surjective on `R°/p`"); largest share in the README [ECD], 443 of 1621 bracketed source keys; no layer added, removed or reordered, so contents not compared.

Research link: P1.25 is the comparison between perfectoid Tate rings and integral perfectoid rings of Bhatt–Morrow–Scholze (2018) §3.2, the bridge by which integral `p`-adic Hodge theory and the prismatic roadmaps citing P1.24–P1.25 pass between the two notions. This rests on the README's [BMS] citations and its consumers.

Scope: mainstream mathematics — the change corrects P1.25, Bhatt–Morrow–Scholze's Lemma 3.20, Publ. Math. IHÉS 128 (2018) 219–397, venue verified from Crossref's record of DOI 10.1007/s10240-019-00102-z; a correction adds no target; no source by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's targets (P0's basic setup and almost Kähler differentials, P1.6, P1.15, P1.16, P1.21, P1.32's Frobenius surjectivity modulo `ϖ^p`, the P3 sousperfectoid results, P5's finite-stage descent, P6's `not_isKappaSmall_gaussDisc_sigma` and bounded pro-category, P7's preperfectoidness and coverings) lie in untouched text that the change does not affect. They were not re-verified.
- Whether "`p` topologically nilpotent in `R`" would suffice in place of the new hypothesis was not settled. The README does not claim it, and the description says it is open.

Automatic checks set aside as false positives: the check for `sorry` in the body of a definition or instance, since all seven hits are instances of Prop-valued classes (`IsSerreClass`, `IsTateRing`, `IsPerfectoidTateRing`, `IsPerfectoidField`, `HasPullbacks`, `HasBinaryProducts`), so no data is left as `sorry`; and sixteen of the twenty anchor lines flagged by the process-word scan, which are targets of links in the README tree (the other four are N03).

## Source issues

- **Error** in BMS at Lemma 3.20 and its proof, pp. 26–27: the source says a complete Tate ring is perfectoid whenever a ring of integral elements is bounded and perfectoid, its last step taking `θ([π♭^{1/p^n}])` for large `n`; it should be: also assume a pseudo-uniformizer `ϖ ∈ R⁺` with `ϖ^p` dividing `p` in `R⁺`; `(∏_n 𝒪_{ℂ_p})[1/t]`, `t = (p^n)_n`, has none; affects a stated result.

## For the human reviewers

- none
