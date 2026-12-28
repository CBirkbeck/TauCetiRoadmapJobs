# Review of HeightsRationalPointsAndObstructions (pull request #9835 at ec8eeec)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 13 changed lines since `8c4420f`. The change is one supplier addition, §1.20 (the Néron–Tate pairing through Néron models). I checked its five clauses, its route, its four Checks, its Milne and Conrad locators and its ten supplier citations, and found every statement in it true. One finding remains: the section is stated only over a finite constant field, although neither its statement nor its route uses that, so a general height section of this roadmap is cut down to its consumer's case. There are also two small corrections (one on untouched text) and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — §1.20 is stated only for curves over a finite field, though nothing in it uses the finiteness of the constant field

This roadmap's function-field heights hold over any field of constants. §0.10 polarizes every finitely generated K/k with k algebraically closed in K. §§1.10–1.11 (Lang–Néron and the height kernel) hold for every regular finitely generated K/k. §1.20 (line 931) instead fixes "a finite field k with q elements", which is the setting of its consumer, NeronModelsAndHeightsPartII, and not this roadmap's generality. A reader who needs the Néron-model form of the pairing over ℂ(t) or 𝔽̄_p(t) has nothing to cite.

I re-ran each step for an arbitrary field k, with X smooth projective and geometrically connected, so that k is algebraically closed in K as §0.10 requires:

- (a): k plays no part in the regularity of N⁰×_X M⁰, in the extension through SchemeAndStackFoundations §3.4, or in uniqueness through SchemeAndStackFoundations §3.9, whose hypotheses (smooth, separated, of finite type, with geometrically integral fibres, over a regular integral Noetherian base) the identity components meet.
- Finite index: N⁰(X) has finite index in A(K) because A has good reduction off finitely many places (NeronModelsAndSemistableAbelianVarieties §1.9) and each Φ_v(k(v)) is finite (§2.2 there). Milne's III Proposition 9.2 is the finite-field instance.
- (c) is a degree bound on the closure Z and uses nothing about k. So are (d), through §§0.10, 0.19 and 0.34, and (e).

Only the normalization λ(E) = log q·deg_k E uses q.

The smallest change is to let k be any field and write the pairing as ⟨x,y⟩ = deg_k(s\*𝒫) = Σ_v [k(v):k]·ord_v(t). Clause (d) then reads "is the Néron–Tate height of §0.19 for P in the normalization of §0.10". One sentence keeps the finite case: when k has q elements, λ = log q·deg_k gives the pairing with weights log q_v, which is log q times it. The finite index would cite NeronModelsAndSemistableAbelianVarieties §§1.9 and 2.2, keeping Milne for finite k. The 𝔽₄ Check stays as the finite case, and so do the consumer's uses of (a), (b), (d) and (e). The heading would then say "over the function field of a curve"; NeronModelsAndHeightsPartII quotes the title in its supplier contract.

## C01 — The README's lists do not record §1.20's new suppliers or its consumer

§1.20's *Needs:* line cites NeronModelsAndSemistableAbelianVarieties §§1.9, 2.1 and 2.2 and the Picard section SchemeAndStackFoundations §3.9. Neither the Dependencies of Layer 1 (line 952) nor the supplier contract (lines 108–109) records them: they name NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 5.1 and SchemeAndStackFoundations §§1.13–1.17, 2.3, 3.6 and §§3.1–7. The Downstream consumers (line 3030) do not name NeronModelsAndHeightsPartII, which uses §1.20 (a), (b), (d) and (e). A sentence at the end of each list would make it agree with the section: "NeronModelsAndSemistableAbelianVarieties §§1.9, 2.1, 2.2 and SchemeAndStackFoundations §3.9 for §1.20" in the Dependencies and the contract, and "NeronModelsAndHeightsPartII uses §1.20" among the consumers.

## C02 — Untouched text: README, References, line 3103, the Lieblich entry gives arXiv math/0511244 the wrong title

The entry reads "M. Lieblich, Moduli of twisted sheaves (arXiv math/0511244), §3.1". The paper at that id is *Twisted sheaves and the period-index problem* (title page of arXiv v4), and the locators of §§2.6a, 2.6c and 2.30 are in it. For a separate pull request: correct the title.

## N01 — §1.20 cites the Picard section of SchemeAndStackFoundations by its layer and a description

