# Review of ReductiveGroups (pull request #3917 at e894524)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 114 changed lines since `46866d3`. What was checked: the four items and three Checks of the new §10A.2, by computation; the new supplier subsection and the scope, Layer 10 dependency and downstream-consumer paragraphs; the QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and TemperleyLieb sections the change cites; the Tau Ceti comodule-category declarations; the seeded locators of §§1.1, 8.1 and 8.2 (all correct); and the elaboration. There is one finding. Item 4 makes ReductiveGroups a consumer of QuantumEnvelopingAlgebras, which already consumes ReductiveGroups §9A and §10B, so supply between the two roadmaps runs both ways, and the README's stated reason that there is no cycle is false. Items 1–3 and the three Checks are correct as stated. Besides the finding there are four small corrections and two format notes, none of them blocking, and one point for the human reviewers: the Jantzen 1987 text could not be read.

## R01 (P1) — Item 4 of §10A.2 makes ReductiveGroups consume QuantumEnvelopingAlgebras, which already consumes ReductiveGroups, so the two roadmaps supply each other

Two roadmaps that supply each other cannot be placed in the merge order, and here there is also a cycle at the level of layers. The new subsection "From TauCetiRoadmap.QuantumEnvelopingAlgebras" (lines 1198–1206) consumes QuantumEnvelopingAlgebras 3.2, 3.3, 4.2 and 7.1, and Layer 10's Dependencies (line 6240) now list them too. QuantumEnvelopingAlgebras on `main` already consumes ReductiveGroups: 3.3 needs §9A; 4.2 needs "ReductiveGroups Layer 9 §9A item 5 and Layer 10 §10B"; its Layer 4 Dependencies name "ReductiveGroups Layer 9 §9A, Layer 10 §10B"; and its supplier contracts have a "From TauCetiRoadmap.ReductiveGroups" subsection that includes §10B. The README justifies the new edge in these words (lines 1205–1206): "QuantumEnvelopingAlgebras consumes §9A, which precedes it; §10A.2 consumes only its Layers 3, 4 and 7.1, so there is no cycle". That justification is false. QuantumEnvelopingAlgebras 4.2, which item 4 consumes for `Φ_λ`, itself needs §10B, so the chain runs ReductiveGroups Layer 10 → QuantumEnvelopingAlgebras Layer 4 → ReductiveGroups Layer 10. Before this change ReductiveGroups did not cite QuantumEnvelopingAlgebras at all, so the change introduces the reverse edge. The dependency check prints no line for this pair. I take that to be a gap in the check: both roadmaps are on `main` and ReductiveGroups is not in the merge order.

The smallest repair would move ownership of item 4 to a roadmap that already comes after both. One option is QuantumGroupsAtRootsOfUnity 1.1, the only consumer of item 4. It already cites QuantumEnvelopingAlgebras 3.3 and ReductiveGroups §9C, and would cite §10A.2 items 1–2 for the rest. Another is a target added to QuantumEnvelopingAlgebras after its Layer 4, in a separate revision of that roadmap. Here, item 4 and the QuantumEnvelopingAlgebras subsection would go, along with the QuantumEnvelopingAlgebras clauses of the scope paragraph (lines 128–130) and of Layer 10's Dependencies. The downstream-consumers paragraph would then say that the consumer combines items 1–2 with QuantumEnvelopingAlgebras 3.3 and 4.2. Items 1–3 and the Checks use nothing from QuantumEnvelopingAlgebras and stay as they are.

## C01 — In item 1, "`U⁺B` is dense in `G`" names a Borel the section never fixes, and with §10B's `B⁺` the claim is false

A reader who takes `B = B⁺` (the Borel §10B fixes, with positive roots from `B⁺`) gets `U⁺B⁺ = B⁺`, which has dimension 2 in `SL₂`, not 3, and is not dense. The fullness argument (line 5854) needs the big cell, and §9B.1 constructs it as `U⁻ × T × U⁺ → G`. Writing "the big cell `U⁻TU⁺` of §9B.1 is dense in `G`" (or `U⁺B⁻`) would make the sentence correct.

## C02 — The downstream-consumers paragraph says TemperleyLieb Layer 8 derives its equivalences from §10A.2, but TemperleyLieb at its open head does not

The sentence (line 6788) says TemperleyLieb Layer 8 "derives the equivalences of Temperley–Lieb envelopes with `Rep(SL₂)`, `Rep(GL₂)` and `Rep(PGL₂)` from that comparison". At its open head, TemperleyLieb Layer 8 works in characteristic zero directly with `TauCeti.FGComoduleCat` and the Rumer–Teller–Weyl theorem. Its only citation of ReductiveGroups is §10B (in a Check of 8.8). Its introduction says that QuantumGroupsAtRootsOfUnity consumes TemperleyLieb, not the other way round. Dropping the TemperleyLieb clause would make the paragraph true. It would also remove the only reason this change depends on the TemperleyLieb revision.

## C03 — The *Needs:* line of §10A.2 omits §10B, which item 4 uses

