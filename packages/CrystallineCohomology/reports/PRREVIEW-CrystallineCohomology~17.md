# Review of CrystallineCohomology (pull request #4856 at ccdc014)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `cc01c42`. It checked the new §CR.7.4 (Berthelot–Ogus isomorphisms as Gauss–Manin parallel transport over a formally smooth base), its proof sketch, its three Checks and the four added list lines against the sections it cites, against Kisin–Madapusi Pera–Shin, Proposition 1.3.7, and against the findings of the previous review, all of which this head repairs. The statement and every sentence beside it were recomputed and hold; no finding remains. Accepted; two small corrections on the proof sketch, none blocking, and nothing is left for a human to decide.

## C01 — The perfectness of RΓ_dR(X/R) over R is cited to a statement that covers p-adic limits only

The proof sketch of §CR.7.4 (lines 11567–11571) calls RΓ_dR(X/R) "the perfect complex" and cites *Proper smooth crystalline perfectness and reductions*. Part (2) of that unit takes a proper smooth scheme over A/I and a p-adic limit. Here X⊗R/p^e is a formal scheme over W_e[[t₁,…,t_n]], not a scheme, so the unit applies only over the quotients R/(p^e,(t₁,…,t_n)^m), and an implementer has to supply the limit over m as well. One clause would close it: R is regular, so RΓ_dR(X/R) is perfect as soon as its cohomology is finitely generated, which is the finiteness of coherent cohomology of the proper formal scheme X (the formal-functions material this roadmap already takes from AdicSpacesPartIII Layer F0 is where I would look for it; I did not check that it states this); and R/(p^e,(t₁,…,t_n)^m) is then a perfect R-module, so the reduction to these quotients commutes with RΓ. Alternatively say that the limit is taken over both e and m.

## C02 — The point s∘φ^N is not W-linear

The last step of the proof sketch (lines 11577–11580) evaluates both identifications at "the point s∘φ^N". Since φ is σ on W, the map s∘φ^N:R→O_K restricts to σ^N on W, so it is a point in the sense of the statement only after the W-structure of O_K is twisted by σ^N; the fibre of X there has closed fibre the N-fold Frobenius twist of X₀⊗_k k_K, and its β takes values in K⊗_(W,σ^N)H^i_crys(X₀/W). The argument is unaffected (F^N identifies the two fibres compatibly with both identifications), but as written a reader takes β_(s∘φ^N) to have the same target as β_s. Adding "a point for the W-structure of O_K twisted by σ^N" would make the step exact.

