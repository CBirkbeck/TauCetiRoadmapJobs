# Review of BirmanHildenTheory (pull request #7183 at eceb342)
**Verdict:** needs changes

**Summary.** Changes are needed: the degree-two lifting theorem of `Suggested.lean` is false, because the marked set may contain a point that is not a branch point; the definition of a cover forbids the ramification over punctures that Layers 3 and 4 use; the Dehn–Nielsen–Baer injectivity for punctured surfaces that §§1.1, 1.3 and 4.4 rely on has no owner; Winarski's theorem with punctures can be stated at the pins but the Lean file states only the closed case; and the definition of a simple cover is vacuous for an empty branch set, which falsifies a claim in §0.1 and one in the summary. Three smaller findings are a Check of §2.2 that contradicts its own lemma, a false description of the Joukowski model in §3.1, and Margalit–Winarski section numbers that do not match the arXiv version the README cites. There are five small corrections, no format notes and nothing for the human reviewers to decide.

## R01 (P1) — `exists_lift_of_degree_two_of_sphere` is false: the marked set may contain a point that is not a branch point, and a homeomorphism swapping it with a branch point has no lift

An implementer cannot prove this acceptance test (`Suggested.lean`, lines 104–114). `TauCeti.IsBranchedCover p B e` (`TauCeti/Geometry/Manifold/BranchedCover.lean`) asks `e = 1` off `p⁻¹(B)`, but it asks nothing of the points of `B`, which it calls "marked interior values".

A counterexample:
- Take `p(z) = z²` on the Riemann sphere, with `B = {0, 1, ∞}` and `e = 2` at `0` and `∞`, `1` elsewhere.
- Every hypothesis holds: `p` is a covering map off `B`, every value outside `B` has two preimages, and the base is a sphere.
- `g(z) = 1 − z` preserves `B`.
- A lift `f` would satisfy `f(w)² = 1 − w²`, so `f(0) = ±1`. There `p` is a local homeomorphism, so `p ∘ f` is injective near `0`, while `g ∘ p` is two-to-one near `0`. So there is no lift.

The README's statement in §3.1 is about the branch set of the hyperelliptic cover, whose points are all ramified, so it is not affected. Add `(hfr : IsFullyRamified p (B : Set X) e)` to the signature, or `∀ b ∈ B, ∃ s, p s = b ∧ 2 ≤ e s`. The amended statement elaborates at the pins (a scratch copy with `hfr` added gave only the `sorry` warning).

## R02 (P2) — The definition of a cover forces it to be unramified over the punctures, but §§3.4, 4.1 and 4.4 apply §2.3 to covers that ramify over the puncture `∞`

*Conventions* (lines 77–83) take "a branched cover `p : S → X` in the sense of `TauCeti.IsBranchedCover p B e`, and a finite set `Q ⊆ X` of punctures disjoint from `B`". That structure makes `p` a covering map over the complement of `B`, so `p` is unramified over every point of `Q`. The next sentence, "Over a puncture the cover may ramify or not", contradicts this. The applications need the ramified case:
- in §3.4, `x̂` is a fixed point of `ι = −id` lying over `∞ ∈ Q`;
- in §4.1, `ι` extends over `x̂` as the rotation by `π`;
- in §4.4's own Check `n = 3`, `k = 2`, the loop around `∞` has monodromy `3 ≢ 0 mod 2`.

As written, none of these covers satisfies the definition, so §2.3 does not apply to them. The fix is to take the data as `TauCeti.IsBranchedCover p (B ∪ Q) e` with `B ∩ Q = ∅`. Tau Ceti allows marked values that are not branch values, so this works, and the assumption that every point is a branch point is then made on `B` alone.

## R03 (P2) — No supplier states the injectivity half of Dehn–Nielsen–Baer for punctured surfaces of positive genus, yet §§1.1, 1.3 and 4.4 rely on it