Item 4 ends with "the Weyl module `Δ(λ)` of §10B" (line 5890), a forward reference within Layer 10. The *Needs:* line (line 5897) does not list §10B, so the dependency that QuantumEnvelopingAlgebras 4.2 also carries is hidden. Adding "§10B, for the last sentence of item 4" would fix it. This correction lapses if item 4 moves under R01.

## C04 — The pull-request description names a consumer that does not use the change, and does not say that a supplier is added

The description says "This is the input QuantumGroupsAtRootsOfUnity and TemperleyLieb use to compare tilting modules for `U_q(sl₂)` at `q = ±1` with representations of `SL₂`". TemperleyLieb at its head does not use it (C02), so "This is the input QuantumGroupsAtRootsOfUnity uses …" would be right. The description also does not state that the change adds QuantumEnvelopingAlgebras (3.2, 3.3, 4.2 and 7.1) as a new supplier of a roadmap on `main`. A sentence saying so would tell the reader.

## N01 — `TauCeti.FGComoduleCat` and its symmetric and rigid instances are consumed by §10A.2 but not listed under "From Tau Ceti" in the supplier contracts.

## N02 — Item 1 writes the coordinate of `U_α` as `Y` (`m ↦ Σ_n E_α^(n) m ⊗ Yⁿ`, line 5856) in a section where `Y` is the cocharacter lattice; another letter would avoid the clash.

## Questions for the author

- Which §9B target supplies the "generators-and-relations description of `G`" that item 1 uses to glue the `U_α`- and `T`-coactions? §9B states root subgroups, the Chevalley commutator relations, the big cell and the group law in chart coordinates, but no presentation of `G`. I could not check whether Jantzen's proof of Part II, 1.20 takes this route, because the 1987 book is not legally readable here.
- The References now cite Jantzen's *Representations of Algebraic Groups* in two editions: 1987, for §10A.2, and 2003, for Part II §§3.18–3.19. Are the page numbers given for 1.12, 1.19 and 1.20 those of the 1987 first edition, and would citing the section numbers alone, which both editions share, be safer?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §10A.2 definition and item 1 (integration isomorphism) | `𝔾_m`, char 2, `α = −1/3 ∈ ℤ₂`; `SL₂` on `k²` | `binom(α, 2^r) mod 2 = 1,0,1,0,…`; integer `λ`: eventually constant; `x_α(t) = 1 + tE₁₂` gives `E^(1) = E₁₂`, `E^(n) = 0`, `n ≥ 2` | holds | none |
| Item 1, density of "`U⁺B`" | `SL₂`, `B = B⁺` vs `B⁻` | `U⁺B⁺ = B⁺`, dim 2 < 3; `U⁺B⁻ = U⁺TU⁻`, dim 3, open | false for `B⁺` | C01 |
| Item 2 (Hopf pairing; monoidal, rigid, symmetric) | `SL₂`, `k² ⊗ k²`, dual | `Δ(E^(2))` acts as `E⊗E`: `e₁⊗e₁ ↦ e₀⊗e₀`; `S(E) = −E`; dual weights `−1, +1` | holds; Tau Ceti instances exist | none |
| Item 3 (semisimple simply connected) | `SL₂` char `p`, primitive weight `a ∈ ℤ_p`; `PGL₂` char 0 | `E^(n)F^(n)v = binom(a,n)v = 0` for `n ≫ 0` forces digits eventually 0, so `a ∈ ℕ`; `PGL₂`: `H/2` has eigenvalues `±1/2` | holds | none |
| Item 4 (type-1 `U_k`-modules) | `A₁` at `v = 1`; `V₁(ω)` | `(v−v⁻¹)[K;0;1] = K−K⁻¹` gives `K² = 1`; type 1: `K ↦ 1`, `[K;0 choose 1] ↦ H`; `Δ(E) ↦ E⊗1+1⊗E` | true; cites QEA 4.2, which needs §10B | R01, C03 |
| Check 1 (`𝔾_m`, char 2) | `α = −1/3` | as in row 1; no `λ ∈ ℤ` matches | true | none |
| Check 2 (`PGL₂`, char 0) | `Dist(SL₂) ≅ Dist(PGL₂)` | `H_(ϖ∨) = H/2` acts by `±1/2 ∉ ℤ`; `−1 ∈ SL₂` acts by `−1` | true | none |
| Check 3 (`SL₂`, `k² ⊗ k²`) | every characteristic | `t²`-coefficient of `(e₁+te₀)⊗(e₁+te₀)` is `e₀⊗e₀ = (E⊗E)(e₁⊗e₁)` | true | none |
| Closing sentence (char 0) | `Dist(G) = U(Lie G)` | char 0 `SL₂`: finite-dimensional `sl₂`-modules integrate; `PGL₂` excluded by item 3's hypothesis | true | none |
| Supplier sentence "so there is no cycle" | QEA 3.3, 4.2 *Needs:*, Layer 4 deps, contracts | QEA cites RG §9A and §10B; RG Layer 10 → QEA 4.2 → RG §10B | false | R01 |
| Downstream: TemperleyLieb Layer 8 | TemperleyLieb at open head | one RG citation (§10B, Check of 8.8); none of §10A.2 | false | C02 |
| Downstream: QuantumGroupsAtRootsOfUnity | its open head, 1.1, 1.6, 10.3 | 1.1 and 10.3 cite §10A.2 item 4; 1.6 cites QEA 5.3 | true | none |
| Sample 1.1 | jantzen-1985 §2.8, §2.10, §§3.3–3.7, §3.9, §§4.2–4.16 | printed pp. 36–39, 41, 52–58, 60, 69–79a match; flat `G` assumed from 3.2 (line 1487) | verified | none |
| Sample 8.1 | conrad-rgs Definition 5.1.1, p. 136 | nonempty base; constant roots and coroots; root spaces free of rank 1 (line 5651) | verified | none |
| Sample 8.2 | conrad-rgs Definition 6.1.1, Remark 6.1.2, pp. 186–187 | pinning = positive system plus trivializing sections; Borel ↔ positive system only on connected base (line 7725) | verified | none |

