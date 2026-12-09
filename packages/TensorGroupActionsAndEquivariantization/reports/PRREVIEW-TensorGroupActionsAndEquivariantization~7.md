# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at b7b6210)

**Verdict:** needs changes

**Summary.** Changes are needed, on an incremental re-review of 124 changed lines since `f4346a3`. The new sections 0.3–0.4 and Layer 4 are mathematically sound where they were computed and their locators into Kirillov–Ostrik and Huang–Kirillov–Lepowsky are right, but there is one finding: Layer 4 states the vertex-algebra comparison for a module category that need not be rigid or have finitely many simple objects, while the local-module category it refers to (0.3) is built only for a fusion category. There are three small corrections and two format notes, none blocking, and two points for the human reviewers.

## R01 (P2) — Layer 4 states the comparison of [HKL] Theorems 3.2 and 3.4 for a category on which 0.3 does not define local modules

An implementer of Layer 4 cannot write the statement "A-VOA modules are the local C-algebra modules" against 0.3: the category `C_A^loc`, the twist and the condition `θ_A=id` exist there only when C is fusion and ribbon, and the C of Layer 4 is not.

Section 0.3 opens (line 88) "take C to be a complex fusion category with a specified braiding", and its third paragraph requires "a specified ribbon structure on C". Layer 4 (lines 293–299) takes C to be the module category of V under the hypotheses of [HKL] Theorem 3.2: V simple, complete reducibility, nonnegative real weights, the vacuum condition, `dim V(0)=1`. Those hypotheses include neither finitely many irreducible modules nor rigidity; the README itself adds both only for Theorem 3.5 (lines 308–310), and [HKL] says before Theorem 3.2 (p. 10) that the twist is used on a module category that need not be rigid. So for Theorems 3.2 and 3.4 as stated, "its braided category of local modules from 0.3" (line 288) names an object 0.3 does not construct.

The smallest change keeps the generality of the source: state the first two paragraphs of 0.3 (right modules, locality, the relative tensor product, the descended braiding) for a ℂ-linear semisimple abelian braided monoidal category with finite-dimensional Hom spaces and simple unit, with no rigidity and no finiteness of simple classes, and take the twist as a balancing rather than a ribbon structure (`TauCeti.BalancedCategory` at the pin asks only for a braided monoidal category); the proofs of [KO] Theorems 1.5 and 1.10 use only the module axioms and the quotient. Keep "fusion" and "ribbon" for the rigid paragraph ([KO] Theorems 1.15, 1.17, 3.3) and for [HKL] Theorem 3.5. Alternatively restrict Layer 4 to V with finitely many irreducibles and rigid C, and say that this is narrower than Theorems 3.2 and 3.4.

## C01 — The overview and the supplier contracts describe the roadmap before 0.3–0.4 and Layer 4

The guide to the layers in the opening overview ends "Layer 3 gives the braided G-crossed comparison and its centralizer consequences" (lines 18–21): it mentions neither local modules nor Layer 4, and names no vertex-algebra supplier. Under the supplier contracts, the BraidedFusionAndModularData and PivotalSpherical entry says "Use braidings, Müger centralizers and nondegeneracy in Layer 3" although 0.3 now uses the braiding and the ribbon structures; the TensorMoritaAndCentres entry says "in 1.3 and Layer 2" although 0.3 cites its §0.1; and VertexOperatorAlgebrasAndTensorCategories, which Layer 4 names in its `*Needs:*` line, has no `### From` entry saying what is assumed of its Layers 8–10 (and of the Layers that define a vertex operator algebra, its modules and the twist, which the statement of Layer 4 also uses). One sentence in the overview and one line in each of the three contracts would bring them in step.

## C02 — "braiding from BraidedFusionAndModularData §0.1" cites a section that supplies centralizers, not the braiding

