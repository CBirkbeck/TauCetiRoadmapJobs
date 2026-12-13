# Review of EllipticCohomology (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 314 changed lines since `66d1f26`. The six units the pull request adds (E2 item 6, E3 item 1, E5 items 1–3, E6 item 1), their Checks, the lines added to the Dependencies, the downstream consumers, the supplier contracts and the References were read in full: every count and identity in them was recomputed, the two cited sources were read at their locators, and each cited supplier section was opened. Nothing in them is false or unsupported, so the folder is accepted, with one small correction (the description states no order with the other open pull request that rewrites this README) and no format note. Nothing is left for a human to decide.

## C01 — The description states no order with the open pull request that divides this README's layers into sections

Pull request #4629 ("Divide the remaining large layers into sections") also rewrites `TauCetiRoadmap/EllipticCohomology/README.md`: at its head Layer 1 carries new headings (`### 1.1 Elliptic moduli comparison (E1.1)`, `### 1.2 Étale site, stack cohomology and the Weierstrass atlas (E1.2)`) and its needs lines cite those ids, while the units added here cite "Layer 1", "Layer 2 items 2 and 3", "Layer 5 item 1". The two heads conflict (in `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/README.md`), and the description of this pull request does not mention #4629, so a reader cannot tell which of the two is rebased on the other, nor that the six new units then need their place in the sectioned layers.

One sentence in the description would do, for instance: "#4629 also edits the READMEs of EllipticCohomology and GeneralAlgebraicKTheoryPartII; whichever merges second takes `main` in, and the six units added to EllipticCohomology keep their item numbers at the end of their layers." Nothing in the folder changes for this.

## Previous findings

