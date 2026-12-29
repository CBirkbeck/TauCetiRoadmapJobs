# Review of SchemeAndStackFoundations (pull request #9835 at 37595dd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `8c4420f`. The change adds §3.9 (EGA IV₄, Corollaire 21.4.13, with its case of a smooth family over a regular base) at the end of Layer 3, one sentence to the downstream consumers and one entry to the references. I read all eight EGA locators at the text, recomputed the special case and the three Checks, opened the cited Tau Ceti declarations at the pin, read both consumers' uses, and reran the dependency check, the section check and the elaboration. The two findings of the previous review are repaired and no finding remains: accepted, with one small correction (the non-example Check needs a proper model) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The non-example Check of §3.9 needs a proper model: for an affine curve the class `O(C₁)` can be trivial although the two components meet

The Check (line 7461) speaks of "a regular model `X` of a curve" and argues by the degree of `O(C₁)` on `C₂`, which exists only when `C₂` is proper. Layer 3's conventions make properness a hypothesis written where used, and the README writes "smooth proper model" and "regular projective model" elsewhere, so a reader may take the Check to cover models that are not proper. It then fails.

Let `R` be a discrete valuation ring with uniformiser `π`, and `X̄` the blow-up of `ℙ¹_R` (coordinate `x`) at the point `x = π = 0`, with exceptional curve `E` and strict transform `C₁` of the special fibre; `C₁` and `E` meet in one point `p`, the point `x/π = ∞` of `E`. One has `div(π) = C₁ + E` and `div(x) = H₀ + E − H_∞`, where `H₀`, `H_∞` are the strict transforms of `x = 0` and `x = ∞`; `H₀` meets `E` at `x/π = 0` and `H_∞` does not meet `E`, so neither contains `p`. On `X = X̄ ∖ (H₀ ∪ H_∞)`, which is regular, flat and of finite type over `R` with generic fibre the curve `𝔾_m`, the special fibre still has two components meeting at `p`, and `C₁ = div(π/x)` is principal: `O(C₁)` is trivial, hence pulled back from `Spec R`.

"For a proper regular model `X` of a curve" makes the Check true as written: `O(C₁)|_{C₂}` is then the invertible sheaf of the nonzero effective divisor `C₁ ∩ C₂` on the proper curve `C₂`, of positive degree.

## N01 — Four other open pull requests add a §3.9 to Layer 3; the second to merge renumbers its addition and its citations

#8224, #8268, #8864 and #9800 each add a §3.9 on another subject. The description now states the order (this pull request merges after all four and takes the new number) and lists the citations that follow it, so nothing more is asked here.

## Previous findings

The previous review read `ec8eeec`.