Three steps conclude that a homeomorphism acting on `π₁` by an inner automorphism is isotopic to the identity, each citing MappingClassGroupsAndCanonicalRepresentations §0.2:
- §1.1, line 259, for a punctured base of any genus;
- §1.3, lines 324–326, where homotopy classes are identified with isotopy classes on `X ∖ M`;
- §4.4, lines 651–653, where `S°` is in general of positive genus with punctures (`n = 3`, `k = 2` gives a once-punctured torus).

That section proves only the image: the image of `PMod(g, n + 1)` has index at most two in `pureMappingClassAut g n`. It does not prove injectivity. SurfaceGroupCharacterVarieties, in its scope section, lists "the Dehn–Nielsen–Baer theorem for punctured surfaces (injectivity of `Ψ_x` on `Mod_{g,n}` for `n ≥ 1` …)" as owned by no roadmap. SurfaceBundlesAndMappingClassGroupsOfSpheres §3.3 proves injectivity only in genus zero.

The fix is to state the injectivity as a target here: for `2g − 2 + n > 0`, a homeomorphism of `Σ_{g,n}` inducing an inner automorphism of `π₁` is isotopic to the identity (Farb–Margalit, Theorem 8.8, the locator SurfaceBundlesAndMappingClassGroupsOfSpheres §3.3 already uses). Its route would start from TeichmullerGeometry §5.4. Alternatively, add it as a new section at the end of MappingClassGroupsAndCanonicalRepresentations Layer 0 and cite that section from §§1.1, 1.3 and 4.4.

## R04 (P2) — Winarski's theorem with punctures can be stated at the pins, but `Suggested.lean` states only the closed case and says the punctured case has no carrier

The headline in the summary is stated for "closed surfaces minus finitely many punctures". It is that form which §§3.4, 4.1, 4.2 and 4.4 use, including the route behind `eq_one_of_artin_action_quotient_trivial`. The module docstring says surfaces with punctures "are likewise stated in the README only; the closed case below is the one with carriers" (lines 39–41).

The carriers are the ones the file already uses for the marked set: `TauCeti.homeomorphPreservingSet`, `TauCeti.restrictComplHomeomorph` and `TauCeti.ambientIsotopicToIdSubgroup` on a complement. The marked and punctured groups are identified by `TauCeti.restrictComplAmbientMappingClassEquiv`. This scratch statement, using R02's data, elaborates against the file's imports and section variables:

```lean
theorem hasBirmanHildenProperty_of_isFullyRamified_punctured [DecidableEq X]
    {p : S → X} {B Q : Finset X} {e : S → ℕ}
    (hp : TauCeti.IsBranchedCover p (B ∪ Q) e) (hBQ : Disjoint B Q)
    (hfr : IsFullyRamified p (B : Set X) e)
    (hχ : TauCeti.eulerChar S - ((p ⁻¹' (Q : Set X)).ncard : ℤ) < 0)
    (g : TauCeti.homeomorphPreservingSet ((B ∪ Q : Finset X) : Set X))
    (hgQ : (g : X ≃ₜ X) '' Q = Q) (f : TauCeti.homeomorphPreservingSet (p ⁻¹' (Q : Set X)))
    (hf : ∀ s, p ((f : S ≃ₜ S) s) = (g : X ≃ₜ X) (p s))
    (hf₀ : TauCeti.restrictComplHomeomorph _ f ∈
      TauCeti.ambientIsotopicToIdSubgroup ((p ⁻¹' (Q : Set X))ᶜ : Set S)) :
    TauCeti.restrictComplHomeomorph _ g ∈
      TauCeti.ambientIsotopicToIdSubgroup ((((B ∪ Q : Finset X)) : Set X)ᶜ : Set X) :=
  sorry
```

State it, or an equivalent, and remove the docstring sentence.

## R05 (P2) — A cover with no branch points counts as "simple", so §0.1's claim that a simple cover of degree at least three is not fully ramified is false, and so is the summary's claim

