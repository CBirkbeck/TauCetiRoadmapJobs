# Review of MotivesAndAlgebraicCycles (pull request #6633 at 44e033d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `05dde72`. I checked the new §4.21 (the ∞-categorical enhancement of DM_eff(k, R)) and the three list lines added with it. I recomputed each statement and Check, verified the five source locators in Higher Algebra and Cisinski–Déglise at their printed pages, opened the four EnhancedDerivedSheaves sections it cites on `main`, ran the dependency check and elaborated `Suggested.lean`. There are no findings. The mathematics of §4.21 is correct, including the compact-generator argument for cancellation on all objects and the non-surjectivity Check. There are four small corrections: the Cisinski–Déglise citation covers only coefficient subrings of ℚ, the Grothendieck property is credited to §4.3 although §4.3 does not state it, one pointer goes to a coefficient-change functor that §4.6 does not construct, and the `*Needs:*` line misses two inputs. There are also two format notes. Nothing is left for a human to decide.

## C01 — Cisinski–Déglise prove compatibility with the Nisnevich topology only for coefficient subrings of ℚ, but §4.21 uses it for every commutative R

A reader who follows the citation for, say, `R = ℤ/2` (the ring of §4.21's own Coefficients Check) will not find the hypothesis of the model structure proved there. The parenthetical at the end of §4.21's second paragraph, line 1028, says Proposition 5.1.12 and Definition 5.2.16 "apply to Nisnevich sheaves with transfers by their §11.1, p.304".

These two results do hold for any abelian premotivic category compatible with the topology. But the compatibility that §11.1 records (from 10.3.17 and 10.4.2) is for Cisinski–Déglise's sheaves with transfers, and their Part 3 fixes the coefficient ring as a subring Λ ⊂ ℚ (8.0.1, p. 243). Their change of coefficients (9.4.3, p. 285) also stays inside ℚ. For general R the needed compatibility is this roadmap's own §4.3: `Extⁿ(Rtr X, F) = Hⁿ_Nis(X, F)` and its extension to complexes, together with the Nisnevich descent of §4.6.

A clause would fix it: "…which apply to Nisnevich sheaves with transfers with coefficients in a subring of ℚ by their §11.1, p.304; for a general R, compatibility with the Nisnevich topology is §4.3's comparison of Ext with Nisnevich cohomology and §4.6's descent."

## C02 — §4.21 calls ShNisTr k R "the Grothendieck abelian category … of §4.3", but §4.3 does not prove the Grothendieck axioms

EnhancedDerivedSheaves §E1.3 and HA Propositions 1.3.5.9 and 1.3.5.21 all assume a Grothendieck abelian category, so an implementer of §4.21 needs this hypothesis as a target. §4.3 (line 669) proves that a_NisTr is exact, that ShNisTr is abelian and that it has enough injectives. It states neither a generator nor exactness of filtered colimits.

Both follow at once. The Rtr X are sheaves (§4.3) and generate by the Yoneda isomorphism of §4.2. Filtered colimits are a_NisTr applied to objectwise colimits, and a_NisTr is exact. The repair is a clause in §4.21's first sentence: "…of §4.3, which is Grothendieck abelian (Mathlib's `CategoryTheory.IsGrothendieckAbelian`): the Rtr X generate by §4.2's Yoneda isomorphism, and filtered colimits are exact because a_NisTr is."

## C03 — (iii) identifies its functor with "§4.6's derived coefficient change", which §4.6 never constructs

The consumer quotes this identification, so a reader looks in §4.6 for the functor and finds none on the unbounded category. Over an imperfect field there is nothing in §4.6 to compare with. §4.6 only mentions coefficients in two places: in the "functoriality in … coefficients" of the Hom formula for local complexes of `DM_eff,-` over perfect k (line 735), and in a Check (line 746).

Either name the comparison meant, for example "on homotopy categories it is the total left derived functor of `−⊗_R R′` on `D(ShNisTr k R)`, descended to the quotient; over perfect k it restricts to the coefficient functoriality of §4.6 on `DM_eff,-`", or say that (iii) is where this functor on the unbounded category is constructed.

## C04 — The `*Needs:*` line of §4.21 omits two inputs its statements use

As written, the scheduling of §4.21 does not wait for either of them.

- **§4.4.** (iv) and the Cancellation Check use the Tate object `R(1)`, which §4.4 defines. The line reaches §4.4 only through §§4.9 and 4.12.
- **EnhancedDerivedSheaves §E3.3.** (iv) uses the step "so its right adjoint preserves colimits". That is §E3.3's compact-generation criterion for right adjoints (*rightAdjoint_preservesCoproducts_iff*). §E5:presentability.1, the section cited for compact objects, does not state it. The step can be derived in two lines from §E3.2's adjunction and §E5:presentability.1's *compactMappingComparison*, so nothing is unsupported.

