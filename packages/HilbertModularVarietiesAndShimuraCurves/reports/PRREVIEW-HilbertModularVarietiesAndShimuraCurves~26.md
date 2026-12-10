# Review of HilbertModularVarietiesAndShimuraCurves (pull request #5144 at 389e90f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 77 changed lines since `280fad0`. I checked the three added sections (§§H1.11, H2.10, R18.2.19) against every locator in Rapoport, Deligne–Ribet and Carayol, together with their supplier citations, the pinned declarations they name and the five list lines the change adds. Changes are needed for one finding. §H2.10 asserts geometric irreducibility of the special fibre only at primes unramified in F, but DP94 §2.4, which this README already cites, gives it at every p∤N, so the section is narrower than the roadmap's own Deligne–Pappas layer. There is also one small correction (the supplier contracts and the consumer list do not record the new edges) and one format note; nothing is left for a human to decide.

## R01 (P2) — §H2.10 states geometric irreducibility only at primes unramified in F, although the README's own source gives it at every p∤N

Layer H2 builds the Deligne–Pappas model "at every p, including 2 and the primes ramified in F" (line 457), and §H2.3 makes its special fibres normal at every prime. Yet §H2.10 says "No assertion is made at primes dividing disc(F)" (line 666), and its third Check makes no assertion for `ℚ(√2)` at `p=2` (line 676). So the library would carry a good-primes-only theorem where the general one is in the literature. HodgeTateAndCanonicalSubgroups §5.15 inherits the restriction.

How I know the general statement holds: DP94 §2.4, p.65 (cited here at §H6.3) says Rapoport's construction compactifies the Deligne–Pappas full-level space properly, still satisfying their Theorem 2.2 and Corollary 2.3 (complete intersection, normal fibres). Its Stein factorisation is therefore finite étale over `ℤ[1/n]` and its geometric fibres over it are irreducible (DP94 line 236). The introduction (pp.59–60) draws exactly this consequence, in every characteristic, for Rapoport's space too. Smoothness is not needed: a connected normal fibre is irreducible.

With that count, the route of (i) works unchanged at a ramified p:
- `Γ_{j₀}` is transitive on components.
- The direct-summand argument shows κ hits every `𝔽̄_p`-point of the Rapoport locus.
- That locus is dense in each special fibre: its complement has codimension at least 2 (§H2.5), and the fibres have pure dimension g (§H2.3).
- The ordinary HBAVs of (ii) come from Deligne–Ribet Theorem (4.5) and its proof, which assume only p∤N.

Only (iii)'s surjectivity onto all of `X_DP⊗𝔽̄_p` fails at ramified p, because κ misses the non-Rapoport points. The description's reason, that the needed compactification is "smooth and proper, which the Deligne–Pappas model does not offer at ramified primes", is the point DP94 §2.4 settles.

Smallest change:
- State (i) and (ii) for every p∤N.
- In the route of (i), take the component count at primes dividing disc(F) from DP94 §2.4, p.65, and close up from the dense Rapoport locus (§§H2.3, H2.5).
- In (iii), state surjectivity onto the `𝔽̄_p`-points of the Rapoport locus `X_R`, which is all of `X_DP⊗𝔽̄_p` when p∤disc(F).
- Make the `ℚ(√2)`, `p=2` Check a positive instance.

## C01 — The README's own lists do not record the edges the new sections add

A reader of the supplier contracts or the consumer list does not learn of the new dependencies. In "From neighbouring roadmap layers", the NeronModelsAndSemistableAbelianVarieties entry (line 4502) ends "Layers used: `§3.14`, `Layer 4`, `§4.2`, `§§4.3–4.4`". The AbelianSchemesAndArithmeticModuli entry (line 4496) has no `A0.1`. Yet §H1.11 uses Néron §§1.5, 2.4, 3.1 and §A0.1; the layer's Dependencies line (453) does record them. Under Downstream consumers, the HodgeTateAndCanonicalSubgroups entry (line 4414) names §§H2.2–H2.5 and H2.7–H2.8 but not §§H2.6 and H2.10, which its §§5.14–5.15 now cite. Appending those ids to the three entries would fix it.

## N01 — Two names in code font in the proof route of §H1.11 are not declarations