§0.1 defines a simple cover by "every fibre over a point of `B` has exactly one point of exponent two and all others unramified" (lines 120–121). When `B = ∅` this holds vacuously, and full ramification holds vacuously too. So every unbranched cover of degree three or more is simple and fully ramified. That falsifies two sentences:
- §0.1's "Prove: … a simple cover of degree at least three is not [fully ramified]" (line 123);
- the summary's "the Birman–Hilden property forces the weak curve lifting property, which simple covers of degree at least three violate" (lines 23–24). Unbranched covers have the property by §1.1.

The theorem stated in §2.5 (Winarski, Theorem 1.3) has the right hypotheses: at least two branch points, and `X° ∖ B` not a thrice-punctured sphere. The fix is to require `B ≠ ∅` in the definition of a simple cover, and to give the summary sentence §2.5's hypotheses.

## R06 (P2) — The first Check of §2.2 says item 1 fails without full ramification, but item 1 holds for every cover

The Check (line 392) begins "Without full ramification the second half of item 1 fails". Item 1 is stated without a full-ramification hypothesis, as Winarski's Lemma 4.4 is (Winarski line 480: the lemma concludes that the bigon contains no ramified points, for any finite cover). What fails without full ramification is the next step: the bigon may contain an unramified preimage of a branch point, so its image may contain a branch point. Reword the opening as "Without full ramification, item 1 does not make `p(B̃)` free of branch points:" and keep the rest.

## R07 (P2) — In §3.1, the Joukowski map sends the annulus onto a region bounded by an ellipse, not onto a round disc

Line 486 calls the annulus `r⁻¹ ≤ |w| ≤ r` "a double cover of a disc `|z − 0| ≤ R`". The image of `|w| = r` under `z = (w + w⁻¹)/2` is the ellipse `x = ((r + r⁻¹)/2) cos θ`, `y = ((r − r⁻¹)/2) sin θ`, whose semi-axes differ by `r⁻¹`. So the annulus double covers the closed elliptical region, which is a disc only topologically. Replace "a disc `|z − 0| ≤ R`" with "the closed region bounded by the confocal ellipse with foci `±1` that is the image of `|w| = r`". The rest of the route is unchanged.

## R08 (P2) — The Margalit–Winarski section numbers do not match arXiv:1703.03448v1, the version the README cites

The braid-group and Magnus targets point to sections of the cited text that do not contain them. In v1, which is the only arXiv version:
- §5 is "More applications to the genus two mapping class group";
- the braid groups are §6 (pp. 8–10);
- Magnus' question is §7 (pp. 10–11);
- §8 is the false proof, and the proofs are §§9–10;
- Question 11.1, Figure 1 (the simple threefold cover) and Leininger's example are in §11.

The locators to change:

| Where | Cited | Should be |
|---|---|---|
| §4.1, lines 575 and 581 | §5 | §6 |
| §4.2, line 606 | §5 | §6 |
| §4.3, line 622 | §5 | §6 |
| §4.4, line 644 | §6 | §7 |
| §2.5 Checks, line 460 | §9, Figure 1 | §11, Figure 1 |
| §2.5 Checks, line 463 | §9 | §11 |
| Scope, line 759 | §9 | §11, Question 11.1 |
| References, Margalit–Winarski entry (lines 842–843) | §5, §6, §8, §9 | §6, §7, §§9–10, §11 |
| References, Birman–Hilden 1973 entry (line 837) | §§2, 6, 8 | §§2, 7, 10, 11 |
| References, Perron–Vannier entry (line 855) | §5 | §6 |

If the README's numbers follow the Bull. London Math. Soc. version (paywalled, not read here), name that version as the one cited instead.

## C01 — The presentation of `SMod(S_g)` is attributed to Margalit–Winarski §4, which does not record it

§3.2 (line 512) says "Birman–Hilden 1971, recorded in Margalit–Winarski, §4". That section (p. 7) only says that the genus-two presentation generalizes to one for `SMod(S_g)`, and gives none. Write "mentioned in Margalit–Winarski, §4", or cite Birman–Hilden 1971 alone.

## C02 — One relation in the §3.2 presentation is not stated: "lies in `⟨ι⟩`" does not say which element it equals

