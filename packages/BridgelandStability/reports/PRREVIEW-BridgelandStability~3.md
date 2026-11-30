# Review of BridgelandStability (pull request #3351 at 06b2f2f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review had no findings; its one format note (a long line) is not repaired and is repeated below. The whole roadmap was read again: every statement of the fifteen sampled sections was recomputed and checked against Bridgeland (2007, 2008), Bayer (2019), Bayer–Macrì–Stellari (2016) and Huybrechts (2014) at its locator, and the tilt now cited from EtaleDualityAndPerverseSheaves §2.3 agrees with that section on main. There is one small correction and two format notes, none blocking. For the human reviewers: one licence remark on the author's own public formalisation, and one source (Happel–Reiten–Smalø) that could not be read.

## C01 — The action of `ℂ` is stated with three hypotheses it does not use

`exists_complexAddAction` (`Suggested.lean`, line 227) carries `[Module.Free ℤ Λ]`, `[Module.Finite ℤ Λ]` and `[IsTriangulated C]`, so an implementer reads it as a statement about finite-rank lattices on triangulated categories, while §6.2 of the README builds the action already on `PreStabilityCondition v`. None of the three is needed: for `E ∈ P(φ + Re l)` one has `exp(−iπl) · m e^{iπ(φ + Re l)} = m e^{π Im l} e^{iπφ}` with `m e^{π Im l} > 0`; the shifted family `φ ↦ P(φ + Re l)` satisfies the slicing axioms with the same Harder–Narasimhan filtrations (phases lowered by `Re l`); and `(c • Z)_ℝ = c · Z_ℝ` for `c ≠ 0` has the same kernel, so the same `Q` works. The module docstring says the triangulated hypothesis is added to every headline on purpose (Convention 1), so this is the author's choice; if it stays, a clause in the docstring saying that the statement holds for every `Λ` and every pretriangulated `C` would tell the implementer so. Dropping the three binders from this one theorem would do the same.

## N01 — Three lines of `Suggested.lean` are over 100 characters

Lines 126 (105 characters, a docstring), 180 (105, the signature of `chargeTopology`) and 214 (111, the signature of `isCoveringMap_Z_restrict`, raised in the previous review). Break each.

## N02 — The extension-closure description of `P(I)` has two different locators

§0.3 (line 198) gives "the paragraph after Definition 3.3" and the docstring of `Slicing.interval` gives "the paragraph before Lemma 3.4". The passage is the second paragraph after Definition 3.3, which is the one directly before Lemma 3.4 (Bridgeland 2007, arXiv v3, p. 11); the docstring's locator is the exact one.

## Previous findings

The previous review (of `9f35889`) had no finding and no small correction.

