# Review of SchemeAndStackFoundations (pull request #9835 at ec8eeec)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `8c4420f`. The change adds §3.9 at the end of Layer 3: EGA IV₄'s Corollaire 21.4.13, with a special case for smooth families over a regular base. I read its three EGA locators (all correct), recomputed the special case and the three Checks, opened the cited Tau Ceti declarations at the pin, and reran the dependency check, the section check and the elaboration. Two findings: the route proves the general statement with divisors on a scheme that need not be integral, and with their pull-back along a flat morphism, and nothing it cites provides either; and the non-example Check is false for a curve that is not geometrically connected, because the two special components can then be disjoint. There are also two small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — The route of §3.9 rests on divisors of a scheme that need not be integral and on their pull-back along a flat morphism, and nothing it cites provides them

An implementer who starts §3.9 from its *Needs:* line will not find the objects its route uses. The statement admits any locally Noetherian `X` faithfully flat over `Y`, so `X` need not be integral or even reduced. Over a discrete valuation ring `R` with fraction field `K`, `X = Spec R ⊔ Spec K[ε]/(ε²)` meets every hypothesis. The route (from line 7434) proves the statement with four inputs: a regular meromorphic section of `L` on `X`; its divisor `D′`; the pull-back `f^*D` of divisors along the flat `f`; and the injectivity of that pull-back for faithfully flat `f`, which the gluing step of Proposition 21.4.9 uses (EGA IV₄ 21.4.8).

The *Needs:* line cites §3.4 and two Tau Ceti names, and none of them provides these inputs:
- §3.4 compares Cartier divisors with line-bundle classes only "For integral `X`" (line 7165).
- Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor` is declared under `[IsIntegral X]` (`TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean`) and has no pull-back along flat morphisms.
- `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` (`TauCeti/AlgebraicGeometry/SpecialFiber/Picard.lean`) assumes `X` Noetherian and integral with factorial stalks, over a discrete valuation ring.

Mathlib at the pin has no Cartier divisor on a scheme. No roadmap on `main` or at an open head states divisors of a locally Noetherian scheme or their flat pull-back. For a regular `X` (the case that NeronModelsAndHeightsPartII §3.4 (2) and HeightsRationalPointsAndObstructions §1.20 use), §3.4 and the Tau Ceti declaration are enough, working with Weil divisors on the integral regular `X`. The general statement does not reduce to that case.

One sentence in the route would make this divisor theory part of §3.9's own work, with its locators:
- for a locally Noetherian scheme, the group of divisors as global sections of regular meromorphic functions modulo units, in bijection with classes of pairs `(L, s)` of an invertible module and a regular meromorphic section (EGA IV₄, Définition 21.1.2, p. 255, and Proposition 21.2.11, p. 262);
- the inverse image of divisors along a flat morphism (Définition 21.4.2 and Proposition 21.4.5 (i), pp. 265–266), injective when the morphism is faithfully flat (Proposition 21.4.8, p. 267).

A clause saying that the regular case needs only §3.4 and the Tau Ceti declaration would keep the consumers' path visible.

## R02 (P2) — The non-example Check of §3.9 assumes that the two components of the special fibre meet; for a curve that is not geometrically connected they need not, and `O(C₁)` is then trivial

As written, the Check's conclusion is false for some models it covers. Layer 3's conventions define a curve as integral, separated, of finite type and of dimension one, and require geometric connectedness only where a statement writes it; this Check does not write it, yet it gives the reason "since its degree on `C₂` is `C₁·C₂ > 0`" (lines 7451–7454).

A counterexample: take `R = ℤ_(5)` and `X = ℙ¹` over `ℤ_(5)[i]`, viewed over `R`.
- `X` is regular, integral, projective and flat over `R`, and its generic fibre `ℙ¹_{ℚ(i)}` is a curve over `ℚ`.
- Since `5 = (2 + i)(2 − i)`, the special fibre is `ℙ¹_{𝔽₅} ⊔ ℙ¹_{𝔽₅}`.
- Its component `C₁` is `div(2 + i)`, because `2 + i` is a uniformiser at `(2 + i)` and a unit at `(2 − i)`.
- So `O(C₁) ≅ O_X` is pulled back from `Spec R`, and `C₁·C₂ = 0`.

The Check becomes true with "of a geometrically connected curve" (the special fibre is then connected by Zariski's connectedness theorem, so the two components meet) or with "two components `C₁`, `C₂` that meet".

## C01 — §3.9 cites EGA IV₄, which `## References` does not list, and its three statements are in the volume's closing errata and addenda rather than in §21.4

