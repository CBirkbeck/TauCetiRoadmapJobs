# Review of FourManifolds (pull request #7220 at 8e9b8ed)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 160 changed lines since `f50dae0`. The head is the one the previous review read, so its two findings stand unrepaired, and both were checked again from the files: §5.4 and BauerFurutaInvariants §3.2 cite each other, so the two roadmaps have no order of supply, and the `Suggested.lean` docstring calls the manifold intersection pairing missing although the file now declares it, which leaves two statable headline theorems out. The mathematics of §5.4 is sound (Bauer–Furuta's Corollary 3.9 and Elkies' theorem give it, the Lean statement elaborates and matches the README, every Check computes). There are three small corrections (one on untouched text) and one format note on untouched text, none blocking, and nothing for a human to decide.

## R01 (P1) — §5.4 and BauerFurutaInvariants §3.2 cite each other, so the two roadmaps have no order of supply

Neither roadmap can come first, which is a defect of the plan rather than of any statement. The *Needs:* line of §5.4 (README line 2605) reads "BauerFurutaInvariants §3.2; OddUnimodularLatticesAndShadows §4.1", and the Layer 5 Dependencies (line 2628) and the Summary (line 81) name the same supplier. BauerFurutaInvariants §3.2 (its README line 588) needs "FourManifolds §§4.1, 4.2", its route (line 577) takes from them that every characteristic element is some `c₁(𝔰)`, and its Layer 3 Dependencies (line 598) name "FourManifolds Layer 4". BauerFurutaInvariants also rests on SeibergWittenTheory, which on `main` takes its Spinᶜ structures from FourManifolds Layer 4 (SeibergWittenTheory README, line 30). So a merge order has to put BauerFurutaInvariants both after FourManifolds and before it. The citation cannot be pointed elsewhere, since every Spinᶜ structure in the Bauer–Furuta inequality comes from FourManifolds. The dependency check reports no problem only because BauerFurutaInvariants is in no merge order yet; the mutual citation was traced by hand.

The smallest repair moves ownership downstream. State the definite-form theorem for arbitrary fundamental group in BauerFurutaInvariants, as a new section at the end of its Layer 3 after §3.2, with the four forms, the route, the derived statements and the Checks of the present §5.4, and move `exists_surjective_intersectionForm_eq_sum` to its `Suggested.lean`, which already defines the same `intersectionForm`. That section cites OddUnimodularLatticesAndShadows §4.1 and the FourManifolds Conventions. FourManifolds keeps its new Conventions paragraph and replaces §5.4 by one sentence under Scope and ownership naming BauerFurutaInvariants as the owner of the theorem without the hypothesis on π₁; the Summary (lines 59–64 and 80–82), the last sentence of §5.3 and the Layer 5 Dependencies change to match. The scope bullet of BauerFurutaInvariants that says the theorem "belongs to FourManifolds §5.4" (its line 866) is then reversed.

## R02 (P2) — The docstring of `Suggested.lean` says the manifold intersection pairing is missing, and the declaration this change adds is that pairing

Two headline theorems of the README stay out of the acceptance test although they can be stated at the pins: that two closed simply connected four-manifolds are homotopy equivalent exactly when their forms are isometric, and that every unimodular symmetric form is the form of one. The bullet on Freedman's classification (`Suggested.lean`, lines 36–40) excuses both because "the missing inputs are the manifold intersection pairing and the Kirby–Siebenmann invariant". The change adds `intersectionForm`, the pairing on `H²(M; ℤ)`, and deletes the Donaldson bullet that gave the same reason. `TauCeti.HomologicalOrientation` asks only for a compact Hausdorff charted space, so topological manifolds are covered, and for simply connected `M` the group `H²(M; ℤ)` is free, so the cup pairing is the whole form. Appended to a copy of the file, these two statements elaborate with `sorry` the only warning (`H²(X)` abbreviates `(TopCat.of X).integralCohomology 2`):

