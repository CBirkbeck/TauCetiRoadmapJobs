# Review of HyperbolizationOfHakenManifolds (pull request #7252 at 9a67b35)
**Verdict:** needs changes

**Summary.** Changes are needed because the simultaneous conjugacy of finite actions used by equivariant gluing still lacks mathematical support. Nine previous findings are repaired; the remaining repair removes the false arbitrary-surface theorem but leaves this step unjustified. There is one small correction and one format note. Unavailable source texts and independence from Morgan's arrangement remain for human verification.

## R01 (P2) — The interval-bundle branch still depends on an unsupported simultaneous-conjugacy theorem.

The last step of §9.3, `TauCetiRoadmap/HyperbolizationOfHakenManifolds/README.md`, lines 1645–1648, needs one diffeomorphism conjugating the entire given finite-group action to the isometric action. Section 9.2, lines 1583–1593, retains that conclusion but removes its proposed argument and says that the “uniqueness used here is attributed to no statement of that paper”. Its two cited inputs do not supply the missing step: `TauCetiRoadmap/GeometricTopology/README.md`, §7.3, lines 8115–8130, supplies an isometry in each homotopy class; §8.3.1, item 2, lines 8689–8701, realizes an ordinary relative homotopy equivalence. Neither states simultaneous conjugacy of actions. Elementwise homotopies `h ≃ i_h` are different data from one `F` satisfying `F h F⁻¹ = i_h` for every `h`.

Removing the false invariant-hierarchy assertion repairs that assertion, but calling conjugacy a separate target does not provide its missing mathematical justification. Give an exact source establishing this conjugacy for the stated finite-volume Haken interiors and reflection stabilizers, with the inputs needed for its classical proof, or supply a replacement argument from the stated inputs. This carries the unresolved part of the previous R01; it does not assert that the conjugacy theorem is false.

## Deferred findings

- D01 — stands.

## C01 — The ownership list still names the deleted incompressible-surface theorem.

The Layer 9 entry under Scope and ownership, README lines 2279–2280, still includes “the equivariant incompressible-surface theorem”, although §9.2 now states only the disc, sphere, annulus and torus forms. Remove that obsolete phrase from the ownership entry so it describes the targets that remain.

## N01 — Sullivan's rigidity reference still needs an exact locator.

In README §7.3, lines 1287–1290, the Sullivan reference gives the year and points to the preceding section, which also supplies no theorem, section or page for rigidity. Add a locator for this claim. The Buser part of the previous note is repaired by Chapter 5 in §1.3.

## Previous findings

- R01 — partly repaired: §9.2 removes arbitrary incompressible surfaces and the invariant-hierarchy argument; its simultaneous-conjugacy conclusion remains unsupported and is R01 above.
- R02 — repaired: §0.5 now requires every nontrivial peripheral element to have parabolic image, as well as excluding accidental parabolics.
- R03 — repaired: §3.3 uses the graph in `X(G)⁺ × P([0,∞)^G)`, retaining the character coordinate and using everywhere-positive shifted squared-trace logarithms.
- R04 — repaired: §4.1 replaces every atomic leaf by a strip of its transverse width before forming the metric leaf space.
- R05 — repaired: §2.2 requires the chosen witnesses to satisfy both the ratio limit and `sup_i ℓ_Xi(μ_i) < ∞`.
- R06 — repaired: positive complexity is added to the noncompactness and contraction examples; §§2.3 and 8.1 handle rigid surfaces separately; §9.3 uses identity monodromy.
- R07 — repaired: §0.2 allows compact Riemann surfaces with punctures generally and restricts negative Euler characteristic to nonelementary groups.
- R08 — repaired: §5.1 allows an orientation-preserving marking of the conjugate representation and explicitly gives the real Fuchsian example.
- R09 — repaired: §§10.1 and 11.4 use the cusp-truncated Kleinian manifold for the compact pair and distinguish it from the convex core.
- R10 — repaired: §11.5 replaces the impossible example by invariants `−1; (3,2), (6,1), (6,1)` over `S²(3,6,6)`.
- C01 — repaired: Convention 2 explicitly adds the non-disc requirement to the native boundary-bearing Haken-surface predicate.
- N01 — partly repaired: §1.3 adds Buser Chapter 5; the Sullivan locator remains N01 above.

