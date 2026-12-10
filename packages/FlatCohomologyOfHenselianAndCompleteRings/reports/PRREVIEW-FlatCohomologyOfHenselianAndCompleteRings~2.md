# Review of FlatCohomologyOfHenselianAndCompleteRings (pull request #2272 at 78fa45e)

**Verdict:** accepted

**Summary.** Accepted: no finding. The fifteen sampled statements agree with Česnavičius–Scholze §§5.6–5.7, Bouthier–Česnavičius §2.1 and the Stacks tags at their locators, with the same hypotheses; every Check was recomputed and holds; the two Lean headlines elaborate with all their binders and are not vacuous. The folder is unchanged since the previous review, so four of its small corrections and both format notes stand; with two new ones there are six small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description still calls the roadmap a Part II of SchemeAndStackFoundations

Carried from the previous review; not repaired. The description's prose opens "This roadmap builds the complete and henselian theory of fppf cohomology … as a Part II of SchemeAndStackFoundations". The README at this head is a roadmap of its own name and nowhere calls itself a Part II, so a reader looks for a base roadmap that this one extends and for an introduction saying where that one stops. Write "This new roadmap builds …, on top of SchemeAndStackFoundations, PrismaticCohomologyPartIII §6.0 and PurityForFlatCohomology Layer 3".

## C02 — The comparison of henselian nonunital subrings with henselian pairs is credited to a roadmap target, but the pinned Tau Ceti already proves Gabber's criterion

In §2.0, the second law under "Henselian nonunital subrings" (line 202) says that `(A,I)` is henselian exactly when `I` is henselian as a nonunital subring, and cites Stacks 09XI and SchemeAndStackFoundations §0.14 `henselian_pair_characterisations`. An implementer reading this waits for that roadmap target, or proves the criterion again. The pinned Tau Ceti has it: `TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add` (`TauCeti/RingTheory/Henselian/RootCriterion.lean`) states that `HenselianRing R I` holds exactly when `I` lies in the Jacobson radical and every `Xⁿ(X−1)+p`, `n≥1`, `p` of degree at most `n` with coefficients in `I`, has a root in `1+I`. The law is this theorem together with the remark that the quasi-inverse clause is Jacobson containment. Likewise `henselianRing_of_le` (`TauCeti/RingTheory/Henselian/Ideal.lean`: an ideal contained in a henselian ideal is henselian) is the third law for ideals of a ring. Name both in the law and add them to the table under "From Tau Ceti".

## C03 — The 1.4 proof route asks for the dimension bound in characteristic p, but applies it to rings killed by pⁿ

Carried from the previous review; not repaired. The route of 1.4 (line 97) applies the restricted continuity lemma of 1.3, "whose required dimension bound holds in characteristic p", to the functors `RΓ(−/ᴸpⁿ,G)`. Their `π₀` is killed by `pⁿ`, which is not characteristic `p` for `n≥2`, so the route as worded covers only `n=1`. The source uses the bound for `p`-henselian `π₀`, "for instance killed by some pⁿ" (CS24, proof of Lemma 5.6.5, p.74; CS24 line 3096, citing Corollary 5.3.7). That is PurityForFlatCohomology §3.4, already on the *Needs:* line. Write "whose dimension bound holds when π₀ is p-henselian, for instance killed by a power of p (PurityForFlatCohomology §3.4)".

## C04 — The last clause of 1.6 has no route, and its *Needs:* line omits what that clause uses

Carried from the previous review; not repaired. 1.6 ends: if `R` is classically `I`-complete, the `lim¹` term is `lim¹ₙ G(R/Iⁿ)` (line 117). The route (line 125) stops at "keeping the derived point group in the degree-one kernel", and the *Needs:* line lists only §1.5, PurityForFlatCohomology §3.3 and EnhancedDerivedSheaves E2:towers.1. The source gets the clause by running the degree-one argument of Lemma 5.6.4 again on the positive homotopy groups of the `r`-truncated quotients `R/ᴸ(a₁ⁿ,…,a_rⁿ)` (CS24 Example 5.6.7, p.76; CS24 lines 3175–3180); that argument uses the deformation triangle and the perfect amplitude `[−1,0]` of `e*L_(G/R)`. Add one sentence to the route and gap:cohomology-deformation and gap:flat-group-cotangent-amplitude to the *Needs:* line.

## C05 — The 2.6 proof route places the supports "on the complement of U"; they lie in U ∩ V(I)

