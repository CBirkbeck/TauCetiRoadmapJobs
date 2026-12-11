# Review of LocalGaloisDeformationRings (pull request #5277 at beb795b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 18 changed lines since `9c39f15`. I checked the added §1.26 and the added consumer sentence against BIP23 (arXiv v2) at every cited locator, recomputed its three Checks, and checked its internal citations and the sample target §1.24. I also checked the four uses in CompletedCohomologyAndLocalGlobalCompatibilityPartII, looked for duplicates across the roadmaps and the pinned libraries, and ran the dependency check and the elaboration. One finding: §1.26 is true as stated, but it is attributed wholly to BIP23, and BIP prove it only under the standing hypotheses of their §1.4. Those require the coefficient field to contain every embedding of `K` and every irreducible subquotient of `ρ̄` to be absolutely irreducible. §1.26 drops both, and it does not give the descent that recovers them. There is also one small correction (the description does not mention this addition) and one format note. Nothing is left for the human reviewers.

## R01 (P2) — §1.26 drops BIP's standing hypotheses but credits BIP alone, without the descent that removes them

Someone implementing §1.26 for a coefficient field `E` that contains the values of the characters of `μ` but not every embedding of `K`, or for a `ρ̄` with an irreducible subquotient that is not absolutely irreducible, gets no usable source and no route. The section allows both cases ("Assume that `E` contains the values of every character `χ:μ→𝒪^×`", with `ρ̄` arbitrary) and then says (line 1694): "The statement is Böckle–Iyengar–Paškūnas's Corollaries 3.38, 4.19, 4.21 and 4.22; it is not derived in this section."

BIP fix their coefficient field and residual representation once for the whole paper, in §1.4 (arXiv v2 p. 8). There `Hom_{ℚ_p-alg}(F, L)` has `[F:ℚ_p]` elements, and every irreducible subquotient of `ρ̄` is absolutely irreducible. Corollaries 3.38 (p. 28), 4.19 (p. 44), 4.21–4.22 (pp. 44–45) and Lemma 6.3 (pp. 52–53) hold under those hypotheses. Two instances satisfy §1.26's hypotheses but not BIP's. In the first, `K=ℚ_3(√2)` is unramified quadratic, so `μ` is trivial and §1.26's condition on `E=ℚ_3` holds vacuously, yet `Hom(K, ℚ_3)` is empty. In the second, `k=𝔽_p` and `ρ̄` is unramified, with Frobenius acting by a matrix whose characteristic polynomial is irreducible over `𝔽_p`. The same gap affects the geometric-integrality step: over `𝒪′`, Corollary 4.19 again applies only under §1.4.

The statement is nonetheless true. Choose `E′/E` finite so that BIP's hypotheses hold for `ρ̄⊗k′`. By 1.12, `R□⊗_𝒪𝒪′` and `R^{□,χ}⊗_𝒪𝒪′` are the corresponding rings over `𝒪′`, free of finite rank over `R□` and `R^{□,χ}`. Being an `𝒪`-flat domain descends through this injective free extension. Normality descends along faithfully flat maps (Stacks, Lemma 10.164.3, tag 033G). Complete intersection, flatness and dimension descend because the dimension of the special fibre is unchanged, and the presentation of 1.16 then gives the regular sequence. Geometric integrality descends the same way after enlarging `𝒪′` further.

Either of two repairs would make the section supported:

- Add BIP's two standing assumptions to the hypotheses. The one consumer already makes them: its Conventions enlarge `L` to contain all embeddings of `F` and make the residual Jordan–Hölder factors absolutely irreducible.
- Keep the generality and add one sentence to the route: "BIP assume that `E` contains every embedding of `K` and that every irreducible subquotient of `ρ̄` is absolutely irreducible (their §1.4). A finite extension `E′/E` achieves both, and by 1.12 the rings over `𝒪′` are free of finite rank over `R□` and `R^{□,χ}`. Hence (1) and (2) descend: the dimension bound with the presentation of 1.16 gives the complete intersection, and normality descends along faithfully flat maps." With this repair, add 1.16 to the *Needs:* line.

## C01 — The description does not mention §1.26, and it calls the consumer's remaining gap declarations open

