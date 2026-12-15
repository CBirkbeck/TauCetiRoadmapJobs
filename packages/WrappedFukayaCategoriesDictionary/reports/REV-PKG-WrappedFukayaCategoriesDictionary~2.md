<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7746708529 -->
Review (claude) of 5e2ae09

Verdict: needs_changes

**Source independence:** 12 further passages compared with 5 sources this round (CKNS, NS20, GPS24a, GPS24b, GPS20), on top of the 22 of round 1, none shared beyond what a definition forces (longest common run 7 words, the null-homotopy and lift sentence at CKNS line 289); largest share GPS24a, 80 of 321 locators; contents compared with GPS24a: independent.

**Research link:** Layers 1–8 are the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) state sectorial descent, the Künneth embedding and generation; Layers 9–10 that of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende for microsheaves and perverse microsheaves, used by Gunningham–Safronov and Hedicke–Shelukhin. Rests on the README's Downstream consumers and on GPS24a §1 and CKNS §1.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Over an infinite-dimensional base a null-homotopy of `X → BU → B(U/O)` need not come from a real form `B ⊗ ℂ ≅ E ⊕ ℂ^k` with finite `k`, so the third "Prove" bullet of §5.4 is false as stated

   The third bullet of §5.4 (line 791) says that, for `E` classified by `X → BU`, "a null-homotopy of `X → BU → B(U/O)` is a stable real form of `E`: a real bundle `B` with `B ⊗_ℝ ℂ ≅ E ⊕ ℂ^k`, that is, the Lagrangian subbundle `B ⊂ E ⊕ ℂ^k` of a stable polarization". The base `X` is the "paracompact Hausdorff space" of the paragraph above, and §5.3 defines a stable polarization with one finite `k`. An implementer is thus asked to prove an identification of null-homotopies with finite-rank real forms, and only one direction of it holds at that generality.

   Take `X = U/O` (a CW complex, so paracompact Hausdorff) and `E` trivial. The classifying map is constant, so null-homotopies of the composite are the maps `X → Ω B(U/O) = U/O`; take the identity. A real form with a finite `k` is a map that factors through some `U(m)/O(m)`, a closed manifold of dimension `m(m+1)/2`. But `H*(U/O; ℤ/2)` is the exterior algebra on classes `w_i` of degree `i`, nonzero in degree `1 + 2 + ⋯ + j` for every `j` (the product `w₁ ⋯ w_j`), so the identity is not homotopic to a map through any `U(m)/O(m)`. The direction the roadmap uses (a stable polarization gives a null-homotopy, the last sentence of the bullet and the "Prove" of §10.2) is true for every `X`. The converse holds when `X` has the homotopy type of a CW complex of finite dimension `d`, for instance a manifold: `BO(m) → BO` is `m`-connected, so a lift to `BO` comes from `BO(m)` once `m > d`. CKNS avoids the issue by defining a stable polarization as the null-homotopy (CKNS line 327).

   The smallest change: in that bullet say that a real form `B ⊗_ℝ ℂ ≅ E ⊕ ℂ^k` determines a null-homotopy of `X → BU → B(U/O)`, and that every null-homotopy arises this way when `X` has the homotopy type of a finite-dimensional CW complex, in particular for a manifold; add `X = U/O` with the identity map as a negative-control Check. On that instance the amended bullet claims nothing false.

**Summary.** The repair of round 1 is sound: the classifying spaces behind Maslov data now have owners or are stated here (new §5.4 and the rewritten §10.2), the false splitting `B²Pic(ℤ) = B²ℤ × B³(ℤ/2)` is gone, and `Suggested.lean` elaborates with `sorry` as its only warning. One finding blocks, in the new §5.4: a null-homotopy of `X → BU → B(U/O)` is said to be the same as a real form `B ⊗ ℂ ≅ E ⊕ ℂ^k` with a finite `k`, over any paracompact Hausdorff base, and that fails on an infinite-dimensional base. There are three small corrections and three format notes, none blocking.

## C01 — The identification of the Lagrangian Grassmannian with `U(n)/O(n)` in §5.4 is stated on main by CalibratedGeometry §5.2 and is cited only from the literature

