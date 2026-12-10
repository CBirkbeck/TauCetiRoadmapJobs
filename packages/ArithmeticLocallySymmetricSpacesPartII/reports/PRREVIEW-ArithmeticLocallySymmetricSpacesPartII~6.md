# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `9c39f15`. The change turns this roadmap's two supplier gaps (the skew rank and the rational canonical-dimension criterion) into citations of NoncommutativeAndEquivariantIwasawa §1.15 and §0.19, which the same pull request adds. I read both new sections at this head against every use in §§1.3, 2.1, 2.7 and 3.4 and in the Conventions, Scope and supplier-contract paragraphs, and I checked the cited locators in fu24 and aw13 against the texts. There is no finding: accepted, with one small correction, which is not blocking (aw13 states Lemma 10.13 under hypotheses that exclude the first congruence kernel, though the criterion holds for it). Nothing is left for a human to decide.

## C01 — aw13 Lemma 10.13 is stated under the standing hypotheses of its §10.12, which the first congruence kernel does not satisfy

A reader who follows the route of §2.7 (line 292, "Use NoncommutativeAndEquivariantIwasawa §0.19, sourced at aw13 Lemma 10.13") to the source finds a lemma whose setting excludes the group G of the Conventions. aw13 §10.12 (p. 77) assumes `p^{m+1} g = R ⊗ L_G` for some integer m > 0 and names the model case `ker(G(ℤ_p) → G(ℤ_p/p^{m+1}))`, a kernel of depth at least two. For `G₁ = ker(SL₂(ℤ_p) → SL₂(𝔽_p))` the Lie lattice is `p·sl₂(ℤ_p)`, so m = 0. The criterion is nevertheless true for `G = G₁^m`: the open subgroup `∏ ker(SL₂(ℤ_p) → SL₂(ℤ/p²))` has m = 1, and both the canonical dimension and finite-dimensionality over ℚ_p are unchanged under restriction to an open subgroup. aw13 itself makes this reduction in its proof of Theorem A (p. 78).

The smallest repair is one clause after "sourced at aw13 Lemma 10.13": "applied to the open subgroup `∏ ker(SL₂(ℤ_p) → SL₂(ℤ/p²))`, canonical dimension and finite-dimensionality being unchanged under restriction to an open subgroup (aw13, proof of Theorem A, p. 78)". The source line of NoncommutativeAndEquivariantIwasawa §0.19 would take the same clause, in that folder's own review.

## Verified sound

Previous findings: none. The previous review read this same head and accepted it with the one small correction above, which is still open, since the head is unchanged.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Skew rank as consumed (§1.15): rank zero ⇔ every element killed by a nonzero element | R = ℤ_p[[T]]; M = R/(T), R, R/(p) | ranks 0, 1, 0; T kills R/(T), p kills R/(p), nothing nonzero kills 1 ∈ R | both directions agree | none |
| §1.15 additivity and rank of R^a | 0 → R →(·T) R → R/(T) → 0; R⁰; R³ | 1 = 1 + 0; 0; 3 | holds | none |
| Conventions: `rank_A M = dim Q(A) ⊗_A M` against §1.15's `dim M[R⁰⁻¹]` | M = A, A/Aδ (δ ≠ 0) | 1 and 0 on both; identified by §1.12's `R_S ⊗_R M ≅ S⁻¹M` | same number | none |
| §1.3 cyclic control (uses §1.15) | m = 1, T = trivial ℚ_p, δ = g − 1, g = exp(pe) | k = 0: 1 ≤ 1; k ≥ 1: 0 ≤ 1 (ker(g − 1) = ker e, a line) | holds | none |
| §2.1 free approximations | M = A/Aδ; M = A² with ℓ = 2 | (a, ℓ, rank N, rank T) = (0, 1, 1, 0), N = Aδ ≅ A; (2, 2, 0, 0) | rank N = ℓ − a | none |
| Criterion as consumed (§0.19): δ_A(M) = 0 ⇔ dim M < ∞ | m = 1: trivial ℚ_p, W_k, A, A/Aδ | grades 3, 3, 0, 1; δ_A = 0, 0, 3, 2; dimensions 1, k+1, ∞, ∞ | δ_A = 0 exactly at finite dimension | none |
| §0.19 normalisation | trivial module, rational against integral | rational 3m − 3m = 0; integral (3m+1) − 3m = 1 | integral form excluded | none |
| §2.7 Hom ≤ length ≤ dim | M = W_(1,2); M = W₀ ⊕ W_(1,2) | 1 ≤ 1 ≤ 2·3 = 6; per weight 1 ≤ 2 ≤ 7 | holds | none |
| §2.7 route, hypotheses of aw13 Lemma 10.13 | G₁ (kernel mod p), G₂ (kernel mod p²) | L_{G₁} = p·sl₂ gives m = 0, excluded; L_{G₂} = p²·sl₂ gives m = 1; index p³ | true by restriction | C01 |
| §3.4 rank step (uses §1.15 twice) | Λ = ℤ_p[[G]], H = Λ/Λ(g−1), g ≠ 1 | λ·x = 0 with λ ≠ 0 in Λ gives λ·(x/p^k) = 0; λ ≠ 0 in A as Λ has no p-torsion | rank_Λ = 0 ⇒ rank_A = 0 | none |
| Headline `finrank_groupCohomology_weightRep_le` (unchanged) | ℚ(i), SL₂(ℤ[i]), E_n; i = 0 and i ≥ 3 | dim H⁰ = 1 at n = 0, 0 for n ≥ 1; H^i = 0 for i ≥ 3 (virtual dimension 2) | within C(n+1) | none |
| Headline `bianchi_groupCohomology_linear_growth` (unchanged) | ℚ(i), n = 100 and 101 | base-change part 101/12 ≈ 8.4 and 102/3 = 34, up to a bounded error | linear lower bound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes | left and right noetherianity of O[[G]] |
| §1.3 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | domain property lifted from the graded ring |
| §1.3 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes | ordered series and the bounded-denominator rational algebra |
| §1.3 | NoncommutativeAndEquivariantIwasawa §1.12 | yes | yes | kernel of M → R_S ⊗ M is the S-torsion |
| §1.3 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes | rank zero ⇔ torsion; additivity gives rank zero on each cyclic factor |
| §2.1 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes | N finitely generated |
| §2.1 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | A a domain |
| §2.1 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes | rational form |
| §2.1 | NoncommutativeAndEquivariantIwasawa §1.12 | yes | yes | exact localisation |
| §2.1 | NoncommutativeAndEquivariantIwasawa §1.15 | yes | yes | rank R^a = a and additivity |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | (i) absolute irreducibility on open subgroups |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | same p, m, G, A; nonzero finitely generated left modules |
| §3.4 | CompletedCohomologyPartII §4.2 | yes (main) | yes | completed chain complex; use unchanged |
| §3.4 | CompletedCohomologyPartII §5.1 | yes (main) | yes | finite generation; use unchanged |
| §3.4 | CompletedCohomologyPartII §5.5 | yes (main) | yes | rank over the Ore division ring of O[[U]] (its F.5): the number §1.15 defines |
| §3.4 | CompletedCohomologyPartII §5.7 | yes (main) | yes | torsion means rank zero on a torsion-free uniform open subgroup |
| §3.4 | CompletedCohomologyPartII §6.3 | yes (main) | yes | hyper-Tor descent; use unchanged |
| §3.4 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | ℤ_p[[G]] a domain |
| §3.4 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes | A a domain |
| §3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes | yes | criterion over ℤ_p[[G]] and over A |

