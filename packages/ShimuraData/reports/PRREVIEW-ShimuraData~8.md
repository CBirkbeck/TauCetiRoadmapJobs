# Review of ShimuraData (pull request #4856 at e010cdd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `cc01c42`. The two units added at the end of Layer 4 (§4.12, Deligne's Hodge-type liftings through fundamental representations, and §4.13, invariant forms of fundamental Hodge embeddings) were recomputed on explicit data and read against Kisin–Pappas–Zhou §7.2 in the published text, Deligne 1.3.8–1.3.10 and 2.3.4–2.3.11, and the proof of Kisin–Pappas Lemma 4.6.22; the four added list lines and every supplier citation of the new units were checked. Both findings of the previous review are repaired (the existence of `W` is now clause (o) with a correct descent argument, and the route of §4.13 now works among alternating invariant forms and gets nonemptiness from `ψ` itself), and no finding remains. There are five small corrections and two format notes, none blocking (one correction and both notes concern untouched text, for a separate pull request); nothing is left for a human to decide beyond the final approval.

## C01 — In type `A`, Deligne's Proposition 2.3.10 is stated for a larger set `S` than §4.12 uses; the locator that covers §4.12's `S` is his Remark 2.3.11

The source line of §4.12 (line 1078) gives "2.3.9 and Proposition 2.3.10 with its proof, pp.272–273, for (o), (c) and (e)". Deligne's proposition takes `S` to be the largest set of vertices satisfying 2.3.7(b), (c) (p.272). §4.12 takes, in type `A_n`, the first and last vertex of every `D_v` (line 1065). The two differ when `n≥3` and the special vertex is the first or the last at every noncompact place (signature `(1,n)` or `(n,1)`): there every vertex is underlined in Table 1.3.9, since `∧^k` of the standard representation of `SU(1,n)` has two Hodge types, so Deligne's `S` is all of `D`. For the smaller `S` the reflex field of (e) and the derived group of (c) follow by the same construction, which Deligne records in Remark 2.3.11, pp.273–274 (any set satisfying (b), (c); derived group `G(𝒮)`, reflex field the compositum). Adding "and Remark 2.3.11, pp.273–274, for the set `S` of type `A`" to the source line would make the citation support (e) as stated.

## C02 — The set `S` in types `B`, `C`, `D^ℝ` is defined by the typography of a table, and in type `D₄` "the first vertex" is not determined

A reader cannot write `S` down from §4.12 alone. For the remaining types line 1065 says the vertices at noncompact places are "among the vertices underlined in Deligne's Table 1.3.9 (p.261)". The condition behind the underlining is one line of mathematics: the fundamental weight `ϖ_s` satisfies `⟨μ, ϖ_s + τ(ϖ_s)⟩ = 1`, with `μ` the cocharacter of the special vertex and `τ` the opposition involution (Deligne (1.3.6.1) and 1.3.8, p.261). Stating that condition, with the table as its locator, would make the definition independent of the source's layout.

For `D₄` the phrase "in type `D^ℍ_n`, the first vertex of every `D_v`" is ambiguous: the automorphism of `D₄` fixing the special vertex exchanges the other two extremities, and at a compact place there is no special vertex at all. Deligne settles it in the `D₄` paragraph of Table 2.3.8 (p.272): the vertex is the unique extremity of `D_v` outside the Galois orbit of the special vertices, and the case where two such extremities remain is counted as `D^ℝ`. One clause saying so would fix the object.

## C03 — The *Needs:* line of §4.12 names no supplier for the Dynkin diagram, its types and the Galois action on it

The statement uses the Dynkin diagram of `G₂,ℂ` as a union of the `D_v`, its type, the action of `Gal(ℚ̄/ℚ)` on it and the opposition involution (lines 1065–1067). The *Needs:* line (line 1080) cites ReductiveGroups Layers 6 and 10 only. The supplier contract of this README already takes based roots from ReductiveGroups Layer 7 (line 1633), and ReductiveGroups Layer 9D is the layer on classification and forms; naming the layer that supplies the diagram with its Galois action would let an implementer find it. I did not check which unit of Layer 9D states the action on the diagram of a non-split group.

## C04 — The description's paragraph on sources does not list §4.12 among the units that cite new locators