"SchemeAndStackFoundations Layer 3 (its section on Picard groups of faithfully flat families)", in the route and on the *Needs:* line, reads to the scheduling tools as a need of the whole of Layer 3. The section is §3.9 at this head, and NeronModelsAndHeightsPartII cites it that way. Writing `SchemeAndStackFoundations §3.9` would give the exact edge. Four other open pull requests (#8224, #8268, #8864 and #9800) also add a SchemeAndStackFoundations §3.9, and whichever merges second renumbers its addition and its citations.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.20 preamble, λ(E)=log q·deg_k E=Σ log q_v·ord_v(t) | E=O(v), [k(v):k]=2; t↦ft | λ=2 log q=log q_v (q_v=q²); shift Σ log q_v·ord_v(f)=log q·deg div f=0 | holds, independent of t | none |
| (a) rigidified extension, biadditive pairing | A=0; 𝒫⊗π\*O(v); split multiplicative I₅ at a degree-one place | ⟨0,0⟩=deg O_X=0; twisted value log q_v at (0,0), not 2·itself; Φ_v(k)=ℤ/5, index divides 5 | holds; rigidification needed | none |
| (a), finite index over any k (R01) | k=ℂ, 𝔽̄_p; bad places finite (NM §1.9) | N(X)/N⁰(X) ↪ ⊕_bad Φ_v(k(v)), finite étale so finite; Milne 9.2 only finite k | holds for every k | R01 |
| (b) local orders | t generating over open U | places of U contribute 0; total unchanged under t↦ft (degree of principal divisor 0) | holds | none |
| (c) bounded difference and limit | ℒ⊗π\*O(v); x of order n | difference shifts by constant log q_v; ⟨x,y⟩=0 and λ(s_n\*ℒ)/n²≤C/n²→0 | holds; Z argument checked: twisted section regular, degree ≥ −deg D | none |
| (d) equality with log q·ĥ_P and the §0.21 form | 𝔽₄, ĥ_L(x)=1; elliptic O(O) | b_L(x,x)=4−2=2, ⟨x,φ_Lx⟩=2 log 4≈2.773; ⟨x,φx⟩=log q·canonicalHeight(x)=log q·2ĥ_(O)(x) | agrees with Conrad Thm 9.10 and §0.21 Check | none |
| Convention (id×φ_L)\*P=m\*L−p₁\*L−p₂\*L | AS A2.3 with extra π²\*e\*L | e\*L trivial for rigidified L, extra factor 0 | holds | none |
| (e) one-variable form | n=2, ny=s′ | (id,s′)\*𝒫 generic fibre P_{2y}=2P_y; 2λ(s_x\*𝒫_y)=⟨x,2y⟩=2⟨x,y⟩ | holds | none |
| Check 1, A=0 | — | N⁰=M⁰=X, 𝒫 trivial, pairing 0 | true | none |
| Check 3, twist by π\*O(v) | any section s | λ shifts by log q·[k(v):k]=log q_v; /n²→0 | true | none |
| Check 4, constant E₀ | x∈E₀(k), y∈E₀^∨(k) | s\*𝒫 from Spec k, degree 0; twisted class gives log q_v at (0,0)≠0 | true (points torsion anyway) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.20 | AbelianSchemesAndArithmeticModuli §A2.2 | yes, on main (README line 909) | yes: dual and Poincaré bundle rigidified along both zero sections, field comparison | |
| 1.20 | AbelianSchemesAndArithmeticModuli §A2.3 | yes, on main (line 951) | yes: (id×φ_L)\*P is the doubly rigidified Mumford bundle | extra π²\*e\*L factor trivial for rigidified L |
| 1.20 | AbelianSchemesAndArithmeticModuli §A2.8 | yes, on main (line 1125) | yes: (1) abelian scheme over Noetherian normal base is projective | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, on main (line 156) | yes: Néron mapping property, A(K)=N(X) | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes, on main (line 389) | yes: abelian schemes are Néron models (Check 4) | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main (line 416) | yes: global Néron model over connected Dedekind base, abelian over dense open | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes, on main (line 616) | yes: global identity component, open smooth subgroup with connected fibres | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main (line 663) | yes: finite étale component group, G(k^sep)/G⁰(k^sep) ≅ π₀ | |
| 1.20 | SchemeAndStackFoundations §3.4 | yes, on main (line 7157) | yes: Pic → Cl bijective on locally factorial normal integral locally Noetherian schemes | |
| 1.20 | SchemeAndStackFoundations Layer 3 (Picard groups of faithfully flat families) | yes: §3.9, added by this pull request (line 7421) | yes: ker(Pic X → Pic X_η)=π\*Pic S for smooth separated finite-type π with geometrically integral fibres over regular integral Noetherian S | cited by layer (N01) |

- Source locators checked against the text: 3. Milne ADT III Proposition 9.2 (printed p. 295; MilneADT line 10583) gives the exact sequence starting 0→A°(X)→A(K)→⊕Φ_v(k(v)). Appendix C Proposition C.12 (printed p. 323; line 11568) gives the unique extension of the Poincaré biextension. Conrad Remark 9.9 and Theorem 9.10 (preprint p. 34; Conrad06 lines 1631, 1644) give ⟨,⟩=ĥ_P and (9.10). The seeded sample lies outside the changed passage, and the README flags no locator as unverified.
- Library declarations opened at Tau Ceti `f98bd9c3`: `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` (AlgebraicGeometry/Scheme/Regular/Scheme.lean), `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (RingTheory/RegularLocalRing/UniqueFactorization.lean, an instance), `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective` (AlgebraicGeometry/CartierDivisor/Factorial.lean, for integral Noetherian locally factorial X); each states what the route uses.
- Cross-roadmap citations resolved: 10 (table above). The internal §§0.10, 0.18–0.21 and 0.34 were read, and §0.31's exclusion is correct.
- Record: 13 insertions, no deletion; no heading, layer, item or Lean declaration removed. §1.20 is the next free id after §1.19, stands before Layer 1's Examples in the form of §1.19, and has no record line.
- Automatic checks: every check passed. Dependency check: `depcheck: 162 roadmaps, 1116 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged since the merge base): 7 `declaration uses sorry` warnings, no error. No declaration was added, so no `#check` pass or one-tactic probe was needed.
- Outside the folder: only the pull request's five other roadmap folders change, and the added lines carry no hidden characters. Title and description were read against the head: the sentence on supplier additions ("new sections at the end of a layer ... nothing else in those folders changes") holds for this folder.
- Filed text: none found.

