# Review of PivotalSpherical (pull request #6418 at 55505f6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `5ab20c2`. The change is one paragraph added to 6.8, which puts the braiding of a braided fusion category on its pivotalization, makes the forgetful functor braided and names the ribbon twist upstairs; the mathematics is correct (the compatibility reduces to the double-dual functor being braided, and the ribbon claim is 10.1 applied to what 6.8 already proves), and it is the construction of EGNO Definition 8.23.6 for the `ℤ/2ℤ`-action by the double dual. Accepted: no finding, four small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The new paragraph of 6.8 uses 10.1 and the braided and balanced library carriers, and the `*Needs:*` line of 6.8 lists none of them

An implementer reading the `*Needs:*` line of 6.8 (line 416) sees 6.2, 6.7, the pivotalization APIs and Layer 3, and cannot tell that the last third of the section rests on a later layer. "The spherical pivotal structure yields its ribbon twist" (line 411) is 10.1 applied to the pivotalization, whose hypotheses (abelian, `k`-linear, finite semisimple, finite-dimensional Hom spaces, scalar endomorphisms of simples) are exactly what the second paragraph of 6.8 proves; the twist itself is `TauCeti.balancedOfBraidedPivotal`, and the braiding and the braided forgetful functor are Mathlib's `BraidedCategory` and `Functor.Braided`. Layer 10 needs only Layer 2, so the forward reference creates no cycle.

Add to the `*Needs:*` line: "for the braided paragraph, 10.1 (a forward reference, no cycle), Mathlib `BraidedCategory` and `Functor.Braided`, and `TauCeti.balancedOfBraidedPivotal` of the Layer 10 supplier contracts"; the Dependencies paragraph of Layer 6 (line 520) would then name Layer 10 for that paragraph only.

## C02 — The braiding on the pivotalization is stated without a locator, although the cited literature has it

Every other statement of 6.8 carries its source; the new paragraph (lines 406–414) has none, so a reader cannot tell a published construction from one devised here. It is published: [EGNO] §7.21 (p. 180) describes the pivotalization as the equivariantization of `C` under the `ℤ/2ℤ`-action by the double dual ([DGNO] Remark 2.10 says the same), and [EGNO] Definition 8.23.6 with the paragraph after it (p. 251) states that for a braided action the braiding extends to the equivariantization and the forgetful functor is braided.

Add at the head of the paragraph "([EGNO] Definition 8.23.6 and the paragraph after it, p. 251, applied to the `ℤ/2ℤ`-action of §7.21, p. 180.)", and §8.23 to the [EGNO] entry of the References.

## C03 — The step that makes the braiding a morphism of the pivotalization is that the double-dual functor is braided, and the paragraph names it only through its ingredients

"Verify that it intertwines the double-dual comparison maps, using the double-dual tensorator, braiding naturality and the monoidal fourth-dual isomorphism" (lines 407–409) lists three inputs, but the one statement the verification needs is not among the named targets. For objects `(X, f)`, `(Y, g)`, naturality of the braiding moves `g ⊗ f` across `β_{X,Y}`, and what remains is

    (β_{X,Y})ᘁᘁ ∘ μ_{X,Y} = μ_{Y,X} ∘ β_{Xᘁᘁ,Yᘁᘁ}

with `μ` the double-dual tensorator: the double-dual functor is a braided monoidal functor. The fourth-dual isomorphism does not enter (the equation `f ≫ fᘁᘁ = radfordIso` is not used). At the pin I found no braided structure on `doubleRightDualFunctor` (searched `TauCeti/CategoryTheory/Monoidal/Rigid` and `Monoidal/Pivotal`; `Pivotal/Pivotalization.lean` has no braiding), so this is work of the section.

State it as the first step: "Prove that `doubleRightDualFunctor C` is braided for the double-dual tensorator; with naturality of the braiding this makes `β_{X,Y}` a morphism of the pivotalization", and drop "and the monoidal fourth-dual isomorphism" from that sentence or say where it is used.

## C04 — The description does not say that this roadmap, which is on `main`, is revised

The description speaks of the new roadmaps and says "It extends the existing finite-tensor and braided/modular owners"; PivotalSpherical is neither, and its only mention of the change is "Generic Vafa and spherical-cover targets have one owner", which does not name the owner. A reader of the description does not learn that 6.8 of PivotalSpherical gains the braided pivotalization. Add: "PivotalSpherical §6.8 (on main) gains one paragraph: the braiding on the pivotalization of a braided fusion category, the braided forgetful functor and the ribbon twist; no section, layer or Lean declaration is added or removed. BraidedFusionAndModularData §4.1 consumes it."

## N01 — "finite-monodromy arguments" is not a term the roadmap defines

