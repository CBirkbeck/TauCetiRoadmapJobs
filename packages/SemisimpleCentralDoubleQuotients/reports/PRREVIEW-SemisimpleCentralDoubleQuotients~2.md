# Review of SemisimpleCentralDoubleQuotients (pull request #6849 at a520410)
**Verdict:** accepted

**Summary.** Accepted: the six findings of the previous review are repaired and the repairs introduce no new defect. The Gauss sum of 2.4 is now `pq·Σ_l ω^(∓l²)`, the map of 2.2 is a Hopf isomorphism onto `D_s(kG)` carrying `R_s` to the native `R_n`, and `Suggested.lean` states the obstruction of 3.2. There are one small correction and two format notes, none blocking. Two questions on the source and on the roadmap's size remain for the human reviewers.

## C01 — `metadata.toml` lacks the line `core = true`

The roadmap builds Hopf algebras and their representation categories, which is algebra, and its suppliers on main with the same topic (HopfBraidingAndDoubles, BraidedFusionAndModularData) carry `core = true` after `topic = "math.QA"`. Without the key the roadmap is passed over by workers that choose among the core roadmaps. Add the line after the topic.

## N01 — The supplier contract names a pull request

In "From BraidedFusionAndModularData and PivotalSpherical" (line 147), "(added by the HopfCentralQuotients pull request)" describes the state of the repository at one moment; a reader after the merge finds §§5.5–5.6 in BraidedFusionAndModularData and nothing else. The parenthesis can go; the description already states the dependency.

## N02 — The entry [Z] puts results of Sections 2 and 3 under "§4"

The reference reads "§4: Lemma 3.1, Corollary 3.3, Definition 2.7, Example 2.8, Propositions 4.18, …" (line 159). Definition 2.7 and Example 2.8 are in Section 2 and Lemma 3.1 and Corollary 3.3 in Section 3 of the source; "§§2–4" would be right.

## Previous findings

