# Review of FactorRigidity (pull request #6682 at 83f1db7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 84 changed lines since `1d377aa`. The changed statements and locators were checked against Anantharaman–Popa, Gaboriau and Popa, the new Subfactors and Downstream-consumer citations against `main`, and the restated Lean theorem, title and description against the head: there is no finding, the previous review's five remarks on this text are repaired, and the any-rank Haagerup statement is true. Accepted with four small corrections (two on untouched text) and one format note, none blocking; the most useful is that the pinned Tau Ceti already proves the roadmap's group theorems (Kazhdan–Margulis, Burger, Haagerup for countable rank), which the README does not name and `Suggested.lean` restates with `sorry`. Nothing is left for a human to decide.

## C01 — The revised Haagerup item is realised in the pinned Tau Ceti for countable rank, and its zero-extension step is a Tau Ceti lemma; 4.1 names neither

A reader of 4.1 (lines 415–419) cannot tell that most of the revised item is already in the library. The Lean target `hasHaagerupProperty_freeGroup` therefore asks again, against a local copy of the definition, for something that follows from pinned theorems.

At the pin, `TauCeti.hasHaagerupProperty_freeGroup (ι) [Countable ι]` (in `TauCeti.GroupTheory.HaagerupProperty.FreeGroup`) proves the item as it stood on `main`. It does so for `TauCeti.HasHaagerupProperty`, which is 4.1's definition with positive definiteness written as positive semidefiniteness of the kernel `(g, h) ↦ φ(g⁻¹h)`. `TauCeti.HasHaagerupProperty.of_forall_finset_subset` (in `TauCeti.GroupTheory.HaagerupProperty.DirectedUnion`) is exactly the step the revision adds for arbitrary rank. Index the subgroups by finite sets `S` of letters as the images of `FreeGroup S` under Mathlib's `FreeGroup.map`, which is injective by `FreeGroup.map_injective`. Each image has the property by the countable theorem, and every finite set of elements lies in one of them.

The smallest repair is an *In Tau Ceti:* line in 4.1 naming these two declarations. For `Suggested.lean`, two options would work. One is to state the any-rank theorem for `TauCeti.HasHaagerupProperty`, importing those two modules, so that the target is exactly this corollary. The other, following the roadmap's practice for statements the library proves, is to leave the theorem to the README. Either way the local `HasHaagerupProperty` and `IsPositiveDefinite` are then no longer needed.

## C02 — In 8.1, condition (b) of Popa's (1.4.3) asks that the span of `M·α₁(M)` be weakly dense, which is more than generation

The new sentence (lines 713–715) describes the conditions it waives as including "that `M` and `α_1(M)` generate `M̃`". Popa, Strong rigidity I, (1.4.3)(b), asks that the weakly closed linear span of `Nα₁(N)` be `Ñ`. The two differ on this roadmap's own deformation in 10.2. There `N` and `α₁(N)` generate `N*N`, as 10.2 says. But every product `xα₁(y)` with `x, y ∈ N` lies in the `L²`-closed span of the group elements `g·α₁(h)` (`g`, `h` words in the `u_i`), and none of their reduced words ends in `v₁`. So `v₁²` is orthogonal to all of them, and the span is not dense. Popa's ICM survey, §6.4, makes the same remark about free-product deformations. Would "among them that the span of `Mα₁(M)` is weakly dense in `M̃`" do?

## C03 — Untouched text: 3.1, 3.2, 4.1, the Tau Ceti contract row and `Suggested.lean` do not record that the pinned Tau Ceti proves both relative property (T) theorems

