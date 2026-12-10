# Review of HilbertModularVarietiesAndShimuraCurves (pull request #5144 at 15d8cfd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 83 changed lines since `280fad0`. I checked that this head repairs the previous review's one finding, one small correction and one format note, and reread the rewritten §H2.10 against Deligne–Pappas (introduction, §§2.1–2.4, §4.2), together with the reworded proof route of §H1.11 and the three list lines the repair adds. All three earlier remarks are repaired and no finding remains: §H2.10 now holds at every p∤N, with the component count at primes dividing disc(F) taken from the proper compactification of DP94 §2.4. There is one small correction (a sentence of the consumer HodgeTateAndCanonicalSubgroups §5.15 still describes §H2.10 as restricted to unramified primes) and no format note; nothing is left for a human to decide.

## C01 — HodgeTateAndCanonicalSubgroups §5.15 still says §H2.10 is stated only at primes not dividing `N·disc(F)`

A reader of the consumer is told that this roadmap restricts the theorem, and it no longer does. In `TauCetiRoadmap/HodgeTateAndCanonicalSubgroups/README.md`, in the paragraph after the statement of §5.15 (line 1573): "the irreducibility of `X^ord⊗𝔽̄_p` and the comparison taken from `HilbertModularVarietiesAndShimuraCurves` H2.10 are stated only at primes not dividing `N·disc(F)`". At this head §H2.10 (i) and (ii) hold at every p∤N, and (iii) maps onto the `𝔽̄_p`-points of the Rapoport locus at every such p (line 662). The sentence predates the repair of §H2.10; no statement of §5.15 depends on it, since §5.15 assumes p unramified on its own.

Smallest change, in that folder: give the restriction of §5.15 its own reason (for instance that κ is surjective on `𝔽̄_p`-points only when p∤disc(F), or whatever step of the monodromy argument needs p unramified), and drop the claim that §H2.10 is restricted.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §H2.10 (i), ramified p | `F=ℚ(√2)`, p=2, N=5, c=O | 5 inert, `#(O/5O)×=24` components of `M_5⊗𝔽̄_2`; `Γ_{j₀}` determinants: all 24 units; one orbit | irreducible | none |
| §H2.10 (i), density of `X_R` | local model `k[T]/(T^e)`, e=2 and e=3 | DP94 §4.2 strata of dimension e−2i: 2, 0 for e=2; 3, 1 for e=3; non-Rapoport codimension 2 | dense | none |
| §H2.10 (i), component count | DP94 §2.4, p.65 | compactification keeps 2.2, 2.3; Stein factorisation T finite étale over `ℤ[1/n]`; geometric fibres over T irreducible | supports route | none |
| §H2.10 (i), `F=ℚ` | c=ℤ, N=5, p=2 | `Y_μ(5)⊗𝔽̄_2`, an irreducible curve; `X_R=X_DP` | holds | none |
| §H2.10 (iii), image of κ | Rapoport point; non-Rapoport point `⟨Te₁,Te₂⟩` over `k[T]/T²` | Lie free of rank one: in image; Lie not free: `M_N(c)` has no such point | image is `X_R` | none |
| §H2.10 (iii), level lift | R=ℤ/p², v=(p,0); injective `1↦v` | (p,0) killed by p, not free; free v has a unit coordinate, so a summand | holds | none |
| §H2.10 (iii), evaluation | Λ=Oe₁⊕Oe₂, f(e₁∧e₂)=d | f⊗e₁↦(e₂↦d), f⊗e₂↦(e₁↦−d): bijective, degree 1 | holds | none |
| §H2.10, third Check | `ℚ(√5)`, `ℚ(√2)` at p=2 | x²−x−1 irreducible mod 2 (inert); disc 8 (ramified); codimension 2 in a surface: finitely many points | correct | none |
| §H2.10 (ii), nonempty | ramified p | `E⊗_ℤO`, E ordinary: Lie = `Lie(E)⊗O`, free of rank one, ordinary; README takes general c from DR80 (4.5) | holds | none |
| §H1.11 (i), (ii) | `ℚ(√2)`, t=1; `E×𝔾_m` | n²=2 has no integer solution; 1∉{0,2} | holds | none |
| §H1.11 (ii), rank facts in words | Néron roadmap §3.1 | states g=t+a and toric rank 0 iff good reduction, for semistable A | matches | none |
| §R18.2.19 (iv) sign | σ geometric Frobenius, [σ]=ϖ | n=−ord(ϖ⁻¹)=1, acts as `F_q` (unchanged text; value as in the previous review) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §H1.11 | NeronModelsAndSemistableAbelianVarieties §1.5 | main | yes: extension of homomorphisms to Néron models | |
| §H1.11 | NeronModelsAndSemistableAbelianVarieties §2.4 | main | yes: toric character lattice with Galois action | |
| §H1.11 | NeronModelsAndSemistableAbelianVarieties §3.1 | main | yes: semistable predicate, g=t+a, toric rank 0 iff good | reread this round |
| §H1.11 | AbelianSchemesAndArithmeticModuli §A0.1 | main | yes: abelian schemes | |
| §H1.11 | AbelianSchemesAndArithmeticModuli §A1.1 | main | yes: relative dimension | |
| §H2.10 | AbelianSchemesAndArithmeticModuli §A2.5 | main | yes: polarizations | |
| §H2.10 | AbelianSchemesAndArithmeticModuli §A3.1 | main | yes: isogenies over a base, locally constant degree | |

