<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48322#issuecomment-8142904216 -->
Red team round 1 pass b (claude) of f1c8bbf

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (1.1(c) against the module text of OAI26lib Shell.lean; 3.4(g), the Summary's crystal-theory bullet and the module docstring of `Suggested.lean` against OAI26lib Theory.lean; the display paragraph of 3.4(d) against OAI26lib Display.lean and against Lau14 Section 2.1; 3.7(b) against Lau14 Section 2.1; the `V♯` sentence against the proof of Lau14 Lemma 2.3; 3.4(i) against OAI26TCD Definition 13.10), none shared beyond formulas and standard names; largest share OAI26lib, 22 of 28 locator groups; contents compared with OAI26lib's folder CrystallineCohomology: independent (a folder of Lean files has no chapter order; the order 1.1 → 2.2 → 2.3 → 3.4 is forced by the *Needs:* lines of 2.2, 2.3 and 3.4, and 1.5, 3.6, 3.7 have no counterpart file). Only 3 of the 35 library files the locators name were opened in this pass (Theory.lean, Shell.lean, Display.lean).

**Research link:** Layer 3 builds the crystal and the class of crystal theories used at the characteristic in OpenAI's 2026 formal proof that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary and on OAI26lib Theory.lean and Lau14 Section 2.1.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of importance: OAI26lib (github.com/openai/math, not refereed; three files read at the manifest's commit) carries shells, initial shells and crystal theories. Field: arithmetic algebraic geometry. Lau14 (Algebra Number Theory 8, 2014, venue as the manifest gives it) is background for frames. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The status of 3.4(h), filed as "proved by a term without hypotheses" and "closed", is restated as the repository's own account.

   The filed text (board issue 45404, §4(h)) says that the class of weak universality is proved in the collection's Lean development by a term without hypotheses, that the assembly file defines one crystal theory from it, and "this definition is closed"; its only caveat is that the proofs were consulted as text and nothing was built. The README adds an attribution the filed text does not make: in 3.4(h), line 885, "this definition is closed, by the repository's own account", and in the Conventions, lines 58–60, "That the collection's Lean development proves a statement is the repository's own account". The package report says why, under its doubts about the filed text: the library was not built, so the status is carried "as 'by the repository's own account'". That is a doubt acted on in the text: a status filed as proved in a named formal development is carried as filed, and a doubt about it is reported, not written into the roadmap as "asserted by" the source. A later consumer (the README's own consumers take "the formal library's closed crystal theory", line 1068) reads a hedged status where an unhedged one was filed.

   The smallest change: in 3.4(h) end the sentence at "this definition is closed"; in the Conventions replace the sentence of lines 58–60 by what the filed text says ("the collection's proofs were read as text; nothing was built"). The module docstring and the rest of 3.4(h) need no change. I checked the mathematics of (h) independently of this: (C1)–(C3) follow from 3.4(a) and (C4) from 3.4(b)(v) with 3.4(d)(iii), and the fields of the class in OAI26lib Theory.lean (OAI26lib lines 28–86, in Theory.lean) are the README's (C1)–(C4) with the same direction of `V`.

**Summary.** One finding, a departure from the filed text in how a status is worded (R01); the repair is two sentences. Nothing else blocks: every identity of the three added sections (1.5, 3.6, 3.7) and every Check recomputes, the cited sections exist in the suppliers' current texts and state what is used, the library names exist at the pins, and the source locators I could open hold. Four small corrections and two format notes, none blocking.

Source independence: 9 passages compared with 3 sources (1.1(c) against the module text of OAI26lib Shell.lean; 3.4(g), the Summary's crystal-theory bullet and the module docstring of `Suggested.lean` against OAI26lib Theory.lean; the display paragraph of 3.4(d) against OAI26lib Display.lean and against Lau14 Section 2.1; 3.7(b) against Lau14 Section 2.1; the `V♯` sentence against the proof of Lau14 Lemma 2.3; 3.4(i) against OAI26TCD Definition 13.10), none shared beyond formulas and standard names; largest share OAI26lib, 22 of 28 locator groups; contents compared with OAI26lib's folder CrystallineCohomology: independent (a folder of Lean files has no chapter order; the order 1.1 → 2.2 → 2.3 → 3.4 is forced by the *Needs:* lines of 2.2, 2.3 and 3.4, and 1.5, 3.6, 3.7 have no counterpart file). Only 3 of the 35 library files the locators name were opened in this pass (Theory.lean, Shell.lean, Display.lean).

Research link: Layer 3 builds the crystal and the class of crystal theories used at the characteristic in OpenAI's 2026 formal proof that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary and on OAI26lib Theory.lean and Lau14 Section 2.1.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of importance: OAI26lib (github.com/openai/math, not refereed; three files read at the manifest's commit) carries shells, initial shells and crystal theories. Field: arithmetic algebraic geometry. Lau14 (Algebra Number Theory 8, 2014, venue as the manifest gives it) is background for frames. No cited author matches the pull request's author.