As a record the README is out of date. Its Tau Ceti row (line 1025) lists only `IsUnitary`, and `Suggested.lean` (lines 83 and 91) restates with `sorry` two theorems the pin proves. In `TauCeti.GroupTheory.PropertyT.SpecialLinear`, `TauCeti.relativePropertyT_inl_slTwo` is Kazhdan–Margulis. `Subgroup.relativePropertyT_inl_of_not_amenable` is Burger's theorem for `G ≤ SL₂(ℤ)` with Mathlib's `Amenable` (3.2's third Check identifies this with `IsAmenableDiscrete`). The pin also has the carriers `Subgroup.RelativePropertyT`, `ContRepresentation.HasAlmostInvariantVectors`, `TauCeti.slTwoAction` and `TauCeti.HasHaagerupProperty`.

It also has several bullets of 3.1 and 4.1:
- for 3.1: `Subgroup.relativePropertyT_iff_exists_isKazhdanPair`, `Subgroup.RelativePropertyT.mono`, `Subgroup.RelativePropertyT.map` and `Subgroup.relativePropertyT_top_iff_of_finiteIndex`, together with `Subgroup.relativePropertyT_iff_forall_tendstoUniformlyOn` for normal subgroups;
- for 4.1: `TauCeti.HasHaagerupProperty.subgroup`, `TauCeti.hasHaagerupProperty_of_finite`, `TauCeti.hasHaagerupProperty_of_amenable`, `TauCeti.HasHaagerupProperty.of_finiteIndex`, `TauCeti.hasHaagerupProperty_iSup_of_directed` and `Matrix.PosSemidef.extend_subtype`;
- for 4.1's last Check: `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`.

The repair is *In Tau Ceti:* lines in 3.1, 3.2 and 4.1 naming these declarations, and a Tau Ceti row that names their modules. The two proved theorems would then leave `Suggested.lean`, with the README keeping their statements.

## C04 — Untouched text: in 3.4, Corollary 15.1.4 is cited for an equivalence that Definition 15.1.1 itself states

Line 357 cites Corollary 15.1.4 for the equivalence of the inequality form with failure of weak containment of the trivial representation. In Anantharaman–Popa that equivalence is part of Definition 15.1.1, whose conditions (i)–(iii) are given as the evident reformulations of not weakly containing `ι_G` (pp. 257–258). Corollary 15.1.4 (p. 259) is a different criterion: the spectrum of the average `h = |F|⁻¹ Σ_(g∈F) π(g)` over a symmetric finite `F` lies in `[−1, 1−δ]`. The repair is to cite Definition 15.1.1 for the equivalence, or to state the spectral criterion if Corollary 15.1.4 is meant.

## N01 — Untouched text: 1.1 and 10.2 carry no Checks

One Check would pin 1.1's normalisation. On `L²(M)` with `ξ = 1̂`, `R_ξ` is the identity and `φ_ξ = id_M`.

## Previous findings

The previous review of this folder (of the parent pull request's head `6be1d50`, accepted) had no finding; its six small corrections and one format note are accounted for here.

- C01 concerned the parent pull request's description and its ClassicalErgodicTheory hunks, which this pull request does not carry: not applicable.
- C02, repaired: line 90, "Subfactors Layer 1 (§§1.1–1.2)", and the same form at lines 173, 183, 254, 557, 1001 and 1026; no `§S1`/`§S2` remains.
- C03, repaired in all six places: lines 217 ("§13.4.3, p. 233"), 355 ("Remark 15.1.2, p. 258"), 368 ("Theorems 15.3.2, 15.2.4 and 15.2.3"), 636 ("Proposition III.3, p. 58"), 643 ("Proposition II.6 (2), p. 54") and 713 ("ICM 2006, §§6.2–6.3").
- C04, repaired: lines 713–715 name (1.4.3)(a)–(c); the wording of (b) is C02 here.
- C05, repaired: `Suggested.lean` line 115 has no `[Countable ι]`, and README line 415 says "any set of generators".
- C06, repaired: line 975 names ExpanderGraphs, SecondOrderRandomFields, SpecialFunctionsGroupModels and AmenableTracesOnCStarAlgebras.
- N01, not repaired, untouched: here N01.

## Verified sound

**Supplier citations of the changed passages:**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | Subfactors Layer 1 (§§1.1–1.2) | main: 1.1 Correspondences; 1.2 Bounded vectors and Connes fusion | yes: intertwiners, sums, conjugates; bounded vectors, fusion | weight-general |
| Layer 1 Dependencies | Subfactors Layer 1 (§§1.1–1.2) | main | yes | matches *Needs:* of 1.1–1.2 |
| 2.1 | Subfactors Layer 2 (§§2.1–2.2) | main: 2.1 The basic construction; 2.2 Finite bases and Pimsner–Popa | yes: II₁-factor inclusions by its Conventions | comparison only |
| Layer 2 Dependencies | Subfactors Layers 1–2 | main | yes | 2.1, 2.3 *Needs:* |
| Layer 5 Dependencies | Subfactors Layer 1 (§§1.1–1.2) | main | yes | 5.1 *Needs:* |
| Scope; contract row | Subfactors Layers 1–2 | main | yes | Subfactors' consumer list agrees |
| Downstream consumers | ExpanderGraphs 3.1, 3.2 | main, its *Needs:* lines 624, 652 | yes | consumer only |
| Downstream consumers | SecondOrderRandomFields §4.1 | main, its lines 708, 741 | yes | Schoenberg |
| Downstream consumers | SpecialFunctionsGroupModels §4.1 | main, its lines 1054, 1090 | yes | coefficients |
| Downstream consumers | AmenableTracesOnCStarAlgebras §2.2 | main, its FactorRigidity contract | yes | |
| 2.1 | VonNeumannAlgebras Layer 11 (expectations), Layer 6 (tracial standard form) | main: §11.8 Takesaki's theorem, specialised to every subalgebra of a finite tracial algebra; Layer 6 `L²(M,τ)`, `J`, `JMJ=M′` | yes: expectation onto arbitrary `Q`, diffuse centre allowed; `⟨M,e_Q⟩=(JQJ)′` | weight-general |
| 2.2 | VonNeumannAlgebras Layers 12–13 | main: V13b hypertraces central under `M` and CP factorizations; Layer 12 tracial ultraproduct | yes for Layer 13 (the `p=1, P=M, Q=ℂ` bullet); Layer 12 not visibly used by 2.2 | broader than needed, harmless |
| 2.2 | AmenableGroups Layers 1–3 | main: §2.3 invariant means ↔ invariant contents for any group action on a discrete set; §3.5 `TauCeti.not_amenable_freeGroup` | yes: invariant means on `ℓ∞(Γ/Λ)`; nonamenability of `F₂` in the third Check | |
| 3.4 | VonNeumannAlgebras Layers 8, 12 | main: `V8.BernoulliArbitraryDiscrete` (finite atomic base, cylinder Hilbert basis); Layer 12 `M^ω`, `M_ω`, property Γ, central sequences | yes; 3.4 itself extends to a general standard base | |
| 3.4 | OperatorAlgebraDynamics §D2 | main: D2 converse P₂ criterion, almost invariant `L²` vectors give amenability, with discrete `ℓ²` case | yes: no almost invariant vectors for nonamenable `Γ` | Bernoulli spectral gap route |
| 3.4 | AmenableGroups Layer 5 | main: §5.1 `TauCeti.hasFoelnerSets_iff`, §5.4 Følner's theorem | yes: the `ℤ` Check, ratio `2/(n+1)` for intervals | |
| 7.1 | VonNeumannAlgebras Layer 11 | main: §11.15 hyperfinite measured relations and exhaustions `R=⋃Rₙ`; names FactorRigidity §7.1 as consumer | yes: hyperfinite exhaustions for the Proposition III.3 formula | ownership agrees both ways |
| 8.1 | VonNeumannAlgebras Layer 2 | main: Layer 2 self-adjoint logarithm of a unitary with spectrum in `[−π,π]`; `spatialTensor` | yes: `v = exp(ih)` in the second Check; spatial tensors for `M̃` | |

**Adversarial table:**

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 4.1, Lean: `FreeGroup ι` Haagerup, every `ι` | `ι = ∅`; `F = ∅` | trivial group, `φ = 1`; `S = ∅`, `φ = δ₁`, Gram sum `Σ_cosets \|Σc\|² ≥ 0` | holds |
| same | `ι` uncountable, `F = {ab⁻¹a}`, `ε = 0.1` | `φ_t(ab⁻¹a) = e^(−3t)`, within 0.1 for `t < 0.0351`; support level sets are finite balls of `F₂` | holds; `[Countable ι]` was unused |
| wrong route: unweighted length on `F_∞` | `exp(−t\|·\|)` | `\|g\| ≤ 1` on infinitely many `g`, where `φ ≥ e^(−t)` | not c₀; finite `S` needed |
| docstring: A-P Ex. 16.1.2 "finite rank" | A-P p. 273 | source: `F_k`, `k ≥ 2`, proper word length | agrees |
| 2.2: relative amenability iff mean on `ℓ∞(Γ/Λ)` | `Λ = Γ`; `{1} ≤ ℤ`; `⟨a⟩ ≤ F₂` | yes/yes; yes/yes; no/no (co-amenable amenable subgroup forces `F₂` amenable) | sides agree |
| 3.4: gap on complement of invariants | trivial rep on `ℂ`; `λ_(F₂)`; `λ_ℤ` | vacuous gap (Def 15.1.1 fails); Kesten radius `√3/2`; Følner gives `2/n → 0` | agrees with Checks |
| 3.4: full ⇔ gap ⇔ not Γ ⇔ trivial central sequences | `R`; `L(F₂)` | `R`: all four fail; `L(F₂)`: all four hold | consistent |
| 7.1: hyperfinite cost (Gaboriau III.3) | free `ℤ`-action; `x ↦ x+1/n`; trivial | `1`; `1 − 1/n`; `0` | agrees with Checks |
| 7.1: compression (Gaboriau II.6 (2)) | `C = 2`, `t = 1/2`; `t = 2`, `n = 2` | `1·1 = ½(C−1)`, `C = 3` (not 4); `C(R₂) = 3/2`, `C(R²) = 3/2` | holds for all `t` |
| 8.1: no (1.4.3)(a)–(c) | trivial deformation, `x = u`, `y₁ = u*` | (c): `1` against `0` | README asks less |
| 8.1: wording of (b) (C02) | 10.2's `α₁(u_i) = v_iu_i` | generation holds; `⟨xα₁(y), v₁²⟩ = 0` | span not dense |
| 3.4: Corollary 15.1.4 (C04) | A-P pp. 257–259 | Def 15.1.1: (i)–(iii) ⇔ `ι_G ⊀ π`; Cor 15.1.4: `Sp(h) ⊂ [−1, 1−δ]` | different statements |
| pin vs `Suggested.lean` (C01, C03) | Tau Ceti `f98bd9c`, as on `main` | Kazhdan–Margulis, Burger, countable Haagerup proved there | restated here |
| Downstream consumers paragraph | four roadmaps on `main` | each cites the named sections | true |

- Source locators checked against the text: 11, all in changed passages (A-P §13.4.3, Ex. 13.12, Thm 13.4.4, Rem. 15.1.2, Thms 15.3.2, 15.2.4, 15.2.3, Ex. 16.1.2; Gaboriau Props III.3, II.6; Popa SR I (1.4.3), ICM §§6.2–6.3); the rest of the seeded sample lies in untouched text.
- Library declarations opened at the pin: Mathlib `FreeGroup.map_injective`; Tau Ceti `TauCeti.HasHaagerupProperty`, `TauCeti.hasHaagerupProperty_freeGroup`, `TauCeti.HasHaagerupProperty.of_forall_finset_subset`, `Subgroup.RelativePropertyT`, `TauCeti.relativePropertyT_inl_slTwo`, `Subgroup.relativePropertyT_inl_of_not_amenable`, `TauCeti.slTwoAction`, and the 3.1/4.1 declarations of C03.
- Cross-roadmap citations resolved: 18 rows above; no cited id is dropped by an open pull request; the parent pull request differs from this head only by its ClassicalErgodicTheory hunks (checked by diff; `Suggested.lean` identical), and it and the core-roadmaps pull request merge cleanly with this one.
- Duplication audit: merge base and head have the same 10 layers, headings and ids; no item removed; the completed Haagerup item is generalised to any rank.
- Overlap check: read Subfactors, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras, CategoricalOperatorAlgebras; correspondences and factor basic construction owned by Subfactors, group algebras and crossed products by VonNeumannAlgebras (both cited here), relative amenability by FactorRigidity (cited by AmenableTracesOnCStarAlgebras); CategoricalOperatorAlgebras shares nothing with the change.
- Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; nothing changes outside the pull request's four roadmap folders.
- Elaboration: three `declaration uses 'sorry'` warnings (lines 83, 91, 115) and nothing else; `hasHaagerupProperty_freeGroup` elaborates to `∀ (ι : Type u_1), HasHaagerupProperty (FreeGroup ι)`, as README 4.1 says; `simp`, `infer_instance` and `aesop` leave it open.
- Pull request text: title and FactorRigidity bullet agree with the head (six locators: 3 A-P, 2 Gaboriau, 1 Popa); no correction.

Source independence: changed passages only. 9 changed passages (summary sentence, 1.1 citation, 2.2 bullet, two 3.4 sentences, 4.1 route, two 7.1 bullets, 8.1 sentence, `Suggested.lean` docstring) compared with 4 sources (anantharaman-popa-ii1, gaboriau, popa-strong-rigidity-i, popa-icm2006), none shared beyond formulas and the forced phrase "invariant mean on ℓ∞(Γ/Λ)"; largest share anantharaman-popa-ii1, about 49 of 70 locators; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 7 and 9 are Popa's trivial fundamental group of `L(ℤ²⋊F_n)` and his Bernoulli strong rigidity theorem (Popa, Strong rigidity I and II, Invent. Math. 2006), built on Gaboriau's cost theory (Invent. Math. 2000); Layer 10 is the deformation proof of solidity in Anantharaman–Popa, Chapter 19. Rests on the README's references and the texts read.

## Not verifiable

- Elaboration of the pinned Tau Ceti modules cited in C01 and C03: their object files are not built in this checkout, so their statements were read in the source at the pin.

Automatic checks set aside as false positives: run on this head without this pull request's folder list, the check for changes outside the roadmap folder flagged the README and Lean files of EigenvalueAndSingularValueInequalities, ReductiveGroups and SymplecticGeometry/IntegrableSystems as not supplier additions. Those three folders belong to this pull request and are reviewed separately.

## Source issues

- **Misprint** in anantharaman-popa-ii1 at Examples 16.1.2, p. 273: the source says condition (b) of conditional negative definiteness makes the double sum `Σ cᵢcⱼψ(gᵢ⁻¹gⱼ)` equal to 0 whenever `Σ cᵢ = 0`; it should say the sum is at most 0; affects nothing.
- **Misprint** in gaboriau at Proposition III.3, p. 58: the source says the sum defining `d(R)` runs over `n ∈ ℕ*` while its terms are `(1/i)·μ(X_i)`; the index should be `i ∈ ℕ*`; affects nothing.

## For the human reviewers

- none
