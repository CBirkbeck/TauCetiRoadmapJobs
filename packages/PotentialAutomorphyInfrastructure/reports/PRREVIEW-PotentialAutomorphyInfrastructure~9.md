# Review of PotentialAutomorphyInfrastructure (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. I checked the one changed row of the supplier contracts against the two sections it now cites (AutomorphicGaloisRepresentationsPartII AG2.6.34 and AG2.6.35, with AG2.0.14 for the determinant), recomputed the sign it derives, and read ACC Lemmas 7.1.9–7.1.10 at their printed pages. The previous review's finding and both of its small corrections are repaired, and there is no new finding. Two format notes on untouched text are carried over and do not block; one question on an unchanged clause of the row remains for the author, and one licence point for the human reviewers.

## N01 — Untouched text: the README does not say that its code-font target names are proposed names

In `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Conventions: about 140 target names in code font (for example `siegel_coefficient_retract`) are declared nowhere, and `Suggested.lean` declares nothing. One sentence in Conventions would tell a reader that these are proposed names.

## N02 — Untouched text: Koshikawa and Caraiani–Newton are named but have no entry in References

§1.0 (line 428) names the Caraiani–Newton middle-degree export, and the IgusaVarietiesAndTorsionConcentration supplier row (line 2251) names Koshikawa's global vanishing. Neither work is in References. Either add them, or say once that they are cited as in IgusaVarietiesAndTorsionConcentration IG.7.14–IG.7.15.

## Questions for the author

- The row's unchanged middle clause says that `GL₂` supplies irreducibility and genericity (the (DGI) conclusion of ACC Lemma 7.1.10). AG2.6.35's target proves only weak ⇒ very weak compatibility, claims Lemma 7.1.10's conclusions by reference, and calls the lemma's rank-two argument "an arithmetic consumer in PA.1". Which section proves the (DGI) conclusion? Layer 2 here owns Lemmas 7.1.1, 7.1.2, 7.1.3 and 7.1.6(3) (§§2.8, 2.9, 2.12, 2.14) but not 7.1.5 or 7.1.6(5), which the proof of Lemma 7.1.10 also uses. What stopped me: "PA.1" is defined nowhere in AutomorphicGaloisRepresentationsPartII. The clause is as on main.

## Verified sound

Previous review's remarks at this head:

- R01 (the row cited only AG2.6.35 for oddness): repaired. The row now reads "`AutomorphicGaloisRepresentationsPartII:AG2.6.34`, `AG2.6.35`" and "AG2.6.34 gives `μ_λ(c_v)=(−1)^{n−1+w}χ_v(−1)`"; AG2.6.34 states exactly that formula.
- C01 (pages): repaired, "pp. 1093–1094 (AG2.6.35)".
- C02 (hypothesis of Lemma 7.1.9): repaired, "decomposed genericity and absolute irreducibility of the residual members above a density-one set of primes".
- N01, N02: untouched text, carried over above.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Row, oddness: `μ_λ(c_v)=(−1)^{n−1+w}χ_v(−1)` at `n=2`, `w=0` | `χ_v(−1)=+1`; wrong model `χ_v(−1)=−1` | `(−1)^{1}·(+1)=−1`; wrong model gives `+1`, excluded by AG2.6.34's required sign `(−1)^{n+w}=+1` | holds |
| Row: `χ_v(−1)=+1` for the central character, `w=0` | weight `a=(a₁,a₂)`, `a₁+a₂=w`; parallel weight 2 | `ω_v(−1)=(−1)^{a₁+a₂}=(−1)^w=+1`; discrete series of weight 2 has `sgn²=1` | holds |
| Row: `μ_λ=det r_λ` for `n=2`, `χ=ω_π` | good place `v`, geometric Frobenius | `μ_λ=ε_ℓ⁻¹r_χ`: `q_v·ω_π(ϖ_v)`; AG2.0.14: `d_v=q_v t_{v,2}`, `t_{v,2}` the central operator's value; equal, so equal by Chebotarev | holds |
| Row: `(π,ω_π)` is polarized over totally real `F` | `GL₂`, `π^c=π` | `π≅π^∨⊗ω_π` in rank two; `ω_v(−1)=+1` at every `v`, so independent of `v` (AG2.0.3 (iii)) | holds |
| Row, clause 1 vs ACC Lemma 7.1.9 | `n=1`; `r̄=1⊕χ̄` of order 3 over `𝔽₇`, `p≡3 mod 7` | `n=1`: (DGI) automatic; second: ratios `2`,`4`≠`3`, generic but reducible, so (DGI) fails; row now assumes both conditions | matches the lemma |
| Row vs AG2.6.35 | constructed `R_π` | AG2.6.35: weak ⇒ very weak, no residual hypothesis; implies the row's clause | supplied |
| Locator | ACC printed pages | Lemma 7.1.9 statement p. 1093, proof ends p. 1094; Lemma 7.1.10 p. 1094 | row's pp. 1093–1094 right |
| §2.23 `RankTwoOdd` (relies on the row) | `diag(1,−1)`; `I₂`; no real places | det `−1` odd; det `+1` not odd; empty family true | consistent with the row's `−1` |
| §5.22 headline, `n=1` (unchanged) | `p=2`, `p=3` | weight bound `0<p−2` needs `p≥3`; `ad⁰=0` | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts row, line 2265, very weak compatibility | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes, line 3347 | yes | weak ⇒ very weak |
| same row, `GL₂` irreducibility and genericity | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | by reference only | unchanged clause; question for the author |
| same row, multiplier sign | AutomorphicGaloisRepresentationsPartII AG2.6.34 | yes, line 3337 | yes | formula and required sign both stated; totally real or CM `F` |
| same row, good-place determinant | AutomorphicGaloisRepresentationsPartII AG2.0.14 | yes, line 629 | yes | `d_v=q_v t_{v,2}` equals `det ρ(Frob_v^geom)` |

- Changed passage: the one row (line 2265). Affected passages read: §2.23's oddness bullet (line 988) and the layer citations of AG2.6 in §§2.17, 2.19, 2.23 (lines 900, 929, 981); the other AG2.6 citations (lines 168, 595, 670, 712, 1026, 1632, 1694, 1759, 2254, 2262) remain layer citations.
- Source locators checked against the text: ACC Lemma 7.1.9 with hypothesis (DGI) and Lemma 7.1.10 (`acc`, author-hosted published PDF, lines 7945–8010; running heads 1093 and 1094).
- Cross-roadmap citations resolved: AutomorphicGaloisRepresentationsPartII AG2.0.3, AG2.0.14, AG2.6.34, AG2.6.35; that README is identical at this head and on main.
- Seeded sample: none of the fifteen targets lies in the changed or affected text.
- Headline theorems: unchanged; `Suggested.lean` declares nothing and its docstring names the missing carriers, so no one-tactic probe or signature comparison applies.
- Automatic checks: all passed at this head. `lake env lean` on `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: exit 0, no output. Dependency check, verbatim: `depcheck: 29 roadmaps, 147 edges, 0 problem(s)`.
- Record: 6 layers at the merge base and at this head; no heading, item or declaration removed or retitled. The other open pull request on this folder (`meta: mark the core roadmaps`) merges cleanly with this one; no cited id is dropped by an open pull request.
- Description against the head: its entry for this roadmap names §AG2.6.34 and §AG2.6.35, the corrected pages and the added hypothesis, as the head has them; 87 READMEs is 86 outside this folder plus this one.
- Downstream use (the statement the change affects): §2.23's oddness of the weight-zero `GL₂` system, 3 clauses: rank-two automorphic system over a totally real field → AG2.6 layer (AG2.6.29); weight zero → §2.22 `RankTwoWeightZero`; `det r_λ(c_v)=−1` → AG2.6.34 with AG2.0.14.

