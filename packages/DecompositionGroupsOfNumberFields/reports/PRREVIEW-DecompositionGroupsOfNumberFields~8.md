# Review of DecompositionGroupsOfNumberFields (pull request #6684 at 951e41b)
**Verdict:** accepted

**Summary.** Accepted: the six findings of the previous review are repaired, and each repair was recomputed (the relative Hasse principle now carries the hypothesis of §2.4, the finiteness of §2.3 is split at `ℓ = p`, the proof of §0.6 is now the completely-split-prime argument of its source, the Lean equivalence is stated in one universe). No finding remains. There are two small corrections, both on the new Check of §4.2, and one format note, none blocking. The humans are asked about the provenance paragraph, about NSW, which could not be read, and about a disagreement with LocalAnabelianGeometry on `Out(G_{ℚ_p})`.

## C01 — The Check of §4.2 states as a fact that NSW's construction "contains a mistake", on the strength of an unrefereed two-page note

The new sentence (line 598) reads "the construction of an outer automorphism of `G_{ℚ_p}` in NSW VII §5 contains a mistake [Ishii 2026]". I read the note (Ishii2026 lines 20–67): it argues that the automorphism `ψ` of `W/W³ ⋊ G` built from a central unit `ε ≠ 1` does not preserve the kernel of `W/W³ → V/V³`. The note is on its author's page and is not refereed, and NSW could not be opened to compare, so the roadmap would be asserting an error in a Springer monograph that nobody on this pull request has checked against the book. The Check needs only that it makes no claim for `κ = ℚ_p`. "[Ishii 2026] argues that the construction in NSW VII §5 does not work" says what is known.

## C02 — The existence of outer automorphisms for `κ/ℚ_p` quadratic rests on a locator that was not opened

