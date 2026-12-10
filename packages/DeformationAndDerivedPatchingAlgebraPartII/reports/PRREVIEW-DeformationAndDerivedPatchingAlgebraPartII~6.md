# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 61 changed lines since `32c9f79`. The change adds the supplier section §K0.8 (transport of systems of parameters along local homomorphisms) and one line under Downstream consumers. I checked the criterion and its four cases (completion, quotients, finite maps, flat maps), every Check, the cited Tau Ceti and Mathlib declarations at the pins, the consumer's use in DirectSummandsAndBigCohenMacaulay §4.7, ownership and the supply direction. The section is correct as stated: a trial Lean proof of the criterion closes at the pins with no Noetherian hypothesis on the target, and nobody else states it. No findings; accepted with one small correction (the added consumer line names a finite-map use that §4.7 does not make) and one format note; nothing is left for a human to decide.

## C01 — The added consumer line says DirectSummandsAndBigCohenMacaulay uses the finite-map case in its §4.7, but §4.7 does not use it

A reader who follows the line to §4.7 looking for the finite-map transport will not find it there. The line is the added Downstream consumers line (README line 2080): "consumes K0.8 for the transport of systems of parameters along completion, quotients, finite maps and flat maps in its §4.7". In the consumer's README at this head, the proof route of §4.7 (`TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/README.md`, line 744) cites K0.8 three times: for the quotient `B/P` with `dim B/P = dim B`, for the completion `B̂`, and for the flat local map `B → B′`. No section of that roadmap cites K0.8 for a finite map. Its change-of-rings statement along finite injective maps (§0.4, line 173) cites only §K0.3 (line 184). The finite case does appear in its supplier contract for K0.8 (line 1389).

The smallest repair is "along completion, quotients and flat maps in its §4.7". If the finite case is meant for another section of the consumer, the line could name that section as well.

## N01 — The Tau Ceti modules that K0.8 uses are missing from "From Tau Ceti" under the supplier contracts

K0.8's Needs line names declarations from four Tau Ceti modules that the contract list does not mention: `TauCeti.RingTheory.LocalRing.SystemOfParameters`, `TauCeti.RingTheory.AdicCompletion.LocalRing`, `TauCeti.RingTheory.KrullDimension.Integral` and `TauCeti.RingTheory.KrullDimension.Fiber`. One entry naming them, added inside that list, would keep the contracts complete.

## Previous findings