- R01 — repaired: "Over ℂ compute source τ±(A)=pq·Σ_l ω^(∓l²) … the double contributes |G|=pq (FiniteGroupDoubleSubcategories §3.3 at (K,H,B)=(G,1,1)) … Check τ+τ−=dim A: (pq)²·q=p²q³."
- R02 — repaired: "Construct the Hopf isomorphism A/AB⁺≃D_s(kG) by y↦a, x↦b⁻¹, e_g↦δ_(g⁻¹) … 1.3's formula maps to Σ_g δ_(g⁻¹)⊗g=Σ_g δ_g⊗g⁻¹=(R_s)₂₁⁻¹, the native R_n". The description says the same.
- R03 — repaired: `not_tensor_groupAlgebra` is stated as proposed; the module docstring names the four headlines on `A(p,q)` that are not statable and the missing carriers (double, R-matrix, ribbon element).
- R04 — repaired: 2.3 needs "BraidedFusionAndModularData §§0.1, 5.5", 2.4 "§§3.1, 5.5–5.6"; the contract now says §6.4 of PivotalSpherical gives the Deligne product "with no braiding or twist". Both sections exist at the head of the pull request that adds them and state what is used.
- R05 — repaired: "Over k=ℂ prove the D(kG) image is prime by the … criterion of FiniteGroupDoubleSubcategories §4.3"; the Summary says which two statements are made only for `k=ℂ`.
- R06 — repaired: "Take G, its normal form a^i b^j, order pq and trivial centre from FiniteGroupDoubleSubcategories §4.3, for the same p, q and r", with §4.3 on the `*Needs:*` line of 0.1.
- C01 — repaired: all fourteen TeX labels are replaced by the printed numbers of v2, each checked against the text.
- C02 — repaired: [Z] records the Journal of Algebra 662 (2025) article and says that its relation to the `A(p,q)` subsection is unverified.
- C03 — repaired: both docstrings and the module docstring mark the two phase identities as sanity checks of 2.3.
- C04 — repaired: the description no longer names supplier head hashes.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `G` from the supplier | `g◁x` against `bgb⁻¹`; supplier's `p≠q`, `q∣p−1`, exact order | `(a^i b^j)◁x=a^(ir)b^j=b(a^i b^j)b⁻¹`; supplier's hypotheses contain this roadmap's (odd `p,q`) | one owner of `G` | none |
| 1.3 group-quotient test | `z_k=[k=0]` in `R_s` | only `k=0` survives: `Σ_(i,j) e_(a^i b^j)⊗y^i x^(−j)`; under `x↦b⁻¹` second leg `a^i b^j` | agrees with 2.2 and Conventions | none |
| 2.2 map `e_g↦δ_(g⁻¹)`, `y↦a`, `x↦b⁻¹` | `Δ`; relations with `x`, `y`; `yx=xy^r`; image of `R_s` | `Σ_(uv=g)δ_(u⁻¹)⊗δ_(v⁻¹)=Δ^cop δ_(g⁻¹)`; `δ_(g⁻¹)b⁻¹=b⁻¹δ_((bgb⁻¹)⁻¹)`; `δ_(g⁻¹)a=aδ_((a⁻¹ga)⁻¹)`; `ab⁻¹=b⁻¹a^r`; `Σδ_g⊗g⁻¹` | Hopf map; R is `(R_s)₂₁⁻¹` | none |
| 2.2 inverse of `(R_s)₂₁` | product of `Σδ_g⊗g` and `Σδ_h⊗h⁻¹` | `Σ_g δ_g⊗1=1` | true | none |
| 2.3 centralizer by dimensions | supplier identity at nondegenerate `C` | `FPdim(E′)=p²q³/p²q²=q=FPdim(E)`, `E⊆` centralizer | true; supplier works over any algebraically closed field | none |
| 2.4 Gauss sum | (7,3); supplier formula at `(G,1,1)` | `τ+(double)=|G|/1·1=21`; `|21·Σω^(−l²)|²=441·3=1323=dim A` | true | none |
| 2.4 primality over ℂ | supplier's standing field | supplier Summary: "Work over ℂ"; 2.4 and Summary now restrict to ℂ | consistent | none |
| 3.2 / `not_tensor_groupAlgebra` | `H=K⊗kF`, `ε⊗α`; winding hypothesis; `H=k` | `(ε⊗α)(h₁)h₂=α(f)κ⊗f=h₁(ε⊗α)(h₂)`; value `α(f)≠1` on central `1⊗f`; Lean hypothesis is `h₁α(h₂)=α(h₁)h₂` | true; equals README 3.2 | none |
| worked example 3 | image of `Σe_g⊗g` under 2.2 | `Σδ_(g⁻¹)⊗g=Σδ_g⊗g⁻¹` | true | none |
| 3.3 control (cited by 1.3) | (7,3,2) | `ba=a²b↦a²b⁻¹`; `b⁻¹a=a⁴b⁻¹` since `2·4≡1 mod 7` | true | none |