Previous findings: the previous report (of another pull request, at `73c59de`) left no open finding. Its C01 (the Lieblich title) is in untouched text and is not repaired; it is C02 here. Its N01 concerned another folder.

Downstream use: NeronModelsAndHeightsPartII §3.4 step (5), "the height is ⟨x,y⟩/log p, log q times the Néron–Tate height of P in the §0.10 normalization", 5 clauses: identity components → NeronModelsAndSemistableAbelianVarieties §2.1; rigidified 𝒫 and the pairing → §1.20 (a); local-order form → §1.20 (b); equality with §0.19's height → §1.20 (d) with §§0.10, 0.19; polarization form → §1.20 (d) with §0.21.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII and ArakelovGeometryAndAbelianHeights (on main), and DivisorClassesOnSurfacesOverFiniteFields, NeronModelsAndHeights and AbelianDualityAndLifting (open). None states the Néron-model form of the pairing. DivisorClassesOnSurfacesOverFiniteFields §4.4 (b) defines the log q-weighted pairing through the Poincaré bundle and compares it with §0.21, and §1.20 (d) identifies the Néron-model pairing with that height. So the Néron-model description is owned here and the pairing's normalization for the Birch–Swinnerton-Dyer formula there.

Source independence: changed passages only. 6 passages of §1.20 (the statement; the routes of (a), (c), (d) and (e); the Checks) were compared with 2 sources (Milne ADT III pp. 295, 323; Conrad pp. 33–34). None shares wording beyond the formula (9.10) and the Mumford-bundle identity, which the mathematics forces. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §1.20 is the Néron-model form of the Néron–Tate pairing over function fields of curves, built from the extension of the Poincaré biextension to identity components (Milne, ADT, 2006, III Appendix C) and Conrad (2006) §9. NeronModelsAndHeightsPartII uses it for the regulator of the Birch–Swinnerton-Dyer formula over global function fields. This rests on the README, the consumer's README and the sources as read.

Scope: mainstream mathematics — §1.20 rests on Milne, *Arithmetic Duality Theorems* (Academic Press 1986; second edition BookSurge 2006, title page read), III Proposition 9.2 and Appendix C Proposition C.12, and Conrad, Enseign. Math. 52 (2006), Remark 9.9/Theorem 9.10 (venue as the references give it); arithmetic geometry; neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Conrad's journal pagination (Enseign. Math. 52, 2006): the cached text is the author's preprint, whose page 34 the README cites, as the rest of the README does.

## Source issues

- none

## For the human reviewers

- none
