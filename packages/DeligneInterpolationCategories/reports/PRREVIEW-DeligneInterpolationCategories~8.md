# Review of DeligneInterpolationCategories (pull request #6419 at 5e20447)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the previous review adds to §2.1 the explicit special commutative Frobenius equations, the comparison with the canonical trace form and two Checks, and to `Suggested.lean` a class with five admitted statements; I recomputed every equation and Check, proved two of the five statements in a scratch copy, and found nothing false. There are three small corrections (the trace of §2.1 has no named provider; the Lean statements are short consequences rather than headlines; cocommutativity restates a Mathlib predicate) and two format notes, none blocking. Two points for a human are carried from the previous review.

## C01 — The "internal trace of left multiplication" of §2.1 is taken in a target that has no pivotal structure, and the Needs line names nothing that provides it

An implementer of the trace comparison (README lines 81–88) has to guess which trace is meant. The conventions make the target an additive idempotent-complete symmetric monoidal category in which `A` is only dualizable; the traces this roadmap names elsewhere, Tau Ceti `leftTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Trace.lean`) and `trace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Spherical.lean`), need a pivotal, respectively spherical, category, so they do not apply. The Needs line of §2.1 (line 102) lists §§0.1, 1.1, `MonObj` and `ComonObj` only.

The intended map is determined (for an exact pairing of `A` with a dual `A*`: `A ≅ A⊗𝟙 → A⊗A⊗A* → A⊗A* → A*⊗A → 𝟙`, using μ, the symmetry and the evaluation), and with it the paragraph is true: I checked that for any Frobenius form ε one has `tr(L_a) = ε(a·w)` with `w = μΔη`, so ε is the trace exactly when `w = η`, which is specialness. The smallest repair is one clause saying that the trace is the symmetric-monoidal trace of a dualizable object, built from Mathlib `ExactPairing` and the symmetry and defined here, and adding `ExactPairing` (and `IsCommMonObj`, `IsMonHom`, `IsComonHom`, which the text uses) to the Needs line.

## C02 — The five statements of `Suggested.lean` are short consequences of the class, not headline theorems

The module docstring says correctly that no headline is statable and that the declarations specify only the target side of 2.1. As targets they ask little: in a scratch copy `dimension_loop` closes in three rewrites (commutativity `β ≫ μ = μ`, then `Δ ≫ μ = 𝟙`, then the hypothesis), and `triangle_left` in four lines from `frobenius_left` and the unit and counit laws; `triangle_right` is its mirror. None closes in one tactic (`simp`, `rfl`, `aesop_cat` tried). `isIso_of_structure_maps` is true for every Frobenius object: the inverse `(c_A ⊗ B) ≫ (A ⊗ f ⊗ B) ≫ (A ⊗ b_B)` uses neither commutativity nor `Δ ≫ μ = 𝟙`.

If they are kept as sanity checks that `SpecialFrobeniusObj` is the intended object, the docstring could say so in those words; nothing needs deleting.

## C03 — `cocommutative` restates Mathlib's `IsCommComonObj`

Mathlib at the pin has the class `CategoryTheory.IsCommComonObj` in `Mathlib/CategoryTheory/Monoidal/Comon_.lean` (the file `Suggested.lean` imports), whose field `comul_comm` is `Δ ≫ (β_ X X).hom = Δ`, the conclusion of `cocommutative` word for word. Stating the target as `IsCommComonObj A` would give later users the library's predicate and its simp lemmas instead of a second spelling. The mathematics is right: a commutative Frobenius object is cocommutative.

## N01 — Three sentences of §2.1 describe the provenance of a citation rather than the mathematics

Lines 96–100 say that a longer explanation in the arXiv v2 TeX source of Comes–Ostrik is commented out and that the reference is "not a claim of verbatim source translation". A reader holding the published paper cannot find a commented-out passage, and the Source line above already says that the generator and relations proof is a target here. The locator itself is right (see the table); the sentences could go.