The route of 2.6 (line 292) begins "Use Noetherian formal comparison and excision to compare supports on the complement of U". The complement of `U` in `Spec R` is a closed subset of `V(I)` disjoint from `U`, and no cohomology of `U` is supported there. The comparison that is needed, and that the source makes, is `RΓ_Z(U,G)≃RΓ_Z(U×_R R′,G)` for `Z=U∩V(I)`, whose complement in `U` is the punctured spectrum of 2.5 (CS24, proof of Corollary 5.6.13, p.77; CS24 lines 3249–3253). Write "to compare the cohomology of `U` with supports in `Z=U∩V(I)`, locally on `U`".

## C06 — PurityForFlatCohomology's consumer line says this roadmap's Layer 1 imports its §7.10; no target here does

Carried in part from the previous review. This pull request renames the consumer in `TauCetiRoadmap/PurityForFlatCohomology/README.md`, whose line 244 now reads that §7.10 is "imported by FlatCohomologyOfHenselianAndCompleteRings (its Layer 1 Brauer comparison)". Layer 1 here (§1.2) uses HeightsRationalPointsAndObstructions §2.6c `Brauer.affine_comparison`; §7.10 appears only in the Conventions, for schemes with an ample invertible sheaf, and on no *Needs:* line. A reader of either README is told of an edge that is not there. Change the parenthesis to "(its Conventions, for non-affine schemes)", or drop the clause. The other half of the earlier remark, the PerfectoidQuotientsPartII line crediting this roadmap with the pro-fppf site, is unchanged at this head (line 1652); the description already describes it as rewritten, which a later commit on the branch, touching only that README, does.

## N01 — The supplier tables cite library declarations by file and line number

Carried; unchanged. The tables under "From Mathlib" and "From Tau Ceti" give 33 references of the form `Mathlib/RingTheory/Henselian.lean:80`, and the prose "line 551", "line 322", "line 111". Line numbers drift with the next commit of the library; the declaration's name and file are enough.

## N02 — Two Tau Ceti supplier rows name declarations nothing in the roadmap uses

Carried; unchanged. `TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor` and `TauCeti.smoothAffineGroupSchemeProperty_inverseImage` (lines 403–404) occur in no layer, *Needs:* line or supplier contract. Drop them, or say which target consumes them.

## Questions for the author

- The README states twenty supplier contracts of the form "What X must provide" (nine on SchemeAndStackFoundations, eight on PrismaticCohomologyPartIII §6.0, three on DerivedModuleAlgebra). I found no plan that carries these slugs, so I could not see how the three supplier roadmaps are told of them. Each cited section exists on main and none of the twenty is already a stated target there; is an announcement to the suppliers intended?

## Verified sound

