# Review of ModularityAndLanglandsExtensionsPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of the change against `main`: 63 changed lines since `279a23c`, of which the pull request's own are the citations of §11.6 (the rest is `main`'s generated status and progress text and its `core = true` key). The *Needs:* line of §11.6 now cites eleven sections of PotentialAutomorphyInfrastructurePartII by id in place of their titles under layer citations, and the three citations of layer AG2.5 by one section's title now read §AG2.5.3; every id carries the title the line quoted before and states what §11.6 uses. There are no findings, one small correction and one format note, both about untouched text and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: two supplier contracts are still stated as gaps (§§6.9 and 12.3 and the supplier contracts)

The pull request does not touch these passages. The *Needs:* line of §6.9 (line 187) cites CompletedCohomologyAndLocalGlobalCompatibility §0.7 with `gap:drinfeld-steinberg-detection`, the *Needs:* line of §12.3 (line 1295) cites GlobalGaloisDeformations §8.5 with `gap:tensor-taylor-wiles-primes`, and the supplier contracts spell each out as what the supplier "must provide" (lines 2537 and 2680). No roadmap states either, so an implementer of the sections that rest on them has no supplier section to cite. The repair is to state the tensor Taylor–Wiles prime selection of nt26 §4 as a new section at the end of GlobalGaloisDeformations Layer G7, and the inputs of th24 Theorem 6.11 as a new section at the end of Layer 0 of CompletedCohomologyAndLocalGlobalCompatibility, and to cite them; or to state either here if it is special to this roadmap, as §§9.5–9.6 do for the symmetric-power case. This is for a separate pull request.

## N01 — Untouched text: step (3) of the proof sketch of §11.6 still cites a layer by the title of the section its *Needs:* line now names

The sketch (line 932) cites "PotentialAutomorphyInfrastructurePartII Layer 8" with the title "Global lifts with prescribed local components (Schur form)", which is §8.14, the id the *Needs:* line of the same section now gives. The citation resolves and the description says that some citations by title still name their layer; `§8.14` there would make the sketch and the *Needs:* line agree.

## Previous findings

The previous report (at `279a23c`) had no findings. Its two small corrections:

- C01 — not repaired (untouched text, written again as C01): "GlobalGaloisDeformations §8.5 (gap:tensor-taylor-wiles-primes)" and "CompletedCohomologyAndLocalGlobalCompatibility §0.7 (gap:drinfeld-steinberg-detection)" stand as before.
- C02 — repaired: "compatibility (AutomorphicGaloisRepresentationsPartII §AG2.5.3, "Caraiani’s full away-prime compatibility")" in the sketch of §11.6, and `§AG2.5.3` in its *Needs:* line, the Dependencies of Layer 11 and the supplier contract.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §11.6 *Needs:*, PotentialAutomorphyInfrastructurePartII §§0.9, 1.1, 7.15 | title quoted at `279a23c` against the heading of each id | 0.9 "Soluble base change and descent of polarized automorphy"; 1.1 "Strong connection and component deformation problems"; 7.15 "Weak primitivity over a splitting coefficient field": equal | same sections |
| §11.6 *Needs:*, §§5.4, 5.5, 5.7, 5.8 | four titles quoted before against Layer 5's ten headings | 5.4 adequacy relaxed to `H¹(H, ad) = 0`; 5.5 ordinary lifting; 5.7 finiteness, relaxed-adequate; 5.8 characteristic-zero lifts: four of four, no other heading matches | same sections |
| §11.6 *Needs:*, §§8.7, 8.14, 8.16, 8.18 | four titles quoted before against Layer 8's headings | 8.7 locally Steinberg finiteness; 8.14 Schur-form lifts; 8.16 finiteness, auxiliary place; 8.18 lifting, auxiliary place: four of four | same sections |
| §8.16 as used in §11.6 (finiteness, applied twice) | added hypothesis; Check `q = 3`, `Φ = diag(1, 2)` over `𝔽_7` | supplier asks: no `l`-power quotient of `ρ̄(G_{F(ζ_l)})`; README: `H/[H,H]` of order dividing `(|k|−1)²`, prime to `p`. Eigenvalues `3·{1, 1, 2, 4} = 3, 3, 6, 5`, none `1` | covers use |
| §8.14 as used in step (3) | Krull dimension of the weight-0 ordinary quotient; `n = 1` | supplier: dimension `≥ 1 + [F⁺:ℚ]n(n−1)/2 − [F⁺:ℚ]n(n−1)/2 = 1` for Schur `r̄`, `ζ_p ∉ F₀`; `n = 1`: `1 + 0 − 0 = 1` | covers use |
| §8.18 as used in step (3) | hypotheses (4)–(9) on `ρ_x^{ss}` | supplier states them on `ρ̄^{ss}` and `(ρ|G_{F_{v₀}})^{ss}` for semisimple `ρ`; the sketch applies it to `ρ_x^{ss}` | covers use |
| §AG2.5.3 as cited in §11.6, Layer 11 Dependencies, contracts | heading against quoted title | "AG2.5.3 Caraiani’s full away-prime compatibility", the only section of AG2.5 with that title | repaired citation true |
| Headlines §§14.4–14.5 (unchanged) | elaborated again | two `declaration uses sorry` warnings, nothing else | consistent |

