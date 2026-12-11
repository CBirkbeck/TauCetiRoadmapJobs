# Review of DirectSummandsAndBigCohenMacaulay (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `32c9f79`. The change replaces the declared gap for transporting systems of parameters with citations of the new DeformationAndDerivedPatchingAlgebraPartII §K0.8; I checked that §K0.8 states each transport §4.7 uses (completion, quotient of equal dimension, flat local map with `m_B B′ = m_{B′}`), with hypotheses that cover each use, and that its general criterion has a short Lean proof against the pinned Tau Ceti. There is no finding. There are three small corrections (one in text the change affects: §0.4 uses the finite-map transport but still cites only §K0.3; two in untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — §0.4's change-of-rings law uses the finite-map transport that §K0.8 now supplies, but §0.4 does not cite §K0.8

The change makes §K0.8 the owner of all four transports: the supplier contract (line 1389) attributes "a finite injective local map R→B … a parameter system of R maps to one of B" to §K0.8, and the Scope paragraph (line 1295) says the same. §4.7 was repointed, §0.4 was not. Its third law (line 173: for a finite injective local map A → B of Noetherian local rings of the same dimension, a balanced big Cohen–Macaulay B-algebra is one for A) needs exactly that transport, while its *Needs:* line (line 184) and the Layer 0 Dependencies (line 316) cite only §K0.3, which states secant lists and no transport. An implementer following §0.4's citations does not find the input.

Add "DeformationAndDerivedPatchingAlgebraPartII §K0.8 (transport of parameter systems)" to the *Needs:* line of §0.4 and to the Layer 0 Dependencies. The law itself is true: for `k⟦u, v⟧ → k⟦x, y⟧`, `u ↦ x²`, `v ↦ y²`, the system `(u, v)` maps to `(x², y²)`, of radical `(x, y)` and length 2 = dim, and `m_A C ⊆ m_B C ≠ C`.

## C02 — Untouched text: the supplier contracts still carry three gaps inherited from `main`

`## Exact supplier contracts` keeps three "must provide" contracts: `gap:ramified-multielement-kummer` (line 1364, PerfectoidSpacesPartII RA.5), `gap:common-cohen-extension` (line 1383, DeformationAndDerivedPatchingAlgebra §1.10) and `gap:perfectoid-base-modification-domination` (line 1401, SchemeAndStackFoundations §4.12). None is a supplied section yet. In a separate pull request each would be stated in its supplier as a new section at the end of the layer that holds the cited unit and then cited, as this pull request does for §K0.8; a statement special to this roadmap would be stated here instead. This does not block.

## C03 — Untouched text: §§0.3–0.4 and `Suggested.lean` do not name the pinned Tau Ceti predicates that realise them

