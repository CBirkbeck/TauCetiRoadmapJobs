# Review of HeightsRationalPointsAndObstructions (pull request #9835 at 37595dd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `8c4420f`. The change is one supplier addition, §1.20 (the Néron–Tate pairing over the function field of a curve by Néron models), and one line among the downstream consumers. I checked that this head repairs the previous finding (the section now holds over any field of constants), recomputed its five clauses, its route and its four Checks in the new generality, and resolved its eleven supplier citations and the added consumer line; no finding remains. There is one small correction, on untouched text, and no format note; nothing is left for a human to decide.

## Previous findings

- R01 — repaired. §1.20 now opens "Let K be the function field of a smooth projective geometrically connected curve X over a field k" and puts "λ(E)=c·deg_k E, where c=log q if k is finite with q elements … and c=1 if k is infinite"; the finite index is derived from NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.9, 2.2, with Milne kept for finite k.
- C01 — not repaired: deferred (D01). Its consumer part is repaired: line 3036 names NeronModelsAndHeightsPartII among the downstream consumers.
- C02 — not repaired; it lies in untouched text and is C01 below.
- N01 — repaired. The route and the *Needs:* line cite "SchemeAndStackFoundations §3.9" and "SchemeAndStackFoundations §§3.4 and 3.9".

## C01 — Untouched text: README, References, line 3105, the Lieblich entry gives arXiv math/0511244 the wrong title

The entry reads "M. Lieblich, Moduli of twisted sheaves" with the link arXiv math/0511244. The paper at that id is *Twisted sheaves and the period-index problem*; the locators of §§2.6a, 2.6c and 2.30 are in it. For a separate pull request: correct the title.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.20 preamble, λ(E)=c·deg_k E | E=O(v), [k(v):k]=2; k=𝔽_q, k=ℂ; t↦ft | finite: λ=2 log q=log q_v (q_v=q²); ℂ: λ=1·1=1; shift c·deg div f=0 | holds, independent of t | none |
| Agreement of c with §0.10 | §0.10 curve weights [k(D):k] for every k | infinite k: c=1, pairing = §0.19 height; finite k: log q_v=[k(v):k]·log q, pairing = log q × height | consistent with (d) | none |
| (a) rigidified extension, biadditivity | A=0; 𝒫⊗π\*O(v) | ⟨0,0⟩=deg O_X=0; twisted value c·[k(v):k] at (0,0), not 2× itself | holds; rigidification needed | none |
| (a) finite index, any k | k=ℂ, 𝔽̄_p, imperfect k; I₅ fibre | A(K)/N⁰(X) ↪ ⊕_bad Φ_v(k(v)); Φ_v finite étale so each summand finite; I₅ split: index divides 5 | holds for every k | none |
| (b) local orders | t generating over open U | places of U contribute 0; total unchanged under t↦ft | holds | none |
| (c) bounded difference and limit | ℒ⊗π\*O(v); x torsion of order n | shift by constant c·[k(v):k]; ⟨x,y⟩=0, λ(s_n\*ℒ)/n²≤C/n²→0; on Z, πⁿ·t regular, degree ≥ −n·deg E | holds | none |
| (d) equality with c·ĥ_P and §0.21 form | 𝔽₄ and ℂ, ĥ_L(x)=1 | b_L(x,x)=4−2=2; ⟨x,φ_Lx⟩=2 log 4 (𝔽₄), 2 (ℂ); k algebraically closed in K since X geometrically integral | agrees with §0.21 Check | none |
| (e) one-variable form | n=2, 2y=s′ | (id,s′)\*𝒫 generic fibre P_{2y}=2P_y; 2λ(s_x\*𝒫_y)=⟨x,2y⟩=2⟨x,y⟩ | holds | none |
| Check 2 | symmetric L | (id,f)\*P=[2]\*L−2L=4L−2L=2L; ĥ=2·1=2 | true | none |
| Check 3 | twist by π\*O(v) | λ shifts by c·deg O(v)=c·[k(v):k]; /n²→0 | true | none |
| Check 4, constant E₀ | x∈E₀(k), y∈E₀^∨(k), k infinite (nontorsion allowed) | s\*𝒫 from Spec k, degree 0, matching §0.20's Check on constant points; twisted class gives c·[k(v):k]≠0 at (0,0) | true | none |
| Consumer line, 3036 | NeronModelsAndHeightsPartII §3.4 (5), §3.5 | (a), (b), (d) cited for the regulator; (c) for proper models; finite k throughout | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.20 | AbelianSchemesAndArithmeticModuli §A2.2 | yes, on main | yes: dual and rigidified Poincaré bundle | |
| 1.20 | AbelianSchemesAndArithmeticModuli §A2.3 | yes, on main | yes: Mumford map and (id×φ_L)\*P | |
| 1.20 | AbelianSchemesAndArithmeticModuli §A2.8 | yes, on main | yes: projectivity over a normal base | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, on main | yes: Néron mapping property, A(K)=N(X) | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes, on main | yes: abelian schemes are Néron models | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes: abelian over a nonempty open of a connected Dedekind base | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes, on main | yes: identity component, open with connected fibres | |
| 1.20 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes: π₀ finite with Galois action, so Φ_v(k(v)) finite | |
| 1.20 | SchemeAndStackFoundations §3.4 | yes, on main | yes: Pic and divisor classes on locally factorial schemes | |
| 1.20 | SchemeAndStackFoundations §3.9 | yes, added by this pull request | yes: kernel of Pic(X)→Pic(X_η) is π\*Pic(S) for smooth separated finite-type π with geometrically integral fibres over regular integral Noetherian S | four other open pull requests add a §3.9 there; the second to merge renumbers its addition and its citations (the description says which) |
| 1.20 | §§0.10, 0.18–0.21, 0.34 (own) | yes | yes: curve weights [k(D):k]; Tate limit; Néron–Tate heights; form b; model heights | §0.31 correctly not used |