Previous review (same head): C01 description "Part II": not repaired (C01 above). C02 description silent on the sibling READMEs: repaired, the description now names both and counts the four Purity lines. C03 sibling consumer lines: partly (C06). C04, C05, N01, N02: not repaired (C03, C04, N01, N02 above).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 (CS24 L5.6.2, p.71; CS24 line 2974) | ℤ_p,(p); ℤ,(p); 𝔽_p⊕𝔽_p[1], I=0 | ℤ_p henselian; Jac(ℤ)=0∌p so hypothesis fails; (R,0) henselian trivially | matches source, I arbitrary |
| 1.2 (L5.6.3, p.71; line 2982) | ℤ_p, μ_p; ℂ⟦t⟧, μ_n | Pic=0, Br(ℤ_p)=Br(𝔽_p)=0 ⇒ H²=0 both; H¹(ℤ_p,μ_p)=ℤ/p≠0=𝔽_p^×/p | holds; five-lemma route checked |
| 1.3 (L5.6.4, pp.72–73; line 3000) | a=1; ℤ_p, a=p, μ_p | A=Rlim 0=0; Hⁱ(ℤ_p,𝔾_m)=0, i≥1 ⇒ Hⁱ(μ_p)=0, i≥3; A/ᴸp=𝔽_p likewise | holds |
| 1.4 (L5.6.5, pp.74–75; line 3081) | a=1; functors RΓ(−/ᴸpⁿ,G) | all rings 0; π₀ killed by pⁿ, characteristic p only for n=1 | statement holds; route wording C03 |
| 1.5 headline (Thm 5.6.6, p.75; line 3138) | r=0; A=ℤ/p², a=p; ℤ_p, μ_p | constant tower; ker=coker of p is 𝔽_p so π₁(A/ᴸp)=𝔽_p; lim (ℤ/pⁿ)^×/p=ℤ/p | holds; not statable at pins |
| 1.6 (Ex 5.6.7, pp.75–76; line 3162) | ℤ_p, μ_p, p odd; I=0 | μ_p(ℤ/pⁿ)=1+pⁿ⁻¹ℤ/pⁿ, transitions trivial ⇒ lim=lim¹=0; H¹=ℤ/p→0 onto | holds; C04 |
| 1.7 (Rem 5.6.8, p.76; line 3181) | u_h=1+t·h(tᵖ) in 𝔽_p⟦t⟧ | u_h=c·u_k, c∈𝔽_p⟦tᵖ⟧: exponents ≡0 give c=1, then h=k; 𝔽_p{t} countable | holds |
| 2.0 points, sheaf, cohomology (CS24 §5.2.5, p.55) | μ_p on ℤ/p²; α_p on 𝔽_p[t]/tᵖ; ℤ/2 on ℚ×ℚ; μ_{p²}→μ_p | 1+pℤ/p²≅ℤ/p; sections (t), dim p−1; 4 idempotents, e+f−2ef; (1+m)ᵖ=1+mᵖ=1 on 1+(t)≠1 | Checks true and discriminating |
| 2.0 henselian nonunital (BC22 §2.1.1, p.5; SP 09XI = L15.11.6(5)) | ⊥; B⊂B nonzero; 3ℤ_(3); B×0⊂B×C | y=0, r=0 works; x=−1: 0·(1+y)≠1; T²−T−3 disc 13 non-square; conditions read x+y+xy=0, intrinsic | Lean body = criterion; C02 |
| 2.1 (BC22 L2.1.3, pp.6–7; BC22 line 253) | A=ℤ_(p)^h, F=Hom_A(ℤ_p,−) | ring endomorphisms of ℤ_p preserve pᵏℤ_p ⇒ identity ⇒ F(A)=∅, while id∈F(Â) | holds; negative control valid |
| 2.2 headline (Cor 5.6.9, p.76; line 3190) | (ℤ_(p)^h,p), μ_p; (𝔽_p⟦t⟧,t), α_p | (1+pR)/(1+p²R)=𝔽_p ⇒ H¹=ℤ/p→0; coker F=𝔽_p⟦t⟧/𝔽_p⟦tᵖ⟧≠0→𝔽_p/𝔽_pᵖ=0 | holds; Lean = README; `simp` leaves goal |
| 2.3 headline (Cor 5.6.10, p.76; line 3209; BC22 Thm 2.1.15, pp.11–12) | (A,I) coset topology; (ℤ_(3),3ℤ_(3)); indiscrete ℚ; discrete B, B′=0 | B̂=A/I; Br(ℤ_(3))[3]∋(⅓ at 2, −⅓ at 5)≠0=H²(𝔽₃,μ₃); Br(ℚ)[2]≠0, B̂=0; B̂=B identity | hypotheses needed; Lean hypothesis = ideals of B′ |
| 2.4 (Ex 5.6.11, p.77; line 3217) | R=𝔽_p, μ_p; t^{−k}·t^{n+k}R{t}⊂tⁿR{t} | topological ring; completion R⟦t⟧[1/t]; Br(𝔽_p((t)))[p]=ℤ/p; unit classes countable vs uncountable | holds |
| 2.5 (Cor 5.6.12, p.77; line 3223) | I=0; I=(1); ℤ_(p)^h→ℤ_p | cofibre C: π₀A⊗C=0 ⇒ C=0 by induction; 1∈Jac ⇒ ring 0; 𝔽_p⊗ᴸℤ_p=𝔽_p, Br(ℚ_p)[p]=ℤ/p | holds; five lemma needs Hⁱ(A), i≥2 only |
| 2.6 (Cor 5.6.13, p.77; line 3239; BC22 Cor 2.3.5(c)(ii), pp.30–31) | I=0; U=D(p); four-lemma at i=2 | R=R′; ℤ/p→ℤ/p; injectivity at i=2 needs H¹ of puncture onto, unknown ⇒ BC22 input needed | holds; route wording C05 |
| 3.1 (L5.7.1, p.78; line 3261) | A=𝔽_p, I=0, M=A[1]; M=0 | π₁A⊗π₀M=0≠𝔽_p=π₁M ⇒ not flat, excluded; 0 discrete | holds |
| 3.2 headline (Thm 5.7.2, pp.78–81; line 3288; SP 0954=L47.8.2, 0A6R=L47.9.1, §47.10) | I=(1); I=0; A=𝔽_p[t^{1/p^∞}], A′=A×𝔽_p; A′_n | fib(id)=0; U=∅; A′/ᴸt=A/ᴸt×0 flat, 𝔽_p torsion over domain A; structure map s(a)^{pⁿ} forced | holds; Koszul route avoids SP 0954's Noetherian limit |
| Conventions F, V (CS24 Example 4.1.2, p.36; line 1495) | 𝔽_p: ℤ/p, μ_p | V=σ⁻¹=id ⇒ V−1=0, H⁰=H¹=𝔽_p; V=pσ⁻¹=0 ⇒ V−1=−1, both 0=𝔽_p^×/p | convention pinned |
| Worked examples | ℤ/p²→𝔽_p; ℤ→ℤ_p | Tor_i^{ℤ/p²}(𝔽_p,𝔽_p)=𝔽_p all i ⇒ residue condition fails; 𝔽_p⊗ᴸ_ℤ ℤ_p=𝔽_p holds | true |
| `flatCohomology` universes | `HasExt`, `HasSheafify` probes | `HasExt.{u+2}` from `HasDerivedCategory.standard` elaborates; `HasSheafify` at u+1 found, at u not found | headlines not vacuous; README claim true |