The description says: "A new unit cites only a source and locator that the consumer's or the supplier's README already gave, with these exceptions." ShimuraData is not among the exceptions, but §§4.12–4.13 cite locators that neither this README at the merge base nor ShimuraVarietiesPartII gives: Deligne 2.3.4(b), 2.3.7–2.3.10, Table 1.3.9, Table 2.3.8 and Remark 1.3.10, and Kisin–Pappas–Zhou §7.2.6 and Lemma 7.2.8; the reference list gains Kisin–Pappas. I read each of these at its locator and they support the text (see the table), so the roadmap needs no change; the description would be right with a sentence such as "ShimuraData §4.12 cites Deligne 1.3.9–1.3.10 and 2.3.4–2.3.10 for the set `S`, the field `K_S`, the existence of `W` and the reflex field, and §4.13 cites KPZ Lemma 7.2.8; Kisin–Pappas is added to that README's references."

## C05 — Untouched text: README §3.19, `boundedNormHodgeClasses` (line 694), still names no route or supplier

Raised by the two previous reviews and unchanged: the theorem of Cattani–Deligne–Kaplan is "not derived in this section", and its inputs (the nilpotent-orbit results of ShimuraVarieties §§3.5b.1–3.5b.2, GAGA, a normal-crossings compactification) are not listed. For a separate pull request.

## N01 — Untouched text: "How to read the build" (line 21) places §§4.10–4.11 but not §3.19 or §§4.12–4.13

A clause such as "§4.12 follows §§4.7 and 4.10, and §4.13 follows §4.12" would complete the guide. For a separate pull request, since this one may not change that line.

## N02 — Untouched text: in Scope and ownership (line 1570), "uniqueness (§4.12)" means ShimuraVarieties §4.12, and this README now has a §4.12 of its own

Writing "ShimuraVarieties §4.12" there would prevent the misreading. For a separate pull request.

## Verified sound

Previous findings, at this head:

