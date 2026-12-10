# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `9c39f15`. The change replaces this roadmap's two supplier gaps (the skew rank and the rational canonical-dimension criterion) with citations of the new NoncommutativeAndEquivariantIwasawa §1.15 and §0.19. I checked that both sections exist at this head and state what §§1.3, 2.1, 2.7 and 3.4 use, with hypotheses that cover each use, and I checked the sampled locators that fall in the changed text against fu24 and aw13. There is no finding: accepted, with one small correction. In aw13, Lemma 10.13 is stated under hypotheses that exclude the first congruence kernel, although the criterion still holds for it. Nothing is left for a human to decide.

## C01 — Lemma 10.13 of aw13 is stated under §10.12's standing hypotheses, which exclude the first congruence kernel used here

A reader who follows the route of §2.7 (line 290, "Use NoncommutativeAndEquivariantIwasawa §0.19, sourced at aw13 Lemma 10.13") to the source finds a lemma whose hypotheses the group G of the Conventions does not meet. aw13 §10.12 (p. 77) fixes a uniform G with `p^{m+1} g = R ⊗ L_G` for some m > 0, i.e. a congruence kernel `ker(G(ℤ_p) → G(ℤ_p/p^{m+1}))` of depth at least two. Lemma 10.13 is stated in that setting. For `G₁ = ker(SL₂(ℤ_p) → SL₂(𝔽_p))` one has `L_{G₁} = p·sl₂(ℤ_p)`, so m = 0, which §10.12 excludes. The criterion is still true for `G = G₁^m`. The open subgroup `G₂^m`, with `G₂ = ker(SL₂(ℤ_p) → SL₂(ℤ/p²))`, has m = 1. Canonical dimension is unchanged under restriction to an open subgroup, which aw13 uses in its proof of Theorem A on p. 78 (via its reference [4], Lemma 5.4), and so is finite-dimensionality. Separately, the proof of Lemma 10.13 uses only §10.9 (G uniform) and Proposition 9.1.

The smallest repair is to add after "sourced at aw13 Lemma 10.13": "applied to the open subgroup `∏ ker(SL₂(ℤ_p) → SL₂(ℤ/p²))`, canonical dimension and finite-dimensionality being unchanged under restriction to an open subgroup (aw13, proof of Theorem A, p. 78)". The statement's own locator (§§10.12–10.13, pp. 77–78) already covers both pages. The source line of NoncommutativeAndEquivariantIwasawa §0.19 ("Lemma 10.13, p. 77") would take the same clause, in that folder's own review.

## Verified sound

Previous findings: none. The last review of this folder (at 1ef5333) accepted it with no finding, and nothing has changed in this folder since that head apart from the diff reviewed here.

