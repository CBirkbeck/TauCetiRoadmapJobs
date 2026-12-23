# Review of BraidedFusionAndModularData (pull request #7707 at e5ff183)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 110 changed lines since `75ec326`. I checked the new §1.3 against [DGNO] Lemma 3.31 and the supplier sections it cites, recomputed its route, deductions and Checks, elaborated the three new `Suggested.lean` statements, and read the two edited lines of the supplier contracts and references and the description. No finding: the isomorphism `Inv(C) ≅ Aut_⊗(id_C)` is stated with the source's hypotheses, the surjectivity route through factorizability is correct with the half-braiding direction it fixes, the pivotal-structure deductions hold, and the Lean statements say what the README says. Three small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The Summary does not say that the roadmap now treats invertible objects and pivotal structures

The opening says "Layers 0 and the pivot-free part of 1.2 work over any algebraically closed field `k` of characteristic zero" and "Layers 0–1 build centralizers and S-data" (lines 9–10 and 18–19). §1.3 is a second pivot-free part of Layer 1 over general `k`, and its subject is neither centralizers nor S-data, so a reader of the Summary alone does not learn that the roadmap owns `Inv(C) ≅ Aut_⊗(id_C)` and the uniqueness and sphericality of pivotal structures. One clause would do, for example: "§1.3 identifies the invertible objects of a nondegenerate braided fusion category with the tensor automorphisms of its identity functor, and deduces when a pivotal structure is unique and spherical."

## C02 — Three targets of §1.3 have no locator although the roadmap's two sources state them

Only the nondegenerate isomorphism carries a locator. The sources the README already cites give the others, each read at its place:
- the double-braiding paragraph (line 120) is [DGNO] Lemma 3.31(i)–(ii); its kernel statement is the first step of the proof of (iii);
- the perfect pairing with the universal grading group (line 133) is the pairing (47) after [DGNO] Lemma 3.31, also [EGNO] (8.96) after Lemma 8.22.9;
- half-braidings on the unit (line 115) is [EGNO] Exercise 9.2.5, which phrases it through the invertible subobjects of `I(𝟙)`;
- the torsor of pivotal structures (line 136) is [EGNO] Exercise 4.7.16, whose second half (spherical structures form a torsor under the elements of order at most two on simples) is what the Ising Check illustrates.

Adding these in parentheses at the claims would let a reader find each statement without rebuilding it.

## C03 — The description's list of textual conflicts is incomplete

The description says the change conflicts with #6418 "in the reference list and at the end of `Suggested.lean`" and with #6845 "in the reference list". A three-way merge of this folder's two files with each open head's copy shows two more: with #6845 also at the end of `Suggested.lean` (both append a block after `end …GeneralField`), and with #6762 in the README, in the `### From PivotalSpherical` paragraph and in the [DGNO] reference entry (#6762 extends the same two sentences for its §3.4). #6759 merges cleanly. A sentence such as "It also conflicts with #6762 in the PivotalSpherical contract paragraph and the [DGNO] reference, and with #6845 at the end of `Suggested.lean`; whichever merges second is rebased onto the first" would make the description match the heads.

## N01 — The module docstring of `Suggested.lean` still describes two blocks

Lines 14–15 say that "The numerical block over ℂ and the GeneralField block over k state README §§1–3". The file now has a third, the `Invertible` block for §1.3, which assumes no pivotal structure; a clause naming it would keep the docstring a description of the file.

## N02 — The three new Lean names do not appear in the README

§1.3 names no declaration, while §3.3 names its Lean counterparts. A line after the statements of 1.3 naming the three declarations of the `Invertible` namespace would let a prose statement be matched to its formal one.

## Verified sound

