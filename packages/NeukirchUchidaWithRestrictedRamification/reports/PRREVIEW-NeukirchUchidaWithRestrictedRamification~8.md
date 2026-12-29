# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 0ec7b52)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the review of 89ebcd2 (this head only merges main, where the supplier of §6.1 now is), and the pull request's title and description, read sentence by sentence against this head, agree with it. This was an incremental re-review of 0 changed lines. The two small corrections of the previous review, both about §7.8, are carried unchanged and do not block; there is no format note and nothing is left for a human to decide.

## C01 — The proof sketch of §7.8 writes `Gal(K_S(l)/F)`, which is defined only when `F ⊆ K_S(l)`

§7.8 states the theorem for every Galois `F ⊆ K_S` that is `l`-`S_l`-closed, and its proof (line 1045) says "`Gal(K_S(l)/F)` is free pro-`l` by Neumann's theorem". For `F = K_{S_l}(l)`, the case §7.1 uses, this is right. For a general `F` it is not defined: `F = K_{S_l}` is `l`-`S_l`-closed, and for `K = ℚ`, `l = 3` it contains `ℚ(μ_3)`, of degree `2`, which is not in `ℚ_S(3)`. The group meant is the maximal pro-`l` quotient of `Gal(K_S/F)`. Neumann's theorem as ArithmeticGaloisDuality §R02.7.2 states it (with `𝓛 = F`, `𝓜 = K_S`) gives `H^i(Gal(K_S/F), ℤ/l) = 0` for `i ≥ 2` directly, so the sketch could cite that and name the quotient correctly.

## C02 — §7.8 says no roadmap states Riemann's existence theorem, without saying how it differs from StableSetsOfPrimes §4.1

The sentence "no roadmap on `main` does, so it is a target here" (lines 1049–1050) is true of this statement, but a reader who knows the suppliers finds a section called *Riemann's existence theorem* in StableSetsOfPrimes §4.1, which this roadmap already consumes. That section is Ivanov's form: `T ⊇ S ⊇ R` with `R` finite and `S` sharply `p`-stable. The base set here is `S_l`, which is finite and so not stable; neither statement implies the other. One clause saying so would settle the ownership question for the next reader; it could also replace the words "on `main`", which date the sentence.

## Previous findings

The previous report (of 89ebcd2) had no finding. Its two small corrections:

- C01 — not repaired: "Proof, as in [NSW, §10.5]: `Gal(K_S(l)/F)` is free pro-`l` by Neumann's theorem" (line 1045, unchanged); carried as C01 above.
- C02 — not repaired: "which does not state it; no roadmap on `main` does, so it is a target here" (lines 1049–1050, unchanged); carried as C02 above.

## The pull request's text

Read against this head, sentence by sentence; no remark.