The text says the relator `(T_{c_0} ⋯ T_{c_{2g}})^{2g+2} = 1` lifts "as the statement that this element lies in `⟨ι⟩`" (lines 513–514). A presentation needs the relation itself, and it is `= 1`: the chain relation, since the two boundary curves of a regular neighbourhood of a chain of `2g + 1` curves bound discs in `S_g`. Evaluating for `g = 1`: `(T_a T_b T_a)⁴ = [[0, 1], [−1, 0]]⁴ = I`, while `ι = (T_a T_b T_a)² = −I`. For `g = 2` this is Margalit–Winarski's `(T_1 ⋯ T_5)⁶ = 1`. Write the relation as `= 1`.

## C03 — The Primer's Proposition 2.8 is listed "as cited by Winarski", but Winarski does not cite it

The References entry for Farb–Margalit lists Propositions 2.8 and 7.7 and Theorem 9.2 "as cited by Winarski". Winarski cites the Primer's Proposition 7.7, Theorem 9.2, Proposition 3.1, Theorem 7.1 and §§1.3, 7.2.2 and 11.3.3, but not Proposition 2.8. Attribute that locator to the Primer directly.

## C04 — The `Suggested.lean` docstring does not name every headline theorem it leaves unstated, or say what each lacks

The docstring names only the braid-group embeddings and the punctured case. It is silent on:
- the isomorphism of §3.2;
- the genus-two presentation and the injection `Mod(S_2) → Mod(S_{2,6})` of §3.3;
- Ghaswala–Winarski's classification of §§5.2–5.3.

For each, name it and say what is missing at the pins, for example a Dehn-twist carrier for topological surfaces, or the branched cover built from an admissible tuple.

## C05 — Two sentences of the pull request's description no longer match the head

1. The sentence that the four arXiv sources "were read and their locators checked" is contradicted by R08. Replace it with "were read; the Margalit–Winarski section numbers follow the numbering of arXiv v1" once R08 is fixed.
2. "The roadmap owns two inputs …" omits the third input the Scope section claims: the finite-area form of the trivial automorphism kernel (§0.4). Write "three inputs", adding "(§0.4, the finite-area trivial automorphism kernel)".

## Questions for the author