- N01 (line 202, now line 214, over 100 characters) — not repaired; repeated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 slicing, HN filtration | `n = 0`; `n = 1`; zero category | `n = 0`: `obj 0` zero and `≅ E`, so `E = 0`; `n = 1`: `E ≅ A₁`; zero category: one slicing, `P φ = ⊤` | matches Definition 3.3 | none |
| §0.2 extreme phases; Checks | triangle `A → E → B`; `P ≡ 0`; shift by `c` | nonzero `A₁ → E` factors through `A` or maps nonzero to `B`: `φ⁺E ≤ max`; `P(φ) = P(φ − c)` forces `id_E = 0` | true | none |
| §0.3 intervals, Lemma 3.4 | `I = {φ}`, `∅`, closed `[t, t+1]` | `{φ}`: `n ≤ 1`, gives `P φ`; `∅`: zero objects, so "nonempty" is needed; `φ⁺A > φ⁺E ≥ t ≥ φ⁺B − 1` kills `A⁺ → B[−1]` | true for length `≤ 1`, as Bridgeland states | none |
| §0.4 `edist` | `s.shift c` against `s`; `edist = 0` | `s.P(φ + c) ⊆ s.interval [φ − ε, φ + ε]` iff `|c| ≤ ε`: value `|c|`; zero forces equal slices | agrees with Lemma 6.1, symmetrised | none |
| `exists_tStructure` (§1.2) | `ge 1`; heart; shift by one; bounded heart `A` | `ge 1 = P(≤ a)`, `Hom(P(>a), P(≤a)) = 0`; `le 0 ⊓ ge 0 = P((a, a+1])`; `(a+1).le 0 = P(>a)[1] = (a).le(−1)`; hearts `P(1) = A`, `P(2) = A[1]` | true | none |
| §1.2 Check, quiver `1 → 2` | all pairs of slices, `0 < ψ < φ ≤ 1` | higher→lower needs `Ext^{≤0}(P₁ or S₁, S₂) = 0` or negative Ext; `P₁ → S₁` mono and epi in `add(P₁, S₁)`, not iso | true | none |
| §2.1 Checks | quiver `1 → 2`, both charges | `Z(P₁) = 2i`; phases `1/4 < 1/2 < 3/4`, semistable; exchanged: `S₂` of phase `3/4 > 1/2`, HN `0 ⊂ S₂ ⊂ P₁` | true | none |
| §2.3 Proposition 5.3 | `−dim` and `i·dim` on vector spaces | same heart; `k ∈ P(1)` and `k ∈ P(1/2)`; heart of the slicing of `A` is `P(1) = A[0]` with `P(n) = A[n−1]` | bijection as stated | none |
| §3.1 support property | `v = 0`; `Λ = ℤ`, `Z(1) = i`; `Λ = ℤ²`, `Z = i(a + b√2)`; zero `E` | no ray condition possible; `ker Z_ℝ = 0`, `Q = |Z_ℝ|²` works; `ker Z_ℝ` a line, `|Z_ℝ|² = 0` there; `Q(0) = 0 ≥ 0` | true; `Q = K²|Z_ℝ|² − ‖x‖²` is quadratic for a Euclidean norm, as the README says | none |
| §3.4 stable objects | Mathlib Schur instance | `DivisionRing (End X)` for simple `X` needs kernels only (`Mathlib/CategoryTheory/Preadditive/Schur.lean:67`) | applies to the abelian `P(φ)` | none |
| §4.1 central charges | `Λ = 0`; rank `r` | one point; evaluation on a basis is a bijection to `Fin r → ℂ`, pointwise topology is the product one | true | none |
| §4.2 topology; Lemma 2.9 | `x = 0`; `ε ∈ (1/2, 1)`; Lean `⊓` | `x = 0` excluded (else `0 < 0`); `arcsin(sin πε) = π(1 − ε) < πε`; `⊓` of topologies is generated by both, the coarsest making both maps continuous | true | none |
| §4.3 Bridgeland's metric | `Λ = ℤ²`, `im v = ℤ × 0`, `Z(1,0) = i`, `Z(0,1) = 1` or `2` | both `Z_ℝ` injective, so both are stability conditions; masses see only `Z ∘ v`: `d = 0`; charges differ at `(0,1)` | pseudometric only; spanning hypothesis needed | none |
| `isLocalHomeomorph_Z`, `isCoveringMap_Z_restrict` (§5.1) | zero category; `Λ = 0`; `v = 0`; `σ.Z ∈ U` | `Stab ≅ Hom(Λ, ℂ)`, `Z = id`; a point or empty; empty; `hσ` gives `σ.Z ∈ negDefKernelCharges Q` since `realCharge` is the same `liftBaseChange` | true; binders `Free`, `Finite`, `IsTriangulated` present | none |
| §5.2 manifold | transition maps | `e ∘ Z ∘ (e ∘ Z)⁻¹ = id` on overlaps | analytic | none |
| §6.1 cover of `GL⁺(2, ℝ)` | `(1, φ+1)`, `(−1, φ+1)`, kernel, `λ ↦ (e^{−iπλ}, φ − Re λ)` | `e^{iπ(φ+1)} = −e^{iπφ}`: not an element; `−e^{iπφ} = e^{iπ(φ+1)}`: element, image of `λ = −1`; `T = 1` forces `f − id ∈ 2ℤ`, constant by monotonicity and periodicity | true | none |
| `exists_complexAddAction` (§6.2) | ray; `l₁ + l₂`; kernel; `[1]` with `g = −1`; `l = 2` | `e^{−iπl} m e^{iπ(φ + Re l)} = m e^{π Im l} e^{iπφ}`; both sides `(−Z, P(φ+1))`; `2·σ = (Z, P(φ+2)) ≠ σ` | true; needs none of `Free`, `Finite`, `IsTriangulated` | C01 |
| §7.1 tilt | `F = 0`; `T = 0`; heart of `t⁺` shifted | `t⁺.le 0 = t.le 1`, `t⁺.ge 0 = t.ge 1`: heart `A[−1]`, `A♯ = A`; `t⁺ = t`, `A♯ = A[1]`; `H⁻¹ ∈ F`, `H⁰ ∈ T` | agrees with EtaleDualityAndPerverseSheaves §2.3 and Huybrechts | none |
| §7.3 walls and chambers | primitive `v(E)`; non-open `B`; thin walls | JH factors `kᵢ v(E)`, `Σ kᵢ = 1` impossible for two factors, so some factor is non-proportional and `σ` lies on a wall; `Z(a)·conj Z(b) = r|Z(b)|²` real | true for every compact `B` (openness of the semistable locus in `𝒞` by sequences) | none |
| §8.1 vector spaces | `k[n]`; `λ·σ₀` | `Z(k[n]) = (−1)ⁿ i`, phase `1/2 + n`; `Re λ = 1/2 − φ(k)`, `Im λ = log|Z(k)|/π`: unique `λ`; `Z = i e^{−iπλ}` | true | none |
| §8.2 finite-length hearts | cone of `Z(Sᵢ)`; openness of `Im Z(Sᵢ) > 0` | finitely many points of `ℍ` span a closed cone in `ℍ ∪ {0}`, so `|Z(E)| ≥ c Σ nᵢ`; nearby `τ` keeps each `Sᵢ` in `P'((0,1))`, so the heart is `A` | true | none |

