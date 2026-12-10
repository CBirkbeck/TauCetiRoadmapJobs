# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5277 at 5eb64da)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `9c39f15`. I checked the new §6.16 (the Galois representation of a Hilbert Hida eigenfamily at every prime, including `p = 2` and characters ramified above `p`) against Dasgupta–Kakde–Ventullo's Theorem 4.1 and §3.1, against PadicFamilies §5.15 and the consumer IntegralIwasawaTheoryPartII §4.1, and I checked the three list lines the change grows. There is no finding: the statement, its `p = 2` normalisation of `⟨·⟩` and `u`, and both Checks are correct, and the section supplies exactly what the consumer's former contract asked for. Accepted, with one small correction (the description does not mention this supplier addition and still lists the consumer's two family gaps as open) and two format notes (one in untouched text), none blocking; nothing is left for a human to decide.

## C01 — The description does not mention §6.16 and still lists as open the gaps it closes

A reader of the description would not know that this pull request adds a section to OrdinaryAutomorphicFormsAndModularityLifting, or that IntegralIwasawaTheoryPartII's gaps on Hilbert Hida families are closed. The "New units" table has no row for this roadmap, and the "Declarations that are not closed" table still lists IntegralIwasawaTheoryPartII's `dyadic-hilbert-hida-localization` and `p-ramified-hilbert-hida-localization` as open. The Notes repeat this: IntegralIwasawaTheoryPartII "keeps its two coefficient-family gaps for `p = 2` and for characters ramified above `p`". At this head, that roadmap's §4.1 and its Layer 4 Dependencies cite PadicFamilies §5.15 and this roadmap's §6.16, and no `gap:` token remains. The contract `hida-family-representations-all-degrees`, which it declared on this roadmap on `main`, is now a citation of §6.16.

Would add a row "OrdinaryAutomorphicFormsAndModularityLifting | §6.16 | IntegralIwasawaTheoryPartII (`hida-family-representations-all-degrees`)", together with the rows for the other units of the last commit (PadicFamilies §5.15, NoncommutativeAndEquivariantIwasawa §§F.9–F.10). It would also drop the IntegralIwasawaTheoryPartII row from the table of declarations not closed, drop the sentence in the Notes, and update the counts in the title and the first bullet.

## N01 — The ClassFieldTheory supplier entry could name §6.16

The ClassFieldTheory entry under "From roadmaps on main" (line 848) says those layers are used in §§3.38, 4.6a, 5.1a, 5.9 and 6.15. The needs line of §6.16 also cites ClassFieldTheory Layers 7, 11 and 12, so "and 6.16" could be appended at the end of that line.

## N02 — Untouched text: README, §6.15 (line 774), writes `geometricArtinMap` without its namespace

The pinned declaration is `TauCeti.ClassFieldTheory.geometricArtinMap`, in `TauCeti/NumberTheory/ClassFieldTheory/Local/GeometricArtinMap.lean`. This was raised in the previous review and is carried here for a separate pull request.

## Questions for the author

- DKV attribute Theorem 4.1 to Wiles (Invent. Math. 94, 1988), Theorems 2 and 4. Does that paper cover `p = 2` and characters ramified above `p`, or does §6.16 at `p = 2` rest on DKV's statement alone? Wiles 1988 is behind Springer's paywall, so I could not check.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head. The only note concerns the bare `import Mathlib`, which is a point of form. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings and no error. The check of the direction of supply (that every roadmap this one cites is on main and earlier in the merge order, with no cycle) read 141 citations among 28 roadmaps and found no upward citation and no cycle, so §6.16's new use of PadicFamilies §5.15 takes nothing from a later roadmap.

The previous review was of this folder at the head of another open pull request and raised no finding. Its N01 and N02 concern §§2.13 and 2.15, which only that other pull request adds, so they do not apply to this head. Its N03 is not repaired: it is untouched text, carried here as N02.

Not verifiable: Wiles 1988, the source DKV cite for Theorem 4.1, because of the paywall.