The previous report on this folder read this same head and accepted it with three small corrections and one format note; it has no finding to recheck. Its remark on a conflict with #6773 does not hold at the heads read here: that pull request no longer changes this folder (C03 gives the conflicts found).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.3 `a ↦ (𝟙, a)` injective hom `Aut_⊗(id_C) → Inv(Z(C))`, image = kernel of forgetting | `Vec_k`; `Vec(C₂)` | 1→1; `\|Aut_⊗\|=2`, `\|Inv Z\|=4`, `\|Inv C\|=2`, kernel 4/2 = 2 = image | true; EGNO Ex. 9.2.5 | C02 |
| 1.3 α(Y) monoidal, hom, kernel = transparent invertibles | semion; symmetric `Rep(C₂)` | semion: α(s)_s = −1, kernel trivial; `Rep(C₂)`: all double braidings 1, kernel of order 2 | true; DGNO L3.31(i)(ii) | C02 |
| 1.3 α iso when `C′ ≃ Vec_k` | semion; toric code; Fibonacci | 2 = 2; 4 = 4; 1 = 1 | true; DGNO L3.31(iii), printed p. 28 | none |
| 1.3 surjectivity route `a = α(Z)⁻¹ = α(Y)` | general, direction `A ⊗ X → X ⊗ A` | half-braiding of `Y⊗Z` = `(β_{Y,X}⊗Z)(Y⊗β_{X,Z}⁻¹)` = `β_{Y⊗Z,X}∘(Y⊗Z⊗α(Z)_X⁻¹)`; α(Y)α(Z) = α(𝟙) = 1 | true; matches 0.2 and Mathlib `HalfBraiding.β : X ⊗ U ≅ U ⊗ X` | none |
| 1.3 perfect pairing `Inv(C) × U(C) → kˣ` | semion; `Rep(C₂)` | `Inv = U = C₂`, value −1 on (s, odd): perfect; `Rep(C₂)`: pairing identically 1, not perfect | true under nondegeneracy; uses `U` finite abelian and characters over `k` | C02 |
| 1.3 `\|Inv(C)\|` pivotal structures when one exists | Ising; Fibonacci; semion | 2; 1; 2 | true (torsor at the pin) | none |
| 1.3 `s_j` on a simple = ratio of the two dimensions; spherical iff `s_j = id` | §6.7 formula with `a = j_L`; `Vec(C₃)` twisted by χ(g)=ω | `s_j(L) = ddTrace(j_L)/ddTrace((j_L⁻¹)ᘁ)`; `Vec(C₃)`: ratio ω² ≠ 1, not spherical (χ² ≠ 1) | true; traces agree iff dims of simples agree | none |
| 1.3 `Aut_⊗` trivial ⇒ ≤ 1 pivotal structure, spherical | Fibonacci; Yang–Lee | d = φ; d = (1−√5)/2 ≈ −0.618, d² = 0.382 = 1 + d | true | none |
| Check: Ising has two pivotal structures, both spherical, d_σ = ±√2 | a = α(ψ) | a_𝟙 = a_ψ = 1 (θ_ψ² = 1), a_σ = θ_ψ⁻¹ = −1; `s_{ja} = s_j·a² = s_j` | true; agrees with EGNO Ex. 4.7.16 (order ≤ 2) | none |
| Checks: `Rep(C₂)`, `Vec_k`, Yang–Lee/Fibonacci | — | `\|Inv\| = \|Hom(U,kˣ)\| = 2`, α = 1; 1 and 1; `Inv` trivial | true; the `Rep(C₂)` Check separates the hypothesis | none |
| `exists_doubleBraiding_eq` | `Vec_k`; `Rep(C₂)` | a = id, Y = Z = 𝟙: `𝟙 = 𝟙 ◁ id`; `Rep(C₂)` fails `hC` (sign rep transparent), and its sign automorphism is no double braiding | true; all binders present | none |
| `subsingleton_pivotalCategory` | class at the pin; Ising | `PivotalCategory` = monoidal iso `𝟭 ≅ ᘁᘁ` with `RigidCategory` a parameter, so equality is equality of isos; Ising fails `hinv` (ψ) and has 2 | true, not vacuous | none |
| `sphericalCategory_of_center` | Fibonacci; `Vec(C₃)` | `Inv Z(Fib)` trivial ⇒ spherical; `Inv Z(Vec C₃)` of order 9 fails `hinv`, and a non-spherical structure exists | true | none |
| 1.2 (cited by 1.3): `C′ ≃ Vec` iff `C ⊠ C^rev → Z(C)` equivalence | semion | `FPdim = 2·2 = 4 = FPdim Z` | DGNO Prop. 3.7 read: as cited | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | PivotalSpherical §6.1 | yes, on main | yes: `doubleDualTrace`, a unit on simples, product = `leftDim ≫ rightDim` for a pivotal component | |
| §1.3 | PivotalSpherical §6.7 | yes, on main | yes: `radfordIso C`, the trace characterization on simples, `j ≫ jᘁᘁ ≫ (radfordIso C).inv` monoidal, spherical ⇒ equality | the converse is 1.3's own target |
| §1.3 | PivotalSpherical §10.1 | yes, on main | yes: braided spherical finite semisimple with scalar simples ⇒ ribbon | |
| §1.3 | FiniteTensorAndExactModuleCategories §0.4 | yes, on main | yes: the simples of `C ⊠ D` are `S_i ⊠ T_j` | |