## N02 — Form of the new Lean and of the displayed equations

`pairing` and `copairing` have no docstring; the README names none of the eight Lean declarations, so the prose of §2.1 cannot be matched to them by name; the two displayed Frobenius equations (lines 68 and 70) would be safer as code spans, since they contain `_` and `▷`.

## Supplier citations of the changed sections

The changed section, §2.1, cites no other roadmap: its Needs line names §§0.1 and 1.1 of this roadmap and Mathlib. The table has no row.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|

Dependency check: `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read DeligneAbelianEnvelopesAndTensorIdeals, DeligneSkeinRecognitionAndDeformations, TriangularHopfClassification, TemperleyLieb, TannakianCategories, NonsymmetricTannakaReconstruction; nothing shared. The special commutative Frobenius object and its universal property are owned here; DeligneSkeinRecognitionAndDeformations §1.1 states its own general (non-special) Frobenius cobordism model and cites this roadmap's §2.1 for the special one, and DeligneAbelianEnvelopesAndTensorIdeals cites §2.1 as a consumer. No categorical Frobenius-object class exists in Mathlib or Tau Ceti at the pins (Tau Ceti's `Coalgebra.IsFrobenius` is for algebras over a ring, not objects of a monoidal category), and no other roadmap's `Suggested.lean` declares `SpecialFrobeniusObj`, `pairing` or `copairing`.

## Previous findings

The previous review, of `30018ba`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.1 Frobenius equations in Lean order (`frobenius_left`, `frobenius_right`) | `k×k` on `eᵢ⊗eⱼ`; dual numbers with ε(1)=0, ε(x)=1 on `1⊗1` | `k×k`: both sides `δᵢⱼ eᵢ⊗eᵢ`; dual numbers: both sides `1⊗x + x⊗1`; types `A⊗A → A⊗A` on each side | true | none |
| 2.1 `special`, `Δ ≫ μ = 𝟙` | `k×k`; dual numbers; `A = 𝟙`; `A = 0` | `k×k`: `eᵢ ↦ eᵢ`; dual numbers: `1 ↦ 2x ≠ 1` (0 in characteristic 2, still `≠ 1`); unit: `λ⁻¹ ≫ λ = 𝟙` | true; excludes the non-special model | none |
| 2.1 `cocommutative` | `k×k`; general argument | `Δ(eᵢ) = eᵢ⊗eᵢ` symmetric; in general Δ = `(c ⊗ A) ≫ (A ⊗ μ)` and c is symmetric when μ is commutative | true | C03 |
| 2.1 `triangle_left`, `triangle_right` | `k×k`; proof in scratch | `a ↦ Σ eᵢ·b(eᵢ,a) = a`; left side `= (η ▷ A) ≫ μ ≫ Δ ≫ (A ◁ ε) = 𝟙` by `frobenius_left`; Lean proof of `triangle_left` elaborates | true | C02 |
| 2.1 `isIso_of_structure_maps` | inverse written out; zero object | `g = (c_A⊗B) ≫ (A⊗f⊗B) ≫ (A⊗b_B)`; `f ≫ g = 𝟙`, `g ≫ f = 𝟙` by the triangles and `f` preserving b, c; holds without `special` | true | C02 |
| 2.1 `dimension_loop` | `k×k`; `A = 𝟙`; `A = 0`; proof in scratch | `k×k`: `Σ b(eᵢ,eᵢ) = 2 = ε(1)`; unit: both `𝟙`, forcing `t•𝟙 = 𝟙`; zero: both 0; three-rewrite Lean proof elaborates | true | C02 |
| 2.1 canonical trace ⇒ special Frobenius, and converse | `k×k`; `k[x]/f` separable; dual numbers | `tr(L_a) = ε(a·w)`, `w = μΔη`; nondegeneracy gives `w = η`, `μΔ = L_w = 𝟙`; `k[x]/f`: `Σ xⁱ·bᵢ/f′ = f′/f′ = 1` | true | C01 |
| 2.1 Check, `k×k` | ε(eᵢ)=1, Δ(eᵢ)=eᵢ⊗eᵢ | special ✓; triangles ✓; loop `ε(e₁+e₂) = 2` | true | none |
| 2.1 Check, dual numbers and canonical trace | basis `1, x` | `tr(L_1) = 2`, `tr(L_x) = 0`; Gram matrix `diag(2, 0)`, degenerate; the chosen form has Gram `[[0,1],[1,0]]`, nondegenerate | true | none |
| 2.1 Source: Comes–Ostrik before Definition 6.7 | ComesOstrik line 1791–1794 | the text invokes the universal property with the reference "[Del07, 8.3]" in the sentence before Definition 6.7, the restriction functor | agrees | none |

The rows for the untouched statements stand as in the previous review, of `30018ba`.

- Source locators checked against the text: 1 (Comes–Ostrik, the sentence before Definition 6.7, in arXiv v2); the seeded sample falls in the change only at §2.1.
- Library declarations opened at the pin: `CategoryTheory.ComonObj`, `IsComonHom`, `IsCommComonObj.comul_comm` (`Mathlib/CategoryTheory/Monoidal/Comon_.lean`); `IsCommMonObj.mul_comm` (`Mathlib/CategoryTheory/Monoidal/CommMon_.lean`); `ExactPairing` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`); Tau Ceti `leftTrace`, `trace` (files in C01).
- Cross-roadmap citations resolved: none in the changed section; two consumers' citations of §2.1 read (they still fit).
- Automatic checks: all passed on this head; the dependency check is clean; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and no other message. Elaborated types compared with the README for all eight declarations: the five theorems carry `[SymmetricCategory C]`, `[MonObj A]`, `[IsCommMonObj A]`, `[ComonObj A]` and `[sf : SpecialFrobeniusObj A]`; the two definitions keep only `[MonObj A] [ComonObj A]`, which is all they use. No binder is lost.
- One-tactic probe: `simp`, `rfl`, `infer_instance`, `aesop_cat`, `simp` with the definitions and class fields: none closes any of the five. Short proofs of `triangle_left` and `dimension_loop` elaborate (C02).
- Headlines: unchanged; none is statable at the pins, and the module docstring says so headline by headline and says that the new declarations do not stand in for 2.1.
- Pull request text: the description states this change (the native target interface, the five admitted signatures, the trace comparison, the two example algebras) and the title still fits a pull request that adds the roadmap; nothing contradicts the head.

