# Review of QuasiRiemannHypothesis (pull request #6696 at 3ec8b4d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 85 changed lines since `2eed295`. I recomputed the mathematics of the new §5.4a and found it true: (a), (b), the equality of the two sets of characters, and all four Checks. Its four supplier citations resolve on main, the nine library declarations it names exist at the pin, and `Suggested.lean` (unchanged) elaborates. One finding: GeneralizedRiemannHypothesisFromWindowBounds §5.6 on main already states and proves the same identification, and this part leaves that text in place, so after the merge the result has two owners on main. There are two format notes and no small corrections. Three facts are left for the human reviewers: the unrefereed main source, the unrecorded `heilbronn1967`, and the fact that §5.4a is derived rather than printed in its source.

## R01 (P2) — After this part merges, GeneralizedRiemannHypothesisFromWindowBounds §5.6 on main will still state and prove §5.4a's identification, so it has two owners

Why it matters. With two statements, each with its own route, a reader cannot tell which is authoritative. The consumers on main also keep resting on the other copy: GeneralizedRiemannHypothesisFromWindowBounds §6.25 (route, line 2113) cites "5.6, its bullet", and §6.26 takes "a `φ̃` of 5.6". Meanwhile §5.4a has no consumer on main. The single-owner rule stays broken until the rest of #3027 lands.

How I know. The README of GeneralizedRiemannHypothesisFromWindowBounds on main is unchanged at this head. Its §5.6 bullet *The norm-composed characters* (lines 943–947) says that "as `L` and `φ` vary, the characters `φ̃` of `K` so obtained are exactly the primitive characters inducing the norm-composed characters `χ ∘ N_{K/ℚ}`". That is the equality §5.4a states at line 913. The paragraph "The identification of the bullet" (lines 969–985) proves it by the same route as §5.4a (lines 920–933): inflation, extension of the character, the Frobenius as the `f`-th power, induction to a common modulus, `RayClassGroup.hom_ext`, `of_induced`. The wording repeats nearly word for word, including a shared run of 26 words. #3027 does not have this problem: there, GeneralizedRiemannHypothesisFromWindowBounds Layer 5 moves to the roadmap of consequences, whose §0.3 cites QuasiRiemannHypothesis §5.4a. This part carries §5.4a without that move. The description's paragraph "One sentence on `main` that this leaves behind" names a different leftover, not this one.

The smallest change. This roadmap is the right owner. GeneralizedRiemannHypothesisFromWindowBounds already takes QuasiRiemannHypothesis §§1.1, 5.4, so a citation of §5.4a adds no new direction of supply; the reverse citation would close a cycle. There are two ways to repair it:
- Bring GeneralizedRiemannHypothesisFromWindowBounds §5.6 into this part. Its bullet keeps its statement and cites QuasiRiemannHypothesis §5.4a, and that citation replaces the paragraph "The identification of the bullet" in its route, adding §5.4a to its *Needs:* line.
- Or carry §5.4a in the part of #3027 that rewrites that Layer 5.

## N01 — `heilbronn1967` is cited by chapter and page range only (§5.4a, line 917; References, lines 2669–2671)

A section or theorem number for the factorization of the zeta function of an abelian extension would let a reader find it.

## N02 — The rewritten ClassFieldTheory entry in Layer 5's Dependencies (lines 1003–1004) leaves out Layer 11

The entry lists "C.6, Layer 12 and §13.1". §5.4 needs ClassFieldTheory Layer 11 (its *Needs:*, line 891), and the supplier contract lists it too. Writing "C.6, Layers 11 and 12 and §13.1" would complete the entry.

## Previous findings

The previous report was written for the same text of this folder, carried byte for byte from #3027. It had no finding.

