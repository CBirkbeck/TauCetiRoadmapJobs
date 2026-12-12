# Review of GL2ModularityLifting (pull request #5277 at b36d07d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 75 changed lines since `d2ef351`. These lines add §§5.19–5.21 (Breuil–Diamond weight-two lifting, Kisin's quaternionic data and Taylor–Wiles systems when p ramifies, Gee–Kisin's lifts through prescribed components) with their list entries and references; I checked them against Breuil–Diamond, Gee–Kisin, Barnet-Lamb–Gee–Geraghty, FLHS and Kisin's Fontaine–Mazur paper and against every cited supplier section, and the elaboration and the dependency check are clean. The three statements are supported and the narrowed five-adic hypothesis is right, but three findings block, all in the routes: (1) §5.20 keeps the quaternion algebra split above p, while §5.19 patches at places above p of nonzero monodromy, where the module has to live on an algebra ramified there; (2) the local ring of lifts `μ(ε ∗; 0 1)` at those places, over a ramified local field with trivial residual representation, has no supplier for what §5.6 requires; (3) §5.21 rests on ordinary modular lifts and on a finiteness theorem that no section before this roadmap states. There are two small corrections and no format note; nothing is left for a human to decide.

## R01 (P2) — §5.20 takes the quaternion algebra split at every place above p, so it gives §5.19 no patching data at the places above p where ρ has nonzero monodromy

An implementer who follows the route of §5.19 cannot make the patched module a module over the ring of the component of `ρ` at such a place, so §5.6 does not apply there, and that is the case the first Check of §5.19 is about (potentially multiplicative reduction above p). §5.20 (line 1274) lets D be "ramified at a finite set Σ of finite places not above p" with `U_v=GL₂(𝒪_{F_v})` for v|p. That is Kisin's setting ((2.1.1) of the Fontaine–Mazur paper, kisin-fm line 1692). But the route of §5.19 (line 1259) raises the level at the places above p of nonzero monodromy and then patches "on the local components of `ρ` … of the form `μ(ε ∗; 0 1)`" with the data of §5.20. In Breuil–Diamond's proof the patching is done on the algebras `D_i`, ramified at the places `w₁,…,w_r` above p as well (p. 38, BD14 lines 2214–2233): that is what puts every eigenform on that component. On an algebra split at w, with level `GL₂(𝒪_{F_w})`, the trivial type gives only forms unramified at w (crystalline, the other component), and the inflated Steinberg type occurs in the unramified principal series too (`Ind_B 1 = 1 ⊕ St` on `GL₂` of the residue field), so the seed form, unramified at w, is still in the module. This README's own Layer 1 allows it for p unramified: §1.1 has Σ disjoint from the p-places only "if `k>2`", and §1.4 says that "`v ∈ Σ` above p gives semistable weight two".

The smallest change: in §5.20 let Σ be any finite set of finite places, with σ a representation of the product of `GL₂(𝒪_{F_v})` over the v|p outside Σ (the count of generators and the freeness do not use where Σ lies), and add the sentence that at `v∈Σ` above p every point of the localised Hecke algebra is of the form `(εγ_v ∗; 0 γ_v)` with `γ_v` unramified, citing what §1.4 cites for it (AutomorphicGaloisRepresentations §§6.10–6.12) at the generality of a ramified `F_v`.

## R02 (P2) — The ring of lifts `μ(ε ∗; 0 1)` above p that §5.19 patches on is stated only for unramified `F_v`, and the route uses it over a ramified field with trivial residual representation