A reader of the description cannot learn that this pull request adds a unit to LocalGaloisDeformationRings. The "New units" table and the count "24 new units in 11 supplier roadmaps" name no unit of this roadmap. The description also says: "CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps eight other declarations, which stand in passages this pull request does not change." At this head that README has no `gap:` token left, and §1.26 is one of the units that close those declarations (it is cited in its §§2.1, 4.1, 4.2 and 5.2). The fix is to add the row `| LocalGaloisDeformationRings | §1.26 | CompletedCohomologyAndLocalGlobalCompatibilityPartII |` (and the other units added with it), update the unit count, and replace the quoted sentence with one saying that those declarations are now closed by citations of the new units.

## N01 — The source line of §1.26 gives no page numbers

Every other BIP23 locator in this README gives an arXiv v2 page (for example "Lemma 4.1 and its proof, arXiv v2 p. 36" in 1.19). Line 1704 could read "Corollary 3.38, arXiv v2 p. 28; Corollaries 4.19, 4.21 and 4.22, pp. 44–45; proof of Lemma 6.3, pp. 52–53".

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.26(1): `R□` is a complete intersection, `𝒪`-flat, relative dimension `d²+d²[K:ℚ_p]` | `d=1`, `K=ℚ_p`, `p` odd; `d=1`, `K=ℚ_2`; `d=2`, `K=ℚ_p`, `h²=0` | `𝒪[[X,Y]]`: relative dimension 2 = 1+1; `ℤ_2[[T,X,Y]]/(T²−1)`: one relation, relative dimension 2; `h¹=h⁰+4` gives 8 = 4+4 variables | holds |
| §1.26(2): every `R^{□,χ}` is a nonzero `𝒪`-flat normal domain and geometrically integral | `d=1`: `𝒪[[X₁,…,X_{f+1}]]`; negative control `E=ℚ_p`, `K=ℚ_p(ζ_p)` | power series over `𝒪′` is a domain; Galois-orbit quotient `ℤ_p[ζ_p][[X]]` has `p−1` minimal primes over `ℤ_p[ζ_p]` | holds; negative control confirms the hypothesis on `E` |
| §1.26(3): `R□[1/p]=∏_χR^{□,χ}[1/p]`, minimal primes are the `χ`-kernels, pairwise distinct | `p=2`, `K=ℚ_2`, `d=1` | `ℤ_2[T]/(T²−1)[1/2]=ℚ_2×ℚ_2`; minimal primes `(T−1)≠(T+1)`; mod 2 the ring is local, so not a product | holds |
| §1.26(4): `R□` reduced, `R□[1/p]` normal | as above; wrong model `𝒪[[x]]/(x²,ϖx)` | `ℤ_2[T]/(T²−1)⊂ℤ_2²` is reduced; in the wrong model the generic fibre is `E` but `x` is nilpotent, so flatness is what (4) uses | holds |
| §1.26 hypotheses against BIP §1.4 | `K=ℚ_3(√2)`, `E=ℚ_3`; `k=𝔽_p`, Frobenius irreducible over `𝔽_p` | §1.26 hypothesis holds; `Hom(K,ℚ_3)=∅`, or a non-absolutely-irreducible `ρ̄`: BIP §1.4 fails | R01; statement true by descent |
| Check 1 (`d=1`) | general `K` | relative dimension `1+f = d²+d²f` at `d=1`; `|μ|` characters give `|μ|` components | true |
| Check 2 (`E=ℚ_p`, `K=ℚ_p(ζ_p)`) | `p=3` | `ℤ_3[x]/(x³−1)[1/3]=ℚ_3×ℚ_3(ζ_3)`: 2 minimal primes, not 3; `[K:ℚ_3]+1=3` variables | true |
| Check 3 (`p=2`, `K=ℚ_2`) | direct | `T²−1≡(T+1)²` mod 2; two minimal primes, one closed point | true |
| §1.24 (sample) | BIP (30), Prop. 5.1, Cor. 5.2, Lemma 5.3; `d=1`, `d=p` | `φ_1=id`, so `R^{□,χ}=R^{□,ψ}⊗̂𝒪(𝒳)`; for `d=p`, `φ_p` has degree `p^{f+1}`; pp. 47–48 | locators and statement agree |
| Added consumer sentence (line 4059) | consumer README at this head | §1.26 is cited in the Needs lines of §2.1 (l. 108), §4.1 (l. 286), §4.2 (l. 300) and §5.2 (l. 343) | true |
| Headline 1.14/8.7 `oddRealRing_geometry` (unchanged) | `M=(a,b;c,−a)` | `M²=(a²+bc)I`, `det M=−(a²+bc)` | consistent |
| Headline 8.4 `completedNode_isDomain_flat` (unchanged) | `A=ℤ_p`, `π=p`, `u=1` | `ℤ_p[[X,Y]]/(XY−p)` is `p`-torsion-free and a domain | consistent |
| Headline 7.4 `det_ordinary_iff_ordered_triangularization` (unchanged) | `ℤ/9`, characters 4 and 7 | `(X−4)(X−7)≡(X−1)²`; `(1−4)(1−7)=18≡0` mod 9 for all powers | overview example correct |

