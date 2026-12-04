# Review of DoubleCategoriesOfRelations (pull request #3575 at 3c1fcb3)

**Verdict:** needs changes

**Summary.** Changes are needed: five findings. The adjunction theorem of 3.4 is false as stated (its "only if" needs the right adjoint to be normal; a one-loose-arrow double category on sets is a counterexample), and 3.5 rests on a Tau Ceti file that the pinned Tau Ceti does not contain. Three further findings concern ownership and the Lean file: 2.1 and 2.2 prove again what CartesianDoubleCategories 2.1 and 2.4 state, and `Suggested.lean` restates BicategoriesOfRelations 4.1 and states no headline theorem of this roadmap. There are six small corrections and one format note; the status of one unpublished source is left to the human reviewers.

## R01 (P1) — The adjunction theorem of 3.4 is false in the "only if" direction unless `G` is required to be normal

An implementer asked to prove "an oplax–lax adjunction `F ⊣ G` over the identity of `D₀` exists if and only if `D` is a unit-pure equipment, …" (3.4, lines 698–705) cannot: unit-purity is not necessary. Take `D₀ = Type u` and let `D` have exactly one loose arrow `a ⇸ b` for every pair of objects and exactly one cell for every frame. `D` is flat, `D₀` is regular, `D` is an equipment (every `f_!`, `f^*` is the one loose arrow), the tabulator of `a ⇸ b` is `a × b` with `⟨l, r⟩ = 𝟙` monic, and every `unitCell e` is opcartesian, so conditions 2 and 3 hold. Put `F(s) = u^* ⊙ v_!` (the one loose arrow) and `G(m) = ⊤m = a × b`, the top subobject. Cells `F(R) ⇒ m` with frames `(f, g)`: exactly one. Cells `R ⇒ G(m)` in `Rel(Type u)`: `R ≤ (f × g)^* ⊤ = ⊤`, exactly one. So `F₁ ⊣ G₁`, the comparison cells of `F` and `G` exist, and every coherence equation holds because both double categories are flat; `F ⊣ G` is an oplax–lax adjunction in the sense of Equipments 1.4. But `D` is not unit-pure: a cell `U_a ⇒ U_b` with frames `(f, g)` exists for every pair `f ≠ g`. Condition 1 fails while the left side holds.

The source has the same omission in the statement of [La22, Theorem 6.5], but its necessity argument is [La22, Lemma 6.1], whose hypothesis is a *normalized* adjunction; and the README's own next sentence says that the unit comparison of `G` is invertible exactly by unit-purity, which is the missing hypothesis. In the example `G(U_a) = ⊤ ≠ Δ_a`. The smallest change: state the theorem for adjunctions in which `G` is normal (its unit comparison `U ⇒ G(U)` is invertible), and add the one-loose-arrow double category as a negative-control Check. The second theorem of 3.4 is unaffected, since an equivalence is pseudo.

## R02 (P1) — The biequivalence of 3.5 depends on a Tau Ceti file that does not exist at the pin

The *Needs* line of 3.5 (line 760) names "Tau Ceti `Biequivalence`" and the supplier contract (line 1037) names `TauCeti/CategoryTheory/Bicategory/Biequivalence.lean`. At the pinned Tau Ceti the directory `TauCeti/CategoryTheory/Bicategory/` contains `Functor`, `FunctorBicategory`, `NaturalTransformation` and `Strict` and no such file, and a case-insensitive search of the pinned Tau Ceti and Mathlib for "biequivalence" finds one docstring and no declaration. The description says the contracts follow a Tau Ceti newer than the pin; a supplier contract is a statement about the pin. As written, the last target of 3.5 ("`E ↦ Rel(E)` is a biequivalence …") has a prerequisite nobody owns.

The smallest change: either cite the notion from a roadmap that defines it (BicategoriesOfRelations 0.4 defines biequivalences between locally thin bicategories, which is not the 2-categorical notion needed here), or define in 3.5 what "biequivalence of 2-categories" means for the two 2-categories involved, and delete the Tau Ceti contract line until the file is at the pin.

## R03 (P2) — 2.1 and 2.2 prove again what CartesianDoubleCategories 2.1 and 2.4 already state, in greater generality

