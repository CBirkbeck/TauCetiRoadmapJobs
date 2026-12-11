# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 61 changed lines since `32c9f79`. The change adds the supplier section §K0.8 (transport of systems of parameters along local homomorphisms) and one line under Downstream consumers; the folder's text is the same as at the head of the previous review. I recomputed the criterion, its four cases and every Check, opened each cited Tau Ceti and Mathlib declaration at the pins, read the consumer's use in DirectSummandsAndBigCohenMacaulay §4.7, and checked ownership and the supply direction. The section is correct as stated and nobody else states it. No findings; accepted with two small corrections (the consumer line names a finite-map use that §4.7 does not make; one declaration K0.8 names is absent at the Tau Ceti commit the supplier contracts name), neither blocking; nothing is left for a human to decide.

## C01 — The added consumer line says DirectSummandsAndBigCohenMacaulay uses the finite-map case in its §4.7, but §4.7 does not use it

A reader who follows the line to §4.7 looking for the finite-map transport will not find it. The added Downstream consumers line (README line 2080) reads "consumes K0.8 for the transport of systems of parameters along completion, quotients, finite maps and flat maps in its §4.7". In the consumer's README at this head, the proof route of §4.7 (`TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/README.md`, line 744) cites K0.8 for the quotient `B/P` with `dim B/P = dim B`, for the completion `B̂`, and for the flat local map `B → B′`; no section there cites K0.8 for a finite map. The finite case appears only in that roadmap's supplier contract for K0.8 (line 1389).

The smallest repair is "along completion, quotients and flat maps in its §4.7". If the finite case is meant for another section of the consumer, the line could name it.

## C02 — K0.8 names `TauCeti.IsSystemOfParameters`, which the Tau Ceti commit named in the supplier contracts does not have

An implementer who reads the contracts' heading "From Tau Ceti (pinned at `2fd255d…`)" and looks there for the declarations of K0.8's Needs line (README line 761) does not find the first two: `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean` does not exist at `2fd255d`; it exists at the repository's pin `f98bd9c`, where I opened `IsSystemOfParameters`, `exists_pow_le` and `eq_nil_of_ringKrullDim_eq_zero`. The other three modules K0.8 uses (`TauCeti.RingTheory.AdicCompletion.LocalRing`, `TauCeti.RingTheory.KrullDimension.Integral`, `TauCeti.RingTheory.KrullDimension.Fiber`) exist at both commits, but none of the four is listed under "From Tau Ceti".

One entry added inside that list would repair both: the four modules with the declarations K0.8 uses, and the commit (`f98bd9c`) at which `TauCeti.RingTheory.LocalRing.SystemOfParameters` is read. The heading and the old entries stay as they are.

## Previous findings

- The previous review (at `f451ded`) had no findings. Its two non-blocking remarks stand, since the folder's text has not changed: the consumer line (C01 here) and the missing contract entry (its format note, now C02 with the pin observation).

## Verified sound