§5.6 (line 1102) requires each `B_v` to be `𝒪`-flat with `B_v[1/p]` "geometrically integral and formally smooth over E". For the component `μ(ε ∗; 0 1)` at a place above p of nonzero monodromy, the *Needs:* of §5.19 (line 1270) offers LocalGaloisDeformationRings §§3.4 and 3.9, Layer 4 and §8.8. Layer 4 is about Barsotti–Tate rings and §8.8 about places away from p. §3.9 gives the dimension and a dense regular open only, and says that "Component intersections may be singular". The semistable weight-two ring above p is LocalGaloisDeformationRings §8.13, with its resolution in §5.6 there, and both begin "With unramified `F_v`" / "For unramified `F_v`" (Khare–Wintenberger II §3.2.6, where `D_v=G_{F_v}` with `F_v` unramified, kw2 line 1151). Over the field of §5.19 the residual representation is trivial at the places of S and ω is trivial there, so one is in the residual-homothety case, which for unramified `F_v` occurs only at `p=2`: the stable line is not unique residually and the ring is the image of the resolution over `ℙ¹`, not the cocycle ring. No section states that this ring is a flat domain of relative dimension `3+[F_v:ℚ_p]` with geometrically integral, formally smooth generic fibre for odd p and ramified `F_v`. (This was a question of the previous review; having read §§5.6 and 8.13 of that roadmap, it is a missing statement.)

The smallest change: state it, either as a new unit at the end of LocalGaloisDeformationRings Layer 8 (for every finite `F_v/ℚ_p` and `ρ̄|G_{F_v}` of the form `(γ̄ω ∗; 0 γ̄)`, scalar allowed; in characteristic zero the line is unique since `ε≠1`, so the resolution is an isomorphism on generic fibres) or in this roadmap, and cite it in the *Needs:* of §5.19 next to §3.9.

## R03 (P2) — The route of §5.21 rests on Barnet-Lamb–Gee–Geraghty's ordinary lifts and on the finiteness of a global deformation ring through potential modularity, and no section this roadmap may cite states either

The route (line 1296) says that Gee's argument "needs … a modular lift that is potentially Barsotti–Tate and ordinary above p; that is Barnet-Lamb–Gee–Geraghty's Theorem A", and that the global ring "is then finite over 𝒪, through potential modularity over a totally real field". The *Needs:* (line 1305) lists §§5.3, 5.6, 5.20 and local rings; neither input is among them, and a source is not a supplier. I looked for owners. Ordinary automorphy lifting and ordinary lifts are in PotentialAutomorphyInfrastructure §§5.19–5.21 and PotentialAutomorphyInfrastructurePartII §8.10; finiteness of the global rings is PotentialModularityAndCompatibleSystems §§8.1–8.2 and 8.6–8.7. All three roadmaps come after this one in the merge order, and PotentialModularityAndCompatibleSystems consumes its Layers 1–6. So §5.21, and §5.19 which needs it, cannot be proved where they stand.

The smallest change that keeps them here: state the two inputs as sections of Layer 5 with their locators (Theorem 2.1.2 and Theorem 3.1.2 of the second ordinary-lifts paper, which this README already cites; the finiteness step that Gee–Kisin's proof of Lemma 5.2.5 takes from Proposition 3.1.5 of Gee's paper), each with a *Needs:* line that names only earlier sections, and add them to the *Needs:* of §5.21. If their proofs cannot avoid the later roadmaps, the ownership moves instead: EllipticCurveModularityTotallyReal, the only consumer of §5.19, comes after PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructure in the merge order, so §§5.19 and 5.21 can be stated there and cite them; §5.20, which needs nothing later, stays.

## C01 — §5.20 says its Taylor–Wiles sets belong in GlobalGaloisDeformations and then states them here

The sentence "the sets here belong with it, in its Layer R04.5" (line 1281) leaves a reader unsure which roadmap owns the first bullet of §5.20. GlobalGaloisDeformations is on `main`, and its §5.7 gives the sets only for F unramified above p, as the sentence says. Either add the first bullet (it is purely Galois-theoretic) as a new unit at the end of that Layer R04.5 and cite it from §5.20, or drop the clause; the second bullet, about the quaternionic module, stays here in both cases.

## C02 — EllipticCurveModularityTotallyReal §2.2 still cites "alternative (b) of GL2ModularityLifting §5.19", which this head no longer has

§5.19 now assumes at `p=5` that the projective image of `ρ̄` is neither `PSL₂(𝔽₅)` nor `PGL₂(𝔽₅)`, and says of an `𝔽₅`-model with cyclotomic determinant that it "does not replace it". EllipticCurveModularityTotallyReal §2.2 (lines 608–614 and 643 of its README) still states Breuil–Diamond's hypothesis or the `𝔽₅`-model, and calls the second "alternative (b) of GL2ModularityLifting §5.19". The description says so in its note on §§5.19–5.21. The consumer line added here (line 2779) is therefore true only away from that case; the repair is in the consumer: state the hypothesis of §5.19 at ℓ = 5 there, and drop the alternative.

