# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 89ebcd2)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the false termwise bound in the proof of Lemma 4.5 (§9.5), is repaired by the pointwise argument, which I recomputed, and the four small corrections and the format note were all taken up without a new defect. This was an incremental re-review of the 100 lines changed since 00c9248. Two small corrections remain, both about the new §7.8, neither blocking; nothing is left for a human to decide.

## C01 — The proof sketch of §7.8 writes `Gal(K_S(l)/F)`, which is defined only when `F ⊆ K_S(l)`

§7.8 states the theorem for every Galois `F ⊆ K_S` that is `l`-`S_l`-closed, and its proof (line 1045) says "`Gal(K_S(l)/F)` is free pro-`l` by Neumann's theorem". For `F = K_{S_l}(l)`, the case §7.1 uses, this is right; for a general `F` (for instance `F = K_{S_l}`, which is `l`-`S_l`-closed and not inside `K_S(l)`) the group meant is the maximal pro-`l` quotient of `Gal(K_S/F)`, the Galois group over `F` of its maximal pro-`l` extension inside `K_S`. Neumann's theorem as ArithmeticGaloisDuality §R02.7.2 states it (with `𝓛 = F`, `𝓜 = K_S`) gives `H^i(Gal(K_S/F), ℤ/l) = 0` for `i ≥ 2` directly, so the sketch could cite that and name the quotient correctly.

## C02 — §7.8 says no roadmap states Riemann's existence theorem, without saying how it differs from StableSetsOfPrimes §4.1

The sentence "no roadmap on `main` does, so it is a target here" (lines 1049–1050) is true of this statement, but a reader who knows the suppliers finds a section called *Riemann's existence theorem* in StableSetsOfPrimes §4.1, a roadmap this one already consumes. That section is Ivanov's form: `T ⊇ S ⊇ R` with `S` sharply `p`-stable for `K_S^R/K`. The base set here is `S_l`, which is finite and so not stable; the two statements cover disjoint cases, and neither implies the other (the Check of StableSetsOfPrimes §4.1 names NSW Thm. 10.5.8 only for `S` of density one). One clause saying so would settle the ownership question for the next reader; it could also replace the words "on `main`", which date the sentence.

## Previous findings

- R01 — repaired: "Bound the rest for each `s > 1` before taking limits … contribute at most `n f(s) + (n − 1) g(s) = f(s) + (n − 1)(f(s) + g(s))`, and `f(s) + g(s) → 1/[K̃ : ℚ]`."
- C01 — repaired: "The conditions on complex places, the total imaginarity in Cor. 5.6, and the Galois condition on `K_{3−i}` are not used; that `K_i/ℚ` is Galois is used, for `N = K_i`."
- C02 — repaired: the docstring now names "the forms 9.3 and 9.6 of Theorem B", describes `(⋆_l)` by Frobenius elements in `Gal(K_∞K_{∞,0}/K)`, and says what the pin lacks beside `ZpExtension`.
- C03 — repaired: "### 7.8 Riemann's existence theorem", with its own `*Needs:*` and a Check; §7.1 needs §7.8 and no cycle arises. Two small points on the new section: C01, C02 above.
- C04 — repaired: §8.1 "*Needs:* §§0.1–0.4; … DecompositionGroupsOfNumberFields §2.2"; §8.2 "*Needs:* §§0.3, 6.1, 8.1; …".
- N01 — repaired: LocalFieldsRamification is no longer cited; §§0.3, 0.5 and 9.2 name `TauCeti.tameQuotientEquiv` instead.

## The pull request's text

Read against this head: the description names §7.8, the forms of §§9.3 and 9.6 with the reason the docstring now gives, and a supplier list without LocalFieldsRamification; the title, the two theorems, the layer bullets and the eleven declarations agree with the files. No remark.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| 9.5 Lemma 4.5 (proof) | `ℚ(i)`, `n = 2`, `A ⊆ C` with `δ_inf(A) = 0`, `δ_sup(A) = 1/2`; general `n` | pointwise `2f + g = f + (f+g)`, `f+g → 1/2`; lim sup `1/2 + 1/2`, plus `1 − 2/2 = 0`: bound `1`, lemma's right side `1 − 1/2 + (2·1/2)/2 = 1` | proof now true; `P_{S^s} ⊆ C` checked (all primes of degree one) | none |
| 9.5 Lemma 4.5, `δ_inf` | same `A` | lim inf: `0 + 1/2 + 0 = 1/2`; lemma: `1 − 1/2 + 0 = 1/2`; `δ_inf(S) = 1/2` | true, sharp | none |
| 7.8 Riemann's existence theorem | `S = S_l`; `F = K_S`; `F = K_{S_l}(l)` | `S = S_l`: index set empty, `Hom(Gal(K_{S_l}/F), A) = 0` as finite images give `l`-extensions; `F = K_S`: left `0`, right `0` since `(K_S)_𝔭 ⊇ L_𝔓(l)` for all finite `L` | consistent; NSW not opened | C01, C02 |
| 7.1 needs after the move | uses of R02.7.1 and class field theory in §7.1 | `⊕'` and the space of primes enter only through §7.8; local terms are tame inertia `ℤ_l(1)`, no reciprocity | `*Needs:*` line correct | none |
| 9.6 unused hypotheses | non-Galois cubic `K_i`; `N = K̃₁K̃₂` | cubic: `δ(T₀(K_i)) = 1/2`, `T₀ ∩ cs(K_i/ℚ) = ∅`; first case `N` Galois whatever `K_i` | sentence true | none |
| docstring on `(⋆_l)` | §7.5's (F), §7.6's `(⋆_l)` | (F): Frobenius at cofinite `T ⊆ S ∖ S_l` generate an open subgroup of `Gal(K_∞K_{∞,0}/K)`; `(⋆_l)`: (F) for every `K_∞` | agrees | none |