- Source locators checked against the text: 6. fu24 §1, p. 4 (lines 142–143) for §2.7; §6, pp. 22–23, (33)–(34) (lines 1122–1123, 1128–1129) for §§1.3, 2.1 and the skew-rank paragraph; §7, pp. 23–24, (38) (lines 1168, 1172) for §3.4; aw13 §2.5, Definition, p. 9 (lines 437–441); §10.12 (lines 3598–3609); §10.13, Lemma, p. 77 (lines 3623–3625). Of the seeded sample, §§2.1 and 3.4 fall in the change; the other targets lie in untouched text the change does not affect. The README flags no locator as unverified.
- Revision record: the README at the merge base and at the head have the same 6 layers and the same headings; the two contract paragraphs became "Consume §1.15" and "Consume §0.19" with their Checks kept; no item removed; no gap token and no contract wording remains in the folder.
- Supplier sections read at this head: NoncommutativeAndEquivariantIwasawa §§0.5, 0.8, 0.12, 0.19, 1.12, 1.15, F.1 and its consumer line for this roadmap, which names §§1.3, 2.1, 3.4 and 2.7 correctly.
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier cited is on main. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94). The file is unchanged since the merge base, so its signatures and headline list stand.
- Pull-request text against this head: the table row giving §§0.19 and 1.15 to this roadmap, the note on the hypotheses of §0.19 and §1.15, and "Every cited roadmap is on main" hold; the change adds no supplier, removes no section and no declaration. Changes outside this folder lie only in the other folders the pull request owns.
- Downstream use: not repeated (a review of the change; the statements the roadmap is for are untouched).

Overlap check: read CompletedCohomologyPartII (§§5.5, 5.7, F.5), LocallyAnalyticDistributionsPartII (§5.2) and AutomorphyLiftingBeyondTaylorWiles (no skew rank or canonical dimension). Skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15; CompletedCohomologyPartII F.5 states the same rank for O[[U]] only, and this roadmap owns neither. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19. No open pull request changes this folder, drops an id cited here, or adds §0.19 or §1.15 a second time. Nothing else shared.

Source independence: changed passages only; 6 passages compared with 2 sources (the two Consume paragraphs, the §2.7 and §3.4 route sentences, the Conventions sentence and the Scope bullet, against fu24 §§1, 6, 7 and aw13 §§2.5, 10.12–10.13), none shared beyond the forced definition of grade; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- None in the changed passages.

## Source issues

- **Gap** in fu24 at §1, discussion following Theorem 1.4, p. 4: the source says a module of canonical dimension zero over the rational Iwasawa algebra of a product of first congruence kernels is finite-dimensional by Ardakov–Wadsley's Lemma 10.13; it should first restrict to an open subgroup of depth two, since that lemma assumes the setting of their §10.12; affects nothing.

## For the human reviewers

- none