- §1.3 (lines 321–324) shows that the quotient `φ` preserves orientation because it "acts trivially on `H₂` of the compactification `X` …, onto which homotopic homeomorphisms of `X ∖ M` extend". The homeomorphisms extend to `X`, but a homotopy on the noncompact `X ∖ M` need not extend. How does the homotopy give the trivial action on `H₂(X)`? Or is orientation meant to be read from the peripheral classes (no `c_j` is conjugate to `c_j⁻¹`)? I could not tell which argument is intended.
- §3.3 says Lickorish's five standard curves in genus two "form a chain of five curves". GeometricTopology §1.7.2 names Lickorish's `3g − 1` circles without describing their configuration, and Margalit–Winarski use the Humphries generators. Which source shows the chain? I could not read Lickorish 1964.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 predicates | degree-3 simple fibre; `B = ∅`, degree 3 | exponents `2, 1`: not fully ramified ✓; `B = ∅`: simple and fully ramified both vacuous | false for `B = ∅` | R05 |
| 0.2 lifting | `z²`, `h = 2z`; shear on `(2x, y)` cover | `(√2 w)² = 2w²` ✓; `(0,1) ↦ (1,1)`, leaving `{a even}` ✓ | holds | none |
| 0.3 groups | identity cover; `(1,1,3)` in `ℤ/5`, swap points 1 and 3 | needs `ψ(1) = 3` and `ψ(1) = 1`: impossible, so LMod is proper ✓ | holds | none |
| 0.4 deck injective | torus `(2x,y)`, translation `(1/2,0)`; `ι` on `S_g` | `χ = 0`, isotopic to id (hypothesis needed) ✓; `ι` acts by `−1` on `H₁` ✓ | holds | none |
| 0.5 BH property | `T² → S²` with 4 branch points, translation `(1/2,0)` | `p_*` swaps `e0↔e1`, `e2↔e3`, no fixed point ✓; Lean form ⟺ Φ injective via `d⁻¹f` ✓ | holds | none |
| 1.1 unbranched | genus-3 double cover of genus 2; roots in cyclic group | `2·(−2) = −4 = 2 − 6` ✓; `am = bm ⇒ a = b` ✓; injectivity provider missing | unowned step | R03 |
| 1.2 curves fixed | `S_{0,3}`; `ι` on `S_2`; Klein four group | no essential curves, `Mod^±` finite ✓; Winarski Thm 4.3 with `k = 1` ✓ | holds | none |
| 1.3 Kerckhoff | `S_{0,3}`: `Mod^± = S_3 × ℤ/2` | six real Möbius maps commute with conjugation ✓; ACCL Theorem 1 = Kerckhoff Thm 5 ✓ | holds (proof step asked) | Q1, R03 |
| 2.1 IPP ⇒ BH | Winarski Props 4.1, 4.2 | forward direction proved there; kernel torsion-free ✓ | holds | none |
| 2.2 bigons, annuli | annulus with `r` branch points, restriction degree `d` | `χ = −dr + |p⁻¹(B∩A)| < 0` since `|p⁻¹(b)| < d` ✓; Lemma 4.4 has no NU hypothesis | Check 1 false | R06 |
| 2.3 Winarski (Lean, closed) | degree 1; torus regular cover; `(1,1,3)` cover | degree 1 forces `B = ∅` ✓; `χ = 0` excluded by `hχ` ✓; `χ = 10 − 12 = −2` ✓ | holds; punctured form absent | R04 |
| 2.4 symmetric section | hyperelliptic `S_2` | `R` = six Weierstrass points; `s : Mod(S_2) → Mod(S_{2,6})`; MW §4, last paragraph ✓ | holds | none |
| 2.5 failures | simple 3-fold cover over `2g+4` points | `χ = 6 − (2g+4) = 2 − 2g` ✓; Winarski Thm 1.3 hypotheses match §2.5 ✓ | §2.5 holds; summary overclaims | R05 |
| 3.1 lifting (Lean) | `z²`, `B = {0,1,∞}`, `g = 1 − z` | `f(0) = ±1` has exponent 1, but `g ∘ p` has exponent 2 at 0 | Lean false | R01 |
| 3.1 half twist | Joukowski at `|w| = r` | ellipse semi-axes `(r ± r⁻¹)/2`, not equal; `w ↦ −w` covers `z ↦ −z` ✓ | description false | R07 |
| 3.2 SMod(S_g) | `g = 1`: `T_a, T_b` matrices | `T_aT_bT_a = [[0,1],[−1,0]]`; square `−I` ✓; fourth power `I` | relation unclear | C02 |
| 3.3 genus two | abelianization | `t^30 = t^20 = 1 ⇒ ℤ/10` ✓; arXiv prints `|i−j| > 2` (misprint) | holds | none |
| 3.4 genus one, marked | `T² ∖ {x̂}` | `χ = −1` ✓; `x̂` is ramified over `∞ ∈ Q` | conflicts with Conventions | R02 |
| 4.1 `B_{2g+1}` | `L(Δ²)` | `(T_{c_0}⋯T_{c_{2g−1}})^{2g+1}`; squared, exponent `4g+2` = even-chain relation ✓ | holds; locator wrong | R08 |
| 4.2 `B_{2g+2}` | `g = 0`, annulus | `B_2 ≅ ℤ ≅ Mod(annulus)`; capped `χ = 0` excluded ✓ | holds | R08 |
| 4.3 `Mod(S_1^1) ≅ B_3` | `M = T_aT_b = [[0,1],[−1,1]]` | `M³ = −I` ✓; `T_aT_bT_a = S⁻¹`, Mathlib `S = [[0,−1],[1,0]]` ✓ | holds | R08 |
| 4.4 Magnus (Lean) | `n = 0, 1`; `(3,2)`; `ρ_2(σ_0)²`; `k = 1` | BraidGroup trivial ✓; `χ = 1 − (n−1)(k−1) = −1` ✓; `A_0² =` conj by `x_0x_1` ✓; `k = 1` excluded ✓ | holds; route gaps | R02, R03 |
| Lean `artinImage`/`ρ` | braid relations under reversal | relations palindromic, so `σ_i ↦ A_i` extends to a homomorphism; `hρ` not vacuous ✓ | holds | none |
| Lean symmetric isotopy | `g_t` must preserve `B` | full ramification makes `B` exactly the branch values ✓ | holds | none |
| 5.1 tuples | `(1,1,3)` in `ℤ/5` | `χ = 5·2 − 3·4 = −2`, genus 2 ✓; GW Lemma 2.1 ✓ | holds | none |
| 5.2 classification | `k = 2`, `(1,−1)` in `ℤ/n` | `n = 2`: case 1; `n ≥ 3`: case 2 ✓; GW Thm 1.1 ✓ | holds | none |
| 5.3 superelliptic | genus ≤ 1 iff `2n ≥ k(n−1)` with `n | k` | exactly `(2,2), (3,3), (2,4)` ✓; `(3,6)`: `χ = −6` ✓ | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | MordellLawrenceVenkatesh §§5.1, 5.9 | yes | yes | surfaces, Mod |
| Conventions | SurfaceBundlesAndMappingClassGroupsOfSpheres §§1.1, 1.3 | yes | yes | marked = punctured, half twists |
| Conventions | SurfaceGroupCharacterVarieties §2.1 | yes | yes | `Mod^±` |
| Conventions | GeometricTopology §§1.7.2, 4.2.8 | yes | yes | twist convention, Artin.A |
| 0.2 | MordellLawrenceVenkatesh §5.24 | yes | yes | includes branched covers |
| 0.3 | MappingClassGroupsAndCanonicalRepresentations §0.1 | yes | yes | finite generation |
| 0.4 | ComplexCurveModuli §0.4 | yes | yes | cusp metrics |
| 0.4 | TeichmullerGeometry §§0.5, 1.1 | yes | yes | closed case; finite area owned here |
| 0.4 | GeometricTopology §11.2.1 | yes | yes | smoothing |
| 0.5 Check | SurfaceBundlesAndMappingClassGroupsOfSpheres §3.4 | yes | yes | Klein four group |
| 1.1 | MappingClassGroupsAndCanonicalRepresentations §0.2 | yes | no | image only, no injectivity (R03) |
| 1.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §3.3 | yes | yes | genus zero only |
| 1.1 | FreeGroupsAndLimitGroups §§1.4, 6.2, 6.3 | yes | yes | item (4) torsion-free |
| 1.1 | ComplexCurveModuli §0.4 | yes | yes | |
| 1.2 | GeometricTopology §§9.3, 1.7.2 | yes | yes | items 1–3, 7 |
| 1.2 | TeichmullerGeometry §5.5 | yes | yes | closed; marked owned here |
| 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §1.4 | yes | yes | `Mod(S_{0,3})` |
| 1.3 | TeichmullerGeometry §8.2 | yes | yes | closed case |
| 1.3 | ComplexCurveModuli §0.4 | yes | yes | |
| 1.3 | MappingClassGroupsAndCanonicalRepresentations §0.2 | yes | no | injectivity (R03) |
| 2.2 | GeometricTopology §9.3 | yes | yes | bigon criterion, item 7 |
| 2.2, 3.1, 5.3 | TeichmullerGeometry §0.0g | yes | yes | Riemann–Hurwitz |
| 2.4 Check | MordellLawrenceVenkatesh §5.21 | yes | yes | |
| 2.5 | MordellLawrenceVenkatesh §§5.11, 5.25 | yes | yes | |
| 3.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §1.3 | yes | yes | |
| 3.1 | GeometricTopology §1.7.2 | yes | yes | |
| 3.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2 | yes | yes | Magnus presentation |
| 3.3 | GeometricTopology §1.7.2 | yes | partly | chain configuration not stated (Q2) |
| 3.3 | TeichmullerGeometry §8.5 | yes | yes | |
| 3.4, 4.3 | MappingClassGroupsAndCanonicalRepresentations §0.4 | yes | yes | `SL₂(ℤ)` is in a Check |
| 3.4 | SurfaceBundlesAndMappingClassGroupsOfSpheres §§3.2, 3.4 | yes | yes | |
| 4.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §§2.3, 3.2 | yes | yes | |
| 4.1 | MordellLawrenceVenkatesh §§5.21, 5.25 | yes | yes | |
| 4.1, 4.2 | MappingClassGroupsAndCanonicalRepresentations §0.4 | yes | yes | infinite-order boundary twists |
| 4.4 | GeometricTopology §4.2.8 | yes | yes | Artin.A, fixes `∂` |
| 4.4 | SurfaceBundlesAndMappingClassGroupsOfSpheres §§2.2, 2.4, 3.2 | yes | yes | twist acts by conjugation by `∂` |
| 4.4 | MappingClassGroupsAndCanonicalRepresentations §0.2 | yes | no | injectivity (R03) |
| 5.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §1.1 | yes | yes | realization of permutations |

