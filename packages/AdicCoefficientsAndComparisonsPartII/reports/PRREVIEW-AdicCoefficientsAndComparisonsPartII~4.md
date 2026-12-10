# Review of AdicCoefficientsAndComparisonsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e63e000`. The one changed paragraph replaces the declared contract for maximal separable P-extensions by a citation of LocalFieldsRamificationPartII GF.0/maximal-p-extension. That roadmap's identifier table maps this to §0.4 on main, and §0.4 states the separable form with the same hypotheses and conclusion. The affected §§PA.2.5–PA.2.6 and the three Checks under the paragraph stay true against it. There are no findings. There are two small corrections, both in untouched text: six supplier contracts are still declared gaps, and line numbers of a text extraction are used as source locators. There are no format notes and nothing is left for a human to decide.

## C01 — Untouched text: six supplier contracts under `## Exact supplier contracts` are still declared gaps

The README on main still asks its suppliers for six statements instead of citing them. Two are asked of SchemeAndStackFoundations: normalization-finite-field-identification and finite-type-fp-factorization (lines 1690 and 1692). Two are asked of CrystallineCohomology: closed-subset-log-structure (line 1724) and kummer-etale-source-descent (line 1728). Two are asked of LefschetzPencilsAndVanishingCycles: very-tame-local-quotient (line 1740) and log-blowup-universal-property (line 1744). The statements that use them rest on contracts no roadmap states. This pull request does not touch them, so they do not block it.

In a separate pull request, each could be stated in its supplier as a new section at the end of the layer whose subject it is, and then cited here:
- SchemeAndStackFoundations, Layer 0, for the §0.9 and §0.20 contracts;
- CrystallineCohomology, Layer CR.5:log-algebra, for its two contracts;
- LefschetzPencilsAndVanishingCycles, Layer LPV.0, for the two §0.10 contracts.

A contract that is special to this roadmap could be stated here instead.

## C02 — Untouched text: about 180 source locators in the README are line numbers of a local text extraction

The README cites sources by line numbers that only a local copy of each text can resolve. Two examples:
- "(temkin17 Lemma 3.2.5 and Remark 3.2.6, p. 116, temkin17 line 796)", in the paragraph just above the changed line (line 1710);
- "(ilo14 VIII §§2.3.9–2.3.12, pp. 93–94, ilo14 lines 4071–4099)" (line 1706).

The README has 180 such references on 107 lines. A reader holding the published or arXiv text cannot find "line N", and the numbers change whenever the extraction does. Most of them stand next to a theorem number and a printed page, so deleting the "<source id> line N" part loses nothing.

One reference does lose something, because the line number is its only locator and it points at the wrong place. The Examples of Layer PA.2 (line 677) cite the Artin–Schreier computation for `u^p − u = t⁻¹` to "(temkin17 line 858)". That line is Theorem 3.2.12 (p. 118), which does not contain the computation; the temkin17 text has no Artin–Schreier example at all. The computation is elementary (`v(u^p − u) = −1` forces `v(u) = −1/p`, so `e = p`) and is also stated in the Conventions. The smallest repair is to drop the locator there.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed paragraph (line 1712): separable form of GF.0/maximal-p-extension | P = ∅; P = all primes | ∅: only P-number is 1, so K_{sP} = K, separably ∅-closed. All primes: K_{sP} = Kˢ, separably closed | Holds | None |
| Same | K = F_p(t), P = {p} | K_{sP} separably {p}-closed. t^{1/p} ∉ Kˢ, so K_{sP}(t^{1/p}) has degree p: not {p}-closed, not perfect | Only separable closedness is claimed; holds | None |
| Same | K = F_2, P = {2} | K_{sP} = ∪ F_{2^{2^n}}. Gal(F̄_2/K_{sP}) ≅ ∏_{ℓ odd} Z_ℓ, so every finite extension has odd degree | Separably 2-closed; holds | None |
| Same, "a maximal" not "the" | K = Q, P = {3}; Q(2^{1/3}) and Q(ζ_3·2^{1/3}) | Each is a {3}-extension of degree 3; their compositum has degree 6 | Maximal separable P-extensions are not unique; the indefinite article is right | None |
| LocalFieldsRamificationPartII §0.4, separable clause | E/K_{sP} finite separable of P-number degree | E embeds in Kˢ; by the §0.2 tower law E/K is a separable P-extension, so E = K_{sP} | Route closes; hypotheses equal the changed paragraph's | None |
| §PA.2.6 (affected) | L = Q(i), K = Q, S = Val_L | P = {2}; K′ = Q(i), separable of degree 2 (a 2-number); L′ = K′, relative degree 1, tame | Holds; in characteristic 0 it equals §PA.2.5 | None |
| §PA.2.6 (affected) | K = F_2(t), L = K(u), u² + u = t⁻¹, S = Val_L | At t = 0, v(u) = −1/2 and e = 2, so wild; P = {2}. K′ = L, separable of degree 2; L′ = L, degree 1 | Holds. K(t^{1/2}) is a 2-extension but inseparable, so excluded | None |
| §PA.2.5 (cites the same id) | L = Q(i), K = Q; S inside the tame locus | P = {2}, K′ = Q(i) a 2-extension, L′ = K′. For S tame, P = ∅ and K′ = K | Holds | None |
| Checks at lines 1716–1718 | P = ∅; K separably closed, imperfect, characteristic 2; F_q | K_{sP} = K, degree 1. K(t^{1/2}) purely inseparable of degree 2 (e, f or defect is 2), not tame. [F_{q^p} : F_q] = p | All three true | None |
| C01: normalization-finite-field-identification | X = Spec Z with L = Q(i); L = Q | Nor = Spec Z[i]: normal, function field Q(i) ⊇ Q. With L = Q it is Spec Z | Contract consistent | None |
| C01: finite-type-fp-factorization | S = Spec k[y₁, y₂, …], X = V(y₁, y₂, …), U = D(y₁) | X is of finite type, not finitely presented. X₀ = S breaks the U-clause; X₀ = V(y₁) satisfies both clauses | Contract holds; the U-clause tests something | None |
| C01: closed-subset-log-structure | A¹ with Z = {0}; cusp k[t², t³] with Z = {0} | A¹: characteristic monoid ℕ = M_D. Cusp: graded by ⟨2,3⟩, fibre (k, +) in each degree ≥ 2 | Cusp monoid is not finitely generated over infinite k: non-fine, as the README says | None |
| C01: kummer-etale-source-descent | t ↦ tⁿ with n invertible; n = 1; empty source over the cusp | ℕ → ℕ, 1 ↦ n has cokernel ℤ/n, so Kummer étale. n = 1 is the identity. Empty source: vacuously log smooth, yet the cusp is not smooth | Surjectivity is needed and is assumed | None |
| C01: very-tame-local-quotient | ±1 acting on A²_k, char k ≠ 2, axes as boundary; U = A² ∖ {0} | Inertia Z/2 at 0; trivial at (x, 0) with x ≠ 0, since (−x, 0) ≠ (x, 0). U is G-stable and inertia maps isomorphically | Fits the strict inert open case | None |
| C01: log-blowup-universal-property | Unit ideal; empty ideal | Unit ideal: blow-up is the identity. Empty ideal: blow-up is empty, universal only for maps from ∅, not a modification | The contract's exclusions are consistent | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From LocalFieldsRamificationPartII (line 1712) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes: its identifier table maps it to §0.4, on main and not changed by this pull request | yes: inside Kˢ, existence of K_{sP}; finite subextensions separable of P-number degree; `IsSeparablyPClosed P` | same hypotheses and conclusion |
| §PA.2.6 (affected) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes, §0.4 | yes: existence inside Kˢ and separable P-closedness | the route's Zorn step is now cited directly |
| §PA.2.6 (affected) | LocalFieldsRamificationPartII GF.0/separably-p-closed | yes, §0.3 | yes: the predicate and its comparison with the perfection | — |
| §PA.2.5 (affected) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes, §0.4 | yes: existence of K_P and its P-closedness | — |

