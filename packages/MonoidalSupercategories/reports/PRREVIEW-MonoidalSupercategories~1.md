# Review of MonoidalSupercategories (pull request #9332 at 8574235)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons: the folder has no `Suggested.lean`, and one sentence of Layer 0 on the symmetric superalgebra is false over a base such as `ℤ`. The three departures from Brundan–Ellis's printed signs and the claim that 2-natural transformations do not form a 2-category were recomputed and are correct, and all seven Checks hold. There are seven small corrections and two format notes, none blocking. Two points are left for a human: the licence and permission for the cited Lean repository, and that the roadmap departs from a refereed text where no published erratum was found.

## R01 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and no statement of which headline theorems cannot be stated yet.

A reader cannot tell which of the headline theorems (the envelope adjunction, the equivalence of `Π`-supercategories with `Π`-categories, the monoidal and 2-categorical versions, the Grothendieck ring over `ℤ_π[q, q⁻¹]`) the finished work is tested against, nor which carriers are missing from the libraries. The folder `TauCetiRoadmap/MonoidalSupercategories/` holds `README.md` and `metadata.toml` only. At the pins, Mathlib has the Koszul-signed product (`GradedTensorProduct.tmul_coe_mul_coe_tmul`, in `Mathlib/LinearAlgebra/TensorProduct/Graded/Internal.lean`) but neither Mathlib nor Tau Ceti has a supercategory, a category of superspaces with its signed braiding, or a `Π`-envelope; a search of both for these objects found only unrelated files.

The smallest repair is to add `Suggested.lean` in the usual form: a module docstring that lists the headline theorems and says, for each one that is not statable at the pins, which carrier is missing, and the statements (with `sorry`) of whatever becomes statable with a few simple definitions on Mathlib's `ZMod 2`-graded modules. A file whose docstring explains that nothing is statable yet is acceptable if that is the case.

## R02 (P2) — "Away from characteristic two the squares follow from the commutators" is false over `ℤ`, which the Conventions allow as base.

An implementer who defines the symmetric superalgebra by the Koszul commutators alone whenever `2 ≠ 0` in `k` gets the wrong algebra. In the symmetric-superalgebra item of Layer 0 (line 101), take `k = ℤ` and `V = ℤx` with `x` odd: the tensor algebra is `ℤ[x]`, the only Koszul commutator is `x ⊗ x + x ⊗ x = 2x²`, and the quotient `ℤ[x]/(2x²)` has `x² ≠ 0`, while the intended algebra is `ℤ[x]/(x²)`. `ℤ` has characteristic zero, and `k` is any commutative ring by the Conventions; the roadmap's own Checks use `ℤ`.

The squares follow from the commutators exactly when the 2-torsion they generate vanishes, in particular when `2` is invertible in `k`. Replace "Away from characteristic two" by "When `2` is invertible in `k`", and say that otherwise (not only when `2 = 0`) the squares are imposed separately. The `ℤ` computation above would serve as a Check beside the characteristic-two one.

## C01 — The Summary does not open with the result the roadmap was written for.

The roadmap supplies HeisenbergCategories, whose final targets are the basis theorem and the identification of the split Grothendieck ring of the Karoubi envelope of the Heisenberg category with the Heisenberg double (HeisenbergCategories, Summary), and through it HeisenbergKacMoodyCategorification. The Summary names HeisenbergCategories only in its seventh paragraph and names no theorem. A sentence in the first two saying which result is served and through which roadmap would place it for a reader.

## C02 — "The roadmap follows Brundan–Ellis … §§1–6" describes the plan as a source's, which the layers do not bear out.

In the second paragraph of the Summary (line 11). The layers are organised by categorical level (supercategories, monoidal, 2-categorical, graded), whereas Brundan–Ellis's sections run by construction (2-supercategories, `Π`-versions, envelopes, `Π`-categories, gradings); the two do not correspond. Saying instead that the comparison theorems are those of that paper, §§1–6, is accurate and keeps the credit.

## C03 — Three equivalences are stated at a level other than the one the source or the layer gives.

A reader cannot tell which statement is the target. (a) The Summary's bullet on 2-supercategories says restriction along the envelope is "a superequivalence of hom supercategories"; Brundan–Ellis Theorem 4.9 is an equivalence of categories of 2-superfunctors and 2-natural transformations, which carry no parity, and the 2-superequivalence with supermodifications is the extension of Remark 4.10 that Layer 3 sets as its own target (lines 204–209). (b) Layer 2 ends "The 2-categories `Π-SMon` and `Π-Mon` are equivalent" (line 159), while Theorem 1.15 and the Summary give an equivalence of categories; if the 2-categorical statement with monoidal natural transformations is meant, say that it is an added target and how it follows (the one-object case of Theorem 5.3's argument). (c) In Layer 3 (line 232), "So `Π-2-Cat ≃ Π-2-SCat`" follows a sentence about the weak case, not the lemma it rests on, and does not say that this is the equivalence of categories of Lemma 5.4.