The repair is to add §4.4 and EnhancedDerivedSheaves §E3.3 to the line, and §E3.3 to the two appended list sentences at lines 1053 and 2015.

## N01 — The Downstream consumers section does not name MotivicHomotopyAndCobordismDictionary, the roadmap that uses §4.21 (its 11.1–11.2); one sentence there would let a reader of this roadmap find the consumer.

## N02 — §4.21 cites "HA", a key the References do not define (the entry at line 2122 reads "J. Lurie, Higher Algebra"); write "Lurie, Higher Algebra" at first use, or give the entry that key.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.21 definition: localization at `Rtr(X×𝔸¹)[n]→Rtr X[n]` | X=∅; R=0; imperfect k | ∅: map 0→0, no condition; R=0: `D(ShNisTr)=0`, so `DM_eff^∞=0`; Sm k small, so S is a small set over any k | holds | none |
| Local objects = K with all `Hom(Rtr X[n],K)→Hom(Rtr(X×𝔸¹)[n],K)` bijective | K = constant R; K = additive functions | R: `H⁰=R^{π₀X}` on X and X×𝔸¹, higher Nisnevich cohomology 0 on normal schemes, so local; additive: `O(X)≠O(X)[t]`, so not local | holds | none |
| Kernel = localizing subcategory generated by the cones | k=ℚ, R=ℤ, cone of `ℤtr(𝔸¹)→ℤ` | cone `≃K[1]`, K≠0 (`[0]−[1]` at Spec ℚ), killed; S closed under all shifts, so the kernel is stable and colimit-closed | holds | none |
| Homotopy category = §4.6 unbounded DM_eff | — | `h D∞(A)=D(A)` (§E1.3); Verdier quotient by the localizing subcategory of §4.6, third paragraph | holds | none |
| Descent model structure (CD 5.1.12) | compared with CD 5.1.11–5.1.13 | generating cofibrations `Sⁿ⁺¹M(X)→Dⁿ M(X)`; weak equivalences are quasi-isomorphisms; proper symmetric monoidal; `Rtr X[n]` cofibrant: all match | holds; source covers Λ⊂ℚ | C01 |
| 𝔸¹-localization is tensor-compatible | Y arbitrary; Y=∅ | `(Rtr(X×𝔸¹)→Rtr X)⊗Rtr Y` is the projection for X×Y, in S; Y=∅ gives 0→0 | holds | none |
| (i) unit and tensor | point; two-point S | `M(point)=R`; `M(S)⊗M(S)=M(S×S)=R⁴`; `⊗M(point)` changes nothing | holds | none |
| (ii) motive functor | ∅; square with U=X; U=∅ | `Rtr ∅=0`; U=X: `0→Rtr V→Rtr X⊕Rtr V→Rtr X→0` split exact; U=∅ forces V≅X | holds | none |
| (iii) coefficient change | ℤ→ℤ/2 on ℤ/2; R→0; ℤ→ℤ/4→ℤ/2 | `ℤ/2⊗ᴸℤ/2=[ℤ/2 →0→ ℤ/2]`, `H⁰=H⁻¹=ℤ/2`; target 0 for R→0; `ℤ/2⊗_{ℤ/4}(ℤ/4⊗M)=ℤ/2⊗M` | holds | C03 |
| (iv) `−⊗R(1)` fully faithful, perfect k | `M(𝔾_m)=R⊕R(1)[1]`; compact generator c | `M(X×𝔾_m)[−1]=M(X)[−1]⊕M(X)(1)`, compact; `Hom(c,G⊕y)=⊕Hom(Fc,y)=Hom(c,⊕Gy)` | holds | C04 |
| Cancellation Check: not essentially surjective | connected smooth X; R=ℤ; R=0 | `Hⁿ_Nis(X×𝔾_m,R)=Hⁿ_Nis(X,R)` (R in degree 0, else 0), so `Hom(M(X)(1),R[n])=0`; `Hom(R,R)=R≠0`; R=0 excluded | holds | none |
| Localization Check: zero map | X≠∅, R≠0 | zero map M(X)→M(X) invertible iff M(X)=0; `Hom(M(X),R)=R^{π₀X}≠0` | holds | none |
| ShNisTr k R Grothendieck abelian | — | generators Rtr X (Yoneda, §4.2); exact filtered colimits via exact a_NisTr; true, but not stated in §4.3 | holds, unstated | C02 |
| HA locators (author PDF, 18 Sep 2017) | printed pages | 1.3.5.9: D(A) stable, p.125; 1.3.5.21(1): D(A) presentable, p.129; both for Grothendieck abelian A | correct | none |
| CD locators (arXiv v4 = 2019 book) | printed pages | 5.1.12 p.171; 5.2.16 p.190, `Deff_A1(A)=D(A)[W_A1⁻¹]`; §11.1 opens p.304 | correct | C01 |
| Added list lines 1053, 2015, 2122 | against §4.21's `*Needs:*` and the E-sections | the four sections named are those of the `*Needs:*` line; the descriptors match E1.3, E3.2, E5:abstract.3, E5:presentability.1; HA pages verified | true; no statement or instruction | none |
| Headline: perfect-field cancellation (§4.9), extended by (iv) | compact objects | §4.9 gives full faithfulness on the unbounded compact subcategory (line 814); (iv) supplies the colimit extension | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.21 | EnhancedDerivedSheaves §E1.3 | yes (on `main`, untouched by this pull request) | yes: D∞(A) for Grothendieck abelian A via HA's injective model, stable, Dwyer–Kan localization at quasi-isomorphisms | its presentability statement is for ringed sites; for general A §4.21 cites HA 1.3.5.21 |
| §4.21 | EnhancedDerivedSheaves §E3.2 | yes | yes: S-local objects for a small set S in a presentable C form a presentable category with an accessible left adjoint; adjoint functor theorem | — |
| §4.21 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes: tensor-compatible localization and the monoidal model localization (pushout-product and unit axioms) | supplied there by BordismFormalGroups F6.5 |
| §4.21 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes for compact objects and compact generation | the right-adjoint criterion of (iv) is §E3.3 (C04) |