- R01 (route of §4.13): repaired. Line 1084 now reads "The `H^κ`-invariant alternating `F`-bilinear forms on `V` … Those `Φ` among them for which `Φ(x,h_σ(i)y)` is positive definite form an open subset, which contains the restriction of `ψ` to `V_σ`, since `G^κ=ker c` preserves `ψ` (§4.10(b))"; HodgeStructures is no longer cited.
- R02 (existence of `W`): repaired. Clause (o), line 1067: "such a `W` exists for some `n≥1`: the class of `⊕_{s∈S}W(s)` is `Gal(ℚ̄/ℚ)`-stable because `S` is, so a form of it over a finite Galois extension `L` … has complexification `(⊕_{s∈S}W(s))^{[L:ℚ]}`", with `K_S` and the `F`-structure derived in the same clause.
- C01 (unused `p`-adic conditions): repaired. `K` is any CM extension of `F` and `T` any set lying bijectively over `I_c`; the choice at `p` is a separate sentence with its construction.
- C02 (Deligne locators): repaired (Table 1.3.9, p.261; Table 2.3.8, pp.271–272; 2.3.7–2.3.8 and Remark 1.3.10 in (c)); what remains is C02 above.
- C03, N01, N02 (untouched text): not repaired; repeated as C05, N01, N02.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §4.12 (o), existence of `W` | `W_L` a form over Galois `L`, restricted to `ℚ` | `(W_L)⊗_ℚ L=⊕_γ γ^*W_L`; each `γ^*W_L⊗ℂ≅⊕W(γs)=⊕W(s)`; total `(⊕W(s))^{[L:ℚ]}`, `n=[L:ℚ]` | holds |
| §4.12 (o), `K_S` and its action | Deligne 2.3.4(b), p.270 | Galois acts through `Gal(K_D/ℚ)`, `K_D` totally real or CM; isotypic summands `W(s)^n` distinct, permuted as `S` | holds |
| §4.12 (o), `F→K_S` | `G_ℂ=∏H_v`, `W_v=⊕_{s∈D_v}W(s)^n` | `W⊗_{F,v}ℂ=W_v`, `H_v` acts on `W_v` only; action is Weil restriction of an `F`-morphism | holds |
| §4.12, choice of `T` at `p` | `𝔭` split as `𝔓𝔓̄`; `σ∈I_c` with extensions `τ`, `τc` | `τc` induces `c(𝔓)≠𝔓`; `γτ` induces the prime of `τ` and lies over `γσ`, so `γτ∈T` when `γσ∈I_c` | holds (KP p.206) |
| §4.12 (a)–(e) and Check | `(PGL₂,ℍ^±)`, `F=ℚ`, `K` imaginary quadratic, `n=1` | `G″=SL₂·K^×`, compact centre `K¹`; `G′=G=SL₂·K^×`, dim 5; `G^der=SL₂→PGL₂`, kernel `μ₂`; `T=∅`, `E=ℚ` | holds; Check true |
| §4.12 (b), `(G′∩GSp)°` | `a∈F^×` with `ψ(ax,ay)=λψ(x,y)` | adjoint for `ψ(x,h(i)y)`: `a_σ²=λ` on each `V_σ`, so `a∈G_m·`finite; `(G′∩GSp)°=Res H^♯·C·G_m` | holds |
| §4.12 (e), `I_c≠∅` | `F` real quadratic, `H=PD^×`, `D` ramified at `σ₂` only | `K_S=F`, `T={τ}` over `σ₂`; `E^ad=σ₁(F)`, `E(K^×,h_T)=τ(K)`; compositum | agrees with Deligne 2.3.10(i) |
| §4.12 (e), type `A`, `S` not maximal | `SU(1,n)`, `n≥3`, at every noncompact place | Deligne's `S`: all `n` vertices; README's: 2 per `D_v`; reflex field by Remark 2.3.11 | true; locator C01 |
| §4.12, `S` in `D₄` | special vertex `s`, extremities `e₁,e₂` | automorphism fixing `s` swaps `e₁,e₂`; Deligne picks the one outside `Gal·Σ(X)` | under-determined; C02 |
| §4.12 (c), `G₂^der` a quotient | Deligne 2.3.7, p.271 | any Hodge-type lift has `G^der=G(𝒮)`, dominated by the maximal one `Res H^♯` | holds |
| §4.13, symmetry and alternation | `Φ` invariant, `J=h_σ(i)`, `J²=−1` | `Φ(y,Jx)=−Φ(Jx,y)=−Φ(J²x,Jy)=Φ(x,Jy)`; conversely `B` symmetric gives `Φ(y,x)=−Φ(x,y)` | holds |
| §4.13, open set not open in all forms | `V=std⊗K` from `PGL₂` | invariant forms `det⊗Tr(a·x·ȳ)`, dim 2; alternating iff `a∈ℚ`, dim 1 | README's sentence true |
| §4.13, conclusion | `G=G^κ·w_X(G_m)` | `G^κ` fixes `Tr∘Ψ`; `w_X(t)=t⁻¹` scales by `t⁻²`; `(Tr∘Ψ)_ℝ=⊕_σΨ_σ` positive with `h(i)` | holds |
| §4.13 Check | `F` real quadratic, `Ψ=det`, `a∈F^×` | form `σ₁(a)D₁⊕σ₂(a)D₂`, `D_j=x₁y₁+x₂y₂`; mixed signs indefinite; `Z_{G,0}=1`, `G^κ=Res SL₂` | Check true |
| Line 1100 (Layer 4 Dependencies) | *Needs:* of §4.12 | ReductiveGroups Layer 10 is in that line and in no older entry | true |
| Line 1564 (consumers) | ShimuraVarietiesPartII at this head | §2.2 line 387 cites §4.12; contract line 1340 states §4.12; §§2.3–2.4 build on it | true |
| Line 1633 (ReductiveGroups contract) | ReductiveGroups §10B | simple modules by dominant weight; §4.12 uses fundamental ones | true |
| Line 1664 (reference KP) | Numdam text | p.206 is the 86th page, so the article starts on p.121; Lemma 4.6.22 pp.205–206 | true |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.12 | §4.10 (local) | yes | yes | `Z_{H,0}`, `H^κ`, `G=G^κ·w_X(G_m)` |
| §4.12 | §4.7 (local) | yes | yes | reflex field of a product, for (e) |
| §4.12 | ShimuraVarieties §§P.1–P.5 | yes, `main` | yes | Hodge and abelian type (P.1), reflex fields (P.3) |
| §4.12 | ReductiveGroupsPartII §RG2.0a | yes, `main` | yes | Weil restriction of group schemes (RG2.0a.2) |
| §4.12 | ReductiveGroups, Layer 6 | yes, `main` | yes | centres, derived groups, central isogenies |
| §4.12 | ReductiveGroups, Layer 10 | yes, `main` | yes | simple modules of fundamental highest weight (§10B); the rational form is (o) |
| §4.13 | §4.12 (local) | yes | yes | fundamental embedding, `H′` |
| §4.13 | §4.10 (local) | yes | yes | `G^κ=ker c`, `G=G^κ·w_X(G_m)` |
| §4.13 | ShimuraVarieties §§P.1–P.5 | yes, `main` | yes | Hodge embedding into a Siegel datum |
| §4.13 | ReductiveGroupsPartII §RG2.0a | yes, `main` | yes | Weil restriction, `F`-structure |