§5.4 (line 763) says that `U(n)` acts transitively on the Lagrangian subspaces of `ℂⁿ` with stabilizer `O(n)`, "so the Lagrangian Grassmannian is `U(n)/O(n)`", with GPS24b and CKNS as its only references, and the Scope paragraph says of the objects of §5.4 that "no roadmap states them". CalibratedGeometry §5.2 on main (earlier in the merge order) constructs `U(n)/SO(n)` through the unitary-frame quotient with its determinant phase map to `U(1)`, states the unoriented quotient `U(n)/O(n)` separately, and gives its comparison with the unoriented Lagrangian locus; `det²` here is the square of that phase. The stable `U/O` and `B(U/O)` are indeed stated nowhere else. Cite CalibratedGeometry §5.2 for the fixed-rank identification (in the sentence, in the `*Needs:*` line of §5.4, in the Layer 5 Dependencies and as a `### From TauCetiRoadmap.CalibratedGeometry` entry), and let the Scope paragraph say that it is the stable objects that no roadmap states.

## C02 — The Scope bullet credits GeneralizedCohomology §5.4 with complexification `ko → ku`, which §5.4 of this roadmap builds itself

The bullet (line 1667) reads "connective `ko`, `ku` with complexification (§5.4)" under what GeneralizedCohomology owns. That section constructs `ko` and `ku` from the skeletal bipermutative categories and compares their zeroth spaces with `ℤ × BO` and `ℤ × BU`; it uses a map `c` in formulas (`c(a) = 2u²`) but has no construction of `ko → ku`. The body of §5.4 here is accurate: it builds `c` from the inclusions `O(r) ⊂ U(r)` through the machine of GeneralizedCohomology §2.8, and the supplier contract for GeneralizedCohomology does not mention complexification. Make the Scope bullet agree: "connective `ko` and `ku` (§5.4)", with complexification stated in §5.4 of this roadmap.

## C03 — The module docstring says README §9.1 "states the agreement in degree `0`", while §9.1 states it in every cohomological degree for a sheaf placed in degree `0`

The new sentence of the "Not statable" item in `Suggested.lean` can be read as an agreement of `H⁰` only. §9.1 proves `Hⁿ RΓ(W, RΓ_Z F) ≅ H_Zⁿ(W, F)` for all `n`, for a single sheaf `F` in degree `0`. Write "states the agreement for a single sheaf placed in degree `0`".

## N01 — In §10.2 the letter `U` is both the contact manifold and the stable unitary group

"A `C`-Maslov datum on `U` is a null-homotopy of `U → BU → B(U/O) → B²Pic(C)`" (line 1489) uses both meanings in one formula, and §5.4 fixes `U = colim U(n)`. Another letter for the contact manifold in §10.2 (CKNS writes `V`) would remove the clash.

## N02 — The Maslov map is written with the micro sign in seven places and `μsh` with the Greek letter

`µ_C`, `Bµ_C`, `µ_D`, `Bµ_ℤ` in §10.2 use U+00B5; the other thirty-seven occurrences (`μsh`, `μ_p`) use U+03BC, so a search for one misses the other.

## N03 — The two additions still cite works their suppliers' reference lists lack

Carried from round 1: the DGAInfinity §2.5 unit cites Lyubashenko and the EnhancedDerivedSheaves E2.10 unit cites Nadler–Shende; the reference and downstream-consumer lines of the two suppliers are added with the units at the port.

## Questions for the author

- §5.4 obtains `c : ko → ku` "through the functoriality of the Γ-space machine of GeneralizedCohomology §2.8". That section constructs the machine for permutative and bipermutative inputs and cites the K-theory multifunctor, but has no sentence on functors between inputs. Is functoriality in (bi)permutative functors meant to be read off the multifunctor, or should §5.4 state it as a step of its own?
- §10.2 takes cores of the invertible objects of a compactly generated `C` and applies the Γ-space machine. Is the smallness of `Pic(C)` (invertible objects are compact when the unit is, not in general) meant to be handled by the universe convention of §10.1 ("a small stable category of the next universe")?

## Verified sound

**Round 1, finding by finding.**