- C01 (description silent on §5.4a): repaired by this pull request's description. Its list names "the characters of abelian extensions of `ℚ` as norm-composed characters (QuasiRiemannHypothesis §5.4a)", and it says that §5.4a is "read off the cited published results rather than quoted from them".
- N01 (`heilbronn1967` page range): not repaired. It lies in text this change adds, so it is written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.4a (a) | `K = ℚ(i)`, `L = ℚ(ζ_12)`, `m = 12` | `Gal(ℚ(ζ_12)/K) = {1, 5}`, `φ(σ_5) = −1`; `χ = (·/3)` mod 12: `χ(5) = −1`. `(2+i)`, `N = 5`: `φ = −1 = χ(5)`. `(3+2i)`, `N = 13`: `σ_13 = 1`, `χ(13) = 1` | holds | none |
| §5.4a (a), Frobenius step | `K = ℚ(√−3)`, `m = 9`; `p = 7` split, `p = 2` inert | `f = 1`: `σ_7`, `N𝔭 = 7`. `f = 2`: `σ_2² = σ_4`, `N𝔭 = 4`. Matches Milne V Prop. 3.3 and ClassFieldTheory C.6 | holds | none |
| §5.4a (b) | `K = ℚ(√5)`, `m = 4`, `χ = χ₋₄` | `K(i)` abelian, restriction `Gal(K(i)/K) ≅ (ℤ/4)ˣ`. Above 11 (split): `i ↦ −i`, `χ(11) = −1`. `(3)` inert, `N = 9`: `σ_9 = 1`, `χ(9) = 1` | holds | none |
| §5.4a, equality of sets | both inclusions, negative control | (a) gives `⊆`, (b) gives `⊇`. `(2/·)_3` takes `ω², ω` at conjugate primes of norm 7, so it is not norm-composed | holds | none |
| §5.4a Check 1 | `K = L = ℚ`, `m = 1` | `φ = 1`; `1 ∘ N` at `(1)∞` has primitive character `1` | true | none |
| §5.4a Check 2 | `q = 5`, `κ(2) = i`, `L = ℚ(ζ_5)` | `Frob_2 = σ_2`, `φ(σ_2) = κ(2) = i`; `χ = κ` | true | none |
| §5.4a Check 3 | `ℚ(i)`, modulus `(3)` | `|(𝓞/3)ˣ| = 8`, units `±1, ±i` all of norm 1, ray class group of order 2. `x²+x+1` irreducible over `𝔽₂`, `(2/3) = −1` | true | none |
| §5.4a Check 4, `(ω/·)_3` | `N𝔭 mod 9 ∈ {1,4,7}`; `χ(2) = ω²` | `ω^((N−1)/3) = 1, ω, ω²`; `χ(1) = 1`, `χ(4) = ω⁴ = ω`, `χ(7) = χ(2⁴) = ω²`; at norms 7, 13, 19: `ω², ω, 1` | true | none |
| §5.4a Check 4, `(2/·)_3` | `1+3ω`, `1+3ω²` (norm 7) | `ω ≡ −3⁻¹ ≡ 2`, `2² = 4 ≡ ω²`. Conjugate: `ω ≡ 4`, `4 ≡ ω`. Values differ, conjugation fixes `χ ∘ N` | true | none |
| R01: GRHFWB §5.6 vs §5.4a | bullet (main 943–947) vs line 913 | same set equality, same route (main 969–985 vs 920–933), 26-word shared run; §6.25 cites "5.6, its bullet" | duplicate owner | R01 |
| Headline 5.5 (unchanged) | `K = ℚ(i)`, `q = 1` | `f_K = 4`, `H_K = {1}`, `X(K) = {1, χ₋₄}`, `ζ_K = ζ · L(·, χ₋₄)` | consistent with §5.4a | none |
| Headlines 10.7, 11.1–11.3 (unchanged) | change does not touch them | `11/12 > 7/8`; strip `1/12 ≤ Re ρ ≤ 11/12` symmetric under `s ↦ 1 − s̄` | rows of earlier reviews stand | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4a | ClassFieldTheory C.6 | yes, on main (Frobenius convention) | yes | last bullet: Artin symbol of `(ℓ)` on `ℚ(ζ_m)` is `ζ_m ↦ ζ_m^ℓ` |
| §5.4a | ClassFieldTheory Layer 12 | yes, on main (12.1) | yes | `abelianConductor`, `rayClassArtinMap`, splitting law and surjectivity at admissible moduli |
| §5.4a | ClassFieldTheory §13.1 | yes, on main | yes | `kroneckerWeber` |
| §5.4a | LFunctions Layer 5 | yes, on main | yes | `PrimitiveRayClassCharacter.of` |