Source independence: changed passages only; 3 passages compared with 1 source (Comes–Ostrik at Definition 6.7; the new §2.1 paragraphs have no counterpart there beyond the one-line reference), none shared; largest share EGNO, 24 of 35 locators; the diff adds, removes and reorders no layer, so the contents comparison stands: independent. Deligne 2002 and Deligne 2007 were not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik and Comes–Wilson as read.

## Not verifiable

- Deligne, La catégorie des représentations du groupe symétrique S_t (2007), §8.3: no legal copy read; confirmed only through Comes–Ostrik's reference before their Definition 6.7. Whether Deligne states the universal property with the trace form or with Frobenius data was therefore not checked; the equivalence of the two was checked by computation.
- The README's sentence that a longer explanation in the arXiv v2 TeX source of Comes–Ostrik is commented out: only the compiled arXiv v2 text was read, which cannot show it.
- Deligne, Catégories tensorielles (2002), Proposition 0.5 and the proof of 4.5: not opened; untouched by this change.

## Source issues

- none

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex", that no Lean ran locally, and gives the contributor's e-mail address; the README does not carry that line.
- **Not tested.** Deligne 2007, the primary source for the symmetric-group category and its universal property, could not be read; §2.1 was checked by computation and against Comes–Ostrik only.
