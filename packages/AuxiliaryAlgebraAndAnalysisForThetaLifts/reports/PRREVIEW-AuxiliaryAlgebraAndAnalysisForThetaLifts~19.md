# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `2580282`: the overview's sentence on what 1.2 gives in IdelicReciprocityCountsAndCyclotomicClassGroups, together with the pull request's title and description read against this head. Accepted with no finding: the new sentence agrees with 1.2 here and with 4.1 (5) and 4.4 of the consumer as it is at this head. No small correction; the two format notes of the previous review, on untouched text, stand and do not block. For the human reviewers: Serre (1977) and Amitsur (1980) could not be read.

## N01 — The Origin of 1.1 would be clearer as "equation (1.5), p. 14" of Chenevier

"2014, (1.5)" (line 97) is Amitsur's formula, Chenevier's equation (1.5) on p. 14. Chenevier also has a section 1.5, and IntegralHeckeAndGaloisDeterminants §0.5 cites his §1.10 for the same formula, so the bare "(1.5)" can be read as a section. Untouched by the change.

## N02 — Untouched text: the Origins of 2.2 and 4.2 cite Tamagawa (1963) without a theorem or page

A theorem or page number would let a reader find the commutativity statement that is meant.

## Previous findings

The previous review (of `2580282`) had no finding (no R-numbered remark) and no small correction. Its format notes:

- N01 — not repaired: the Origin of 1.1 still reads "2014, (1.5)"; stands as N01.
- N02 — not repaired: the Origins of 2.2 and 4.2 are unchanged; stands as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Overview, bullet on 1.2 (changed): 1.2 carries the vanishing of the dual Selmer group strict at split primes from projective modules to all of `𝒞`; in the formal proof, exact counts of trivialised cocycles | The consumer's 4.4 (a), (b) and its method; `n = 1 = χ_l(z)` | `#Triv(V) = #V^{#ι+1}·#H¹_{F_ι^⊥}(V^*)/#H⁰(V^*)`; with `H⁰(V^*) = 0`: `#Triv(W)/#W^{#ι+1} = 1` ⇔ `H¹_{F_ι^⊥} = 0`; ratio `1` on Higman-projective `W` by (a), multiplicative, so `1` on all `W` with `(l, U, z, 1)` | the sentence says what 4.4 does with 1.2 |
| Same bullet, the class "killed by `ℓ`, a central element fixes no non-zero vector" | 1.2's `𝒞`; the consumer's 4.1 (5), `(l, U, z, 1)`, `[z, g] ∈ U` | `ρ(z) − 1` injective, `l·W = 0`, `U` trivial, `z` central in `Δ = G_K/U`: the same class for `R[G_K/U]` | agrees |
| 1.2 (cited by the changed text) | `Δ = ℤ/6`, `ℓ = 3`, `z` of order 2; `Δ = ℤ/3`, `z` a generator; `Δ` of order prime to `ℓ` | `ℤ/6`: one simple `S` (sign) in `𝒞`, projective cover of length 3, `φ(S)³ = 1` so `φ(S) = 1` in `ℚ_{≥0}`, Cartan block `(3)`; `ℤ/3`: `(z−1)³ = 0`, `𝒞 = {0}`; prime to `ℓ`: all projective, nothing to carry | true on each |
| Description, row and sentence for this folder | *Needs:* lines at this head | 1.1: IntegralHeckeAndGaloisDeterminants; 1.2: ModularInduction §0.4, §1.3, §4.7; ModularCharactersAndBlocks on 0 lines; 0 Lean declarations changed | description agrees with the head |

The rows for the untouched statements (1.1, 1.3, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2) stand as in the previous review, of `2580282`.

- The change since `2580282`: 3 lines inserted and 2 deleted in the README's overview (the bullet on 1.2); `Suggested.lean` unchanged, so the 12 signatures and the one-tactic probe stand.
- Cross-roadmap citations resolved at this head (3): IdelicReciprocityCountsAndCyclotomicClassGroups 4.1 (5) (the trace condition, citing §1.2 here), 4.4 (method, statements (a), (b), *Needs:* naming §1.2 here), §3.1 (discrete modules). The line of 1.2 "the form in which the family applies the statement (… 4.4)" agrees with them.
- Source locators checked against the text: none in the changed passage (it cites no source). Seeded sample: only 1.2 is touched by the change, through the overview; its row is above.
- Library declarations opened at the pins: none new; the changed passage names no declaration.
- Pull request text: the title, the table row and the sentence for this folder agree with the head; the changed bullet is not something the description describes. The quoted description is cut before its end; what follows the cut was not read. The family index's entry for this roadmap is unchanged and holds.
- Dependency check: `depcheck: 49 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. Every automatic check passed. Outside the 25 folders of the family and the family index the pull request changes nothing.
- Overlap check: read ShortGRH (the family index), CongruencesOfTwistedThetaLifts and GaloisRepresentationsOfUnitaryEigenforms; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Record against the merge base: 4 layers at the base and at the head, none removed, retitled or added; the change touches no layer.

Source independence: changed passages only; 1 passage compared (the overview's bullet on 1.2, against 4.4 of IdelicReciprocityCountsAndCyclotomicClassGroups, which it summarises in other words), with 0 sources, none shared; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared, no layer being added, removed or reordered. Serre (1977) and Amitsur (1980) could not be read.

Research link: the roadmap collects auxiliary inputs of [ShortProof], the formal proof of a zero-free half-plane for Dirichlet L-functions: 1.1 rests on Amitsur's formula (Amitsur 1980; Chenevier 2014), 1.2 and 4.1 on the modular Artin theorem and the Cartan map (Serre 1977), 2.2 on Gelfand's trick (Tits 1979). Rests on the README and on Chenevier.

## Not verifiable

- Amitsur, *On the characteristic polynomial of a sum of matrices* (1980), in the Origin of 1.1: paywalled and not in the sources cache (untouched text).
- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, in the Origins of 1.2 and 4.1: a paywalled book, not in the sources cache (untouched text).
- Tits (1979, 3.3.3) and Tamagawa (1963), in the untouched Origins of 2.2 and 4.2: not in the sources cache, not read.

## Source issues

- none

## For the human reviewers

- **Not tested:** Serre (1977, Theorem 35), cited in the Origins of 1.2 and 4.1, and Amitsur (1980), cited in the Origin of 1.1, could not be read legally; their wording was compared only through Chenevier (2014) and the supplier roadmaps.
