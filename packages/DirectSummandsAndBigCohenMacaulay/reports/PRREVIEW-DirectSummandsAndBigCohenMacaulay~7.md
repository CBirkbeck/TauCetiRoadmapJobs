# Review of DirectSummandsAndBigCohenMacaulay (pull request #5319 at 9699a59)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines the folder changed since `9998ec0`: two README lines (the *Needs:* line of §0.4 and the Layer 0 Dependencies now cite DeformationAndDerivedPatchingAlgebraPartII §K0.8), and the generated progress and status files, which came in with the merge of `main` and equal `main`'s. The one point of the previous review that concerned the change (§0.4 used the finite-map transport without citing its owner) is repaired, and the supplier's consumer line now names §0.4 for finite maps. There is no finding. Two small corrections and one format note remain, all in untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts still carry three gaps inherited from `main`

`## Exact supplier contracts` keeps three "must provide" contracts: `gap:ramified-multielement-kummer` (line 1364, PerfectoidSpacesPartII RA.5), `gap:common-cohen-extension` (line 1383, DeformationAndDerivedPatchingAlgebra §1.10) and `gap:perfectoid-base-modification-domination` (line 1401, SchemeAndStackFoundations §4.12). None is a supplied section yet. Each would be stated in its supplier as a new section at the end of the layer that holds the cited unit and then cited, as this pull request does for §K0.8; a statement special to this roadmap would be stated here instead. This does not block.

## C02 — Untouched text: §§0.3–0.4 do not name the pinned Tau Ceti predicates that realise them

The pinned Tau Ceti declares `TauCeti.IsSystemOfParameters` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`: length equal to the Krull dimension, radical of the generated ideal equal to the maximal ideal) and `Module.IsBigCohenMacaulay`, `Module.IsBalancedBigCohenMacaulay` (`TauCeti/RingTheory/CohenMacaulay/Big.lean`). The README names none of them, while §K0.8, which §0.4 now cites, is stated on the first; `Suggested.lean` defines `ParameterSystem` and `BalancedBigCM` afresh. An implementer may build a second copy of predicates the library has. The smallest repair is an `*In Tau Ceti:*` line in §0.3 and in §0.4 naming these declarations.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction

For example "ANDRE18B line 641" in §0.4 (line 164). A reader holding the paper cannot resolve them; a printed locator already stands beside each, so they could be dropped.

## Previous findings

- C01 (§0.4 does not cite §K0.8) — repaired: "*Needs:* §0.3; DeformationAndDerivedPatchingAlgebraPartII §K0.3 (parameter systems); DeformationAndDerivedPatchingAlgebraPartII §K0.8 (transport of parameter systems)." (line 184); the Layer 0 Dependencies (line 316) list it too.
- C02 (three inherited gaps) — not repaired: lines 1364, 1383, 1401 unchanged; C01 above, not blocking.
- C03 (Tau Ceti predicates not named) — not repaired: §§0.3–0.4 unchanged; C02 above, not blocking.
- N01 (extraction line numbers) — not repaired: unchanged; N01 above.

The previous review raised no finding (R-numbered), so none is carried.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.4 change of rings (finite injective local A → B, equal dimension), via §K0.8 finite case | k⟦u,v⟧→k⟦x,y⟧, u↦x², v↦y²; ℤ_p→ℤ_p[√p]; control k⟦x⟧→k | (u,v)↦(x²,y²): radical (x,y), length 2 = dim 2. (p)↦(π²): radical (π), 1 = 1; π²C=C would give πC=C. Control: x kills k, dims 1≠0, not injective | law true; control excluded by injectivity | none |
| §K0.8 finite case as cited by §0.4 | hypotheses of §0.4 against §K0.8's | §0.4: finite, injective, local, Noetherian. §K0.8: finite, S local, dim S = dim R (holds when injective, by `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`) | covered; m_A C ⊆ m_B C ≠ C | none |
| Supplier's consumer line ("… flat maps in its §4.7, and along finite maps in its §0.4") | uses in this README | §4.7 route (line 744): quotient, completion, flat-local. §0.4 third law (line 173): finite injective | true | none |
| Supplier's added Tau Ceti contract lines | seven declarations at the pin `f98bd9c` | `exists_pow_le` needs Noetherian; `maximalIdeal_eq_map_of_le` needs I ≤ 𝔪, I f.g.; `ringKrullDim_eq` Noetherian, I ≤ 𝔪; fibre formula: local hom, going down, S Noetherian | each as described | none |

The rows of the previous review, of `9998ec0`, for untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes, `### K0.8` at this head (supplier addition of this pull request) | yes: finite homomorphism to a local ring of equal dimension; equal dimension when injective | added citation |
| §0.4 | DeformationAndDerivedPatchingAlgebraPartII §K0.3 | yes, bold label under `### K0.2` | yes: parameter lists through the secant dimension formula | unchanged |
| Layer 0 Dependencies | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes | yes (first row) | added entry |