The rows for the untouched statements stand as in the previous review, of `4a01ded`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HopfologicalAlgebra §3.1 | yes, main | yes | unchanged |
| 0.1 | FiniteGroupDoubleSubcategories §4.3 | yes, open head | yes | `G`, normal form, order `pq`, trivial centre |
| 1.3 | HopfBraidingAndDoubles §§1.1–1.2, 3.1–3.2 | yes, main | yes | unchanged |
| 1.3 | HopfCentralQuotients §0.2 | yes, open head | yes | `R_K=(π⊗π)(R)` |
| 2.2 | HopfBraidingAndDoubles §§3.1–3.2 | yes, main | yes | |
| 2.2 | HopfCentralQuotients §0.2 | yes, open head | yes | restriction functor, annihilator image |
| 2.3 | HopfCentralQuotients §§0.3–0.4, 1.1–1.2 | yes, open head | yes | |
| 2.3 | BraidedFusionAndModularData §0.1 | yes, main | yes | centralizer |
| 2.3 | BraidedFusionAndModularData §5.5 | yes, head of the HopfCentralQuotients pull request | yes | `FPdim(E)FPdim(E′)=FPdim(D)FPdim(E∩D′)`; nondegenerate case |
| 2.3 | ConcreteFusionCategories §§2.1–2.2 | yes, main | yes | |
| 2.4 | FiniteGroupDoubleSubcategories §§3.2–3.3, 4.1–4.3 | yes, open head | yes, over ℂ | §3.3 gives `τ+=|G|/|H|·Σ…`; 2.4 is over ℂ |
| 2.4 | BraidedFusionAndModularData §3.1 | yes, main | yes | `τ+τ−=dim` |
| 2.4 | BraidedFusionAndModularData §§5.5–5.6 | yes, head of the HopfCentralQuotients pull request | yes | ribbon `E⊠E′≃D` for nondegenerate `E` |
| 2.4 | PivotalSpherical §6.4 | yes, main | yes | Deligne product as fusion category only, as the contract now says |
| 0.2 | HopfologicalAlgebra §§2.1, 3.1 | yes, main | yes | §2.1 monoidal category of all `H`-modules; §3.1 `SmashProduct` carrier with its two algebra maps |
| 0.2 | PivotalSpherical §§2.1, 6.2–6.3 | yes, main | yes | §2.1 scalar traces; §6.2 global dimension without a pivotal structure; §6.3 pseudo-unitary pivotal structure over ℂ, spherical |
| 0.3 | HopfologicalAlgebra §3.3 | yes, main | yes | finite dual Hopf structure consumed from `TauCeti.ConvolutionDual`; module/comodule comparison |
| 0.3 | HopfBraidingAndDoubles §0.2 | yes, main | yes | evaluation and dual-basis identities, opposite-coalgebra adapter for `H₀∨cop` |
| 1.4 | HopfBraidingAndDoubles §2.2 | yes, main | yes | central unit `v`, `ε(v)=1`, `Δ(v)=(v⊗v)(R₂₁R)⁻¹` against the balanced twist |
| 1.4 | PivotalSpherical §§11.3, 11.5 | yes, main | yes | §11.3 centre finite semisimple, characteristic zero, algebraically closed; §11.5 centre of a spherical fusion category is ribbon |
| 3.2 | HopfologicalAlgebra §3.3 | yes, main | yes | finite dual of finite-dimensional `H` as a Hopf algebra |
| 3.2 | HopfBraidingAndDoubles §0.2 | yes, main | yes | pairing and dual-basis identities for the central pairing `α(g)` |
| 3.3 | HopfBraidingAndDoubles §3.1 | yes, main | yes | double on `H⊗H*cop` for finite-dimensional `H`, so its dimension is `(dim H)²` |