## Verified sound

These are computations testing the changed statements, not proofs of the general theorems.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Convention 2, Haken witness | disc in a ball; incompressible closed torus | native disc predicate true, non-disc false; torus π₁ = ℤ² infinite | added condition separates disc | repaired C01 |
| 0.2, Ahlfors finiteness | trivial, cyclic loxodromic, closed Fuchsian groups | conformal-boundary Euler characteristics 2, 0, and 2χ(S) < 0 | elementary cases now admitted | repaired R07 |
| 0.5, peripheral realization | punctured-torus Fuchsian map; Schottky marking | peripheral lengths 0 versus L > 0; cusp loops tend to length 0 | Schottky map now excluded | repaired R02 |
| 1.3, compactness route | genus-two pants decomposition; shrinking cuff | cuff count 3; collar width asinh(1/sinh(ℓ/2)) → ∞ as ℓ → 0 | arithmetic unchanged; Buser locator unverified | locator added |
| 2.2, bounded witnesses | X_n = τγⁿX, L = ℓ_Xγ, μ_n = nLγ | ratio → 1; ℓ_Xn(μ_n) = nL² → ∞ | these witnesses now rejected | repaired R05 |
| 2.2, admissible witnesses | i(γ,β) = 1; μ_n = Lτγⁿβ | ratio → 1; ℓ_Xn(μ_n) = Lℓ_Xβ, constant | both conditions can hold | none |
| 2.2, rigid compactification | thrice-punctured sphere | 6g−6+2n = 0; Teich = point, PML = ∅ | closed zero-ball | repaired rigid case |
| 2.3, binding | pants, μ = ν = 0 | ML minus zero = ∅; universal inequality true; polygon criterion excluded by complexity 0 | rigid case separated | repaired R06 |
| 3.3, graph at zero lengths | trivial representation | ℓ(g) = 0; tr² = 4; log(2+4) = log 6 > 0 | graph defined | repaired R03 |
| 3.3, proportional lengths | ℤ generators of lengths 1 and 2 | same projective function [n ↦ abs(n)]; traces squared 4cosh²(1/2) and 4cosh²(1), distinct | first coordinate separates | repaired R03 |
| 3.3, rescaling and lift choice | diag(e^(n/2),e^(−n/2)); opposite lift | ℓ = n; logarithm = log(eⁿ+4+e⁻ⁿ); difference → 0; opposite lift has equal squared trace | normalization agrees | none |
| 4.1, atomic leaf | one closed leaf of weight w > 0 | strip distances fill [0,w]; k crossings give length kw = i(wγ,δ) | edge interior exists | repaired R04 |
| 5.1, conjugate marking | real Fuchsian representation of S × I | ρ̄ = ρ; identity degree +1, interval reflection degree −1 | both markings possible | repaired R08 |
| 5.5, product skinning | once-punctured torus; pants | factor-swap norm 1 on nonzero tangent space; pants tangent space 0 | positive-complexity restriction works | repaired R06 |
| 6.2, noncompact AH example | fixed curve of Fuchsian length n | length n → ∞; squared trace 4cosh²(n/2) → ∞ | leaves every compact subset | repaired product Check |
| 6.3, product image | positive-complexity surface; pants | image diameter ∞ versus 0 | rigid example excluded | repaired R06 |
| 8.1, Theta norm | rigid base; degree-d cover with q ≠ 0 | rigid norm 0; Θπ*q = dq, norm ratio d‖q‖/(d‖q‖) = 1 | both cases distinguished | repaired R06 |
| 9.2, restricted equivariant surfaces | trivial action on an annulus-containing product | hA = A; one translate; intersection of distinct translates empty | deleted arbitrary-surface claim unnecessary for this test | partly repaired R01 |
| 9.2, simultaneous conjugacy | H = 1; excluded S × S¹ rotations by 1/5 and 2/5 | first: F = id; second: both outer actions trivial, deck labels 1 and 2, centre automorphisms ±1 | does not establish hyperbolic case | R01 |
| 9.3, identity monodromy | closed genus-two surface | fixed locus Teich(S), real dimension 6g−6 = 6 | uniqueness argument unavailable | repaired R06 |
| 10.1, topological compactification | closed Fuchsian surface group | dim C(N) = 2; compactified manifold S × I has dimension 3 | topology uses correct object | repaired R09 |
| 11.4, pared headline | pants × I with vertical annuli | core dimension 2; compact pair dimension 3; three truncation annuli | compact-pair comparison survives | repaired R09 |
| 11.5, Seifert control | −1; (3,2), (6,1), (6,1) | e = 0; χorb = −1/3; horizontal χ = 6χorb = −2, genus 2 | valid nonhyperbolic Haken control | repaired R10 |
| 11.7, pants product | Teich(∂₀M) = point | fixed point exists, image diameter 0; double π₁ = F₂ × ℤ contains ℤ² | fixed point alone does not give geodesic boundary | repaired R06 |

