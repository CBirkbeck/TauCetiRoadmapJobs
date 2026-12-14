# Review of NeronModelsAndSemistableAbelianVarieties (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `c50442c`. The narrowed `*Needs:*` line of §1.8 names the same five sections of AbelianSchemesAndArithmeticModuli as the range it replaces did on `main` (A0.1–A0.3, A1.1–A1.2), and each of these, together with A1.8, states what §1.8 uses. There are no findings. There is one small correction: other citations of the range `A0.1–A1` in this README still take in the new A0.4, so the description's claim that only one range reached a new section is not true here. There are no format notes, and nothing is left for a human to decide.

## C01 — The citation `AbelianSchemesAndArithmeticModuli:A0.1–A1`, used elsewhere in this README, now also takes in the new A0.4, so §1.8's narrowing is incomplete and the description overstates it

Because of this, a reader of §§1.5, 1.9 and 1.9a is told that these sections rest on formal abelian schemes, which they never use. §1.8 also cites two different sets: its statement (line 392) gives the wide range, and its `*Needs:*` line (line 400) the narrowed list. At this head, Layer A0 of AbelianSchemesAndArithmeticModuli ends with A0.4 (formal abelian schemes), which this pull request adds. A0.4 falls between A0.1 and A1, and so does A1.6a if the range runs to the end of Layer A1. The range `A0.1–A1` stands in the `*Needs:*` lines of §1.5 (line 296), §1.9 (line 432) and §1.9a (line 485), in the Dependencies of Layer 1 (line 595) and Layer 6 (line 4096), and in the prose of §1.8 (line 392), §6.5 (line 3712), the Scope (line 4355) and the Tau Ceti contracts (line 4539). The description says: "so that no range citation takes them in; the one range that did is narrowed above". No cycle results: A0.4 rests on A0.1, A1.2, A1.6, A1.9 and SchemeAndStackFoundations §§4.7–4.8, and the dependency check is clean.

There are two possible fixes. One is to write `A0.1–A0.3, A1` in place of `A0.1–A1` on those lines, which keeps the sections they named before (Layer A1 is then a whole-layer citation, a case the description already covers). The other is to amend the description's sentence to say that this roadmap's `A0.1–A1` citations (§§1.5, 1.8, 1.9, 1.9a, 6.5 and the Dependencies of Layers 1 and 6) still take in A0.4.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.8 `*Needs:*` (the changed line) | AbelianSchemes Layers A0–A1 at merge base and head | base: A0.1–A1.2 = {A0.1, A0.2, A0.3, A1.1, A1.2}; head: old range = 6 (adds A0.4); new list = the base's 5 | equal to the merge-base set | none |
| §1.8 abelian scheme is the Néron model | `y² = x³ − x` over ℤ₃ and at p = 2 | Δ = −16(4·(−1)) = 64; unit in ℤ₃, so abelian scheme with Φ trivial; ord₂Δ = 6, conductor 32, so §1.8 does not apply at 2 | consistent with §1.8 and its Checks | none |
| §1.8, Check 3 (negative control) | split Tate curve, q = 3², over ℚ₃ | ord(Δ) = ord(q) = 2; ord(j) = −2 < 0, so no abelian-scheme model; Φ(k̄) = ℤ/2, identity component 𝔾_m | not `GoodReduction`, as stated | none |
| A1.8(2) as §1.8 uses it | S = Spec ℤ₃, X = S, A = model of `y² = x³ − x` | Hom_S(S, A) = A(ℤ₃) → A(ℚ₃) bijective by properness; 2-torsion x = 0, 1, −1 reduce to 0, 1, 2 mod 3, distinct | bijection and injectivity hold | none |
| `HasGoodModel` against the README's `GoodReduction` | fields; dimension 0 | Lean: Smooth, IsProper, GeometricallyConnected, GrpObj, generic iso; Tau Ceti `AbelianScheme` has these 4 fields; dim 0: X = Spec R qualifies | same object, DVR = local ring at s | none |
| range `A0.1–A1` (C01) | AbelianSchemes at merge base and head | base: A0.1–A0.3 and Layer A1 (10 units); head: adds A0.4 and A1.6a | range grows by 1 or 2 sections | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AbelianSchemesAndArithmeticModuli A0.1 | yes | yes: the abelian-scheme carrier and its base change | |
| §1.8 | AbelianSchemesAndArithmeticModuli A0.2 | yes | yes: field adapters identifying the generic fibre with `A` | |
| §1.8 | AbelianSchemesAndArithmeticModuli A0.3 | yes | used through A1.2 (`O_S ≅ π_*O_A` universally) | kept from the range on `main` |
| §1.8 | AbelianSchemesAndArithmeticModuli A1.1 | yes | yes: base change to the local ring at `s` | |
| §1.8 | AbelianSchemesAndArithmeticModuli A1.2 | yes | yes: pointed rigidity | |
| §1.8 | AbelianSchemesAndArithmeticModuli A1.8 | yes | yes: (2) gives bijective restriction `Hom_S(X, A) → Hom_η(X_η, A_η)` for smooth `X` over a connected Dedekind `S`, the Néron mapping property | unchanged by the pull request |

