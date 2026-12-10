# Review of CrystallineCohomology (pull request #4856 at 0eb9d1b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 43 changed lines since `cc01c42`. It checked the new §CR.7.4, which identifies Berthelot–Ogus isomorphisms with Gauss–Manin parallel transport, together with its Checks and the three list lines added for it, against Kisin–Madapusi Pera–Shin, Proposition 1.3.7, and against the sections the change cites. The theorem is the classical one, but §CR.7.4 assumes two inputs that nothing it cites supplies. First, the horizontal basis on the open unit polydisc rests on a proof-sketch step that is false (quasi-nilpotence does not give convergence there), and β_s is defined through convergent isocrystals, which no section defines (R01). Second, the Gauss–Manin connection is taken from §CR.7.3, which states it only over smooth bases with locally free cohomology (R02). There are also two small corrections, one format note and one question for the author; nothing is left for a human to decide.

## R01 (P2) — Nothing cited supplies the horizontal basis on the open unit polydisc or the isomorphisms β_s that §CR.7.4 takes as given, and the proof sketch's derivation of that basis from quasi-nilpotence is false

An implementer who follows the *Needs:* line can build neither τ_(s,s′) nor β_s. The route as written would also have them prove a false lemma. The statement (lines 11528–11529) asserts that the Gauss–Manin connection has a basis of horizontal sections on the whole open unit polydisc. The sketch (lines 11536–11537) deduces this from the connection being "topologically quasi-nilpotent and its Taylor series converge on the open unit polydisc after inverting p". Quasi-nilpotence only gives convergence on the PD polydisc of radius p^(−1/(p−1)). A counterexample: take R = W[[t]], M = R, and ∇(1) = p·t^(p²−1) dt. Modulo p this is d, and (d/dt)^p vanishes on k[[t]], so θ^p(M) ⊂ pM and (M, ∇) is a quasi-nilpotent connection, that is, a crystal by §CR.1.3. Its horizontal sections are the multiples of exp(−t^(p²)/p), whose radius of convergence is p^(−1/(p(p−1))) < 1 (2^(−1/2) for p = 2). So the module has no horizontal basis on the open unit disc.