The rows for untouched statements stand as in the previous review of `1c0c277`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 2 | GeometricTopology §8.3 | main, line 8639 | yes, with added non-disc restriction | native predicate is broader |
| 0.5 | GeometricTopology §7.3 | main, line 8108 | yes | Margulis and cusp input |
| 1.3 | ComplexCurveModuli §6.2 | main, line 1326 | yes | finite-type collars and thick cores |
| 1.3 | TeichmullerGeometry §3.3 | main, line 495 | yes | closed-surface proper action; extension in §1.1 |
| 1.3 | TeichmullerGeometry §7.1 | main, line 705 | yes | closed-surface pants and marked length bounds |
| 3.3 | SurfaceGroupCharacterVarieties §7.1 | main, line 2032 | yes | character variety is Hausdorff and locally compact |
| 3.3 | GeometricTopology §7.3 | main, line 8108 | yes | Margulis lemma |
| 5.1 | GeometricTopology §7.2 | main, line 7893 | yes | closed Mostow rigidity |
| 5.5 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main, line 414 | yes | characteristic-zero Selberg lemma |
| 6.2 | GeometricTopology §7.3 | main, line 8108 | yes | finite-volume rigidity |
| 9.2 | GeometricTopology §7.3 | main, line 8108 | yes for elementwise rigidity | does not supply simultaneous conjugacy |
| 9.2 | GeometricTopology §8.3.1 | main, line 8676 | yes for ordinary relative realization | does not supply simultaneous conjugacy |
| 9.3 | GeometricTopology §7.3 | main, line 8108 | yes | remaining conjugacy supplied only by disputed §9.2 |
| 10.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main, line 414 | yes | torsion-free finite-index subgroup |
| 10.1 | CATZeroSpaces §4.2 | main, line 481 | yes | finite isometry group fixes a point |
| 11.5 | GeometricTopology §7.2 | main, line 7893 | yes | rigidity and no ℤ² |
| 11.5 | GeometricTopology §11.2 | main, line 10159 | yes | smoothing comparison |