- Opening sentence: the supplier SelfDualAutomorphicRepresentationsWithPrescribedRamification is on main with its §7.5 ("Full local Galois groups"), the head contains main, and the pull request changes nothing outside this roadmap's folder (the diff against the merge base outside the folder is empty).
- Title, Theorems A and B: they are the Summary's statements, with the same hypotheses; "adds the roadmap" is right (the folder is not on main; 1815 lines, three files).
- Layer bullets: every source number the description names was found in the layer it is attributed to (Layers 0–9, including §7.8 and §9.6).
- `Suggested.lean`: eleven declarations, six `sorry` warnings and no other message; the forms of §§9.3, 9.5 and 9.6 are named as not stated in the module docstring with the reasons the description gives.
- Dependencies: each listed section is cited on a `*Needs:*` line or in a Check of the README (StableSetsOfPrimes §§0.1, 0.3, 1.3–1.5, 3.1, 3.6–3.8, 4.3; DecompositionGroupsOfNumberFields §§0.3–0.4, 1.2, 2.1–2.3, 3.1, 4.1–4.2; and the others as listed); none is missing from the list except NeukirchUchida §3.4, which the Layer 5 bullet names as a comparison.
- Out of scope, deviations, sources read and not read: they agree with `## Scope and ownership`, the Conventions, `## Provenance` and `## References`.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| 7.8 Riemann's existence theorem (C01, C02) | `K = ℚ`, `l = 3`, `F = K_{S_l}`; `S = S_l` | `F` is `l`-`S_l`-closed; `ℚ(μ_3) ⊆ F`, degree `2`, not in `ℚ_S(3)`, so `Gal(K_S(l)/F)` undefined; `S = S_l`: index set empty, both sides `0` | statement consistent; sketch's group misnamed | C01, C02 |
| 6.1 Fullness above `P_S` (the description's "#9949 §7.5 supplies") | `S = {p}`; `S = {2, 3}`; `#P_S ≥ 2` | supplier §7.5 asks `ℓ ∈ S`, `ℓ ≠ p`, any `S`; `S = {p}` excluded by its Check; §6.1 takes `ℓ ∈ P_S ∖ {p}`, needs `#P_S ≥ 2` | hypotheses cover the use | none |
| Theorem A as the description states it | `S = ∅`, `M = K`; `S` all primes | `cs(K/K)` = all primes, density `1`, not `⊂~ ∅`: excluded, as needed since `G_{ℚ,∅} = G_{ℚ(√5),∅} = 1`; all primes: hypothesis holds, Neukirch–Uchida | agrees with README §5.1 | none |
| Theorem B as the description states it | `S_i = ∅`; `S_i` all primes | `P_∅ = ∅`, intersection empty: excluded; all primes: `δ_sup + δ_inf = 2 > 2 − 1/[K̃₁K̃₂ : ℚ]` | agrees with README §§9.4–9.5 | none |

The rows for untouched statements stand as in the previous review, of `89ebcd2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5 | yes, on main | yes | `decompositionGroup ℚ Q ⊓ Gal(ℚ̄/ℚ_S) = ⊥` for `Q` above `p`, `S ∋ ℓ ≠ p`, `S` finite or not; no section changed, row given because the description rests on it |

- Source locators: none new; no passage of the folder changed, so the seeded sample falls in no changed passage. Locators stand as checked in the earlier rounds.
- Library declarations opened at the pin: none new; the header's eight imports resolve (the file elaborates).
- Cross-roadmap citations resolved: SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5 and StableSetsOfPrimes §4.1 read on main; every roadmap named on a `*Needs:*` line exists on main (Chebotarev, LocalGaloisGroups and ProfiniteProPGroups among the completed roadmaps); no citation unresolved.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1153 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c61087218fd3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Supplier-gap check: passed.
- Elaboration: `Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged, so the signatures and the one-tactic probe stand as in the earlier reviews.
- Fingerprints: no unit of the folder changes fingerprint; `metadata.toml` has `topic = "math.NT"`, `core = true`.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id; the open revision of the supplier keeps §7.5.
- Filed text: none found.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida (main) and SelfDualAutomorphicRepresentationsWithPrescribedRamification (main, §7.5); nothing shared. Riemann's existence theorem: StableSetsOfPrimes §4.1 owns the form for sharply `p`-stable `S`, this roadmap's §7.8 the form for `S ⊇ S_l` (C02).

Source independence: changed passages only: 0 passages changed, so none compared; largest share Shimizu 2022, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Theorem B is Shimizu (2022), Thm. 5.1, Cor. 5.2, Thm. 5.8; Theorem A combines Ivanov (2017), Cor. 3.6, with Ivanov's (2016) stable sets; fullness is Chenevier–Clozel (2009), Thm. 5.1. It extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022); Ivanov, Mosc. Math. J. 17 (2017) and Manuscripta Math. 144 (2014); Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009). First two verified in Crossref in an earlier round, the others from Shimizu's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- [NSW] Thm. 10.5.1, Cor. 10.5.4 and the remark after it, cited by §7.8 (and the other NSW numbers, as in the earlier reviews): the book's text was not available, so the claim that these allow infinite sets, and the statement for a general `l`-`S_l`-closed `F`, were not checked against it.

## Source issues

- none

## For the human reviewers

- none