## Verified sound

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| §CR.7.4 statement, n = 0 | R = W, K, K′ finite over K₀ | τ is the canonical L⊗_K H_dR(X_K) = L⊗_(K′)H_dR(X_(K′)); β_s = K⊗β_W; composite = identity | holds |
| §CR.7.4 statement, i = 0 | X connected | H⁰ = R, ∇ = d, β_s(1) = 1, τ(1) = 1 | holds |
| §CR.7.4: Gauss–Manin in every degree | Ω̂¹_(R/W) free of rank n | boundary H^i(Ω_(X/R)) → H^(i+1)(f^*Ω̂¹_R⊗Ω^(•−1)_(X/R)) = Ω̂¹_R⊗H^i by the projection formula; no freeness of H^i used | holds; previous R02 repaired |
| §CR.7.4: finite projectivity of H^i[1/p] | maximal ideals of R[1/p] = points of the polydisc over finite K | fibre dimension at s = rank of horizontal basis = dim of fibre at t = 0; constant on a reduced ring ⇒ projective | holds |
| Sketch: Frobenius isogeny over A_m | A_m = W[t]/(t)^m, I = (p), σ = φ mod (t)^m | A_m Noetherian, p-complete, φ a PD map with φ ≡ x^p mod p; X⊗A_m/p proper smooth scheme; bound p^(d(q+1)) as in the cited unit, independent of m | hypotheses of the cited units met |
| Sketch: Dwork's trick | r₀ = p^(−1/(p−1)); φ: D(r^(1/p)) → D(r) | after N steps radius p^(−1/(p^N(p−1))) → 1 as N → ∞ | holds; previous R01 repaired |
| Sketch: PD ideal J | J = {v(x) ≥ v(p)/(p−1)} ⊂ O_K | v(x^n/n!) ≥ n·v(p)/(p−1) − (n−1)·v(p)/(p−1) = v(p)/(p−1); p ∈ J; s(t_j) ∈ J for s in D(r₀); R → O_K/J factors through k | holds for every ramification index |
| Sketch: point s∘φ^N | k ≠ F_p | restriction to W is σ^N, not the structure map | C02 |
| Sketch: perfectness of RΓ_dR(X/R) | cited unit, part (2) | needs a scheme over A/I and p-adic limits; X⊗R/p^e is formal over W_e[[t]] | C01 |
| Check 1, constant family | X = X₀′×_W Spf R, K ≠ K′ | ∇ = 1⊗d; horizontal classes constant; τ = identity of L⊗_W H_dR(X₀′/W) | holds; previous C01 repaired |
| Check 2, Frobenius needed | M = R·e, ∇e = p·t^(p²−1)e⊗dt | (d/dt)^p t^n = n(n−1)…(n−p+1)t^(n−p) ∈ pR; horizontal section exp(−t^(p²)/p)e; radius p^(−1/(p(p−1))), 2^(−1/2) at p = 2 | holds |
| Check 3, Hodge line | universal deformation of an ordinary curve | Kodaira–Spencer iso ⇒ Hodge line not ∇-stable; equality at every point would make it horizontal; "some point s′" claimed | holds; previous question answered |
| Added Dependencies sentence | *Needs:* of §CR.7.4 | Layer CR.2, CR.3:Frobenius-isogeny, AdicSpacesPartIII Layer R2 all in the needs line and absent from the old line | true |
| Added consumer sentence | ShimuraVarietiesPartII at this head | §0.5 *Needs:* cites §§CR.7.3 and CR.7.4; its contract describes §CR.7.4 | true |
| Added reference; KMPS locator | author PDF, Prop. 1.3.7 | printed pages 17 and 18 (running heads); proof ends with composite = parallel transport (1.3.7.1) | holds |
| Headline theorems | `Suggested.lean` | unchanged since the merge base; elaborates, the two `sorry` warnings (lines 49, 82) only | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §CR.7.4 | AdicSpacesPartIII Layer R2 (generic fibres) | yes, on main: §R2.3 | yes | its computation for Spf ℤ_p[[T]] gives the open unit disc as the fibre over {p ≠ 0}; already in this roadmap's contract (§§R2.2–R2.4) |
| §CR.7.4 | §CR.7.3, §CR.1.3, Layers CR.2, CR.3, CR.3:Frobenius-isogeny, §§CR.6.2–CR.6.3 (this roadmap) | yes, each titled unit in the layer named | yes | ρ_π runs from Hyodo–Kato to de Rham, so β_s is its inverse as stated; C01 on the range of CR.3's perfectness unit |

- Previous review's findings at this head: R01 (horizontal basis and β_s unsupplied) repaired by the Frobenius route and §§CR.6.2–CR.6.3; R02 (connection only under §CR.7.3's hypotheses) repaired by the base-form construction in every degree; C01 (identity of L⊗_W) repaired; C02 (description omits the unit) repaired, the table lists "CrystallineCohomology | §CR.7.4" and its rows sum to 82 units in 23 roadmaps; N01 (braced subscripts) repaired; the question on Check 3 answered ("some point s′").
- Source locators checked against the text: 1 (KMPS, Proposition 1.3.7 and its proof, printed pp. 17–18, KMPS lines 759, 774–807). The locator is the one ShimuraVarietiesPartII gives on `main`. None of the 15 seeded sample targets lies in or is affected by the changed passages.
- Units opened in this README: 12 (those of the needs line); cross-roadmap citations resolved: 2 (AdicSpacesPartIII §R2.3 on main; ShimuraVarietiesPartII §0.5 at this head).
- Downstream use: ShimuraVarietiesPartII §0.5 (lift-independent crystalline tensors), 5 clauses: formal abelian scheme over the deformation space → hypotheses of §CR.7.4; open polydisc → AdicSpacesPartIII §R2.3; Gauss–Manin on H¹_dR → §CR.7.4 (base-form construction); horizontal basis → §CR.7.4 via CR.3:Frobenius-isogeny; β_s → §§CR.6.2–CR.6.3.
- Duplication: on main only MordellLawrenceVenkatesh §2.11 (unramified, p > 2, a consumer) and the nonabelian comparison of AnabelianGeometryAndNonabelianChabauty mention the Berthelot–Ogus comparison; neither states the transport identity. Mathlib and Tau Ceti have no crystalline cohomology. The record: 7 layer ids kept, no unit removed or renumbered.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared with §CR.7.4. The other open pull requests that touch this pull request conflict in other folders only; the one that changes this folder merges cleanly.
- Supplier order: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no upward or cyclic edge. Automatic checks: all passed; targeted build passes.
- Source independence: 5 passages compared (statement, proof sketch, three Checks of §CR.7.4) with 1 source (KMPS pp. 17–18), none shared beyond standard terms; changed passages only; largest share KMPS, 1 of 1 locators in the change; no layer added, removed or reordered, so contents not compared.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled; the statement was checked by computation and against KMPS's use of it.
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the added reference: the author PDF's text prints neither.

## Source issues

- none

## For the human reviewers

- none
