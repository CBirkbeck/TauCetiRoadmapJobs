# Review of FourManifolds (pull request #7220 at 8e9b8ed)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 160 changed lines since `f50dae0`. The new §5.4 is mathematically sound (Bauer–Furuta's Corollary 3.9 and Elkies' theorem give it, its Lean statement elaborates and matches the README, and every Check computes), but two findings block: §5.4 makes FourManifolds and the new BauerFurutaInvariants roadmap cite each other, so neither can supply the other, and the `Suggested.lean` docstring still calls the manifold intersection pairing missing, which the new declaration contradicts, leaving two statable headline theorems out. There are three small corrections (one on untouched text) and one format note on untouched text, none blocking, and nothing for a human to decide.

## R01 (P1) — §5.4 and BauerFurutaInvariants §3.2 cite each other, so the two roadmaps have no order of supply

This is a design defect: neither roadmap can come first. A merge order built from these citations has to put BauerFurutaInvariants after FourManifolds, because it takes the Spinᶜ structures from FourManifolds Layer 4, and also before it, because §5.4 takes the inequality from BauerFurutaInvariants Layer 3. Here are the two citations. The *Needs:* line of §5.4 (README line 2605) reads "BauerFurutaInvariants §3.2; OddUnimodularLatticesAndShadows §4.1". BauerFurutaInvariants §3.2 (its README line 588) needs "FourManifolds §§4.1, 4.2", and its Layer 3 Dependencies (line 598) name "FourManifolds Layer 4". BauerFurutaInvariants also rests on SeibergWittenTheory, which on `main` takes its Spinᶜ structures from FourManifolds Layer 4 (SeibergWittenTheory README, line 30). The citation cannot be pointed somewhere else: every Spinᶜ structure the Bauer–Furuta inequality uses comes from FourManifolds, either directly or through SeibergWittenTheory. The automatic dependency check reported no problem only because BauerFurutaInvariants is not yet in the merge order, which puts it after every listed roadmap.

The smallest repair moves ownership downstream. State the definite-form theorem for arbitrary fundamental group in BauerFurutaInvariants as a new section at the end of its Layer 3, after §3.2. Give it the four forms, the route, the derived statements and the Checks of the present §5.4, and move the declaration `exists_surjective_intersectionForm_eq_sum` to its `Suggested.lean`; that file already defines the same `intersectionForm`. That section cites OddUnimodularLatticesAndShadows §4.1 and the FourManifolds Conventions. FourManifolds keeps its new Conventions paragraph, which BauerFurutaInvariants consumes. It then replaces §5.4 by one sentence under Scope and ownership naming BauerFurutaInvariants as the owner of the theorem without the hypothesis on π₁. The sentences in the Summary (lines 59–64 and 80–82), §5.3 and the Layer 5 Dependencies that call it this roadmap's own would change to match. The bullet in the BauerFurutaInvariants scope section saying the theorem "belongs to FourManifolds §5.4" (its line 866) is then reversed.

## R02 (P2) — The docstring of `Suggested.lean` says the manifold intersection pairing is missing, and the declaration this change adds contradicts it

As a result, two headline theorems of the README are left out of the acceptance test although they can be stated at the pins. One is that two closed simply connected four-manifolds are homotopy equivalent exactly when their forms are isometric. The other is that every unimodular symmetric form occurs. In `Suggested.lean`, lines 36–37, the bullet on Freedman's classification excuses both, together with the homeomorphism classification, because "the missing inputs are the manifold intersection pairing and the Kirby–Siebenmann invariant". This change adds `intersectionForm`, which is that pairing on `H²(M; ℤ)`, and it removes the Donaldson bullet, which gave the same reason. `TauCeti.HomologicalOrientation` needs only a Hausdorff compact charted space, so it covers topological manifolds. For a simply connected `M`, `H²(M; ℤ)` is free, so the cup pairing is the whole form. Two statements elaborate in a copy of the file, with `sorry` the only warning (abbreviated below: `H²(X)` for `(TopCat.of X).integralCohomology 2`, `hn` for `finrank_euclideanSpace_fin`):