- Source locators checked at the text, 3 (§0.4, the seeded target inside the changed passages): ANDRE18B Définition 4.1.1(2) with footnote 5, printed p. 84 (ANDRE18B line 641; running head "84" at line 617); ANDRE18B Remarque 4.2.1, printed p. 86 (ANDRE18B line 741), which is the change-of-rings use; BMPSTWW §2.2, p. 12 (BMPSTWW line 507). All support the statement. The other fourteen seeded targets lie in untouched text.
- Library declarations opened at the pin, 7: `TauCeti.IsSystemOfParameters`, `.exists_pow_le`, `.eq_nil_of_ringKrullDim_eq_zero` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`); `TauCeti.AdicCompletion.maximalIdeal_eq_map_of_le`, `.ringKrullDim_eq` (`TauCeti/RingTheory/AdicCompletion/LocalRing.lean`); `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` (`TauCeti/RingTheory/KrullDimension/Integral.lean`); `TauCeti.ringKrullDim_eq_ringKrullDim_add_ringKrullDim_quotient_map_maximalIdeal` (`TauCeti/RingTheory/KrullDimension/Fiber.lean`).
- Cross-roadmap citations resolved, 3 (the table above).
- Automatic checks: all passed; the bare `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/Suggested.lean` gives ten `declaration uses sorry` warnings (lines 88, 99, 108, 115, 124, 131, 149, 166, 219, 228) and nothing else; the file is unchanged since `9998ec0`.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record and text: against `main` the folder differs in README.md only (8 insertions, 8 deletions); no layer, heading or Lean declaration removed or retitled; nothing changed outside the pull request's ten named folders. The description's row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay" and "Every cited roadmap is on `main`" agree with the head; the other open pull requests that touch this pull request do not conflict in this folder.
- Overlap check: read PerfectoidSpacesPartII, PerfectoidQuotientsPartII, DeformationAndDerivedPatchingAlgebra; nothing shared. Transport of systems of parameters has the single owner DeformationAndDerivedPatchingAlgebraPartII §K0.8.
- Source independence: changed passages only; 2 passages (lines 184, 316) compared with 2 sources (ANDRE18B §4.1–4.2, BMPSTWW §2.2), none shared (both are citation lists); largest share ANDRE18B; no layer added, removed or reordered, so contents were not compared again.
- Research link: Layers 2–7 state André's direct summand and big Cohen–Macaulay existence theorems (André 2018), Bhatt's perfectoid proof and derived variant (Bhatt 2018), Heitmann–Ma weak functoriality (2018), and R⁺ results used by Bhatt–Ma–Patakfalvi–Schwede–Tucker–Waldron–Witaszek (2020); rests on the README's sources ANDRE18B, BHATT18, HEITMANNMA18, BMPSTWW.

## Not verifiable

- HH95, HH92 and BH93 are recorded as uncertified and cited by locator only; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
