# Review of GL2ModularityLifting (pull request #5277 at e802326)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 41 lines changed since `b36d07d`: §5.20 now lets the quaternion algebra ramify above p, the new §5.22 states the ring of lifts `μ(ε ∗; 0 1)` over every finite extension of `ℚ_p`, and §5.19 cites both. §5.22 is sound (count of cocycles, dimension, resolution, component, all three Checks recomputed) and the two earlier findings it and §5.20 answer are repaired for the use §5.19 makes of them. One finding remains, in the new paragraph of §5.20: the unramified character `γ_v` at a place of Σ above p is not determined by the residual representation when ω is the unramified quadratic character of `G_{F_v}` and `ρ̄|G_{F_v}` is split, a case the supplier's own theorem excludes by keeping p unramified. There is one small correction (the description) and no format note; nothing is left for a human to decide.

## R01 (P2) — At a place of Σ above p in which p ramifies, "the unramified character `γ_v` … that lifts the residual quotient character" need not be determined, so the Hecke module need not be a module over one ring of §5.22

The new paragraph of §5.20 (line 1281) says that every point of the localised Hecke algebra has the form `(εγ_v ∗; 0 γ_v)` at `v∈Σ` above p, "where `γ_v` is the unramified character with `γ_v²=ψ|G_{F_v}` that lifts the residual quotient character, unique as p>2", and concludes that the framed module is a module over the ring of §5.22. An implementer needs one `γ_v` for all eigenforms in the localisation; oddness of p separates the two square roots of ψ only when the residual representation tells them apart.

It does not when ω restricted to `G_{F_v}` is the unramified character of order two and `ρ̄|G_{F_v} ≅ γ̄ω ⊕ γ̄` is split: then `γ̄ω` and `γ̄` are both unramified, both square to `ψ̄`, they are the reductions of the two square roots of ψ (which differ by the sign `ω(Frob_v)=−1`), and each is the quotient character of a description `(γ̄′ω ∗; 0 γ̄′)` of `ρ̄|G_{F_v}`. The case occurs: for `F=ℚ(√3)`, `p=3`, the completion is `ℚ₃(√3)` and `F_v(ζ₃)=F_v(√−1)` is its unramified quadratic extension. The two unramified twists of Steinberg at v then have the same residual representation, the eigenvalue of a uniformiser of `D_v` is not seen by 𝔪, and the module is supported on two rings of §5.22 (for the two characters), not one. HilbertModularVarietiesAndShimuraCurves §R18.3.32, inside the range this section cites, states the common `γ_v` under exactly such a condition: away from p it requires `1+q_v` nonzero in the residue field or `ρ̄` ramified at v, and "For v|p retain p unramified in F, so the residual cyclotomic inertia character is nontrivial". With p ramified at v that reason is gone, and the paragraph states the conclusion with no condition in its place. (When `ρ̄|G_{F_v}` is nonsplit, or ω is trivial on `G_{F_v}` or of order greater than two there, the stable line or the residual trace does fix the root; I checked each.)

The use in §5.19 is not affected: over the field of its proof `ρ̄` is trivial at these places, so ω is trivial there and `γ̄_v=1`. The smallest change is a clause in that paragraph: assume at each `v∈Σ` above p that `ρ̄|G_{F_v}` is not the split sum `γ̄ω⊕γ̄` with ω unramified of order two on `G_{F_v}` (the condition of §R18.3.32 carried to ramified `F_v`), and cite §R18.3.32 for the unramified case; or, in the excluded case, fix the eigenvalue of a uniformiser of `D_v` as part of the eigensystem, as §R18.3.32 does at `p=2`.

## C01 — The description sends the reader to a note on §5.19 that it does not contain

