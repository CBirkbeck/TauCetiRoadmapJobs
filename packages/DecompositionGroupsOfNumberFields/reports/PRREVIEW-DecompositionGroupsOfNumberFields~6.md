# Review of DecompositionGroupsOfNumberFields (pull request #6839 at 92d87a8)
**Verdict:** needs changes

**Summary.** Changes are needed: the folder has not changed since the previous review, so its six findings (all P2, each repaired by a clause or a sentence) stand as they were. The relative Hasse principle of §2.5 fails for `ℓ = 2` over a field with two real places; §2.3 claims a finiteness that fails for `ℓ = p`; three sentences beside the results are false (§0.3, a Check of §0.2, the proof sketch of §0.6); one statement of `Suggested.lean` is false for a field in a large universe. There are eight small corrections (two new: the Check of §4.2 now disagrees with the other roadmap of this pull request, and one sentence of the description is out of date) and two format notes, none blocking; the questions for the humans are unchanged.

## R01 (P2) — The third bullet of §2.5 asserts injectivity for every prime `ℓ`, and it fails for `ℓ = 2` when `K` has two real places

§2.5 opens with "`ℓ` any prime" (line 442) and concludes (line 449) that "§2.4 holds for `G(Ω/K)` and its decomposition groups", that is, `H²(G(Ω/K), μ_ℓ) → ∏_P H²(G_P(Ω/K), μ_ℓ)` is injective. The second bullet identifies the left side with `H²(G_K, μ_ℓ) = Br(K)[ℓ]` and the local terms with those of `K̄/K`, so the map is the localisation of `Br(K)[ℓ]` at the finite primes. For `Ω = ℚ̄`, `K = ℚ(√2)`, `ℓ = 2`, the class of `(−1, −1)` has invariant `1/2` at both real places and `0` at every prime (over `ℚ` it is ramified at `2` and `∞` only; at the prime over `2` the local degree is `2`, so `2 · 1/2 = 0`): a nonzero element of the kernel. This is the roadmap's own Check of §2.4, which carries the hypothesis "`ℓ` odd or `L` totally imaginary"; §2.5 drops it, and an implementer following it would be asked to prove a false statement.

"Any prime" is needed only for the first bullet, where the field is `Ω`, which is totally imaginary. The smallest change: in the third bullet write "for `ℓ` odd or `K` totally imaginary, §2.4 holds …". Surjectivity onto finitely many primes holds for every `ℓ` and can be kept so. §3.2 uses §2.5 with an odd `ℓ` only, so nothing downstream changes.

## R02 (P2) — §2.3 says the groups `Hⁱ(H, 𝔽_ℓ)` are finite whenever `ℓ^∞ ∤ (G_κ : H)`; for `ℓ = p` this fails at infinite index

The second bullet of §2.3 (line 394) reads "The groups `Hⁱ(H, 𝔽_ℓ)` are finite", under the sole hypothesis `ℓ^∞ ∤ (G_κ : H)`. Take `κ = ℚ_3`, `ℓ = p = 3`, and `H = G_K` for `K` the unramified `ℤ_2`-extension of `ℚ_3`, the union of the unramified `K_j` of degree `2^j`. The index is `2^∞`, so `3^∞` does not divide it. By the formula of §2.2, `dim H¹(G_{K_j}, 𝔽_3) = 2^j + 1` (`μ_3 ⊄ K_j`, as `ℚ_3(μ_3)` is ramified), and each restriction `H¹(G_{K_j}) → H¹(G_{K_{j+1}})` is injective because the degree `2` is prime to `3` (the third bullet of §2.3). By §2.1, `H¹(H, 𝔽_3)` is the union: infinite-dimensional.

The smallest change: "The groups `Hⁱ(H, 𝔽_ℓ)` are finite for `ℓ ≠ p`; for `ℓ = p` they are finite exactly when `(G_κ : H)` is finite, and then §2.2 computes them." Step 4 of §3.2 takes its finiteness from §2.2 through `H ≃ₜ* G_κ`, so it is unaffected.

