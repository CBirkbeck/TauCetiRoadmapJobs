# Review of ReductiveGroups (pull request #7831 at 29d17d8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `3f88161`. Checked: the split of §9A's items 2–5 into sections 9A.2–9A.5, and the five new *Needs:* lines against the text they serve, LieHighestWeight §§3.1–3.2 and 7.1, and the pinned Tau Ceti. Also checked: the fingerprint record of the seven changed units, and the citations of §9A by other roadmaps. Accepted with no finding; there are three small corrections and one format note, none blocking: the supplier contracts lack the Tau Ceti inputs the new lines point to; 9C, whose route uses 9A.4's base change, does not reach 9A.4; and, in untouched text, the contracts name a declaration the pin lacks. Nothing is left for a human to decide.

## C01 — The new *Needs:* lines of 9A.1c, 9A.3 and 9A.5 point to the supplier contracts for Tau Ceti inputs the contracts do not list

A reader who follows "(supplier contracts)" from these lines cannot tell which declarations are meant or what is assumed of them. The lines are 5135–5137 (Geck construction, `TauCeti.IsChevalleySystem`), 5192–5193 (PBW basis, Kostant Hopf structure) and 5270–5273 (Verma quotients, highest-weight classification). `## Exact supplier contracts` names the numbered root data, the Kostant form (inside the toral-closure entry) and Weyl's theorem, but none of these six. All of them exist at the pin:

- `TauCeti.DynkinType.lieAlgebra` (`TauCeti/LinearAlgebra/RootSystem/SimplyConnectedRootDatum/LieAlgebra/Basic.lean`)
- `TauCeti.IsChevalleySystem` (`TauCeti/Algebra/Lie/Weights/Chevalley/System.lean`)
- `Module.Basis.pbwBasis` (`TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Basis.lean`)
- `TauCeti.UniversalEnvelopingAlgebra.instHopfAlgebraKostantForm` (`…/Kostant/HopfAlgebra.lean`)
- `TauCeti.VermaModule` and `TauCeti.irreducibleQuotient` (`TauCeti/Algebra/Lie/HighestWeight/Verma.lean`)
- `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` (`…/HighestWeight/Existence.lean`)

Add an entry for these under `### From Tau Ceti`, or name them on the three lines in place of "(supplier contracts)".

## C02 — 9C uses 9A.4's base change of the Kostant form but does not cite 9A.4, so the split leaves it scheduled ahead of that section

9C states `A⊗_ℤ U_ℤ≃Dist_A(G_A)` "for every commutative A, with actual basis and order equations", and gives the toral formulas for all y∈Y (lines 6071 and 6085). These are the base change and change-of-basis invariance that 9A.4 now owns. Its *Needs:* line (line 6120) cites "9A's integral form and basis", which resolves to the §9A heading, whose own text is the opening and item 1. Its other route runs through 9B's *Needs:* line (line 5324: 9A.1c and 9A.5), which reaches 9A.5, 9A.3, 9A.2 and 9A.1 but never 9A.4. At the merge base, item 4 was read as part of 9A.1c, which 9B cites, so 9C did wait for it. 10A and 10B reach §9A only through 9B, 9C and the §9A heading, and inherit the gap. Changing 9C's line to "§§9A.2–9A.4 (the integral form, its basis and its base change)" would close it.

## C03 — Untouched text: the supplier contracts name `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv`, which the pinned Tau Ceti does not declare

The name appears in *Native signed ADE Lie algebras and explicit carriers*, line 1075. No declaration of that name exists anywhere in the pinned `TauCeti/`. Its file `…/Kostant/RootSubgroup/Scheme/ToralClosure/Points.lean` declares `kostantToralPointsSubgroup`, `kostantToralRootSubgroupPoints`, `kostantToralWeightTorusPoints` and `kostantToralGroupScheme_eq_hopfSpec`. Name the declaration that identifies convolution points with scheme points, or describe the identification in prose. This is for a separate pull request.

## N01 — Two of the new *Needs:* lines cite whole layers of LieHighestWeight where single sections are used

"LieHighestWeight Layer 7" (9A.1c, line 5135) and "LieHighestWeight Layers 3 and 7" (9A.5, lines 5270–5271) use only §7.1 and §§3.1, 3.2 and 7.1. Citing `LieHighestWeight §7.1` and `LieHighestWeight §§3.1, 3.2 and 7.1` would avoid a wait on §7.2's polynomial carriers.

## Questions for the author