Downstream use: ShimuraVarietiesPartII §2.2 (a Hodge-type cover with prescribed `K`, `T`), 5 clauses: abelian-type datum → ShimuraVarieties §P.1; `H^♯`, `S` → §4.12 (with C02 for `D₄`); rational `W` → §4.12(o); `K`, `T` at `p` → §4.12, the sentence on the choice of `T`; reflex field → §4.12(e).

- Record: comparing the README at `cc01c42` with this head, no layer, item or id is removed or retitled; §§4.12–4.13 are added after §4.11 under ids the base did not use; three old lines grow by one sentence at their end inside the Layer 4 Dependencies, the downstream consumers and the ReductiveGroups contract; one reference entry is added. `Suggested.lean` is unchanged.
- Source locators checked against the text: 14 (KPZ §§7.2.1–7.2.3, pp.76–78, Lemma 7.2.5, p.78, §7.2.6 and Definition 7.2.7, pp.78–79, Lemma 7.2.8 and proof, p.79, in the published text; KP proof of Lemma 4.6.22, p.206; Deligne Table 1.3.9, p.261, Remark 1.3.10, p.262, 2.3.4(b), p.270, 2.3.7–2.3.8, pp.271–272, 2.3.9 and Proposition 2.3.10 with proof, pp.272–273). Of the seeded targets only §4.12 lies in the change; the README flags no locator as unverified.
- Library at the pins: no pure Shimura datum or Hodge embedding carrier in Mathlib or Tau Ceti (Tau Ceti has the Deligne torus and Cartan involutions, `TauCeti/Algebra/AlgebraicGroup/DeligneTorus/`), so §§4.12–4.13 are not statable, as the module docstring says of Layer 4.
- Cross-roadmap citations resolved: 10 supplier citations (table above) and the consumer ShimuraVarietiesPartII at this head.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all pass. Elaboration of `TauCetiRoadmap/ShimuraData/Suggested.lean` gives the single warning `declaration uses sorry` at 50:8. Outside the folder the pull request changes only the roadmap folders named as its own.
- Overlap check: read ShimuraVarieties, PerfectoidShimuraVarieties and ReductiveGroupsPartIII; nothing shared. A search of `main` and the open roadmap pull requests for fundamental Hodge embeddings and Hodge-type liftings finds them only in this roadmap and its consumer ShimuraVarietiesPartII. No id of this roadmap is dropped or defined only by an open revision; the other open pull requests listed as conflicting with this one conflict in other folders.
- Source independence: changed passages only; 9 passages compared with 3 sources (KPZ §§7.2.1–7.2.3, Definition 7.2.7, Lemma 7.2.8 and proof; KP proof of Lemma 4.6.22; Deligne 2.3.4, 2.3.9, proof of 2.3.10), none shared beyond runs the definitions force (the longest names the standard representation of the orthogonal group). Largest share Milne, *Introduction to Shimura varieties*; contents not compared, since the diff adds, removes or reorders no layer.
- Research link: §4.12 states Deligne's Hodge-type liftings of abelian-type data (Deligne 1979, Proposition 2.3.10) in the form Kisin–Pappas (2018, Lemma 4.6.22) and Kisin–Pappas–Zhou (2026, §7.2) use, and §4.13 their Lemma 7.2.8; ShimuraVarietiesPartII uses both for integral models of abelian-type Shimura varieties at parahoric level. Rests on the README and the sources read.

## Not verifiable

- Deligne's text is an image-only scan read through OCR: the underlining in Table 1.3.9 and parts of Table 2.3.8 are not legible, so the vertex sets were taken from the prose of 1.3.8, 1.3.10 and 2.3.7–2.3.8 and from KPZ §7.2.3.
- Which unit of ReductiveGroups Layer 9D states the Galois action on the Dynkin diagram of a non-split group was not checked (C03).

## Source issues

- **Misprint** in KPZ at proof of Lemma 7.2.8, p.79: the source says the space of invariant forms tensored over ℚ with F is the product over real places; it should be tensored over ℚ with ℝ; affects nothing.
- **Error** in KPZ at proof of Lemma 7.2.8, p.79: the source says the polarization forms are open in the space of all invariant bilinear forms; they are alternating, so open only among invariant alternating forms, where Ψ must be chosen; affects the proof.
- **Error** in KPZ at §7.2.3, p.77: the source says that in type A_n the field K_S is a CM extension of F; for n=1 the first and last vertices coincide and K_S=F is totally real; affects nothing.
- **Gap** in KPZ at §7.2.3, p.77: the source takes the leftmost vertex of each diagram in type D^ℍ_n; for n=4 this does not single out a vertex, and Deligne's Table 2.3.8 supplies the Galois-invariant choice; affects nothing.

## For the human reviewers

- none