## R03 (P2) — The decomposition field is the smallest, not the largest, intermediate field over which `P` is alone above its restriction

§0.3 (line 165): "The fixed field `Z_P` of `G_P(Ω/k)` is the largest intermediate field in which `P.under Z_P` is indecomposable in `Ω`." By the next sentence of the same bullet, `P.under K` is indecomposable in `Ω` exactly when `G(Ω/K) ≤ G_P(Ω/k)`, that is, when `K ⊇ Z_P`. So the fields with the property are those containing `Z_P`: `K = Ω` always has it, `K = k` usually does not. `Z_P` is the smallest of them. Write "the smallest intermediate field `K` such that `P.under K` is indecomposable in `Ω`".

## R04 (P2) — The Check of §0.2 gives `n_P(ℚ(μ_{p^∞})) = p^∞`; the local degree is `(p − 1)·p^∞`

At the prime over `p`, `ℚ_p(μ_{p^n})/ℚ_p` is totally ramified of degree `(p − 1)p^{n−1}`, so the supernatural local degree is `(p − 1)·p^∞`: `2 · 3^∞` for `p = 3`, `4 · 5^∞` for `p = 5`. The value `p^∞` (line 150) is right only for `p = 2`. A reader testing a definition of `n_P` against this Check would reject a correct one. Write `(p − 1)·p^∞`. The second half of the Check is right.

## R05 (P2) — The proof sketch of §0.6 does not prove the statement: a prime is fixed, not moved, by its own Frobenius, and no reduction to a Galois `N/ℚ` is available

The sketch (lines 260–263) reduces to "an automorphism `ρ = τ'⁻¹τ` of a finite Galois `N/ℚ` fixing every prime of `N`", then takes primes "whose Frobenius is a given nontrivial element, and such a prime is moved by it". Two steps fail. `E` is any algebraic extension of `ℚ`, so `ρ ∈ Aut(E)` need not preserve a finite Galois `N/ℚ`. And if the Frobenius at `𝔓` is `g`, the decomposition group is `⟨g⟩`: `g` fixes `𝔓`, and `ρ` moves `𝔓` only when `ρ ∉ ⟨g⟩`, which a nontrivial `g` does not ensure. The statement itself is true (Saïdi–Tamagawa, Lemma 1.8, whose proof uses completely split primes).

A sketch that works with the cited input: if `ρ(x) ≠ x`, let `N` be the Galois closure of `ℚ(x, ρx)` and `ℓ` a prime that splits completely in `N` (Chebotarev for the trivial class). The primes of `ℚ(x)` over `ℓ` then correspond to the embeddings `ℚ(x) → N`, so for a prime `𝔓` of `N` the restrictions of `𝔓` along the inclusion and along `ρ` are different primes of `ℚ(x)`, and any prime of `E` above `𝔓 ∩ ℚ(x, ρx)` is moved by `ρ`.

## R06 (P2) — `isSolvablyClosed_iff_forall_finrank_ne_prime` quantifies over `E : Type` while `F : Type*`, and is false for a field too large for `Type`

The right side ranges over extensions `E` in universe `0`; `F` is in an arbitrary universe. For `F : Type 1` admitting no injection into a type of universe `0` (the fraction field of `MvPolynomial Type ℚ`), no `E : Type` carries an `F`-algebra structure, so the right side holds vacuously, while `F` is not solvably closed (`X² − 2` is separable with solvable group and has no root). Elaborated again on a copy of the file at this head: from `∀ (E : Type) [Field E], IsEmpty (F →+* E)` the right side follows by `algebraMap F E`.

The repair is one universe variable: `(F : Type u)` and `(E : Type u)`; a finite extension of `F` has a model in the universe of `F`. That form elaborates at the pins.