- Previous review of this folder: accepted with no findings, so there was nothing to re-check. The change is one paragraph of `## Exact supplier contracts` (line 1712). No heading, layer, item or Lean declaration was removed or added, and nothing outside the folders this pull request names was changed.
- Affected text read: §§PA.2.5–PA.2.6 (lines 649–673) and the Layer PA.2 Dependencies; the paragraph at line 1710 and the Checks at lines 1716–1718; the scope bullet at line 1646. No other mention of the dropped gap token remains anywhere in the repository.
- Source locators checked: temkin17 §2.1.1, p. 103 (lines 249–271; cited by the supplier's §0.4); Lemma 3.2.5 and Remark 3.2.6, p. 116 (line 796); Theorem 3.2.12, p. 118 (line 858). None of the 15 seeded sample targets lies in the changed or affected text.
- Cross-roadmap citations resolved: 4, all in LocalFieldsRamificationPartII on main (identical at this head): its identifier table, §0.3, §0.4, and the Downstream consumers entry that names this roadmap's use of §0.4.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean` exits 0 with only two `sorry` warnings (lines 127 and 137). The file is identical to main, and its 6 elaborated signatures are unchanged.
- Automatic checks: all passed. The six gaps inherited from main are C01.
- Dependency check output: `depcheck: 30 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the description says this roadmap "cites LocalFieldsRamificationPartII §0.4", and the head cites GF.0/maximal-p-extension, which the supplier's table maps to §0.4. "README files only" and "Every cited roadmap is on main" hold for this folder. The open pull requests #4628 and #4629 conflict with this one only in other folders, and the stated order covers them.

Overlap check: read LocalFieldsRamificationPartII (main), LocalUniformization (open), ToroidalSemistableReduction (open), LogicAndDefinabilityInNumberTheoryPartII (main) and EtaleDualityAndPerverseSheavesPartII (main). The one object the change touches, maximal separable P-extensions, is owned by LocalFieldsRamificationPartII §0.4. A search of main and the open heads finds it stated nowhere else. The other four roadmaps consume this one and share nothing with the change.

Source independence: changed passages only. 1 passage (the changed paragraph) compared with 1 source (temkin17 §2.1.1) and with the supplier's §0.4; the longest shared run is 3 words ("maximal P-extension", standard terminology). The largest share of the README's locators is ilo14, with 137 of 400 source-key mentions (temkin17 has 121). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers PA.2–PA.6 lead to Temkin's theorem on desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014). Jannsen (2016) uses the latter for Hasse principles, and Dittmann–Pop (2023) use its odd-degree form for finitely generated fields. This line rests on the README's summary and on temkin17 §§2–3.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reported that the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract (README line 1694) occurs nowhere. It is declared in SchemeAndStackFoundations' own `Suggested.lean`, under its `Formal` namespace, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
