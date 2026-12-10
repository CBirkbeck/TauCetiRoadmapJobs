# Review of AdicCoefficientsAndComparisonsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e63e000`. The one changed paragraph, in the supplier contracts, replaces a declared contract for maximal separable P-extensions by a citation of LocalFieldsRamificationPartII GF.0/maximal-p-extension; that id is §0.4 of the supplier on main, which states the separable form with the same hypotheses and conclusion, and §§PA.2.5–PA.2.6 and the three Checks under the paragraph remain true against it. Accepted with no findings; two small corrections, both about untouched text (six supplier contracts still declared as gaps, and line numbers of a text extraction used as source locators), no format notes, and nothing left for a human to decide.

## C01 — Untouched text: six supplier contracts under `## Exact supplier contracts` are still declared, not cited

The README still asks suppliers for six statements that no roadmap states, so the sections that use them rest on contracts with no owner: two of SchemeAndStackFoundations (the function field of a normalization in a finite field extension, line 1690; the factorization of a finite-type morphism through a finitely presented one, line 1692), two of CrystallineCohomology (the log structure of a closed subset, line 1724; descent of log smoothness along a Kummer étale cover of the source, line 1728) and two of LefschetzPencilsAndVanishingCycles (the local form of a very tame quotient, line 1740; the universal property of the log blow-up, line 1744). This pull request does not touch them and they do not block it.

In a separate pull request each could be stated in its supplier as a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 0; CrystallineCohomology CR.5:log-algebra; LefschetzPencilsAndVanishingCycles LPV.0) and cited here, or stated in this roadmap where it is special to it.

## C02 — Untouched text: source locators given as line numbers of a text extraction

About 190 references on about 110 lines of the README have the form "<source id> line N", for example "(temkin17 Lemma 3.2.5 and Remark 3.2.6, p. 116, temkin17 line 796)" in the paragraph above the changed one (line 1710). A reader with the published text cannot resolve such a number. Almost all stand beside a theorem number and a printed page, so removing the "line N" part loses nothing.

One has no other locator and points at the wrong place: the Examples of Layer PA.2 (line 677) cite the Artin–Schreier computation for `u^p − u = t⁻¹` to "(temkin17 line 858)", which is the statement of Theorem 3.2.12 (p. 118) and contains no such computation; the text of temkin17 has no Artin–Schreier example. The computation is elementary (`v(u^p − u) = −1` forces `v(u) = −1/p`, hence `e = p`), so the smallest repair is to drop the locator there.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed paragraph (line 1712): separable form of GF.0/maximal-p-extension | P = ∅; P = all primes | ∅: the only ∅-number is 1, so K_{sP} = K. All primes: K_{sP} = Kˢ, separably closed | Holds | None |
| Same | K = F_p(t), P = {p} | K_{sP} ⊆ Kˢ, t^{1/p} ∉ Kˢ; K_{sP}(t^{1/p}) has degree p: separably {p}-closed, not {p}-closed | Only separable closedness claimed; holds | None |
| Same | K = F_2, P = {2} | K_{sP} = ∪ F_{2^{2^n}}; its Galois group is ∏_{ℓ odd} Z_ℓ, so finite extensions have odd degree | Separably {2}-closed | None |
| Same: "a maximal", not "the" | K = Q, P = {3}: Q(2^{1/3}), Q(ζ_3·2^{1/3}) | Each of degree 3; compositum of degree 6, not a 3-number | Not unique; the indefinite article is right | None |
| Supplier §0.4, separable clause, by its §0.2 tower law | E = K_{sP}(α) finite separable of P-number degree m | Descend to finite K′ ⊆ K_{sP} with [K′(α) : K′] = m; [K′(α) : K] = m·[K′ : K], a P-number; divisors of P-numbers are P-numbers | E/K is a separable P-extension, so E = K_{sP} | None |
| §PA.2.6 (affected) | K = F_2(t), L = K(u), u² + u = t⁻¹, S = Val_L | At t = 0: v(u) = −1/2, e = 2, wild; P = {2}. K′ = L separable of degree 2, L′ = L of degree 1 over K′ | Holds; K(t^{1/2}) is a 2-extension but inseparable, excluded | None |
| §PA.2.6 (affected) | char 0: L = Q(i), K = Q, S = Val_L | P = {2}; K′ = Q(i), degree 2; L′ = K′, degree 1 | Holds; equals §PA.2.5 | None |
| §PA.2.5 (cites the same id) | S inside the tame locus | P = ∅, maximal ∅-extension is K, K′ = K, L′ = L | Holds | None |
| Checks at lines 1716–1718 | P = ∅; K separably closed imperfect of characteristic 2; F_q | K_{sP} = K, degree 1. K(t^{1/2}): purely inseparable of degree 2, not tame, no separable extension. [F_{q^p} : F_q] = p, so F_q is not p-closed | All three true | None |
| Check 3, first clause | K {p}-closed of characteristic p | Supplier §0.4: K is perfect; every valuation has residue characteristic p ∈ P; P-tameness gives full tameness | True | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From LocalFieldsRamificationPartII (line 1712) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes: the supplier's identifier table gives it as §0.4; on main, unchanged by this pull request | yes: inside Kˢ, containment in a maximal separable P-extension, finite subextensions separable of P-number degree, separably P-closed | same hypotheses and conclusion |
| §PA.2.6 (affected) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes, §0.4 | yes: existence inside Kˢ and separable P-closedness | the Zorn step of the route is the supplier's |
| §PA.2.6 (affected) | LocalFieldsRamificationPartII GF.0/separably-p-closed | yes, §0.3 | yes: the predicate and its comparison with the perfection | — |
| §PA.2.5 (affected) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes, §0.4 | yes: maximal P-extension inside Kᵃ and its P-closedness | — |