| Target | Instance | This roadmap / cited section | Computed value | Result |
| --- | --- | --- | --- | --- |
| NCEI §1.15 as consumed: rank zero ⇔ every element killed by a nonzero element | R = ℤ_p[[ℤ_p]] ≅ ℤ_p[[T]]; M = R/(T), R, R/(p) | ranks 0, 1, 0 | T kills R/(T); nothing nonzero is killed in the domain R; p kills R/(p). Both sides agree | holds |
| §1.15 additivity, rank of R^a | 0 → R →(·T) R → R/(T) → 0; R⁰, R³ | 1 = 1 + 0; 0; 3 | ·T becomes invertible on Q(R), so the quotient localises to 0 | holds |
| §1.15 noncommutative cyclic case | R = A, M = A/Aδ, δ ≠ 0 non-unit | rank 0 | the class of r is killed by s′ with s′r = r′δ (Mathlib `ore_eq`: oreDenom·r = oreNum·s), not by δ in general | holds |
| NCEI §0.19 as consumed: δ_A(M) = 0 ⇔ dim M < ∞ | m = 1: M = W_k, A, A/Aδ, trivial ℚ_p | δ_A = 0, 3, 2, 0 | dimensions k+1, ∞, ∞, 1: δ_A = 0 exactly for the finite-dimensional ones | holds |
| §0.19 normalisation | trivial ℚ_p: rational form vs the integral form of §0.11 | rational 3m − 3m = 0 | integral (3m+1) − 3m = 1 ≠ 0, so the integral normalisation is excluded | holds |
| §1.3 (seed), cyclic control | m = 1, T = ℚ_p trivial (rank 0), δ = g − 1 with g = exp(pe) | dim Hom(T, W_k) ≤ dim Hom(A/Aδ, W_k) | 1 ≤ 1 at k = 0; 0 ≤ 1 for k ≥ 1 (ker(g−1) = ker e, a line in Sym^k) | holds |
| §2.1 (seed), free approximations | M = A/Aδ; M = A² | (a, ℓ, rank N, rank T) | (0, 1, 1, 0) with 1 = 1 + 0; (2, 2, 0, 0) | holds |
| §2.7 (seed), Hom ≤ length ≤ dim | M = W_(1,2); W₀ ⊕ W_(1,2) | dim Hom_A(M, W_k) ≤ length ≤ dim | 1 ≤ 1 ≤ 6; for each weight 1 ≤ 2 ≤ 7 | holds |
| §2.7 route / C01: hypotheses of aw13 Lemma 10.13 | G₁ = ker mod p, G₂ = ker mod p² | §10.12: `p^{m+1} g = R⊗L_G`, m > 0 | L_{G₁} = p·sl₂ gives m = 0 (excluded); L_{G₂} = p²·sl₂ gives m = 1; [G₁:G₂] = p³ | true by restriction; C01 |
| §3.4 rank step (changed Needs) | M = Λ/Λ(g−1), Λ = ℤ_p[[G]], g ≠ 1 | rank_Λ = 0, then rank_A = 0 | g−1 ≠ 0 in A (Λ has no p-torsion); p central, so (g−1)·(x/p^k) = 0 | holds |
| Headline `finrank_groupCohomology_weightRep_le` | ℚ(i), SL₂(ℤ[i]), t = (n,n), a = n+1; i = 0, i ≥ 3 | (n+1)·dim H^i ≤ C(n+1)² | dim H⁰ = 1 at n = 0, 0 for n ≥ 1; H^i = 0 for i ≥ 3 (vcd 2) | holds, linear |
| Headline `bianchi_groupCohomology_linear_growth` | ℚ(i), n = 100, 101 (§5.6: A_F = 5/24, B_F = 1/8) | c(n+1) ≤ dim H¹ | base-change part (1/12)·101 ≈ 8.4 at n even; (1/3)·102 = 34 at n odd | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes | ℤ_p[[G]] left and right noetherian; A by central localisation |
| §1.3 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | domain property lifted from the graded ring |
| §1.3 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes | ordered series and rationalisation, uniform case |
| §1.3 | NoncommutativeAndEquivariantIwasawa §1.12 | yes | yes | kernel of M → R_S ⊗ M is the S-torsion |
| §1.3 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes | rank zero ⇔ torsion; additivity passes rank zero to cyclic factors |
| §2.1 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes | N finitely generated by noetherianity |
| §2.1 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | A a domain |
| §2.1 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes | A a domain, rational form |
| §2.1 | NoncommutativeAndEquivariantIwasawa §1.12 | yes | yes | exact localisation |
| §2.1 | NoncommutativeAndEquivariantIwasawa §1.15 | yes | yes | rank R^a = a and additivity give rank T = 0, rank N = ℓ−a |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | (i) absolute irreducibility on open subgroups; End_A(W_k) = ℚ_p |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | same p, m, G, A; nonzero finitely generated left modules |
| §3.4 | CompletedCohomologyPartII §4.2 | yes (main) | yes | completed chain model, unchanged use |
| §3.4 | CompletedCohomologyPartII §5.1 | yes (main) | yes | finite generation of H̃_j |
| §3.4 | CompletedCohomologyPartII §5.5 | yes (main) | yes | rank over the Ore division ring of O[[U]] (its F.5), the same number as §1.15 |
| §3.4 | CompletedCohomologyPartII §5.7 | yes (main) | yes | rank zero without discrete series |
| §3.4 | CompletedCohomologyPartII §6.3 | yes (main) | yes | rational homological descent |
| §3.4 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | ℤ_p[[G]] a domain |
| §3.4 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes | A a domain |
| §3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes | yes | criterion for ℤ_p[[G]] and for A, both left noetherian domains |