Line 435 cites NeronModelsAndSemistableAbelianVarieties §3.1 as `toric_zero` and `dimension`. These are that roadmap's proposed names (`SemistableReduction.toric_zero`, `SemistableReduction.dimension`), and nothing at the pins declares them. Qualify them, or name the two facts in words.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §H1.11 (i) dichotomy | `F=ℚ(√2)`, g=2, t=1; `F=ℚ` | √2 would act on `X*≅ℤ` by n with n²=2: none; for ℚ, t∈{0,1} | holds | none |
| §H1.11 (i), third Check | `E×𝔾_m`, g=2, t=1 | 1∉{0,2}, so no unital action of a real quadratic ring of integers | holds | none |
| §H1.11 (ii) Galois character | ℚ, nonsplit multiplicative; real quadratic F | ℚ: Frobenius acts by −1 on `X*=ℤ`; torsion of `O×` is {±1} (`torsionOrder_eq_two_of_isReal`) | holds | none |
| §H1.11 source, Rap78 §2.9.1, p.273 | text, printed p.273 | complete DV base, split semistable bad reduction; `T=P⊗𝔾_m`, abelian part trivial, P projective of rank 1 | supports | none |
| §H2.10 (i), `F=ℚ` | c=ℤ, N=5, p=2 | `X_DP⊗𝔽̄_2=Y_1(5)⊗𝔽̄_2`, an irreducible curve | holds | none |
| §H2.10 (i), ramified p | `ℚ(√2)`, p=2, N=5 | README: no assertion; DP94 §2.4: fibres over finite étale T irreducible at every p∤n | narrower than source | R01 |
| §H2.10 stabiliser `Γ_{j₀}` | γe₁=e₁ | γ=[[1,b],[0,u]], det=u runs over `(O/NO)×`; #components `#(O/NO)×` (φ(N) for ℚ) | transitive | none |
| §H2.10 (iii) evaluation | Λ=Oe₁⊕Oe₂, f(e₁∧e₂)=d a generator | f⊗e₁↦(e₂↦d), f⊗e₂↦(e₁↦−d): bijective, so degree 1 | holds | none |
| §H2.10 (iii) level lifts | R=ℤ/p², v=(p,0); free v | (p,0) spans R/p, not free; free rank-one v∉𝔪R², so unimodular, a summand | holds | none |
| §H2.10, third Check | `ℚ(√5)`, `ℚ(√2)` at p=2 | x²−x−1 irreducible mod 2, disc 5 (inert); disc 8 (ramified) | correct | none |
| §H2.10 sources, DR80 §4 | GDZ scan, pp.254–258 | p.254 HBAV and (4.2); p.255 space, smoothness, components; (4.5) p.256; (4.6) p.258 | supports | none |
| §R18.2.19 (iv) sign | σ geometric Frobenius, [σ]=ϖ | ([[ϖ⁻¹,0],[0,1]],σ⁻¹): n=−ord(ϖ⁻¹)=1, acts as `F_q`; Car86 p.211 Remark identical | holds | none |
| §R18.2.19, first Check | σ inertia, b=ϖ^{−k} | Frobenius element to the k conjugates (1 1;0 1) to (1 ϖ^{−k};0 1); acts as F^k∘id∘F^{−k}=id | holds | none |
| §R18.2.19 (ii) | n=1, q=2 | 3 lines in `(O/ϖ)²`; ordinary point on one (kernel of φ), supersingular on all | holds | none |
| §R18.2.19 (iv) [σ] | `F_v` p-adic | exists by `mem_range_artinMap_iff`, `range_geometricArtinMap`; unique by `injective_geometricArtinMap` (needs `CharZero`) | holds | none |
| §R18.2.19, second Check | single curve over k̄ | absolute Frobenius t↦t^q not surjective on k̄[t]; in the limit u invertible, so `F_q` is too | consistent | none |
| §R18.2.19 sources | Car86 pp.208–212, Car86a pp.416–417, page images | u=(([σ] *;0 1),σ), n(u)=val([σ]⁻¹); Car86a 1.6.4 states the scheme-level action | supports | none |
| Mathlib `GeometricallyIrreducible` | base `Spec 𝔽_p` | every field point of the base has irreducible fibre; an instance gives surjectivity | matches (i) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §H1.11 | NeronModelsAndSemistableAbelianVarieties §1.5 | main | yes: unique extension of homomorphisms to Néron models over a Dedekind base | |
| §H1.11 | NeronModelsAndSemistableAbelianVarieties §2.4 | main | yes: `X*(T)` with continuous Galois action, contravariant with identity and composition | additivity left implicit |
| §H1.11 | NeronModelsAndSemistableAbelianVarieties §3.1 | main | yes: semistable predicate, g=t+a, toric rank 0 iff good | |
| §H1.11 | AbelianSchemesAndArithmeticModuli §A0.1 | main | yes: abelian schemes and the adapters to Tau Ceti abelian varieties | |
| §H1.11 | AbelianSchemesAndArithmeticModuli §A1.1 | main | yes: locally constant relative dimension | |
| §H2.10 | AbelianSchemesAndArithmeticModuli §A2.5 | main | yes: polarizations are isogenies | |
| §H2.10 | AbelianSchemesAndArithmeticModuli §A3.1 | main | yes: rank of an isogeny is locally constant | |