For a proper smooth family the basis does exist, but for a different reason: R^if_crys*O is an F-crystal (Dwork's trick), or a convergent isocrystal. KMPS take the comparison from Berthelot–Ogus 1983, 2.9 (proof of Proposition 1.3.7, p. 18), which rests on exactly this. None of these inputs is cited:

- This README defines convergent isocrystals nowhere. The phrase occurs only in §CR.7.4 and in the scope's "Not here" paragraph. Yet β_s is "obtained by evaluating the convergent isocrystal R^if_crys*O after inverting p at the thickening O_K→k" (line 11527).
- For e > p−1, for example K = K₀(ζ_(p²)), the map O_K → k carries no divided powers, so the smooth-lift comparison of Layer CR.2 does not give β_s either.
- The radius theory for modules with Frobenius structure belongs to PadicDifferentialEquationsAndRigidCohomology (its boundary form is §RD.1.45). That roadmap is a consumer of this one and cannot be cited.

The smallest change has two parts.

1. Take β_s from what this roadmap already states for every finite K/K₀: the *Hyodo–Kato comparison theorem* of §CR.6.2 together with *Good reduction monodromy* of §CR.6.3, which make ρ_π for a proper smooth model the crystalline–de Rham comparison, independent of π. Say how these are applied when the base change of X to O_K is only a formal scheme.
2. Replace the convergence clause by the Frobenius route. The PD Taylor series give a horizontal basis on the polydisc of radius p^(−1/(p−1)). For the Frobenius lift t_j ↦ t_j^p, the rational Frobenius isomorphism of the F-crystal (Layer CR.3:Frobenius-isogeny) carries that basis to every polydisc of radius below 1. Then add Layer CR.3:Frobenius-isogeny and §§CR.6.2–CR.6.3 to the *Needs:* line.

## R02 (P2) — §CR.7.4 takes the Gauss–Manin connection on H^i_dR(X/R)[1/p] from §CR.7.3, which states it only for a smooth base over a p-nilpotent PD base and only where H^i is finite locally free and commutes with base change

As written, §CR.7.4 transports a connection that has no stated construction in its own generality: X proper smooth over Spf W[[t₁,…,t_n]] in every degree i, which is also the generality of its first Check. *Relative Gauss–Manin connections* (§CR.7.3, line 11433) starts from "f:X→Y … proper smooth over a smooth base Y/S". It also assumes that every H^i in the degrees used is finite locally free and that the base-change maps are isomorphisms. The PD bases of §CR.7.3 are p-nilpotent, with a p-adic limit variant. W_n[[t₁,…,t_n]] is not of finite type over W_n, so Spf R is not such a base. §CR.7.4 also imposes no freeness on H^i_dR(X/R), and freeness fails in some degree whenever H^*_crys(X₀/W) has torsion. The reason: Rf_*Ω^•_(X/R) is perfect over the local ring R, so if all of its cohomology were free, its base change along t ↦ 0 would have free cohomology, and that base change is RΓ_crys(X₀/W).

There are two ways to fix this:

- Add the hypotheses of §CR.7.3 on H^i_dR(X/R) (finite free, commuting with base change), which hold for abelian schemes in degree one (the use KMPS make), and say how §CR.7.3 is applied over Spf R, for instance through the quotients R/(p,t)^m.
- Or construct the rational connection on H^i_dR(X/R)[1/p] for every i in this section's route, from the filtration by base forms of the continuous de Rham complex of X over W, and cite what that construction rests on.

## C01 — The constant-family Check names τ_(s,s′) as a map on the wrong space

The first Check of §CR.7.4 (lines 11548–11549) calls τ_(s,s′) "the identity of K⊗_W H^i_dR(X₀′/W)". τ is defined only after extension of scalars to the common field L, so when K′ ≠ K this names no map. Write "the identity of L⊗_W H^i_dR(X₀′/W)".

## C02 — The description does not mention this roadmap's new unit

The description's opening bullet ("64 new units in 15 supplier roadmaps") and its "New units" table list no CrystallineCohomology unit, and the description never mentions this roadmap. The head, however, adds §CR.7.4 here, together with a Dependencies sentence, a consumer entry for ShimuraVarietiesPartII and a reference. Add the row "CrystallineCohomology | §CR.7.4" and update the counts.

## N01 — Braced subscripts in §CR.7.4

Indices such as `τ_{s,s′}`, `L⊗_{K′}`, `X_{s′}` and `β_{s′}` (lines 11530, 11531, 11548, 11550) are written in TeX form outside code spans. Elsewhere the README writes such indices with parentheses (`X_(s0)`, `π_(X_V/T♯)`): τ_(s,s′), L⊗_(K′), X_(s′), β_(s′).

## Questions for the author

- In the second Check of §CR.7.4, does "its transport from s differs from the Hodge line at s′≠s" mean every s′ ≠ s? Take the Serre–Tate coordinate q on the deformation space of an ordinary E₀ over F̄_p. Katz's formula ∇(q d/dq)ω_can = u_can, with u_can horizontal, puts the transported Hodge line at q on the line of v + log(q)·u for a horizontal basis {u, v}. Then the transported lines at s (q = 1, over W) and s′ (q = ζ_p, over W[ζ_p]) coincide. If "at some s′" is meant, saying so would make the Check true as stated. I could not open Katz, *Serre–Tate local moduli* (Springer LNM 868), so this stays a question.

## Verified sound

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| §CR.7.4 statement, n = 0 | R = W, any K, K′ | τ = canonical L⊗_K H_dR(X_K) = L⊗_(K′) H_dR(X_(K′)); β_s = K⊗β_W; composite = identity | holds |
| §CR.7.4 statement, i = 0 | X connected | H⁰ = K, β_s(1) = 1, τ(1) = 1 | holds |
| §CR.7.4 statement, ramified s | K = K₀(ζ_(p²)), e = p(p−1) > p−1 | β_s needs Frobenius iteration (the §CR.6.2 route); no cited section gives it | R01 |
| §CR.7.4 sketch: quasi-nilpotent ⇒ open-polydisc convergence | (W[[t]], d + p t^(p²−1) dt) | θ^p M ⊂ pM; horizontal section exp(−t^(p²)/p), radius p^(−1/(p(p−1))) = 2^(−1/2) at p = 2, below 1 | false, R01 |
| §CR.7.4 use of §CR.7.3 | base Spf W[[t]]; X₀ with torsion crystalline cohomology | §CR.7.3 needs a smooth Y/S and free H^i; W_n[[t]] is not of finite type; some H^j_dR(X/R) not free | R02 |
| Check 1, constant family | X = X₀′ ×_W Spf R, s, s′ over K ≠ K′ | ∇ = 1⊗d; horizontal = H_dR(X₀′/W)⊗K₀; τ = identity of L⊗_W, not K⊗_W | C01 |
| Check 2, Hodge line | universal deformation over W[[t]] | Kodaira–Spencer iso ⇒ Fil¹ not horizontal (holds); q = 1 against q = ζ_p gives the same transported line via log q | question |
| Added Dependencies line | AdicSpacesPartIII Layer R2 on main | §R2.3 Check: generic fibre of Spf ℤ_p[[T]] = open unit disc; §R2.9 Berthelot-type fibre | true |
| Added consumer line | ShimuraVarietiesPartII at head | §0.5 *Needs:* cites §§CR.7.3 and CR.7.4; contract paragraph describes §CR.7.4 | true |
| Added reference / KMPS locator | KMPS, Prop. 1.3.7, proof | printed pp. 17–18 (running heads 17, 18); final step: composite of BO isos is parallel transport (1.3.7.1), "[BO83, 2.9]" | holds |
| Headline theorems | Suggested.lean | unchanged since the merge base; elaborates, warnings only the two `sorry`s (lines 49, 82) | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §CR.7.4 | AdicSpacesPartIII Layer R2 (generic fibres) | yes, on main: §R2.3 (Huber's functor t), §R2.9 | yes | the open polydisc as generic fibre of Spf W[[t₁…t_n]]; already in this roadmap's contract for §§R2.2–R2.4 |
| §CR.7.4 | §CR.7.3 *Relative Gauss–Manin connections* (this roadmap) | yes | no, at narrower generality | R02 |
| §CR.7.4 | §§CR.1.2–CR.1.3, Layer CR.3 (this roadmap) | yes | for the crystal; not for open-polydisc convergence | R01 |

- Source locators checked against the text: 1 (KMPS, Prop. 1.3.7 and its proof, pp. 17–18; also its bibliography entry for BO83). None of the 15 seeded sample targets falls in the changed passages (all are in Layers CR.1, CR.4, CR.5 and CR.6, which the change does not touch), so they were not rechecked.
- Sections opened: §§CR.6.2–CR.6.4, CR.7.3, CR.3:Frobenius-isogeny.1 and CR.3.5 here; AdicSpacesPartIII §§R2.3 and R2.9 and PadicDifferentialEquationsAndRigidCohomology §§RD.1.43–RD.1.46 on main; ShimuraVarietiesPartII §§0.5–0.6 and its CrystallineCohomology contract at the head; MordellLawrenceVenkatesh §2.11 on main.
- Cross-roadmap citations resolved: 2 (AdicSpacesPartIII Layer R2; ShimuraVarietiesPartII §0.5 citing §CR.7.4).
- Downstream use: ShimuraVarietiesPartII §0.5 (lift-independent crystalline tensors), 6 clauses. Abelian scheme over the formally smooth deformation space → §CR.7.4 hypotheses (R ≅ W[[t]]); rigid generic fibre = open polydisc → AdicSpacesPartIII §R2.3; Gauss–Manin on H¹_dR → §CR.7.3, whose freeness hypothesis holds for abelian schemes in degree 1 (R02 for general i); horizontal basis on the open polydisc → none (R01); β_s → none as written, §§CR.6.2–CR.6.3 available (R01); D(A_(s0)) against H¹_crys → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2 (consumer's own citation).
- Duplication: no other roadmap on main or at the open heads states the Berthelot–Ogus transport. MordellLawrenceVenkatesh §2.11 uses only its PD-disc case (p > 2, unramified), and that roadmap is a consumer. Mathlib and Tau Ceti have no crystalline cohomology.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology. Nothing shared with §CR.7.4: AInfCohomology owns the characteristic-zero rigid Gauss–Manin connection over smooth rigid bases, a different object. CrystallineCohomology is the right owner of the transport statement.
- Supplier order: `depcheck: 31 roadmaps, 146 edges, 0 problem(s)`; no upward or cyclic edge. AdicSpacesPartIII is on main and already a supplier.
- Automatic checks: the only failure was the braced-subscript check on §CR.7.4 (N01); the targeted build and the elaboration of Suggested.lean pass; the folder's README record keeps all 7 layer ids and every unit of the merge base.
- Source independence: 4 passages compared (the statement, the proof sketch and the two Checks of §CR.7.4) with 1 source (KMPS, proof of Prop. 1.3.7); the longest shared run is two or three words of standard terms ("parallel transport", "the Gauss–Manin connection"); changed passages only; largest share KMPS, 1 of 1 locators in the change; no layer is added, removed or reordered, so the arrangement was not compared.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, proof of Prop. 1.3.7) use to make crystalline tensors independent of the lift; the roadmap's headline Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README summary and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: the theorem KMPS invoke on p. 18; Springer, paywalled, not in the sources cache. The statement was checked against KMPS's use of it, not against BO83.
- Katz, *Serre–Tate local moduli* (Springer LNM 868): needed for the question on the second Check; paywalled.
- The date "27 January 2021" and the publication data "Duke Math. J. 171 (2022)" of the KMPS reference: the author PDF's text prints neither, and the journal page was not opened.

## Source issues

- none

## For the human reviewers

- none