- R01 (K3.5's Needs line omitted the non-affine blow-up): repaired. "Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase` and `AlgebraicGeometry.Scheme.IdealSheafData.blowupChart` with `isPullback_blowupChart` … for the blow-up `b'` of the non-affine scheme `Bl_I(Spec R)` along `J𝒪`"; the contract ends "K3.5 uses the blow-up of the non-affine scheme `Bl_I(Spec R)` along `J𝒪` and its charts."
- R02 (usage lines for the suppliers of K3): repaired. StableReduction Layer 4 is now "Used in K3.3, K3.6 and K4."; K3's Dependencies read "SchemeAndStackFoundations §§0.17–0.18 and §4.11", without §0.3.

## Verified sound

`k` is a field. "SOP" means `TauCeti.IsSystemOfParameters`: a list of length `dim` whose ideal has radical the maximal ideal.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| K0.8 criterion (`rad φ(𝔪)S = 𝔫`, `dim S = dim R`) | `k⟦x⟧→k⟦y⟧`, `x↦y²`; `x↦0`; `R=k`, `S=k[t]/t²`; non-Noetherian `S=k[t^{1/2^∞}]/(t)` | `rad(y²)=(y)`, dims `1=1`; `rad 0=0≠(y)`; `rad 0=(t)`, dims `0=0`; nil `𝔫`, dim `0` | `(y²)` SOP; `(0)` not SOP (hypothesis fails); `[]` SOP; `[]` SOP | Agrees; trial Lean proof closes at the pins, no Noetherian `S` | — |
| K0.8 completion case | `R=k[x,y]_(x,y)`, `(x,y²)`; `ℤ_(p)`, `(p)` | `𝔪R̂=(x,y)`, `dim 2=2`; `pℤ_p`, `1=1` | `(x,y²)` SOP of `k⟦x,y⟧`; `(p)` SOP of `ℤ_p` | Agrees; derived in Lean from the criterion | — |
| K0.8 quotient case | `R=k⟦x,y,z⟧/(xy,xz)`, `I=(x)`, `I=(y,z)`, `I=R` | `dim R/I = 2, 1, ⊥` | first is SOP; second fails as the Check says; `I=R` excluded by `⊥≠2` | Agrees | — |
| K0.8 finite case | `k⟦u,v⟧→k⟦x,y⟧`, `u↦x²`, `v↦y²`; `k⟦x,y⟧/(xy)→k⟦y⟧`; `k⟦x⟧→k` | fibre `k[x,y]/(x²,y²)` Artinian local; dims `1=1`; `1≠0` | `(x²,y²)` SOP; `(x+y)↦(y)` SOP; `(0)` length `1>0` | Agrees; local automatically | — |
| K0.8 flat case (radical, not equality) | `k⟦x⟧→k⟦x⟧[y]/(y²)`; `k⟦x⟧→k⟦x,y⟧`; `k→k⟦y⟧` | `𝔪S=(x)≠𝔫`, `rad=(x,y)`; `rad(x)≠𝔫`; `rad 0≠(y)` | dims `1=1`, `(x)` SOP; dims `1≠2`, not SOP; `0≠1`, `[]` not SOP | Agrees; radical hypothesis needed and sufficient | — |
| K0.8 Check 1 | `R/(x+y,z)` with `x+y`, `z` | `z=0`, `y=−x`, `xy=−x²=0` | `k⟦x⟧/(x²)`, finite length; images `(x,0)` in `k⟦x⟧`, `(y,z)` in `k⟦y,z⟧` | True | — |
| K0.8 Checks 2–4 | `x↦0`; `k→k⟦y⟧`; `k⟦x⟧→k`; dimension `0` | `(0)`, `rad 0=0`; fibre dim `1`; length `1`; `[]` | `≠(y)`; not SOP; `>0`; only SOP (`eq_nil_of_ringKrullDim_eq_zero`, `isSystemOfParameters_nil_iff`) | True | — |
| Consumer line, README 2080 | DirectSummandsAndBigCohenMacaulay §4.7 route and Needs at this head | Claimed: completion, quotients, finite, flat | Cited: `B̂`, `B/P`, flat `B→B′`; no finite use in §4.7 | Overstated | C01 |
| Sample: Catenarity from dualizing complexes (untouched) | stacks line 193317 (0A7Z), 193335 (0A80) | Lemma 47.17.3: `δ` a dimension function; 47.17.4: universally catenary, finite dimension | README's statement and both tag numbers | Supported | — |
| Headline: Schenzel's bound | `R=k⟦x,y⟧/(x²,xy)`, `[y]`, `d=1` | `H⁰_𝔪=(x)≅k`, `a(R)=𝔪`; `R⟨y^∞⟩=(x)` | `𝔪·(x)=(x²,xy)=0` | Agrees | — |
| Headline: Kawasaki's theorem and depth bound | same `R`, `[y]`, `I=(y)` | chart `R[(y)/y]` = image of `R` in `R_y`; `x↦0` | `k⟦y⟧`, CM of depth `1 ≥ s=1` | Agrees | — |
| Headline: Huckaba's example | `(x³)·(x³,y⁷)` against `(x³,y⁷)` in a domain | `x³` a nonzerodivisor, invertible factor | equal chart rings `R[(x³)J/(x³a)]=R[J/a]` | Agrees | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| K0.8 (Needs) | no roadmap; Tau Ceti `IsSystemOfParameters`, `exists_pow_le`, `AdicCompletion.maximalIdeal_eq_map_of_le`, `AdicCompletion.ringKrullDim_eq`, `ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, flat dimension formula; Mathlib `IsArtinianRing.of_finite`, `Algebra.HasGoingDown.of_flat` | yes, all at the pins | yes | hypotheses: `I ≤ 𝔪`, `I.FG`; `IsIntegral`, `FaithfulSMul`; Noetherian local `S`, local hom, going down |
| Downstream consumers (line 2080) | DirectSummandsAndBigCohenMacaulay §4.7 | yes | partly | §4.7 uses three of the four cases (C01) |

- Downstream use: DirectSummandsAndBigCohenMacaulay §4.7 (1), (2), (4), 3 clauses: SOP of `B` to `B/P` with `dim B/P = dim B` → K0.8 quotient case; to `B̂` → K0.8 completion case; to `B′` flat with `m_B B′ = m_{B′}`, `B′` Noetherian → K0.8 flat case. Its contract's finite injective case → K0.8 finite case (injective gives equal dimension).
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean` (`IsSystemOfParameters`, `exists_pow_le`, `eq_nil_of_ringKrullDim_eq_zero`, `isSystemOfParameters_nil_iff`; no Noetherian hypothesis in the definition); `TauCeti/RingTheory/AdicCompletion/LocalRing.lean`; `TauCeti/RingTheory/KrullDimension/Integral.lean`; `TauCeti/RingTheory/KrullDimension/Fiber.lean`; `Mathlib/RingTheory/Artinian/Module.lean`; `Mathlib/RingTheory/Ideal/GoingDown.lean`.
- Duplication by object: neither Mathlib nor Tau Ceti at the pins has a transport lemma for systems of parameters (Mathlib has no `SystemOfParameters`; Tau Ceti uses `IsSystemOfParameters` only in its own file and `CohenMacaulay/Big.lean`). No roadmap on main or at an open head states it. K0.3 states secant lists, not transport.
- Placement: the unit is appended at the end of Layer K0 as `### K0.8`, after the last unit `### K0.7`, with the next free id. No existing line changed; no gap wording, HTML comment or record line. The Needs line cites no roadmap.
- Supply direction: both roadmaps are on main, and this roadmap is earlier in the merge order than DirectSummandsAndBigCohenMacaulay. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: every check passed, including the targeted build; the only note was the bare `import Mathlib` (form). Elaboration: `lake env lean` on `Suggested.lean` exits 0 with exactly 9 `sorry` warnings. The diff changes no Lean declaration, so the earlier signature and padding results stand. Trial proof: the K0.8 criterion and its completion case are proved without `sorry` against the pinned Tau Ceti.
- Pull request text: the description's row for this folder (§K0.8, for DirectSummandsAndBigCohenMacaulay), "README files only", and "entries added to their own lists" all agree with the head. No section is removed or renumbered and no supplier is added or dropped.
- Seeded sample: "Transport of systems of parameters" is the only sampled target in the change; it has no source locator, and its derivation from the cited declarations was checked as above. The other sampled targets lie in untouched text that the change does not affect; Catenarity was spot-checked.

Overlap check: read DeformationAndDerivedPatchingAlgebra, DirectSummandsAndBigCohenMacaulay and SchemeAndStackFoundations (the open and main vocabulary lists; the results list is empty). The one object of the change, the transport of systems of parameters, is owned only here (§K0.8). DeformationAndDerivedPatchingAlgebra §1.10 supplies the flat residue extension, not the transport, and SchemeAndStackFoundations treats only regular systems of parameters. Nothing else is shared. #4172 and #4628 also change this roadmap; they conflict with this pull request only in K3SurfacesAndSymplecticBoundedness, and the description states the order.

Source independence: changed passages only. 5 passages were compared with 2 texts (stacks Lemmas 10.112.7 (00ON), 15.44.1 (07NV) and 10.60.9 (00KQ); the pinned Tau Ceti docstrings of the four modules): none shared beyond formulas and a definition the mathematics forces. Largest share of locators: cesnavicius (about 38 locators, against about 37 for stacks), as in earlier reviews. The diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), which Layers K2–K4 state, is the input to Macaulayfication of Noetherian schemes in Česnavičius (2018), §3. §K0.8 serves the reductions for big Cohen–Macaulay algebras after André (2018) in DirectSummandsAndBigCohenMacaulay §4.7. This rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passages. The earlier items (kawasaki1999; schenzel1982 and huneke1982, settled as uncertified) are in untouched text and stand.

## Source issues

- none

## For the human reviewers

- none
