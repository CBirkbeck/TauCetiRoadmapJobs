# Review of DirectSummandsAndBigCohenMacaulay (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `32c9f79`. The change replaces the declared gap for transporting systems of parameters with citations of the new DeformationAndDerivedPatchingAlgebraPartII §K0.8. That section states every transport §4.7 uses (completion, quotient of equal dimension, flat local map with `m_B B′ = m_{B′}`), with hypotheses that cover each use, and its general criterion proves in a few lines against the pinned Tau Ceti. There is no finding. There are three small corrections (one in text the change affects: §0.4 also uses the finite-map transport but still cites only §K0.3; two in untouched text: the three gaps inherited from `main`, and Tau Ceti predicates that §§0.3–0.4 do not name) and one format note. Nothing is left for a human to decide.

## C01 — §0.4's change-of-rings law uses the finite-map transport that §K0.8 now supplies, but §0.4 does not cite §K0.8

The change makes §K0.8 the owner of all four transports. The supplier contract (line 1389) now attributes "a finite injective local map R→B … a parameter system of R maps to one of B" to §K0.8, and the Scope paragraph (line 1295) says the same. §4.7 was repointed to §K0.8, but §0.4 was not. Its third law (line 173: for a finite injective local map A → B of the same dimension, a balanced big Cohen–Macaulay B-algebra is one for A) needs exactly that transport. Its *Needs:* line (line 184) and the Layer 0 Dependencies (line 316) cite only §K0.3, and §K0.3 states secant lists, not transports. An implementer who follows §0.4's citations will not find the input it needs.

Add "DeformationAndDerivedPatchingAlgebraPartII §K0.8 (transport of parameter systems)" to the *Needs:* line of §0.4 and to the Layer 0 Dependencies. The law itself is true: for `k⟦u, v⟧ → k⟦x, y⟧`, `u ↦ x², v ↦ y²`, the system `(u, v)` maps to `(x², y²)`, which is a system of parameters, and `m_A C ⊆ m_B C ≠ C`.

## C02 — Untouched text: the supplier contracts still carry three gaps inherited from `main`

The three gaps are in `## Exact supplier contracts`: `gap:ramified-multielement-kummer` (line 1364, PerfectoidSpacesPartII), `gap:common-cohen-extension` (line 1383, DeformationAndDerivedPatchingAlgebra §1.10) and `gap:perfectoid-base-modification-domination` (line 1401, SchemeAndStackFoundations). Each is a "must provide" contract, not a supplied section. For the third, SchemeAndStackFoundations §4.12 on `main` states modification domination only for Noetherian integral schemes, while the contract needs quasi-compact quasi-separated bases. In a separate pull request, each would be stated in its supplier as a new section at the end of the layer that holds the cited unit (PerfectoidSpacesPartII RA.5, DeformationAndDerivedPatchingAlgebra §1.10, SchemeAndStackFoundations §4.12) and cited, as this pull request does for §K0.8. A statement special to this roadmap would instead be stated here. This does not block.

## C03 — Untouched text: §§0.3–0.4 and `Suggested.lean` do not name the pinned Tau Ceti predicates that realise them

The pinned Tau Ceti declares three predicates that §§0.3–0.4 define again:

- `TauCeti.IsSystemOfParameters`, in `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`;
- `Module.IsBigCohenMacaulay` and `Module.IsBalancedBigCohenMacaulay`, in `TauCeti/RingTheory/CohenMacaulay/Big.lean`. Each states the same condition as §0.3 or §0.4, citing André, Définition 4.1.1.

The README names none of them. Line 1297 lists what Tau Ceti supplies without them. `Suggested.lean` (lines 61–73) defines `ParameterSystem` and `BalancedBigCM` afresh, so an implementer may build a second copy of predicates the library already has. Its `ParameterSystem` differs only by a redundant membership conjunct: `ParameterSystem R xs ↔ TauCeti.IsSystemOfParameters R xs` has a two-line Lean proof at the pins. §K0.8, newly cited here, is stated on the Tau Ceti predicate.

The smallest repair is an `*In Tau Ceti:*` line in §0.3 and in §0.4 naming these declarations. Optionally, the headlines in `Suggested.lean` could be stated against them, importing that Tau Ceti module, in place of the two local definitions.

## N01 — Untouched text: the README cites sources by line numbers of the worker's text extractions