- Source locators checked against the text: 5 (HA 1.3.5.9, 1.3.5.21; CD 5.1.12, 5.2.16, §11.1). I also read CD 8.0.1, 9.4.3 and Introduction D.3 for the coefficient convention.
- Library code opened at the pin: Mathlib `CategoryTheory/Abelian/GrothendieckAxioms/Sheaf.lean` (`IsGrothendieckAbelian` for `Sheaf J A`, AB5 through the sheafification adjunction) and `CategoryTheory/Abelian/GrothendieckCategory/Basic.lean` (`IsGrothendieckAbelian.of_equivalence`). Neither pinned library has finite correspondences or sheaves with transfers.
- Cross-roadmap citations resolved: 4 cited plus §E3.3, all on `main`. MotivicHomotopyAndCobordismDictionary's contract for §4.21 (its supplier list) matches (i)–(iv) clause by clause; "elementary distinguished" there is the same notion as "upper distinguished" here.
- Downstream use: MotivicHomotopyAndCobordismDictionary 11.1 (the effective motive functor into `DM_eff^∞`), 4 clauses: presentably symmetric monoidal stable `DM_eff^∞` → §4.21 (i); symmetric monoidal M on Sm k with descent and 𝔸¹-invariance → (ii); coefficient change → (iii); cancellation on all objects → (iv).
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: only `sorry` warnings (lines 88, 102, 118, 141). The diff does not touch `Suggested.lean`, and no ∞-categorical carrier makes §4.21 statable at the pins.
- Record: README at `05dde72` against head shows 0 layers or items removed and 0 retitled. Two old lines grew at their ends. 4.21 is the next free id, and the base README never mentions it.
- Overlap: #5417 merges cleanly with this pull request. EnhancedDerivedSheaves §E5:presentability.7 is added by both #5451 and this pull request (the second to merge renumbers), which falls to EnhancedDerivedSheaves' own review; nothing in this folder depends on it.
- Seeded sample: none of the 15 targets falls in the changed or affected passages, so none was rechecked. The other headline theorems (Jannsen, coalgebra and Tannakian reconstruction, Katz–Messing case) are untouched.

Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves, and also MotivesAndAlgebraicCyclesPartII (the only other roadmap with an ∞-categorical motivic category). Nothing is shared. The ∞-categorical Nisnevich DM_eff(k, R) with transfers is owned here (§4.21). PartII's `DM_et(k, ℤ)` (étale, transfer-free) and `Deff_mot(X)` (arc-stacks) are other objects.

Source independence: changed passages only. I compared 5 passages with 2 sources (HA 1.3.5.9/1.3.5.21; CD 5.1.11–5.1.12, 5.2.15–5.2.16, 11.1 opening) and found nothing shared beyond forced terms ("Grothendieck abelian category", "proper symmetric monoidal model category"). Largest share in the changed text: CD19, 3 of 5 locators. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 4 builds Voevodsky's DM_eff(k, R) (MVW; Voevodsky, Cancellation theorem). §4.21 gives its presentable ∞-categorical form as in Cisinski–Déglise (2019, §11.1), on which MotivicHomotopyAndCobordismDictionary's motive functor SH(k) → DM(k, R) rests. The roadmap's headlines are Jannsen (1992) and Nori/Tannakian reconstruction (Deligne–Milne). Basis: the README's summary and references.

## Not verifiable

- none

## Source issues

- **Gap** in CisinskiDeglise at Introduction, D.3 (printed p. xxxviii): the source says Section 11 defines DM_Λ for an arbitrary coefficient ring Λ, while Part 3 fixes Λ as a subring of ℚ (8.0.1, p. 243; 9.4.3, p. 285); it should state that restriction or give the extension to arbitrary rings; affects nothing.

## For the human reviewers

- none