The same Check now says outer automorphisms "exist for `p` odd and `κ/ℚ_p` quadratic [Hoshi–Nishio 2022, Lemma 2.4]". The article (Res. Number Theory 8 (2022), no. 3, Paper 56, venue read on its first author's publication list) is behind the publisher's wall and that list carries no copy, so the lemma number and its hypotheses were not checked. The claim carries no target. If the hypothesis of the lemma is wider or narrower than "quadratic" (even degree, abelian over `ℚ_p`), give it as the source does; a theorem number from the introduction would be easier for a reader to find than a lemma.

## N01 — One line of the module docstring of `Suggested.lean` is 105 characters

Line 22 ("Neukirch's recognition theorem with existence, uniqueness and finite index (3.2), the characterisation of") exceeds 100 characters; break it after "(3.2),".

## Questions for the author

- Does Hoshi–Nishio 2022, Lemma 2.4, state the existence of an outer automorphism under exactly "`p` odd, `[κ : ℚ_p] = 2`"? The text could not be read (C02).
- Saïdi–Tamagawa, Lemma 1.8, was read in arXiv v2 again. Is the lemma numbered 1.8 in the journal version as well?

## Previous findings

- R01 — repaired: "Therefore, for `ℓ` odd or `K` totally imaginary, §2.4 holds for `G(Ω/K)` and its decomposition groups" (§2.5, third bullet).
- R02 — repaired: "The groups `Hⁱ(H, 𝔽_ℓ)` are finite for `ℓ ≠ p`; for `ℓ = p` they are finite exactly when `(G_κ : H)` is finite, and then §2.2 computes them."
- R03 — repaired: "The fixed field `Z_P` of `G_P(Ω/k)` is the smallest intermediate field `K` such that `P.under K` is indecomposable in `Ω`."
- R04 — repaired: "there is exactly one prime over `p`, and `n_P(F) = (p − 1)·p^∞`".
- R05 — repaired: the sketch of §0.6 now takes the fixed field `E₀` of `ρ`, descends a finite cyclic `E₁/E₀` to number fields `N₁/N₀` and uses a completely split prime; it agrees with Saïdi–Tamagawa, Lemma 1.8.
- R06 — repaired: `(F : Type u)` and `∀ (E : Type u)`, with `universe u`; the elaborated type has both in one universe.
- C01 — repaired: "`M = Ω_P(α)` of `Ω_P` is contained in `Ω_P · M₀` … `Gal(M/Ω_P)` is a quotient of `Gal(Ω_P · M₀/Ω_P)`, a subgroup of `Gal(M₀/ℚ_p)`".
- C02 — repaired: the Check of §3.1 names a `p`-Sylow subgroup `S` of `G_κ`, `κ = ℚ_p(μ_p)`, with `dim H¹(S, 𝔽_p) ≥ p + 1`.
- C03 — repaired: §3.2 cites "[NSW 12.1.9; Neukirch 1969, Thm. 1; Neukirch 1977, Lemma 3.]".
- C04 — repaired: the scope owns "the trivial centre of `G(Ω/k)` for solvably closed `Ω`", and §1.3 names AnabelianGeometryAndNonabelianChabauty §3.9 for `Ω = k̄`.
- C05 — repaired: `isSolvablyClosed_of_isAlgClosed` is proved in place and its docstring calls it a sanity check.
- C06 — repaired: the conjunct `(H.subgroupOf (MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1)).FiniteIndex` is in `existsUnique_le_stabilizer`.
- C07 — repaired: "of degree `(G_P : W)`, hence of degree `(G_P : W) · n_P(k)` over `ℚ_p`".
- C08 — repaired: the description says "`check_sections.py --base main` on the new README".
- N01 — repaired: "*Needs:* §§0.3, 0.5, 1.1, 3.2; LocalAnabelianGeometry §2.1."
- N02 — repaired: "the solvable closure, proposed name `solvableClosure F E : IntermediateField F E`".
- The question on `Out(G_{ℚ_p})` — answered by a change of the Check of §4.2; the new text is the subject of C01 and C02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 Check, `ℚ(μ_{p^∞})` at `p` | `p = 2, 3, 5` | `[ℚ_p(μ_{p^n}) : ℚ_p] = (p−1)p^{n−1}`: `2^∞`, `2·3^∞`, `4·5^∞` | equals `(p − 1)·p^∞` | none |
| 0.3 decomposition field | `K = Ω`, `K = k`, `K = Z_P` | indecomposable iff `G(Ω/K) ≤ G_P`, iff `K ⊇ Z_P`; `Z_P` least | "smallest" true | none |
| 0.5 proof, `M ⊆ Ω_P·M₀` | `M = Ω_P(α)`, `M₀` Galois closure of `ℚ_p(α)` | `Gal(Ω_P M₀/Ω_P) → Gal(M₀/ℚ_p)` injective by restriction; quotient of a solvable group solvable | true | none |
| 0.6 proof | `ρ` of infinite order; `E₁ = E₀`; `ℚ(i)`, conjugation | orbits finite, so `E/E₀` Galois, group procyclic, every `E₁/E₀` cyclic; split prime: regular and trivial action forces `|G(N₁/N₀)| = 1`; `(2±i)` exchanged | proves the statement; agrees with S–T Lemma 1.8 (SaidiTamagawa2022 lines 503–519) | none |
| 1.3 case `Ω = k̄` | number field `k` | AnabelianGeometryAndNonabelianChabauty §3.9 states trivial centre for sub-`p`-adic fields, number fields included | attribution true | none |
| 2.3 finiteness | `ℓ ≠ p`; `ℓ = p`, index finite; `ℓ = p = 3`, unramified `ℤ_2`-extension of `ℚ_3` | `dim H¹(G_{K_j}, 𝔽_ℓ) ≤ 2`, `dim H² ≤ 1`, so colimits finite; finite level by §2.2; `2^j + 1 → ∞` with injective transitions | both halves true | none |
| 2.5 third bullet | `ℓ = 2`, `K = ℚ(√2)`; `ℓ` odd; `K` totally imaginary | `(−1,−1)` in the kernel, now excluded; no real term for `ℓ` odd; no real place | true with the hypothesis | none |
| 3.1 Check | `κ = ℚ_p(μ_p)`, `S` a `p`-Sylow | `dim H¹(G_κ, 𝔽_p) = 1 + (p−1) + 1 = p + 1`; restriction to `S` injective, index prime to `p` | `dim H¹(S) ≥ p + 1 ≥ 3`, true | none |
| 3.2 step 4 | `W = G_P`; `W` of index `m` | degree `m` over `k_v`, `m·n_P(k)` over `ℚ_p`; `dim H¹ ≥ 1 + m·n_P(k)` | true | none |
| 4.2 second Check | `κ = ℚ_p`; `κ/ℚ_p` quadratic | no claim for `ℚ_p`; quadratic case rests on an unread locator | not verifiable; wording about NSW | C01, C02 |
| Lean `isSolvablyClosed_iff_forall_finrank_ne_prime` | `F` solvably closed with `E` of prime degree `ℓ`; `F` not solvably closed | `Gal = ℤ/ℓ` solvable, minimal polynomial would split: contradiction; splitting field has a normal subgroup of prime index, its fixed field lives in `Type u` | true in one universe | none |
| Lean `isSolvablyClosed_of_isAlgClosed` | the term | `fun p _ _ => IsAlgClosed.splits p` elaborates; no `sorry` | proved sanity check | none |
| Lean `existsUnique_le_stabilizer` | `H = G_P`; `H` open of index `2` in `G_P` | `subgroupOf` index `1`; `2`; uniqueness unaffected since the first conjunct alone fixes `P` | agrees with §3.2 | none |

The rows for the statements the change does not touch stand as in the previous review, of `c179cfe`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 0.3 | ArithmeticGaloisRepresentations §2.1 (*Absolute-value places*) | yes, main | yes | places, restriction, stabiliser, transitivity |
| 0.5 | ArithmeticGaloisRepresentations §2.1 (*Global closure in the local closure*) | yes, main | yes | compositum `F_v · ι(F̄)` |
| 0.6 | Chebotarev Layer 10 | yes, main (under `Completed/`) | yes | `NumberField.Chebotarev.infinite_frobeniusPrimeSet` at the pin; the trivial class gives split primes |
| 1.3 | AnabelianGeometryAndNonabelianChabauty §3.9 | yes, main | yes | trivial centre for sub-`p`-adic fields; prose, not a supplier |
| 2.3 | ProfiniteProPGroups Layers 1, 2 and 6 | yes, main (under `Completed/`) | yes | supernatural index, Sylow subgroups, `cd` of pro-`p` groups |
| 2.3 | ProfiniteCohomology Layer 11 | yes, main | yes | `cd_ℓ` |
| 2.5 | ArithmeticGaloisDuality §R02.2.2 | yes, main | yes | low-degree sequence |
| 2.5 | ProfiniteCohomology Layer 5 | yes, main | yes | inflation |
| 3.1 | ProfiniteProPGroups Layer 3 | yes, main (under `Completed/`) | yes | pro-`p` groups, Frattini quotient and generation |
| 3.1 | LocalFieldsRamification | yes, main (under `Completed/`) | yes | tame frame; `TauCeti.isProP_wildInertiaSubgroup`, `TauCeti.tameQuotientEquiv` |
| 3.1 | ProfiniteCohomology Layer 5 | yes, main | yes | inflation and restriction |
| 3.2, 3.4 | LocalAnabelianGeometry §2.1 | yes, main | yes | numerical invariants: degree from `G^ab` |
| 4.2 | LocalGaloisGroups Layer 0 | yes, main (under `Completed/`) | yes | `TauCeti.localCyclotomicCharacter`, declared at the pin |
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, main | yes | as in the previous review |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, main | yes | as in the previous review |
| 4.2 | LocalFieldsRamification | yes, main (under `Completed/`) | yes | `TauCeti.IsArithFrobeniusLift` |

- Source locators checked against the text: 2 (Saïdi–Tamagawa Lemma 1.8 with its proof, arXiv v2; Ishii's note, whole); 1 not readable (Hoshi–Nishio Lemma 2.4).
- Library declarations opened at the pin: `AbsoluteValue.Place.exists_under_eq` (`TauCeti/NumberTheory/NumberField/PlacesOver/ValuationSubring.lean`: for `L` algebraic over `ℚ`, every place of `K` is the restriction of one of `L`, as §0.6 uses), `Chebotarev.infinite_frobeniusPrimeSet` (in use at the pin).
- Cross-roadmap citations resolved: 16 rows above, on main (f08197e).
- Dependency check: `depcheck: 44 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems, 1 proved, 1 definition). Elaborated types of the three changed declarations compared with the README: no binder lost, `F` and `E` in one universe.
- Files outside the folder: none. Pull request text against this head: no sentence contradicted; the stale sentence of the previous C08 is gone, and the list of sources read names the two new ones.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII and AnabelianGeometryAndNonabelianChabauty on main, and the open roadmaps NeukirchUchida and StableSetsOfPrimes; the trivial centre of `G_k` for a number field is AnabelianGeometryAndNonabelianChabauty §3.9's, and this head says so in §1.3 and in its scope; nothing else shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 3 passages compared with 2 sources (Saïdi–Tamagawa arXiv v2, Ishii's note), none shared (the proof of §0.6 has the source's argument in other notation and words); largest share NSW, 16 of 32 locators, text and contents not readable; no layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), the input of the global theorem (the open roadmap NeukirchUchida) and of its m-step solvable form (Saïdi–Tamagawa 2022, read as arXiv v2); rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4 (the Check of §4.2): the publisher's page is behind a wall and the first author's publication list links only to it; no legal copy was read.
- NSW VII §5 and the other NSW locators: no legal copy could be read, as in the previous review; so the claim of Ishii's note about the construction after (7.5.15) was not compared with the book.
- Saïdi–Tamagawa 2022, journal version: read as arXiv:1909.08829v2 only.
- Jarden–Ritter 1979, Uchida 1977 and the repository `adamtopaz/NeukirchUchida`: not opened.

## Source issues

- none

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators (16 of 32) and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- The References now list an unrefereed note on its author's page ([Ishii 2026]), cited in a Check of §4.2 for a mistake in NSW VII §5. LocalAnabelianGeometry on main (its line 858) cites the same passage of NSW for `Out(G_{ℚ_p}) ≠ 1`.