There are 133 such citations on 71 lines (for example "ANDRE18B line 720" in §4.7, line 739, and "STACKS line 4296 in the flattening text" at line 1401). A reader cannot resolve them, and a printed locator already stands beside each one, so they could be dropped.

## Verified sound

Previous findings: the previous review of this folder raised none, so there was nothing to repair.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.7 (1), quotient transport via §K0.8 | B = k⟦x,y,z⟧/(xy,xz), dim 2; P = (x); P = (y,z) | (x+y,z): quotient k⟦x⟧/(x²). P=(x): image (y,z), length 2 = dim 2. P=(y,z): image (x,0), length 2 > dim 1 | holds exactly under dim B/P = dim B, as stated | none |
| §4.7 (2), completion via §K0.8 | B = ℤ_(p); B = k[x,y]_(x,y)/(xy) | (p)↦(p), dims 1=1; (x+y)↦(x+y), quotient k⟦x⟧/(x²) Artinian, dims 1=1 | holds | none |
| §4.7 (4), flat-local transport via §K0.8 | B = ℤ_p; B = 𝔽_p(t)⟦X⟧ (imperfect k) | ℤ_p: B′ = ℤ_p. k⟦X⟧: B′ = k^perf⟦X⟧, m_B B′ = (X) = m_{B′}, dims 1 = 1, (X)↦(X) | holds; B′/m_B B′ = k ⊗_k k^perf is a field | none |
| §K0.8 criterion (radical of φ(𝔪)S is 𝔫, dim S = dim R) | Lean proof at the pins; k⟦x⟧→k⟦y⟧, x↦0; k→k⟦y⟧ | proof from `exists_pow_le` and `radical_pow`, axioms only propext, choice, Quot.sound. (x)↦(0): radical (0)≠(y). Empty list: dim 0≠1 | criterion true; both negative controls fail it, as its Checks say | none |
| §K0.8 flat case, radical form | ℤ_p → ℤ_p[√p] | 𝔪S = (π²), radical (π) = 𝔫, dims 1 = 1, (p)↦(π²) | covers §4.7's narrower m_B B′ = m_{B′} | none |
| §0.4 change of rings (C01) | k⟦u,v⟧ → k⟦x,y⟧, u↦x², v↦y², C = k⟦x,y⟧; k⟦x⟧→k, x↦0 | (u,v)↦(x²,y²), radical (x,y), dims 2=2; C free of rank 4 over A. Second map not injective, dims 1≠0: excluded | law true; source is §K0.8 finite case | cite §K0.8 |
| `ParameterSystem` vs `TauCeti.IsSystemOfParameters` (C03) | Lean proof `ps_iff` at the pins; k⟦X⟧ with (X²), (1) | ⇒ drops the membership conjunct; ⇐ via `mem_maximalIdeal`. (X²): both true; (1): both false | equivalent | name the declaration |
| `BalancedBigCM` vs `Module.IsBalancedBigCohenMacaulay` (C03) | R = k, M = 0; M = k | fields `𝔪•⊤ ≠ ⊤` and `⊤ ≠ 𝔪•⊤` agree; ∀ s.o.p. weakly regular agrees via `ps_iff`. M=0: both false; M=k: both true | same predicate for Noetherian R | name the declaration |
| Supplier contract, line 1389 | its four sentences against the head's §K0.8 | completion, quotient of equal dimension (§K0.8 allows any ideal), finite injective (§K0.8: dim preserved when injective), flat with m_R R′ = m_{R′} | each covered | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes, `### K0.8` at this head | yes: completion, quotient with dim R/I = dim R, flat local with 𝔪S of radical 𝔫 | a supplier addition of this pull request; Tau Ceti names it cites exist at the pin |
| §4.7 | DeformationAndDerivedPatchingAlgebraPartII §K0.3 | yes, bold label inside `### K0.2` | yes: the notion of parameter list via the secant dimension formula | unchanged |
| §4.7 | DeformationAndDerivedPatchingAlgebra §1.10 | yes, on `main` | yes: faithfully flat completed coefficient change C(k)→W(k^perf) with residue k^perf; adapter with m_R R′ = m_{R′}, complete Noetherian | unchanged citation in a changed line |
| Layer 4 Dependencies | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes | yes | added entry |
| Scope and ownership | DeformationAndDerivedPatchingAlgebraPartII §§K0.1, K0.3, K0.8 | yes | yes: §K0.8 transports along completion, quotients, finite and flat maps | accurate |
| Supplier contracts | DeformationAndDerivedPatchingAlgebraPartII §K0.8 | yes | yes (table row above) | gap token removed |