## C04 — "Krull–Schmidt for Hom-finite supercategories with parity" names a result without stating it.

At the end of the Grothendieck-groups item of Layer 4 (line 283). State the hypotheses and conclusion (for instance: `k` a field, Hom spaces finite-dimensional; every object of `SKar(A)` is a finite direct sum of indecomposables with local even endomorphism rings, uniquely up to even isomorphism and permutation, and the graded analogue), and name what it rests on. The pinned Tau Ceti has the uniqueness statement `TauCeti.exists_equiv_iso_of_iso_biproduct` (`TauCeti/CategoryTheory/Preadditive/KrullSchmidt/Uniqueness.lean`), and TwoKacMoodyAlgebras §0.4 states the graded even case from it.

## C05 — The layers have no numbered sections, so the consumer can cite only whole layers.

HeisenbergCategories cites "MonoidalSupercategories Layers 2, 4–6" and "Layer 5" where it uses one item (the Frobenius superalgebra of Layer 0, pivotality in Layer 5, the symmetric product in Layer 6), and each layer's single `*Needs:*` line covers items with different needs: in Layer 5 only the duals-and-pivotality item uses MatesDoubleCategories §M3.3, and in Layer 4 only the Grothendieck-groups item uses GrothendieckEulerForms §§2.1 and 2.6. Numbering the bold items (`0.1`, `0.2`, …) with a `*Needs:*` line each would let work on Layer 6 start without Layer 3, which it does not use.

## C06 — Layer 5's pivotal structures are not related to the pivotal categories Tau Ceti already has.