- Downstream use: `Rep_1(X, Y) ≌ FGComoduleCat k O(G)` as consumed in QuantumGroupsAtRootsOfUnity 1.1, 6 clauses: `U_k` → QEA 3.2; type-1 weight laws → QEA 7.1 at `L = 1`; `U_k/(K − 1) ≅ k ⊗ U_ℤ` → QEA 3.3; `k ⊗ U_ℤ ≅ Dist(G)` → RG §9C; `Dist(G)`-`T`-modules ≅ comodules, monoidally → RG §10A.2 items 1–2; symmetric rigid target → Tau Ceti `FGComoduleCat` instances. Every clause has a provider without item 4, which supports the repair of R01.
- Source locators checked against the text: 9 (jantzen-1985: 7; conrad-rgs: 2). Jantzen 1987, Part II, 1.12, 1.19 and 1.20 could not be read.
- Library declarations opened at the pin: `TauCeti.FGComoduleCat` (`Comodule/Finite/Basic.lean`), `TauCeti.FGComoduleCat.instSymmetricCategory` (`Comodule/Finite/Symmetric.lean`), `TauCeti.FGComoduleCat.instRigidCategory` (`Comodule/Finite/Rigid.lean`, for commutative Hopf algebras over a field).
- Cross-roadmap citations resolved: QEA 3.1, 3.2, 3.3, 4.1, 4.2, 5.1, 5.3, 7.1 and its scope and contracts (main); QuantumGroupsAtRootsOfUnity 1.1, 1.6, 10.3 (open head); TemperleyLieb Layer 8 (open head); RG §§9A item 5, 9B, 9B.1, 9C, 10A, 10B.
- Dependency check output: `depcheck: 50 roadmaps, 261 edges, 0 problem(s)`. It does not see the RG ↔ QEA pair of R01.
- Automatic checks: all passed at this head. The diff leaves `Suggested.lean` unchanged, so the `#check` comparison of binders was not re-run.
- Elaboration: `lake env lean TauCetiRoadmap/ReductiveGroups/Suggested.lean` exits 0. Its 13 warnings are all `declaration uses sorry`.
- Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity, TemperleyLieb, QuantumGroups, ChevalleyGroups, GroupSchemesOverABase, ClassicalGroupsPartII and CohomologyOfGroupSchemesAndCurrentAlgebras; searched AdelicAlgebraicGroups, ReductiveGroupsPartII and LieHighestWeightPartII at their heads by object. Shared objects: the comparisons `U₁/(K − 1) ≅ U_ℤ` and `Φ_λ` (owner QuantumEnvelopingAlgebras, cited here) and the type-1 category at `v = 1` (owner ReductiveGroups §10A.2 item 4, consumed by QuantumGroupsAtRootsOfUnity 1.1; see R01). The integration equivalence is owned only here.

Source independence: changed passages only; 9 passages compared (§10A.2 items 1–4, the three Checks, the closing sentence, the scope paragraph) with 1 readable source (jantzen-1985, I.7.8 and I.7.11, lines 4031–4093 and 3989–4030); none shared beyond forced formulas. Largest share: milne-iag, about 95 of about 150 locators (rough count). Contents not compared: the diff adds no layer.

Research link: §10A.2 is the `q = 1` case of the comparison of Lusztig's quantum groups with reductive groups (Lusztig 1990; Andersen–Polo–Wen 1991, as QuantumEnvelopingAlgebras 3.3 and 4.2 cite them) and of Jantzen's integration theorem (1987, Part II, 1.20). QuantumGroupsAtRootsOfUnity uses it for tilting modules at `q = ±1`. This line rests on the README's §10A.2 and its References.

## Not verifiable

- Jantzen 1987, *Representations of Algebraic Groups*, Part II, 1.12 (pp. 184–185), 1.19 (p. 191), 1.20 (pp. 192–194): a paywalled book. The cached SFB/MPI 85-9 preprint contains Part I only (its contents page lists chapters 1–10 of Part I). Items 1 and 3 were checked by computation, not against this text.

## Source issues

- none

## For the human reviewers

- Not tested: the new §10A.2 cites only Jantzen 1987, Part II (1.12, 1.19, 1.20), which is not legally readable here. Its wording was compared only with Jantzen's 1985 Part I preprint (I.7.8, I.7.11).