```lean
-- M N : T2, compact, SimplyConnectedSpace, ChartedSpace (EuclideanSpace ℝ (Fin 4)); oM oN orientations
Nonempty (ContinuousMap.HomotopyEquiv M N) ↔
  ∃ (φ : H²(N) ≃ₗ[ℤ] H²(M)) (s : ℤ), (s = 1 ∨ s = -1) ∧
    ∀ x y, intersectionForm M oM (φ x) (φ y) = s * intersectionForm N oN x y
-- B : Matrix (Fin n) (Fin n) ℤ, B.IsSymm, IsUnit B.det:
∃ (M : Type) (_ : TopologicalSpace M) … (o : HomologicalOrientation M _ 4)
  (e : H²(M) ≃ₗ[ℤ] (Fin n → ℤ)), ∀ x y, intersectionForm M o x y = dotProduct (e x) (B.mulVec (e y))
```

The smallest repair states these two theorems on `intersectionForm` (the oriented form of the first, if preferred, with the pairing transported along the homotopy equivalence) and leaves in the bullet only the homeomorphism classification, with the Kirby–Siebenmann invariant as its missing carrier.

## C01 — The third form of §5.4 is headed "In Mathlib's vocabulary for cohomology", but the pinned Mathlib has no cohomology of spaces, cup product or fundamental class

An implementer who looks in Mathlib for these objects finds none: no file of the pinned Mathlib mentions `integralCohomology` or `singularCohomology`. The cohomology, cup product and fundamental class used here are Tau Ceti's (`TopCat.integralCohomology`, `TauCeti.HomologicalOrientation`). "In terms of cohomology" (line 2558) would be accurate.

## C02 — §5.4 cites Donaldson's 1987 paper with no theorem number or page

The citation at line 2548 is the only source given for the statement without simple connectivity, and the References give the journal (J. Differential Geom. 26, 1987) but no locator. The theorem number, or the printed page, would let a reader find the statement.

## C03 — Untouched text: nine supplier gaps stand in `TauCetiRoadmap/FourManifolds/README.md` as on `main`

The README still names nine statements as gaps of its suppliers, for example "gap:top-manifold-cw-type" in the Layer 2 Dependencies; the others concern the controlled K-theory and Whitehead spectra, the Laurent splitting of L-groups, the torus-trick immersion, relative PL in dimension five, low-codimension normal bundles, Marin's stable transversality, the stable classifier of the tangent microbundle and the spherical classifier G/TOP. The change adds none (no added line holds a gap). In a separate pull request each would become a new section at the end of the supplier's layer for its subject, cited from here, or a section of this roadmap where the statement is special to four-manifolds.

## N01 — Untouched text: a locator in §2.3 is a line range of a text extraction

At line 480, as on `main`, "koschorke lines 143–159" cannot be found by a reader who holds the article; its own section or theorem number would serve.

## Verified sound

Previous findings at this head (unchanged since the previous review): R01 not repaired (lines 2605, 2628, 81 unchanged; BauerFurutaInvariants lines 577, 588, 598, 866 unchanged); R02 not repaired (docstring lines 36–40 unchanged); C01, C02, C03, N01 stand as written.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 *Needs:* and Route | BauerFurutaInvariants §3.2 | yes, added by this pull request (README lines 555–589) | yes: `b⁺ = 0` gives `κ·κ + b₂ ≤ 0` for every characteristic κ mod torsion, "No hypothesis is made on π₁(X) or on b₁(X)" | cites FourManifolds §§4.1, 4.2 back (R01) |
| §5.4 *Needs:* and Route | OddUnimodularLatticesAndShadows §4.1, third form | yes, added by this pull request | yes: free rank n, `B x x > 0`, bijective to the dual, `n ≤ B w w` for characteristic w, gives a basis with `B bᵢ bⱼ = δᵢⱼ` | cites no FourManifolds section |
| Layer 5 Dependencies; Summary | the same two sections | yes | yes | as above |
| §5.4 *Needs:* (Tau Ceti) | `unitLattice`, `IsCharacteristicVector`, `HomologicalOrientation.cupPairing` | yes at the pin (`cupPairing` in `Cohomology/Cup/Pairing.lean`) | yes: `cupPairing f k h` is a `BilinForm ℤ` on `integralCohomology k`, `⟨x ⌣ y, f_*[N]⟩` | — |