Layer 5 and the Scope paragraph own "pivotal structures in any bicategory" (lines 306 and 351). The pinned Tau Ceti has `TauCeti.PivotalCategory` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean`), from PivotalSpherical, and HeisenbergCategories §§1.2 and 2.2 need both that class and Layer 5. Neither roadmap says that the one-object case of Layer 5's notion is that class. Add the comparison as a stated item of Layer 5 (with PivotalSpherical's Conventions among its needs), so the two notions cannot drift.

## C07 — The pull request's description understates what this roadmap contains.

"**MonoidalSupercategories**: Brundan–Ellis's monoidal supercategories, `Π`-supercategories and their 2-categorical versions. HeisenbergCategories needs these for odd Frobenius superalgebras." The head also has Layers 5 and 6 (presentations with parities, pivotality in bicategories, module supercategories, symmetric products, localization, free symmetric monoidal supercategories), which are what HeisenbergCategories mostly cites, and Layer 0's Frobenius and symmetric superalgebras. The description should also say that the folder has no `Suggested.lean` (or, after R01, that it has one).

## N01 — "`Π`-complete" is used in Layers 1 and 3 (lines 124 and 200) and never defined; Brundan–Ellis Lemmas 4.1 and 4.6 give the definition (every object, resp. every unit 1-morphism, is the target of an odd isomorphism).

## N02 — Layer 5 has no source locator. The string calculus for strict monoidal supercategories and strict 2-supercategories is Brundan–Ellis (1.2)–(1.3) and the passage after Definition 2.1; the items that are this roadmap's own constructions could say so.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 4 | GrothendieckEulerForms §2.1 | yes, on main | yes | split `K₀`, `TauCeti.SplitK0` with its biproduct relation |
| Layer 4 | GrothendieckEulerForms §2.6 | yes, on main | yes | the `ℤ`-action of the shift on split `K₀` (`TauCeti.SplitK0.shiftZPow`) |
| Layer 5 | TwoKacMoodyAlgebras §§0.2–0.3 | yes, on main | yes | free linear 2-category on a computad, presentations, adjoining inverse matrices |
| Layer 5 | DiagrammaticCoherence §§0.1–0.3 | yes, on main | yes | signatures, congruences and quotients, interpretations |
| Layer 5 | DiagrammaticCoherence §§2.1, 4.1, 5.1 | yes, on main | yes | planar, rigid and pivotal coherence for monoidal categories |
| Layer 5 | MatesDoubleCategories §M3.3 | yes, on main | yes | mates in a bicategory, compatible with both pastings |

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Check, Layer 0 (Koszul sign) | `Λ(ξ) ⊗ Λ(ξ)` over `ℤ`; Mathlib's rule `(a₁⊗b₁)(a₂⊗b₂) = (−1)^(j₁i₂) a₁a₂⊗b₁b₂` | `(ξ⊗1)(1⊗ξ) = ξ⊗ξ`; `(1⊗ξ)(ξ⊗1) = −ξ⊗ξ`; differ since `2ξ⊗ξ ≠ 0` | true | none |
| Check, Layer 1 (`k`, `Πk`) | envelope of `SVec`, field `k` | `Hom(Π⁰k, Π¹k) = Π Hom(k,k)`: rank `0` even, `1` odd | true | none |
| Check, Layer 1 (`ζ̂ ∘ Π̂ζ̂`) | `f = −1 : Π²λ → Π²λ`, `g = 1_(Πλ)`; `ℤ`-superspaces, `ξ = −1` | corrected rule `−ξ·1·(−1) = ξ = −1`; printed rule `−ξ = 1` | true | none |
| Check, Layer 2 (`f ⊗ g`) | `End(A)`, `End = Λ_ℤ(f, g)`; `(x⊗y)_λ = x_(Kλ) ∘ F y_λ` | `f, g` supernatural (supercommutative); `f⊗g = fg`, `g⊗f = −fg`, `2fg ≠ 0` | true | none |
| Check, Layer 3 (`ζ̂ζ̂`) | `x = y = 1_(π_λ)`, `H = K = 1_λ`, `β_(1) = 1` | corrected `ξ_λ`; printed `−ξ_λ`; on `ℤ`-superspaces `ξ(1⊗1) = −1` vs `1` | true | none |
| Check, Layer 3 (`S₃`) | one object, 1-morphisms `S₃`, 2-morphisms `0` | `m` then `n` has component `nm`; reverse `mn`; Eckmann–Hilton forces equality in a 2-category | true | none |
| Check, Layer 4 (`K₀`) | field; `I`, graded `I` | `[k^(m|n)] = m + nπ`; `[Q^mΠ^a k] = q^mπ^a`; with all homogeneous isomorphisms `π = q = 1` | true | none |
| Odd ∘ odd in `Â` (Conventions, Layer 1) | `T(ĝ)T(f̂) = ζ_ν g ζ_μ f`, `g` even | `ζ_(Πν) Πg = g ζ_μ`; `ζ_ν ζ_(Πν) = −ξ_ν`; product `−ξ_ν Πg f` | corrected sign right; printed sign wrong | none |
| Odd–odd horizontal in `𝔄̂` (Layer 3) | `(ζ_νK ∘ y)(ζ_μH ∘ x)`, `y` even; `β⁻¹_K = ζ_ν⁻¹Kζ_μ` | interchange sign `(−1)^(|ζ||y|) = +`; `ξ_νKH ∘ π_νβ⁻¹_K H = ζ_νKζ_μH` | `+ξ…` right; printed `−` wrong | none |
| `E₁D₁ = I` on functors | `(F, β)`, `ζ̂⁻¹` given by `−ξ⁻¹` | `β′ = ξ_(FΠλ) ∘ Π(β⁻¹Fξ⁻¹) = β` by the `ξ`–`β` axiom and `ξΠ = Πξ` | holds | none |
| Envelope: `Π(f^b_a)`, `ζζ` (Layer 1) | `ζ_μ Πf = (−1)^|f| f ζ_λ` on `f^b_a` | `Π(f^b_a) = (−1)^(|f|+a+b) f^(b+1)_(a+1)`; `ξ = (1)^a_(a+1) ∘ (−1)(1)^(a+1)_a = −1` | as stated | none |
| Theorem 1.15 non-uniqueness example (Layer 2) | `I_π` over `ℚ`, `G f = (−1)^|f| f` | `G` monoidal, `GJ = J`, `G ≠ id`; `x_(Π⁰) = 1`, `x_(Π¹) = −1` monoidal isomorphism | as stated | none |
| 2-natural transformations (Layer 3) | strict and weak unit axioms against Definition 2.2(iii) | composite `Y_μX_μℝF ⇒ Y_μ𝕊FX_λ ⇒ 𝕋FY_λX_λ`; weak unit `i X_λ ∘ l⁻¹ ∘ r` | matches the diagrams | none |
| Symmetric superalgebra (Layer 0) | `k = ℤ`, `V = ℤx` odd | commutator quotient `ℤ[x]/(2x²)`, `x² ≠ 0`; intended `ℤ[x]/(x²)` | sentence false over `ℤ` | R02 |
| Extension of scalars (Layer 6) | `R` supercommutative, `r, s ∈ R`, `f, g` | moving `s` past `f`: `(−1)^(|f||s|) rs ⊗ fg` | as stated | none |
| `K₀` module structure (Layer 4) | BSW-F (2.10) | `π[X] = [ΠX]`, `q[X] = [QX]` on even degree-zero classes | as stated | none |


- Source locators checked against the text: 46 (38 in Brundan–Ellis arXiv v3, 8 in BSW-F arXiv v3); all found where cited.
- Library declarations opened at the pin: `GradedTensorProduct.tmul_coe_mul_coe_tmul`; `TauCeti.PivotalCategory`; `TauCeti.exists_equiv_iso_of_iso_biproduct`. No supercategory, `SVec` or envelope in either library.
- Cross-roadmap citations resolved: 6 (table above), all on main.
- Dependency check: `depcheck: 168 roadmaps, 944 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration: not run, there is no Lean file. `metadata.toml`: `math.CT`, `core = true`.
- Filed text: none found.