## C01 — The Check of 3.4(g) says `c_(x,y)(V)` "is not even defined"; it is defined whenever `r_y = r_x`.

The Check on the direction of (C4), line 875, argues that `V` has source `(A, r_y)`, so only `c_(y,x)(V)` makes sense. That holds when `r_y ≠ r_x`. In the README's own example of 3.4(b) (`T = ℤ_p`, `σ = id`, so `S = 𝔽_p`, `Frob_S = id`, `s_y = s_x` and `r_y = r_x`) the points `x` and `y` coincide and `c_(x,y)(V) = c_(y,x)(V)` is defined. Add "unless `r_y = r_x`" (the direction is then pinned by the type of `V` in general, not in this instance).

## C02 — The *Needs:* lines cite the four family suppliers without section ids and send the reader to the layer's Dependencies paragraph.

Each *Needs:* line ends "and the sections of CrystalsAndSyntomicWindows, … that the Dependencies of this layer list for this section" (lines 337–340, 508–509, 581–582, 931–933, 988–989, 1028–1029). Every id is in the Dependencies paragraphs (lines 385–387, 596–600, 1046–1054), in the signed form, and I checked each of them below, so no edge is lost today; the section check passes because the four suppliers are not yet readable roadmaps. For the port: once they are, the ids belong on the *Needs:* lines themselves (`CrystalsAndSyntomicWindows §§1.1, 1.2 and 2.3`, `CrystalsAndSyntomicWindowsPartII §§1.1 and 1.2`, `CrystalsAndSyntomicWindowsPartIII §§1.1, 2.2, 3.3 and 4.4`, `AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5`), since a *Needs:* line is what the tools read.

## C03 — The acceptance-test paragraph and the contracts say Tau Ceti has the frame and normal pairs; it also has the tilde module, which is the carrier of the display's `Ψ`.

`TauCeti.DisplayFrame.Tilde` (TauCeti/RingTheory/DisplayFrame/Tilde.lean) is the module `τ M₁`, and its module docstring describes a display over a frame as a normal pair with an isomorphism `τ M₁ ≅ M`. The Conventions (lines 121–124), the module docstring of `Suggested.lean` (lines 29–31) and the contracts "From Tau Ceti" omit it, so an implementer of 3.4(d) and 3.7 would not learn that the normal representation `Ψ` has a pinned home. It does not make the crystal headline statable (the matrices `Φ`, `V`, `P` exist only through an initial shell, and Tau Ceti declares no display structure: I searched the pinned library for one), so the docstring's conclusion stands. Name `TauCeti.DisplayFrame.Tilde` beside the frame and normal pairs.

## C04 — The first Check of 1.1(a) fails at `p = 1`, which the section admits.

1.1 takes `p` to be any natural number. For `p = 1`, `pR = R`, so `ℤ[x] → ℤ`, `x ↦ 0`, does satisfy the factorisation clause (the only ring in which `1 = 0` is the zero ring), while the Check, line 146, says it does not. Say "for `p ≠ 1`" or "for `p` prime" in that Check.

## N01 — Lau's word for the structure of 3.4(d) is "window".

3.4(d), lines 757–760, says Lau "states [the laws of a display] over every frame"; Lau14 Section 2.1 calls the object an `F`-window. The Conventions explain why this roadmap says "display over a frame"; half a line in 3.4(d) ("Lau's windows") would let a reader find it in the source.

## N02 — The model's section is written `j` in 2.3(c) and `i` in the contract for AbelianDualityAndLiftingPartII §3.5(e).

Line 562 has `j : (A, id_k) → (B, π)`; line 1196 has "`i`, `r` with `r∘i = id`". One letter in both places (the filed text has `j`; `i` is also the map of the vector extension).

## Supplier citations