- 9A.5 applies the split-field producer, which is stated for a split Killing-semisimple Lie algebra, to the derived algebra of 9A.1's rational Lie algebra. Where is that algebra shown to be split Killing-semisimple? Is it through 9A.1c's comparison with `TauCeti.DynkinType.lieAlgebra`, which carries `TauCeti.DynkinType.instIsKillingLieAlgebra`, or by LieHighestWeight §7.1's presentation and a dimension count? If it is the former, 9A.5's *Needs:* line would list 9A.1c. I could not settle this because 9A.1 proves Jacobi and lattice independence but no Killing nondegeneracy, and 9A.5's route names neither input.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §9A opening: items 1–5 are 9A.1–9A.5 (l. 4648) | item 1 (l. 4650); labels at l. 5153, 5167, 5195, 5229; external "§9A, item 5", "items 1–4" | item 5's producer paragraph lies in 9A.5 (l. 5244); items 1–4 ↦ 9A.1–9A.4 | holds; external citations stay valid | none |
| 9A.1: frame is not the "integral PBW theorem of 9A.3" | 9A.3 at head against item 3 at base | identical text (ordered divided-power basis), now labelled | holds | none |
| 9A.1c Check, B₂ orientation | α₁=e₁−e₂, α₂=e₂ | ⟨α₁,α₂∨⟩=2(−1)/1=−2; ⟨α₂,α₁∨⟩=−1; α₂-string α₁, e₁, e₁+e₂; 2e₁−e₂∉Φ | holds | none |
| 9A.1c Check, A₁ involution | ω: e↦−f, f↦−e, h↦−h | [ωe,ωf]=[f,e]=−h=ωh; [ωh,ωe]=[h,f]=−2f=2ωe | holds; e↦f is not that normalization, as stated | none |
| 9A.2: binom(H_y,m) acts by binom(⟨λ,y⟩,m) | Y=ℤ: λ=3, m=2; λ=−1, m=2; m=0 | 3; (−1)(−2)/2=1; 1 | integers; holds | none |
| 9A.3 opposite-root rule | a=b=1; a=1, b=2 on sl₂ adjoint at e | EF=FE+H; E F^(2)e=E(−f)=−h; RHS: r=0 term 0, r=1 term F(H−1)e=Fe=−h | holds | none |
| 9A.3 Cartan translate, Hopf, antipode | m=r=1; Δ on E^(2); S on binom(H,1) | HE=E(H+2) ⇔ [H,E]=2E; E^(2)⊗1+E⊗E+1⊗E^(2); S(H)=−H=binom(−H,1) | holds | none |
| 9A.4 Checks (moved in from 9A.1c's unit) | Y=ℤ; char 2; y′=y₁+y₂, m=2 at H=1,1; A₁ degree 2; Y=0 | H²=2·(H²−H)/2+H; E·E=2E^(2)=0; 1=0+1+0; six basis vectors; form ℤ | true; instances of 9A.3–9A.4 | none |
| 9A.5 Checks | SL₂ standard and adjoint; GL₂ | F^(2)v⁺=0; E(Fv⁺/2)=v⁺/2∉lattice; adjoint weights give 2ℤϖ; e₁,e₂ give ℤ², det gives ℤ(1,1) | holds | none |
| 9A.5 faithful weight family | GL₂: σ=e₁−e₂, λ=e₂; no roots, X=ℤ | λ+σ=e₁ dominant; e₁, e₁−e₂ generate ℤ²; characters give D(ℤ)=𝔾_m | holds | none |
| 9C: `A⊗_ℤU_ℤ≃Dist_A(G_A)` (affected) | A=𝔽_p; reach of 9C's needs | basis 1⊗F^(a)binom(H,b)E^(c) uses 9A.3–9A.4; reach at head 9A, 9A.1, 9A.1c, 9A.2, 9A.3, 9A.5 | 9A.4 missing | C02 |
| 9A.5 route (Q1) | A₁ derived algebra | tr(ad h)²=4+0+4=8≠0; Killingness from 9A.1c or LieHighestWeight §7.1, neither cited | open | question |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9A.1c | LieHighestWeight Layer 7 | yes: §7.1, Serre's relations and the split-field presentation | yes: char 0, `IsKilling`, triangularizable Cartan; owns `serreLift_injective_of_base` | §7.1 would do (N01) |
| 9A.5 | LieHighestWeight Layer 3 | yes: §3.1 PBW, §3.2 the presentation of the native Verma module | yes | former Layer 4 maps to Tau Ceti's classification in LieHighestWeight's table, as the new line cites |
| 9A.5 | LieHighestWeight Layer 7 | yes: §7.1 | yes: the presentation; the Chevalley involution is Tau Ceti's, consumed there | |
| 9A | RootSystems §§5.1–5.2 | yes, on main: §5.1 the actual base stabilizer, §5.2 oriented diagrams and isogeny lattices | yes: §5.1 gives W complementing the based stabilizer over a char-0 domain, ℤ included; §5.2 identifies based factors with Cartan-preserving permutations under spanning, which the ADE root lattice has | on 9A.1a-L's needs line (line 4843), unchanged since the base; no open pull request drops either id |

- Automatic checks all passed at this head. Rerun: dependency check `depcheck: 79 roadmaps, 295 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`. 9A.1 is held at both the base and the head, as the description says. 9A.1c and 9A.5, held at the base, are released.
- Elaboration of the unchanged `Suggested.lean` (`lake env lean`): 15 `sorry` warnings, no errors.
- Fingerprint record, 7 units read at the base and the head. 9A, 9A.1, 9A.2 and 9A.3 have the same text plus a needs line or a renumbered citation. 9A.1c loses items 2–5, none a result it rests on. 9A.4 gains three Checks, each an instance of 9A.3–9A.4. 9A.5 gains the producer and lattice proofs, so `strengthened` is right. "The id now names another section" (9A.2, 9A.3, 9A.5) is the same item under a bold title.
- Record kept: 27 layers at the base and the head, no heading or id removed, no section tag touched. Items 2–5 keep their statements under the ids 9A.2–9A.5, which the goal tools already gave them.
- Library declarations opened at the pin: 21 (C01's seven; `TauCeti.DynkinType.chevalleyInvolution`, `instIsKillingLieAlgebra`, `simplyConnectedRootDatum`, `numRoots`; `RootPairing.Equiv.geckLieEquivOfEquiv`; both `kostantForm`s; `kostantForm_comul`, `kostantFormComul_dividedPower`, `kostantFormComul_ringChoose`; four of `ToralClosure/Points.lean`).
- Cross-roadmap citations resolved: 4 (table): 3 in changed text, and §9A's unchanged RootSystems citation in the unit the change touches. Citers of §9A items checked: LocallyAnalyticRepresentationsOfLocalGroups ("§9A, item 5"), QuantumEnvelopingAlgebras ("items 1–4", "item 5", "§9A.1"), ChevalleyGroups, McKaySkewGroup, NilpotentOrbits, RootSystems, CFSGStatement. All ids are kept.
- Open pull requests changing this README (#2450, #3027, #4629, #5447, #6682): none changes §9A. A three-way merge over the merge base of this head with #3027's and #6682's READMEs is clean. §§5.1 and 5.3 exist only at #4629's head, so this change drops no cited id.
- Seeded sample: none of the 15 sampled sections lies in or is affected by the change, so none was re-verified. The change adds no source locator. Filed text: none found.

Downstream use: LocallyAnalyticRepresentationsOfLocalGroups 4.1(ii) through "ReductiveGroups §9A, item 5", 5 clauses: split reductive Lie algebra over a char-0 field → 9A.5 producer (componentwise, central character); dominant λ∈X → 9A.5; finite-dimensional simple L_k(λ) → 9A.5 with `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` over k̄; k̄⊗L_k(λ)≅L_k̄(λ) → 9A.5; "item 5" → 9A.5 by line 4648.

Downstream use: 9B's needs (line 5324), 3 clauses: normalized full frame → 9A.1c; full admissible ℤ-lattices whose weights generate X → 9A.5; divided powers and full-Y binomials → 9A.2–9A.3 through 9A.5's needs.

Overlap check: read ChevalleyGroups, GroupSchemesOverABase (main and its open revision), NilpotentOrbits, FiniteReductiveGroups, ReductiveGroupsPartII, CohomologyOfGroupSchemesAndCurrentAlgebras, ClassicalGroupsPartII. ChevalleyGroups consumes 9A.1c and leaves the canonical construction to ReductiveGroups Layer 9; nothing else is shared with 9A.2–9A.5.

Source independence: changed passages only. 11 passages compared: one sentence of §9A's opening, one renumbered citation, four section titles and five *Needs:* lines. They carry no source wording. The one locator in them, Humphreys §26 in 9A.3, is moved unchanged, and its text is uncertified. The change adds no locator, and contents were not compared because no layer was added, removed or reordered.

Research link: §§9A.2–9A.5 are Kostant's ℤ-form, its divided-power basis and admissible lattices (Humphreys 1972, §26). They are the input of the Chevalley–Demazure group schemes of 9B and of the distribution algebras and Frobenius splitting of 9C (Gros–Kaneda, arXiv:1712.06835, 2018). This rests on the README's §§9A–9C and References.

Scope: mainstream mathematics — the change adds no section, target or source. Its subject, Kostant's ℤ-form and admissible lattices, is in Humphreys, Introduction to Lie Algebras and Representation Theory (Springer, GTM 9, 1972), §26. The venue is from the sources manifest, not read in a copy.

## Filed text

Filed text: none found.

## Not verifiable

- Humphreys §26 (9A.3, moved unchanged): recorded as uncertified, and no legal copy is in the sources cache.
- The published venue of Humphreys: only the sources manifest's record was available.

## Source issues

- none

## For the human reviewers

- none
