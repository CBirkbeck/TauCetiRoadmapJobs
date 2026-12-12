# Review of GlobalGaloisDeformations (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `8703658`. The change is the new §3.6a (the universal rings of type `(𝒪, χ, ℳ)` and Wiles's isomorphism `Hom_𝒪(℘/℘², 𝒪/λ^m) ≅ H¹_ℳ(G, ad⁰ρ ⊗ 𝒪/λ^m)`), with its matching lines in the guide to the layers, the Dependencies of Layer R04.3, the scope and the references. The statement, its proof sketch and its three Checks were recomputed, the three DDT locators read at the text, and the seven supplier citations of its *Needs* line resolved; nothing is wrong. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review, of `e47c8ec`, had no finding, no small correction and no format note. Against `main` the folder's change at this head is the same 93 lines it read; the other differences since that head are `main`'s text, taken in by merges.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6a, maps to `(𝒪/λ^m)[ε]` over `θ` | `R_ℳ = 𝒪 ⊕ ℘`; `φ = θ + εδ` | `φ` multiplicative iff `δ(ab) = θ(a)δ(b) + θ(b)δ(a)`; `δ(𝒪) = 0`, `δ(℘²) = 0`; so `δ ∈ Hom_𝒪(℘/℘², 𝒪/λ^m)` | agrees with the sketch | none |
| 3.6a, conjugation group | `g = a + εb` conjugating two lifts equal to `ρ mod λ^m` modulo `ε` | `a` centralises `ρ mod λ^m`; Schur gives centraliser `𝒪/λ^m` (length ≤ `m` by dévissage, scalars have length `m`); `g = a(1 + εa⁻¹b)` | conjugation by `1 + εMₙ(𝒪/λ^m)`, as stated | none |
| 3.6a, type of `(1 + εc)ρ` | determinant, module | `det = χ(1 + ε tr c)`, so `tr c = 0`; module is an extension of `M` by `εM ≅ M`, killed by `λ^m`; `1 + εb` moves `c` by the coboundary of `b ∈ End M` | classes = `H¹_ℳ(G, End M)` ∩ image of `H¹(G, End⁰ M)`, the README's definition | none |
| 3.6a, injectivity with divisible coefficients | `p ∣ n`; `p = 2`, `n = 2` | trace of scalar `a ∈ Frac(𝒪)/𝒪` is `na`; `n` is onto on a divisible group, so `H⁰(ad) → H⁰(Frac(𝒪)/𝒪)` is onto and the connecting map is 0 | `H¹(ad⁰ ⊗ Frac(𝒪)/𝒪) → H¹(ad ⊗ Frac(𝒪)/𝒪)` injective for every `n` | none |
| 3.6a, passage to the limit | `δ ↦ λδ` from level `m` to `m + 1` | `θ + ελδ` is again a ring map, its cocycle is the image of `c` under `λ : End M_m → End M_{m+1}`; `℘/℘²` finitely generated, so `Hom(℘/℘², Frac(𝒪)/𝒪) = lim_→ Hom(℘/℘², λ^{−m}𝒪/𝒪)` | compatible; second isomorphism follows | none |
| Check, level one | `m = 1` | `𝔪 = λ𝒪 ⊕ ℘`, `(λ, 𝔪²) = λ𝒪 ⊕ (λ℘ + ℘²)`, quotient `℘/(λ℘ + ℘²)`; `Hom_𝒪(℘/℘², k) = Hom_k(℘/(λ℘ + ℘²), k)` | equals DDT Lemma 2.39 at `θ` | none |
| Check, rank one | `n = 1` | only lift is `χ_A`; `R_ℳ = 𝒪/I`, and an `𝒪`-algebra map to `𝒪` forces `I = 0`; `℘ = 0`, `ad⁰ρ = 0` | both sides 0 | none |
| Check, trace boundary | `p = 2`, `n = 2`, Schur | `H⁰(ad ρ̄) = k` scalars, trace `2a = 0`; so `H⁰(k) → H¹(ad⁰ρ̄)` injective: `δ(1) ≠ 0`, and it maps to 0 in `H¹(ad ρ̄)` | as stated; agrees with LocalGaloisDeformationRings §8.6, sixth Check | none |
| 3.6a representability (DDT Theorem 2.36) | hypotheses against the source | source: `G` topologically finitely generated, centraliser of `ρ̄` is `k`, `D` closed under subobjects, quotients, direct products, contains `M_ρ̄` (DDT lines 2731–2749) | same hypotheses, README's own words | none |
| Headlines 4.10 and 5.6 in `Suggested.lean` (untouched) | elaborated at this head | two `sorry` warnings, lines 50 and 65, nothing else | agrees | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6a | ArithmeticGaloisDuality §D8.1, *First-order Galois cocycle comparison* | yes (head; the pull request's change to that roadmap does not touch D8.1) | yes | lifts `(1 + εc)ρ₀` ↔ cocycles, coboundaries from `1 + εX`; stated for a field, with "the algebraic identities hold for every ring `A`", which covers `Mₙ(𝒪/λ^m)` |
| 3.6a | ArithmeticGaloisDuality §D8.1, *Trace-zero adjoint duality without division by n* | yes | yes | trace sequence without dividing by `n` |
| 3.6a | SelmerIwasawaCohomology §2A.4, *Determinant tangent fibres* | yes (`main`) | yes | `det(1 + εX) = 1 + ε tr X`, exact trace sequence also for `p ∣ n` |
| 3.6a | LocalGaloisDeformationRings §§F.1.3, F.1.7 | yes (`main`) | yes | strict equivalence; fixed-determinant lifts and deformations |
| 3.6a | LocalGaloisDeformationRings §F.2.1 | yes | yes | topologically finitely generated profinite groups satisfy `Φ_p` (last API bullet) |
| 3.6a | LocalGaloisDeformationRings §F.2.9 | yes | yes | `Def_{ρ̄,χ}` represented under `Φ_p` and Schur, for every `p` and `n` |
| 3.6a | LocalGaloisDeformationRings §8.6 | yes | yes | the category-cut condition for local groups and finite-length modules, tangent `L_S ∩ ker tr_*`; the `p = 2`, `d = 2` Check |

- Source locators checked against the text: 3 (DDT Theorem 2.36, p. 73, DDT line 2747; Lemma 2.39, p. 75, line 2810; Lemma 2.40, p. 76, line 2825, with its proof giving every level, lines 2827–2829), and the remark that only the centraliser hypothesis is used (line 2732).
- Library declarations opened at the pin: `TauCeti.ContCohomology.H1` (`TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree.lean`).
- Cross-roadmap citations resolved: 7 (table above); the one consumer, UniformWildKernelBounds §3.4, cites §3.6a for the ungraded form with scalar endomorphisms, which is what it states.
- Record: 1 heading added (3.6a), none removed or retitled, no layer changed; `Suggested.lean` unchanged (3 declarations, no binder lost).
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`.
- Seeded sample (4.1, 4.5, 5.5, 5.6, 5.7, 5.8, 6.6, 7.1, 7.2, 7.4, 8.1, 8.2, 8.5, 8.6, 8.8): none lies in a changed passage or cites or depends on 3.6a; the README flags no locator as unverified.
- Overlaps: no other open pull request changes this folder's files (the listed conflicts are in other folders of this pull request), none drops an id it cites, it drops none.
- Pull request text: the description counts §3.6a among the sections the general roadmaps receive and places this folder in its merge chain; no sentence about this folder is contradicted by the head.

Downstream use: review of a change, not a full review; the one statement the change exists for is 3.6a, 5 clauses: `R_ℳ` and `ρ^univ_ℳ` → 3.6a (DDT Theorem 2.36) with LocalGaloisDeformationRings §§F.2.1, F.2.9; `H¹(G, End M)` → `TauCeti.ContCohomology.H1`; `H¹_ℳ` and its trace-zero part → 3.6a; first-order lifts → ArithmeticGaloisDuality §D8.1; the limit → 3.6a.

Overlap check: read LocalGaloisDeformationRings, PotentialAutomorphyInfrastructurePartII, AutomorphyLiftingBeyondTaylorWiles (scope sections and, for the first, §§F.1–F.2 and 8.6); shared: the category-cut deformation condition, owned for local Galois groups and finite-length modules, with the tangent space at the residue field, by LocalGaloisDeformationRings §8.6, which 3.6a cites; the rings of type `ℳ` for a topologically finitely generated profinite group and the cotangent space at an `𝒪`-valued point are owned by 3.6a alone (no other roadmap on `main` or in this pull request states `℘/℘²` for a deformation ring).

Source independence: changed passages only; 6 passages compared with 1 source (DDT: the statement of the type and of the universal ring, the definition of `H¹_ℳ`, the two isomorphisms, the proof sketch, the three Checks, the reference entry), none shared beyond what the mathematics forces; largest share of the README's locators KW final (35 citations, against 21 for Gee and 5 for DDT); contents not compared: the change adds, removes or reorders no layer.

Research link: §3.6a is Wiles's description of `℘/℘²` of a deformation ring at an `𝒪`-valued point as a Selmer group (Wiles 1995, in the form of Darmon–Diamond–Taylor 1995, §2.6), the Galois side of the numerical criterion for `R = T`; the roadmap's presentations are those of Khare–Wintenberger (2009) and ACC (2023). Rests on the README's overview and references and on DDT §2.6.

## Not verifiable

- Wiles (1995): the README credits 3.6a to it without a locator; every locator is into DDT, which was read, and which attributes the lemma to Wiles (DDT line 2787).

## Source issues

- **Error** in DDT at §2.6, the definition before Lemma 2.39, p. 75: the source says the trace-zero group is the intersection of `H¹(G, End⁰M)` with `H¹_D(G, End M)`, as if the first were a subgroup of `H¹(G, End M)`; it should be the intersection with the image of `H¹(G, End⁰M)`, since that map is not injective when `p` divides `d`; affects a stated result.

## For the human reviewers

- none