- Source locators checked against the text: 31, in six sources (Bridgeland 2007, arXiv v3: Definitions 2.1–2.3, Proposition 2.4, Lemma 3.2, Definition 3.3 and the two paragraphs after it, Lemma 3.4, Definition 5.1, Lemma 5.2, Proposition 5.3, Example 5.5, Definition 5.7, Lemmas 6.1 and 6.4, Proposition 8.1 and the paragraph after it, Lemma 8.2; Bridgeland 2008, arXiv v2: Definition 9.1, Lemma 9.2, Proposition 9.3; Bayer 2019, arXiv v3: Definition 1.1, Theorem 1.2, Definitions 2.1, 2.2, 2.7, Proposition 2.3, Lemmas 2.8–2.9, Corollary 2.10; Bayer–Macrì–Stellari, arXiv v2: Definitions A.2–A.3, Lemma A.4, Proposition A.5; Huybrechts, arXiv v2: Definition 1.10, Proposition 1.17, Lemma 2.14; Seidel–Thomas, arXiv v2: Proposition 2.10).
- Library declarations opened at the pin: Mathlib `ObjectProperty.IsTriangulatedClosed₂` and `extensionProduct` (`CategoryTheory/Triangulated/Subcategory.lean:67, 199`), `Abelian.TorsionTheory`, `IsTorsionClass`, `IsTorsionFreeClass` (`CategoryTheory/Abelian/TorsionTheory/Basic.lean:66, 80, 89`), the `JordanHolderLattice` instance for weakly lower modular lattices (`Order/JordanHolder.lean:82`), `TStructure.bounded` (`Triangulated/TStructure/Basic.lean:262`), `TStructure.heart` (`TStructure/Heart.lean:44`), `DerivedCategory.Bounded` (`Algebra/Homology/DerivedCategory/TStructure.lean:204`), `Complex.basisOneI`, `Matrix.GLPos`, `SimplyConnectedSpace`; no `IsModularLattice (Subobject X)` in Mathlib. Tau Ceti: `TriangulatedK0` with `of`, `of_distTriang`, `of_shift_one`, `of_shift`, `hom_ext`, `lift`, `map`, `mapEquiv` (`CategoryTheory/GrothendieckGroup/Triangulated.lean:152–381`), `AbelianK0`, `of_shortExact`, `lift` (`Abelian.lean:79, 108, 242`), `AbelianK0.finrankEquiv` (`FiniteDimensionalVectorSpace.lean:231`), `AbelianK0.boundedDerivedK0Equiv` (`Derived/Basic.lean:320`). On Tau Ceti's main branch and absent at the pin, as the README says: `heartAbelian`, `instAbelianHeartFullSubcategory`, `shortExact_iff_exists_distTriang`, `TauCeti.RankDegree` (rank in `ℕ`).
- Cross-roadmap citations resolved on main: EtaleDualityAndPerverseSheaves §2.3 (the paragraph "Tilting a `t`-structure along a torsion theory", lines 1625–1677: the formulas for `t⁺.le 0`, `t⁺.ge 0`, the torsion theory `(F, T[−1])` and both Checks agree); ZigzagPreprojective §8.2 (line 1069); ScatteringDiagrams, CountingBundlesAndHallAlgebrasOfCurves, K3Surfaces, SchemeAndStackFoundations exist. None unresolved.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (four, all on theorems); no admitted data, no `set_option`. `#check @name` types of all 14 declarations compared with the README: every section binder a statement needs is present; nothing changed.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, anonymous constructors with `rfl`, `trivial`, `aesop`): none of the four theorems closes; nothing is padding. A proved `example` in the same copy confirms that the topology on `Λ →+ ℂ` used by the instance is `chargeTopology Λ`.
- Pull request text read against the head: no sentence contradicted (the description already names the EtaleDualityAndPerverseSheaves supplier and the modular-lattice route to Jordan–Hölder). Files changed outside the folder: none.
- Headline theorems: the t-structures of a slicing, the deformation theorem in both forms and the action of `ℂ` are stated; Proposition 5.3, local finiteness, the mass metric, the manifold, the cover of `GL⁺(2, ℝ)`, autoequivalences, the tilt, walls and the two examples are each named in the module docstring with what they lack.