- Source locators checked against the text: 14 in the changed passages (Rap78 1, DR80 8, Car86 4, Car86a 1), all at printed pages, plus DP94 pp.59–60 and 65 for R01. The DR80, Car86 §10 and Car86a §1.6 locators were not in either README before; each was read in an open copy (GDZ, Numdam) and supports its statement.
- Library declarations opened: 21 at the pins (19 Tau Ceti, 2 Mathlib), each in the module the contract lines name; also the Mathlib instance for open subschemes that surject onto the base.
- Cross-roadmap citations resolved: the 7 above, all on main. HodgeTateAndCanonicalSubgroups §§5.14–5.15 cite §§H2.6 and H2.10 and find them at this head.
- Added list lines 453, 686, 4467, 4471, 4593: each true, naming only what the new sections use, with no statement, instruction or gap; the DR80 entry (Invent. Math. 59 (1980), 227–286) is correct.
- Record: 13 layers at the merge base and at the head, none removed or retitled; the three units close H1, H2 and R18.2 part 2 under the next free ids; old text is unchanged apart from four list lines that grow at their ends.
- Dependency check: `depcheck: 34 roadmaps, 186 edges, 0 problem(s)`, with no UPWARD or CYCLE line. AbelianSchemesAndArithmeticModuli (47) and NeronModelsAndSemistableAbelianVarieties (74) precede this roadmap (175) in the merge order.
- Elaboration of `Suggested.lean` (unchanged, declares nothing): exit 0, no output. The worker's checks all passed, and the change touches nothing outside the six folders of the pull request.
- Previous review (of the pull request "Use general perfect-residue fields", accepted with no finding): its one correction concerned that pull request's order. That pull request still rewrites the three links in this README itself and merges cleanly with this head.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SerreWeightAndLevelOptimisation, AutomorphicGaloisRepresentations (and HilbertModularVarietiesAndShimuraCurvesPartII); nothing shared with §§H1.11, H2.10, R18.2.19 (AutomorphicGaloisRepresentations §1.1 is the Eichler–Shimura relation on modular curves, not Carayol's on Shimura curves). The 36 open checkouts contain none of the three objects.

Downstream use: HodgeTateAndCanonicalSubgroups §5.15's use of §H2.10, 3 clauses: irreducibility of `X^ord⊗𝔽̄_p` → §H2.10 (ii); κ and its surjectivity on `𝔽̄_p`-points → §H2.10 (iii); ordinary locus of `M_N(c)` equal to `κ⁻¹(X^ord)` → §H2.10 (iii).

Source independence: changed passages only; 11 passages compared with 4 sources (Rap78 §2.9.1; DR80 pp.254–258; Car86 §§9.4, 10.3–10.4; Car86a §§1.6.1–1.6.4), none shared beyond statements the mathematics forces (longest: the dozen-word fact that the toric character group is a torsion-free O-module of positive rank, Rap78 line 680); largest share DR80, 8 of 14 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: §H2.10 is the Deligne–Ribet (1980) irreducibility theorem behind their q-expansion principle and p-adic L-functions, on the Deligne–Pappas (1994) model; §R18.2.19 is Carayol's (1986) congruence relation, the input to his Galois representations for Hilbert modular forms. This rests on the README's sources [DR80], [DP94], [Car86] and [Car86a].

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's own folder, which keeps a review of one roadmap from passing unreviewed edits elsewhere, flagged the five other roadmap folders this pull request adds or changes (ArithmeticFuchsianGroups, AutomorphicGaloisRepresentationsPartII, HodgeTateAndCanonicalSubgroups, QuaternionArithmetic, QuaternionicModularForms); they are the pull request's own work and each has a review of its own, so their changes are not edits outside this roadmap's remit.

## Source issues

- **Error** in DR80 at §4, p.255: the source says the full-level space with the Rapoport condition has a compactification proper and smooth over `ℤ[1/N]`; it should be proper only at primes not dividing disc(K); affects the proof; corrected in print at DP94, introduction, p.59, and §2.4, p.65.

## For the human reviewers

- none