- Source locators checked against the text: Milne ADT III Proposition 9.2 (MilneADT line 10583) and Appendix C Proposition C.12 (line 11568) stand where cited; both locators and Conrad Remark 9.9/Theorem 9.10 p.34 are given by the consumer's README, as the rule on additions requires. The seeded sample lies outside the changed passage; the README flags no locator as unverified.
- Library declarations: the three Tau Ceti names of the route are unchanged since the previous review, which opened them at the pin.
- Cross-roadmap citations resolved at this head: 10, plus the internal ones (table above).
- Record: 15 insertions, no deletion; no heading, layer, item or Lean declaration removed; §1.20 is the next id after §1.19, before Layer 1's Examples, with no record line and no hidden text in the added lines.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1165 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged since the merge base): 7 `declaration uses sorry` warnings, no error; no declaration added, so no probe was needed.
- Outside the folder: only the pull request's five other roadmap folders and its fingerprint-change record change. The description's sentences on this folder (§1.20 over any field, the consumer line, the renumbering of §3.9) agree with the head.
- Filed text: none found.

Downstream use: NeronModelsAndHeightsPartII §3.4 step (5), the height is ⟨x,y⟩/log p and ⟨,⟩ is log q times the Néron–Tate height of P, 5 clauses: identity components → NeronModelsAndSemistableAbelianVarieties §2.1; rigidified 𝒫 and pairing → §1.20 (a); local orders → §1.20 (b); equality with the §0.19 height → §1.20 (d) with c=log q; polarization form → §1.20 (d) with §0.21.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArakelovGeometryAndAbelianHeights; nothing shared (none states the Néron-model form of the pairing).

Source independence: changed passages only. 6 passages of §1.20 (statement; routes of (a), (c), (d), (e); Checks) compared with 2 sources (Milne ADT III pp. 295, 323; Conrad pp. 33–34), none shared beyond formulas the mathematics forces; arrangement not compared, since no layer is added, removed or reordered.

Research link: §1.20 is the Néron-model form of the Néron–Tate pairing over function fields of curves, built from the extension of the Poincaré biextension to identity components (Milne, ADT, 2006, III Appendix C) and Conrad (2006) §9. NeronModelsAndHeightsPartII uses it for the regulator of the Birch–Swinnerton-Dyer formula over global function fields. This rests on the README, the consumer's README and the sources as read.

Scope: mainstream mathematics — §1.20 rests on Milne, *Arithmetic Duality Theorems* (Academic Press 1986; second edition BookSurge 2006, title page read), III Proposition 9.2 and Appendix C Proposition C.12, and Conrad, Enseign. Math. 52 (2006), Remark 9.9/Theorem 9.10 (venue as the references give it); arithmetic geometry; neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Conrad's journal pagination (Enseign. Math. 52, 2006): the text read is the author's preprint, whose page 34 the README cites, as the rest of the README does.

## Source issues

- none

## For the human reviewers

- none