A reader who looks for Corollaire 21.4.13 in §21.4 itself (from p. 265 of Publ. Math. IHÉS 32) will not find it. Proposition 21.4.9 and the statements 21.4.10–21.4.13 after it are additions to §21.4, printed in "Errata et addenda, liste 3" at the end of the volume, pp. 358–361. The README's page numbers point there and are correct. `## References` lists EGA I and EGA IV₃ but not EGA IV₄. Would add an entry such as "EGA IV₄: A. Grothendieck (with J. Dieudonné), *EGA IV, quatrième partie*, Publ. Math. IHÉS 32 (1967), https://www.numdam.org/item/PMIHES_1967__32__5_0/; Proposition 21.4.9 and Corollaires 21.4.11 and 21.4.13 are in the closing Errata et addenda, liste 3, pp. 358–361, for §3.9."

## C02 — Four other open pull requests add a §3.9 to Layer 3, each on another subject; the second to merge renumbers its addition and its citations

TwistedBundlesAndHermitianPencilsPartIV (#8224), TwistedBundlesAndHermitianPencilsPartV (#8268), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864) and AbelianDualityOnToriPartII (#9800) each add a §3.9 to the same layer. The description's shared-folder order merges this pull request after all four, so this §3.9 is the one that takes a new number. NeronModelsAndHeightsPartII's eight citations of SchemeAndStackFoundations §3.9 (lines 121, 737, 781, 888, 902, 919, 998 and 1061 of its README) must follow it. HeightsRationalPointsAndObstructions §1.20 cites the section by its title and needs no change. A sentence in the description would say so.

## N01 — `## Downstream consumers` does not name the two roadmaps that use §3.9

A sentence such as "NeronModelsAndHeightsPartII §3.4 and HeightsRationalPointsAndObstructions §1.20 use §3.9 for line bundles on smooth group schemes over a regular base" would record them.

## Previous findings

The previous review of this folder read pull request #9800 at `a882d7d`. Its §3.9 (completed cohomology with supports and residue duality on an affine curve) is not in this head, so none of that review's remarks (C01, C02, N01, N02) applies to this change.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.9, main statement (21.4.13) | `f = 𝟙_Y`, `Y` normal | `X_η = Spec κ(η)`, `Pic = 0` there; `L ≅ 𝟙^*L` | holds | none |
| §3.9, main statement | DVR `R`, `X = Spec R ⊔ Spec K[ε]/(ε²)` | every hypothesis holds; `X` non-reduced; `Pic X = 0`, conclusion holds; route needs divisors on non-integral `X` | holds; route inputs unowned | R01 |
| §3.9, integrality needed | regular model, special fibre `C₁ + C₂` meeting | `deg O(C₁)|_{C₂} = C₁·C₂ ≥ 1`; trivial on `X_η`; not `f^*N` | hypothesis necessary | none |
| hypotheses against EGA | 21.4.9, 21.4.11, 21.4.13 | locally Noetherian, faithfully flat, quasi-compact or open; `Y` normal; fibres over `dim O_{Y,y} = 1` integral | identical | none |
| special case (kernel `π^* Pic S`) | `ℙ¹_k × 𝔸¹ → ℙ¹_k`; `𝔾_{m,R} → Spec R`; `S` a field | `Pic X = ℤ = π^*Pic S`, `Pic X_η = 0`; `Pic R[t, t⁻¹] = 0`; `X = X_η`, kernel `0` | holds | none |
| special case, reduction | smooth, geometrically integral fibres | flat; surjective (integral fibres nonempty); finite type ⇒ quasi-compact; regular ⇒ normal | main statement applies | none |
| route, codimension-one step | `ℤ_(p) → ℤ_(p)[x]_(p)` | `dim O_{X,x} = 1 + 0`; `m_x = p·O_{X,x}`: DVR, `p` uniformiser | holds | none |
| route, Tau Ceti input | `pullback_genericFiberι_eq_one_iff` at the pin | DVR `R`; `X` integral, Noetherian, factorial stalks, generic point off the special fibre; kernel generated by component classes | description accurate; integral case only | R01 |
| Check 1 | `f = 𝟙` | `N = L` | true | none |
| Check 2 | `ℙ¹` over `ℤ_(5)[i]`, over `ℤ_(5)` | special fibre `ℙ¹_{𝔽₅} ⊔ ℙ¹_{𝔽₅}`; `C₁ = div(2 + i)`; `O(C₁) ≅ O`; `C₁·C₂ = 0` | false as stated | R02 |
| Check 3 | `ℙ¹_k × 𝔾_a`, zero section `σ` | `σ^*π^*O(1) = O(1) ≠ 0`; `π^*O(1)` trivial on `𝔸¹_{k(t)}` | true | none |
| placement and id | Layer 3 at the merge base | last unit §3.8, then `### Examples`; 37 insertions, 0 deletions | by the rule | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | §3.4 (own) | yes | partly: the Cartier–Weil comparison for integral `X` only | R01 |
| 3.9 | Tau Ceti `LineBundleClass` | yes (pin) | yes: `Pic` of a scheme | |
| 3.9 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` | yes (`TauCeti/AlgebraicGeometry/SpecialFiber/Picard.lean`) | only for `X` Noetherian, integral, factorial stalks, over a DVR | R01 |

Downstream use: NeronModelsAndHeightsPartII §3.4 step (2), "a class on `G ×_X J` trivial on the generic fibre is pulled back from `X`", 5 clauses: `X` Noetherian, regular, integral → the consumer's base curve; `G ×_X J → X` smooth, separated, of finite type → the consumer's step (1); geometrically integral fibres → smooth connected group fibres (consumer); trivial on `X_η` → the consumer's normalisation; `L ≅ π^*N` → §3.9's special case (for regular `X`: §3.4 with the Tau Ceti declaration).

- Source locators: 3 of 3 in the change checked against EGA4-4 (Numdam scan of Publ. Math. IHÉS 32): line 14692 (Proposition 21.4.9, printed p. 358), line 14771 (Corollaire 21.4.11, p. 360), line 14791 (Corollaire 21.4.13, p. 361), all in the closing errata list 3. The repair's locators: line 10502 (Définition 21.1.2, p. 255), line 10762 (Proposition 21.2.11, p. 262), lines 10906, 10940 and 10969 (21.4.2, 21.4.5 and 21.4.8, pp. 265–267).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` (`TauCeti/AlgebraicGeometry/SpecialFiber/Picard.lean`); `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor` (`TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean`, under `[IsIntegral X]`); no Cartier divisor or meromorphic function anywhere under `Mathlib/AlgebraicGeometry`.
- Duplication by object: no roadmap on `main` or at an open head states 21.4.13 or the kernel of `Pic X → Pic X_η` for flat families. Three related texts state other results: AlgebraicModuliForArithmeticGeometryPartII §5.7 (vertical numerical descent of ℚ-divisors) and the §3.9 that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds here (surjectivity of `Pic` along flat monomorphisms) are other statements; Modality (open) proves the case `Z ×_K Y → Y` inside its Sumihiro section.
- Seeded sample: none of the 15 sampled targets lies in the change or is affected by it; §3.4, which §3.9 cites, was read instead.
- Record: no layer, item or old line is removed or changed, and no fingerprint changes. `Suggested.lean` is untouched; Layer 3's other non-headline sections carry no declaration either. The added lines hold no hidden text, HTML or record line.
- Automatic checks, rerun: `depcheck: 167 roadmaps, 1163 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26`; `signs: 0 problem(s)`. `lake env lean` on `Suggested.lean`: exit 0, 66 warnings, all `declaration uses sorry`.
- Consumers: NeronModelsAndHeightsPartII §3.4 (2) and HeightsRationalPointsAndObstructions §1.20 use only the regular special case.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the list by results is empty); none states §3.9's object, whose owner is this roadmap. The id §3.9 is also added by #8224, #8268, #8864 and #9800, on other subjects (C02).