```lean
-- M N closed, simply connected, ChartedSpace (EuclideanSpace ℝ (Fin 4)), with oM oN
Nonempty (ContinuousMap.HomotopyEquiv M N) ↔
  ∃ (φ : H²(N) ≃ₗ[ℤ] H²(M)) (s : ℤ), (s = 1 ∨ s = -1) ∧
    ∀ x y, oM.cupPairing hn (.id M) 2 rfl (φ x) (φ y) = s * oN.cupPairing hn (.id N) 2 rfl x y
-- B symmetric with unit determinant:
∃ (M : Type) (_ : TopologicalSpace M) … (o : HomologicalOrientation M _ 4)
  (e : H²(M) ≃ₗ[ℤ] (Fin n → ℤ)), ∀ x y, o.cupPairing hn (.id M) 2 rfl x y = dotProduct (e x) (B.mulVec (e y))
```

The smallest repair is to state these two theorems on `intersectionForm`. If the author wants the oriented version, the orientation-preserving condition can be written with `cupPairing` along the homotopy equivalence. The bullet would then keep only the homeomorphism classification, with the Kirby–Siebenmann invariant as its missing carrier.

## C01 — The third form of §5.4 is labelled "In Mathlib's vocabulary for cohomology", but Mathlib at the pin has no cohomology of spaces, no cup product and no fundamental class

An implementer who looks in Mathlib for these objects will find none of them. The integral cohomology, the cup product and the fundamental class used here are all Tau Ceti's (`TopCat.integralCohomology` in `TauCeti/AlgebraicTopology/Cohomology/IntegralCup.lean`, for example). The pinned Mathlib has no `singularCohomology`, no cup product of spaces and no fundamental class. "In terms of cohomology" (line 2558) would be accurate.

## C02 — §5.4 cites Donaldson's *The orientation of Yang–Mills moduli spaces and 4-manifold topology* with no theorem number or page

The citation (line 2548) is the only source given for the statement without simple connectivity, and the README's References give the journal (J. Differential Geom. 26 (1987)) but no locator. Adding the theorem number, or the printed page in 397–428, would let a reader find the statement.

## C03 — Untouched text: nine supplier gaps stand in `TauCetiRoadmap/FourManifolds/README.md` as on `main`

The README still names nine statements as gaps of its suppliers. One example is "gap:top-manifold-cw-type" in the Layer 2 Dependencies; the others cover the controlled K-theory and Whitehead spectra, the Laurent splitting of L-groups, the torus-trick immersion, relative PL in dimension five, low-codimension normal bundles, Marin's stable transversality, the stable classifier of the tangent microbundle and the spherical classifier G/TOP. This change introduces none of them. In a separate pull request, each would become a new section at the end of the supplier's layer for its subject, cited from here, or a section of this roadmap where the statement is special to four-manifolds.

## N01 — Untouched text: a locator in §2.3 is a line range of a text extraction

At line 480, as on `main`, the citation "koschorke lines 143–159" cannot be found by a reader who holds the article. The article's own section or theorem number would serve.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 *Needs:* and Route | BauerFurutaInvariants §3.2 | yes, added by this pull request | yes: `b⁺ = 0` gives `κ·κ + b₂ ≤ 0` for every characteristic κ of the form on `H²` mod torsion, with no π₁ or `b₁` hypothesis | the citation runs both ways (R01) |
| §5.4 *Needs:* and Route | OddUnimodularLatticesAndShadows §4.1, third form | yes, added by this pull request | yes: free rank n, positive definite, unimodular, and `n ≤ B w w` for characteristic w give an orthonormal basis | cites no FourManifolds section |
| Layer 5 Dependencies; Summary | the same two | yes | yes | as above |
| §5.4 *Needs:* (Tau Ceti) | `unitLattice`, `IsCharacteristicVector`, `cupPairing` | yes: `IntegralLattice/Unit.lean`, `IntegralLattice/Characteristic/Basic.lean`, `Cohomology/Cup/Pairing.lean` | yes: `IsCharacteristicVector` is `w·x ≡ x·x [ZMOD 2]` for all x | — |