- Six changed passages compared directly with three texts: Kent §1.3, pp. 9–10; Thurston II Theorem 2.2 and Propositions 2.3–2.4, pp. 8–10; He–Wentworth–Zhang v2 §2.2, Lemma 2.2 and Theorem 2.3, p. 6.
- Seventeen supplier-citation rows resolved; reopened `TauCeti.IsHakenSurfaceEmbedding`, `TauCeti/Geometry/Manifold/Haken.lean:74`, including its boundary-or-infinite-group clause.
- Seven unchanged elaborated signatures compared with the README: no lost hypothesis; no changed Lean theorem requiring a new padding probe. Previous one-tactic results stand.
- All supplied automatic checks, including the targeted build and supplier-gap check, passed. Direct `lake env lean` elaboration passed with exactly four `sorry` warnings.
- Dependency output: `depcheck: 63 roadmaps, 229 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against c41578b4ba04 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- This is a new folder at the merge base; no outside-folder changes, removed recorded layers, or fingerprint transitions. The title and description match this head, including the stated unresolved conjugacy route.

Overlap check: read TamenessAndTheCoveringTheorem (#7244), CharacteristicSubmanifoldsOfThreeManifolds (#7202), GeometrizationAndItsConsequences (#7213), GeometricallyFiniteKleinianGroups (#7236), SurfaceSubgroupsOfHyperbolicThreeManifolds (#7242), TeichmullerGeometry, GeometricTopology and DehnSurgeryIntersectionGraphs. Ends, pared topology and geometric finiteness have the first, second and fourth as their intended owners, explicitly named by the local forms. Geometrization owns the Ricci-flow theorems, this roadmap their classical Haken proof; TeichmullerGeometry owns the closed-surface input and GeometricTopology topology/rigidity. SurfaceSubgroups and DehnSurgery add no competing target here. Also checked HarmonicMapsDictionary (#7289), whose scope explicitly excludes Morgan–Shalen compactification. No new competing owner found in the roadmap-service and pinned-object searches.

## Not verifiable

- Zimmermann's main theorem: the permitted bibliographic lookup returned no legal text; its content was not certified. R01 rests on the README's express lack of a conjugacy citation and the readable supplier statements.
- Thurston's lecture notes and Buser Chapter 5: permitted bibliographic lookups returned no legal text; the changed pleated-realization locator and added Bers-bound locator remain uncertified.
- Morgan §§5–6 and §16: no legal text returned; the compact-pair locators and inherited fine-pattern/arrangement checks remain uncertified.
- McMullen's amenability paper: the service resolved only to a paywalled publisher; the norm correction was tested algebraically, not certified against that text.
- Otal Proposition 7.5 and §8: the publisher endpoint returned HTTP 403. The earlier original-source limitations for Skora, Sullivan and McMullen's iteration theorem also remain.

## Source issues

- **Error** in he-wentworth-zhang, arXiv:2409.04956v2, at §2.2, the estimate before Lemma 2.2, printed p. 6: the source says the trace-log discrepancy is at most 2 for every element, whereas an elliptic element of trace `e⁻²` gives discrepancy 4; it should be a shifted comparison, for example `0 ≤ 2 log(2 + |tr|) − ℓ ≤ 2 log 4`; affects the proof.

Source independence: changed passages only; six passages compared with three sources, with no non-forced wording or material reuse identified. The previous largest-share count was Morgan, 16 of 115 source-to-section groups; this repair adds one He–Wentworth–Zhang group. No layer was added, removed or reordered, so arrangement was not rechecked; Morgan's text and contents remain unavailable.

Research link: Morgan (1984) and Otal (1998) place the Haken theorem in three-manifold geometrization; Thurston's fibred theorem supplies the other branch. Kent (2010), §1.4 and Theorem 41, develops the skinning-map theory used here. These links rest on the sources read, not on the PR's claimed motivation.

Scope: mainstream mathematics — geometric topology. Headline sources: Morgan (Academic Press, 1984); Otal (International Press, 1998; SMF/AMS, 2001); Thurston (Annals 124, 1986); McMullen (Inventiones 99, 1990); Kent (Duke 151, 2010); Sullivan (Princeton, 1981). Venues checked in the sources and their bibliographies.

The additions repair established targets. The added He–Wentworth–Zhang locator supplies the existing Morgan–Shalen graph construction, attributed there to Morgan–Shalen, Annals of Mathematics 120 (1984), pp. 401–476; it introduces no contributor-defined target.

## For the human reviewers

- Morgan's text and contents were unavailable. The fine-pattern corrections in README §11.2 and independence from Morgan's arrangement need checking against the book before final approval.
- Several sampled original locators remain uncertified, especially Skora, McMullen and Thurston's lecture notes; the mathematical counterexamples above do not resolve those source checks.