## C01 — In §0.5, a finite Galois `M/Ω_P` is contained in, not equal to, `Ω_P · M₀`, and its group is a quotient of a subgroup of `Gal(M₀/ℚ_p)`

Lines 230–232 say `M` "is `Ω_P · M₀` for a finite Galois `M₀/ℚ_p`", "so `Gal(M/Ω_P)` embeds in `Gal(M₀/ℚ_p)`". With `M = Ω_P(α)` and `M₀` the Galois closure of `ℚ_p(α)`, one has `M ⊆ Ω_P · M₀`, and `Gal(M/Ω_P)` is a quotient of `Gal(Ω_P M₀/Ω_P) ≤ Gal(M₀/ℚ_p)`. Solvability, which is all the argument uses, follows the same way; "is contained in" and "is a quotient of a subgroup of" make the two sentences true.

## C02 — The witness in the Check of §3.1 is a quotient of `G_κ`, while §3.1 is about closed subgroups

"`G_{ℚ_p(μ_p)}(p)` is a Demuškin group of rank `p + 1`" (line 469) names the maximal pro-`p` quotient. The failing object is a `p`-Sylow subgroup `S` of `G_κ`, `κ = ℚ_p(μ_p)`: restriction `H¹(G_κ, 𝔽_p) → H¹(S, 𝔽_p)` is injective (§2.3), so `dim H¹(S, 𝔽_p) ≥ p + 1 ≥ 3`. Naming `S` makes the Check test the statement.

## C03 — §3.2 cites Neukirch 1969, Satz 8, which is the cohomological characterisation that the scope section excludes

"Scope and ownership" says the characterisation of Satz 8 "is not here" (line 650). What §3.2 uses from that paper is Theorem 1, (i)⇔(ii), as §3.4 already cites. Dropping "Satz 8 and" from the locator of §3.2 (line 477) is enough.

## C04 — The scope section lists the trivial centre of `G_k` as owned here, and under "It does not own" gives the number-field case to AnabelianGeometryAndNonabelianChabauty §3.9

The owned list has "the trivial centre of `G(Ω/k)` and of `G_k` for a number field `k`"; the list below it gives the sub-`p`-adic case, "number fields included", to the other roadmap. It would be enough to own "the trivial centre of `G(Ω/k)` for solvably closed `Ω`" and to say in §1.3 that the case `Ω = k̄` is also AnabelianGeometryAndNonabelianChabauty §3.9, obtained here by another proof.

## C05 — `isSolvablyClosed_of_isAlgClosed` holds by unfolding the definition

On a copy of the file it closes with `fun p _ _ => IsAlgClosed.splits p`, so as a target it asks an implementer for nothing. If it is kept as a sanity check that the definition admits algebraically closed fields, its docstring could say so; the first Check of §0.1 already records the fact.

## C06 — `existsUnique_le_stabilizer` leaves out the finite index, which the Summary gives as part of Neukirch's theorem and which is statable at the pins

§3.2 states that `(G_P(Ω/k) : H)` is finite; the Lean statement has existence, uniqueness and the residue characteristic only. The conjunct `(H.subgroupOf (MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1)).FiniteIndex` uses only what the file imports. The degree formula needs the local degree of §0.2 and is rightly left to the README.

## C07 — The second Check of §4.2 asserts `Out(G_{ℚ_p}) ≠ 1` from NSW VII §5, and the other roadmap of this pull request now says that construction contains a mistake

Line 586: "outer automorphisms, which exist (`Out(G_{ℚ_p}) ≠ 1`, NSW VII §5)". Since the previous review, the Check of NeukirchUchida §3.3 was rewritten: for `k = ℚ_p` it "makes no claim", because the construction of NSW VII §5, p. 422, "contains a mistake [Ishii 2026]", and it cites Hoshi–Nishio 2022, Lemma 2.4, for `p` odd and `k/ℚ_p` quadratic instead. The two folders of one pull request now disagree on whether NSW VII §5 supports the claim. I did not read Hoshi–Nishio or NSW, so I do not say the claim is false; the citation is what no longer holds. The Check carries no target: "the content is for outer automorphisms, which exist for `p` odd and `κ/ℚ_p` quadratic [Hoshi–Nishio 2022, Lemma 2.4]", with that reference added, would agree with the other folder.

