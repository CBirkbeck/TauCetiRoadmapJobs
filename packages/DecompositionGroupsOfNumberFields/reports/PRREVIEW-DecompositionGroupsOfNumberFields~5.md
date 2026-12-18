# Review of DecompositionGroupsOfNumberFields (pull request #6684 at c179cfe)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2 and each repaired by a clause or a sentence. The relative Hasse principle of §2.5 is stated for every prime `ℓ` and fails for `ℓ = 2` over a field with two real places; §2.3 claims a finiteness that fails for `ℓ = p`; three sentences beside the results are false (the decomposition field in §0.3, a local degree in a Check of §0.2, the Chebotarev step of §0.6); and one statement of `Suggested.lean` is false for a field in a large universe. The main theorems (F. K. Schmidt, Neukirch's recognition theorem, the bijection of primes) were recomputed and stand. There are eight small corrections and two format notes, none blocking; the humans are asked about the provenance paragraph and about NSW, which could not be read.

## R01 (P2) — The third bullet of §2.5 asserts injectivity for every prime `ℓ`, and it fails for `ℓ = 2` when `K` has two real places

§2.5 opens with "`ℓ` any prime" and concludes (line 449) that "§2.4 holds for `G(Ω/K)` and its decomposition groups", that is, `H²(G(Ω/K), μ_ℓ) → ∏_P H²(G_P(Ω/K), μ_ℓ)` is injective. The second bullet identifies the left side with `H²(G_K, μ_ℓ) = Br(K)[ℓ]` and the local terms with those of `K̄/K`, so the map is the localisation of `Br(K)[ℓ]` at the finite primes. For `Ω = ℚ̄`, `K = ℚ(√2)`, `ℓ = 2`, the class of `(−1, −1)` has invariant `1/2` at both real places and `0` at every prime (at the prime over `2` the local degree is `2`, so `2 · 1/2 = 0`): it is a nonzero element of the kernel. This is the roadmap's own Check of §2.4, which carries the hypothesis "`ℓ` odd or `L` totally imaginary"; §2.5 drops it. An implementer following §2.5 as written would be asked to prove a false statement.

"Any prime" is needed only for the first bullet, where the field is `Ω`, which is totally imaginary. The smallest change: in the third bullet write "for `ℓ` odd or `K` totally imaginary, §2.4 holds …". Surjectivity onto finitely many primes holds for every `ℓ` and can be kept so. §3.2 uses §2.5 with an odd `ℓ` only, so nothing downstream changes.

## R02 (P2) — §2.3 says the groups `Hⁱ(H, 𝔽_ℓ)` are finite whenever `ℓ^∞ ∤ (G_κ : H)`; for `ℓ = p` this fails at infinite index

The second bullet of §2.3 (line 394) reads "The groups `Hⁱ(H, 𝔽_ℓ)` are finite", under the sole hypothesis `ℓ^∞ ∤ (G_κ : H)`. Take `κ = ℚ_3`, `ℓ = p = 3`, and `H = G_K` for `K` the unramified `ℤ_2`-extension of `ℚ_3`, the union of the unramified `K_j` of degree `2^j`. The index is `2^∞`, so `3^∞` does not divide it. By the formula of §2.2, `dim H¹(G_{K_j}, 𝔽_3) = 2^j + 1`, and each restriction `H¹(G_{K_j}) → H¹(G_{K_{j+1}})` is injective because the degree `2` is prime to `3` (the third bullet of §2.3). By §2.1, `H¹(H, 𝔽_3)` is the union: infinite-dimensional. Neukirch 1977, Lemma 1, allows exactly this: its `χ_ℓ` is defined separately when `dim H¹` is infinite, and for `ℓ = p` it gives `χ_p = −n(K)` with `n(K)` possibly infinite (Neukirch1977 lines 68–79).

The smallest change: "The groups `Hⁱ(H, 𝔽_ℓ)` are finite for `ℓ ≠ p`; for `ℓ = p` they are finite exactly when `(G_κ : H)` is finite, and then §2.2 computes them." Step 4 of §3.2 takes its finiteness from §2.2 through `H ≃ₜ* G_κ`, so it is unaffected.

## R03 (P2) — The decomposition field is the smallest, not the largest, intermediate field over which `P` is alone above its restriction