The pinned Tau Ceti declares `TauCeti.IsSystemOfParameters` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`: length equal to the Krull dimension, radical equal to the maximal ideal) and `Module.IsBigCohenMacaulay`, `Module.IsBalancedBigCohenMacaulay` (`TauCeti/RingTheory/CohenMacaulay/Big.lean`: `M ≠ 𝔪M` and every system of parameters weakly regular). The README names none of them, and line 1297 lists what Tau Ceti supplies without them. `Suggested.lean` (lines 61–73) defines `ParameterSystem` and `BalancedBigCM` afresh; `ParameterSystem R xs ↔ TauCeti.IsSystemOfParameters R xs` has a five-line Lean proof at the pins (the membership conjunct is redundant), so an implementer may build a second copy of predicates the library has. §K0.8, newly cited here, is stated on the Tau Ceti predicate.

The smallest repair is an `*In Tau Ceti:*` line in §0.3 and in §0.4 naming these declarations.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction

There are 139 such citations (for example "ANDRE18B line 720" in §4.7, line 739). A reader holding the paper cannot resolve them; a printed locator already stands beside each, so they could be dropped.

## Verified sound

Previous findings: the previous review of this folder (at `f451ded`) raised none, so there was nothing to repair. Its small correction on §0.4 is not applied and is C01 again; the folder and the §K0.8 addition are byte-identical to that head (the two commits since touch only K3SurfacesAndSymplecticBoundedness and QWittVectors).

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.7 (1), quotient transport via §K0.8 | B = k⟦x,y,z⟧/(xy,xz), dim 2; P=(x); P=(y,z) | B/(x+y,z) ≅ k⟦x⟧/(x²). P=(x): image (y,z), length 2 = dim 2. P=(y,z): image (x,0), length 2 > dim 1 | holds exactly under dim B/P = dim B | none |
| §4.7 Check, B=ℤ₂⟦X,Y⟧/(2X,2Y) | system (2+X,Y) | quotient: Y=0, X=−2, 2X=−4=0, so ℤ₂/4. Mod (2): (X,Y) in 𝔽₂⟦X,Y⟧. Mod (X,Y): (2,0) in ℤ₂, length 2 > 1 | Check true | none |
| §4.7 (2), completion via §K0.8 | B = ℤ_(p); B = k[x,y]_(x,y)/(xy) | (p)↦(p), dims 1=1; (x+y)↦(x+y), quotient k⟦x⟧/(x²), dims 1=1 | holds | none |
| §4.7 (4), flat-local transport via §K0.8 | B = ℤ_p; B = 𝔽_p(t)⟦X⟧ | ℤ_p: B′=ℤ_p. Second: B′=k^perf⟦X⟧, m_B B′=(X)=m_{B′}, closed fibre k⊗_k k^perf a field, dims 1=1 | holds | none |
| §K0.8 criterion (rad φ(𝔪)S = 𝔫, dim S = dim R) | Lean proof at the pins; k⟦x⟧→k⟦y⟧, x↦0; k→k⟦y⟧ | proof via `exists_pow_le`, `Ideal.map_pow`, `radical_mono` elaborates with no message. x↦0: radical (0)≠(y). k→k⟦y⟧: 𝔪S=0, dim 0≠1 | criterion true; both controls fail a hypothesis | none |
| §K0.8 finite and flat cases | k⟦x⟧→k; ℤ_p→ℤ_p[√p] | finite: (x)↦(0), length 1 > dim 0, excluded by dim S = dim R. Flat: 𝔪S=(π²), radical (π), (p)↦(π²), dims 1=1 | covered; radical form wider than §4.7's equality | none |
| §0.4 change of rings (C01) | k⟦u,v⟧→k⟦x,y⟧, u↦x², v↦y²; k⟦x⟧→k | (u,v)↦(x²,y²), radical (x,y), dims 2=2. Second map not injective, dims 1≠0: excluded | law true; its input is §K0.8's finite case | cite §K0.8 |
| `ParameterSystem` vs `TauCeti.IsSystemOfParameters` (C03) | Lean proof at the pins; k⟦X⟧ with (X²), (1) | ⇒ drops membership; ⇐ membership from `le_radical` and the radical equation. (X²): both true; (1): both false | equivalent | name the declaration |
| Supplier contract, line 1389 | its four sentences against §K0.8 at this head | completion; prime P with dim R/P = dim R (§K0.8: any ideal); finite injective (§K0.8: dim kept when injective); flat with m_R R′ = m_{R′} | each covered | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes, `### K0.8` at this head | yes: completion, quotient with dim R/I = dim R, flat local with 𝔪S of radical 𝔫 | supplier addition of this pull request |
| §4.7 | DeformationAndDerivedPatchingAlgebraPartII §K0.3 | yes, bold label under `### K0.2` | yes: parameter lists through the secant dimension formula | unchanged |
| §4.7 | DeformationAndDerivedPatchingAlgebra §1.10 | yes, on `main` | yes: faithfully flat completed coefficient change C(k)→W(k^perf) with residue k^perf; adapter with `m_R R′ = m_{R′}`, complete Noetherian | unchanged citation in a changed line |
| Layer 4 Dependencies | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes | yes | added entry |
| Scope and ownership | DeformationAndDerivedPatchingAlgebraPartII §§K0.1, K0.3, K0.8 | yes | yes: §K0.8 transports along completion, quotients, finite and flat maps | accurate |
| Supplier contracts | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes | yes (row of the table above) | gap token and "must provide" line removed |