The sentence "EllipticCurveModularityTotallyReal's `gap:totally-real-weight-two-lifting`, declared on GL2ModularityLifting, becomes a citation of GL2ModularityLifting §5.19 (Notes for review)" points to the section "Notes for review", whose four notes say nothing of §§5.19–5.22. A reader is not told that §5.19 assumes at `p=5` that the projective image is neither `PSL₂(𝔽₅)` nor `PGL₂(𝔽₅)`, while EllipticCurveModularityTotallyReal §2.2 still states the `𝔽₅`-model alternative. Either drop "(Notes for review)" or add one sentence there, for example: "GL2ModularityLifting §§5.19–5.22 state Breuil–Diamond's weight-two theorem with the five-adic hypothesis of the ordinary lifts it uses, Kisin's quaternionic data with p ramified and Σ meeting p, Gee–Kisin's prescribed-component lifts, and the ring of lifts `μ(ε ∗; 0 1)` over any finite extension of `ℚ_p`." The table row (§§5.19–5.22) and the count (35 units in 16 roadmaps; I counted the rows) agree with this head.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: §5.20 "ramified at a finite set Σ of finite places, which may contain places above p … `U_v=GL₂(𝒪_{F_v})` for v|p outside Σ"; the new paragraph on `v∈Σ` above p has the gap of R01 of this report.
- R02 — repaired: §5.22 states `R^{st}_μ` for every finite `K/ℚ_p`: "a domain, flat over 𝒪 of relative dimension `3+[K:ℚ_p]`, with regular generic fibre", scalar `ρ̄` included; §§5.19 and 5.20 cite it.
- R03 — not repaired: deferred (D01)
- C01 — repaired: the clause is gone; the paragraph ends "GlobalGaloisDeformations §5.7 gives Taylor–Wiles sets only for F unramified above p."
- C02 — not repaired: deferred (D02)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.22 count of cocycles | finite N; `K=ℚ_p`, `μ=1` | `|Z¹|=|H¹||N|/|H⁰|=|N|^{1+d}|H²|`, `H²(N(ε))` dual to `N^∨`: `|N|^{2+d}`; `ℚ_p`: H¹ 2, B¹ 1, Z¹ 3 | true, any p | none |
| §5.22 relative dimension | line in `ℙ¹` plus cocycles; fixed-type ring of §3.9 | `1+(2+d)=3+d`; §3.9: `d²+Δ−1 = 4+[K:ℚ_p]−1` | agree | none |
| §5.22 residual stable lines | nonsplit; split with ω≠1; split with ω=1 | one line; one line of character `μ̄ω`; scalar, all of `ℙ¹(𝔽)` | "one point unless scalar" true | none |
| §5.22 domain and smoothness via §8.1 | fibre Y a point or `ℙ¹_𝔽` | Y connected; §8.1 gives domain, regular generic fibre, dimension of resolution; isomorphism when Y is a point | supported | none |
| §5.22 generic fibre | line of character `με` in characteristic zero | `με≠μ`: unique, also over Artinian E-algebras; closed immersion | isomorphism | none |
| §5.22 component, monodromy | `H¹_f` vs `H¹` of `E(ε)` | dimensions d and d+1: crystalline classes a proper closed subset; equal dimension 3+d in an equidimensional fibre | component, N≠0 generically | none |
| §5.22 Check 1 | `K=ℚ_p(ζ_p)`; K unramified, p odd | ω trivial, e=p−1; ζ_p∈K forces (p−1)∣e, impossible for e=1 | true | none |
| §5.22 Check 3 | split `με⊕μ`, μ unramified | c=0 point of `R^{st}_μ`; crystalline; two components of dimension 3+d meet | true | none |
| §5.22 vs KW II §3.2.6 and (*) | kw2 lines 1221, 1429–1463 | (*) on p. 26; cardinality `|N|^{2+[F:ℚ_p]}`, torsor of rank 2+[F:ℚ_p], homotheties only p=2 for unramified field, p. 30 | locators right | none |
| §5.20 shape at `v∈Σ` above p | Steinberg twist `St⊗χ`, χ unramified | N≠0, weights {0,1}: `(εγ ∗; 0 γ)`, `γ²ε=ψε`; ψ unramified at Σ since σ is trivial there | shape true | none |
| §5.20 uniqueness of `γ_v` | `F=ℚ(√3)`, p=3, `ρ̄_v=γ̄ω⊕γ̄`; nonsplit; ω=1 | roots `±γ`; reductions `γ̄`, `γ̄ω`, both quotient characters; nonsplit: one line; ω=1: `−γ̄≠γ̄` | fails in the split quadratic case | R01 |
| §5.20 Σ meeting p vs Breuil–Diamond p. 38 | breuil-diamond lines 2202–2233 | `D_i` ramified exactly at infinity and `S_i`, which contains `w₁,…,w_i` above p; component `μ_v(ε ∗; 0 1)`, their reference to KW II (3.2.6) | agrees | none |
| §5.20 generator count (unchanged statement, Σ now meets p) | `g=h−[F:ℚ]+|Σ_p|−1` | local framed rings at `Σ_p` enter only through their number; Chebotarev step uses residual conditions only | independent of Σ | none |
| §5.19 route sentence | places of nonzero monodromy over F′ | `ρ̄` trivial at S: `μ̄=1`, ω trivial, `γ̄_v=1`; §5.22 scalar case applies; R01's case does not occur | supported by §§5.20, 5.22 | none |
| `odd_involution_descent` (unchanged, cited by no changed text) | elaboration | one `sorry` warning at line 46, nothing else | sound | none |