| Statement | Instances tried | Values computed | Result; change |
|---|---|---|---|
| §5.4 theorem, any π₁ | `#ₙ(−CP²)#(S¹×S³)`; E₈ manifold of §3.7; K3; T⁴ | b₁=1, form `−Iₙ`, diagonal; E₈ even, topological only; K3 `2(−E₈)⊕3H` indefinite; T⁴ form 3H, indefinite, hypothesis fails | pass; R01 is placement only |
| Route: BF §3.2 + Elkies | `−Iₙ`; `−E₈` | κ=Σaᵢeᵢ, aᵢ odd: `−κ·κ=Σaᵢ² ≥ n`, equality at ±1; `−E₈`: κ=0, `0+8>0`, excluded | pass |
| `exists_surjective_intersectionForm_eq_sum` | S⁴; CP², ε=±1; H²=ℤ⊕ℤ/2 with `Q=−aa′` | S⁴: finrank 0, e onto ℤ⁰, both sides 0. CP²: ε=−1 hypothesis `−1≥0` fails; ε=1, e(h)=1, 1=1. ℤ⊕ℤ/2: ε=−1, e(a,t)=a, `−aa′` both sides | pass; surjectivity forces ker e = torsion |
| Lean vs README, binders | `#check @` on both new declarations | theorem keeps T2, compact, `ConnectedSpace`, `IsManifold (𝓡 4) ∞`, ε=±1, semidefiniteness; `intersectionForm` keeps T2, compact, charted | pass |
| Semidefinite ⇒ definite mod torsion | `(−1)⊕(0)` on ℤ² | radical ℤ is not torsion, so not a manifold form: radical = torsion by duality; `Q(x,x)=0` ⇒ x in radical (Cauchy–Schwarz) | pass |
| "exactly 2n elements with Q(x,x)=ε" | n=2, ε=−1 | (±1,0), (0,±1): 4 = 2n, on the torsion quotient | pass |
| "E₈⊕(1), D₁₂⁺ not such forms" | D₁₂⁺ glue `(½)¹²`; E₈⊕(1) | glue norm 12/4=3, odd, minimum 2, no norm-1 vector, so not ℤ¹²; E₈⊕(1): rank 9, two norm-1 vectors < 18 | pass |
| Check: rank < 8 standard | n=7 | `m≡n mod 8`, `0≤m≤n` force m=7=n | pass |
| Check: `(−CP²)#(L(2,1)×S¹)` | Künneth for RP³×S¹ | `H²=H²(RP³)⊗H⁰(S¹)⊕H¹(RP³)⊗H¹(S¹)=ℤ/2⊕0`, Tor term 0; sum gives ℤ⊕ℤ/2; torsion square is torsion in ℤ, so 0 | pass |
| Conventions: characteristic elements of CP² | `k·m ≡ m² mod 2` for all m | m=1 forces k odd; k odd gives `m(k−m)` even for all m | pass |
| R02: "pairing missing" | the two statements of R02 in a copy of the file | both elaborate, `sorry` the only warning | docstring false at this head; R02 |
| C01: "Mathlib's vocabulary" | search of the pinned Mathlib | 0 files with `integralCohomology` or `singularCohomology` | label wrong; C01 |