In the `*Needs:*` line of 0.3 (lines 108–109). At its head, §0.1 of that roadmap is "Centralizer structure" (the centralizer `D'`, its closure properties, the transparent centre), and its conventions say it uses the existing braided API. The braiding 0.3 needs is Mathlib's `CategoryTheory.BraidedCategory`; the transparency of A mentioned in the second paragraph is what §0.1 supplies. Likewise "the specified ribbon/duality structures of BraidedFusionAndModularData" (line 123) has no section: the carriers are `TauCeti.BalancedCategory` and `TauCeti.RibbonCategory`, from PivotalSpherical Layer 10. Cite those.

## C03 — The description says the dependencies are unchanged, but Layer 4 names a new supplier

The description reads "Existing hard dependencies are unchanged" and "The existing VOA roadmap owns its analytic vertex-tensor suppliers". Layer 4 cites VertexOperatorAlgebrasAndTensorCategories §§8–10 as a supplier of the conditional comparison; that roadmap is not on main but a new roadmap in an open pull request, and it is absent from the description's list of suppliers still open. A sentence that would be right: "Layer 4 adds one conditional supplier, VertexOperatorAlgebrasAndTensorCategories Layers 8–10 (a new roadmap, still open); sections 0.1–3.2 and 0.3–0.4 do not depend on it."

## N01 — Layer 4 is titled by a source's authors

"HKL tensor-category interface" names the layer after a paper. A title by its mathematics would be, for example, "vertex operator algebra extensions and local modules".

## N02 — Two `*Needs:*` lines now reach further than they mean

2.1 lists "Layer 0" and 3.1 "Layers 0–1"; Layer 0 now contains 0.3–0.4, which need a braiding, BraidedFusionAndModularData and (for 0.4) section 1.1, none of which 2.1 uses. Writing "§§0.1–0.2", as 1.1 now does, keeps an implementer of 2.1 from waiting on the local-module sections.

## Previous findings

- C01 — repaired: the description now reads "The full PR adds README.md, Suggested.lean and metadata.toml; this extension changes only README and the module docstring", which agrees with the diff. (The previous report had no finding R01, R02, ….)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.3 locality, right-module form | [KO] Def. 1.8 `μ_V R_{V,A} R_{A,V} = μ_V`; `λ = ρ c_(A,X)` | `λ c_(X,A) c_(A,X) = ρ c_(A,X) c_(X,A) c_(A,X) = ρ c_(A,X) = λ` when ρ is local | conventions agree | none |
| 0.3 left action `ρ_Y c_(A,Y)` against Conventions and 2.1 | A central through the braiding, `β X = c_(A,X)` | `γ_X = (β X).inv`, so `ρ γ_X⁻¹ = ρ c_(A,X)`: the same left action as 2.1 | consistent | none |
| 0.3 rigid paragraph | [KO] Def. 1.11, Thms 1.15, 1.17, 3.3 | source: pairing `ε_A μ` nondegenerate, `dim_C A ≠ 0`, `θ_A = id`, C rigid; README lists the same four and haploidity for `ε_A` | hypotheses match | none |
| 0.4 induced action and compatibility equation | types; G trivial; A = 1 | `T_g(X)⊗A → T_g(X)⊗T_g(A) → T_g(X⊗A) → T_g(X)`; `u_g` a module map ⇔ `u_g T_g(ρ) J = ρ(u_g⊗a_g)` ⇔ ρ equivariant in `C^G` | both sides give one equation | none |
| 0.4 `(C_A^loc)^G ≃ (C^G)_(A,a)^loc` | C = Vec, G acting on a finite set S, A = Fun(S); S = G; A = 1 | left: G-equivariant S-graded spaces; right: Fun(S)-modules in Rep(G), the same; S = G gives Vec on both; A = 1 gives `C^G` on both | holds | none |
| 1.1 ordinary braiding on `C^G` | Vec with trivial action | `Rep(G)` with the flip; `c_{X,Y}` equivariant because each `T_g` is braided | holds | none |
| Worked example, nontransparent regular algebra | `D = Z(Vec_{ℤ/2})`, `A = 1⊕e` | modules: `A`, `m⊕f`; `m` has double braiding −1 with `e`, so only `A` is local; neutral component of the grading is `A`; centralizer `{1,e}` de-equivariantizes to Vec | local = neutral part | none |
| Layer 4 against [HKL] Thms 3.2, 3.4, 3.5 | hypotheses side by side | 3.2: five hypotheses, no finiteness, no rigidity; 3.5 adds simple algebra, finitely many irreducibles, rigid C; README lists the same | statement matches the source; 0.3's C does not | R01 |