`k` is a field. "SOP" means `TauCeti.IsSystemOfParameters`: a list of length `dim` whose ideal has radical the maximal ideal.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| K0.8 criterion (`rad φ(𝔪)S = 𝔫`, `dim S = dim R`) | `k⟦x⟧→k⟦y⟧`, `x↦y³`; `x↦0`; `R=k`, `S=k[t]/t²`; `d=0` | `rad(y³)=(y)`, dims `1=1`; `rad 0=0≠(y)`; `rad 0=(t)`, dims `0=0` | `(y³)` SOP; `(0)` not SOP, hypothesis fails; `[]` SOP | Agrees; `φ(𝔪)⊆𝔫` so `φ` local | — |
| K0.8 completion case | `ℤ_(p)`, `(p)`; `k[x,y]_(x,y)`, `(x²,y)` | `𝔪R̂=pℤ_p`, dims `1=1`; `(x,y)`, `2=2` | `(p)` SOP of `ℤ_p`; `(x²,y)` SOP of `k⟦x,y⟧` | Agrees; `maximalIdeal_eq_map_of_le`, `ringKrullDim_eq` need `I≤𝔪`, Noetherian | — |
| K0.8 quotient case | `R=k⟦x,y,z⟧/(xy,xz)`; `I=(x)`, `(y,z)`, `R` | `dim R/I = 2, 1, ⊥` | SOP kept; fails (length 2 > 1); excluded since `⊥≠2` | Agrees | — |
| K0.8 finite case | `k⟦u,v⟧→k⟦x,y⟧`, `u↦x²`, `v↦y²`; `k⟦x⟧→k` | fibre `k[x,y]/(x²,y²)` Artinian local nonzero; dims `2=2`; `1≠0` | `(x²,y²)` SOP; `(0)` of length `1>0` not SOP | Agrees; `𝔪S≠S` by Nakayama | — |
| K0.8 flat case | `k⟦x⟧→k⟦x⟧[y]/(y²)`; `k⟦x⟧→k⟦x,y⟧`; `k→k⟦y⟧` | `𝔪S=(x)`, `rad=(x,y)=𝔫`; `rad(x)≠𝔫`; `rad 0≠(y)` | dims `1=1+0`, `(x)` SOP; `2=1+1`; `1=0+1`, `[]` not SOP | Agrees; formula needs `S` Noetherian, local hom, going down: all stated | — |
| K0.8 Check 1 | `R/(x+y,z)` | `z=0`, `y=−x`, `xy=−x²` | `k⟦x⟧/(x²)`, length 2; images `(x,0)` in `k⟦x⟧`, `(y,z)` in `k⟦y,z⟧` | True | — |
| K0.8 Checks 2–4 | `x↦0`; `k→k⟦y⟧`; `k⟦x⟧→k`; `dim 0` | `rad(0)=0`; fibre dim `1`; length `1`; `[]` | `≠(y)`; `[]` length `0≠1`; `>0`; nilradical `=𝔫` in dim 0 | True | — |
| Consumer line, README 2080 | DirectSummandsAndBigCohenMacaulay §4.7 at this head | Claimed: completion, quotients, finite, flat | Cited there: `B/P`, `B̂`, flat `B→B′` | Overstated | C01 |
| K0.8 Needs against the contracts' named commit | 4 Tau Ceti modules at `2fd255d` and `f98bd9c` | at `2fd255d`: 3 of 4 present | at `f98bd9c`: 4 of 4 | Pointer incomplete | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| K0.8 (Needs) | no roadmap; Tau Ceti and Mathlib declarations only | yes, all at the repository's pins | yes | `exists_pow_le` needs Noetherian `R`; fibre formula needs Noetherian local `S`, `IsLocalHom`, `HasGoingDown` |
| Downstream consumers (line 2080) | DirectSummandsAndBigCohenMacaulay §4.7 | yes | partly | three of the four cases used there (C01) |

- Downstream use: DirectSummandsAndBigCohenMacaulay §4.7 (1), (2), (4), 3 clauses: SOP of `B` to `B/P` with equal dimension → K0.8 quotient case; to `B̂` → completion case; to flat `B′` with `m_B B′ = m_{B′}` → flat case.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 8, in `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`, `TauCeti/RingTheory/AdicCompletion/LocalRing.lean`, `TauCeti/RingTheory/KrullDimension/Integral.lean`, `TauCeti/RingTheory/KrullDimension/Fiber.lean`, `Mathlib/RingTheory/Artinian/Module.lean`, `Mathlib/RingTheory/Ideal/GoingDown.lean`.
- Duplication by object: Mathlib has no system-of-parameters notion; Tau Ceti uses `IsSystemOfParameters` in three files, none with a transport lemma. On main only DirectSummandsAndBigCohenMacaulay speaks of the transport, as the request this section answers.
- Placement: `### K0.8` follows the layer's last unit `### K0.7`, before `### Examples`; 61 insertions, no deletion; no record line, gap wording or HTML comment; the Needs line cites no roadmap.
- Supply direction: this roadmap precedes DirectSummandsAndBigCohenMacaulay in the merge order; both are on main. Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note of form on the bare `import Mathlib`). Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else. The diff changes no Lean declaration, so signatures and padding are as before.
- Pull request text: the row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay", "README files only", and "No existing statement of a supplier is moved or renumbered" agree with the head. No change outside the pull request's own folders.
- Seeded sample: none of the sampled targets lies in the changed or affected text; the changed section has no source locator and is derived from the cited declarations, checked above.

Overlap check: read DeformationAndDerivedPatchingAlgebra, DirectSummandsAndBigCohenMacaulay, SchemeAndStackFoundations (the results list is empty); the transport of systems of parameters is owned only here (§K0.8); nothing else shared. The open pull requests listed as changing this roadmap conflict only in K3SurfacesAndSymplecticBoundedness, and the description states the order for this folder.

Source independence: changed passages only; 5 passages compared with 2 texts (stacks Lemmas 10.112.7 and 15.44.1 and Proposition 10.60.9; the docstrings of the four pinned Tau Ceti modules), none shared beyond what the mathematics forces; largest share cesnavicius, about 38 locators against about 37 for stacks; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passages. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