Source independence: 4 passages compared with 1 source (EGA IV₄, 21.4.9–21.4.13), changed passages only, none shared: the statement against Corollaire 21.4.13, the first route sentence against its proof, the codimension-one step against the proof of Corollaire 21.4.11, and the gluing step against Proposition 21.4.9; the Checks have no counterpart in the source. Largest share: EGA IV₄, 3 of 3 locators of the change. Arrangement not compared: no layer added, removed or reordered.

Research link: §3.9 is Raynaud's criterion for descending divisors and line bundles along faithfully flat families (Grothendieck, EGA IV₄, 1967, Proposition 21.4.9 and Corollaire 21.4.13); NeronModelsAndHeightsPartII §3.4 and HeightsRationalPointsAndObstructions §1.20 use its regular case for the unique extension of the Poincaré class on Néron models, towards heights and Birch–Swinnerton-Dyer over function fields. Rests on EGA IV₄ and the consumers' READMEs.

Scope: mainstream mathematics — §3.9 is EGA IV₄, Corollaire 21.4.13 with Proposition 21.4.9 (A. Grothendieck, Publ. Math. IHÉS 32, 1967, pp. 358–361, credited there to Raynaud); venue verified from the cover page of the Numdam scan; no statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Error** in EGA4-4 at Corollaire 21.4.13, proof, p. 361: the source says that, for `Y` affine and integral, `X_η` is integral and `Ass(O_X)` is one point; the hypotheses make only codimension-one fibres integral (`Spec R ⊔ Spec K` over a DVR fails this); it should be: all associated points lie over `η`, and the trivialisation of `L` on `X_η` gives local regular meromorphic sections agreeing at them, which glue; affects the proof.

## For the human reviewers

- none