- R01 (the route's divisors on a scheme that need not be integral, and their flat pull-back, had no provider): repaired. The route now opens "The divisors here are those of a locally Noetherian scheme, which need not be integral or reduced", gives Définition 21.1.2, Propositions 21.2.11, 21.4.5 (i), 21.4.8 and Définition 21.4.2 with pages, and says "this divisor theory and its flat inverse image are part of this section"; the integral case is tied to §3.4's Cartier divisors.
- R02 (the non-example Check false when the two components are disjoint): repaired. The Check now reads "two components `C₁`, `C₂` that meet". What remains is C01 above.
- C01 (EGA IV₄ absent from the references; the statements are in the closing errata): repaired by the new reference entry, which names "*Errata et addenda, liste 3*, pp. 358–361".
- C02 (four other pull requests add a §3.9): repaired in the description (N01 above).
- N01 (consumers not named): repaired by the sentence at line 10403.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.9, main statement | `f = 𝟙_Y`; `Y = Spec` of a field | `X_η = Spec κ(η)`, `Pic = 0`, `L = 𝟙^*L`; `X = X_η`, `L ≅ O = f^*O` | holds | none |
| §3.9, main statement | DVR `R`, `X = Spec R ⊔ Spec K[ε]/(ε²)` | hypotheses hold (closed fibre `Spec k`); `X` non-reduced; `Pic X = 0` | holds; route covers it by EGA divisors | none |
| hypotheses against EGA | 21.4.9, 21.4.11, 21.4.13 | locally Noetherian, faithfully flat, quasi-compact or open; `Y` normal; fibres over `dim O_(Y,y) = 1` integral; trivial over maximal points | identical | none |
| special case, kernel `π^*Pic(S)` | `ℙ¹_k × 𝔸¹`; `𝔾_m` over a DVR; `S` a field | `Pic X = ℤ = π^*Pic S`, `Pic X_η = 0`; `Pic R[t,t⁻¹] = 0`; kernel `0 = π^*0` | holds | none |
| special case, reduction | smooth, geometrically integral fibres, finite type | flat, surjective, quasi-compact; `S` regular ⇒ normal; `Pic κ(η) = 0` | main statement applies | none |
| route: "`X` and `Y` integral, as in the special case" | `X` smooth over regular integral `S` | `X` regular; generic points lie over `η`; `X_η` integral ⇒ one generic point; `X` integral | true | none |
| route: divisors (21.1.2, 21.2.11, 21.4.2, 21.4.5 (i), 21.4.8) | integral `X` | `M_X^*` = nonzero rational functions; EGA divisor = Tau Ceti Cartier divisor (`𝒦_X^×/𝒪_X^×`) | agrees with §3.4 | none |
| route: section with `D′ = 0` over generic points | `U = Spec A → Spec B`, `B` a domain | `A ⊗_B Frac B` is a localisation of `A` at regular elements, inside `Q(A)`; trivialisation is a regular meromorphic section | true | none |
| route: codimension-one step | `ℤ_(p) → ℤ_(p)[x]_(p)` | `dim = 1`, maximal ideal `(p)`: DVR, `p` uniformiser | holds | none |
| route: Tau Ceti input | `pullback_genericFiberι_eq_one_iff` | DVR; `X` integral, Noetherian, factorial stalks, generic point off the special fibre; kernel = products of component classes | description accurate | none |
| Check 1 | `f = 𝟙` | fibres over codimension-one points are `Spec κ(y)`; `N = L` | true | none |
| Check 2 | blow-up of `ℙ¹_R` at `x = π = 0`, minus `H₀ ∪ H_∞` | `C₁ = div(π/x)`, `O(C₁)` trivial, `C₁ ∩ E = {p}`; proper case: `deg O(C₁)|_{C₂} = C₁·C₂ ≥ 1` | true for proper models only | C01 |
| Check 3 | `ℙ¹_k × 𝔾_a`, zero section `σ` | `σ^*π^*O(1) = O(1) ≠ 0`; trivial on `𝔸¹_{k(t)}` | true | none |
| consumers line (10403) | NeronModelsAndHeightsPartII §3.4; HeightsRationalPointsAndObstructions §1.20 | both cite §3.9 for `G ×_X J`, `N⁰ ×_X M⁰` over a regular curve; fibres smooth connected groups | true | none |
| reference entry (11112) | Numdam item, pages | scan is Publ. Math. IHÉS 32 (1967); 21.4.9 p. 358, 21.4.11 p. 360, 21.4.13 p. 361 in errata list 3 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | §3.4 (own) | yes | yes: Cartier divisors and line-bundle classes on integral schemes, Weil comparison | no other roadmap is cited |
| 3.9 | Tau Ceti `LineBundleClass` | yes (`TauCeti/AlgebraicGeometry/LineBundle/Class.lean`) | yes | |
| 3.9 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` | yes (`TauCeti/AlgebraicGeometry/SpecialFiber/Picard.lean`) | yes, for the case the route names | |

Downstream use: HeightsRationalPointsAndObstructions §1.20 and NeronModelsAndHeightsPartII §3.4, "a class on `N⁰ ×_X M⁰` trivial on the generic fibre is pulled back from `X`", 5 clauses: `X` Noetherian, regular, integral → the consumers' smooth projective curve; smooth, separated, of finite type → identity components of Néron models (consumers); geometrically integral fibres → smooth connected groups (consumers); trivial on `X_η` → the consumers' normalisation; `L ≅ π^*N` → §3.9's special case.

- Source locators: 8 of 8 in the change read in `ega-iv-4`: line 10502 (Définition 21.1.2, p. 255), line 10762 (Proposition 21.2.11, p. 262), line 10906 (Définition 21.4.2, p. 265), line 10940 (Proposition 21.4.5, p. 266), line 10969 (Proposition 21.4.8, p. 267), line 14692 (Proposition 21.4.9, p. 358), line 14771 (Corollaire 21.4.11, p. 360), line 14791 (Corollaire 21.4.13, p. 361); pages read from the printed feet. The five route locators are the ones the previous review asked for.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff`, `LineBundleClass`, `Scheme.CartierDivisor` (under `[IsIntegral X]`); no Cartier divisor or meromorphic function under `Mathlib/AlgebraicGeometry`.
- Duplication by object: no roadmap on `main` or at an open head states Corollaire 21.4.13 or divisors of non-integral locally Noetherian schemes. HeightsRationalPointsAndObstructions §0.27a (on `main`) states the abelian-scheme case with its rigidified uniqueness, a more special statement that does not cover the non-proper groups the consumers use; AlgebraicModuliForArithmeticGeometryPartII §5.7 (relatively nef classes) and Modality (open, products with `𝔸ⁿ`) are other statements.
- Seeded sample: of the 15 sampled targets only §3.4 touches the change (cited by §3.9); read, unchanged by it. Record: 53 insertions, 0 deletions; no layer, item or old line changed; `Suggested.lean` untouched; the added lines hold no HTML, hidden text, record line or gap wording.
- Automatic checks, rerun: `depcheck: 168 roadmaps, 1180 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26`. `lake env lean` on `Suggested.lean`: exit 0, 66 warnings, all `declaration uses sorry`. No change outside the folders the pull request owns.
- Pull request's text: the description names the §3.9 addition, the two added list lines and the renumbering order; no sentence contradicts the head.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the list by results is empty); nothing shared: §3.9's object is owned here. The id §3.9 is also added by #8224, #8268, #8864 and #9800 (N01).

Source independence: 6 passages compared with 1 source (EGA IV₄), changed passages only, none shared: the statement against Corollaire 21.4.13, the divisor paragraph against 21.1.2 and 21.4.2–21.4.8, the section step against the proof of 21.4.13, the codimension-one step against the proof of 21.4.11, the gluing step against 21.4.9, the reference entry against the errata heading; largest share EGA IV₄, 8 of 8 locators of the change; arrangement not compared (no layer added, removed or reordered).

Research link: §3.9 is Raynaud's criterion for descending divisors and line bundles along faithfully flat families (Grothendieck, EGA IV₄, 1967, Proposition 21.4.9 and Corollaire 21.4.13); NeronModelsAndHeightsPartII §3.4 and HeightsRationalPointsAndObstructions §1.20 use its regular case for the unique extension of the Poincaré class on Néron models, towards heights and Birch–Swinnerton-Dyer over function fields. Rests on EGA IV₄ and the consumers' READMEs.

Scope: mainstream mathematics — §3.9 is EGA IV₄, Corollaire 21.4.13 with Proposition 21.4.9 (A. Grothendieck, Publ. Math. IHÉS 32, 1967, pp. 358–361, credited there to Raynaud); venue verified from the cover page of the Numdam scan; no statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Error** in ega-iv-4 at Corollaire 21.4.13, proof, p. 361: the source says that, for `Y` affine and integral, the generic fibre is integral, so `X` has one associated point; it should be that only fibres in codimension one are integral, the associated points all lie over the generic point, and the trivialisation there gives the regular meromorphic section; affects the proof.

## For the human reviewers

- none