</details>

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §6.16, determinant at `p = 2` (Check 1) | `F = ℚ`, `χ = χ₋₇`, `𝔩 = 3`, `k = 2` | `ω(3) = −1`, `⟨3⟩ = −3 ∈ 1+4ℤ₂`; `ν₂(χε(3)) = (−1)(−3) = 3`; `χ₂₈(3)·3 = (−1)(−1)·3 = 3` | ✓ |
| Same, wrong model `ω` trivial at 2 | same | `⟨3⟩ = 3`, giving `−3 = χ₋₇(3)·3`, with odd `χ₋₇`; weight two needs an even character | excluded by Check 1 ✓ |
| §6.16, parity at every `k`, `p = 2` | complex conjugation `c` | `χω^{1−k}(−1) = (−1)(−1)^{1−k} = (−1)^k`; `⟨−1⟩ = 1`, so `ε(c) = 1`, `det ρ_H(c) = χ(c) = −1` | ✓ |
| §6.16, `u` and `⟨x⟩ ∈ 1+2pℤ_p` | `p = 2` | `1+pℤ₂ = ℤ₂ˣ ≅ {±1}×ℤ₂` has no topological generator; `1+4ℤ₂` is generated by `5`; `log⟨x⟩/log u ∈ ℤ₂` | ✓ |
| §6.16, local shape at `𝔮 \| 𝔣_p` (Check 2) | `F = ℚ`, `p = 3`, `χ = ω⁻¹ = χ₋₃`, `𝔫 = 1` | `c(3, E₁(1,χ_S)) = 1`; the sub-character reduces mod `𝔪_H` to `χ₋₃\|G_{ℚ₃}`, which is ramified, and the quotient to `1` | ✓ |
| Same, exchanged shape | same | the quotient would reduce to the ramified `χ₋₃`, contradicting the unramified quotient | excluded by Check 2 ✓ |
| §6.16, weight-one reduction | `T = 0` | `ν₁(ε) = 1`; Frobenius polynomial mod `𝔪_H` is `(X−1)(X−χ(𝔩))`, matching `E₁(1,χ_S)` and DKV (55) | ✓ |
| §6.16 against §6.15 | odd `p`, `𝔣_p = 1` | `1+2pℤ_p = 1+pℤ_p`; §5.15's data are §5.10's; the statements coincide | ✓ |
| §6.16, Frobenius normalisation | `rec` = `geometricArtinMap` = `artinMap⁻¹` at the pin | `rec(ϖ⁻¹)` is arithmetic Frobenius, so `η_𝔮(rec(ϖ⁻¹)) = η_𝔮(Frob_𝔮) = c(𝔮,H)`, which is DKV (53) | ✓ |
| §6.16, reducedness hypothesis | `χ` of conductor `𝔫𝔣_p`, with `𝔫` prime to `p` | prime-to-`p` part of the conductor equals `𝔫` automatically; redundant, not false (as in §6.15) | ✓ no remark |
| §6.16 against its source | DKV16 Theorem 4.1 | items (1)–(2) p. 857, (3) p. 858; `𝔫 = cond(χ)` p. 846; `ω ∈ μ₂`, `u = 5` at `p = 2`, pp. 833, 846 | ✓ |
| §6.16, "characters may be ramified above `p`" | DKV p. 833 | convention `χ(𝔭) = 0` for ramified `𝔭 \| p` in (2); `R′` admits them; no assumption that `𝔫` is prime to `p` | ✓ |
| §6.16 against the consumer's former contract | IntegralIwasawaTheoryPartII on `main`, `hida-family-representations-all-degrees` | contract: continuous, irreducible, Λ-adic, unramified outside `𝔫p`, Frobenius polynomial, ordinary shape; §6.16 states all six | ✓ |
| List line 812 | §6.16's needs | "§6.16 also uses PadicFamilies §5.15": its needs line cites §5.15 | ✓ |
| List line 818 | IntegralIwasawaTheoryPartII §4.1 at head | needs line cites §6.16 "where `p = 2` or `𝔣_p ≠ 1`" | ✓ |
| List line 901 | PadicFamilies §5.15 | §5.15 is for `p = 2` and `χ` ramified above `p`; "the same objects" as §§5.10–5.13 | ✓ |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.16 | this roadmap §6.15 | yes, line 769 | yes: `χ` as Galois character, arithmetic `Frob_𝔩`, geometric `rec`, the two properties | internal |
| 6.16 | PadicFamilies §5.15 | yes, at this head (supplier addition to a roadmap on `main`) | yes: data `u`, `ν_k`, `ω`, `ε`, `χ` of conductor `𝔫𝔣_p`; families; reducedness; `H_i`, `L_H`, `Λ_H`, `𝔪_H`, `c(𝔞,H)` | `u` and `⟨x⟩` come through NoncommutativeAndEquivariantIwasawa §F.9 (head) |
| 6.16 | ClassFieldTheory Layers 7, 11, 12 | yes, on `main` | yes: local Artin map and normalisations; global Artin reciprocity | as for §6.15 |
| 6.16, Check 2 | PadicFamilies §5.15 | yes | yes: `c(𝔩, H_i) ≡ 1 mod 𝔪_{H_i}` for `𝔩 \| 𝔫p` | |
| Dependencies, line 812 | PadicFamilies §5.15 | yes | yes | |
| From PadicFamilies, line 901 | PadicFamilies §5.15 | yes | yes | |
| Downstream consumers, line 818 | IntegralIwasawaTheoryPartII §4.1 | yes, at this head | yes: a consumer, citing §6.16 | its §4.1 prose still names the old gap slug; a matter for that roadmap's review |