- The previous review (of `081d5ca`) had no finding. Its one small correction, that the description did not state the two passages added to the HermitianKTheoryOfPoincareCategories README, is repaired: the description now says "HermitianKTheoryOfPoincareCategories §0.1, whose statement is unchanged, gains an *In Tau Ceti* line naming the library's modules with involution".
- Since `081d5ca` the folder changed only by the merge of `main`, which rewrote section citations tree-wide ("E1's" to "Layer 1's", "E5.1" to "Layer 5 item 1"); in the six added units each rewritten citation still names the section it named before.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| E2 item 6: category FG_p, composition (i′,f′)∘(i,f)=(i′∘i,f′∘i′^*f) | types of the three maps | i′^*f: i′^*i^*Γ₀→i′^*Γ₀′; f′: i′^*Γ₀′→Γ₀″; composite has source (i′i)^*Γ₀ | well typed; Lurie's α is the inverse, as the text says | none |
| E2 item 6: maps E(k,Γ₀)→E(k′,Γ₀′), same height only | h=2→h′=1; h=h′ | Hom in FG_p empty for unequal heights (isomorphism preserves height), yet a height-two theory maps to its K(1)-localization; equal heights: Lurie 5.0.2(ii), Remark 5.0.6 | restriction needed and present | none |
| E2 item 6 Check, h=1, k=𝔽_p | Γ₀ multiplicative | A=W(𝔽_p)=ℤ_p (no u_i for h=1); Aut(𝔽_p)=1; Aut(𝔾_m)=ℤ_p×; [−1] is ψ⁻¹: +1 on π₀, −1 on π₂ | holds | none |
| E2 item 6 Check, Honda height 2 over 𝔽_(p²) | p=2, p=3 | [p](x)=x^(p²) has 𝔽_p coefficients, so σ^*Γ₀=Γ₀; ζ^p=ζ iff (p²−1) divides (p−1): 3∤1, 8∤2 | holds | none |
| E3 item 1: C: y²=x³−x over 𝔽₃ | point counts | x³−x=0 on 𝔽₃: 3 points + ∞ = 4; trace 0; π²=−3; #C(𝔽₉)=9+1+6=16; −3≡1 mod 4, so C₉[4]⊂C(𝔽₉), 16=16 | holds | none |
| E3 item 1: Aut(C₉) = (u,r,0,0), u⁴=1, r∈𝔽₃ | substitute x=u²x′+r, y=u³y′ | u⁶y′²=u⁶x′³−u²x′+(r³−r): needs u⁴=1 and r³=r; 4·3=12; 𝔽₉× cyclic of order 8 has 4 such u | 12 automorphisms, all over 𝔽₉ | none |
| E3 item 1: supersingular points of Y_full(4)⊗𝔽₃ | orbit counts | \|GL₂(ℤ/4)\|=16·6=96; 96/12=8 geometric points; deg(π−α)=3+1−Tr(πα⁻¹)∈[1,7] since 2√3<4, so 16∤deg; 8/2=4 closed points; stabilizer 96/4=24=\|G₂₄\| | holds | none |
| E3 item 1 Check, (u,r)=(i,0) | i²=−1 in 𝔽₉ | u²=−1, u³=−i: x=−x′, y=−iy′; (−i)²y′²=−y′², (−x′)³+x′=−(x′³−x′); Frobenius: i³=−i | holds | none |
| E3 item 1 Check, N=2 | −1 on C₉[2] | −P=P for 2-torsion, so −1 fixes every basis: orbits not free | holds | none |
| E6 item 1: C: y²+y=x³ over 𝔽₂ | point counts | x=0: y∈{0,1}; x=1: y²+y=1 no root; +∞: 3 points, trace 0, π²=−2; #C(𝔽₄)=4+1+4=9; −2≡1 mod 3, so C₄[3]=C₄(𝔽₄) | holds | none |
| E6 item 1: Aut(C₄) = (u,s²,s,t), u³=1, s∈𝔽₄, t²+t=s³ | substitute x=u²x′+r, y=u³y′+u²sx′+t | y′: u³=1; x′²: r=s²; x′: s=s⁴; constant: t²+t=r³=s⁶=s³ on 𝔽₄; 3·4·2=24, t∈𝔽₄ always | 24, all over 𝔽₄ | none |
| E6 item 1: one supersingular point, G₄₈ | bases of C₄[3] | \|GL₂(𝔽₃)\|=(9−1)(9−3)=48; 48/24=2 orbits; e(πP,πQ)=e(P,Q)²=e(P,Q)⁻¹ in μ₃, so Frobenius exchanges them; residue field 𝔽₄; \|G₄₈\|=24·2 | holds | none |
| E6 item 1 Check, (1,1,1,ω) | ω²+ω+1=0 | r=s²=1, t²+t=ω²+ω=1=s³; x=x′+1, y=y′+x′+ω; Frobenius gives t=ω² | holds | none |
| E5 item 1 Checks | R=Hℤ, R=0 | π₁Line=ℤ^×=ℤ/2, π_k=π_(k−1)Hℤ=0 for k≥2: Bℤ/2; ΣHℤ⊗Σ⁻¹Hℤ≃Hℤ but ΣHℤ≄Hℤ; π₀End=ℤ, π₀Aut={±1}; Mod₀=0 | holds | none |
| E5 item 2 Checks | X=S¹, a=−1, a=1; X empty | colim over Bℤ = cofiber(1−a); a=−1: cofiber of 2 on S, π₀=ℤ/2; a=1: cofiber of 0 = R⊕ΣR; empty colimit 0 | holds | none |
| E5 item 3 Checks | X=ℤ; X nonabelian, O associative | R⊗Σ^∞_+ℤ = R[t,t⁻¹]; π₀(Hℤ⊗Σ^∞_+X)=ℤ[X] with gh≠hg as basis elements | holds | none |
| E5 item 3: underlying object of the operadic left Kan extension | fibre over the identity operation | index category: lists (x₁,…,x_r) with an operation in O(r); the identity of the colour is terminal among active maps to it; EnhancedDerivedSheaves §E3.1 gives finality of that fibre, a copy of X | colimit is colim_X L_f | none |
| E4.U Check, change of κ̄_S (seeded sample, untouched text) | ℤ/8, generator g | κ̄_S+τ²ν²κ=κ̄_S+4κ̄_S=5κ̄_S; 4·5g=20g=4g; 4y=4g has the 4 solutions g,3g,5g,7g | holds; agrees with CDvN Proposition 5.9 | none |

Supplier citations of the added sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E2 item 6 | BordismFormalGroups §1.5 | yes | yes | height over a field of characteristic p, isomorphism invariance, h≥1 |
| E2 item 6 | BordismFormalGroups §5.4 | yes | yes | Landweber exactness, for the formal group of the realization |
| E2 item 6 | BordismFormalGroups §5.5 | yes | yes | universal deformation over R[[t₁,…,t_(h−1)]]; R=W(k) for perfect k named as the standard form |
| E2 item 6 | GeneralizedCohomology §2.11 | yes | yes | quasicategorical and operadic foundations; names EllipticCohomology as a consumer |
| E3 item 1 | BordismFormalGroups §6.4 | yes | yes | smashing localizations and fracture |
| E3 item 1 | BordismFormalGroups §6.5 | yes | yes | Borel finite-group actions, homotopy fixed points, K(n)-local norm |
| E3 item 1 | ModularCurves §2.6 | yes | yes | α²−[tr α]α+[deg α]=0 and (tr α)²≤4 deg α; its own Check uses y²=x³−x over 𝔽₃ |
| E3 item 1 | ModularCurves §5.2 | yes | yes | Y_full(N) affine for N≥3, rigidity, adjugate GL₂(ℤ/N)-action, determinant to μ_N^prim |
| E3 item 1 | ModularCurves §7.3 | yes | yes | supersingular formal group of height 2; finitely many supersingular points |
| E5 item 1 | GeneralizedCohomology §2.11 | yes | yes | as above |
| E5 item 1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | Mod_A(C) symmetric monoidal under relative tensor with unit A, extension of scalars |
| E5 item 1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | presentable ∞-categories and spectra |
| E5 item 2 | EnhancedDerivedSheaves §E3.1 | yes | yes | Kan extensions as pointwise colimits |
| E5 item 2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | as above |
| E5 item 3 | EnhancedDerivedSheaves §E3.1 | yes | yes | finality of the fibre over a terminal object of a coCartesian fibration |
| E5 item 3 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | ∞-operads, O-monoidal ∞-categories, strong and lax O-monoidal maps |
| E5 item 3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | operadic algebras as inert-preserving sections |
| E6 item 1 | BordismFormalGroups §6.5 | yes | yes | as above |
| E6 item 1 | ModularCurves §2.6, §5.2, §7.3 | yes | yes | as for E3 item 1; §5.2 also gives the Weil-pairing determinant |