Overlap check: read StableInfinityCategories, PrestableInfinityCategories, GrothendieckEulerForms; nothing shared. A search of every roadmap on main and at the open heads for slicings, stability functions, Jordan–Hölder for subobjects, bounded t-structures and hearts, the cover of `GL⁺(2, ℝ)` and torsion theories found one owner of a shared object, EtaleDualityAndPerverseSheaves §2.3 (torsion theories and the tilt), which this roadmap cites; GeneralAlgebraicKTheoryPartII §3.1 treats bounded t-structures on stable ∞-categories, a different carrier.

Source independence: 16 passages compared with 6 sources, none shared; largest share Bridgeland 2007, 21 of 48 locators; contents compared with Bridgeland 2007 (§§2–9): independent (Layer 2 merges its §2 and §5 after its §3; Layer 4 merges §6 and the metric of §8; Layers 3, 7 and 8 come from other sources; the order is forced by the *Needs:* lines). Happel–Reiten–Smalø could not be read.

Research link: The headline is the deformation theorem of Bridgeland (2007, Theorem 1.2) in the effective form of Bayer–Macrì–Stellari (2016, Proposition A.5) and Bayer (2019, Theorem 1.2); Layer 7 is the wall-and-chamber input of Bridgeland's K3 paper (2008, §9). Rests on the README's references and the texts read.

## Not verifiable

- Happel–Reiten–Smalø, Chapter I, Proposition 2.1 (AMS Memoir 575): no legal copy found; the statement it is cited for was checked against Huybrechts 2014, Proposition 1.17 and the sentence after it (its text, lines 495–523).
- Kontsevich–Soibelman, §§1.2 and 2.1: not opened; the README cites it only for the origin of the support property, and Bayer–Macrì–Stellari attribute Definition A.2 and Lemma A.4 to the same two sections (its text, lines 1671 and 1689).
- Ownership against open pull requests was checked through the roadmap search tools at their indexed heads.

Automatic checks set aside as false positives: the comparison of elaborated signatures reported the section binders of 13 declarations as dropped, although each elaborated type shows them; it compares the source spelling `[Category.{v} C]` with the printed `CategoryTheory.Category.{u_1, u_2} C`.

## Source issues

- **Gap** in Bridgeland, *Stability conditions on K3 surfaces* (arXiv:math/0307164v2) at the proof of Proposition 9.3, p. 23: the source says a small metric ball around a point of the component can be chosen inside that component of the compact set minus the walls; it should be argued with the ball intersected with the component (a sequence in the component converging to the point), since a compact set may have empty interior; affects the proof.
- **Misprint** in Bridgeland, *Stability conditions on K3 surfaces* (arXiv:math/0307164v2) at the proof of Proposition 9.3, p. 23: the source says the half-plane consists of the phases strictly between `φ − 1/2` and `φ − 1/2`; it should be strictly between `φ − 1/2` and `φ + 1/2`; affects nothing.
- **Gap** in Bayer–Macrì–Stellari (arXiv:1410.1585v2) at Lemma A.4, p. 37: the source says that for an arbitrary norm the function `C²|Z(w)|² − ‖w‖²` is a quadratic form; it should be taken for a Euclidean norm, to which every norm is equivalent after changing the constant; affects the proof.
- **Misprint** in Bayer, *A short proof of the deformation property* (arXiv:1606.02169v3) at Lemma 2.9, p. 5: the source says the bound on `|W(v) − Z(v)| / |Z(v)|` holds for all `v` with `Q(v) ≥ 0`; it should be for all nonzero such `v`, the quotient being `0/0` at `v = 0`; affects nothing.

## For the human reviewers

- **Licence.** The Provenance section names the author's own repository derived-alg-geo-lean (MIT/Apache-2.0). Its `Slicing` structure (`Weak/Foundation/Slicing.lean`) has the same six axioms as `TauCetiRoadmap/BridgelandStability/Suggested.lean` lines 97–104, with different field names and a different `HNFiltration`.
- **Not tested.** Happel–Reiten–Smalø (AMS Memoir 575) could not be read; its one locator (§7.1) was checked only through Huybrechts' notes.