The rows for untouched statements stand as in the previous review, of `00c9248`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | ProfiniteProPGroups Layer 2 | yes | yes | unchanged citation; roadmap citation of the tame frame removed |
| 7.1 | ArithmeticGaloisDuality §§R02.3.1, R02.4.4, R02.7.2 | yes | yes | Neumann's theorem, local degrees, inflation |
| 7.1 | IntegralIwasawaTheory §§2.3, 2.4a, 2.6 | yes | yes | unchanged |
| 7.1 | PadicMeasuresIwasawaAlgebras §5.2 | yes | yes | unchanged |
| 7.8 | ArithmeticGaloisDuality §§R02.3.1, R02.7.1–R02.7.2 | yes | yes | §R02.7.1 spaces of primes [NSW Def. 10.1.8]; §R02.7.2 with `𝓛 = F`, `𝓜 = K_S` gives `H^i = 0`, `i ≥ 2` |
| 7.8 | ClassFieldTheory Layers 7 and 13 | yes | yes | headings read: local Artin map; class fields |
| 8.1 | ProfiniteProPGroups Layer 9 | yes | yes | unchanged |
| 8.1 | ClassFieldTheory §13.1 | yes | yes | unchanged |
| 8.1 | DecompositionGroupsOfNumberFields §2.2 | yes | yes | `dim H¹(G_κ, 𝔽_ℓ) = 1 + δ + [κ : ℚ_p]·[ℓ = p]`: `2 + [F : ℚ_2]` for `ℓ = p = 2` |
| 8.2 | DecompositionGroupsOfNumberFields §2.2 | yes | yes | same formula |
| 9.2 | ClassFieldTheory Layer 7 | yes | yes | unchanged |
| 9.5 | StableSetsOfPrimes §0.3 | yes | yes | arbitrary finite `L/K` with `S ⊆ cs(L/K)`: bounds of `S_L` are `[L : K]` times those of `S`; gives `δ(C(K)) = n/[K̃ : ℚ]` for `C = cs(K̃/ℚ) ⊆ cs(K/ℚ)` |
| 9.6 | StableSetsOfPrimes §0.3 | yes | yes | Galois case with `N/ℚ`: `δ_sup(T₀(N)) = [N : ℚ] δ_sup(T₀ ∩ cs(N/ℚ))` |

- Source locators: no locator is new in the changed passages; those of §7.8 (NSW Thm. 10.5.1, Cor. 10.5.4 and the remark after it) were in §7.1 before and remain unverifiable. Of the seeded sample, §§8.1, 8.2 and 9.5 fall in changed passages; their changed lines are `*Needs:*` lines and the proof of Lemma 4.5, whose locators (Shimizu 2022, Def. 4.4, Lemmas 4.5–4.6) were checked in the previous round and are unchanged.
- Library declarations opened at the pin: `TauCeti.tameQuotientEquiv` (`TauCeti/NumberTheory/LocalField/Tame/Presentation.lean`), `TauCeti.ZpExtension` (`TauCeti/FieldTheory/Galois/ZpExtension.lean`).
- Cross-roadmap citations resolved: the 13 rows above, on main; StableSetsOfPrimes §4.1 read for C02.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1169 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9e733795ea9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No change outside the two roadmap folders of the pull request.
- Elaboration: `Suggested.lean` gives six `sorry` warnings and nothing else; only its module docstring changed, so the signatures and the one-tactic probe stand as in the previous review.
- Duplication of §7.8: searched the roadmaps on main for NSW 10.5.1, 10.5.4 and "Riemann's existence theorem"; only StableSetsOfPrimes §4.1 (Ivanov's form for stable sets, C02). The search of the open heads returned no number-theoretic statement before the tool failed on one head.
- Filed text: none found.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida (main) and ArithmeticGaloisDuality (main, Layer R02.7); nothing shared. Riemann's existence theorem: StableSetsOfPrimes §4.1 owns the form for sharply `p`-stable `S`, this roadmap's §7.8 the form for `S ⊇ S_l` (C02).

Source independence: changed passages only: 4 passages (§7.8, the proof of Lemma 4.5, the sentence of §9.6, the docstring) compared with Shimizu 2022 as read in the previous round, none shared; NSW §10.5 could not be read, so §7.8 was not compared with it; largest share Shimizu 2022, as before; no layer added, removed or reordered.

Research link: Theorem B is Shimizu (2022), Thm. 5.1, Cor. 5.2, Thm. 5.8; Theorem A combines Ivanov (2017), Cor. 3.6, with Ivanov's (2016) stable sets; fullness is Chenevier–Clozel (2009), Thm. 5.1. It extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022); Ivanov, Mosc. Math. J. 17 (2017) and Manuscripta Math. 144 (2014); Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009). First two verified in Crossref in an earlier round, the others from Shimizu's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- [NSW] Thm. 10.5.1, Cor. 10.5.4 and the remark after it, cited by §7.8 (and the other NSW numbers, as in the previous review): the book's text was not available, so the claim that these allow infinite sets, and the statement for a general `l`-`S_l`-closed `F`, were not checked against it.
- The search of the open pull requests' heads for a second statement of §7.8 was incomplete: the roadmap search tool failed on one head.

## Source issues

- none

## For the human reviewers

- none