- Source locators checked against the text: 3. Bauer–Furuta, Corollary 3.9 (arXiv v1, p. 17; bauerfuruta lines 624–630): negative definite form, every characteristic c has `−c² ≥ b₂`, diagonal by Elkies. Elkies, the Theorem (elkies line 168–169): unimodular, no characteristic vector of norm < n, then `≅ ℤⁿ`. Elkies' Introduction, citing both Donaldson papers (lines 11–13). Of the seeded sample only §5.4 lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.HomologicalOrientation.cupPairing` and `cupPairing_apply` (`TauCeti/AlgebraicTopology/Cohomology/Cup/Pairing.lean`), `TopCat.integralCohomology`; the elaborated types of `intersectionForm` and the theorem.
- Cross-roadmap citations resolved: the 4 rows above, with BauerFurutaInvariants lines 577, 588, 598, 866 and SeibergWittenTheory on `main`, line 30.
- Record: no layer, heading or Lean declaration of `main` removed or retitled; nothing changed outside the four folders of this pull request; the head merges with `main` without conflict.
- Dependency check: `depcheck: 53 roadmaps, 187 edges, 0 problem(s)`. It does not see the mutual citation of R01, since BauerFurutaInvariants is in no merge order. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/FourManifolds/Suggested.lean`: no error, 15 `sorry` warnings and no other. One-tactic probe on the new theorem: `simp`, `rfl`, `infer_instance` and `aesop` all fail; `intersectionForm` is the one definition the statement needs.
- Pull request text: title and every paragraph read against the head; the FourManifolds paragraph (§5.4, its two suppliers, §5.3 kept, the declaration on the cup pairing, the Conventions) matches the folder.
- Downstream use: §5.4 Lean form, 5 clauses: closed connected smooth M → Mathlib manifold classes; orientation → `TauCeti.HomologicalOrientation`; the form → `cupPairing` via `intersectionForm`; rank n → `Module.finrank`; isometry mod torsion → surjective `e` with the sum formula.

Overlap check: read TopologicalManifolds, SurgeryTheory, HomotopySpheres, GeometricTopology, TangentialBordism; a search of every open head and of `main` for the definite-form theorem finds it only in this folder. Nothing shared with those five; the one shared object is with BauerFurutaInvariants, a roadmap of this pull request (R01).

Source independence: changed passages only; 6 passages compared with 2 sources (the §5.4 statement, its route, the four forms, the derived statements, the Checks and the Conventions paragraph, against Bauer–Furuta §3 and Elkies), no shared wording beyond formulas; largest share of the change's locators: Bauer–Furuta, 1 of 3; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap states Freedman's classification of closed simply connected topological four-manifolds (Freedman–Quinn 1990) and Donaldson's diagonalisation theorem (Donaldson 1983, 1987). §5.4 is its proof through the Bauer–Furuta stable cohomotopy invariant (Bauer–Furuta 2004) and Elkies' characterisation of ℤⁿ (Elkies 1995). This rests on the README Summary and on bauerfuruta Corollary 3.9.

Scope: mainstream mathematics — the new target is Donaldson's theorem, J. Differential Geom. 26 (1987) (Project Euclid landing page, vol. 26 no. 3, via its DOI), with proof in Bauer–Furuta, Invent. Math. 155 (2004) (the DOI resolves to Springer's Inventiones), and Elkies, Math. Res. Lett. 2 (1995) (arXiv journal reference); no cited author is the pull request's author.

## Not verifiable

- Donaldson, *The orientation of Yang–Mills moduli spaces and 4-manifold topology* (1987): no legal copy of the text was read, so the theorem number asked for in C02 is not supplied here.
- The numbering of Bauer–Furuta in Invent. Math. 155: Corollary 3.9 was read in arXiv v1 only.

## Source issues

- **Misprint** in bauerfuruta at Corollary 3.9, arXiv v1 p. 17: the source attributes the statement for an arbitrary closed oriented four-manifold to Donaldson's 1983 paper; it should be his 1987 paper, reference [7] there, since the 1983 theorem assumes simple connectivity; affects nothing.

## For the human reviewers

- none