- Source locators read at the text: 27. CS24: Lemma 5.6.2 to Theorem 5.7.2 (14), §5.6.1, §5.2.5, Example 4.1.2, the pages of §§5.1.11–5.5.3 cited in the contracts; BC22: §2.1.1, Lemma 2.1.3, Proposition 2.1.4, Theorem 2.1.6, §2.1.12–Theorem 2.1.15, Corollary 2.3.5; Stacks 09XI, 0954, 0A6R, 04D1; C19 §1.5; DJ Theorem 1.1.
- Library declarations opened at the pins: all 12 Mathlib and 21 Tau Ceti rows of the supplier tables exist under the names given; also `HenselianRing` (fields `jac`, `is_henselian`), `pointsFppfSheaf` (`GrpCat`-valued), `cohomologyZeroSectionsEquiv` and `cohomologyPresheafObjIsoOverH` (both for `AddCommGrpCat.{v}` with `v` the morphism universe, as the README says), and the two Tau Ceti declarations of C02.
- Cross-roadmap citations resolved on main: every cited section and name of SchemeAndStackFoundations (§§0.12, 0.14, 0.15, 0.21, 1.13–1.15, 1.18–1.22, 2.1–2.7, 2.9, 2.9a, 2.10, 2.11, 2.15, 2.22, Layer 4), PrismaticCohomologyPartIII §6.0 (three names), PurityForFlatCohomology (§§0.2, 0.3, 2.1, 3.2–3.6, 7.10; §§3.2–3.6 read against the contract paragraph), HeightsRationalPointsAndObstructions §2.6c, DerivedDeRhamCohomology §1.22, EnhancedDerivedSheaves, DerivedModuleAlgebra, PerfectoidQuotients, PerfectoidQuotientsPartII, ArcTopologyAndDescent.
- Supplier contracts: twenty, each against its cited section; none asks for a stated target of its supplier (PrismaticCohomologyPartIII §6.0 has the Bégueri resolution, animated cohomology and the deformation triangle only inside a proof route).
- Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; all ten supplier roadmaps are on main. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only. `#check @` of the six declarations agrees with the README, no binder lost. One-tactic probe: `simp` does not close §2.2. No padding, no sorry'd data, no `set_option`.
- Changes outside the folder: only the READMEs of the pull request's two other roadmap folders (one line in PerfectoidQuotientsPartII, four in PurityForFlatCohomology).

Downstream use: henselian invariance (summary, first theorem; §2.2), 5 clauses: henselian pair → Mathlib `HenselianRing`; G → Tau Ceti `FiniteLocallyFreeCommAffineGroupSchemeCat`; Hⁿ_fppf → §2.0 `flatCohomology` (free sheaf on the representable, `Abelian.extFunctor`); reduction map → its value on `Ideal.Quotient.mkₐ`; Ext universe → `HasExt` instance argument, inhabited by `hasExt_of_hasDerivedCategory`.