- Source locators read against the text: 2, `milnecft2020` V Example 3.2 and Proposition 3.3, printed p. 157 (`milnecft2020` lines 7003–7027). Both match the README. §5.4's Remark 3.8 (p. 158) and Example 3.10 (p. 159) were located at lines 7065 and 7117.
- Library declarations opened at the pinned Tau Ceti: 9.
  - `abelianConductor` and `isAdmissibleModulus_abelianConductor` (`ClassFieldTheory/Global/AdmissibleModulus/Basic.lean`).
  - `rayClassArtinMap`, `rayClassArtinMap_surjective` and `rayClassArtinMap_idealClass`, the last a conjugacy-class equality, so an element in the abelian case (`…/Reciprocity.lean`, which needs `[IsAbelianGalois K L]`).
  - `kroneckerWeber` (`ClassFieldTheory/ClassFields/KroneckerWeber.lean`).
  - `PrimitiveRayClassCharacter.of_induced` (`LFunctions/Hecke/Primitive/Basic.lean`).
  - `RayClassCharacter.induced` (`NumberField/Global/RayClass/Character/Basic.lean`).
  - `RayClassGroup.hom_ext` (`NumberField/Global/RayClass/Integral.lean`).
- Cross-roadmap citations resolved: 4 on main (table above). Also read: GeneralizedRiemannHypothesisFromWindowBounds §§5.6, 6.25, 6.26 on main, and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §0.3 at the head of #3027, which cites §5.4a. No roadmap at this head cites §5.4a.
- The change touches the README only: one heading added, no layer or item removed or retitled, no Lean declaration changed. Nothing outside the pull request's own folders is changed.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 156 edges, 0 problem(s)`.
- `Suggested.lean` (unchanged since the merge base): elaborating it at the pins gives 10 `declaration uses sorry` warnings and nothing else. The elaborated signatures show no lost binder.
- Downstream-use check: not run. It belongs to a full review, and the change touches no statement the roadmap exists for.

Overlap check: I read the scopes of RiemannHypothesisStatementsAndConsequences (main), ZeroFreeRegionsAndPrimesInShortWindows (main), ZerosOfLFunctions (main and at this head; §8.7a is the different statement that the primitive character does not depend on the dictionary), LFunctions (#5417) and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (#3027). The only shared object is §5.4a's identification, with GeneralizedRiemannHypothesisFromWindowBounds §5.6 on main (R01). Its owner should be this roadmap. `PrimitiveRayClassCharacter` belongs to LFunctions and Tau Ceti and is consumed here. #3027 and #5417 both change this folder and merge cleanly with this head.

Source independence: changed passages only. I compared 3 passages with 1 source: §5.4a's gloss of Milne V Prop. 3.3 and Example 3.2 with their text, and the route with the proof of Prop. 3.3. Nothing is shared beyond forced terms ("abelian extension", "intermediate field"), and the Checks are the roadmap's own computations. Largest share: `openai2026quasiRH`, 68 key citations (next `liu2026improved`, 14). Contents not compared: the change adds, removes and reorders no layer. `heilbronn1967` could not be read.

Research link: Layer 10 is the first stage of the `7/8` theorem of the OpenAI preprint (2026), improved by Liu (2026). Layer 11 gives Vinogradov's conjecture (Tao 2015). Layers 6 and 8 use Blomer–Goldmakher–Louvel (2014) and Dunn–Radziwiłł (2024). §5.4a is class field theory (Milne 2020, V 3.2–3.3). This rests on the README and `milnecft2020`.

## Not verifiable

- `heilbronn1967` (Cassels–Fröhlich, *Algebraic Number Theory*, 1967, chapter VIII): not among the texts held for this roadmap, so not read. It is cited as background, not for (a) or (b).
- The seeded sample: none of its targets lies in the change or in text the change affects. §5.4a cites §5.4 but does not alter it, so the sample was not re-read.

## Source issues

- **Misprint** in `milnecft2020` at Chapter V, Example 3.2, p. 157: the source says that for `p` not dividing `n` the Artin symbol `(p, L/K)` is `[p]`; it should be `p` not dividing `m`, and `(p, L/ℚ)`, since `L = ℚ(ζ_m)` and no `K` occurs in the example; affects nothing.

## For the human reviewers

- Scope: the headline `11/12` half-plane rests on `openai2026quasiRH`, which README lines 18–19 call an unrefereed preprint, and on `liu2026improved`. The README names no refereed source for it. This pull request does not change that.
- Licence: `heilbronn1967`, added by this pull request (README lines 917, 2669), has no entry in the roadmap's sources manifest. Its text was not read and its status is unrecorded.
- Scope: by its own words (line 917), §5.4a's statement is not printed in its source. It is derived from Milne V, Proposition 3.3 and Example 3.2, as the description also says.