- Previous review of this folder (same head): accepted with no findings, so no finding to re-check; its two small corrections concern untouched text and stand as C01 and C02.
- Change read: one paragraph of `## Exact supplier contracts`; no heading, layer, item or Lean declaration added or removed (7 layers at the merge base, 7 at the head, same ids and titles). Nothing changed outside the folders the pull request names.
- Affected text read: §§PA.2.5–PA.2.6 with their `*Needs:*` lines, the paragraph above the changed one and the three Checks below it. The removed gap token occurs nowhere else in the repository.
- Source locators checked: 3 in temkin17: §2.1.1, p. 103 (temkin17 lines 249–271), Lemma 3.2.5 and Remark 3.2.6 (temkin17 lines 796–799), Theorem 3.2.12, p. 118 (temkin17 line 858). None of the 15 sampled targets lies in changed or affected text.
- Cross-roadmap citations resolved: 4, all in LocalFieldsRamificationPartII on main (identifier table, §0.2, §0.3, §0.4), plus its Downstream consumers entry naming this roadmap's use of §0.4.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean` exits 0; the only warnings are two `sorry` (lines 127, 137). The file is identical to main's; 6 declarations, signatures unchanged.
- Automatic checks: all passed; the six inherited supplier gaps are C01. Dependency check output: `depcheck: 30 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: "AdicCoefficientsAndComparisonsPartII cites LocalFieldsRamificationPartII §0.4" agrees with the head (the cited id is §0.4); "README files only" holds for this folder; the description states the order with #4628 for this folder.

Overlap check: read LocalFieldsRamificationPartII (main), LocalUniformization (open), ToroidalSemistableReduction (open), LogicAndDefinabilityInNumberTheoryPartII (main), EtaleDualityAndPerverseSheavesPartII (main); the one object the change touches, maximal separable P-extensions, is owned by LocalFieldsRamificationPartII §0.4 and stated nowhere else (the maximal `p`-extensions of the open LocalAnabelianGeometryPartII are the Galois pro-p ones, another object); the other four consume this roadmap and share nothing with the change.

Source independence: changed passages only; 1 passage (the changed paragraph) compared with 1 source (temkin17 §2.1.1) and with the supplier's §0.4, none shared (longest common run 3 words, standard terminology); largest share ilo14, 137 of about 370 source-key mentions (temkin17 has 121); no layer added, removed or reordered, so contents not compared.

Research link: Layers PA.2–PA.6 lead to desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); rests on the README's summary and temkin17 §§2–3.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reported the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract (README line 1694) as found nowhere; it is declared in that roadmap's own `Suggested.lean`, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