Downstream use: algebraization (second theorem; §2.3), 6 clauses: topological ring with additive uniformity → `IsTopologicalRing`, `IsUniformAddGroup`; open nonunital subring → `NonUnitalSubring`, `IsOpen`; henselian → §2.0 `IsHenselianNonunitalSubring`; neighbourhood basis of ideals of B′ → explicit hypothesis on additive subgroups; completion → `UniformSpace.Completion` with `UniformSpace.Completion.algebra`; Hⁿ_fppf → §2.0.

Downstream use: complete continuity (third theorem; §1.5), 6 clauses: animated R-algebra → EnhancedDerivedSheaves E5:animation.1; finite ideal of π₀A → Mathlib `Ideal.FG` on π₀; derived I-completeness → DerivedModuleAlgebra §§1.2, 1.6; derived Koszul quotient → DerivedModuleAlgebra §0.K.1 with animated pushouts; RΓ(A,G) → gap:animated-flat-cohomology (PrismaticCohomologyPartIII §6.0); Rlim → EnhancedDerivedSheaves E2:towers.1.

Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent, PrismaticCohomologyPartIII (on main; the open pull requests that revise ArcTopologyAndDescent were searched for the same results); nothing shared is owned twice: animated flat cohomology, p-adic continuity and principal excision are PrismaticCohomologyPartIII §6.0's, supports, nil-invariance, finite-ideal excision and fpqc hyperdescent PurityForFlatCohomology Layer 3's, arc hyperdescent ArcTopologyAndDescent §§11.2, 11.5, 12.7's, all imported here; CS24 §§5.6–5.7, the Cauchy-net criterion and henselian nonunital subrings are stated by no other roadmap on main or open.

Source independence: 21 passages compared with 3 sources (CS24, BC22, SP), none shared beyond formulas and statements the mathematics forces (longest run 14 words, the lifting clause of BC22 Lemma 2.1.3 in §2.1); largest share CS24, 47 of 77 locator mentions; contents compared with CS24 §§5.6–5.7: items 1.1–1.7, 2.2–2.6, 3.1–3.2 are Lemma 5.6.2 to Theorem 5.7.2 in source order, an order the *Needs:* lines force (1.1, 1.2 → 1.3 → 1.4 → 1.5 → 1.6 → 2.2 → 2.3 → 2.4; 2.2 → 2.5 → 2.6; 1.5, 3.1 → 3.2), while the three layers are not the source's two sections (§5.6 is divided at Corollary 5.6.9 and 2.0, 2.1 come from elsewhere): independent.

Research link: the headlines are the continuity formula, henselian invariance, algebraization and adic descent with supports of Česnavičius–Scholze 2024 (§§5.6–5.7); the μ_n case of henselian invariance is an unpublished result of Gabber (CS24 p.76); algebraization rests on Bouthier–Česnavičius's Cauchy-net criterion, built for torsors on loop groups. Rests on the README summary and CS24 pp.76–77.

## Not verifiable

- None in the sample. BG80, R70 and Y18, cited only inside supplier contracts, were not opened; the README flags no locator as unverified.

## Source issues

- **Gap** in CS24 at proof of Theorem 5.7.2, p.81: the source says cohomology of W(A) with supports in J is the colimit of RHom out of W(A)/Jⁿ, citing Stacks 0954; it should justify this for the non-Noetherian W(A) (0954 computes J-power torsion, which agrees with supports for Noetherian rings), or use Koszul complexes (Stacks 0A6R); affects the proof.
- **Misprint** in CS24 at Example 5.6.7, p.75: the source says "for i ≥ 2" before a display that treats i ≥ 1 and i ≥ 2 separately; it should drop that leading restriction; affects nothing.
- **Misprint** in CS24 at proof of Lemma 5.6.2, p.71: the source says the ring A "an extension" of its a-adic completion, the verb missing; it should read "is an extension"; affects nothing.
- **Misprint** in CS24 at §5.6.1, p.71: the source says I is generated by a₁,…,a_n and then uses the tuple a₁ⁿ,…,a_rⁿ; it should name the generators a₁,…,a_r; affects nothing.
- **Misprint** in CS24 at proof of Theorem 5.7.2, p.79: the source says the common fibre satisfies the analogues of (5.7.2.1), (5.7.2.2) and (5.7.2.2); it should end with (5.7.2.3), as on p.80; affects nothing.
- **Misprint** in CS24 at proof of Theorem 5.7.2, p.81: the source says faithful flatness modulo (a₁,…,a_n); it should be modulo (a₁,…,a_r); affects nothing.

## For the human reviewers

- none