Downstream use: Winarski's theorem with punctures (summary headline 1, §2.3), 7 clauses: cover data → `TauCeti.IsBranchedCover` (only with `B ∪ Q`, R02); full ramification → §0.1 and `IsFullyRamified`; `χ(S°)` → `TauCeti.eulerChar` minus `|p⁻¹Q|`; mapping class groups → `TauCeti.ambientIsotopicToIdSubgroup`, `TauCeti.restrictComplHomeomorph`; the property → §0.5 and `HasBirmanHildenProperty` (closed only, R04); finite order → §1.2; realization → §1.3, whose Dehn–Nielsen–Baer injectivity has no provider (R03), and lifts → §§1.4, 0.4.

Downstream use: `SMod(S_g^1) ≅ B_{2g+1}` (§4.1), 6 clauses: `B_n` → `TauCeti.BraidGroup`; Artin's theorem → SurfaceBundlesAndMappingClassGroupsOfSpheres §2.3; boundary-fixed `Mod` → MordellLawrenceVenkatesh §5.9 (no Lean carrier); lifting → §§3.1, 0.2; capping → SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2; the capped cover's property → §2.3, which needs a ramified puncture (R02), and the boundary twist's order → MappingClassGroupsAndCanonicalRepresentations §0.4.

Downstream use: Magnus' question (§4.4, `eq_one_of_artin_action_quotient_trivial`), 7 clauses: `B_n` → `TauCeti.BraidGroup`; `ρ_n` → GeometricTopology §4.2.8 and `artinImage`; `F_{n,k}` → `powerNormalClosure`; the cyclic cover → §4.4 (ramified over `∞`, R02); trivial action ⇒ isotopic to the identity → no provider (R03); the property for `S°` → §2.3 with punctures (absent from Lean, R04); trivial centre → Mathlib `Monoid.CoprodI` and SurfaceBundlesAndMappingClassGroupsOfSpheres §2.2.