## C08 — The description says the stacked branch contributes "its two commits" and that "the commit for this PR is the last one"; at this head neither holds

This folder now arrives through three commits and a merge commit, and the pull request's own work is two commits (the roadmap and "attributions checked against the sources"). The sentence would be right as: "until the supplier's pull request merges, the diff also shows its commits, which change only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`". The rest of the description agrees with the head: the sections it names from this roadmap (§§0.1, 0.6, 1.3, 4.1, 4.3) are the ones NeukirchUchida cites and all exist.

## N01 — The `*Needs:*` line of §3.4 omits what its statement uses

§3.4 lists §§0.3 and 3.2; the converse direction uses §0.5, the uniqueness of `𝔭` uses §1.1, and "the index of the open subgroup is `n_𝔭(K)`" uses LocalAnabelianGeometry §2.1.

## N02 — `solvableClosure F E` is in code font and declared nowhere

§0.1 (line 112) writes `solvableClosure F E : IntermediateField F E`; neither `Suggested.lean` nor the pinned libraries declare it. Say that it is a proposed name.

## Questions for the author

- Saïdi–Tamagawa, Lemma 1.8, was read in arXiv v2 by the previous review. Is the lemma numbered 1.8 in the journal version as well?

## Previous findings

- R01 — not repaired: line 442 "and `ℓ` any prime", line 449 "Therefore §2.4 holds for `G(Ω/K)` and its decomposition groups". Written again as R01.
- R02 — not repaired: line 394 "The groups `Hⁱ(H, 𝔽_ℓ)` are finite, and if moreover `(G_κ : H)` is finite, §2.2 computes them." Written again as R02.
- R03 — not repaired: line 165 "The fixed field `Z_P` of `G_P(Ω/k)` is the largest intermediate field in which `P.under Z_P` is indecomposable in `Ω`." Written again as R03.
- R04 — not repaired: line 150 "there is exactly one prime over `p`, and `n_P(F) = p^∞`". Written again as R04.
- R05 — not repaired: lines 260–262 "reduce to an automorphism `ρ = τ'⁻¹τ` of a finite Galois `N/ℚ` fixing every prime of `N` … such a prime is moved by it". Written again as R05.
- R06 — not repaired: `(F : Type*) … ∀ (E : Type) [Field E] [Algebra F E] [FiniteDimensional F E] [IsGalois F E]` in `Suggested.lean`. Written again as R06.