**Supplier citations of the changed text.** §1.26 cites no other roadmap; its internal citations and the added list line are below.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.26 | §1.1 | yes | yes: the framed ring `R□` | |
| §1.26 | §1.12 | yes | yes: `R□_{𝒪′,ρ̄′}≅R□⊗̂𝒪′` | finite, so the completed tensor product is the plain one |
| §1.26 | §1.19 | yes | yes: `d=1` ring `𝒪[μ][[X₁,…,X_{f+1}]]` (BIP Lemma 4.1) | used by Check 1 |
| §1.26 | §1.24 | yes | yes: `R^{□,χ}` fixes `det` on `μ` | matches BIP Warning 4.2 |
| line 4059 | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§2.1, 4.1–4.2, 5.2 | yes (at this head) | yes: each cites §1.26 | consumer is later in the merge order (305 vs 94) |

- Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §4.1, 4 clauses: `R` equidimensional → §1.26(1); `R[1/p]=∏R^{□,χ}[1/p]` → §1.26(3); each `R^{□,χ}` a domain → §1.26(2); `L` contains the `χ`-values → that roadmap's Conventions.
- Source locators checked: BIP23 §1.4 (p. 8), (25) (p. 36), Cor. 3.38 (p. 28), Cor. 4.19 (p. 44), Cor. 4.21–4.22 (pp. 44–45), Lemma 6.3 (pp. 52–53); for §1.24, (30), Prop. 5.1, Cor. 5.2, Lemma 5.3 (pp. 47–48); for §1.19, Lemma 4.1 (p. 36); Stacks Lemma 10.164.3.
- Duplication: no other roadmap on main or at an open head states the components of the framed ring at `p` (searched for BIP23 and its dimension formula); this README's 2.13 is the case away from `p`. The pinned Mathlib and Tau Ceti have no Galois deformation rings.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems, PadicLocalLanglandsForGL2Qp; nothing shared. #5289 changes this README in Layers 6 and 8 and its own consumer paragraph; it adds no §1.26.
- Record: no layer, heading or item of the README at `9c39f15` is removed or retitled; the existing numbering is untouched; §1.26 carries no record line and no gap.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of the unchanged `Suggested.lean` with `lake env lean`: exit 0, three `sorry` warnings only.

Source independence: changed passages only; 6 passages (statement, route, three Checks, consumer sentence) compared with 1 source (BIP23). The only shared wording is the forced statement "local complete intersection, flat over 𝒪 of relative dimension d²+d²[K:ℚ_p]" (BIP Theorem 1.1) and "R□ is reduced and R□[1/p] is normal" (BIP Corollary 1.3). The largest share is BIP23, 5 of 5 locators in the change. Contents not compared, since no layer was added, removed or reordered.

Research link: §1.26 is Böckle–Iyengar–Paškūnas's (Forum Math. Pi, 2023) theorem that framed local deformation rings at `p` are complete intersections with components indexed by characters of `μ_{p∞}(K)`. CompletedCohomologyAndLocalGlobalCompatibilityPartII uses it for density of crystalline points and faithfulness of patched modules. Rests on §1.26, BIP23 §1 and that roadmap's §§4.1–5.2.

## Not verifiable

- BIP23 corrigendum (Forum Math. Pi 12 (2024), e5): the sources service resolved the citation to arXiv v2 only, so I did not check whether the corrigendum touches Corollaries 3.38, 4.19 or 4.21–4.22.

## Source issues

- none

## For the human reviewers

- none