- Supplier sections opened at the head: A0.1–A0.4, A1.1, A1.2, A1.6a and A1.8. Headings of Layers A0–A1 were compared at the merge base and at the head; the supplier's downstream-consumer entry for §1.8 (A1.8) agrees.
- Library: Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) compared field by field with `HasGoodModel`. `AbelianScheme/Reduction.lean` has no good-reduction predicate.
- Cross-roadmap citations resolved: 6 from §1.8. RelativeJacobiansAndIntegralCurveModels cites §1.8, whose statement is unchanged. The other range citations of the twelve changed suppliers were scanned: only `A0.1–A1` reaches a new section; ArithmeticGaloisRepresentations Layer 1 (line 3934) is a whole-layer citation.
- Dependency check: `depcheck: 25 roadmaps, 112 edges, 0 problem(s)`. AbelianSchemesAndArithmeticModuli stands before this roadmap in the merge order.
- Elaboration: `Suggested.lean` (unchanged since the merge base) gives four `sorry` warnings and no error. The worker's automatic checks all passed.
- Record: 6 layers at the merge base and 6 at the head. No heading, layer or Lean declaration was removed or retitled.
- Other open pull requests changing this folder: #4856 adds §6.15 and #5417 edits lines 1203–3999. Neither touches §1.8.
- Seeded sample: none of the 15 targets lies in the changed or affected text, so none was checked in this review of the change.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, RelativeJacobiansAndIntegralCurveModels and FiniteFlatGroupsAndIntegralPadicHodgeTheory. For the changed text, abelian schemes and Weil extension are owned by AbelianSchemesAndArithmeticModuli (A0.1, A1.8), and abelian schemes as Néron models by this roadmap (§1.8, which RelativeJacobiansAndIntegralCurveModels cites). Nothing else is shared.

Source independence: changed passages only. One passage was compared (the `*Needs:*` line of §1.8), which carries no source wording, so 0 sources. The largest share of locators is Conrad's *Semistable reduction for abelian varieties*, about 35 locator citations, ahead of Bosch–Lütkebohmert–Raynaud (about 22). Contents were not compared, because no layer was added, removed or reordered.

Research link: the roadmap builds Néron models, Grothendieck's semistable reduction theorem and monodromy pairing (SGA 7 IX, 1972), the Néron–Ogg–Shafarevich criterion and Raynaud's uniformisation (Raynaud 1994). The README names Faltings's isogeny theorem, the Faltings height, level lowering and the modularity of abelian surfaces as consumers. This rests on the README's own statement of purpose and its references.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, §1.2, Proposition 8, p. 15 (the source of §1.8, untouched by the change): the book is not in the sources cache and no legal copy was sought, because the changed line cites no source.

## Source issues

- none

## For the human reviewers

- none