Overlap check: read CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII; the multiplier sign and very weak compatibility of `R_π` are owned by AutomorphicGaloisRepresentationsPartII AG2.6.34–AG2.6.35, as the row says; nothing else shared.

Source independence: changed passages only. 1 changed passage compared with 1 source (ACC Lemmas 7.1.9–7.1.10, pp. 1093–1094) and with AG2.6.34–AG2.6.35; none shared beyond the terms "decomposed generic", "absolutely irreducible" and "very weakly compatible". Largest share `acc`, about 182 of 215 parenthesised locators. Contents not compared again: the change adds, removes and reorders no layer.

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6); Layer 2's rank-two lemmas are those of ACC §7.1, BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

## Not verifiable

- BCGP §9.1 was not opened: that oddness of the weight-zero `GL₂` system is the setting of BCGP Lemma 9.1.10 is taken from §§2.22–2.23.
- Whether AG2.6.35 delivers Lemma 7.1.10's (DGI) conclusion is a question about that supplier's route and was not settled (the question for the author).

## Source issues

- **Misprint** in acc at Lemma 7.1.9, proof, p. 1093: the source repeats the word "after" in the sentence on the solvable Galois base change; it should have it once; affects nothing.
- **Misprint** in acc at Lemma 7.1.9, proof, p. 1094: the source has a stray "be" where it says the totally real cyclic extension may be chosen disjoint; it should have it once; affects nothing.

## For the human reviewers

- Licence: References link Geraghty's 2010 manuscript and Larsen's "Maximality of Galois actions for compatible systems" through web.archive.org snapshots of the authors' former pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, References, lines 2339 and 2345), not a live author page or the publisher.