§0.3 (line 165): "The fixed field `Z_P` of `G_P(Ω/k)` is the largest intermediate field in which `P.under Z_P` is indecomposable in `Ω`." By the next sentence of the same bullet, `P.under K` is indecomposable in `Ω` exactly when `G(Ω/K) ≤ G_P(Ω/k)`, that is, when `K ⊇ Z_P`. So the fields with the property are those containing `Z_P`: `K = Ω` always has it, `K = k` usually does not (in the Check of the same section, `K = ℚ` and `P` over `7`). `Z_P` is the smallest of them. Write "the smallest intermediate field `K` such that `P.under K` is indecomposable in `Ω`".

## R04 (P2) — The Check of §0.2 gives `n_P(ℚ(μ_{p^∞})) = p^∞`; the local degree is `(p − 1)·p^∞`

At the prime over `p`, `ℚ_p(μ_{p^n})/ℚ_p` is totally ramified of degree `(p − 1)p^{n−1}`, so the supernatural local degree has exponent `∞` at `p` and the exponents of `p − 1` at the other primes: for `p = 3` it is `2 · 3^∞`, for `p = 5` it is `4 · 5^∞`. The value `p^∞` is right only for `p = 2`. A reader testing a definition of `n_P` against this Check would reject a correct one. Write `(p − 1)·p^∞`. The second half of the Check (the order of `ℓ` in `ℤ_p^×` at primes over `ℓ ≠ p`) is right.

## R05 (P2) — The proof sketch of §0.6 does not prove the statement: a prime is fixed, not moved, by its own Frobenius, and no reduction to a Galois `N/ℚ` is available

The sketch (lines 260–263) reduces to "an automorphism `ρ = τ'⁻¹τ` of a finite Galois `N/ℚ` fixing every prime of `N`", then takes primes "whose Frobenius is a given nontrivial element, and such a prime is moved by it". Two steps fail. `E` is any algebraic extension of `ℚ`, so `ρ ∈ Aut(E)` need not preserve, or extend to an automorphism fixing every prime of, a finite Galois `N/ℚ`. And if the Frobenius at `𝔓` is `g`, the decomposition group is `⟨g⟩`: `g` fixes `𝔓`, and `ρ` moves `𝔓` only when `ρ ∉ ⟨g⟩`, which a nontrivial `g` does not ensure. The statement itself is true and is Saïdi–Tamagawa, Lemma 1.8, whose proof uses completely split primes (SaidiTamagawa2022 lines 506–519, arXiv v2).

A sketch that works with the cited input: if `ρ(x) ≠ x`, let `N` be the Galois closure of `ℚ(x, ρx)` and `ℓ` a prime that splits completely in `N` (Chebotarev for the trivial class). The primes of `ℚ(x)` over `ℓ` then correspond to the embeddings `ℚ(x) → N`, so for a prime `𝔓` of `N` the restrictions of `𝔓` along the inclusion and along `ρ` are different primes of `ℚ(x)`, and any prime of `E` above `𝔓 ∩ ℚ(x, ρx)` is moved by `ρ`.

## R06 (P2) — `isSolvablyClosed_iff_forall_finrank_ne_prime` quantifies over `E : Type` while `F : Type*`, and is false for a field too large for `Type`

The right side ranges over extensions `E` in universe `0`; the field `F` is in an arbitrary universe. For `F : Type 1` of cardinality above every type of universe `0` (the fraction field of a polynomial ring over `ℚ` in `Type`-many variables), no `E : Type` admits a ring homomorphism from `F`, so the right side holds vacuously, while `F` is not solvably closed (`X² − 2` is separable with solvable group and has no root). I checked the vacuity in a copy of the file: from `∀ (E : Type) [Field E], IsEmpty (F →+* E)` the right side follows by `(algebraMap F E)`.

The repair is one universe variable: `(F : Type u)` and `(E : Type u)`; a finite extension of `F` has a model in the universe of `F`. That form elaborates at the pins.

## C01 — In §0.5, a finite Galois `M/Ω_P` is contained in, not equal to, `Ω_P · M₀`, and its group is a quotient of a subgroup of `Gal(M₀/ℚ_p)`

