# Review of TensorGroupActionsAndEquivariantization (pull request #7101 at cac7212)
**Verdict:** accepted

**Summary.** The previous ownership finding is repaired: §5.1 owns scalar extension for arbitrary field extensions, while the descent assertions retain their finite Galois hypotheses. The notation correction in §5.5 is also repaired, with no new mathematical defect in the changed passages. Accepted with one small correction to the description, no format notes, and no outstanding question for human reviewers.

## C01 — The description's fingerprint count contradicts the revised record

The description's paragraph beginning “BasedRingsAndFusionGradings #6418 supplies” reports “2 editorial, 0 strengthened, 0 unclassified, 0 problems” as part of its check account at the new head. The record in `goals/fingerprint-changes/TensorGroupActionsAndEquivariantization-a36f7da7.toml` now correctly classifies §5.1 as strengthened and §5.5 as editorial. Replace that count with “1 editorial, 1 strengthened, 0 unclassified, 0 problems”, consistent with the description's preceding ownership paragraph.

## Previous findings

- R01 — repaired: README §5.1, lines 902–928, assigns the construction and universal property to this section for arbitrary field extensions; FusionCategoriesOverArbitraryFields §2.1 consumes them. The fingerprint is strengthened.
- C01 — repaired: README §5.5, lines 1093–1098, writes `L ⊗_K End(Ŝ) ≅ L ⊗_K Δ` and explicitly translates the consumer's notation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.1 scalar-Hom construction and universal property | D = finite-dimensional ℚ-vector spaces; L = ℚ(t); rank one | Hom(ℚ,ℚ)⊗L = L = Hom_L(L,L); F_L(2⊗t)=2t; restriction gives F_L(2⊗1)=2 | infinite extension allowed | none |
| §5.1 extension of functors and natural transformations | arbitrary pure tensors f⊗a, g⊗b; natural α | F_L((g∘f)⊗ab)=abF(g)F(f)=F_L(g⊗b)F_L(f⊗a); naturality becomes aα_YF(f)=aG(f)α_X | no separability or finiteness used | none |
| §5.1 induced monoidal, braided and rigid structures | rank-one vector spaces over ℚ(t); idempotents p=0,1 | tensor scalars t(t+1)=t²+t; flip twice=1; snake composites on summands equal p=0,1 | preserved under scalar extension and completion | none |
| §5.1 inseparable extension boundary | K=𝔽₂(t), L=K(u), u²=t; D=finite-dimensional L-vector spaces | L⊗_K L=L[ε]/(ε²); ε=u⊗1−1⊗u≠0, ε²=0; End of extended generator is nonsemisimple | construction exists; semisimplicity not asserted here | none |
| §5.1 canonical semilinear action | ℂ/ℝ, σ=conjugation; f=1, a=i; also L=K | T_σ(i)=-i=σ(i)T_σ(1); T_σ²(i)=i; trivial extension gives T_1=1 | Galois clause retains its scope | none |
| §5.1 semisimplicity and finite simple classes | Rep_ℝ(C₃) extended to ℂ | End(rotation)⊗ℂ=ℂ⊗_ℝℂ=ℂ×ℂ; simple counts 2→3; all resulting simple endomorphisms ℂ | separable extension preserves semisimplicity, not simple count | none |
| §5.1 module-object comparison | D=finite-dimensional real vector spaces, L=ℂ, X=ℝ | End_(D_(ℂ))(ℂ)=ℂ=End_D(ℝ)⊗ℂ; separability idempotent e=(1⊗1−i⊗i)/2 has e²=e, μ(e)=1 | finite Galois hypothesis retained | none |
| §5.5 corrected algebra and nonsplit index | Rep(C₃), K=ℚ, L=ℚ(√2) | Δ=ℚ(ζ₃); L⊗_KΔ=D=ℚ(√2,ζ₃), both L-dimension 2; ind(D)=ind(Δ)=1, m=1 | algebra and index convention agree | none |
| §5.5 corrected algebra with nontrivial multiplicity | ℂ/ℝ, quaternionic descended simple | ℂ⊗_ℝℍ=M₂(ℂ); both ℂ-dimension 4; ind(ℍ)/ind(ℂ)=2/1=2=m | agrees with §5.5(c) | none |