- F01 (classifying spaces of Maslov data unsupplied): repaired. §5.4 now reads "Their classifying spaces are TopologicalKTheory T1.6a's stable Grassmannians `BO` and `BU` … and GeneralizedCohomology's `BSp`" and "Define `B(U/O) = Ω^∞ cofib(c)`"; §10.2 defines `Pic(C)`, `pic(C)`, `BⁿPic(C)` and the Maslov map, and its `*Needs:*` line no longer cites AlgebraicTopology §8.8. Every supplier section named was opened (table below). The repair introduced R01.
- C01 (GPS20 Lemma 2.31 hypotheses): repaired, "that keep the two properties of GPS20 Proposition 2.25 (support in `F₀ × ℂ` …, and agreement with functions `f_(±∞)` …)".
- C02 (Tau Ceti's supported cohomology): repaired in §9.1, the Scope bullet, "From Tau Ceti" and the docstring; the four declarations exist at the pin (below). Residue: C03.
- C03 (proved `example`): repaired, the `example` is gone.
- N01: repaired ("for a manifold `X` modelled on a real normed space `E`"; finite dimension now at the theorems). N02: partly, the `*Needs:*` line of E2.10 moved before the Checks; the list lines remain for the port (N03).

**Elaboration.** `lake env lean` on `packages/WrappedFukayaCategoriesDictionary/Suggested.lean` from the content checkout: five warnings, all `declaration uses sorry` (lines 118, 130, 147, 193, 206), no error; no `set_option`, no sorried data. The elaborated types of the nine declarations were compared with the README statements: `IsWeinstein` carries no `FiniteDimensional` binder, as §2.1 now says, and the three Weinstein theorems carry `[FiniteDimensional ℝ E]`, `[T2Space M]`, `[I.Boundaryless]`; nothing else differs.

**One-tactic probe**, all five sorried theorems, on a scratch copy with `first | rfl | simp | infer_instance | simp [inertiaIndex, inertiaForm, liouvilleSkeleton] | (intros; exact?)`: none closes. No padding.

**Headline theorems** (README Summary). (1) Weinstein skeleton: stated (`IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion`, `IsWeinstein.isClosed_subcritical`), the "mostly Lagrangian" predicate named in the docstring as not statable. (2) Inertia index: stated (`inertiaIndex_modEq`, `inertiaIndex_eq_signature_lerayForm`). (3) Microstalk shift and zero-section microstalk: named as not statable, the reason checked against the pin (`RΓ_Z` on unbounded complexes is absent; only single-sheaf supported `Ext` exists). Every backticked name the README presents as its own is declared in `Suggested.lean`.

**Library declarations opened at the pin this round.** Tau Ceti: `CategoryTheory.Sheaf.supportedSubmodule` and `CategoryTheory.Sheaf.supportedModuleH` (`TauCeti/Topology/Sheaves/SupportedCohomology/Module.lean`, with `Q_S(W)` the cokernel of `R_(W∖S) → R_W` and `H_Sⁿ = Extⁿ(Q_S(W), F)` in its header), `CategoryTheory.Sheaf.supportedSubmoduleSheaf` (`Sections.lean`), `CategoryTheory.Sheaf.rightDerivedSupportedSubmoduleSectionsIso` (`Derived.lean`), `TauCeti.SymplecticForm.exists_compatible` (`TauCeti/Geometry/Symplectic/ExistsCompatible.lean`: `[FiniteDimensional ℝ V]`, `∃ J, ω.Compatible J`; its docstring says the smooth fibrewise statement is not proved, which matches "on each fibre"). Mathlib: `Matrix.unitaryGroup`, `Matrix.orthogonalGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`). The declarations listed in round 1 are unchanged text and were not reopened.

**Sampled locators** (15 targets; all read in the extractions, each supports the statement).
§1.1, §2.1, §4.2, §5.2, §10.1: unchanged since round 1, where each was read with line references; this round I reread GPS24a §1.2 for §4.2 (GPS24a lines 297–303) and GPS24b Remark 5.2 for §5.2 (GPS24b lines 1498–1526). §1.5: GPS24a Definition 1.7 and Example 1.9 (lines 354–360, 388–396; the accumulating-Legendrian non-example is at 391–393). §4.1: GPS24a (1.2)–(1.3), Corollary 3.9, Definition 1.7 (lines 268–274, 2084, 354); GPS20 Definition 2.33, §2.8 (lines 938–940); Syl19 Definitions 2.3, 2.5 (lines 253, 281). §4.3: GPS24a (1.5), (1.9) (lines 297–303, 331). §5.4: CKNS Definition 3.1, the paragraph before Example 3.3, the paragraphs before Lemma 3.4 and before Definition 3.5, Lemma 3.7, Definition 3.8, proof of Lemma 3.9 (lines 264–369); NS20 §10 opening, §10.1.2, footnote 11 (lines 2157–2162, 2197–2206, 2248). §6.2: GPS24a Definitions 2.9, 2.25, 2.34, 2.36, 2.38, 2.41 (lines 1233, 1618–1640, 1803–1907); GPS20 Definition 2.42, Lemmas 2.43–2.44 (lines 1164–1198). §6.8: GPS20 Remark 2.8, Convention 3.1, §3.8, Lemma 3.42, Proposition 3.43 (lines 475, 1297, 2349–2425); GPS24a Remark 2.33 (line 1777); GPS24b §5.2 (line 1374). §8.1: Sei01 §(2a)–(2b), §(3a) (lines 65, 92, 177); GPS24a footnote 5 (lines 570–575); GiP17 Definitions 1.4, 1.9, 6.3, Proposition 6.2 (lines 40, 99, 881, 869). §8.2: GPS24a footnote 4, Example 1.23, Definition 8.19, Proposition 8.20, Corollaries 1.17, 1.27 (lines 566, 645, 3850, 3886, 545, 683); Sei01 §(5a)–(5b), §(6a) (lines 474, 505, 627). §9.2: Gui23 Definition 1.2.1, Notation 1.2.2, Example 1.2.3 (lines 486–507); GPS24b §4.3 and footnote 8 (lines 1031, 1049). §10.2: NS20 (23)–(24), §10.4 on `B²Pic(C)`, Proposition 10.7, Corollary 10.9, Theorem 10.10, Proposition 10.11, Definitions 10.16, 10.18, Theorem 10.17 (lines 2190–2206, 2363–2365, 2382–2433, 2549–2589); CKNS Theorem 4.22, Definitions 4.23–4.24, Corollary 4.25, the paragraph before Theorem 4.26, Theorem 4.26, Remark 3.6, Lemma A.1, Proposition A.3 and the paragraph after it (lines 767–837, 333–341, 1481–1578). No locator was flagged by the author as unverified.