Line 230 says `M` "is `Ω_P · M₀` for a finite Galois `M₀/ℚ_p`", "so `Gal(M/Ω_P)` embeds in `Gal(M₀/ℚ_p)`". The cited item of ArithmeticGaloisRepresentations §2.1 gives a generator `ι(β)` of a finite extension, not this. With `M = Ω_P(α)` and `M₀` the Galois closure of `ℚ_p(α)`, one has `M ⊆ Ω_P · M₀`, and `Gal(M/Ω_P)` is a quotient of `Gal(Ω_P M₀/Ω_P) ≤ Gal(M₀/ℚ_p)`. Solvability, which is all the argument uses, follows the same way; "is contained in" and "is a quotient of a subgroup of" make the two sentences true.

## C02 — The witness in the Check of §3.1 is a quotient of `G_κ`, while §3.1 is about closed subgroups

"For `p = ℓ'` it fails: `G_{ℚ_p(μ_p)}(p)` is a Demuškin group of rank `p + 1`" names the maximal pro-`p` quotient. The failing object is a `p`-Sylow subgroup `S` of `G_κ`, `κ = ℚ_p(μ_p)`: restriction `H¹(G_κ, 𝔽_p) → H¹(S, 𝔽_p)` is injective (§2.3), so `dim H¹(S, 𝔽_p) ≥ p + 1 ≥ 3`. Naming `S` makes the Check test the statement.

## C03 — §3.2 cites Neukirch 1969, Satz 8, which is the cohomological characterisation that the scope section excludes

Satz 8 of Neukirch 1969 (p. 309) characterises the field of algebraic `p`-adic numbers by solvability, `cd_ℓ = 2` and `G_k(p)` free of rank two (Neukirch1969 lines 571–577); "Scope and ownership" says this characterisation "is not here". What §3.2 uses from that paper is Theorem 1, (i)⇔(ii), with `n(k) = Index(G_k)` (p. 306), as §3.4 already cites. Dropping "Satz 8 and" from the locator of §3.2 is enough.

## C04 — The scope section lists the trivial centre of `G_k` as owned here; AnabelianGeometryAndNonabelianChabauty §3.9 on main already states it

"Scope and ownership" owns "the trivial centre of `G(Ω/k)` and of `G_k` for a number field `k`". AnabelianGeometryAndNonabelianChabauty §3.9 on main states that absolute Galois groups of sub-`p`-adic fields, number fields included, have trivial centre. The same section of this README says so under "It does not own", so the two lists disagree. §1.3 for a general solvably closed `Ω` is this roadmap's; the case `Ω = k̄` is the other roadmap's statement, obtained again here by another proof. It would be enough to own "the trivial centre of `G(Ω/k)` for solvably closed `Ω`" and to say in §1.3 that the case `Ω = k̄` is AnabelianGeometryAndNonabelianChabauty §3.9.

## C05 — `isSolvablyClosed_of_isAlgClosed` holds by unfolding the definition

In a copy of the file it closes with `fun p _ _ => IsAlgClosed.splits p`, so as a target it asks an implementer for nothing. If it is kept as a sanity check that the definition admits algebraically closed fields, its docstring could say so; the first Check of §0.1 already records the fact.

## C06 — `existsUnique_le_stabilizer` leaves out the finite index, which the Summary gives as part of Neukirch's theorem and which is statable at the pins

The Summary and §3.2 state that `(G_P(Ω/k) : H)` is finite; the Lean statement has existence, uniqueness and the residue characteristic only, and its docstring says so. The clause can be written with what the file already imports: adding `∧ (H.subgroupOf (MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1)).FiniteIndex` to the conjunction elaborates in a copy of the file. The degree formula `[κ : ℚ_p] = n_P(K)` needs the local degree of §0.2 and is rightly left to the README.

## C07 — Step 4 of the proof of §3.2 gives a degree over `ℚ_p` as a degree over `k_v`

"`W` is the absolute Galois group of an extension of `k_v` of degree `(G_P : W) · n_P(k)`" (line 497): the extension has degree `(G_P : W)` over `k_v` and `(G_P : W) · n_P(k)` over `ℚ_p`, which is the number the bound `dim H¹(W, 𝔽_p) ≥ 1 + (G_P : W) · n_P(k)` uses. Step 5 has it right ("an extension of `k_v` of degree `m`"). Write "of degree `(G_P : W)`, hence of degree `(G_P : W) · n_P(k)` over `ℚ_p`".