- Source locators checked against the text: 52 locators in the README (Margalit–Winarski 23, Winarski 16, Ghaswala–Winarski 6, Aramayona–Leininger–Souto 3, Afton–Calegari–Chen–Lyman 2, Farb–Margalit 2); every one in the sampled targets was opened. Margalit–Winarski numbering is wrong from §5 on (R08); all others agree.
- Library declarations opened at the pins: `TauCeti.IsBranchedCover` (`TauCeti/Geometry/Manifold/BranchedCover.lean`), `TauCeti.homeomorphPreservingSet`, `TauCeti.restrictComplHomeomorph`, `TauCeti.AmbientIsotopy`, `TauCeti.ambientIsotopicToIdSubgroup`, `TauCeti.restrictComplAmbientMappingClassEquiv`, `TauCeti.PuncturedSurface`, `TauCeti.BraidGroup.sigma`, `strand`, `strandSucc`, `TauCeti.IsLocalPowerAt.unique`, `Homeomorph.alexanderIsotopyClosedBall`, Mathlib `SpecialLinearGroup.SL2Z_generators`, `ModularGroup.S`, `ModularGroup.T`, `IsCoveringMap.liftHomotopy`, `IsCoveringMap.existsUnique_continuousMap_lifts_of_range_le`. No Artin action on free groups exists at the pin.
- Cross-roadmap citations resolved: 38 rows above, against main; three fail (R03).
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else. `#check @name` on the definitions shows the expected binders: `IsFullyRamified` needs no topology, so the binders it lacks are not a loss. Two scratch statements elaborated: the punctured Winarski statement (R04) and the lifting statement with full ramification (R01).
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
Overlap check: read TeichmullerGeometry, MappingClassGroupsAndCanonicalRepresentations, SurfaceGroupCharacterVarieties and SurfaceBundlesAndMappingClassGroupsOfSpheres (main and open heads), SeifertFiberedSpaces and GroupActionsOnRiemannSurfaces. Shared objects and their owners: Nielsen realization, the Alexander method and the trivial automorphism kernel are owned by TeichmullerGeometry §§8.2, 5.5 and 0.5 for closed surfaces and here for marked or finite-area ones; braid groups and `Mod(S_{0,n})` are owned by SurfaceBundlesAndMappingClassGroupsOfSpheres; the punctured Dehn–Nielsen–Baer injectivity has no owner (R03). No other roadmap owns Birman–Hilden lifting, `SMod` or `LMod`.

