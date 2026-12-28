<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48322#issuecomment-8141960336 -->
Review (claude) of f1c8bbf

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources, none shared; largest share OAI26lib, 22 of 26 locators; contents compared with OAI26lib: independent (a Lean library with no table of contents; the three layers group 33 files by subject, and their order is forced by the needs of 2.2 on 1.1, of 2.3 on 2.2 and of 3.4 on 2.3).

**Research link:** the crystal is an input of the formal proof, in the OpenAI Math Release collection (2026), that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over the frame of a Frobenius lift (Lau, 2014). Rests on the README Summary and Lau14 Section 2.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection, whose library carries all four headlines (read in its CrystallineCohomology files). Field: arithmetic geometry. Frames and windows: Lau, Algebra & Number Theory 8 (2014), venue as the manifest's DOI gives it.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, unsupported or unowned statement. The seven sampled sections agree with the formal library at their locators (all 333 declaration names of the README's locators are in the files named), every Check and worked value I recomputed holds, every supplier clause cited exists at the supplier's submitted head and states what is used, the Lean file elaborates with no message at all, and the filed text is carried without departure. There are three small corrections and three format notes, none blocking.

## C01 — The *Needs:* lines name the four family suppliers without any section id, so the section check's clean result says nothing about those citations.

The *Needs:* lines of 1.1, 2.2, 2.3, 3.4, 3.6 and 3.7 end with "the sections of CrystalsAndSyntomicWindows, … that the Dependencies of this layer list for this section", and the ids stand in the `### Dependencies` paragraphs only (the Conventions bullet on the family's suppliers says so). A reader who schedules from a *Needs:* line must look elsewhere for what it needs, and the section check has no clause to resolve. No edge is lost: I ran the dependency check against a copy of the merge order in which the four suppliers stand after this roadmap, and it reported the move "right after its last supplier CrystalsAndSyntomicWindowsPartIII (AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII also came after it)", so all four edges are read. The present form is forced while the suppliers are packages on the board and not yet roadmaps the check can read. The correction is for the port: once the four roadmaps are readable, write the signed ids on the *Needs:* lines themselves, as the Dependencies paragraphs already have them (for 1.1: `CrystalsAndSyntomicWindows §§1.1, 1.2 and 2.3`, `CrystalsAndSyntomicWindowsPartII §1.2`, `AbelianDualityAndLiftingPartII §§1.1 and 1.2`; likewise for the others).

## C02 — The Check on `p = 2` in 3.4(d) says the constant `2 − [4]` "differs from `2`" without naming the ring, and that holds only when `4 ≠ 0` there.

In the last Check of 3.4(d) (line 781) the frame `F_σ` is contrasted with "Zink's frame, whose constant `2 − [4]` differs from `2`", citing the Checks of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3. That Check on main reads: for `p = 2` the constant of `D_R` is `2 − [4]`, "which equals 2 exactly when 4R=0"; over `ℤ/4` the frame is a `p`-frame, and over `ℤ₂` the ghost components of the constant are `(−2, −14, −254, …)`, so it is not `2`. So the sentence is true over `ℤ₂`, the ring the Check ends on, and false over `𝔽₂` or `ℤ/4`. The supplier's name for the frame is the Dieudonné–Witt frame `D_R` (§0.3 uses "Zink" for the coefficient ring of §0.1). Smallest change: "unlike the Dieudonné–Witt frame `D_R` over a ring with `4 ≠ 0`, for instance `ℤ₂`, whose constant `2 − [4]` is not `2`".

## C03 — 3.7(b) uses the base change of a display along a strict frame map on Lau's authority alone, although FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.12 on main states it.

3.7(b) (lines 1004–1009) says that base change along a strict frame homomorphism applies `φ` to the matrix of the normal representation, with the locator Lau14, Section 2.1, and its *Needs:* line lists §0.11 only. I read Lau14 there (Lau14 lines 538–541: the base change functor in terms of normal representations, with the unit `u = 1` for a strict map) and the description is correct, so the stated identities `φ(V) = V′`, `φ(P) = P′` stand. But the notion has an owner on main: §0.12 "Base change of displays" of that roadmap ("A strict frame map sends (M,M₁,Ψ) to the base-changed pair and Ψ′ …", citing the same place in Lau for every prime). Add "FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.12, read over `F_σ`" beside the Lau locator in 3.7(b), and §0.12 to the *Needs:* line of 3.7, the Layer 3 Dependencies and the contract "From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII".

## N01 — Process words in the Conventions and the Scope.

"Filed `§N` is the section with minor id `N` …", "The sections 1.5, 3.6 and 3.7 are new" (Numbering), "the ids their texts give the filed sections" (The family's suppliers) and "cited where the filed text has them" (Scope, line 1101) describe how the text was made. A reader a year on needs only the numbering itself.

## N02 — The model's inclusion is `j` in 2.3(c) and `i` in the contract for AbelianDualityAndLiftingPartII §3.5(e).

2.3(c) writes `j : (A, id_k) → (B, π)` (line 562) and the contract writes "`i`, `r` with `r∘i = id`" (line 1196), the supplier's letter. One letter, or a clause saying `j` is the supplier's `i` (`i` being taken by the vector extension).

## N03 — The Scope bullet attributes "`1 − pa` a unit" to AbelianDualityAndLiftingPartII §§1.1(a)–(c).

That section defines weak completeness and mentions the unit fact in two Checks only; this README derives it itself in 1.1(f) (the sum of `(pⁿaⁿ)`), as its contract paragraph says correctly. The Scope bullet (line 1094) would read "with `1 − pa` a unit, derived in 1.1(f)".

## Verified sound

**Elaboration.** `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartIV/Suggested.lean`, run from the content repository at its pins, ends with no output: no error and no warning (the file declares nothing, so there is no `sorry`). No `set_option`, no sorry'd data, no declaration to probe for padding or to `#check`.

**Headline theorems (4, from the Summary).** The lifted case (2.2(d)), models (2.3(c)), the crystal (3.4(b)–(d)), crystal theories (3.4(g), (h)). None is stated in Lean and each is named in the module docstring with its missing carriers. I checked the reasons at the pin: the pinned Tau Ceti has `TauCeti.DisplayFrame` with `ofFrobeniusLift`, `Submodule.NormalDecomposition`, `TauCeti.NormalPair` and the tilde module of a normal pair (`TauCeti/RingTheory/DisplayFrame/`: `Basic.lean`, `FrobeniusLift.lean`, `NormalPair.lean`, `Tilde.lean`), and no structure of a display or window; neither library has groups given by their points over a base with universal vector extensions in cocycle form, shells or the weak logarithm. The one statable fragment, the matrix lemmas of 1.1(f), concerns arbitrary matrices over an arbitrary ring and is rightly kept out; the same holds for the purely matricial part of 3.4(d)(i)–(iii).

**Sources, the seeded sample (7 targets).** A script matched every name of the 22 locator groups against the 33 cached files of the formal library: 333 names, none missing. I then read the definitions and statements themselves:

- 1.1: `Shell` (OAI26lib `CrystallineCohomology/Shell.lean`, fields `map_id` … `jet_sp`) is (S1)–(S13) clause for clause, including `jet_p : jet (p • v) = vec (ep (p • v))` for (S12); `Response` and `Initial` (`Response.lean`) are (R1)–(R4) and the initiality clause over every `Y : Base p`, every shell and every `WTest p T`; `matrix_unit` and `lift_matrix_factorization` (`MatrixLift.lean`) are 1.1(f)(i), (ii) for a reduction of a weakly complete ring, the README's Jacobson-radical form being the wider one the filed text asks for.
- 1.5, 3.6, 3.7 have no source locator for their statements (routes written in the README); I verified them by computation (table below).
- 2.2: `Lifting` (`LiftQuot.lean`) has the fields `prime`, `R`, `A`, `U`, `coord`, `univ` (universal for `WTest p` at every `s`), its base has `K = R`, `π = id`, and `relations` is `Rel(s)` with the sign as in 2.2(b).
- 2.3: `Model` (`Model.lean`) has `prime`, `wc`, `regular`, `dagFinite`, `reduction`, `domain`, `principal`, `B`, `UB`, `i`, `r`, `retract`; `ModelInitial.lean` builds `lifting` from `WeakUniversality.universal m.dagFinite m.UB` and the summand with `σ = id`, as the route of 2.3(c) says.
- 3.4: `FAction.lean` (`cmp_id`, `cmp_comp`, `cmp_mod`, `Vφ`, `φV`, `φ_fst_zero`, `V_fst`, `V_right_zero`, `cmp_versch`, `φ_inj`) and `Display.lean` (`φP`, `P_unit`, `V_PE`, `P_map`, `fst_P`, `theta_vtil`, `d_spec`, `d_pc`, `d_ins`, `d_map`, `nabla_d`, `nabla_P`, `inf_d`) carry 3.4(a), (b), (d) with the hypotheses the README states (`nabla_d` and `nabla_P` take `δ (σ x) = p * σ (δ x)`; `theta_vtil` does not, as 3.4(f) remarks); `Theory.lean` has `Model.Pt`, `FamilyData`, `Comparison` (`map_id`, `map_comp`, `reduction`, `map_versch` with the direction `map y x` of (C4)) and the class `Theory` with the two fields of 3.4(g); `TheoryProof.lean` builds the instance from `[WeakUniversality]`, and `Assembly/BirchSwinnertonDyer.lean` defines `Crystal.Theory.functionBSD` with no argument from `WeakUniversality.functionBSD`, a theorem with no hypothesis, as 3.4(h) reports.
- Lau14: Section 2.1 (frames, windows, normal representations, base change; Lau14 lines 508–541) and Lemma 2.3 (`V♯` the unique linear map with `V♯(F₁(x)) = 1 ⊗ x`, `F♯V♯ = θ = V♯F♯`; Lau14 lines 558–570) say what 3.4(d) and 3.7(b) take from them.
- OAI26TCD: Section 13.3.1, Definition 13.10 on printed page 68, (13.2) and (13.4) on printed page 69, and the relation `FV = VF = p` there (OAI26TCD lines 3399–3445): a rational module of curves of a formal group, as 3.4(i) says.

**Library declarations opened at the pins.** Mathlib: `RingHom.map_det` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`, line 320); `Ideal.isUnit_of_sub_one_mem_jacobson` (line 282) and `Ring.mem_jacobson_iff` (line 294, "`x ∈ Ring.jacobson R ↔ ∀ y, IsUnit (x * y + 1)`") in `Mathlib/RingTheory/Jacobson/Ideal.lean`; `Matrix.isUnit_iff_isUnit_det` (line 125) and `Matrix.mulVec_surjective_iff_isUnit` (line 347) in `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`; `DualNumber` (`Mathlib/Algebra/DualNumber.lean`, line 46); `Derivation` (`Mathlib/RingTheory/Derivation/Basic.lean`, line 48). Tau Ceti: `TauCeti.DeltaRing.IsFrobeniusLift` (`TauCeti/RingTheory/DeltaRing/Basic.lean`, line 148); `TauCeti.DisplayFrame.ofFrobeniusLift` (line 85, hypotheses `IsRegular (p : S)` and `(p : S) ∈ Ring.jacobson S`, ideal `span {p}`), `isPFrame_ofFrobeniusLift` (line 132) and `Hom.ofFrobeniusLift` (line 148) in `TauCeti/RingTheory/DisplayFrame/FrobeniusLift.lean`; `Submodule.NormalDecomposition` (line 97) and `TauCeti.NormalPair` (line 420) in `TauCeti/RingTheory/DisplayFrame/NormalPair.lean`. All eleven exist with the statements the contracts give.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) factorisation clause `ker π ⊆ pR` | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`; `π = id` | `p²ℤ ⊆ pℤ`; `x ∈ ker`, `x ∉ pℤ[x]`; `0 ⊆ pR` | holds, fails, holds, as the Check says | none |
| 1.1(c) kernel of `H(ρ)` | `p = 0` in `T ≠ 0`, `n ≥ 1`, `ρ = id` | `ker H(id) = 0`; `vec(p·M(T)) = 0`; `vec(M(T)) ≅ T^(2n) ≠ 0` | (S5) is an inclusion; kernel is `vec(p·M(T))` | none |
| 1.1(d)(iii), (iv) | `p = 0` branch; `p` regular branch | `τ(v) = i(εw₂) = τ(0, w₂)` gives `v = w`; `pv = pw` gives `v = w`; `u = p(a + εb)`, `pa = 0`, `u = ε·pb` | routes close | none |
| 1.1(e) initial shell | `n = 0`, zero shell | groups `0`, `M = 0`, `E(s_j) = 0`: zero maps satisfy (R1)–(R4), unique | initial | none |
| 1.1(e) shape modulo `p` | `f = p·id` | `L = p·1`; first block `Tan(p·id) = 0` | consistent | none |
| 1.1(f)(i) | `ℤ → 𝔽_p`, `(1 + p)`; `ℤ_p` | reduces to `1`; not a unit of `ℤ` (`Jac ℤ = 0`); unit of `ℤ_p` | kernel condition needed | none |
| 1.1(f)(ii) | `e = [[1,0],[c,0]]`, `a = (1, c̄)ᵀ`, `b = (1, 0)` | `e² = e`; `ba = 1`; `ab = ρ(e)`; `i₀ = e·a₀ = (1, c)ᵀ`; `b₀i₀ = 1`, `d = 1`, `j₀ = (1, 0)`; `i₀j₀ = e`; general route: `g² = g`, `eg = g = ge`, `ug = g = ue` with `u = 1 − e + g ≡ 1` | holds | none |
| 1.1(g) `Q` and `ins` | `p = 0` in `T`; matrix `E` in place of `D` | `Q(s) = sp(E(s_id))`, `ins(1, 0) = vec(p, 0) = 0`; `{v : vec v ∈ Q} = {v₁ ∈ pT} = D·M(T)`, `vec(1, 0) ∉ Q` | (iii) needs `p` regular; `D` is forced | none |
| 1.5 uniqueness; rescaled shell | `vec′ = vec∘W`, `jet′ = jet∘W`, `W = s(1 + pN₀)` | (S7), (S13): `W = 1` when `p = 0`; (S12): `jet′(pv) = vec(ε·pWv) = vec′(ε·pv)`; (R2), (R4) with `lin′ = lin·W`; `u = id`, `vec(v) = vec′(W⁻¹v)`, so `U_s = W⁻¹` | an initial shell with `U_s ≠ 1` when `p·s(N₀) ≠ 0`; 1.5(b) `U ≡ 1` mod `p` holds | none |
| 2.2(b) `Rel(s)`, (S3), Checks | `p = 0` in `T`; `p·x = 0` with `p` regular; pushout without trivial points over `ℤ_p` | `Rel = {(i(u), −(0, u))}`; `p·v = 0` so `v = 0`, `κ(x) = 0`; `y` trivial mod `p` with `q(y) ≠ 0`: `κ°(y)` dies under `ρ` but `κ°(y) = vec°(w)` forces `y = i(u)` | Checks hold; (S5) fails for the pushout | none |
| 2.2(d) Step 5 | arc `(S, i₁, left, right, δ, ℓ)` | `right∘w(y) = w(p·x) = p·w(x)`, `left∘w(y) = w(0) = 0`, `p·ℓ(δ w(y)) = 0` | `p·w(x) = 0`, `w(x) = 0` | none |
| 2.3(a), (b) retract | `ι = r = id`; trace | `e = 1`, `I = J = 1`, `H_X = H`; `tr(e) = tr(JI) = 2n_X` | holds | none |
| 2.3(c) model | rank `0`: `A = Spec k`, `B = Spec R` | base maps: `s_π = id_k` for `X_m`, `t_π = π` for `X_Λ`, matching `j : (A, id_k) → (B, π)`; `H_m = 0` at every ring | route consistent | none |
| 3.4(b) shapes | `n = 1`, `Tan V = b = 1`, `a = M = 0` | `VΦ ≡ 0` by shapes; `ΦV ≡ [[0,0],[b·Tan V + M·a, 0]] = [[0,0],[1,0]]` | the further relation is needed, as the Check says | none |
| 3.4(c) `∇ = δ + G` | `Λ = L(1)` over `T[ε]` | `e₀(Λ) = 1`, `Λ ≡ 1` mod `p`, so `Λ = 1 + εpB`; `diff_(pδ)(vec w) = vec(εp(δw + Bw))` | `∇(w) = δw + Bw`, Leibniz rule holds | none |
| 3.4(d)(i)–(iii), (vii), (x) | general | `Φ(V·Dv/p) = Dv`; `Φv = Du′ = ΦPu′`; `ΦV = DE = ΦPE`; `Φ(Dv − Pσv) = ΦDv − Dσv`; `Φ∇(dq) = Φθ(q) − pσθ(q) = Φ(θ(q) − Vσθ(q))` | hold | none |
| 3.4(d) display laws | `F(x) = Vσx`, `F₁(Dx) = Pσx` | `F(Dx) = PEDσx = p·F₁(Dx)`; `F₁(pa·x) = PEσ(a)σx = σ(a)F(x)`; `F(x₁, 0) + F₁(0, x₂) = Pσx`; `Φ(F₁(Dx)) = σ(Dx)` | a display over `F_σ`; `P` the normal representation; `Φ` is `V♯` | none |
| 3.4(d)(xii) | `σ₁(a + bε) = σ(a)` | `σ₁(x) − x^p = p(t − a^(p−1)bε)`; `vec(p·d q) = p·q = vec(ε·pv)` | `d(q) = εv` | none |
| 3.4(d) Check `p = 2` | `D_R` over `ℤ₂`, `ℤ/4`, `𝔽₂` | ghost components `(−2, −14, …) ≠ 2`; `[4] = 0` when `4R = 0`, constant `2` | true over `ℤ₂` only | C02 |
| 3.4(e) three-term complex | composite at `x` | `∇(Dx − Pσx) − ∇(Dx) + PEσ∇(Dx) = −∇(Pσx) + Vσ∇(Dx) = 0` by (L7) | holds | none |
| 3.4(g), (h) | `p` not prime; (C1) | no model, empty comparison; `C(id) = L(id) = 1` | consistent with `Theory` | none |
| 3.6(b)–(d) transport | general; rescaled shell over `GW`, `U = 1 + pT` | `Φ′ = σ(U)ΦU⁻¹`; `D(1 + END) = (1 + pN)D`; `Φ′UPW = D`; `WE = Eσ(U)⁻¹`, `P′E = V′`; direct computation on the rescaled shell gives `Φ′ = σ(W)⁻¹ΦW`, the same; swapped variant gives `p·((1 + pT)/(1 + pT^p))² ≠ p` | holds; Check discriminates | none |
| 3.6(a) sign of `G′` | `U = u·1` | `G′ = G − u⁻¹δ(u)`; `∇′(ue_i) = δ(u)e_i + uG′e_i = uGe_i` | sign correct | none |
| 3.6 last Check | rank `0` model, `R[1/p]` | `R[1/p] ≠ 0`, `1 − p·(1/p) = 0` not a unit, so not weakly complete; `Q = 0`, `Q′ = ℤ/2` | holds | none |
| 3.7(a) | `n = 1`, `C = [[a, b],[c, d]]` | `D⁻¹CD = [[a, b/p],[pc, d]]`; `Φ_Y P_Y σ(D⁻¹CD) = σ(C)D = Φ_Y C P_X`; `C F(x) = F(Cx)`; `C F₁(Dx) = F₁(CDx)` | morphism of displays | none |
| 3.7(b) | strict map `F_σ → F_σ′` | Lau's base change with `u = 1` applies `φ` to `Ψ`; `φ(P) = P′` by 3.4(d)(iv) | holds | C03 (citation) |
| Layer 3 Example 1 | `n = 1`, `p = 3`, `P = [[0,1],[1,0]]` | `(3, 1) = D(1, 1)`, `F₁(3, 1) = P(1, 1) = (1, 1)`, `P(3, 1) = (1, 3)` | `P` is not `F₁` | none |

**Supplier citations.** The four family suppliers are packages on the board; I read each at the head of its submission (not on the content repository's main, where none of them is yet).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes | yes | 1.1(l) and 1.2(a) are stated "for every natural number `p`"; 2.3(e) for extensions universal over all rings |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes | its paragraph *Dual numbers*: divisibility of `a + bε`, `r[ε]` a reduction, every `p` |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes | yes | the unit fact is derived in 1.1(f) from linear growth (N03) |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes | yes | 1.2(i): kernel in the radical of `pR`, which covers a reduction |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c)–(g) | yes | yes | arc letters `(ι, λ, ρ, L)` there are `(i₁, left, right, ℓ)` here; 4.4(f) existence for `p` prime, the rest for every `p` |
| 2.2 | AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | yes | yes | 1.1 is stated for every `p ∈ ℕ`, `K` dagger-finite, every test ring |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | model fields agree with the formal library's `Model` |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes | yes | 2.3(b) has `V` for `A` smooth; a base's `A` is an abelian scheme |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | yes (main) | yes | §0.11 is over `D_R`; the README says it reads the laws over `F_σ` and cites Lau for every frame |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) | yes | yes | Checks only (`GW`) |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes | yes | naturality `Fr∘f = f^(p)∘Fr`, `V∘f^(p) = f∘V` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | yes (main) | yes | base change is §0.12 (C03) |

The comparison citations of 3.4(i), AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2, are on main and say what 3.4(i) reports, including the Check of §A4.6 on `(2) ⊂ ℤ/4`. The citation to FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.13 for displays of `p`-divisible groups matches main.

**Dependency check.**

```text
depcheck: 179 roadmaps, 1071 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The four family suppliers precede this roadmap in the merge order.

**Section check.**

```text
sections: 0 finding(s) against 6b016693098b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

See C01 for what this result does not cover.

**Duplication and ownership.** By object, in the pinned libraries: no lemma lifting an invertible matrix or a splitting of an idempotent matrix along a surjection with kernel in the Jacobson radical (Mathlib's idempotent lifting is for nil kernels, `Mathlib/RingTheory/Idempotents.lean`); no display over a frame; nothing on shells or universal vector extensions in cocycle form. In the roadmaps: the later parts of the family (the package of Part VI and the designs of Parts V and VII at their submitted heads) cite `CrystalsAndSyntomicWindowsPartIV` §§2.3(c), 3.4(d), 3.4(e), 3.4(g) and restate none of it; the suppliers' consumer lists name the clauses this roadmap uses. No open pull request changes this roadmap or drops an id it cites, and `additions.json` records no addition (the plan declared none).

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartV, VerticalFluxReductionPartIII, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, ShimuraVarietiesPartII; shared objects: frames, normal pairs, displays and their base change, owner FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11, 0.12 (cited, with §0.12 to be added, C03); nothing else shared.

**Downstream use.**

- Downstream use: a package of a model (3.4(e), used by Parts VI and VII), 6 clauses: model → 2.3(c) with AbelianDualityAndLiftingPartII §3.5(e); `Q`, `ins`, `red`, `pt` → 3.4(e) with 1.1(g) through 3.4(f); `P`, `d`, `V = PE` → 3.4(d); `G`, `θ`, `∇` → 3.4(c); laws (L), (D), naturality, (M), (N) → 3.4(f) from 3.4(c), (d) and 1.1(g); existence → 2.3(c) and 3.4(h) given weak universality (CrystalsAndSyntomicWindowsPartIII §1.1).
- Downstream use: a crystal theory (3.4(g), used by Part V), 4 clauses: family of packages → 3.4(f), (h); comparison maps → 3.4(a); (C1)–(C3) → 3.4(a) with CrystalsAndSyntomicWindows §2.3(e), (g); (C4) → 3.4(b)(v) and 3.4(d)(iii).
- In Lean: neither is stated; the docstring's reasons hold at the pins (above).

**Completeness and form.** Every section has a *Needs:* line; every layer has Examples and Dependencies; every statement has its hypotheses and either a locator or a route written out; no gap, no "must provide", no machine path, no pull-request number; `metadata.toml` has `topic = "math.AG"` and `core = true`; the manifest records the three cited works, none with a local path.

**Filed text.** The four numbered sections of the filed text (board issue 45404) are 1.1, 2.2, 2.3 and 3.4, with clause letters and labels kept. A script found 30 filed sentences with little wording in common with the README; I read each: all are *Needs*, *Source* and *Status* lines carried in other form, or the frame paragraph of §4(d), stated more precisely. Statuses are as filed (T1, T2, definitions; (h) given the class of weak universality, with the closed term at the assembly, which I read). Filed citations follow the suppliers' texts to their present ids (`§1(a)` of AbelianDualityAndLiftingPartII is §1.1(a), `§5(e)` is §3.5(e), Part III `§4` is §4.4, and so on). The end goal opens the Summary.

Filed text: 4 sections compared; departures: none

Source independence: 19 passages compared with 3 sources, none shared; largest share OAI26lib, 22 of 26 locators; contents compared with OAI26lib: independent (a Lean library with no table of contents; the three layers group 33 files by subject, and their order is forced by the needs of 2.2 on 1.1, of 2.3 on 2.2 and of 3.4 on 2.3).

Research link: the crystal is an input of the formal proof, in the OpenAI Math Release collection (2026), that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over the frame of a Frobenius lift (Lau, 2014). Rests on the README Summary and Lau14 Section 2.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection, whose library carries all four headlines (read in its CrystallineCohomology files). Field: arithmetic geometry. Frames and windows: Lau, Algebra & Number Theory 8 (2014), venue as the manifest's DOI gives it.

## Not verifiable

- Nothing of the formal library was built; I read its files as text, as the README says it does. That its proofs check is not something this review establishes.
- The published version of Lau14 (Section 2A) was not opened; I read arXiv v4, whose numbering the README cites, and the correspondence 2.1 ↔ 2A is the manifest's.
- The four family suppliers were read at the heads of their board submissions; one of them (CrystalsAndSyntomicWindows) has changes requested, so clause ids can still move before the port.

Automatic checks set aside as false positives: the four citations reported as naming roadmaps found nowhere (AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII) are packages on the board, in the merge order before this roadmap, and each cited clause was read there.

## Source issues

- none

## For the human reviewers

- Suppliers: the four family roadmaps this one rests on are board packages under review, not yet on the content repository's main; this package cannot be ported before them (`packages/CrystalsAndSyntomicWindowsPartIV/README.md`, Layer Dependencies).
- Scope: every headline rests on the OpenAI formal library (OAI26lib), machine-written and not refereed; I applied the maintainers' decision 1. No cited author or repository owner matches the package's author.
- Licence: the manifest records OAI26lib and OAI26TCD (host raw.githubusercontent.com, repository openai/math) under the class "author-page"; the filed text says the repository's Apache 2.0 licence has its copyright placeholder unfilled.
- Consumers: FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV, named in the Summary and under Downstream consumers, exist on the board as triaged targets only (no design yet).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f1c8bbf7261b74c0d618ce9ba91ac5fc957fb4a9", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