## C08 — The description speaks of "both changed READMEs"; this head changes one

Under "Checks run" the description says "`check_sections.py --base main` on both changed READMEs reports 0 findings", while "Roadmaps touched" says no other roadmap is changed, and the head indeed changes only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/` (three files). The sentence describes an earlier head, which also edited AnabelianGeometryAndNonabelianChabauty. "on the new README" would be right.

## N01 — The `*Needs:*` line of §3.4 omits what its statement uses

§3.4 lists §§0.3 and 3.2; the converse direction uses §0.5 (*Infinite `K`*), the uniqueness of `𝔭` uses §1.1, and "the index of the open subgroup is `n_𝔭(K)`" uses LocalAnabelianGeometry §2.1.

## N02 — `solvableClosure F E` is in code font and declared nowhere

§0.1 writes `solvableClosure F E : IntermediateField F E`; neither `Suggested.lean` nor the pinned libraries declare it. Say that it is a proposed name.

## Questions for the author

- The second Check of §4.2 says outer automorphisms of `G_{ℚ_p}` exist, citing NSW VII §5. A two-page note by S. Ishii (on its author's page, not refereed) argues that the construction given there after (7.5.15) does not preserve the defining relation. I could not open NSW to compare, and LocalAnabelianGeometry on main makes the same claim with a second reference (Hoshi 2013, Rem. 3.3.1), which I did not read. Is there a source for `Out(G_{ℚ_p}) ≠ 1` that does not go through that construction? The Check carries no target; "outer automorphisms, where they exist" would make it independent of the answer.
- Saïdi–Tamagawa, Lemma 1.8, was read in arXiv v2. Is the lemma numbered 1.8 in the journal version as well?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 solvably closed, characterisations | `ℚ^ab`, `ℚ^sol`, `ℚ̄`; a solvable group `≠ 1` | `ℚ^ab(∛2)` cubic Galois over `ℚ^ab`; `x⁵−x−1` has group `S₅`; solvable group has normal subgroup of prime index | equivalences and Checks true | none |
| 0.2 local degree | `ℚ̄`; `ℚ(μ_{p^∞})` at `p = 2, 3, 5` and at `ℓ ≠ p` | `ℓ^∞` for all `ℓ`; `2^∞`, `2·3^∞`, `4·5^∞`; closure of `⟨ℓ⟩` in `ℤ_p^×` has order `d·p^∞` | definition sound; first half of second Check false for odd `p` | R04 |
| 0.3 decomposition fields, index formula | `K = Ω`, `K = k`; `ℚ(ζ₈)` at `7`; `ℚ(√2)` at `7` and `3` | indecomposable iff `K ⊇ Z_P`; `7 ≡ −1 mod 8`, two primes, same group; `3² ≡ 2 mod 7`, indices `1` and `2` | "largest" false; Checks true | R03 |
| 0.5 completions algebraically closed | `Ω = ℚ^sol`, `ℚ^ab`; `K` solvably closed | Neukirch 1969b Lemma 5 (Neukirch1969b lines 248–257): Krasner, `n`-th roots; `Gal(ℚ_p^ab/ℚ_p)` abelian | statement true; one proof sentence inexact | C01 |
| 0.6 isomorphisms determined on primes | `ℚ(i)`, conjugation; `ρ` with Frobenius `g = ρ`; `ℓ` split in `N` | `(2±i)` exchanged; `ρ ∈ ⟨g⟩` fixes `𝔓`; split `ℓ`: embeddings `id ≠ ρ` give different primes | statement true (S–T Lemma 1.8); sketch fails | R05 |
| 1.1 F. K. Schmidt | `K = Ω`; `K = ℚ^sol ⊊ ℚ̄`; `ℚ̄ ∩ ℚ_p`; `ℚ(i)` at `5` | all primes indecomposable; `G_P = 1`, so `≥ 2` primes above each; one; none | true; Neukirch 1969b Lemma 8 (lines 305–335) | none |
| 1.2, 1.3 trivial intersection, normalizer, centre | `Ω = ℚ^ab`; `g` normalising `G_P`; `g` central | all `G_P` over `p` equal; `G_{gP} = G_P ≠ 1` gives `gP = P`; `g ∈ ⋂ G_P = 1` | true; hypothesis needed | C04 (scope wording) |
| 1.4 commensurable subgroups | `H = 1`; `H` infinite with open `U ≤ H ∩ G_P` normal in `H` | hypothesis holds for all `P` when `H = 1`; conjugates of `P.under L` all indecomposable, `L ≠ Ω` | true | none |
| 2.1 continuity | `H = 1` | `colim_U Hⁿ(U, A) = 0`, `n ≥ 1`; both Tau Ceti halves exist at the pin | true | none |
| 2.2 local `H¹`, `H²`, `χ` | `ℚ_p`, `p` odd and `p = 2`; unramified index `ℓ` | `1 − 2 + 0 = −1`; `1 − 3 + 1 = −1`; restriction is multiplication by `ℓ`, zero | true | none |
| 2.3 closed subgroups | inertia; `G_{ℚ_p(μ_{ℓ^∞})}`; unramified `ℤ_2`-extension of `ℚ_3`, `ℓ = 3` | index `Ẑ`; `ℓ^∞ ∣` index; `dim H¹(G_{K_j}, 𝔽_3) = 2^j + 1`, injective transitions | `H²` statements true; finiteness false for `ℓ = p` | R02 |
| 2.4 Hasse principle | `ℚ(√2)`, `(−1,−1)`, `ℓ = 2`; finite `S` | invariants `1/2, 1/2` at real places, `0` at primes; one extra prime balances the sum | true with its hypothesis; Neukirch 1977 Lemma 2 (lines 122–149) | none |
| 2.5 relative form | `ℓ = 2`, `K = ℚ(√2)`, `Ω = ℚ̄`; `ℓ` odd; `Ω = ℚ^ab` | kernel contains `(−1,−1) ≠ 0`; `H¹(G_Ω, μ_ℓ) = H²(G_Ω, μ_ℓ) = 0` gives inflation iso for `m < 3` | injectivity false without the hypothesis of 2.4 | R01 |
| 3.1 pro-`p` subgroups away from `p` | `S` in the tame quotient; `p = ℓ'`, `κ = ℚ_p(μ_p)` | procyclic by procyclic, `dim H¹ ≤ 2`; Sylow has `dim H¹ ≥ p + 1` | true; Check names a quotient | C02 |
| 3.2 Neukirch's theorem | steps 2–5 with `ℓ` odd; `G_{ℚ_5}` vs `G_{ℚ_7}`; `K = Ω ∩ ℚ_p(√p)` | `ℤ/ℓ` cannot surject onto two nonzero factors; `3 ≤ dim H¹ ≤ 2` contradiction; index bounded by `dim H¹(H, 𝔽_p)`; index `2` | true; Neukirch 1969 Thm 1 (lines 439–445) for `ℚ̄` | C03, C06 |
| 3.3 maximal local subgroups | proper open subgroup of `G_P`; `G_P ≤ H` local | local, not maximal; `H ≤ G_{P'}`, so `P = P'`, `H = G_P` | true both directions | none |
| 3.4 fields with local Galois group | `K = ℚ̄ ∩ ℚ_p`; `K = Ω` | `G_K ≅ G_{ℚ_p}`, `n = 1`; `G = 1` not open | true | N01 |
| 4.1 bijection of primes | conjugation by `g`; `ℚ(i)` and complex conjugation | `σ_*P = gP`; primes over `(2+i)` and `(2−i)` exchanged; `σ_*(gP) = σ(g)σ_*P` | true | none |
| 4.2 invariants, Frobenius lifts | `κ = ℚ_p`; `Ẑ → ∏_{ℓ≠p} ℤ_ℓ^×` | `κ^ur = κ(μ_n : p ∤ n)`, so the action on prime-to-`p` roots of unity is faithful: injective | true; one Check not verifiable | question |
| 4.3 arithmetic equivalence | `p` unramified in both | `Σ e f = [K_i : ℚ]`; Neukirch 1969 Satz 11 (lines 662–674) | true | none |
| Lean `isSolvablyClosed_iff_forall_finrank_ne_prime` | `F : Type 1` with no map to any `E : Type` | right side vacuous, left side false (`X² − 2`) | false as stated | R06 |
| Lean `isSolvablyClosed_of_isAlgClosed` | one term | `fun p _ _ => IsAlgClosed.splits p` closes it | padding | C05 |
| Lean `eq_of_indecomposable`, `stabilizer_inf_stabilizer_eq_bot`, `normalizer_stabilizer_eq`, `center_eq_bot` | `K = ⊤` excluded; `simp` on `center_eq_bot` | hypotheses match 1.1–1.3; `simp` makes no progress | agree with README | none |
| Lean `existsUnique_le_stabilizer`, `exists_eq_stabilizer_iff`, `existsUnique_equiv_map_stabilizer` | binders against 3.2, 3.3, 4.1; `κ : Type` | all section binders present; `p`-adic fields have models in `Type`; uniqueness from injectivity of `P ↦ G_P` | true; weaker than 3.2 | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 0.3 | ArithmeticGaloisRepresentations §2.1 (*Absolute-value places*) | yes, main | yes | places, restriction, action, stabiliser comparison, closedness, transitivity |
| 0.4, 0.5 | ArithmeticGaloisRepresentations §2.1 (*Global closure in the local closure*, *The local embedding*) | yes, main | yes | compositum `F_v · ι(F̄)`; closed embedding onto the decomposition group |
| 0.6 | Chebotarev Layer 10 | yes, main (completed roadmap) | yes | `infinite_frobeniusPrimeSet` at the pin |
| 1.1 | ProfiniteCohomology §9.6 | yes, main | yes | `kummerIso` |
| 1.1 | ProfiniteProPGroups Layer 2 | yes, main (completed roadmap) | yes | pro-`p` Sylow subgroups exist, `exists_isProPSylow` at the pin |
| 2.3 | ProfiniteProPGroups Layers 1, 2 and 6 | yes, main (completed roadmap) | yes | supernatural index, Sylow subgroups, `cd_ℓ` of a pro-`ℓ` group read on `H²(−, 𝔽_ℓ)` |
| 3.1 | ProfiniteProPGroups Layer 3 | yes, main (completed roadmap) | yes | pro-`p` groups (used for the wild inertia group and its subquotients) |
| 2.1 | ProfiniteCohomology §§10.1, 10.6 | yes, main | yes | finite-quotient colimit; vanishing descends to an open subgroup |
| 2.2 | ClassFieldTheory §5.1 | yes, main | yes | `invMap`, `invMap_brRes` |
| 2.3 | ProfiniteCohomology Layer 11 | yes, main | yes | cohomological dimension |
| 2.4 | ClassFieldTheory §10.1; ProfiniteCohomology §§9.5, 9.6 | yes, main | yes | global Brauer sequence; Hilbert 90, Kummer |
| 2.5 | ArithmeticGaloisDuality §R02.2.2; ProfiniteCohomology Layer 5 | yes, main | yes | `Hⁱ(H, A) = 0` for `0 < i < n` gives the isomorphism for `m < n` |
| 3.1 | LocalFieldsRamification (the tame frame); ProfiniteCohomology Layer 5 | yes, main (the first a completed roadmap) | yes | `isProP_wildInertiaSubgroup`, `tameQuotientEquiv` at the pin |
| 3.2 | LocalAnabelianGeometry §2.1 | yes, main | yes | degree recovered from `G^ab` |
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, main | yes | numerical invariants, cyclotomic character, inertia |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, main | yes | Frobenius lifts carried to Frobenius lifts |
| 4.2 | LocalGaloisGroups Layer 0 | yes, main (completed roadmap) | yes | `localCyclotomicCharacter` at the pin |
| 4.2 | LocalFieldsRamification | yes, main (completed roadmap) | yes | `IsArithFrobeniusLift` at the pin |
| 4.3 | FiniteGroupInvariants §7.4 | yes, main | yes | Bauer's theorem |