The four family suppliers are accepted designs on the board, earlier in the merge order; I read CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII at `packages/<Name>/design/README.md`, CrystalsAndSyntomicWindowsPartIII at its package head f4d8e2d, and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII on main. Ids are those of the layers' Dependencies paragraphs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes | yes | `D`, `E` for every natural `p`, `x ↦ Dx` injective for `p` regular; dual numbers of a test ring; lift `f̃` unique with `q′f̃ = fq`; coordinates of `i(εv)` are `(0, v)` |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 (paragraph *Dual numbers*) | yes | yes | `p` divides `a + bε` iff it divides both; `r[ε]` a reduction |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes | yes | §1.1(a)(i) gives `1 − pa` a unit and `p` in the Jacobson radical; a universal vector extension has `A` an abelian scheme, `q` onto on points |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes | yes | §1.2(i) gives `E(s) → E(φ∘s)` onto for kernel in the radical of `pR`; §2.3(d) is the problem with class of test rings as a parameter |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f), 4.4(g) | yes | yes | (g)(ii): `ε·v` for `jet(v)` when `p` divides `v`; (g)(iii): `(0, v)` for `i(v)`, trivial modulo `p` iff `p` divides `v`; arcs for `p` prime; uniqueness over test rings |
| 2.2 | AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) | yes | yes | universality over `s` for a class of rings |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | yes | yes | §1.1 is stated for every natural `p`, `K` dagger-finite, every test ring, as 2.3(c) quotes it; §3.3(c) gives coordinates of `U` and `U_B` |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | the model's fields are those of 2.3(c) (`k` a domain and a principal ideal ring; the section is written `i` there) |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes | yes | `V∘Fr = p`, `Fr∘V = p`, tangent map of `Fr` zero, naturality of both; `i(pc x) = E(Frob)x − F̃r(x)`; `Ṽ` kills vector points |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes | yes | edge map, derivation fixing a point, logarithmic derivative |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | yes (main) | yes | §0.11 states the laws over `D_R` only, as the README says; §0.13 is the display of a `p`-divisible group |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) (Checks only) | yes | yes | `GW`, `σ(T) = T^p` a Frobenius lift, `δ = T d/dT`, `δσ = pσδ` |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes | yes | `Fr_B∘f = f^(p)∘Fr_A`, `V_B∘f^(p) = f∘V_A` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | yes (main) | yes | display morphisms there are pair maps commuting with `Ψ`; equivalent to the README's form |

## The adversarial pass