| Statement | Instances tried | Values computed | Result; change |
|---|---|---|---|
| §5.4 theorem (any π₁) | `#ₙ(−CP²)#(S¹×S³)`; the topological E₈ manifold of §3.7; K3 | b₁=1, form `−Iₙ`, diagonal; E₈ is even, not `±I₈`, only topological; K3 is `2(−E₈)⊕3H`, indefinite | pass; R01 is about placement only |
| Route: BF §3.2 + Elkies | `#ₙ(−CP²)`; the form `−E₈` | κ=Σaᵢeᵢ with aᵢ odd: `−κ² = Σaᵢ² ≥ n`, equality at ±1. For `−E₈`, κ=0 gives `0+8 > 0`, a contradiction | pass |
| Lifting characteristic κ mod torsion to `c₁` of a Spinᶜ structure (BF §3.2, used by §5.4) | dims over 𝔽₂ with r = rank, d = 2-rank of Tors H² | `dim H²(𝔽₂)=r+2d`, `dim im ρ₂=r+d`, so `(im ρ₂)^⊥` has dim d and equals `ρ₂(Tors)`; correcting the lift by a torsion class gives `ρ₂c = w₂` | pass |
| `exists_surjective_intersectionForm_eq_sum` | S⁴; CP² with ε=±1; `(−CP²)#(RP³×S¹)` | S⁴: finrank 0, e into ℤ⁰, Q=0. CP², ε=−1: `−1·1<0`, hypothesis fails. `ℤ⊕ℤ/2`: finrank 1, `e(a,t)=a`, `Q=−aa′`; for ε=+1 the hypothesis fails at (1,0) | pass; surjectivity forces ker e = torsion |
| Lean vs README, binders | `#check @` on both new declarations | theorem keeps `ConnectedSpace`, `IsManifold (𝓡 4) ∞`, ε=±1, semidefiniteness; the `intersectionForm` abbrev keeps T2, compact, charted | pass |
| Semidefinite ⇒ definite mod torsion | form `(−1)⊕0` on ℤ²: radical ℤ, not torsion | excluded: radical = torsion by duality; Cauchy–Schwarz gives `Q(x,x)=0 ⇒ x ∈ radical` | pass |
| "2n elements with Q(x,x)=ε" | n=2, ε=−1 | (±1,0), (0,±1): 4 = 2n | pass |
| "no definite form without orthonormal basis", for E₈⊕(1) and D₁₂⁺ | D₁₂⁺ glue `(½)¹²` | glue norm 3, min norm 2, no norm-1 vectors, odd, not ℤ¹²; E₈⊕(1) has rank 9 and one norm-1 vector | pass |
| Check: rank < 8 standard | n=7 | m≡n mod 8 and 0≤m≤n force m=n=7 | pass |
| Check: `(−CP²)#(L(2,1)×S¹)` | Künneth for RP³×S¹ | `H²=H²(RP³)⊕H¹(RP³)⊗H¹(S¹)=ℤ/2⊕0`; after the sum, `ℤ⊕ℤ/2`; torsion squares to 0 in ℤ | pass |
| Conventions: CP² characteristic elements | k·m ≡ m² mod 2 for all m | holds exactly when k is odd | pass |
| R02: docstring "pairing missing" | the two statements of R02 | both elaborate, `sorry` the only warning | false at this head; R02 |
| C01: "Mathlib's vocabulary" | grep of pinned Mathlib | 0 files with `integralCohomology`, `singularCohomology` or a fundamental class | false label; C01 |