Two roadmaps then own the same theorems, with two proofs to keep in step. CartesianDoubleCategories 2.4 has the theorem "for a unit-pure equipment, every inclusion is a monomorphism; with strong tabulators every monomorphism is an inclusion", with its proof; the first two bullets of 2.2 (lines 499–504) ask to "Prove" exactly this for a double category of relations, with a second proof. CartesianDoubleCategories 2.1 states that in a flat double category the legs of a tabulator are jointly monic and that a tabulator of `m ∧ n` is a pullback of the tabulators of `m` and `n`; the first and fourth bullets of 2.1 (lines 458, 463) ask for the same. This README's own supplier contract (line 1059) lists "the comparison of inclusions with monomorphisms (2.4)" as supplied.

The smallest change: in 2.1 and 2.2 replace "Prove" for these four items by a citation of CartesianDoubleCategories 2.1 and 2.4 (as 2.4 already does for pullbacks: "both are instances of CartesianDoubleCategories 3.2"), and keep as targets what is new here: the third bullet of 2.2, the items of 2.1 on `⊤(U_a)`, `⊤((f, g)^* n)` and `⊤(m°)`, and the comparison with [CW] functional completeness.

## R04 (P2) — The last block of `Suggested.lean` restates targets that BicategoriesOfRelations 4.1 owns

`relComp`, `relId`, `relComp_assoc`, `relId_relComp` and `relComp_relId` (lines 175–198) are composition of relations in a regular category on `Subobject (A ⨯ B)`, its associativity and its unit laws. README 3.1 says these "are the relations, identities and composition of BicategoriesOfRelations 4.1, which proves associativity and unitality as equalities of subobjects", and the `Suggested.lean` of BicategoriesOfRelations already declares the same object and theorems (`RelHom.comp`, `RelHom.comp_assoc`, `RelHom.graph_id_comp`), with the same pullback–meet–image formula. The docstring here calls associativity "the first obligation of README 3.1", which the README contradicts. Two acceptance tests would then ask for the same proof.

The smallest change: remove the five declarations and the module-docstring bullet about them; README 3.1 already cites the owner. The Check of 3.1 that uses the two names (line 619) then states the unit law in prose.

## R05 (P2) — `Suggested.lean` states none of the roadmap's headline theorems, types the definition through a stand-in, and does not say what is not statable

The headline theorems are: the loose bicategory is a bicategory of relations (1.1); the reverse is an equivalence `D ≃ Dˡᵒᵖ` (1.2); the modular laws and Frobenius reciprocity in a double category of relations (1.3, 1.4); `Rel(E)` is a double category of relations (3.2); regularity of `D₀` and the characterization `D ≃ Rel(D₀)` (3.3–3.5); division and powers (4.2, 4.3). None is in the file. What the file has instead is a class `FlatCartesianEquipmentStruct`, which its docstring calls a stand-in with no axioms, six definitions over it about which nothing is stated, six statements about `Prop`-valued relations between types (C01), and the block of R04. An implementer who closes every `sorry` has proved nothing about a double category of relations.