- Source locators checked at the text, 2 (both in §4.7, the one seeded target inside the changed passages): ANDRE18B §4.2, first paragraph, printed p. 86 (ANDRE18B line 720; running head "86" at line 699), which reduces to complete, reduced, p-torsion-free and then to W(k^perf) coefficients; ANDRE18B Théorème 0.7.1 and the paragraph after it on printed p. 75 (ANDRE18B lines 179–185). Both support the statement. The other fourteen seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pin, 10: `TauCeti.IsSystemOfParameters`, `.exists_pow_le`, `.eq_nil_of_ringKrullDim_eq_zero` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`); `TauCeti.AdicCompletion.maximalIdeal_eq_map_of_le`, `.ringKrullDim_eq` (`TauCeti/RingTheory/AdicCompletion/LocalRing.lean`); `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` (`TauCeti/RingTheory/KrullDimension/Integral.lean`); `TauCeti.ringKrullDim_eq_ringKrullDim_add_ringKrullDim_quotient_map_maximalIdeal` (`TauCeti/RingTheory/KrullDimension/Fiber.lean`; needs going down and Noetherian S, which the flat case of §K0.8 has); `Module.IsBalancedBigCohenMacaulay` (`TauCeti/RingTheory/CohenMacaulay/Big.lean`); Mathlib `IsArtinianRing.of_finite` (`Mathlib/RingTheory/Artinian/Module.lean`), `Algebra.HasGoingDown.of_flat` (`Mathlib/RingTheory/Ideal/GoingDown.lean`).
- Cross-roadmap citations resolved, 6 (the table above). A search by object of the roadmaps on `main` and at the open heads finds no other statement of the transports.
- Automatic checks: all passed; the bare `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/Suggested.lean` gives ten `declaration uses sorry` warnings (lines 88, 99, 108, 115, 124, 131, 149, 166, 219, 228) and nothing else. The file is unchanged since the merge base; no declaration lost a binder. The scratch probe (the §K0.8 criterion and the equivalence of C03) elaborates with no message.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. DeformationAndDerivedPatchingAlgebraPartII is at position 85 of the merge order, this roadmap at 235.
- Record: no layer, heading or Lean declaration removed or retitled (8 layers at the merge base and at the head). Since `32c9f79`, `main` changed in this folder only the generated progress and status files; a trial merge of the head with `main` is clean. Nothing changed outside the pull request's ten named folders. The supplier's added consumer line ("DirectSummandsAndBigCohenMacaulay consumes K0.8 … in its §4.7") is true.
- Title and description read against the head: the row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay", "Every cited roadmap is on `main`" and the shared-folder order "this pull request → #4628" for this folder agree with the head. The two other open pull requests that touch this pull request conflict only in K3SurfacesAndSymplecticBoundedness, not in this folder.
- Overlap check: read PerfectoidSpacesPartII, PerfectoidQuotientsPartII, DeformationAndDerivedPatchingAlgebra; nothing shared. The one object the change re-homes, transport of systems of parameters, has the single owner DeformationAndDerivedPatchingAlgebraPartII §K0.8, earlier in the merge order.
- Source independence: changed passages only; 5 passages (lines 744, 751, 856, 1295, 1389) compared with 1 source (ANDRE18B §0.7 and §4.2), none shared (they cite roadmaps and state transports in the roadmap's words); largest share ANDRE18B; no layer added, removed or reordered, so contents were not compared again.
- Research link: Layers 2–7 state André's direct summand and big Cohen–Macaulay existence theorems (André 2018), Bhatt's perfectoid proof and derived variant (Bhatt 2018), Heitmann–Ma weak functoriality (2018), and R⁺ results used by Bhatt–Ma–Patakfalvi–Schwede–Tucker–Waldron–Witaszek (2020); rests on the README's sources ANDRE18B, BHATT18, HEITMANNMA18, BMPSTWW.

## Not verifiable

- HH95, HH92 and BH93 are recorded as uncertified and cited by locator only; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