**Adversarial pass** (changed passages, sampled targets, headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.4 `B(U/O) = Ω^∞ cofib(c)` connected, `Ω B(U/O) ≃ U/O` | long exact sequence of `ko → ku → cofib` in degrees 0–3 | `π₀ = coker(ℤ → ℤ, id) = 0`; `π₁ = coker(ℤ/2 → 0) ⊕ ker(id) = 0`; `π₂`: `0 → ℤ → π₂ → ℤ/2 → 0`, equal to `ℤ` with `π₂ BU → π₂` multiplication by 2; `π₃ = ker(π₂ ko = ℤ/2 → ℤ) = ℤ/2` | matches `π₁(U/O) = ℤ`, `π₂(U/O) = ℤ/2` | none |
| §5.4 wrong direction (fourth Check) | cofibre of realification `ku → ko` | `π₀ = coker(ℤ → ℤ, ×2) = ℤ/2` | rejected by the Check | none |
| §5.4 `det²`, first Check | `θ ↦ e^(iθ)ℝ`, `θ ∈ [0, π]`; generator of `π₁ U(1)` | `det² = e^(2iθ)`, degree 1; image `e^(iθ)ℝ`, `θ ∈ [0, 2π]`, degree 2; cokernel `ℤ/2 = π₁ BO` | true | none |
| §5.4 `S²` Check | `c₁(TS²) = 2` | image in `π₂ B(U/O)`: `2 · 2 = 4 ≠ 0` | agrees with §5.3 and §5.1 | none |
| §5.4 `Sp` is 2-connected | `r = 1`; `r ≥ 2` | `Sp(1) = S³`, `π₂ = 0`; `π₂, π₃` of `S^(4r−1)` vanish for `r ≥ 2`, so `π₂ Sp(r) = π₂ Sp(r−1)`; `BSp` 3-connected, target 3-truncated, based mapping space contractible | true | none |
| §5.4 null-homotopy = finite real form | `X` a `d`-manifold; `X = U/O`, `E` trivial, identity map | `BO(m) → BO` is `m`-connected, lift exists for `m > d`; `H^N(U/O; ℤ/2) ≠ 0` for `N = j(j+1)/2`, all `j`, while `dim U(m)/O(m) = m(m+1)/2` | converse false for `X = U/O` | R01 |
| §10.2 `Pic(D(ℤ))` | homotopy groups; one and two deloopings | `π₀ = ℤ`, `π₁ = {±1}`, `π_k = H^(1−k)(ℤ) = 0` for `k ≥ 2`; `H³(K(ℤ,1); ℤ/2) = 0`; `Sq²(ρι₂) = (ρι₂)² ≠ 0` in `H⁴(ℂP^∞; ℤ/2)` | splits once as a space, not twice; the Check is true and GPS24b Remark 5.2 is not | none |
| §10.2 grading exists iff `2c₁ = 0` | `BU → τ_(≤2) B(U/O) = K(ℤ, 2)` | determined on `π₂`, multiplication by 2, so the class is `2c₁` | true; CKNS Example 3.3 agrees | none |
| §10.2 orientation data exist given a grading | fibre of `2c₁`: `BSU × K(ℤ/2, 1)` | `H³ = ℤ/2⟨w₁³⟩`; the class is a stable degree-2 operation on `w₁`, `Sq²(w₁) = 0` | true; torsor under `[U, B²(ℤ/2)] = H²(U; ℤ/2)` | none |
| §10.3 canonical datum is a `ℤ`-Maslov datum | `B(τ_(≤2)(U/O))` | `π₂ = ℤ`, `π₃ = ℤ/2`; equals `τ_(≤3) B(U/O)` as `B(U/O)` is connected; CKNS Theorem 4.26: `τ_(≤1)(J)` is an isomorphism on `π₀` (`ℤ`) and `π₁` (`ℤ/2`) | true | none |
| §9.1 agreement with Tau Ceti | `W = ℝ`, `Z = {0}`, `F = k_ℝ`; injective `I` | `H_Z⁰ = ker(k → k²) = 0`, `H_Z¹ = k²/k = k`, higher zero; `RΓ(ℝ, RΓ_({0}) k) = k[−1]`; `I` flasque, `I(W) → I(W∖Z)` onto, fibre `Γ_Z(W, I)` in degree 0 | true | C03 (docstring wording) |
| §3.5 cited fact (round-1 C01) | `F = pt` | `F₀ = pt`, `f_(±∞)` constants: both properties automatic | Checks unchanged, true | none |
| §1.5 mostly Legendrian | `n = 1`; `{0} ∪ {1/k}` | lower part has dimension `< 0`, empty, so a closed 0-dimensional submanifold: closed discrete; not a submanifold at `0` | Checks true | none |
| §4.1 stop removal | `(X, 𝔣) → (X, 𝔣′)`; `(X, ∅) → (X, 𝔣)` | condition `𝔣′ ∩ (∂∞X)° ⊆ 𝔣`, i.e. `𝔣′ ⊆ 𝔣` since stops lie in the interior; `𝔣 ⊆ ∅` fails | iff holds both ways | none |
| §4.2 relative skeleton | `𝔣 = ∅`; `(ℂ, {e^(iθ₀)})` | `𝔠_X`; closed ray, non-compact | compact iff `𝔣 = ∅` | none |
| §4.3 product stop | `𝔤 = ∅`, `Y = ℂ`; `(ℂ, {±∞})` | `𝔣 × {0}`; `(𝔣 × {0}) ∪ (𝔣 × {±∞} × ℝ) ∪ (𝔠_X × {±∞}) = (𝔠_X × {±∞}) ∪ (𝔣 × ℝ)`, the stop of GPS24a (1.9) | formula agrees with (1.5) and (1.9) | none |
| §6.2 Floer data | `∂X = ∅`, `𝔣 = ∅` | no boundary neighbourhood, projection condition empty | Check true | none |
| §6.8 open sectors | `T*ℝ`; one-element decorated poset | fibre over `q` lies in `T*[−k, k]` for `k > |q|`; zero section: non-compact zero set of `Z`, in no sector; `P_(≤p)` a singleton, cofinite, no duplicates | Checks true | none |
| §8.1 vanishing cycles | `z²`; `Σ z_j²` | fibre `{±√w}`, cycle `{±1}`, thimble `[−1, 1]`; real sphere in `{Σ z_j² = 1}` | Checks true | none |
| §8.2 `z³ − 3z` | fibre over 0, real paths to `∓2` | `z³ − 3z + 2 = (z − 1)²(z + 2)`: roots `0, √3` merge at 1; `z³ − 3z − 2 = (z + 1)²(z − 2)`: roots `−√3, 0` merge at `−1`; one common point `0` | directed `A₂` | none |
| §9.2 microsupport | `k_([0,∞))` with `φ = ±x` | `φ = x`: stalk `k ≠ 0`; `φ = −x`: `fib(k → k) = 0`; so `ξ ≥ 0` at `0` | agrees with Gui23 Example 1.2.3 (iii) | none |
| `IsWeinstein` and its three theorems | `ℂⁿ`, `φ = ‖z‖²`; `dim 0`; index 0 | `dφ(Z) = r²`, `|Z|² = r²/4`, `|dφ|² = 4r²`, `δ = 4/17`; point: skeleton and stable set both `{pt}`, subcritical union empty and closed; `ℝ⁰ ↦ {p}` | hold; statements unchanged since round 1, whose rows carry the remaining values | none |
| `inertiaIndex_modEq`, `inertiaIndex_eq_signature_lerayForm` | `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x − ∂_ξ))`; two entries equal | `q = ab + bc − ca`, eigenvalues `½, ½, −1`, `τ = 1 ≡ n`; `q = σ(x₁ − x₃, x₂)`, `τ = 0 ≡ n + n` | hold; unchanged since round 1 | none |

**Supplier citations** (each opened on main): first those of the changed sections, then, one row per section and supplier, those of every other section, whose text is unchanged since round 1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | TopologicalKTheory T1.6a | yes | yes | fixed-rank `BO(n)`/`BU(n)` classification over arbitrary paracompact Hausdorff bases; `BO`, `BU` defined as rank-colimits with the stable pullback classification |
| §5.4 | GeneralizedCohomology §2.4 | yes | yes | stable category with cofibre triangles |
| §5.4, §10.2 | GeneralizedCohomology §2.8 | yes | yes | Γ-spaces, very special ones and the Ω-spectrum theorem, permutative and bipermutative input; see Questions on functoriality |
| §5.4 | GeneralizedCohomology §4.0 | yes | yes | `Sp(r)` as quaternionic unitary matrices, first-column fibration, connected and simply connected, complex restriction |
| §5.4 | GeneralizedCohomology §4.5 | yes | yes | stable `BSp` through the designated inclusions |
| §5.4 | GeneralizedCohomology §5.4 | yes | yes for `ko`, `ku`; no for `ko → ku` | skeletal categories with endomorphisms `U(r)`, `O(r)`, zeroth spaces `ℤ × BU`, `ℤ × BO`; complexification is built in §5.4 here (C02) |
| §§5.2, 5.4 | AlgebraicTopology §8.8c | yes | yes | Eilenberg–MacLane models |
| §10.2 | GeneralizedCohomology §2.11 | yes | yes | `SSet.core`, straightening, monoidal structures as coCartesian fibrations over `N(Fin_*)` with Segal fibres, rectification |
| §10.2 | ContactGeometry Layers 4–5 | yes | yes | unchanged |
| §10.3 | ContactGeometry §1.2 | yes | yes | unchanged |
| §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes | yes | unchanged |
| §9.1 | TopologicalSheafCohomology §0.1 | yes | yes | unchanged |
| §9.1 | Hyperfunctions §0.1 | yes | yes | opens with Tau Ceti's `Ext^q(Q_S(W), F)`, as the README now says |
| §7.1 | DGAInfinity §2.5 | added by this package | yes | unit unchanged since round 1; id 2.5 still free (Layer 2 ends with §2.4) |
| §10.1 | EnhancedDerivedSheaves E2.10 | added by this package | yes | unit unchanged but for the place of its `*Needs:*` line; id E2.10 still free (Layer E2 ends with E2.9); it cites E0.2–E0.5, E0.8, E2.7, E3.2, all present |
| §1.1 | DGFloer §6.2 | yes | yes | Liouville domains, Liouville fields and completions inside an ambient manifold, on Tau Ceti's `IsLiouvilleDomain` and `IsLiouvilleCompletion` |
| §1.2 | ContactGeometry §§4.1, 4.3 | yes | yes | symplectization of a contact structure; Liouville fields and collars of contact-type hypersurfaces |
| §1.3 | DGFloer §6.0 | yes | yes | Hamiltonian vector fields `X_f = (ω♭)⁻¹ df` on `SmoothTwoForm` |
| §1.3 | ContactGeometry §2.2 | yes | yes | flows of contact vector fields, `φₜ^*α = gₜ α` |
| §1.4 | ContactGeometry Layer 2, §5.3 | yes | yes | Reeb and contact vector fields with their flows; Legendrian immersions and embeddings |
| §1.5 | CotangentLagrangian §2.3 | yes | yes | tangent-image predicates (isotropic, Lagrangian maps and embeddings) |
| §2.1 | MorseTheory §§1.2, 3.2 | yes | yes | critical Hessians and counts; proper Morse exhaustions bounded below (`exists_isMorse_isProperMap_bddBelow`) |
| §2.1 | CerfTheory §3.1 | yes | yes | gradient-like vector fields of a Morse function |
| §2.1 | HeegaardFloer §1.0a | yes | yes | stable and unstable manifolds at hyperbolic zeros of a `C^k` field |
| §2.2 | GeometricTopology §1.3 | yes | yes | gluing along the boundary and handle attachment |
| §2.2 | CerfTheory §3.2 | yes | yes | attaching and belt spheres, descending and ascending discs |
| §2.2 | ContactGeometry §5.3 | yes | yes | Legendrian submanifolds (isotropic attaching spheres are stated in §2.2 here) |
| §2.3 | ContactGeometry Layer 2, §5.4 | yes | yes | Reeb dynamics and contact vector fields; the strict Legendrian neighbourhood theorem |
| §3.1 | DGFloer §6.0 | yes | yes | Hamiltonian vector fields, for the defining function linear at infinity |
| §3.5 | DGFloer §6.2 | yes | yes | Liouville completions |
| §3.5 | GeometricTopology §1.3 | yes | yes | gluing along the boundary with collars |
| §4.1 | ContactGeometry §§5.3, 5.6 | yes | yes | Legendrians; unit cosphere bundles and unit conormals |
| §5.1 | CotangentLagrangian §2.3 | yes | yes | Lagrangian tangent images |
| §5.1 | CharacteristicClasses §3.2 | yes | yes | Chern classes (`2c₁`) |
| §5.2 | FukayaTheory FK1.1, Conventions | yes | yes | oriented supports with a background class in `H²(X; ℤ/2)` and relative spin lifts; grading group with parity, integer gradings from a Maslov cover |
| §5.2 | CharacteristicClasses §3.2 | yes | yes | Stiefel–Whitney classes (`w₂`) |
| §5.2 | AlgebraicTopology §8.8c | yes | yes | functorial abelian Eilenberg–MacLane models |
| §5.3 | ContactGeometry §5.1 | yes | yes | isotropic submanifolds and the conformal symplectic normal bundle |
| §6.1 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangian maps and their primitives |
| §6.1 | HeegaardFloer §5.1 | yes | yes | compact exact Lagrangians in a finite-type Liouville completion; §6.1 here states the cylindrical non-compact notion itself |
| §6.2 | HeegaardFloer §§4.1, 5.1–5.2 | yes | yes | compatible almost complex structures; no-escape confinement; action and energy of strips |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | perturbation data and domain-dependent almost complex structures |
| §6.2 | FukayaTheory FK2.1, FK2.1a | yes | yes | universal domains with strip-like ends and gluing; the allowed-data carrier with its Liouville instance (cylindrical `J`) |
| §6.3 | HeegaardFloer §5.2 | yes | yes | action and energy identities |
| §6.3 | FukayaTheory Layer 9, Conventions | yes | yes | continuation templates in the confined Liouville exact branch; degree and sign conventions |
| §6.5 | DGAInfinity §§2.3, 5.2, 7.3 | yes | yes | `A∞` categories; twisted objects; `A∞` quotients by full subcategories |
| §6.5 | FukayaTheory Layer 9 | yes | yes | continuation maps, for the comparison with compact branes |
| §6.6 | ContactGeometry §§3.2, 5.3 | yes | yes | contact Darboux charts; Legendrians |
| §6.7 | DGAInfinity §§2.3, 7.3 | yes | yes | `A∞` functors; universal property of the quotient |
| §6.8 | DGAInfinity §§2.3, 7.3 | yes | yes | as for §6.5 |
| §7.1 | DGAInfinity §§2.3–2.4 | yes | yes | `A∞` categories, functors, modules and bimodules |
| §8.1 | DGFloer §6.2 | yes | yes | Liouville domains and completions |
| §8.1 | ContactGeometry §5.3 | yes | yes | Legendrians |
| §8.1 | CotangentLagrangian §2.2 | yes | yes | exact Lagrangians |
| §8.2 | DGAInfinity §2.3 | yes | yes | `A∞` categories |
| §8.2 | FukayaTheory Layer 9 | yes | yes | compact exact categories and continuation |
| §9.5 | CotangentLagrangian §1.2 | yes | yes | Liouville and canonical forms of `T*M` |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2 | yes | yes | `Cat∞`; descent for sheaves of spaces (E2.7) |
| §10.1 | GeneralizedCohomology §2.11 | yes | yes | quotient of a small stable category by a full stable subcategory |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | the heart of a t-structure is abelian |

Dependency check: `depcheck: 33 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. TopologicalKTheory and GeneralizedCohomology are on main; no roadmap on the never-cite list is cited (HomotopySpheres, which lists `U/O` among the Bott spaces, is not).

**Duplication and ownership.** Searched the READMEs on main and at the open heads for `U/O` and `B(U/O)`, Picard space or spectrum, `B²Pic`, Lagrangian Grassmannian, Maslov data, microsheaves, Liouville sectors and wrapped Fukaya categories. The stable `U/O`, `B(U/O)`, `Pic(C)` and the Maslov map have no other owner; the fixed-rank `U(n)/O(n)` is in CalibratedGeometry §5.2 (C01); "Lagrangian Grassmannian" elsewhere is the algebraic variety (MordellLawrenceVenkatesh §3.6, ShimuraData); "Maslov data" in HeegaardFloer is the Maslov grading of generators. No open pull request changes or drops anything this roadmap cites, and no other pull request or package adds the ids 2.5 or E2.10.

Overlap check: read ContactGeometry, CotangentLagrangian, DGFloer (main), FukayaTheory, EmbeddedContactHomologyDictionary, GaugeQuiltFieldTheory (open); nothing shared.

Downstream use: GPS24b Theorem 1.1 (`Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`), 6 clauses: `W(T*M, Λ)` → §6.8; `Perf` → DGAInfinity §5.5; `Sh_Λ(M)` → §9.3 with Conventions 6; compact objects → EnhancedDerivedSheaves E0.8; grading/orientation data of the fibre polarization → §§5.2–5.3; `M` real-analytic, `Λ` subanalytic → declared outside the roadmap.
Downstream use: GPS24a Theorem 1.5 (Künneth embedding), 4 clauses: `W(X, 𝔣)` → §6.5; product stop → §4.3; cylindrization → §7.1; functor with two entries → DGAInfinity §2.5 (addition).
Downstream use: CKNS Theorem 6.13 (perverse t-structure), 5 clauses: complex contact `V`, `Ṽ` → §10.3; `μsh` → §10.1; canonical Maslov datum → §5.4 (`BSp`, `B(U/O)`, the canonical null-homotopy) with §§10.2–10.3 (`Pic`, `Bµ_C`); `ω_p^(−1)` → §10.3; hearts → EtaleDualityAndPerverseSheaves §2.1.
None of the three is statable at the pins, and the docstring says so for each strand.

**Principles.** No route-specific shortcut, no re-planned roadmap, single direction of supply, no algorithm, no gap token or "must provide" line, no machine path, pull-request number or process word in the README, the Lean file, the manifest or the additions. All sixteen cited works are in the manifest. The layers are the roadmap's own: §5.4 sits in Layer 5 because §5.3 feeds it and §§10.2–10.3 need it, not after any source's order.

Source independence: 12 further passages compared with 5 sources this round (CKNS, NS20, GPS24a, GPS24b, GPS20), on top of the 22 of round 1, none shared beyond what a definition forces (longest common run 7 words, the null-homotopy and lift sentence at CKNS line 289); largest share GPS24a, 80 of 321 locators; contents compared with GPS24a: independent.

Research link: Layers 1–8 are the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) state sectorial descent, the Künneth embedding and generation; Layers 9–10 that of Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende for microsheaves and perverse microsheaves, used by Gunningham–Safronov and Hedicke–Shelukhin. Rests on the README's Downstream consumers and on GPS24a §1 and CKNS §1.

## Not verifiable

- KS90 (uncertified, no text): its locators are cited beside Gui23 locators read in round 1, except the parity formula of §9.4, which the README proves.
- Lyu15, GS26, AS10 and the Sei00 locators of §5.1 were outside the sample and were not reopened this round; AS10 §3g, Lemma 3.12 and Remark 3.13, added to §6.4 by the repair, were not read by me.
- That `H*(U/O; ℤ/2)` is an exterior algebra on classes of each positive degree, used in R01, is the standard computation and was not read in a source of the manifest.
- Automatic checks set aside as false positives: the lead that `IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion` and `IsWeinstein.isClosed_subcritical` occur nowhere at the pins (they are this roadmap's own and `Suggested.lean` declares them); the lead that EnhancedDerivedSheaves has no E2.10 (the package adds it); the unknown identifier `about` (a word of a docstring); the lead that `IsWeinstein` lost `[FiniteDimensional ℝ E]` (its type does not mention it and §2.1 no longer asks for it).

## Source issues

- **Error** in GPS24b at Remark 5.2, printed pages 37–38: the source says the splitting of `Pic ℤ` as `ℤ × B(ℤ/2)` is one of infinite loop spaces and maps to a product in (5.6); it should be a splitting of spaces only, the twice-delooped target having nonzero k-invariant; affects a stated result.
- **Misprint** in CKNS at Remark 3.6, printed page 8: the source says the fibre sequence has `τ_(≤1)(U/O)` over base `ℤ` and deloops it twice; it should be the 1-truncation of the loop space of `U/O`, since `U/O` is connected; affects nothing; corrected in print at Lemma A.1.

## For the human reviewers

- Scope: the roadmap states definitions and proves no research theorem (README Summary, first paragraph); its three headline statements are elementary, and the research theorems it serves are cited remarks.
- Licence: NS20 and Gui23 are cited in the References as arXiv texts only; KS90 is uncertified and its nine citations were not read.
- Not tested: the bibliographic data of CKNS, GS26 and HS26 (journal volumes dated 2026 in the References) were not checked against the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5e2ae09c1a34efea16e8e13527862a0db70104d4", "job": "REV-PKG-WrappedFukayaCategoriesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