## Previous findings

- R01 of the previous review (the paragraph on alternative (b)) is repaired. The paragraph at line 1261 now names the case `PGL₂(𝔽₅) ≅ S₅`: "its composite with `PGL₂(𝔽₅)→𝔽₅^×/(𝔽₅^×)²` is ω modulo squares … `S₅` has no cyclic quotient of order four". The statement drops the alternative and takes the hypothesis of the ordinary lifts, which I checked (table below).
- R02 (the seed lift) is partly repaired: §5.21 states Gee–Kisin's Lemma 5.2.5 and §5.19 cites it, but its own inputs have no supplier (R03 above).
- R03 (patching over a field in which p ramifies) is partly repaired: §5.20 states Kisin's data and systems with p possibly ramified, but not at the places above p where the algebra must ramify (R01 above).
- C01 (the description) is repaired: the table has the row "GL2ModularityLifting | §§5.19–5.21", the count is 34 units in 16 roadmaps (I counted the rows: 34 and 16), and a note describes the three sections.
- The question on the component `μ(ε ∗; 0 1)` is not answered by this head; it is R02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.19 statement vs BD Th. 3.2.2 | S, T and types of ρ itself | BD14 2144–2172: p>2, modular, irreducible on F(ζ_p); last assertion: any such lift has weight (2,…,2) | supported, hypothesis at 5 narrower | none |
| §5.19 hypothesis at 5 implies BD's | proj image of ρ̄ ∈ {A₅, S₅} vs image of G_{F(ζ₅)} | G_{F(ζ₅)} normal with abelian quotient: image A₅ or S₅; normaliser of A₅ in PGL₂(𝔽̄₅) is S₅; so not A₅/S₅ ⇒ not A₅ | implies | none |
| §5.19 hypothesis = Theorem A's | BLGG II lines 27–31, 149–159 | Theorem A excludes proj ρ̄ ≅ PGL₂(𝔽₅), PSL₂(𝔽₅); lines 46–48: authors cannot remove it | as README says | none |
| 𝔽₅-model ⇒ Kisin's condition | proj image S₅, det = ω | sign = ω mod squares ≠ 1 ⇒ √5∉F, [F(ζ₅):F]=4; S₅^ab = ℤ/2 ⇒ ζ₅∉K₀ | true | none |
| Check 2 of §5.19 | ρ̄(G_F)=GL₂(𝔽₅) | det onto 𝔽₅^× ⇒ degree 4; proj image PGL₂(𝔽₅); ρ̄(G_{F(ζ₅)}) = SL₂(𝔽₅), proj A₅ | true | none |
| §5.19 route, places above p, N≠0 | BD14 2200–2233 vs §5.20 | BD: D_i ramified at w₁…w_r above p; §5.20: Σ not above p, U_w = GL₂(𝒪) | not supplied | R01 |
| Component μ(ε ∗;0 1) above p | F′_w ramified, ρ̄ and ω trivial at w | LocalGaloisDeformationRings §§5.6, 8.13: unramified F_v only; homothety case there only p=2 | not supplied | R02 |
| §5.20 vs Kisin FM (2.1.1)–(2.2.5) | generator count; condition (3); auxiliary place | kisin-fm 1910: g = h − [F:ℚ] + \|Σ_p\| − 1, \|Q_n\| = h; 1865: kernel of proj ρ̄ does not fix F(ζ₅); 1926: free over 𝒪[Δ], rank independent of n | agrees | none |
| §5.20 auxiliary place | eigenvalues of Frob on ad⁰ρ̄(1): N, Nα/β, Nβ/α | none is 1 iff N≢1 and α/β ≠ N^{±1}: no ramified lift | true | none |
| Check 1 of §5.20 | F=ℚ(√5), p=5 | 5 ramifies; [F(ζ₅):F]=2; S₅ with quadratic subfield F(ζ₅) fails (3); A₅ perfect, F(ζ₅)/F abelian nontrivial ⇒ ζ₅∉K₀ | true | none |
| Check 2 of §5.20 | F ⊇ ℚ(ζ_p)⁺, F(ζ_p) ↪ D | ζ_p ∈ D^×, ζ_p ∉ F: order p in D^×/F^×, in a stabiliser at maximal level | true | none |
| §5.21 vs Gee–Kisin Lemma 5.2.5 | gee-kisin 1235–1277 | S ⊇ p, ramification of ρ̄, ψ; det τ_v = ψ; components; proof cites [BLGG13a] = ordinary lifts II (line 1954) | statement supported; hypothesis at 5 is Theorem A's | none |
| §5.21 route inputs | Theorem A; finiteness | owners only in roadmaps at positions 187, 205, 306 of the merge order; this roadmap at 186 | unowned | R03 |
| Checks of §5.21 | ρ̄∣G_v irreducible; E[5] with image GL₂(𝔽₅) | irreducible ⇒ no reducible lift; proj image S₅, G_{F(ζ₅)} gives A₅ | true | none |
| §5.7 (cited by §5.19 for Kisin's condition) | README line 1120 vs kisin-fm 1865 | both: proj image PGL₂(𝔽₅) ⇒ kernel does not fix F(ζ₅) | agrees | none |
| `odd_involution_descent` (unchanged) | elaboration; elaborated type | type as README §0.1, every hypothesis in the signature; one `sorry` warning | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.19 | GL2ModularityLifting §5.3 | yes | yes: solvable totally real extension with prescribed completions, descent | none |
| §5.19 | GL2ModularityLifting §5.6 | yes | yes, given a `B_v` with its hypotheses and a module over `R_B` | R01, R02 |
| §5.19 | GL2ModularityLifting §5.20 | yes | no at places above p of nonzero monodromy | R01 |
| §5.19 | GL2ModularityLifting §5.21 | yes | yes: seed lift on chosen components | R03 for its route |
| §5.19 | SerreWeightAndLevelOptimisation §6.9 | yes | yes: q∣p allowed in the weight-two branch with trivial coefficient action | none |
| §5.19, §5.21 | LocalGaloisDeformationRings §3.4 | yes | yes: potentially semistable rings of fixed type | none |
| §5.19, §5.21 | LocalGaloisDeformationRings §3.9 | yes | partly: dimension and a dense regular open; not the Steinberg component above p | R02 |
| §5.19, §5.21 | LocalGaloisDeformationRings Layer 4 | yes | yes: Barsotti–Tate components, §4.16 for trivial residual data with ζ_p in the field | none |
| §5.19, §5.21 | LocalGaloisDeformationRings §8.8 | yes | yes: rings away from p with regular generic fibre | none |
| §5.20 | GL2ModularityLifting §5.6 | yes | yes | none |
| §5.20 | GlobalGaloisDeformations §§5.1–5.2, 5.6 | yes | yes: Taylor–Wiles data, hypothesis (1) on F(ζ_p), Chebotarev selection; none assumes p unramified | none |
| §5.20 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.32 | yes | yes: §R18.3.3 takes any totally real F and a finite free coefficient module | none |
| §5.20 | ArithmeticGaloisDuality R02.2 | yes | yes: Hochschild–Serre and inflation–restriction for the detection argument | none |
| §5.20 | ArithmeticGaloisRepresentations Layer 4 | yes | yes: residual images | none |
| §5.20 | DeformationAndDerivedPatchingAlgebra §§5.2–5.8 | yes | yes: patching data, limit, §5.7 projectivity criterion | none |
| §5.21 | GL2ModularityLifting §§5.3, 5.6, 5.20 | yes | yes for the patching; the ordinary lift and the finiteness are not cited | R03 |

- Source locators read at the text: 11 in 5 sources (BD14 Théorème 3.2.2 and proof, pp. 36–38; gee-kisin 5.2.4, Lemma 5.2.5 and proof, p. 27, and its reference list; blgg-ordinary-ii Theorem A, p. 1, the remark on p. 2, Proposition 2.1.1, Theorems 2.1.2 and 3.1.2; flhs §2, p. 6; kisin-fm (2.1.1)–(2.1.2), (2.2) conditions (1)–(4), Lemma (2.2.1), Proposition (2.2.4), (2.2.5); kw2 §3.2.6).
- Seeded sample: none of the fifteen targets lies in the changed sections; §5.7, which §5.19 cites, was checked against kisin-fm §2.2 (row above).
- Cross-roadmap citations resolved at this head: 13 (table above), plus LocalGaloisDeformationRings §§5.6 and 8.13, PotentialAutomorphyInfrastructure §§5.19, 5.21, PotentialAutomorphyInfrastructurePartII §§8.10, 8.15, PotentialModularityAndCompatibleSystems §§8.1–8.2, 8.6–8.7 and EllipticCurveModularityTotallyReal §2.2.
- Dependency check: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The automatic checks all pass on this head; no file outside the pull request's own folders changes.
- `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else. The file is unchanged; §§5.19–5.21 are not statable at the pins (Galois representations of Hilbert eigenforms, quaternionic Hecke modules) and fall under the docstring's Layers 5–6 bullet.
- Record: the merge base and the head have the same 13 layers; 67 insertions and 8 changed list lines, each changed only by an entry at its end; 5.19–5.21 follow 5.18 and no earlier text names those ids.
- Added list lines: the Layer 5 Dependencies entries, the six *Uses.* entries and the consumer sentence each name only sections that §§5.19–5.21 cite; the three reference entries match the arXiv versions read.
- Downstream use: EllipticCurveModularityTotallyReal §2.2 applied to `r^∨`, 6 clauses: L totally real, ℓ odd → §5.19; `det = ε_ℓ` → `det ρ = ψε`, ψ = 1; potentially semistable of weights {0,1} → §5.19; residual modularity with `k_τ ≥ 2` → §5.19; irreducibility on `G_{L(ζ_ℓ)}` → §5.19; at ℓ = 5 an `𝔽₅`-model → no provider at this head (C02).

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII. None states Breuil–Diamond's theorem, Gee–Kisin's lemma or Kisin's data over a field in which p ramifies. Ordinary lifts and global finiteness are owned by PotentialAutomorphyInfrastructure, its Part II and PotentialModularityAndCompatibleSystems, all later in the merge order (R03). Taylor–Wiles sets for odd p are owned by GlobalGaloisDeformations §5.7, for F unramified above p (C01). The other open pull requests that change this roadmap merge cleanly with it in this folder.

Source independence: changed passages only: 8 passages compared with 5 sources (the statements and routes of §§5.19 and 5.21 with BD14 Théorème 3.2.2 and gee-kisin 5.2.3–5.2.5; §5.20 with kisin-fm (2.1.1)–(2.2.5); the five-adic paragraph with flhs §2 and blgg-ordinary-ii; the Checks with all five). Nothing is shared beyond lists of hypotheses and formulas the mathematics forces. No layer is added, removed or reordered, so the contents were not compared; the largest share of the README's locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.21 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.1.2), (3.2.3), (3.2.5), (3.4.5)–(3.4.11), cited by §§5.19–5.20) is an author DVI file that the sources service cannot read. The same data and conditions were checked in Kisin's Fontaine–Mazur paper, (2.1.1)–(2.2.5).
- Gee's *Automorphic lifts of prescribed types* (Proposition 3.1.5, Corollary 3.1.7) was not read. What R03 says of it rests on Gee–Kisin's proof of Lemma 5.2.5, which names both.

## Source issues

- **Gap** in gee-kisin at 5.2.4 and Lemma 5.2.5, p. 27: the source says that at p = 5 it is enough that the projective image of the residual representation over `F(ζ₅)` is not `A₅`, and takes ordinary lifts from Barnet-Lamb–Gee–Geraghty's main result; it should also exclude that image being `PGL₂(𝔽₅)`, as that result does; affects a stated result.
- **Gap** in flhs at §2, p. 6: the source says the five-adic hypothesis of Breuil–Diamond's theorem serves only to give Taylor–Wiles systems and drops it for a cyclotomic determinant; it should keep it where the proof takes ordinary lifts, which exist only under Barnet-Lamb–Gee–Geraghty's Theorem A; affects the proof.

## For the human reviewers

- none