The rows for the untouched statements stand as in the previous review, of `b36d07d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.19 | GL2ModularityLifting §5.22 | yes | yes: the component `μ(ε ∗; 0 1)` above p, any K, scalar `ρ̄` | none |
| §5.19 | GL2ModularityLifting §§5.3, 5.6, 5.20, 5.21 | yes | yes; §5.21's route is D01 | none |
| §5.19 | SerreWeightAndLevelOptimisation §6.9 | yes | yes, as in the previous review | none |
| §5.19 | LocalGaloisDeformationRings §§3.4, 3.9, Layer 4, §8.8 | yes | yes; the Steinberg component above p is now §5.22 | none |
| §5.20 | GL2ModularityLifting §§5.6, 5.22 | yes | yes: `R^{st}_μ` with `μ=γ_v`, determinant `γ_v²ε=ψε` | none |
| §5.20 | AutomorphicGaloisRepresentations §4.6 | yes | yes: every v∣p potentially semistable with the full Weil–Deligne parameter, "No parallel-weight, unramified-base … assumption", `ρ̄` absolutely irreducible | none |
| §5.20 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.32 | yes | partly: §R18.3.32 gives the common `γ_v` above p only for p unramified in F | R01 |
| §5.20 | GlobalGaloisDeformations §§5.1–5.2, 5.6 | yes | yes, as in the previous review | none |
| §5.20 | ArithmeticGaloisDuality R02.2; ArithmeticGaloisRepresentations Layer 4; DeformationAndDerivedPatchingAlgebra §§5.2–5.8 | yes | yes, as in the previous review | none |
| §5.22 | LocalGaloisDeformationRings §5.6 | yes | yes: the stable-line resolution, stated there for unramified `F_v`, as §5.22 says | none |
| §5.22 | LocalGaloisDeformationRings §8.1 | yes | yes: proper resolution with connected fibre gives a domain with regular generic fibre of the resolution's dimension | none |
| §5.22 | LocalGaloisDeformationRings §§3.4, 3.9 | yes | yes: fixed-type quotient; equidimensional of `d²+Δ(v)`, one less with fixed determinant | none |

- Source locators read at the text: 4 in 3 sources (KW II §3.2.6, p. 30, and (*) in the proof of Lemma 3.7, p. 26; Breuil–Diamond, proof of Théorème 3.2.2, pp. 37–38; Kisin's Fontaine–Mazur paper (2.1.1) and (2.2.10) for Σ and `γ_v`).
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.eulerCharacteristic_mixed` (TauCeti/NumberTheory/ClassFieldTheory/Local/EulerCharacteristic/Theorem.lean) and `TauCeti.ClassFieldTheory.tateDualityPairing_perfect_mixed` (TauCeti/NumberTheory/ClassFieldTheory/Local/Duality/Perfect.lean); both state what the supplier-contract sentence says (finite smooth discrete `ZMod n`-modules, which cover finite 𝒪-modules).
- Seeded sample: none of the fifteen targets lies in the changed passages or is cited by them.
- Cross-roadmap citations resolved at this head: 22 section references in 8 roadmaps (table above), plus HilbertModularVarietiesAndShimuraCurves §R18.3.32, LocalGaloisDeformationRings §8.13 and EllipticCurveModularityTotallyReal §2.2.
- Added list lines: the *Uses.* entries (LocalGaloisDeformationRings §§3.4, 3.9, 5.6, 8.1 for §5.22; AutomorphicGaloisRepresentations §4.6 for §5.20), the Tau Ceti contract sentence and the Layer 5 entries name only what §§5.20 and 5.22 cite.
- Dependency check: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks all pass on this head; no file outside the pull request's own folders changes.
- `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else. The file is unchanged; §5.22 is not statable at the pins (framed lifting rings of local Galois representations) and adds no headline.
- Record: 13 layers at the merge base and at the head; the change adds the heading 5.22 after 5.21 and removes none.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII; none states the ring of §5.22 or Kisin's data with Σ meeting p. LocalGaloisDeformationRings §§5.6 and 8.13 own the semistable weight-two ring for unramified `F_v`; §5.22 states the general field and says how it differs. The other open pull requests that change this roadmap do not conflict in this folder.

Source independence: changed passages only: 4 passages compared with 3 sources (the statement and route of §5.22 with KW II §3.2.5–3.2.6; the new paragraph of §5.20 with Kisin's Fontaine–Mazur paper (2.2.10) and Breuil–Diamond p. 38; the route sentence of §5.19 with Breuil–Diamond p. 38). Nothing is shared beyond the formula for the count and the rank of the torsor, which the mathematics forces. No layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §§5.19–5.20) is an author DVI file that the sources service cannot read; the same data were read in Kisin's Fontaine–Mazur paper, (2.1.1)–(2.2.10).
- Whether two eigenforms with opposite uniformiser eigenvalues at v do occur in one localisation in the case of R01 was not computed on an example; the finding rests on the residual representations of the two Steinberg twists being equal there and on the hypothesis of §R18.3.32.

Automatic checks set aside as false positives: run by hand without the list of the pull request's own folders, the check for changes outside the roadmap folder reports the sibling roadmaps' READMEs; they are this pull request's own folders, each with its own review.

## Source issues

- **Gap** in kisin-fm at (2.2.10), p. 681: the source says that at a place of Σ there is one unramified square root of ψ of which the residual representation is an extension by its cyclotomic twist, and that the patched modules factor through its ring; it should exclude, or treat by the uniformiser eigenvalue, split residual representations at places with `N(v) ≡ −1 mod p`, where both roots qualify; affects the proof.

## For the human reviewers

- none