- Source locators checked against the text: 5. fu24 §1, p. 4 (lines 142–143) for §2.7; §6, p. 22, (33)–(34) (lines 1122–1123) for §2.1 and the skew-rank paragraph; §6, p. 23 (lines 1128–1129) for §1.3; aw13 §2.5, Definition, p. 9 (lines 437–441) and §§10.12–10.13, pp. 77–78 (lines 3598–3628, 3652–3657) for §2.7 and the criterion paragraph. Of the seeded sample, §§1.3, 2.1 and 2.7 fall in the change; the others lie in untouched text that the change does not affect. The README flags no locator as unverified.
- Revision record: the merge-base README and the head have the same 6 layers and the same headings, and the file has no section tags. The two contract paragraphs became "Consume §1.15" and "Consume §0.19" paragraphs, which state what those sections give, and their Checks are kept. No item was removed. No `gap:` token and no "must provide" remains.
- Library declarations opened at the pin: `IsNoetherianRing.strongRankCondition` (Mathlib/LinearAlgebra/InvariantBasisNumber.lean); `nonempty_oreSet_of_strongRankCondition` and `IsDomain.hasRankNullity`, the latter for commutative rings only (Mathlib/LinearAlgebra/Dimension/Localization.lean); `OreLocalization.OreSet` with `ore_eq` (Mathlib/GroupTheory/OreLocalization/OreSet.lean); `OreLocalization.numeratorHom_inj` (Mathlib/RingTheory/OreLocalization/Ring.lean).
- Automatic checks re-run at this head: every check passes except the check on files changed outside the roadmap folder (12 paths, set aside below). Dependency check: `depcheck: 31 roadmaps, 149 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every supplier cited is on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives the two `sorry` warnings only (lines 75 and 94). The file is unchanged since the merge base, so the signatures, the one-tactic probe and the list of headlines stand.
- Pull-request text against this head: no sentence about this folder is contradicted. The table row that gives §§0.19 and 1.15 to this roadmap, "Every cited roadmap is on main" and the hypotheses note on §0.19 and §1.15 all hold. The change adds no supplier, removes no section and removes no declaration.

Overlap check: read CompletedCohomologyPartII (§5.5 and its F.5) and LocallyAnalyticDistributionsPartII (§5.2) for the changed text. AutomorphyLiftingBeyondTaylorWiles's scope was read in the last review and is unchanged; it has no skew rank or canonical dimension. The open revisions of CompletedCohomologyPartII drop no id cited here, and the list by named results is empty. Skew rank: NoncommutativeAndEquivariantIwasawa §1.15 owns it in general; CompletedCohomologyPartII F.5 states the rank over the Ore division ring of Λ_U, which this roadmap reaches only through §5.7. This roadmap owns neither. Canonical-dimension criterion: NoncommutativeAndEquivariantIwasawa §0.19. Nothing else shared.

Source independence: changed passages only; 6 passages compared with 2 sources (the two Consume paragraphs, the §2.7 and §3.4 route sentences, the Conventions sentence and the Scope bullet, against fu24 §§1, 6 and aw13 §§2.5, 10.13). None is shared beyond the forced definition of grade. The largest share is fu24, 39 of 68 source mentions. The diff adds, removes and reorders no layer, so the contents comparison stands: independent.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect bound for SL₂ over fields with a complex place (fu24, Theorem 1.2), through Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14). Layer 5 gives sharpness for Bianchi groups from Finis–Grunewald–Tirao's base-change count (fgt10, Theorem 4.17). This rests on the README's motivation and on fu24 §1.

## Not verifiable

- None in the changed passages.

Automatic checks set aside as false positives: the check on files changed outside the roadmap folder counts 12 changed files in other roadmap folders and names ten of them, in nine folders (ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, InertAnticyclotomicCMMainConjecture, IntegralIwasawaTheory, IntegralIwasawaTheoryPartII, KatoEulerSystems, ModpRepresentationsOfGL2OverLocalFields). Every one of them is a roadmap that this pull request adds or changes as its own and that has its own review, so none is a change outside this pull request.

## Source issues

- **Gap** in fu24 at §1, discussion following Theorem 1.4, p. 4: the source applies Ardakov–Wadsley's Lemma 10.13 to a product of first congruence kernels of SL₂(ℤ_p); that lemma assumes the depth-at-least-two setting of their §10.12; it should first pass to an open subgroup of depth two, or note that the proof needs only uniformity; affects nothing.

## For the human reviewers

- none