- Source locators checked against the text: DKV16 Theorem 4.1, pp. 857–858, and §3.1, (25)–(27), p. 846 (the two locators of §6.16), plus the conventions of p. 833 and (51), p. 857. The printed page is the PDF page plus 832. Both locators were already given by §6.15.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.geometricArtinMap` (`TauCeti/NumberTheory/ClassFieldTheory/Local/GeometricArtinMap.lean`), whose docstring makes it the inverse of the arithmetic map.
- Cross-roadmap citations resolved: PadicFamilies §§5.10–5.13 and 5.15, NoncommutativeAndEquivariantIwasawa §F.9 and IntegralIwasawaTheoryPartII §4.1, its Layer 4 Dependencies and contract, all at this head; ClassFieldTheory Layers 7, 11 and 12 and IntegralIwasawaTheoryPartII's former contract, on `main`.
- Automatic checks: all passed. Elaboration of `Suggested.lean` gives `declaration uses sorry` at lines 39, 50, 75 and 105 and no error. The file is unchanged, so no signature or one-tactic probe was due.
- Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The record: six layers at the merge base and at this head, none removed or retitled. `6.16` is the next free id of Layer 6 (the base README never mentions `6.16`), and the section is placed after §6.15, before Examples. It has no record line, no gap wording and no hidden text.
- Overlaps: the other open pull request changing this README merges cleanly with this head, and no id is dropped or added twice. The changes outside the folder are only in folders named as this pull request's own.
- Seeded sample: only 6.16 falls in the change. The other fourteen targets are in untouched, unaffected text and were not re-read.
- Downstream use: IntegralIwasawaTheoryPartII §4.1's product representation `ρ = ∏_H ρ_H` where `p = 2` or `𝔣_p ≠ 1`, 6 clauses:
  - families and Eisenstein prime → PadicFamilies §5.15 (via NoncommutativeAndEquivariantIwasawa §F.9);
  - `H`, `L_H`, `Λ_H`, `𝔪_H` → PadicFamilies §5.15;
  - continuity, irreducibility and the Λ-adic topology → §6.16;
  - unramified outside `𝔫p` and the Frobenius polynomial → §6.16, first bullet;
  - the ordinary shape with `η_𝔮(rec(ϖ⁻¹)) = U_𝔮` → §6.16, second bullet, with §6.15's `rec`;
  - `χ` and `ε` as Galois characters → §6.15, via ClassFieldTheory Layers 11–12.
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting and PadicFamilies. The Hilbert Hida families and eigenfamilies belong to PadicFamilies (§§5.10–5.15) and their Galois representations to this roadmap (§§6.15–6.16). ClassicalSerreModularity §I.1's representation of the nearly ordinary Hecke algebra at an absolutely irreducible maximal ideal is a different object. GL2ModularityLifting shares nothing.

Source independence: changed passages only. I compared 6 passages with 1 source (DKV16): Theorem 4.1, (25)–(27), (51), (53), and the conventions of p. 833 for `p = 2` and for ramified primes. Nothing is shared beyond formulas and the clauses of the theorem that the mathematics forces; the longest common run is the Frobenius-polynomial clause, about 9 tokens, worded as §6.15 already words it on `main`. Largest share in the changed text: DKV16, 2 of 2 locators. Arrangement not compared: the diff adds no layer.

Research link: §§6.15–6.16 are the Hida–Wiles Λ-adic representations of Hilbert Hida eigenfamilies that Dasgupta–Kakde–Ventullo (Ann. of Math. 2018, Theorem 4.1) use to prove the Gross–Stark conjecture. Layers 4–5 are Skinner–Wiles's residually reducible and nearly ordinary lifting theorems (1999, 2001). Rests on the README and DKV16 §§1, 4.

## Not verifiable

- Wiles, *On ordinary λ-adic representations associated to modular forms*, Invent. Math. 94 (1988), Theorems 2 and 4, which DKV cite for Theorem 4.1: the DOI resolves only to Springer's paywall (recorded as uncertified), so its coverage of `p = 2` could not be read.

## Source issues

- **Misprint** in DKV16 at §3.1, p. 847: the source says the weight-`k` specialization has level `𝔫p`; it should carry `4` at `p = 2` and even `k`, since `χω^{1−k}` then needs modulus divisible by 4 (level 28, not 14, for `χ₋₇` over ℚ); affects nothing.

## For the human reviewers

- none
