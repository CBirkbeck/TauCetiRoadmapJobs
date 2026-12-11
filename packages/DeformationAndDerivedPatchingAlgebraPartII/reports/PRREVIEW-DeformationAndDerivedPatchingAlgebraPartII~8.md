# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at adeab3b)

**Verdict:** accepted

**Summary.** An incremental re-review of 17 changed lines since `9998ec0`: the consumer line under Downstream consumers and a new entry under "From Tau Ceti" for the declarations §K0.8 uses. Both earlier small corrections are repaired; I opened each of the seven declarations the new entry names at the repository's Tau Ceti pin and each description matches its hypotheses. No findings; accepted with one small correction (the consumer line now omits the consumer's §0.4, which uses the finite-map case of K0.8), not blocking. The title and description agree with this head for this folder; nothing is left for a human to decide.

## C01 — The consumer line names only §4.7, but DirectSummandsAndBigCohenMacaulay now also cites K0.8 in its §0.4, for the finite-map case

A reader of the Downstream consumers line (README line 2080) would conclude that the finite-map case of K0.8 has no consumer. The line reads "consumes K0.8 for the transport of systems of parameters along completion, quotients and flat maps in its §4.7", which is now true of §4.7. But at this head the consumer's §0.4 carries K0.8 on its Needs line (`TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/README.md`, line 184), and its law there, that a balanced big Cohen–Macaulay `B`-algebra is one over `A` for a finite injective local map `A → B` of Noetherian local rings of equal dimension, needs exactly the finite case: every system of parameters of `A` must map to one of `B`. The hypotheses of K0.8's finite case (`R` Noetherian local, `S` local, `φ` finite, `dim S = dim R`) cover that use.

The smallest repair is a clause at the end of the line: "…and flat maps in its §4.7, and along finite maps in its §0.4".

## Previous findings

- The previous review (at `9998ec0`) had no findings. Its two small corrections:
- C01 (consumer line names a finite-map use §4.7 does not make) — repaired: "along completion, quotients and flat maps in its §4.7"; the consumer's new §0.4 citation is C01 above.
- C02 (K0.8's declarations absent from the contracts and from the named commit) — repaired: the new "From Tau Ceti" entry lists the four modules, "read at the Tau Ceti commit `f98bd9c…`", with seven declarations.

## Verified sound

"SOP" means `TauCeti.IsSystemOfParameters`. `k` is a field.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Contract entry: `IsSystemOfParameters R xs`, `exists_pow_le`, `eq_nil_of_ringKrullDim_eq_zero` | Declarations at the pin; `k⟦x⟧` with `[x]`; `k[t]/t²` | Entry: length `= dim R`, `rad(xs) = 𝔪`; Noetherian for the power; `[]` in dim 0 | Library: fields `length_eq`, `radical_ofList_eq`; `[IsNoetherianRing R]`; `h0 : ringKrullDim R = 0`. `(x)¹ ⊆ (x)`; `[]`, `rad 0 = (t)` | Agrees | — |
| Contract entry: `maximalIdeal_eq_map_of_le`, `AdicCompletion.ringKrullDim_eq` | `ℤ_(p)`, `I = (p)`; `I = 0` | Entry: `I` f.g., `I ⊆ 𝔪`, `R` local; Noetherian for the dimension | Library: `(hI : I ≤ maximalIdeal R) (fg : I.FG)`; `[IsNoetherianRing R]`. `𝔪ℤ_p = pℤ_p`, dims `1 = 1`; `I = 0`: `R̂ = R` | Agrees | — |
| Contract entry: `ringKrullDim_eq_of_isIntegral_of_faithfulSMul` | `k⟦u⟧ → k⟦x⟧`, `u ↦ x²`; `k⟦x⟧ → k` | Entry: integral and injective | Library: `[Algebra.IsIntegral R S] [FaithfulSMul R S]`. dims `1 = 1`; second map not injective, `1 ≠ 0`, excluded | Agrees | — |
| Contract entry: fibre dimension formula | `k → k⟦y⟧`; `k⟦x⟧ → k⟦x⟧[y]/(y²)` | Entry: local hom of local rings, going down, `S` Noetherian | Library: `[IsLocalRing R] [IsLocalRing S] [IsNoetherianRing S] [IsLocalHom _] [Algebra.HasGoingDown R S]`. `1 = 0 + 1`; `1 = 1 + 0` | Agrees | — |
| Consumer line, README 2080 | Consumer §4.7 and §0.4 at this head | Claimed: completion, quotients, flat, in §4.7 | §4.7: `B/P`, `B̂`, flat `B → B′`. §0.4: finite injective local `A → B`, equal dimension | True of §4.7; §0.4 unnamed | C01 |
| K0.8 finite case, as used by the consumer's §0.4 | `k⟦u,v⟧ → k⟦x,y⟧`, `u ↦ x²`, `v ↦ y²` | `(u,v) ↦ (x²,y²)`, `rad = (x,y)`, length `2` | `dim = 2`; SOP | Covers the use | — |

The rows for the untouched statements stand as in the previous review, of `9998ec0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (line 2080) | DirectSummandsAndBigCohenMacaulay §4.7 | yes | yes | §0.4 also cites K0.8 and is not named (C01) |
| Exact supplier contracts, From Tau Ceti (new entry) | no roadmap; Tau Ceti declarations only | yes, at the pin `f98bd9c` | yes | all seven opened |

- Library declarations opened at the Tau Ceti pin `f98bd9c` (the commit of the lake manifest): 7, in `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`, `TauCeti/RingTheory/AdicCompletion/LocalRing.lean`, `TauCeti/RingTheory/KrullDimension/Integral.lean`, `TauCeti/RingTheory/KrullDimension/Fiber.lean`.
- Cross-roadmap citations resolved: 2 (the consumer's §4.7 and §0.4, at this head).
- Placement of the new lines: both lie inside the roadmap's own lists (consumers; suppliers); no statement, proof, instruction, gap wording or HTML comment; no existing unit moved or renumbered. Against the merge base: 76 insertions, 0 deletions, one heading added (`### K0.8`), no layer changed.
- Supply direction: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. This roadmap precedes DirectSummandsAndBigCohenMacaulay in the merge order; both are on main.
- Automatic checks: all passed (one note of form on the bare `import Mathlib`). Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else; no `set_option`. The diff changes no Lean declaration.
- Pull request text against this head, for this folder: the table row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay", "7 new units in 6 supplier roadmaps" (2+1+1+1+1+1), "No existing statement of a supplier is moved or renumbered; the other changes to suppliers are entries added to their own lists", and "Ten README files, and the `Suggested.lean` of SporadicOrders" (10 READMEs and 1 Lean file in the diff) agree. No file changes outside the ten folders the pull request owns. Sentences about the other folders are left to their reviews.
- Seeded sample: none of the sampled targets lies in the changed or affected text; the changed lines carry no source locator.

Overlap check: read DeformationAndDerivedPatchingAlgebra, DirectSummandsAndBigCohenMacaulay, SchemeAndStackFoundations (the results list is empty); the transport of systems of parameters is owned only here (§K0.8); nothing else shared. No cited id is dropped or defined only by an open revision; the open pull requests that change this pull request's folders conflict only in K3SurfacesAndSymplecticBoundedness, and the description states the order for this folder.

Source independence: changed passages only; 7 passages (the descriptions in the new contract entry) compared with 1 text (the docstrings of the four pinned Tau Ceti modules), none shared beyond what the mathematics forces; largest share cesnavicius, about 38 locators against about 37 for stacks; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §§0.4 and 4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passages. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