- Source locators checked against the text: 3. Bauer–Furuta, Corollary 3.9, arXiv v1 p. 17 (bauerfuruta lines 624–626): definite form, every characteristic c has `−c² ≥ b₂`, and diagonal by Elkies. Elkies, the Theorem, p. 4 (elkies1995 lines 168–169). Elkies, the Introduction, citing Donaldson's 1983 and 1987 papers (lines 9–13). No target of the seeded sample lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.HomologicalOrientation` (`Singular/LocalHomology/Orientation/Homological.lean`), `HomologicalOrientation.cupPairing` (`Cohomology/Cup/Pairing.lean`), `IntegralLattice.unitLattice`, `IntegralLattice.IsCharacteristicVector`, `LinearMap.BilinForm.IsCharacteristic`.
- Cross-roadmap citations resolved: 4 rows above. Also BauerFurutaInvariants lines 577, 588, 598 and 866, and SeibergWittenTheory on `main`, line 30.
- Record: no layer, heading or Lean declaration of `main` removed or retitled; no files changed outside the four folders of this pull request.
- Dependency check: `depcheck: 44 roadmaps, 158 edges, 0 problem(s)`; with BauerFurutaInvariants as a candidate it is placed after the last line of the order (`152 edges, 0 problem(s)`). Neither run reports the mutual citation of R01.
- Elaboration of `TauCetiRoadmap/FourManifolds/Suggested.lean`: no error, `sorry` the only warning (15 declarations). One-tactic probe: `exists_surjective_intersectionForm_eq_sum` is Donaldson's theorem and closes with no single tactic; `intersectionForm` is the one definition the statement needs.
- Automatic checks: all passed; a bare `import Mathlib` was noted and is not raised. The other open pull request touching this folder (the marking of core roadmaps) merges cleanly with this head.
- Pull request text: the title and all paragraphs were read against the head. The FourManifolds paragraph (§5.4, its two suppliers, §5.3 kept, the cup-pairing declaration, the Conventions) matches the folder.
- Downstream use: §5.4 Lean form, 5 clauses: closed oriented smooth M → Mathlib manifold classes + `HomologicalOrientation`; the form → `cupPairing`; semidefiniteness → hypothesis; rank n → `Module.finrank`; isometry → surjective `e` with the sum formula.

Overlap check: read TopologicalManifolds, SurgeryTheory, HomotopySpheres, GeometricTopology, TangentialBordism. None states the definite-form theorem or the cohomological intersection form: TopologicalManifolds §6.5 uses the form −E₈ only in dimension 4k ≥ 8. The one shared object is with BauerFurutaInvariants, a roadmap of this pull request (R01).

Source independence: changed passages only; 6 passages compared with 2 sources (§5.4 statement and route, the four forms, Checks and derived statements, and the Conventions paragraph, against Bauer–Furuta §3 and Elkies), no shared wording beyond formulas; largest share of the change's locators: Bauer–Furuta, 1 of 3; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap states Freedman's classification of closed simply connected topological four-manifolds (Freedman–Quinn 1990) and Donaldson's diagonalisation theorem (Donaldson 1983, 1987). §5.4 is its proof through the Bauer–Furuta stable cohomotopy invariant (Bauer–Furuta 2004) and Elkies' characterisation of ℤⁿ (Elkies 1995). This rests on the README Summary and on bauerfuruta Corollary 3.9.

Scope: mainstream mathematics — the new target is Donaldson's theorem, J. Differential Geom. 26 (1987) (Project Euclid landing page, vol. 26 no. 3, via its DOI), with proof in Bauer–Furuta, Invent. Math. 155 (2004) (the DOI resolves to Springer's Inventiones), and Elkies, Math. Res. Lett. 2 (1995) (arXiv journal reference); no cited author is the pull request's author.

## Not verifiable

- Donaldson, *The orientation of Yang–Mills moduli spaces and 4-manifold topology* (1987): the publisher's landing page offers no legal PDF, so the theorem number for C02 could not be read.
- The numbering of Bauer–Furuta in Invent. Math. 155: the publisher's page asks for a login. Corollary 3.9 was read in arXiv v1.

## Source issues

- **Misprint** in bauerfuruta at Corollary 3.9, arXiv v1 p. 17: the source attributes the statement for an arbitrary closed oriented four-manifold to Donaldson's 1983 paper; it should be his 1987 paper, reference [7] there, since the 1983 theorem assumes simple connectivity; affects nothing.

## For the human reviewers

- none