- Source locators checked against the text: 11 (Neukirch 1969b Lemmas 1, 2, 3, 5, 8; Neukirch 1977 Lemmas 1, 2, 3; Neukirch 1969 Theorem 1, Satz 8, Satz 11; Saïdi–Tamagawa Lemma 1.8 in arXiv v2).
- Library declarations opened at the pin: 38 of Tau Ceti by name and file (all found), among them `AbsoluteValue.Place.instMulAction`, `exists_smul_eq_of_under_eq`, `finitePlaceEquiv`, `h2KummerToUnits_range`, `invMap_brRes`, `brLocalization_injective`, `exists_openSubgroup_le_resLE_eq`; the five names given as README targets of other roadmaps (`localEmbeddingMap` among them) are in those READMEs and not at the pin, as the README says.
- Cross-roadmap citations resolved: 19 rows above, all found on main (8936d77); AnabelianGeometryAndNonabelianChabauty §3.9 opened for C04.
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (9 theorems, 1 definition). Elaborated types compared with the README statements: no binder lost. Probes on a copy of the file at this head: the one-term proof of C05, the vacuity of R06, the universe-`u` form and the finite-index conjunct of C06 all elaborate; `simp` makes no progress on `center_eq_bot`.
- Files outside the folder: none (the diff against main is the three files of the folder). Pull request text against this head: one stale sentence (C08); the layer summaries, boundaries and the Provenance paragraph match the head.
- Downstream use: arithmetic equivalence of corresponding subextensions (§4.3, which the Summary names as the correspondence's consequence and the open roadmap NeukirchUchida cites), 5 clauses: `Ω_i` solvably closed → §0.1; `σ` a `ContinuousMulEquiv` → Mathlib; `σ(G(Ω₁/K₁)) = G(Ω₂/K₂)` → Mathlib `fixingSubgroup`; bijection preserving `e`, `f` → §§4.1, 4.2 with LocalAnabelianGeometry §§2.1–2.3; `ζ_{K₁} = ζ_{K₂}` → Mathlib `NumberField.dedekindZeta`.
- Downstream use: Neukirch's theorem (§3.2), 6 clauses: closed subgroup → Mathlib; `H ≃ₜ* G_κ` → `Field.absoluteGaloisGroup`, Tau Ceti `FinitePadicExtension`; unique prime → `AbsoluteValue.Place`, `MulAction.stabilizer`; over `p` → `Rat.AbsoluteValue.padic`; finite index → statable, absent (C06); degree `n_P(K)` → §0.2, not in Lean, named in the docstring.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII and AnabelianGeometryAndNonabelianChabauty on main, and the open roadmaps NeukirchUchida, StableSetsOfPrimes and GaloisCharacterizationOfPadicallyClosedFields; the trivial centre of `G_k` for a number field is shared with AnabelianGeometryAndNonabelianChabauty §3.9, owner that roadmap (C04); StableSetsOfPrimes leaves the recognition of decomposition groups out of its scope, GaloisCharacterizationOfPadicallyClosedFields states F. K. Schmidt's theorem for henselian valuations, another statement, and NeukirchUchida cites this roadmap (§§0.1, 0.6, 1.3, 4.1, 4.3) and restates nothing; nothing else shared. The other open pull request that changes this folder carries the same text of it and merges cleanly with this head.

Source independence: 8 passages compared with 4 sources (Neukirch 1969, 1969b, 1977, Saïdi–Tamagawa), none shared; largest share NSW, 16 of 31 locators; NSW's text and contents could not be read, so the arrangement was not compared with it.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), the input of the global theorem (the open roadmap NeukirchUchida) and of its m-step solvable form (Saïdi–Tamagawa 2022, read as arXiv v2); rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- NSW (1.5.1), (7.1.8), (9.1.10), (12.1.3)–(12.1.7), (12.1.9)–(12.1.11), (12.2.4), XII §1 p. 788 and VII §5: the authors' page serves its index page in place of the PDF, so no legal copy could be read. Where Neukirch's papers state the same result (2.3, 2.4, 3.2, 3.4, 4.3) those were read instead; 1.2–1.4, 3.3 and 4.1 were checked by recomputing the proofs.
- Saïdi–Tamagawa 2022, journal version: read as arXiv:1909.08829v2 only; the journal's numbering and pages were not compared.
- Jarden–Ritter 1979 and Uchida 1977: cited in remarks and in the scope section only; not opened.
- The repository `adamtopaz/NeukirchUchida` described under Provenance: not read.

## Source issues

- none

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators (16 of 31) and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
