# Review of PotentialAutomorphyInfrastructure (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 59 lines changed since `84083f4`, with no finding. All 59 lines come from merging `main` (a progress report, the generated status page and the line `core = true`); the pull request's own change to this folder is still the one row of the supplier contracts that the previous review accepted, and I checked it again against AutomorphicGaloisRepresentationsPartII AG2.6.34, AG2.6.35 and AG2.0.14 and against ACC Lemmas 7.1.9–7.1.10 at their printed pages. Two format notes on untouched text are carried over and do not block; one question for the author and one licence point for the human reviewers remain.

## N01 — Untouched text: the README does not say that its code-font target names are proposed names

In `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Conventions: about 140 target names in code font (for example `siegel_coefficient_retract`) are declared nowhere, and `Suggested.lean` declares nothing. One sentence in Conventions would tell a reader that these are proposed names.

## N02 — Untouched text: Koshikawa and Caraiani–Newton are named but have no entry in References

§1.0 (line 428) names the Caraiani–Newton middle-degree export, and the IgusaVarietiesAndTorsionConcentration supplier row (line 2251) names Koshikawa's global vanishing. Neither work is in References. Either add them, or say once that they are cited as in IgusaVarietiesAndTorsionConcentration IG.7.14–IG.7.15.

## Questions for the author

- The row's unchanged middle clause says that `GL₂` supplies irreducibility and genericity (the (DGI) conclusion of ACC Lemma 7.1.10). AG2.6.35's target proves only weak ⇒ very weak compatibility, claims Lemma 7.1.10's conclusions by reference, and calls the lemma's rank-two argument "an arithmetic consumer in PA.1". Which section proves the (DGI) conclusion? What stopped me: "PA.1" is defined nowhere in AutomorphicGaloisRepresentationsPartII. The clause is as on main.

## Previous findings

The previous report (of `84083f4`) had no finding; its two format notes are accounted for here.

- N01 — not repaired: untouched text; Conventions still has no sentence on proposed names. Carried as N01.
- N02 — not repaired: untouched text; lines 428 and 2251 still name the two works with no References entry. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Supplier row, oddness: `μ_λ(c_v)=(−1)^{n−1+w}χ_v(−1)` at `n=2`, `w=0` | `χ_v(−1)=+1`; wrong model `χ_v(−1)=−1` | `(−1)^1·(+1)=−1`; wrong model gives `+1`, excluded by AG2.6.34's required sign `χ_v(−1)=(−1)^{n+w}=+1` | holds |
| Row: `χ_v(−1)=+1` for the central character at `w=0` | weight `(a₁,a₂)` with `a₁+a₂=w=0`; parallel weight 2 | `ω_v(−1)=(−1)^{a₁+a₂}=+1` | holds |
| Row: `μ_λ=det r_λ` for `n=2` | good place `v`, geometric Frobenius | `μ_λ=ε_ℓ⁻¹r_χ` gives `q_v·ω_π(ϖ_v)`; AG2.0.14 gives `d_v=q_v t_{v,2}`; equal | holds |
| Row, clause 1 against ACC Lemma 7.1.9 | `n=1`; reducible generic `1⊕χ̄` | `n=1`: both conditions automatic; reducible case: generic but not irreducible, so the row's second hypothesis is needed and is stated | matches the lemma |
| Locator of the row | ACC printed pages | Lemma 7.1.9 under running head 1093 (`acc` line 7967), Lemma 7.1.10 under 1094 (`acc` line 7997) | pp. 1093–1094 right |
| §2.23 odd rank-two system (cites the row) | `diag(1,−1)`; `I₂`; no real place | det `−1` odd; det `+1` not odd; empty family true | consistent with the row's `−1` |

Rows for the other statements stand as in the previous review, of `84083f4`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts row, line 2265, very weak compatibility | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes, line 3347 | yes | weak ⇒ very weak |
| same row, `GL₂` irreducibility and genericity | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | by reference only | unchanged clause, as on main; question for the author |
| same row, multiplier sign | AutomorphicGaloisRepresentationsPartII AG2.6.34 | yes, line 3337 | yes | formula and required sign both stated |
| same row, good-place determinant | AutomorphicGaloisRepresentationsPartII AG2.0.14 | yes, line 629 | yes | Hecke eigensystem determinant |

- Change since `84083f4`: `PROGRESS.md` (+7), `STATUS.md` and `metadata.toml` (`core = true`), all three identical to `main`; `README.md` and `Suggested.lean` unchanged. The folder differs from `main` by the one README row only. The diff adds no section, target or source.
- Source locators checked against the text: 2 (ACC Lemmas 7.1.9 and 7.1.10; title page read for the venue, `acc` lines 5–10).
- Cross-roadmap citations resolved: AG2.6.34, AG2.6.35, AG2.0.14 at this head; AutomorphicGaloisRepresentationsPartII's README is unchanged since `84083f4` and equal to `main`'s.
- Seeded sample: none of the fifteen targets lies in the changed or affected text.
- Automatic checks: all passed at this head. `lake env lean` on `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: exit 0, no output (the file declares nothing; its docstring names the missing carriers, so no one-tactic probe or signature comparison applies). Dependency check, verbatim: `depcheck: 123 roadmaps, 580 edges, 0 problem(s)`. Section check, verbatim: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Record: 6 layers at the merge base and at this head; no heading, item or declaration removed or retitled. `metadata.toml` has `core = true`, right for a number-theory roadmap.
- Description against the head: its entry for this roadmap ("pages and hypothesis of ACC Lemmas 7.1.9–7.1.10", one correction) describes the one changed row; nothing in this folder's change is left unstated.
- Filed text: none found.

Overlap check: read CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII; the multiplier sign and very weak compatibility of `R_π` are owned by AutomorphicGaloisRepresentationsPartII AG2.6.34–AG2.6.35, as the row says; nothing else shared. The other open pull requests that touch this folder merge cleanly with this one in it; no cited id is dropped by an open pull request.

Source independence: changed passages only. 1 passage (the supplier row) compared with 1 source (ACC Lemmas 7.1.9–7.1.10, pp. 1093–1094); none shared beyond the terms "decomposed generic", "absolutely irreducible" and "very weakly compatible". Largest share `acc`, about 182 of 215 parenthesised locators. Contents not compared again: the change adds, removes and reorders no layer.

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6); Layer 2's rank-two lemmas are those of ACC §7.1, BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

Scope: mainstream mathematics — number theory; the headline lifting and compatibility theorems are those of Allen et al., Annals of Mathematics 197 (2023), 897–1113, venue read from the article's title page and running heads; BLGGT (Annals 179, 2014) and Qian (Inventiones 231, 2023) as the README's References give them. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- BCGP §9.1 was not opened: that oddness of the weight-zero `GL₂` system is the setting of BCGP Lemma 9.1.10 is taken from §§2.22–2.23.
- Whether AG2.6.35 delivers Lemma 7.1.10's (DGI) conclusion is a question about that supplier's route and was not settled (the question for the author).
- The venues of BLGGT and Qian were not read from the sources in this round.

## Source issues

- none

## For the human reviewers

- Licence: References link Geraghty's 2010 manuscript and Larsen's "Maximality of Galois actions for compatible systems" through web.archive.org snapshots of the authors' former pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, References, lines 2339 and 2345), not a live author page or the publisher.
