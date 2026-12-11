# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at 70e695e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 68 lines changed since `e8a2a56`, and of the title and description against this head. The change closes the five supplier contracts the previous review listed: three become citations (AlgebraicModuliForArithmeticGeometry §7.10.3, AlgebraicModuliForArithmeticGeometryPartII, SmallRamificationAndAbelianVarietyBaseCasesPartII), and two are stated here (the new §8.2a, and the one-relation argument inside §8.4). I checked §8.2a and the §8.4 route against DI21 at every locator they give, and every changed supplier citation against the cited section at this head; there is no finding. There are five small corrections (two about the description or text in other folders, one carried over from the previous review) and two format notes, none blocking. One question of scope, on unchanged text, stays with the human reviewers.

## C01 — The new contract entry assigns AlgebraicModuliForArithmeticGeometryPartII §§3.7 and 4.8–4.10 to §§4.5, 5.2 and 8.6, whose *Needs:* lines do not cite them

A reader who follows the entry under "Exact supplier contracts" (line 1904: "the numerical contraction descent of §§4.5, 5.2 and 8.6") to those sections finds another supplier. The *Needs:* lines of §4.5 (line 1147) and §5.2 (line 1275) cite NeronModelsAndSemistableAbelianVarietiesPartII §2.9, the finite-field case of the same statements, and that of §8.6 (line 1821) cites neither roadmap. No *Needs:* line of the README cites §3.7 or §§4.8–4.10; they occur only in this entry and in "Scope and ownership".

Either add AlgebraicModuliForArithmeticGeometryPartII §§3.7 and 4.8–4.10 to the *Needs:* lines of §§4.5 and 5.2 (and of §8.6 if it uses them directly rather than through §§2.17–2.18), or say in the entry that those sections reach the descent through NeronModelsAndSemistableAbelianVarietiesPartII §2.9, of which §§4.7–4.10 there are the general form.

## C02 — "its invariance under field extension" in the same entry reads as invariance of the numerical group, which is false

The entry says §§0.3, 1.1 and 1.3 supply "the numerical group Pic/Pic^τ … and its invariance under field extension". What §0.3 states is that numerical triviality of a line bundle is invariant under extension of the base field, so `Num(X/k) → Num(X_K/K)` is injective. The group itself changes: for the nonsplit smooth quadric over a finite field the rank is 1 over k and 2 over the algebraic closure, the example the removed contract carried as a Check. "and the invariance of numerical triviality under field extension" would say what §0.3 gives.

## C03 — Three sentences in two suppliers still describe contracts this change removed

After the change this README declares no contract, but SmallRamificationAndAbelianVarietyBaseCasesPartII says that §3.13 here needs its results "through its low-degree Hodge contract" (Downstream consumers, line 569) and that this roadmap "requests it through a contract of its own" (Scope and ownership, line 592), and AlgebraicModuliForArithmeticGeometryPartII says this roadmap "asks, under its supplier contract named numerical-contraction-descent, addressed to a SchemeAndStackFoundations Part II" and that the family version and picard-flatness-betti "are not targets here" (Downstream consumers, line 1127). The first roadmap is edited by this pull request and those two sentences are unchanged; the second is not edited. The description does not mention either.

In SmallRamificationAndAbelianVarietyBaseCasesPartII the two sentences could read "cites §§3.3 and 4.2". For AlgebraicModuliForArithmeticGeometryPartII a sentence in the description naming the stale paragraph, for a later revision of that roadmap, would be enough here.

## C04 — The description does not say that the subsection "Supplier extension contracts" is removed with its three Checks

The description says the declarations become citations or are stated here. It does not say that the subsection of "Exact supplier contracts" holding them is removed whole, and with it three Checks on the numerical quotient (the split quadric with Num = ℤ² and pairing U; the nonsplit quadric of rank one; the constant α₂ family over `k[ε]/ε²`, with torsion of length four). One sentence would do: "The subsection *Supplier extension contracts* of EnriquesSurfacesAndIntegralNonexistence is removed with the three Checks that tested the requested numerical quotient; the quadric Checks have counterparts in AlgebraicModuliForArithmeticGeometryPartII §2.7."