The pinned Mathlib and Tau Ceti have no pseudo double category, equipment or cartesian double category (the only matches for "double categor" at the pins are comments in Mathlib's files on mates and two-squares), so the headlines above are not statable; the acceptance-test rule then asks the module docstring to say so, theorem by theorem with the missing carrier, and to state nothing in their place. The docstring says "Not prototyped" for Layers 2–5 without naming a carrier, and is silent on Layers 0–1. The smallest change: in the module docstring list the headline theorems as not statable at the pins because pseudo double categories, equipments and cartesian equipments (Equipments, CartesianDoubleCategories) are not in the pinned libraries, and remove the stand-in class and the definitions over it; the formulas they encode (`δ₁`, `δ₂`, `η`, `ε`, the composite for `r°`) are already written out in README 0.1 and 1.2. A file that then states nothing, with that docstring, is correct.

## C01 — The six theorems on relations between types hold in one line and mirror README Checks

`frobenius_equation`, `modular_conjoint`, `modular_companion`, `modular`, `frobenius_reciprocity` and `comp_le_iff_le_div` are first-order tautologies about arbitrary `Prop`-valued relations: on a scratch copy each closes by unfolding `Relation.Comp`, `graph`, `cograph`, `div` and calling `grind` (`frobenius_reciprocity` by `grind` alone). Each is the `RelDbl` Check of 0.1, 1.3, 1.4 or 4.1, and the first docstring says so ("README 0.1, check"). As targets they ask an implementer for nothing. They are already Checks in the README; if any is kept in Lean, mark it as a sanity check of the model and not as a statement of 1.3, 1.4 or 4.1.

## C02 — Two remarks attribute to a source something it does not say

In 5.3 (lines 940–941) "The source asserts this direction without proof" refers to "if `l` is a monomorphism then `p` is a partial map" in a general double category of relations. [LP, Theorem A.1] is stated as "only if", and the text before it argues the converse only for relations between sets; the general converse is this roadmap's own statement. Say that.

In 2.2 (lines 509–511) "the second uses unit-purity as well, and both hypotheses are stated here" reads as if the source omitted unit-purity from the second claim. [La22, Lemma 4.6] has full faithfulness of the unit functor as the hypothesis of both parts and strong tabulators as the extra hypothesis of part 2, which is what 2.2 states.

## C03 — The Conventions describe Mathlib's `Regular` with one field missing

"A regular category is a category with Mathlib's `CategoryTheory.Regular` instance: finite limits and regular epimorphisms stable under pullback" (lines 67–68). The class at the pin has a third field, `hasCoequalizer_of_isKernelPair`: kernel pairs have coequalizers. 3.3 does prove it (covers are coequalizers of their kernel pairs), so no target changes; add the clause to the sentence so that the reader of 3.3 knows the instance needs it.

## C04 — The README and the Lean file name the definition differently

The API of 0.1 has `IsDiscrete x` in code font (line 111); the Lean file declares `IsDiscreteObject`, and `IsDiscrete` is the name BicategoriesOfRelations declares for its own notion. Conversely `LooseIso`, `dupSnd`, `dupFst`, `localProd`, `cup`, `cap`, `reverse`, `graph`, `cograph` and `div` appear nowhere in the README. This resolves itself if R05 removes the definitions; otherwise use one name on each side.

## C05 — The description misnames one main source and omits one supplier

"Lambert–Patterson, *Cartesian double theories* (2024)": the README's [LP] is Lambert and Patterson, *Representing knowledge and querying data using double-functorial semantics* (EPTCS 429, 2025, arXiv:2403.19884), and no *Cartesian double theories* is cited anywhere in the folder. "It builds on CartesianDoubleCategories (#3573) and BicategoriesOfRelations (#3574)": Equipments is the third supplier, named in the *Needs* line of almost every section and in its own contract subsection; the sentence should name all three.

## C06 — The Check of 3.1 on units mirrors Lean theorems instead of testing the definition

"`relComp (relId A) R = R = relComp R (relId B)`" (line 619) is the unit law that the section says BicategoriesOfRelations 4.1 proves, written with Lean names. A Check that could fail: for `f : A ⟶ B` and `g : B ⟶ C`, the composite of the graphs `⟨𝟙, f⟩` and `⟨𝟙, g⟩` is the graph of `f ≫ g`, which fixes diagrammatic order (the applicative convention gives the graph of nothing typable unless `A = C`).

## N01 — The two citations of [FS] carry no locator

4.1 and 4.2 cite "[FS]" alone. [La22] refers to Freyd–Scedrov §II, 2.31 for division allegories and §II, 2.32 for the logos statement; those would be the locators, once checked against the book.

## Questions for the author

- 3.5, last target: is the biequivalence "regular categories ≃ double categories of relations with a subobject comprehension scheme" stated in a source? No locator is given for it ([La22, Theorem 10.2] is the object-level statement), and I could not find it in [HN]; I did not find a reason to doubt it, but an implementer needs to know that the 2-functoriality is this roadmap's own.
- 0.3: the lax variant asks that `F m × F n ⇒ F (m × n)` be invertible and says that `G` of 3.4 is of this kind. With R01's correction (`G` normal), is normality also meant to be part of the lax variant? I could not decide from the text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 Frobenius equation, the two forms | `RelDbl` at `X`; types of `δ₁`, `δ₂`; source form (3.2) | Both sides `a=b=c=d`; `δ₁_! = U×Δ_!`, `δ₂^* = α⁻¹_!⊙(Δ^*×U)`; matches [La22] (3.2) | holds | none |
| 0.1 automatic inequality | square `Δ≫δ₁ = Δ≫δ₂` | both composites `x ↦ (x,x,x)`; comparison gives `Δ^*⊙Δ_! ≤ δ₁_!⊙δ₂^*` | holds | none |
| 0.1 Check on `SpanDbl` | `C` with terminal; frame `(!,!)` from `U_x` to `1←y→1` | cells = `Hom(x,y)`; both Frobenius sides have apex `x` | holds | none |
| 0.2 split monos, sampled | `s≫p=𝟙` | `s_! ≤ s_!p_!p^* = p^*`; `s^* ≤ p_!`; `s_!s^* ≤ p^*p_! ≤ U`; section ⇒ cover via `U = p^*s^*s_!p_!` | holds | none |
| 0.2 third condition, sampled | `σ`, coordinate reversal | `σ≫δ₁≫rev : (a,b) ↦ (a,a,b) = δ₂`; [HN, Def. 3.1.7] has the three squares | holds | none |
| 1.1 item 6, sampled | BicategoriesOfRelations 2.1 law | its right side is `(Δ_!×U)⊙α_!⊙(U×Δ^*) = δ₂_!⊙δ₁^*`; mirrored is `δ₁_!⊙δ₂^*` | agrees | none |
| 1.1 Check lax comonoid | `RelDbl` | left `p x y ∧ y=y'`, right `p x y ∧ p x y'`; converse iff single-valued | holds | none |
| 1.2 reverse, sampled | `RelDbl`; types through `b×1, b×(a×a), (b×a)×a, (b×b)×a, 1×a` | composite relates `y` to `x` iff `r x y`; mirror composite the same; [HN, Rem. 3.1.12] same formula | holds | none |
| 1.2 transpose | `RelDbl` | `(r×U_b)⊙ε_b` at `((x,y),*)` is `r x y` | holds | none |
| 1.3 tight modular laws | `RelDbl`; types | both sides `∃x, f x=y ∧ m x z ∧ n y z`; `≥` from counit | holds | none |
| 1.3 sliding inequalities | `RelDbl`; BicategoriesOfRelations 3.2 at `r=f^*`, `r=f_!` | first: both `f x=y ∧ y'=y`; second: both `y''=f x=y`; substitution matches | holds | none |
| 1.3 general law Check | `X` two points, `Y,Z` one, `r,s` top, `t` at one point | first law: left 1 pair, right 2 pairs; second law: 1 and 1 | holds | none |
| 1.4 Frobenius reciprocity, sampled | `RelDbl`; types of the chain; [La26, Prop. 10.4] | both sides `(∃x y, f x=z ∧ g y=w ∧ m x y) ∧ p z w`; chain typechecks with `m⊙g_! : x⇸w` | holds | none |
| 1.5 `≈` | `RelDbl`, setoids, one-loose-arrow example | `f=g`; pointwise equivalence; total relation; `U ≤ f_!g^*` iff `g_! ≤ f_!` | holds | none |
| 1.6 functor to maps | setoids | full (choice of representatives), not faithful | holds | none |
| 2.1 tabulators, sampled | `RelDbl`, setoids | `{p // m p.1 p.2}`; `⊤(U_a)` = equivalent pairs; strong in both | holds | R03 |
| 2.2 inclusions and monos, sampled | `RelDbl`; setoid identity discrete→total on 2 points | mono, kernel = total ≠ `U`; proof steps check | holds | R03, C02 |
| 2.3 Galois connection, unit-purity | setoids; `⟨𝟙,f⟩`, `⟨𝟙,g⟩` | diagonal and equivalent-pairs both extend to `U_a`; `φ=𝟙` forces `f=g` | holds | none |
| 2.4 pullbacks and BC, sampled | `RelDbl`; CartesianDoubleCategories 3.2 | `{p // h p.1 = e p.2}`; `u^*v_! ≅ h_!e^*` is strongness | holds | none |
| 3.1 composition, sampled | `Type u`; Lean `relComp` | pullback–meet–image = relational composite; same formula as BicategoriesOfRelations `RelHom.comp` | holds | R04, C06 |
| 3.2 `Rel(E)` axioms, sampled | `f_!f^*`, `f^*f_!`, Frobenius | kernel pair; image of `⟨f,f⟩`; both sides `⟨Δ,Δ⟩` | holds | none |
| 3.3 regularity, sampled | hypotheses against [La22, 9.1, 9.3, 9.4, 10.1] | source's standing hypotheses are those of 3.3; image via `⊤(f^*⊙!_!)` has mono leg | holds | C03 |
| 3.4 adjunction theorem | one-loose-arrow `D` on `Type u` | cells `F R ⇒ m`: 1; cells `R ⇒ G m`: 1; `G(U_a)=⊤≠Δ_a`; not unit-pure | **fails** | R01 |
| 3.4 equivalence theorem | same `D`; `Rel(E)` | `⊤` not an equivalence there; `F=G=𝟙` on `Rel(E)` | holds | none |
| 3.5 characterization, sampled | setoids; [La22, 10.2]; [HN, 4.2.9 (i),(iv)] | setoids not unit-pure; (iv) + Lemma 4.1.9 gives README item 2 | holds | R02 |
| Layer 3 example, meet-semilattice | preorder with finite meets | regular epis = isos; `Sub(a×b)` = down-set of `a⊓b` | holds | none |
| 4.1 division, sampled | `RelDbl`; `q/f^*`; Heyting | `∀x, p x y → q x z`; `f^*n ≤ q` iff `n ≤ f_!q`; `c⊙k = M∩K` | holds | N01 |
| 4.2 quantification, sampled | `Type u` | `∀_{r×𝟙}((l×𝟙)^*q)` at `(y,z)`: `∀x, p x y → q x z` | holds | N01 |
| 4.3 powers; examples | `RelDbl`, setoids, `Ab` | `χ_R x = {a | R x a}`; setoid `χ` unique; `Sub(ℤ/2×ℤ/2)` is M₃, not distributive | holds | none |
| 5.2 queries, sampled | instance in `RelDbl` | select `∃y, R (x,y) z`; join `R (x,y) z ∧ S y w`; `d=1` case `R⊙ρ⁻¹_!` | holds | none |
| 5.3 partial maps, sampled | both proofs; total ⇒ cover | frames `(u≫r, v≫r)`; `U ∧ l^*⊤ = l^*l_!` by modular law at `m=⊤`, `n=U` | holds | C02 |

- Source locators checked against the text: 38 (La22 19, HN 12, LP 3, La26 4), all sampled targets included; Al Proposition 5.2.3 and Theorem 5.3.2 located in an OCR text.
- Library declarations opened at the pin: 14 in Mathlib (`CategoryTheory/RegularCategory/Basic.lean`, `Subobject/Basic.lean`, `Lattice.lean`, `MonoOver.lean`, `Types.lean`, `Presheaf.lean`, `Classifier/Defs.lean`, `Category/RelCat.lean`); all exist; `Regular (Type u)` has no instance, as the README says. Tau Ceti `Bicategory/Biequivalence.lean`: absent (R02).
- Cross-roadmap citations resolved at the open heads: Equipments 0.3, 0.4, 1.4, 1.5, 2.x, 3.3, 3.4, 3.6, 4.1, 4.2; CartesianDoubleCategories 0.1, 0.2, 1.2, 1.4, 2.1–2.4, 3.1, 3.2, 4.1, 4.2; BicategoriesOfRelations 0.3, 0.4, 1.1–1.3, 2.1–2.5, 3.1, 3.2, 4.1–4.4, 5.1. All exist with the cited content.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 9 `sorry` warnings, nothing else; one `import Mathlib`; no `set_option`. `#check`-level comparison of the 23 elaborated signatures: every definition keeps its instance binders; nothing lost.
- One-tactic probe: 6 of 9 theorems close on a scratch copy (C01); the 3 `relComp` theorems do not.
- Downstream use: characterization theorem (README summary; [La22, Theorem 10.2]), 6 clauses: double category → Equipments 0.1; equivalence → Equipments 1.4; `Rel(E)` → 3.1, 3.2; regular → Mathlib `Regular`; double category of relations → 0.1 (flat: Equipments 0.3; cartesian equipment: CartesianDoubleCategories Layer 1); comprehension scheme → 2.3 (tabulators: CartesianDoubleCategories 2.1; `Subobject`: Mathlib). Not statable in Lean at the pins: no double-category carrier (R05).
- Downstream use: Frobenius reciprocity as consumed by DoubleCategoricalQuantification 3.2, 3.4, 5.1, 5 clauses: tight `f, g` → Equipments; `∐_{f,g}`, `(f,g)^*` → Equipments 3.4; `∧` → CartesianDoubleCategories 1.2; comparison cell → CartesianDoubleCategories 1.4; invertibility → 1.3, from BicategoriesOfRelations 3.2.

Overlap check: read DoubleCategoricalQuantification, CartesianDoubleCategories, Equipments, BicategoriesOfRelations, LogicFibrations, MatesDoubleCategories; inclusions versus monomorphisms and the jointly monic legs and pullback of tabulators are owned by CartesianDoubleCategories 2.1, 2.4 (R03); composition of relations in a regular category is owned by BicategoriesOfRelations 4.1 (R04); division is owned here and DoubleCategoricalQuantification says so; nothing shared with LogicFibrations or MatesDoubleCategories.

Source independence: 27 passages compared with 5 sources, none shared beyond formulas the mathematics forces; largest share La22, 26 of 76 locators; contents compared with La22 (its §§2–11 against Layers 0–4): independent, the layers regroup §3, §4+§7+§8, §2+§6+§9+§10, §11 and add material from HN, La26 and LP. CW, GP99 and FS could not be read.

Research link: The headline is the characterization of `Rel(E)` of Lambert (2022), refined by Hoshino–Nasu (2025); Layer 1 supplies the modular laws and Frobenius reciprocity that Lambert (2026, preprint) uses for regular fibrations of loose arrows, and Layer 5 the double ologs of Lambert–Patterson (2025). Rests on the README and the four texts read.

## Not verifiable

- [CW] Carboni–Walters, all eight locators: the article resolves only to a paywalled page; recorded as uncertified.
- [GP99] Grandis–Paré §5: no legal copy found by the sources service; a request is recorded.
- [FS] Freyd–Scedrov: a book with no legal copy; cited without locator (N01).
- The journal data of [HN] (Applied Categorical Structures 33 (2025), no. 2) and the page range of [La22] in TAC: only the arXiv versions were read; the item numbers cited are those of the arXiv versions.
- Ownership against open pull requests was checked through the roadmap index for the four sibling roadmaps and LogicFibrations; the fourteen checkouts listed with a path share no object with this roadmap by name and were not read in full.

Automatic checks set aside as false positives: the note that 13 declarations "look to have lost a section binder" — each elaborated type shown carries the `Category`, `HasFiniteProducts` and stand-in class binders it needs; nothing was lost.

## Source issues

- **Error** in La22 at Theorem 6.5, p. 19 of the arXiv version: the source says an oplax–lax adjunction over the identity exists iff the double category is a unit-pure equipment with monic tabulators and covers; it should be a normalized adjunction, as Lemma 6.1 assumes; affects a stated result.
- **Gap** in La22 at Theorem 9.4, p. 25: the source says that if `D` is cartesian then `D₀` is regular; it should be stated under the section's standing hypotheses, a double category of relations with a subobject comprehension scheme; affects a stated result.
- **Gap** in La22 at Theorem 11.2, p. 28: the source says the equivalence for any double category of relations, while the proof invokes Theorem 10.2; it should assume a subobject comprehension scheme; affects a stated result.
- **Misprint** in La26 at Proposition 10.4, proof, p. 28: the source says the middle term of the chain contains `m ⊙ g^*`; it should be `m ⊙ g_!`, the only composite that typechecks; affects the proof.
- **Gap** in LP at Theorem A.1, proof, p. 189: the source says the argument forms the pullback of the leg `d` along itself; it should first establish that this pullback exists, or argue directly from the tabulator; affects the proof.

## For the human reviewers

- **Licence/scope.** [La26] (arXiv:2608.00913v2) is an unpublished preprint; it is the only source for 1.4 (Frobenius reciprocity) and a source of 1.3. README lines 348–350, 383–384.
- **Not tested.** [CW], cited eight times as the origin of the calculus of Layer 1, could not be read (paywalled); its locators are taken on trust from [La22] and [La26], as the README's reference entry says.
- **Scope.** The roadmap, its three suppliers and its consumer are all open pull requests by one author; none is on main, so every supplier citation here is to an unmerged text.