The rows for untouched statements stand as in the previous review, of `f4346a3`.

- Source locators checked against the text: 11. [KO] Theorems 1.5, 1.10, 1.15, 1.17, 3.3, Definitions 1.8, 1.11, Remark 1.9 (KO lines 255, 324, 423, 496, 634, 313, 359, 315); [HKL] Theorems 3.2, 3.4, 3.5 (HKL lines 334, 517, 528). The seeded targets 0.3 and 0.4 lie in the changed text; 0.4 has no locator (it is stated as the roadmap's own theorem).
- Library declarations opened at the pin: `TauCeti.BalancedCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced.lean`), `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`); no local-module carrier found in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved at open heads: TensorMoritaAndCentres §0.1 "Relative algebra tensor products" (exists); BraidedFusionAndModularData §0.1 "Centralizer structure" (exists, cited for the wrong thing: C02); VertexOperatorAlgebrasAndTensorCategories Layers 8, 9, 10 (exist; that roadmap does not cite this one and states no HKL comparison). PivotalSpherical Layer 10 on main.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`); nothing to `#check` and nothing to probe for padding. No `set_option`, no change outside the folder.
- Headlines: the new equivalence of 0.4 needs `C^G` as a braided monoidal category and the local-module category, neither at the pins, as the module docstring says; nothing statable is absent.
- Pull request text: one sentence out of step (C03); the rest agrees with the head.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, VertexOperatorAlgebrasAndTensorCategories (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main); local modules over a commutative algebra, their braiding and their equivariantization appear in none of them and are owned here; the balanced and ribbon carriers are PivotalSpherical's (Layer 10); the vertex tensor category is VertexOperatorAlgebrasAndTensorCategories' (Layers 8–10); the earlier owners stand.

Source independence: changed passages only; 5 passages compared with 2 sources (KO, HKL), none shared beyond lists of hypotheses the mathematics forces; largest share EGNO, 21 of 44 locators; the diff adds Layer 4, so the contents were compared again with EGNO: Layer 4 and 0.3–0.4 correspond to no section of it, independent.

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3); sections 0.3–0.4 and Layer 4 are the local modules of Kirillov–Ostrik 2002 and the extension theorems of Huang–Kirillov–Lepowsky 2014 (Theorems 3.2–3.5). Rests on EGNO, DGNO, KO, HKL, all read.

## Not verifiable

- The "`1/dim_C(A)` normalization" of evaluation and coevaluation in 0.3: in [KO] it is carried by figures (Figure 11 and the display in the proof of Lemma 3.4), which the text read does not reproduce.
- The description's statements about hosted CI runs and about how the text was prepared: not opened; the worker's targeted build of this head passed.
- Agreement of the arXiv numbering of [KO] (v3) with the printed Adv. Math. version: the README cites the arXiv version it names.

## Source issues

- **Gap** in KO at Theorem 3.3 and Lemma 3.4, §3: the source says a rigid algebra in a rigid category is semisimple, and proves the splitting by Lemma 1.14, whose hypothesis is trivial twist on the algebra; it should list that hypothesis or justify the lemma without it; affects the proof.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 23–26) says the draft was developed with "sol 6.1".
- **Scope.** This head adds local modules over commutative algebras (0.3–0.4) and a conditional comparison with vertex operator algebra extensions (Layer 4) to a roadmap titled for group actions and equivariantization; Layer 4's subject is that of VertexOperatorAlgebrasAndTensorCategories (open).