Source independence: 12 passages compared with 5 sources, none shared beyond formulas and definitions that can be written only one way; largest share MargalitWinarski, 23 of 52 locators; contents compared with MargalitWinarski (§§2–11): independent. The roadmap puts the proofs (Layers 1–2) before the applications, MW puts them after, and Layer 1 has no MW counterpart. The order of Layers 3–4 after Layer 2 is forced by the *Needs:* lines of §3.2 and §4.1, which cite §2.3.

Research link: Layers 2–4 are the Birman–Hilden theorem and its braid-group embeddings, which Bigelow–Budney and Korkmaz use for the linearity of `Mod(S_2)` and Brendle–Margalit–Putman (2015) for the hyperelliptic Torelli group; Layer 5 is Ghaswala–Winarski's correction of Birman–Hilden 1973, Theorem 5 (rests on MargalitWinarski §§5–6, 11, read).

Scope: mainstream mathematics — headline targets in Margalit–Winarski, Bull. London Math. Soc. (DOI 10.1112/blms.12456, from the arXiv record); Aramayona–Leininger–Souto, Geom. Topol. 13 (2009); Ghaswala–Winarski, Michigan Math. J. 66 (2017) (journal references on arXiv records); Winarski's Geom. Dedicata venue not verified. No author matches kim-em.

## Not verifiable

- Birman–Hilden 1971 and 1973, Maclachlan–Harvey 1975, Perron–Vannier 1992 and Kerckhoff 1983: not openly available. The README cites them through texts that were read (Margalit–Winarski, Afton–Calegari–Chen–Lyman).
- Farb–Margalit, *Primer* (Propositions 2.8 and 7.7, Theorems 8.8 and 9.2): book, no open copy.
- Margalit–Winarski, published Bull. London Math. Soc. version: the publisher's page refused access (HTTP 403). Whether its numbering matches the README's (R08) is unknown.
- Winarski, published Geom. Dedicata version: only arXiv v1 was read.
- Lickorish 1964: not read (Q2).

Automatic checks set aside as false positives: the TeX-syntax scanner flagged `T_{c_{2g}}` and `H_0, …, H_{2g}` on README lines 506–507. They lie inside a code span that opens on line 506 and continues across the line break, which CommonMark renders as one code span.

## Source issues

- **Misprint** in MargalitWinarski at §4, the genus-two presentation, printed p. 6: the source says the commutation relations `[T_i, T_j] = 1` hold for `|i − j| > 2`; it should be `|i − j| ≥ 2`, the braid relations of `B_6` (as printed, the relations for `|i − j| = 2` are missing); affects nothing (the README states `≥ 2`).

## For the human reviewers

- none
