# Review of CrystallineCohomology (pull request #4856 at a1a2867)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `ccdc014`, all in the proof sketch of §CR.7.4, together with the pull request's title and description. Both small corrections of the previous review are repaired: the perfectness of RΓ_dR(X/R) is now derived by a limit over both p^e and (t₁,…,t_n)^m with every step cited, and the point s∘φ^N is described with its σ^N-twisted W-structure. Both repairs were recomputed and hold, and the title and description agree with this folder's change. Accepted; no finding, no small correction, no format note, and nothing is left for a human to decide.

## Previous findings

The previous review had no finding; its two small corrections are accounted for here.

- C01 — repaired: "RΓ_dR(X/R) is the derived limit over e and m of the complexes RΓ_dR(X⊗R/(p^e,(t₁,…,t_n)^m)), which are perfect […] RΓ_dR(X/R) is perfect with these complexes as its derived reductions (Stacks, More on Algebra, Lemma 09AW)".
- C02 — repaired: "the point s∘φ^N, a point for the W-structure of O_K twisted by σ^N (so β_(s∘φ^N) takes values in K⊗_(W,σ^N)H^i_crys(X₀/W), and F^N identifies its fibre with the fibre at s)".

## Verified sound

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| Sketch: R/(p^e,(t)^m) and unit (1) of CR.3 perfectness | A = W_e[t₁,…,t_n]/(t)^m, PD ideal 0 or (p) | A Noetherian, p^e = 0; X⊗A proper smooth scheme; RΓ_crys = RΓ_dR by the smooth-lift comparison (in the needs line) | hypotheses of (1) met |
| Sketch: derived reductions, *Derived crystalline base change* (2) | (e′,m′) ≥ (e,m), A′ → A surjective, trivial PD ideals | p nilpotent in A′; X′ smooth, quasi-compact, separated; X = X′⊗A; unit crystal flat: all six conditions of (2) | holds |
| Sketch: cofinality with powers of I = (p,t₁,…,t_n) | n = 0; n ≥ 1 | I^(e+m−1) ⊂ (p^e,(t)^m) ⊂ I^min(e,m); n = 0 gives (p^e), the tower of unit (2) | holds |
| Sketch: use of Stacks 09AW | K_N := K_(N,N)⊗^L R/I^N | K_(N+1)⊗^L R/I^N = K_N; K₁ perfect over k; lemma gives K perfect, K⊗^L R/I^N = K_N; then K⊗^L R/(p^e,(t)^m) = K_(e,m) taking N ≥ e+m−1 | holds; lemma's three hypotheses met |
| Sketch: RΓ_dR(X/R) as the derived limit | terms Ω̂^q_(X/R) coherent on the formal scheme | lim of reductions with surjective transitions, no lim¹ on affines; RΓ commutes with Rlim; finite stupid filtration | holds |
| Sketch: point s∘φ^N | k ≠ F_p; k = F_p | restriction to W is s∘σ^N; closed fibre X₀⊗_(k,σ^N)k_K; target K⊗_(W,σ^N)H^i_crys(X₀/W); for k = F_p, σ = id and the twist is trivial | holds |
| Sketch: F^N on fibres | (φ^N)^*H⊗_(R,s)K | equals H⊗_(R,s∘φ^N)K, the fibre at s∘φ^N; F^N[1/p] an isomorphism onto the fibre at s | holds |
| Sketch: s∘φ^N in the small polydisc | p = 2, p odd | absolute values of s(t_j)^(p^N) tend to 0, below p^(−1/(p−1)) (1/2 at p = 2) for N large | holds |
| §CR.7.4 statement; KMPS locator (seeded sample) | author PDF, Proposition 1.3.7 | statement on the page marked 17, proof ends on 18 identifying the composite with parallel transport (1.3.7.1) via BO83 2.9 | holds; statement unchanged |

The rows for the untouched statements stand as in the previous review, of `ccdc014`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §CR.7.4 | AdicSpacesPartIII Layer R2 (generic fibres) | yes, on main: §R2.3 | yes | the generic fibre of a formal power series ring is the open unit disc; citation unchanged by this diff |
| §CR.7.4 | Layer CR.3 (*Derived crystalline base change* (2), *Proper smooth crystalline perfectness and reductions* (1)), §CR.7.3, Layer CR.2 (this roadmap) | yes | yes | parts (1) and (2) are now the parts used; both are in the needs line |

- Source locators checked against the text: 2 (Stacks, More on Algebra, Lemma 09AW, read on the Stacks project page: ring complete for an ideal I, K_n over A/I^n, K₁ perfect, derived reductions; KMPS Proposition 1.3.7, KMPS lines 774–807). Of the 15 seeded sample targets only the §CR.7.4 target lies in the changed passages.
- Units opened in this README: 4 (the two CR.3 units, *Proper smooth crystalline base change*, §CR.7.4); cross-roadmap citations resolved: 2 (AdicSpacesPartIII §R2.3 on main; ShimuraVarietiesPartII §0.5 at this head, whose needs line cites §§CR.7.3 and CR.7.4 and uses only the unchanged statement).
- The record: against the merge base, 7 layer ids kept, one heading added (§CR.7.4), none removed; the two old lines that changed are list lines extended at their end, as reviewed before.
- Pull request text: the title's 94 = 88 citations + 6 consumer statements; the table of new units has 23 rows summing to 82 and lists "CrystallineCohomology | §CR.7.4"; "README files (48) and six Lean files" matches the diff (48 and 6); no file outside the roadmap folders changes. No sentence about this folder is contradicted by the head, and no Lean declaration, section or supplier of this folder is removed. The part of the description after the quoted cut was not read.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared with the changed passages. The one other open pull request that changes this folder (ToroidalEmbeddings, units CR.5:log-algebra.7–10) merges cleanly with this head.
- Supplier order: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no upward or cyclic edge. Automatic checks: all passed for this folder. Elaboration of `Suggested.lean`: the two `sorry` warnings (lines 49, 82) only; no Lean statement changed, so the one-tactic probe was not repeated.
- Source independence: 2 passages compared with 2 sources (Stacks 09AW; KMPS pp. 17–18), none shared beyond standard terms; changed passages only; no layer added, removed or reordered, so contents not compared.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled; the statement was checked by computation and against KMPS's use of it.
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for KMPS: the author PDF's text prints neither.

## Source issues

- none

## For the human reviewers

- none