In line 413, "a finite spherical braided cover for finite-monodromy arguments" names its use by a phrase found nowhere else in the README. Say what is meant: "for proofs that twists and double braidings have finite order (the Anderson–Moore–Vafa theorem, [EGNO] Theorem 8.18.1) in a braided fusion category with no pivotal structure".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.8 (new): the braiding of `C` is a morphism `(X,f)⊗(Y,g) → (Y,g)⊗(X,f)` | general `(X,f)`, `(Y,g)`; pointed `Vec(C₂)` with `c(g,g) = i` | general: reduces by naturality to `βᘁᘁ ∘ μ = μ ∘ β` on double duals; pointed: braiding is a scalar `i`, commutes with `±1 ⊗ ±1` | true | C03 |
| 6.8 (new): forgetful functor braided and faithful | `Vec(C₂)`, semion braiding | pivotalization is `Vec(C₂×C₂)` with pulled-back bicharacter; `forget_μ = 𝟙` at the pin; faithful instance at the pin | true | none |
| 6.8 (new): spherical structure yields a ribbon twist | semion: `θ_(g,ε) = ε·i`; all four objects self-dual | `θ_{X*} = θ_X` trivially; balancing `(g,+)⊗(g,+)`: `1 = i·i·(−1)`; `(g,+)⊗(g,−)`: `−1 = i·(−i)·(−1)` | true; hypotheses of 10.1 supplied by 6.8 | C01 |
| 6.8 (new): double braidings compared under forgetting | `(g,+)`, `(g,−)` in the semion case | upstairs `i² = −1`, downstairs `c(g,g)² = −1` | true | none |
| 6.8 (sampled, untouched statement): pivotalization, sphericality, `dim = 2 dim C` | `Vec` over `ℂ` | two classes `(𝟙, ±1)`, dimensions `±1`, sum of squares `2 = 2·1`; EGNO Remark 7.21.11 gives the same | true | none |
| consumer's use: finite order descends from the pivotalization | braided fusion `C` over `ℂ` | every simple has two lifts, forget is faithful and braided, so `(β²)ⁿ = 𝟙` upstairs gives it downstairs | true | none |

Downstream use: BraidedFusionAndModularData §4.1 (finite order of double braidings in a complex braided fusion category), 4 clauses: finite spherical fusion cover → 6.8 paragraphs 1–3; braiding upstairs → 6.8 new paragraph; ribbon twist → 10.1 via 6.8; faithful braided forgetful functor, lifts of simples → 6.8 new paragraph and its two-lift classification.

- Source locators checked against the text: 4 for 6.8 (EGNO Definition 7.21.9, Corollary 7.21.10, Remark 7.21.11, printed p. 181, `egno` lines 9023–9029; ENO04 Corollary 7.6, `eno04` line 505), plus EGNO Definition 8.23.6 (`egno` lines 12597–12603, printed p. 251) and DGNO §2.4.4 and Remark 2.10 (`dgno` lines 455–471) for the new paragraph. Of the seeded sample only 6.8 lies in changed or affected text.
- Library declarations opened at the pin: `TauCeti.Pivotalization`, its `forget` faithful and monoidal instances, `forget_μ`, `pivotalIso`, `exists_two_lifts_of_bijective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.lean`); `drinfeldNatIso` (`Monoidal/Rigid/Drinfeld.lean`); no braiding on the pivotalization and no braided structure on the double-dual functor found.
- Cross-roadmap citations: the changed section cites no other roadmap on its `*Needs:*` line, so there is no table of supplier citations; the consumers' citations of §6.8 (BraidedFusionAndModularData §§4.1–4.3, BasedRingsAndFusionGradings §4.2 at this head, GeometricBraidedFunctorsAndSemisimplicity at its open head) resolve to the section and its new paragraph.
- Record: the README at the merge base against the head: 10 lines added, none removed; 9 layers, every id and heading kept; no Lean declaration changed.
- Changes outside the folder: only the nine other roadmap folders of this pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`. `Suggested.lean` (unchanged from `main`) elaborates with 20 `sorry` warnings and nothing else.

Overlap check: read OcneanuRigidity, PresentationsOfMonoidalCategories, BraidedFusionAndModularData (on main and at this head); the pivotalization and now its braiding are owned here and only cited there (BraidedFusionAndModularData §4.1 owns the finite-order theorem and consumes §6.8); TuraevViroStateSum's "spherical extension" is a different object; the two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 4 passages compared with 3 sources (egno, dgno, eno04), none shared; largest share egno, 19 of 46 bracketed citations; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 6 is the proof of Etingof–Nikshych–Ostrik (2005, Theorem 2.3) that the global dimension of a fusion category is nonzero in characteristic zero, through their Radford-type theorem (2004) and the pivotalization; the new paragraph is the braided equivariantization of EGNO (2015) §8.23. README summary and `eno`, `eno04`, `egno`.

Scope: mainstream mathematics — the added target is EGNO, Tensor Categories, AMS Math. Surveys and Monographs 205 (2015), Definition 8.23.6 with §7.21 (title page read), and DGNO, Selecta Math. 16 (2010), Remark 2.10 (venue from EGNO's bibliography); no cited author matches the pull request's author; it serves the Anderson–Moore–Vafa theorem.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