- Library declarations opened at the pin, 9: `TauCeti.IsSystemOfParameters` and `.exists_pow_le`, `.eq_nil_of_ringKrullDim_eq_zero` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`); `TauCeti.AdicCompletion.maximalIdeal_eq_map_of_le`, `.ringKrullDim_eq` (`TauCeti/RingTheory/AdicCompletion/LocalRing.lean`); `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` (`TauCeti/RingTheory/KrullDimension/Integral.lean`); `TauCeti.ringKrullDim_eq_ringKrullDim_add_ringKrullDim_quotient_map_maximalIdeal` (`TauCeti/RingTheory/KrullDimension/Fiber.lean`, needs going down and Noetherian S); `IsArtinianRing.of_finite`, `Algebra.HasGoingDown.of_flat` (Mathlib). Also `Module.IsBalancedBigCohenMacaulay` (`TauCeti/RingTheory/CohenMacaulay/Big.lean`). Mathlib has no systems of parameters at the pin.
- Cross-roadmap citations resolved, 6 (the table above). No other roadmap on `main` or at an open head states the transports (searched by object).
- Source locators checked at the text, 2 (both in §4.7, unchanged): ANDRE18B §4.2 first paragraph, p. 86 (ANDRE18B line 720), and Théorème 0.7.1 with p. 75 (ANDRE18B lines 179–185). Both support reductions (2)–(4) and the statement. The seeded sample lies outside the changed passages.
- Automatic checks: all passed. The bare `import Mathlib` note is not a finding.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `declaration uses sorry` warnings (lines 88, 99, 108, 115, 124, 131, 149, 166, 219, 228) and nothing else. The file is unchanged since the merge base, and its elaborated signatures show no lost binder. The two probe theorems (`ps_iff`, `transport`) elaborate with no message.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`, with no UPWARD or CYCLE line. DeformationAndDerivedPatchingAlgebraPartII is at position 85 of the merge order and this roadmap at 235.
- Record: no layer, heading or Lean declaration removed or retitled (8 layers at the merge base and at this head). `main` has not changed this folder or its two DeformationAndDerivedPatchingAlgebra suppliers since `32c9f79`. Nothing changed outside the pull request's ten named folders.
- Other open pull requests: #4628 and #4629 also change this README, in lines 78–1265 that renumber PerfectoidSpacesPartII citations. Neither touches lines 744, 751, 856, 1295, 1387 or 1389, so there is no conflict in this folder, and the description orders this pull request before #4628.
- Title and description: read against the head. The table row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay", "Every cited roadmap is on `main`" and "No supplier names a consumer in a Needs or Dependencies line" hold here.
- Overlap check: read PerfectoidSpacesPartII, PerfectoidQuotientsPartII, DeformationAndDerivedPatchingAlgebra (on `main`, and the open revisions closest in vocabulary). The change adds no object here. The one object it re-homes, the transport of systems of parameters, has the single owner DeformationAndDerivedPatchingAlgebraPartII §K0.8, earlier in the merge order. Nothing else is shared.
- Source independence: changed passages only. Five changed passages (lines 744, 751, 856, 1295, 1389) were compared with 1 source (ANDRE18B §4.2 and §0.7), and none share wording: they cite roadmaps only. Largest share is ANDRE18B, 116 of 287 source-key locators. No layer is added, removed or reordered, so the comparison of contents stands as previously reviewed: independent.
- Research link: Layers 2–7 state André's direct summand and big Cohen–Macaulay existence theorems (André 2018), Bhatt's perfectoid proof and derived variant (Bhatt 2018), Heitmann–Ma weak functoriality (2018), and the R⁺ results used in Bhatt–Ma–Patakfalvi–Schwede–Tucker–Waldron–Witaszek's mixed-characteristic MMP (2020). This rests on the README's motivation and its sources ANDRE18B, BHATT18, HEITMANNMA18 and BMPSTWW.

## Not verifiable

- HH95, HH92 and BH93 are uncertified in the manifest and cited by locator only. No changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