Downstream use: HeisenbergCategories' contract "From MonoidalSupercategories", 6 clauses: Frobenius and symmetric superalgebra → Layer 0; monoidal supercategories and `End` → Layer 2; shifts, Karoubi completion, projective modules → Layer 4; signed presentations, inverse matrices, pivotality → Layer 5; module supercategories, scalar extension, `⊠_R`, `⊙`, `⊙_(2d)`, localization, free symmetric → Layer 6.

Downstream use: Brundan–Ellis Theorem 1.9, 5 clauses: supercategory, superfunctor, supernatural transformation → Layer 1 first item; `Π`-supercategory and `Π`-category → second item; envelope and Theorem 4.3 → third; `E₁`, `D₁`, Lemma 5.1 → fourth; superequivalence → first item. In Lean: nothing to probe, no file (R01).

Overlap check: read TwoKacMoodyAlgebras, TensorGroupActionsAndEquivariantization, KLRAlgebras, PivotalSpherical, PresentationsOfMonoidalCategories; nothing shared (TensorGroupActionsAndEquivariantization's "supercategory `S(C)`" is another object; pivotal monoidal categories are PivotalSpherical's, see C06).

Source independence: 7 passages compared with 2 sources, none shared beyond formulas and standard names (longest run 6 words); largest share BE, 61 of 70 locators; contents compared with BE: independent (layers by categorical level, BE's sections by construction).

Research link: The targets are the foundations of Brundan–Ellis (2017), written for their super Kac–Moody 2-categories, and Layers 4–6 are what Brundan–Savage–Webster (2021) use for the basis theorem of Frobenius Heisenberg categories; README Summary and BSW-F §§2–4.

Scope: mainstream mathematics — Brundan–Ellis, Comm. Math. Phys. 351 (2017), 1045–1089; Brundan–Savage–Webster, J. Algebra 578 (2021), 115–185; both venues read from the arXiv records' journal references. The pull request's author is a coauthor of the second, which is refereed.

## Not verifiable

- The published Comm. Math. Phys. text of Brundan–Ellis: not read (paywalled); every locator was checked in arXiv v3, which the README cites as the corrected text.
- The module list under "Existing formalizations": the repository's page was read in part; `KrullSchmidt*` and the second half of the page were not seen.
- "integration permitted by its author" (line 385): no such statement was found on the part of the repository page that was read.
- BSW-F §6 for the equivalence of the completed product with projectives over the tensor product: the definition of `⊠_R` was found in §6, the equivalence itself was not read.

## Source issues

- **Error** in BE at (5.2), arXiv v3 p. 24: the source says the composite of two odd morphisms of the associated supercategory is `ξ_ν ∘ Πg ∘ f`; it should be `−ξ_ν ∘ Πg ∘ f`, or `E₁D₁` returns `−ξ`; affects a stated result.
- **Error** in BE at the proof of Lemma 5.1, arXiv v3 p. 24: the source says supernaturality gives `ζ_(Πν) ∘ Πg = −g ∘ ζ_μ` for even `g`; it should be `+`, since the sign is `(−1)^|g|`; affects the proof.
- **Error** in BE at (5.5) and the proof of Lemma 5.4, arXiv v3 pp. 27 and 29: the source gives odd–odd vertical composition with `+ξ` and horizontal with `−ξ`; it should be `−ξ` and `+ξ`, by the interchange law with `y` even; affects a stated result.
- **Error** in BE at Definition 2.2(iii) and Theorem 5.5, arXiv v3 pp. 15 and 30: the source says 2-supercategories, 2-superfunctors and 2-natural transformations form a 2-category; they do not, vertical composition of endo-transformations of the identity need not commute; affects a stated result.
- **Misprint** in BE at Corollary 5.6, arXiv v3 p. 30: the source names the 2-supercategories with a prefix "2-"; it should be the 2-supercategory of `Π`-supercategories and the one associated to `Π`-categories; affects nothing.

## For the human reviewers

- Licence: the README cites `string-diagrams-lean` (A. P. Ellis) as an existing formalization to integrate, "integration permitted by its author" (`TauCetiRoadmap/MonoidalSupercategories/README.md`, line 385). The repository page shows Apache-2.0; the permission statement was not found.
- The roadmap departs in three places from the refereed text of Brundan–Ellis. The departures were recomputed here and agree with the errata in a coauthor's repository; no published erratum was found.