- Previous findings: R01 repaired (§H2.10 states (i)–(iii) "as in §H2.2 … and p∤N", with `X_R` in (iii) and a positive `ℚ(√2)`, p=2 Check); C01 repaired (the two supplier entries and the consumer entry now name §§A0.1, 1.5, 2.4, 3.1, H2.6, H2.10); N01 repaired (the two rank facts are in words).
- Source locators checked against the text this round: 6, all DP94 (introduction pp.59–60, DP94 lines 45–66; §2.1, lines 205–225; Theorem 2.2 and Corollary 2.3, lines 226–235; §2.4 p.65, lines 236–240; §4.2, lines 454–468). The Rap78, DR80, Car86 and Car86a locators stand in text unchanged since the previous review read them and were not reread.
- Library declarations opened at the pins this round: 3 (`AlgebraicGeometry.GeometricallyIrreducible` in `Mathlib/AlgebraicGeometry/Geometrically/Irreducible.lean`; the two Tau Ceti declarations of §H2.10 in `TauCeti/AlgebraicGeometry/Geometrically/Irreducible.lean`).
- Cross-roadmap citations resolved: the 7 above, all on main; the consumer's citations of §§H2.6 and H2.10 resolve at this head.
- Added list lines 453, 686, 4414, 4467, 4471, 4496, 4502, 4593: each true, naming only what the new sections use or which roadmap uses them; no statement, instruction or gap.
- Record: 13 layers at the merge base and at the head; the three units close H1, H2 and R18.2 under the next free ids; the 7 old lines that change only grow at their ends.
- Dependency check: `depcheck: 34 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. The other open pull request touching this README (general perfect-residue fields) rewrites the three links whose target it renames and merges cleanly with this head.
- Elaboration of `Suggested.lean` (unchanged, declares nothing): exit 0, no output. The automatic checks all passed; nothing outside the six folders of the pull request changes. The title and description agree with this head (twelve sections; §H2.10 at every p∤N; §5.15 at unramified p).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SerreWeightAndLevelOptimisation, AutomorphicGaloisRepresentations; nothing shared with §§H1.11, H2.10, R18.2.19. No other roadmap on main or in the open checkouts mentions these three ids apart from the consumer of this pull request.

Downstream use: HodgeTateAndCanonicalSubgroups §5.15's use of §H2.10, 3 clauses: irreducibility of `X^ord⊗𝔽̄_p` → §H2.10 (ii); κ surjective on `𝔽̄_p`-points at p∤disc(F) → §H2.10 (iii); ordinary locus of `M_N(c)` equal to `κ⁻¹(X^ord)` → §H2.10 (iii).

Source independence: changed passages only; 5 passages of the rewritten §H2.10 compared with 1 source (DP94 introduction, §§2.1–2.4, §4.2), none shared beyond the forced phrase that the Stein factorisation is finite étale with irreducible geometric fibres (DP94 line 239); largest share in the changed sections DR80, 8 of 20 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: §H2.10 is the Deligne–Ribet (1980) irreducibility theorem behind their q-expansion principle, on the Deligne–Pappas (1994) model at every prime; §R18.2.19 is Carayol's (1986) congruence relation for Shimura curves, the input to his Galois representations of Hilbert modular forms. This rests on the README's sources [DR80], [DP94], [Car86], [Car86a].

## Not verifiable

- none

## Source issues

- **Error** in DR80 at §4, p.255: the source says the full-level space with the Rapoport condition has a compactification proper and smooth over `ℤ[1/N]`; it should be proper only at primes not dividing disc(K); affects the proof; corrected in print at DP94, introduction, p.59, and §2.4, p.65.

## For the human reviewers

- none