## C05 — Carried over, untouched text: the README and `Suggested.lean` name older pins, and two library line numbers have moved

The manifest pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`; "Exact supplier contracts" (lines 1872 and 1880) and the module docstring of `Suggested.lean` (lines 15–16) name `1b1ccf4` and `2fd255d`. At `f98bd9c`, `card_squareClasses_padic_two` is declared at line 136 of `TauCeti/NumberTheory/LocalField/SquareClass.lean`, not 128 (README line 1907), and `IntegralLattice` opens at line 58 of `TauCeti/LinearAlgebra/IntegralLattice/Basic.lean`, not 63 (line 1880). The declarations exist. Naming the file and declaration without line numbers, and updating or dropping the hashes, would fix it.

## N01 — §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1764), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial (`χ(L⊗ω_Y) − χ(L) = L·K_Y = 0`). Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by two open pull requests

This pull request and #4856 both add a §7.10.3 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries). The description already says so.

## Previous findings

The previous report had no finding; its two small corrections are accounted for.

- C01 (five contracts still declared) — repaired: no `gap:` token and no "must provide" paragraph remains; §§2.3, 3.2, 3.3, 3.13, 8.2 cite sections, §8.2a and §8.4 state the two DI21 results here. The repair's own slips are C01–C04 above.
- C02 (older pins and moved line numbers) — not repaired: lines 1872, 1880, 1907 and `Suggested.lean` lines 15–16 are unchanged. Written again as C05.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.2a (new): vanishing of h² | H semiample, L·H>0 | `h²(L)=h⁰(L⁻¹⊗ω)`, degree on H is −L·H<0, so 0; `h²(L⊗ω)=h⁰(L⁻¹)`, same sign, 0 | Matches DI21 Thm 6.1 (ii); none |
| §8.2a: Euler characteristics | ω numerically trivial | `χ(L⊗ω)−χ(L) = ½[(L+K)·L − L·(L−K)] = L·K = 0` | Holds; from ω, not from H (N01) |
| §8.2a: inequality by contradiction | h⁰(L)>h⁰(L⊗ω) | then h¹(L)>h¹(L⊗ω)=h¹(L⁻¹); `h¹(Θ)=2h¹(L)+h⁰(O_Z) > 2h¹(L⁻¹)+h⁰(O_Z)=h¹(Ω¹)` | Contradicts equality in DI21 Thm 2.5; none |
| §8.2a: perfect k against DI21's algebraically closed k (§6) | base change k→k̄ | W₂(k)→W₂(k̄) flat: a lift stays a lift; h⁰(ω), h⁰(L), h⁰(L⊗ω) unchanged; 2-divisibility kept; DI21 §§1–2, 5 are over perfect k | Generalisation sound; none |
| §8.2a: lift ⇒ Yoneda class zero | τ≤1 F_*Ω• = [F_*O→ZΩ¹] | H⁰=O_Y′, H¹=Ω¹_Y′; splitting ≅ O⊕Ω¹[−1] kills the class in Ext²(Ω¹_Y′,O_Y′); supplier §9.10 gives it for i<p, here i≤1, p=2 | Only this direction is used; none |
| §8.2a against §8.3 | exceptional classical Y, L=ω(2C) | h⁰(L)=1 (§8.1), h⁰(L⊗ω)=h⁰(O(2C))=1; L·H=2C·H>0; L⊗ω=2C | Equality case, no W₂-lift, as §8.3 says; none |
| §8.2a: order-two hypothesis | supersingular Y, ω≅O | order 1, DI21 Thm 2.5 not applicable | §8.3 routes this case to §8.2; consistent |
| §8.4 route (changed): regularity | s=12, r=1, `f ≡ β₁₃·2 + Σβ_jT_j mod m²` | β̄_j=0 for j≤12 (Lemma 3.1), so rank B_pure=0; nonlifting ⇔ β̄₁₃≠0 (Lemma 3.2); f∉m², dim = 13−1 = 12 | Holds; none |
| §8.4 route: flatness | f=2; f=2−T₁² | f=2: A=k[[T]], regular of dim 12, 2=0, not flat; f=2−T₁²: A=W[√2][[T₂,…]], flat, e=2, A/2 singular | Injectivity from §8.3a is needed and used; none |
| §8.4: map A→V from §8.3a | levels V/π^(n+1) | versality lifts A→V/πⁿ to A→V/π^(n+1) compatibly; W→A→V injective, A a domain, so 2 a nonzerodivisor | Holds; none |
| §8.4 statement: dimensions | unobstructed, obstructed | W[[T₁..T₁₀]]: 11; W[[T₁..T₁₂]]/(f): 12 | "11 or 12" right; none |
| §2.3 route (changed): hypothesis of §7.10.3 | Enriques types; K3 | (h¹,h²)=(0,0) or (1,1): h¹−h²=0=dim Pic; K3: 0≠−1 | Hypothesis met by every Enriques type, fails for K3 as supplier's Check says; none |
| §2.3: b₁ form against dim Pic form | smooth proper surface | b₁=2 dim Pic⁰_red=2 dim Pic; b₁=0 ⇔ dim Pic=0 | README's "b₁=2(h¹−h²)=0" is the supplier's condition; none |
| §8.2 route (changed): finite flat lift of α₂ | base W₂(k), Artinian | §2.3: Pic^τ finite locally free of rank two, closed fibre α₂ | Supplies the lift §R07.6.12 (b) forbids; none |
| Contract entry for AlgebraicModuliForArithmeticGeometryPartII | nonsplit quadric over F_q | Num rank 1 over k, 2 over k̄; numerical triviality invariant, group not | C02 |
| Contract entry: users of §§3.7, 4.8–4.10 | *Needs:* of §§4.5, 5.2, 8.6 | cite NeronModelsAndSemistableAbelianVarietiesPartII §2.9, §2.9, nothing | C01 |

The rows of the previous review, of `e8a2a56`, for statements this change does not touch stand as written there.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes, at this head (new, last unit of its layer; absent on `main`) | yes: flatness under dim Pic = h¹(O)−h²(O); étale quotient by open Pic^τ with base change and geometric fibres | S locally Noetherian there; §2.3 passes to general S by approximation |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3, 2.5 | yes, on `main` | yes: Num(X/S), finite rank, triviality under field extension, Pic^τ = numerically trivial classes | C02 on the wording |
| §2.3 | WeilConjectures §7.12; SchemeAndStackFoundations §§1.2–1.9, 4.1, 0.9; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes | yes | unchanged items |
| §3.2 | AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3 | yes | yes | replaces the contract token |
| §3.2 | WeilConjectures §§7.12–7.14; SchemeAndStackFoundations §§1.3–1.9, 4.1, 2.15; InverseGaloisAndArithmeticFundamentalGroups §IG.0.3; EtaleCohomologyFoundations §F.0.2 | yes | yes | unchanged items |
| §3.3 | AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3 | yes | yes | replaces the contract token |
| §3.3 | SchemeAndStackFoundations §§1.3–1.9, 4.1, 2.2–2.4, 2.11, 2.15, 2.22, 5.9–5.10; ComplexComparisonPartII C3.2d.4 | yes | yes | unchanged items |
| §3.13 and Layer 3 Dependencies | SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.3, 4.2 | yes, on `main` and at this head | yes: vanishing of Hʲ(Ωⁱ), i≠j, i+j≤3, from ℤ_p-models at every p; a K3 over ℚ has a bad prime over W(F̄_p) | later in the merge order than this roadmap, both on `main`; dependency check clean |
| §3.13 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes | yes | unchanged item |
| §8.2 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes | yes, as for §2.3 | |
| §8.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1, §R07.6.12; AlgebraicModuliForArithmeticGeometry §7.6.1–§7.6.1a; ComplexComparisonPartII C3.2d.2; SchemeAndStackFoundations §§4.1–4.6 | yes | yes | unchanged items, read in the previous review |
| §8.2a | AlgebraicModuliForArithmeticGeometry §9.10 | yes | yes: `logFrobeniusSplitting`, perfect k, W₂-lift, i<p, boundary allowed empty | gives τ≤1 for p=2 |
| §8.2a | SchemeAndStackFoundations §0.29; §§2.6, 2.20; §§5.9–5.10; §§4.1–4.6 | yes | yes: Frobenius, coherent cohomology and duality, Riemann–Roch on surfaces, thickenings | |
| §8.3 | §8.2a (own); SchemeAndStackFoundations §§4.1–4.6, 2.6, 2.20 | yes | yes | |
| §8.4 | SchemeAndStackFoundations §§4.1–4.6 (hulls §4.4, obstructions §4.6) | yes | yes | contract token dropped; argument now in the section |
| Layer 8 Dependencies | AlgebraicModuliForArithmeticGeometry §§7.10.3, 9.10 | yes | yes | |

### Counts

- Source locators checked in the changed text: 12, all in DI21 and all right: Theorem 1.4 (p. 6), Proposition 2.3 (p. 8), Theorem 2.5 and Proposition 2.6 (p. 9), Lemma 3.1 (p. 10), Lemma 3.2 and Proposition 3.3 (p. 11), Corollary 3.4 (p. 12), Proposition 5.1 (p. 17), Proposition 5.3 (p. 18), Corollaries 5.4–5.5 (p. 19), Theorem 6.1 with proof (pp. 20–21); DI21 lines 263–290, 338–397, 426–520, 769–945. No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: the 16 rows above; the cited-nowhere list for this README is empty.
- Record: against the merge base, 9 layers kept, none retitled; one heading added (§8.2a), one removed (the unnumbered contracts subsection, C04). `Suggested.lean` unchanged.
- Library at the pin (Tau Ceti `f98bd9c`): `card_squareClasses_padic_two` (SquareClass.lean) and `IntegralLattice` (Basic.lean) opened for C05.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes 26 files (24 READMEs, 2 `Suggested.lean`), all in its own 24 folders; a trial merge of this head with `main` is clean.
- Title and description against this head: the counts 35 units in 12 suppliers, 30 + 2 = 32 closures and 24 READMEs agree with the diff; the sentences on this folder (citations of SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.3, 4.2 and AlgebraicModuliForArithmeticGeometryPartII, §8.2a, §8.4, §7.10.3 with b₁=0) agree with the head; omissions are C03 and C04. The merge-order block names the order against #4172, #4628 and #5417 and the clash of §7.10.3 with #4856.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared with the changed passages. Picard flatness and the étale numerical quotient in families: AlgebraicModuliForArithmeticGeometry §7.10.3; the numerical group over a field and contraction descent: AlgebraicModuliForArithmeticGeometryPartII; Fontaine's obstruction: SmallRamificationAndAbelianVarietyBaseCasesPartII; the differential obstruction of DI21 Theorem 6.1 is stated only in §8.2a here (searched on `main` and at the open heads). No open pull request drops an id this README cites.

Source independence: changed passages only; 6 passages compared with 1 source (DI21: Theorem 6.1 and its proof, Lemma 3.1, Lemma 3.2, Proposition 3.3, Theorem 2.5, Corollary 5.5), none shared beyond formulas and hypotheses the mathematics forces; largest share SCH23, as in the previous review (99 of 127 linked locators there); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read here.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed. The Fontaine locators now reached through SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.2–3.3 were not read.
- The seeded sample was not read: none of its fifteen targets lies in a changed passage.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target", with no source cited that proves them.