`Suggested.lean` declares nothing (an empty namespace), so there is no Lean declaration to tabulate; the rows are the README's targets, added sections first.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) `ker π ⊆ pR` | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`; `p = 1`; `π = id` | `p²ℤ ⊆ pℤ`; `(x) ⊄ pℤ[x]` for `p ≥ 2`; at `p = 1`, `pR = R ⊇ (x)` | Check false at `p = 1` | C04 |
| 1.1(c) Checks | `H = M`, `vec = id`; `T` with `p = 0`, `ρ = id` | (S8) forces `q = 0` against `q` onto; `ker H(id) = 0`, `vec(pM) = 0`, `vec(M) ≅ T^(2n) ≠ 0` | hold | none |
| 1.1(d)(iii), (iv) | `p = 0`; `p` regular | `pv = pw ⇒ v = w`; `u = p(a + εb)`, `vec(pa) = 0 ⇒ u = ε·pb` | hold | none |
| 1.1(e) shape modulo `p` | `f = p·id`; nonzero (Lie, vector) block | `L = p·1 ≡ 0`, `Tan(p·id) = 0`; `q f̃(i(εw)) = f(q i(εw)) = 0` | hold | none |
| 1.1(f)(i) | `ℤ → 𝔽_p`, `1 + p` | `1 + p ≥ 2`, not a unit; Jacobson radical of `ℤ` is `0` | negative control holds | none |
| 1.1(f)(ii) | `e = [[1,0],[c,0]]`, `a = (1, c̄)ᵀ`, `b = (1,0)` | `e² = e`; `ba = 1`; `ab = ρ(e)`; `a₀b₀ = [[1,0],[c+p,0]] ≠ e`; `i₀ = e a₀ = (1,c)ᵀ`, `d = 1`, `j₀ = (1,0)`, `i₀j₀ = e`, `j₀i₀ = 1`; in general `ug = g = ue` with `u = 1 − e + g` | holds | none |
| 1.1(g) Checks | `p = 0` in `T`; matrix `E` for `D` | `ins(1,0) = vec(p,0) = 0`; `vec(E(1,0)) = vec(1,0)`, first block nonzero modulo `p` | hold | none |
| 1.5(a)–(c) | `H′ = H`; rescaled shell `vec′ = vec∘A`, `A = s(1 + pN₀)` | `u = id`, `U = 1`; (S2), (S3), (S5), (S7), (S11)–(S13) rechecked for `H′`, `lin′ = lin∘A`; `val(vec v) = vec′(A⁻¹v)` so `U_s = A⁻¹` | hold | none |
| 2.2(b) Checks | `p = 0`; `p·x = 0`; pushout without points trivial modulo `p`, `T = ℤ_p`, `n ≥ 1`; `n = 0` | `Rel = {(i(u), −(0,u))}`; `p·v = 0 ⇒ v = 0`; kernel of reduction on `A(ℤ_p)` nonzero, `κ°(y) = vec°(w) ⇒ y = i(u) ⇒ q(y) = 0` | hold | none |
| 2.2(d) Step 5 | arc `(S, i₁, left, right, δ, ℓ)` | `p·w(x) = w(p·x) = right∘w(y) = left∘w(y) = w(0) = 0` | holds | none |
| 2.3(a) Checks | `ι = r = id` | `e = 1`; `tr(e) = tr(IJ) = tr(JI) = 2n_X` | hold | none |
| 2.3 Example, rank 0 | zero shell with `ℤ/2` at non-test rings | no map and no axiom involves a non-test ring; zero response unique | holds | none |
| 3.4(b) Check | block shapes modulo `p`; `n = 1`, `Tan V = b = 1`, `a = M = 0` | `VΦ ≡ 0`; `ΦV ≡ [[0,0],[b·Tan V + M·a, 0]]`; instance gives `[[0,0],[1,0]]` | holds | none |
| 3.4(d) display laws | general | `F(Dx) = PEDσ(x) = p·Pσ(x) = p·F₁(Dx)`; `pa·x = D(E(ax))`, `F₁(pa·x) = PEσ(a)σ(x) = σ(a)F(x)`; `F(x₁,0) + F₁(0,x₂) = Pσ(x)`; `ΦF₁(Dx) = Dσ(x) = σ(Dx)` | hold | none |
| 3.4(d) Checks | `σ₁(a + bε) = σ(a)`; `n = 1`; `p = 2`, `ℤ_2`, `σ = id` | `σ₁(x) − x^p = p(t − a^(p−1)bε)`; `D·M = pT × T`, `E·M = T × pT`; constant `2` against `2 − [4]` with ghost components `−2, −14, …` | hold | none |
| 3.4(e) complex | composite at `x` | `−∇(P(σx)) + V(σ∇(Dx)) = 0` by (L7), `V = PE` | holds | none |
| 3.4(g) (C4) | `r_y ≠ r_x`; `ℤ_p`, `σ = id` | type of `V` forces `c_(y,x)`; at `σ = id`, `x = y` and `c_(x,y)(V)` is defined | Check overstated | C01 |
| 3.6(a) | `U = u·1`, `u = 1 + pT`, `δ = T d/dT` | `G′ = G − u⁻¹δ(u)`; `∇′(ue_i) = uGe_i`; wrong sign leaves `2δ(u)e_i`; `u⁻¹δ(u) = pT(1 + pT)⁻¹` | holds | none |
| 3.6(b), (c) | general; swapped variant on `GW` | `Φ′ = σ(U)ΦU⁻¹`, `V′ = UVσ(U)⁻¹`, `V′Φ′ = p`; `D(1 + END) = (1 + pN)D`; `Φ′UPW = D`; `WE = Eσ(U)⁻¹`, `P′E = V′`; variant gives `p((1 + pT)/(1 + pT^p))² ≠ p` | hold | none |
| 3.6(d), (e) | general | `vec′(Φ′Ud q) = vec′(σ(U)Φd q) = vec′(Φ′d′(u q))`; `D⁻¹UD = 1 + EN′D` | hold | none |
| 3.6 last Check | rank 0, `R[1/p]` | `1 − p·(1/p) = 0` not a unit, so not weakly complete; `Q = 0`, `Q′ = ℤ/2` | holds | none |
| 3.7(a) | `n = 1`, `C = [[a,b],[c,d]]`; `g = p·id`; `g = Fr` | `D⁻¹CD = [[a, b/p],[pc, d]]`; `Φ_Y P_Y σ(D⁻¹CD) = σ(C)D = Φ_Y C P_X`; `CF₁(Dx) = F₁(CDx)`; `C = p·1` | holds | none |
| 3.7(b) | strict map `φ`, `φσ = σ′φ` | `φ(V) = V′`, `φ(P) = P′`, `φ^*[g] = [g′]` | holds | none |
| Layer 3 Example | `n = 1`, `p = 3`, `P = [[0,1],[1,0]]` | `F₁(3,1) = P(1,1) = (1,1)`, `P(3,1) = (1,3)`; `V = PE ≡ [[0,0],[1,0]]`, `Φ = DP⁻¹ ≡ [[0,0],[1,0]]`, consistent with the shapes of 3.4(b) | holds | none |