Dependency check output: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Downstream use: GeneralAlgebraicKTheoryPartII §8.6's supersingular fixed-point description, 4 clauses: E₂ of a supersingular curve over 𝔽₄ or 𝔽₉ → E2 item 6; GL₂(𝔽₃)-equivariant L_K(2)TMF(3)≃E₂ → E6 item 1; L_K(2)TMF≃E₂^hG₂₄ at 3 → E3 item 1; the faithful Galois extension → not provided here, and that consumer keeps its own declaration for it.

- Source locators read against the text: 5 for the change (Goerss Theorem 3.6 and 3.6(1), `goerss-tmf` line 656; Lurie Theorem 5.0.2 with (ii), printed pp. 216–217, Remarks 5.0.6 and 5.0.7, printed p. 220, `lurie-elliptic-ii` lines 7437–7559) and 5 for the sample (CDvN Propositions 5.4 and 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11, printed pp. 50–51, `cdvn-dss` lines 1792–1870). Each supports the statement made.
- Library declarations opened at the pin: `WeierstrassCurve.isSupersingular_iff_j_eq_zero_of_char_two` and `…_of_char_three` in `TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular.lean`, with `IsSupersingular` defined there as no nonzero p-torsion over `AlgebraicClosure K`, as the contract says; Mathlib `WeierstrassCurve.variableChange_def` in `Mathlib/AlgebraicGeometry/EllipticCurve/VariableChange.lean`.
- Cross-roadmap citations resolved: the 19 rows above, and the two consumer sentences (ChromaticHomotopyTheory §4.2 needs Layer 2 item 6; GeneralAlgebraicKTheoryPartII cites item 6 in §§4.26, 4.27, 4.29, 6.1a, 6.2, 6.3, 8.4, 8.5, E3 item 1 and E6 item 1 in §8.6, E5 items 1–3 in §4.31 and items 2–3 in §4.32).
- Record: against the merge base 314 insertions and no deletion; no layer or item removed or retitled; one heading added (`### From TauCetiRoadmap.EnhancedDerivedSheaves`); the new units stand at the end of their layers, carry no record line and no gap wording.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52 and 63) and nothing else. The file is unchanged by the pull request, has no section variable, and its two theorems (the invariant-ring theorem and the kernel presentation) were judged by reading not to close in one tactic.
- Files changed outside the folder: only the nine other roadmap folders the pull request owns.
- Description against the head: the table's six units, the same-height restriction of E2 item 6, the operadic left Kan extension of E5 item 3, the sources of E2 item 6 and the added reference all agree with the head; no section is removed or renumbered and no supplier is dropped. The one omission is C01.
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII; Lubin–Tate deformations belong to BordismFormalGroups §5.5, which names this roadmap as owner of the Goerss–Hopkins–Miller realization; R-lines and Thom R-modules belong here (GeneralAlgebraicKTheoryPartII's scope says so); BString belongs to StringOrientation; the faithful Galois extension TMF[1/3]→TMF(3) is not stated here.

Source independence: 6 passages compared with 2 sources (changed passages only), none shared; largest share Carrick–Davies–van Nigtevecht, 27 of about 110 source mentions; contents not compared (no layer added, removed or reordered).

Research link: E2 item 6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie 2018, Theorem 5.0.2); E3 item 1 and E6 item 1 are the K(2)-local descriptions of TMF at 3 and 2; the roadmap aims at the Carrick–Davies–van Nigtevecht descent computation (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- E3 item 1, E5 items 1–3 and E6 item 1 cite no source; they were checked by computation and against the supplier sections their needs lines cite, not against a published statement.
- The description's reasons for the declarations it leaves open, and its notes on the other nine folders, were read only where they name EllipticCohomology; each folder has its own review.
- Whether the heads of this pull request and #4629 conflict was taken from the computed overlap of the two heads; only the README of #4629 was read here.

## Source issues

- none

## For the human reviewers

- none