- Source locators checked against the text: 14 printed numbers of Z (Definition 2.7 at Z line 236, Example 2.8 line 247, Lemma 3.1 line 509, Corollary 3.3 line 548, Propositions 4.18, 4.19, 4.21 lines 894, 917, 930, (4.2) line 938, Remark 4.22 line 958, Lemma 4.23 line 980, Corollary 4.24 line 990, Theorem 4.25 line 1046, Lemma 4.26 line 1049, Corollary 4.27 line 1059), and the four new remarks on the source (Z lines 919–921, 938–941, 958–965, 1097).
- Library declarations: no new one opened; the statement of `not_tensor_groupAlgebra` is the one the previous review elaborated, and its elaborated type was compared with README 3.2.
- Cross-roadmap citations resolved: 14 rows above; 3 at the head of the HopfCentralQuotients pull request for BraidedFusionAndModularData Layer 5, 5 at open heads of new roadmaps, 6 on main.
- Dependency check: `depcheck: 99 roadmaps, 420 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: three UNRESOLVED lines, all for BraidedFusionAndModularData §§5.5–5.6 (set aside below); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; no section variables, so no binder is lost. No change outside the folder.
- One-tactic probe: not repeated for the two phase identities, which are now marked as sanity checks; the obstruction theorem needs the construction of a nontrivial character of `F` and is no padding.
- Filed text: none found.

Overlap check: read HopfCentralQuotients, ReducedYetterDrinfeldPrimeRibbonCategories, FiniteGroupDoubleSubcategories, HopfBraidingAndDoubles; the group `C_p⋊_r C_q` is owned by FiniteGroupDoubleSubcategories §4.3 and now cited from 0.1; HopfCentralQuotients puts the `A(p,q)` construction outside its scope; nothing else shared. BraidedFusionAndModularData §§5.5–5.6 are defined only by the open HopfCentralQuotients pull request, which the description names as a dependency.

Source independence: changed passages only: 5 passages compared with 1 source (Z), none shared (longest common run three words, a marked quotation in 2.2); largest share Z; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headline targets are the `A(p,q)` results of Zhou (2024, Props 4.19, 4.21, Remark 4.22, Theorem 4.25), an instance of constructing modular categories from central quotients of doubles after Laugwitz–Walton; primality of the double factor is Naidu–Nikshych–Witherspoon's criterion. Rests on Z, read, and the README's references.

Scope: mainstream mathematics — headline targets from K. Zhou, arXiv:2403.02643v2, recorded by Crossref as Journal of Algebra 662 (2025) 832–851 (record read; published text not read); notions (doubles, factorizability, centralizers) as in Etingof–Gelaki–Nikshych–Ostrik, AMS 2015, per the README. Author of the source differs from the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The Journal of Algebra text of Z: the publisher's page refuses access; only the Crossref record was read.
- [NNW] and [EGNO] were not opened; no changed passage rests on a locator in them.

Automatic checks set aside as false positives: the section check — its three unresolved citations are of BraidedFusionAndModularData §§5.5–5.6, which it looks for in that roadmap as it is on main; both sections exist, with the statements used, at the head of the open HopfCentralQuotients pull request, which adds them to that roadmap and which the description lists as a dependency that merges first.

## Source issues

- **Error** in Z at equation (4.2), printed p. 24: the source says the R-matrix has coefficient `ω^(jk)` and second leg `y^i z_k x^j`; it should be `ω^(−jk)` and `y^i x^(−j) z_k`, as its own proof of Proposition 4.21 derives; affects a stated result.
- **Gap** in Z at Corollary 4.24 and Proposition 4.21, printed pp. 24–25: the source says the listed relations present the algebras; it should also list `Σ_i Z_i = 1` and `Σ_g e_g = 1`; affects a stated result.
- **Gap** in Z at Proposition 4.19, printed p. 23: the source says the quotient is ribbon, citing only the factorizability corollary; it should give a ribbon element, for example `v=u` since `S²=id`; affects the proof.
- **Gap** in Z at Theorem 4.25, printed p. 27: the source says dimension and Corollary 4.27 suffice; it should also exclude dual group algebra factors, by Lemma 4.26 applied to the dual; affects the proof.
- **Misprint** in Z at Remark 4.22, printed p. 24: the source says `B` is generated by `z_i` for `1≤i≤l`; it should be `1≤i≤q`; affects nothing.
- **Misprint** in Z at the proof of Corollary 4.27, printed p. 27: the source says `x^p=1`; it should be `x^q=1`; affects nothing.

## For the human reviewers

- The README cites arXiv:2403.02643v2 and records a Journal of Algebra 662 (2025) article by the same author under another title; neither the author nor I could read it to confirm that it contains the `A(p,q)` subsection.
- The roadmap plans one family of examples from one subsection (4.4) of one paper; whether a single example family merits its own roadmap is yours to decide.