## Dependency and section checks

Dependency check: `depcheck: 178 roadmaps, 1061 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line for this roadmap). Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).

## Verified sound

- Declarations read: 0 (the file declares none); the module docstring names the four headlines of the Summary with the carriers each lacks. I agree none is statable: the pinned libraries have no shells, no homomorphisms of fibres and no universal vector extensions in cocycle form, and no display structure (C03 for what Tau Ceti does have). The matrix lemmas of 1.1(f) are statable and rightly not stated as headlines. No padding, no `set_option`, no sorry'd data.
- Targets read: all 7 sections (1.1, 1.5, 2.2, 2.3, 3.4, 3.6, 3.7) with every clause, Check and Example; 24 rows recomputed above.
- Checks tested: 50 Check bullets and 9 Examples read and evaluated against the statements of their sections; 2 are corrected (C01, C04) and none is vacuous.
- Library names opened at the pins: Mathlib `RingHom.map_det`, `Ring.mem_jacobson_iff` (`x ∈ Ring.jacobson R ↔ ∀ y, IsUnit (x * y + 1)`), `Ideal.isUnit_of_sub_one_mem_jacobson`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.mulVec_surjective_iff_isUnit`; Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift`, `TauCeti.DisplayFrame.ofFrobeniusLift` (hypotheses: `p` regular and in the Jacobson radical, as the README says), `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`, `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`, `TauCeti.NormalPair`, `Submodule.NormalDecomposition`. All exist with the stated content.
- Locators verified: Lau14 Section 2.1 (frames, windows, normal representations, base change; Lau14 lines 509–546) and Lemma 2.3 (`V♯`, in its proof; Lau14 lines 558–563); OAI26TCD Section 13.3.1, Definition 13.10 on printed p. 68, (13.2) and (13.4) on p. 69 (OAI26TCD lines 3399–3445); OAI26lib Theory.lean (`Model.Pt`, `FamilyData`, `Comparison` with four laws, `Theory` with two fields), Shell.lean (`Base.Idx`, `Base.M`, `Shell` with the fourteen named fields), Display.lean (all 26 declaration names of the locator, `nabla_d` with the hypothesis `δ(σx) = p·σ(δx)`, and the docstring's "display matrix" and "filtered lattice").
- Sibling citations checked: 17 rows above, plus the comparison-only sections AbelianSchemesAndArithmeticModuli §§A4.2, A4.6 (with its Check on `ℤ/4`), A4.7, A4.CR.7.2 and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.13, all on main.
- Ownership: no roadmap on main or open pull request states shells, initial shells, crystal theories or a display over the frame of a Frobenius lift (searched by object). The package adds nothing to a supplier and changes nothing outside its folder and its report.
- Policy: no `lemma`, no pull-request number, no machine path, no source line number in the README or the Lean file; every section has a *Needs:* line and a locator.
- Filed text: 4 sections compared; departures: R01. The filed "§0.11 there" for the display of a `p`-divisible group is cited at §0.13, where main states it: a plain slip, correctly followed. The filed `P_s` is written `pr_s`; filed §1(f) is carried in its general form.

## Not verifiable

- The 32 files of OAI26lib that the locators name and I did not open (Arrow, Response, Q, the Lift and Summand files, FAction, Theta, Package, TheoryProof and the rest): their declaration names and the T2 routes were not compared with the text.
- That the published version of Lau14 numbers Lemma 2.3 as the arXiv version does: the published text was not opened; Tau Ceti's own files cite "Lemma 2.3, p. 2215" of the published version, which agrees.
- CrystalsAndSyntomicWindows §1.2(i), used for (S4) in 2.2(b), rests in that roadmap's present text on a statement planned for another roadmap; that is the supplier's to settle and changes nothing here.

## Questions for the author

- 3.7(a) calls `g ↦ C(g)` "an additive functor from homomorphisms of fibres over `ρ` to displays over `F_σ`". Are the objects the pairs (a base with an initial shell, `s`)? One clause naming them would fix the source category.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is machine-written, Apache-2.0 by the manifest's note (`sources.toml`, `version_note`); the copyright placeholder of that licence file is not filled in, by the filed text's account.
- Not tested: OAI26lib has the largest share of the locators (22 of 28 groups); 3 of its 35 named files were read, so wording and routes were not compared for the other 32.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f1c8bbf7261b74c0d618ce9ba91ac5fc957fb4a9", "job": "RT-CrystalsAndSyntomicWindowsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