Rows for untouched statements stand as in the previous review of `77eb0e8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | TannakianCategories §4.1 | yes, on main, lines 514–530 | yes: module objects, Hom comparison and separable tensor structure | general additive scalar-Hom construction remains local |
| 5.1 | FusionCategoriesOverArbitraryFields §2.1 | yes, lines 162–211 | yes: consumes §5.1; constructs algebra models and Deligne products | consumer comparison, not a supplier need |
| 5.5 | FusionCategoriesOverArbitraryFields §§2.2–2.3 | yes, lines 213–249 | yes: Wedderburn multiplicity and Grothendieck decomposition comparisons | notation now translated explicitly |

- Sources: 3 locators reopened, EGa arXiv v2 §3.1 and Remark 3.2, pp. 4–5, and Example 3.10, pp. 10–11; the seeded sample intersects the changes in §§5.1 and 5.5 only. The additive generality follows from the stated tensor-Hom and Karoubi route, not an attribution of that generality to EGa.
- Pinned library: Mathlib `CategoryTheory/Idempotents/FunctorExtension.lean:221`; Tau Ceti `CategoryTheory/Linear/Karoubi.lean:99,117`, `CategoryTheory/Monoidal/Envelope/Karoubi/Basic.lean:121` and `Rigid.lean:184` supply the universal equivalence and linear, monoidal and rigid completion structures.
- Cross-roadmap citations: 3 resolved above; no supplier added to this folder, and no dependency on its new consumer. No section, layer or Lean declaration removed or renumbered.
- Automatic checks: all passed, including the targeted build and supplier-gap check; none set aside. Dependency rerun: `depcheck: 168 roadmaps, 1151 edges, 0 problem(s)`. Section rerun: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: unchanged `Suggested.lean` elaborated successfully with three `sorry` warnings only; a separate `#check @name` probe for all five actual declarations also passed, with no missing binder or changed signature.
- Fingerprints: §5.1 strengthened, §5.5 editorial, both read correctly by the check; compared §5.5 against main and found no changed obligation. `core = true` present; outside-folder diff empty after excluding the other named roadmap and record.
- Filed text: none found.

Overlap check: read FusionCategoriesOverArbitraryFields §§2.1–2.3 and TannakianCategories §4.1; reread the scope of ConcreteFusionCategories, FusionExtensionsAndBrauerPicard and BraidedFusionAndModularData, which own no new scalar-extension target. The scalar-Hom construction belongs to §5.1 here; its consumer imports it. Tannakian module objects belong to TannakianCategories §4.1. BraidedFusionWittAndCores and FiniteTypeAVOARealization stand as in the review of 77eb0e8; no changed layer affects those comparisons. The ownership search across open heads and main found no additional owner of the changed construction.

Source independence: changed passages only; 3 mathematical passages compared with 1 source (EGa §3.1, Remark 3.2 and Example 3.10), no copied expression; ownership and notation checked against the cited roadmaps. No locator or layer added, removed or reordered; the previous locator-share and arrangement assessment stands (EGa largest in Layer 5; independent arrangement).

Research link: Layer 5 is the descent and forms theory of Etingof–Gelaki (IMRN 2012) §3, Propositions 3.5 and 3.8, used there to classify forms and fields of definition of fusion categories; its Tannakian case is the descent of Deligne–Milne as TannakianCategories §4.3 states it. Rests on the README's locator lines and the EGa text read.

Scope: mainstream mathematics — the new layer states the Galois descent and forms theory of Etingof–Gelaki, IMRN 2012 no. 13, 3040–3063 (Crossref-verified, DOI 10.1093/imrn/rnr119), with abelian-category descent as in Sosna, Appl. Categ. Structures 22 (2014) (Crossref-verified); no notion is the author's own.

## Not verifiable

- The published IMRN text of EGa was not read; the checked locators are those of arXiv v2, which the README names.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