- Source locators read: [DGNO] Lemma 3.31 with its proof and pairing (47) (DGNO lines 1272–1299, printed p. 28), Proposition 3.7 (DGNO line 1039), Corollary 3.27; [EGNO] Lemma 8.22.9 and (8.96), Exercises 4.7.16 and 9.2.5.
- Library declarations opened at the pins: `TauCeti.PivotalCategory` (Monoidal/Pivotal/Basic.lean), `TauCeti.PivotalCategory.instTorsor` (Monoidal/Pivotal/Torsor.lean), `TauCeti.monoidalAutCharacterEquiv` (Monoidal/Grading/Classification.lean), `TauCeti.universalGradingGroup` (Monoidal/Grading/Universal.lean), `TauCeti.SphericalCategory` (Monoidal/Pivotal/Spherical.lean), Mathlib `CategoryTheory.HalfBraiding`. No Radford isomorphism and no `Subsingleton (PivotalCategory _)` statement exists at the Tau Ceti pin, so none of the three targets is already proved.
- Cross-roadmap citations resolved: the 4 rows above, plus this roadmap's own §§0.1, 0.2, 1.2.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 18 `sorry` warnings and nothing else. Elaborated types of the three new theorems compared with §1.3: field, fusion and braiding binders all present. One-tactic probe (`infer_instance`, `simp`, `rfl`, `trivial`, `aesop` after `constructor`, the witness `Y = Z = 𝟙`) closes none of the three.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 86 roadmaps, 342 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`. No supplier gap. No change outside the folder; `metadata.toml` has `core = true`; no layer or item of the README at the merge base is removed or renumbered (one heading added, two sentences extended).
- Downstream use: `Inv(C) ≅ Aut_⊗(id_C)` for nondegenerate braided fusion `C` over algebraically closed `k` of characteristic 0, 6 clauses: field → Mathlib `IsAlgClosed`, `CharZero`; fusion → `IsFiniteSemisimpleCategory`, `Simple (𝟙_ C)`, `Finite (SimpleClasses C)`, `RigidCategory`, `Linear k C`; nondegenerate → §0.1 transparent simple classes; tensor automorphism → `NatTrans.IsMonoidal` on `𝟭 C`; invertible → a tensor inverse; factorization → §1.2 with FiniteTensorAndExactModuleCategories §0.4.
- Overlap check: read PivotalSpherical (main, and at #7706, #8038, #6759), ModularCategoryCongruenceAndGalois (#7706), QuantumGroupModularData, ConcreteFusionCategories, and this roadmap at #6418, #6762, #6845. The Radford isomorphism is PivotalSpherical §6.7's and the pivotal torsor Tau Ceti's; §1.3 cites both. #6418's proposed §4.6 of this roadmap states the pseudo-unitary case with its S-matrix formula, as the description says; no other pull request adds a §1.3. Nothing else is shared.
- Filed text: none found.

Source independence: changed passages only; 8 passages (the standing paragraph, the four labelled paragraphs of 1.3, the `s_j` paragraph, the Checks, the three docstrings) compared with 2 sources (DGNO §3.3.4; EGNO §8.22, Exercises 4.7.16 and 9.2.5), none shared beyond formulas; the surjectivity route (factorizability) is not the sources' (grading duality). Largest share of the locators: EGNO. Contents not compared: no layer added, removed or reordered.

Research link: §1.3 is the duality between invertible objects and the universal grading of a nondegenerate braided fusion category, Drinfeld–Gelaki–Nikshych–Ostrik (2010) Lemma 3.31 and Etingof–Gelaki–Nikshych–Ostrik (2015) Lemma 8.22.9, used in the structure theory of braided fusion categories (DGNO §3.3) and, with the Radford isomorphism, for pivotal structures of Galois conjugates such as Yang–Lee. Rests on the README and DGNO §3.3.

Scope: mainstream mathematics — §1.3's headline is Lemma 3.31(iii) of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue checked in the Crossref record), also Lemma 8.22.9 of Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015), where the pivotal deductions' inputs also appear. No cited author matches the pull request's author.

## Not verifiable

- nothing

## Source issues

- **Misprint** in DGNO at the proof of Lemma 3.31, printed p. 28: the source says "Lemma 3.27" gives `(C_pt)′ = C_ad`; it should be Corollary 3.27; affects nothing.
- **Misprint** in EGNO at the proof of Lemma 8.22.9: the source says "Lemma 8.22.8" gives `(C_pt)′ = C_ad`; it should be Corollary 8.22.8; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