The previous small corrections C01–C06 and format notes N01–N02 are likewise unchanged and are written again under the same numbers. The previous question about `Out(G_{ℚ_p})` is now C07.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.5 relative Hasse principle | `Ω = ℚ̄`, `K = ℚ(√2)`, `ℓ = 2`, class `(−1,−1)` | invariants `1/2, 1/2` at the real places; at the prime over `2`: `2 · 1/2 = 0`; `0` elsewhere | nonzero kernel element; false without "`ℓ` odd or `K` totally imaginary" | R01 |
| 2.3 finiteness | `κ = ℚ_3`, `ℓ = 3`, `K = ⋃ K_j` unramified of degree `2^j` | index `2^∞`; `dim H¹(G_{K_j}, 𝔽_3) = 2^j + 1 + 0`; transitions injective (degree `2`) | `H¹(H, 𝔽_3)` infinite | R02 |
| 0.3 decomposition field | `K = Ω`, `K = k`, `K ⊇ Z_P` | indecomposable iff `G(Ω/K) ≤ G_P`, iff `K ⊇ Z_P`; `Ω` has it, `k` usually not | `Z_P` is the smallest | R03 |
| 0.2 Check, `ℚ(μ_{p^∞})` at `p` | `p = 2, 3, 5` | `[ℚ_p(μ_{p^n}) : ℚ_p] = (p−1)p^{n−1}`: `2^∞`, `2·3^∞`, `4·5^∞` | `p^∞` right for `p = 2` only | R04 |
| 0.6 proof sketch | `ρ = g` the Frobenius at `𝔓`; `ℓ` split completely in `N` | `g ∈ ⟨g⟩ = D_𝔓`, so `g𝔓 = 𝔓`; split `ℓ`: embeddings `id ≠ ρ` of `ℚ(x)` give different primes | statement true, sketch fails | R05 |
| Lean `isSolvablyClosed_iff_forall_finrank_ne_prime` | `F = Frac(MvPolynomial Type ℚ) : Type 1` | no `F →+* E` for `E : Type`: right side vacuous (elaborated); left false (`X² − 2`) | false as stated; `Type u` form elaborates | R06 |
| Lean `isSolvablyClosed_of_isAlgClosed` | one term | `fun p _ _ => IsAlgClosed.splits p` elaborates | padding | C05 |
| 4.2 second Check | this README against NeukirchUchida §3.3 at this head | here: `Out(G_{ℚ_p}) ≠ 1` from NSW VII §5; there: "makes no claim" for `k = ℚ_p`, NSW VII §5 "contains a mistake" | citations disagree | C07 |
| 0.6 statement, as NeukirchUchida §§2.2, 3.2 cite it | `ℚ(i)`, conjugation; `τ = τ'` | `(2 ± i)` exchanged, so distinct bijections; equal maps give equal bijections | statement supports the uniqueness it is cited for | none |

The rows for the untouched statements stand as in the previous review, of `a8ccb21`.

No section of this folder changed, so there is no new supplier citation to tabulate; the 19 citations of the previous review were not resolved again.

- Folder diff since `a8ccb21`: 0 lines. Changed outside the folder: `TauCetiRoadmap/NeukirchUchida/README.md` and `Suggested.lean`, the pull request's own; read for what bears on this roadmap (the citations of §§0.1, 0.6, 1.3, 4.1, 4.3, unchanged in substance, and the Check of its §3.3).
- Other changes of the pull request outside the two roadmap folders: none.
- Dependency check: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (9 theorems, 1 definition).
- Probes elaborated on a copy at this head: 3 (the one-term proof of C05, the vacuity of R06, the `Type u` repair of R06). The finite-index conjunct of C06 was not elaborated again.
- Source locators: none opened this round (no passage changed); the 11 of the previous review stand.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, AnabelianGeometryAndNonabelianChabauty, NeukirchUchida (as in the previous review; the overlap facts are unchanged); the trivial centre of `G_k` for a number field is shared with AnabelianGeometryAndNonabelianChabauty §3.9, owner that roadmap (C04); nothing else shared. The other open pull request that changes this folder is the one this branch is stacked on; the heads merge cleanly.

Source independence: changed passages only: none changed, so no passage was compared this round; previous result (8 passages, 4 sources, none shared; largest share NSW, 16 of 31 locators, text and contents not readable) stands.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), used by NeukirchUchida in this pull request and, per the README, by the m-step solvable forms of Saïdi–Tamagawa 2022; rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- NSW (all locators, VII §5 among them): no legal copy could be read, as in the previous review; not tried again.
- Hoshi–Nishio 2022, Lemma 2.4, and the note of Ishii that NeukirchUchida §3.3 cites: not opened this round; C07 rests on the two READMEs' texts only.
- Saïdi–Tamagawa 2022, journal version; Jarden–Ritter 1979; Uchida 1977; the repository `adamtopaz/NeukirchUchida`: as in the previous review, not read.

## Source issues

- none

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators (16 of 31) and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- `Suggested.lean` of NeukirchUchida, in the same pull request, imports this folder's `Suggested` module for `IsSolvablyClosed`; whether a roadmap's Lean file may be imported by another is a project decision.