The rows of the previous review, of `279a23c`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.6 | PotentialAutomorphyInfrastructurePartII §0.9 | yes | yes | base change to `K_2` |
| §11.6 | PotentialAutomorphyInfrastructurePartII §1.1 | yes | yes | component deformation problems |
| §11.6 | PotentialAutomorphyInfrastructurePartII §§5.4, 5.5, 5.7, 5.8 | yes | yes | relaxed-adequate lifting and finiteness |
| §11.6 | PotentialAutomorphyInfrastructurePartII §7.15 | yes | yes | primitivity with the common splitting field |
| §11.6 | PotentialAutomorphyInfrastructurePartII §§8.7, 8.14, 8.16, 8.18 | yes | yes | hypotheses read, rows above |
| §11.6 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes | full Weil–Deligne comparison at `v ∤ ℓ`, CM field |
| §11.6 | ModularityAndLanglandsExtensions §§1.12, 1.15; PotentialModularityAndCompatibleSystems §9.2; OrdinaryAutomorphicFormsAndModularityLifting §2.11; LocalGaloisDeformationRings §2.26; ArithmeticGaloisRepresentations §§4.4, 7.9; AutomorphicFormsOnReductiveGroups §4.3; SmoothRepresentationsOfLocalGroups SR.5.2; Chebotarev Layer 10 | yes | yes | unchanged by the diff; resolved at this head by the citation check, none missing |

- Record: 6 layers at the merge base and at this head, same ids and titles; 0 headings and 0 Lean declarations removed or added.
- Changed passages: 4 in the README (sketch, *Needs:* line and Layer 11 Dependencies of §11.6's citations, and one supplier contract); `PROGRESS.md`, `STATUS.md` and `metadata.toml` changed through `main` (`core = true` is present and right for a `math.NT` roadmap).
- Cross-roadmap citations resolved: 12 changed ids (11 of PotentialAutomorphyInfrastructurePartII, 1 of AutomorphicGaloisRepresentationsPartII), each opened at this head; this pull request's change to PotentialAutomorphyInfrastructurePartII alters none of the eleven headings.
- Seeded sample: none of the sampled targets lies in the changed passages (§11.6 is not among them); none re-read. No source locator changed.
- Elaboration: `lake env lean` on `Suggested.lean`, `sorry` the only warning (two theorems). `Suggested.lean` unchanged since `279a23c`.
- Dependency check: `depcheck: 144 roadmaps, 761 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Automatic checks: all pass; 2 gaps inherited from `main` (C01).
- Changes outside the roadmap folders: only the pull request's own fingerprint-change record. Open pull requests: none drops a cited id; the one other open pull request changing this README merges cleanly. Pull request text: its general sentence on section citations, and that about a hundred citations by title still name their layer, both hold of this folder at this head (N01 is one of those).
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the change adds no object and only renames citations of sections PotentialAutomorphyInfrastructurePartII and AutomorphicGaloisRepresentationsPartII own; nothing shared.

Source independence: changed passages only; 4 changed passages compared with 0 sources, since they consist of section ids of other roadmaps and no source wording; none shared; largest share nt26; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Newton–Thorne's symmetric power functoriality for Hilbert modular forms (nt26, 2026) and for holomorphic newforms over ℚ (Newton–Thorne 2021, I and II), with Thorne's level raising (th24, 2024); §§13.3–13.4 are nt26 Lemmas 5.6–5.8. Rests on the README's summary and nt26 §5.

Scope: mainstream mathematics — number theory; headlines are Newton–Thorne, Publ. Math. IHÉS 134 (2021), 1–116 (Numdam record read) and part II; Ann. of Math. 203(1) (2026) and Thorne, Proc. LMS (2024), DOIs resolving to Project Euclid and the LMS. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record for this folder's sections: the fingerprint report could not be made, so they were not checked.
- The volume and pages of nt21b, nt26 and th24 beyond what their DOIs resolve to: the publisher pages were not read in full (one returned an error, two were followed only to the publisher's address).

## Source issues

- none

## For the human reviewers

- none
