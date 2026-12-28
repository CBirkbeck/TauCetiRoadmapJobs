<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48322#issuecomment-8142722476 -->
Red team round 1 pass a (claude) of f1c8bbf

Verdict: needs_changes

**Source independence:** 7 passages compared with 3 sources (the docstrings of Display.lean, Theory.lean, Q.lean and Model.lean of OAI26lib; Lau14 Section 2.1 and Lemma 2.3; OAI26TCD Definition 13.10), none shared beyond formulas; largest share OAI26lib, 25 of 31 locators; contents compared with OAI26lib's file list: the order 1.1 → 2.2 → 2.3 → 3.4 is forced by the needs lines (2.2 needs 1.1; 2.3 needs 1.1 and 2.2; 3.4 needs 1.1 and 2.3), three layers against 35 files, and 1.5, 3.6, 3.7 have no file: independent.

**Research link:** The crystal is the step at the characteristic of the formal proof that finiteness of one primary part of Ш gives the Birch–Swinnerton-Dyer formula over function fields (OpenAI, 2026); its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary, Lau14 Section 2.1 and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's lean/OAI carries every headline and notion (18 files opened), which meets the tests of published mathematics, personal mathematics and fit. Field: arithmetic geometry. Lau14 (Algebra & Number Theory 8, 2014, venue not opened at the publisher) carries only the frame language.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The README turns the filed status of the closed crystal theory into something "the repository's own account" asserts, which the filed text does not do

   The filed text is the specification, and its statuses are carried as filed: a status is not rewritten
   as asserted by a source. The filed text, §4(h) (board issue 45404), says that the class of weak
   universality is proved in the collection's Lean development by a term without hypotheses, that the
   assembly file defines one crystal theory by applying the construction to that term, and that "this
   definition is closed". Its paragraph on statuses says only that the proofs were consulted as text and
   nothing was built. The README weakens this in two places. In the Conventions, bullet "Rings and
   universes" (lines 58–60), it says that the collection's Lean development proving a statement "is the
   repository's own account". In 3.4(h) (lines 885–886) it says the definition is closed "by the
   repository's own account". 3.4(h) is the filed headline, so a reader now takes the closure of the
   headline's instance as hearsay.

   The named development bears the filed status out as text. In OAI26lib,
   Assembly/BirchSwinnertonDyer.lean, `WeakUniversality.functionBSD` is a `theorem` whose statement is
   the class itself, with no binder (lines 369–370 of that file), and
   `Crystal.Theory.functionBSD` is a definition that applies the instance of `Theory` to that term and
   to nothing else (lines 374–377). So there is no ground for the hedge beyond "not built", which the
   filed text already says in its own way.

   Smallest repair: in 3.4(h) end the sentence at "this definition is closed."; in the Conventions
   replace the sentence "That the collection's Lean development proves a statement is the repository's
   own account; this roadmap reads that development as text." by "The collection's proofs were read as
   text; nothing was built." The doubt (nothing was built) belongs in the repair's report, where the
   package's report already has it.

**Summary.** One finding, a departure from the filed text in the status of the closed crystal theory
(two sentences to change). The mathematics was recomputed section by section and no stated result,
Check or Example was found false. Two small corrections and four format notes, none blocking.
`Suggested.lean` declares nothing, and its docstring names the four headlines with the carriers they
lack; that was checked against the pins and is right.

## C01 — The six *Needs:* lines that use the four family suppliers name the roadmaps but no section

The *Needs:* lines of 1.1, 2.2, 2.3, 3.4, 3.6 and 3.7 end with "the sections of … that the
Dependencies of this layer list for this section" (lines 337–340, 508–509, 581–582, 927–933,
988–989, 1027–1029). A reader can follow the pointer, and the ids in the three `### Dependencies`
paragraphs are signed and were all found (table below). But a tool that reads needs lines gets a
roadmap-level edge only, so a supplier that renumbers 2.3 or 4.4 breaks nothing visible here. The
Conventions bullet "The family's suppliers" explains the form. When the four suppliers are readable
as roadmaps (at the latest when this package is ported), put the signed ids back on the needs lines,
in the form the Dependencies paragraphs already use (`CrystalsAndSyntomicWindows §§1.1(l), 1.2(a),
2.3(a), …`).

## C02 — "Downstream consumers" and "Scope and ownership" say in the present tense that five later roadmaps use and state things, and four of them have no text yet

Lines 1058–1068 say that CrystalsAndSyntomicWindowsPartV, PartVI, PartVII and
FunctionFieldLeadingTermsPartIII and PartIV "use" 3.4(d), (e), (g), (h), and line 1111 says the later
parts "state" degrees of isogenies, Selmer complexes and deep tails. On the board,
`packages/CrystalsAndSyntomicWindowsPartVI/` has a design; `packages/CrystalsAndSyntomicWindowsPartV/`,
`packages/CrystalsAndSyntomicWindowsPartVII/`, `packages/FunctionFieldLeadingTermsPartIII/` and
`packages/FunctionFieldLeadingTermsPartIV/` hold a filed target only, and none is on main or an open
pull request. The filed target of Part V does cite Part IV §4(e) and §4(g), so the claims are what is
planned, and they are not untrue as plans. Say so: "is planned to use" for the four, and in Scope
"which the later parts are planned to state", so that a reader does not look for sections that do not
exist yet.

## N01 — Board vocabulary in the README

The Conventions bullets "The family's suppliers" and "Numbering" (lines 103–112) and the Scope bullet
at line 1101 speak of "filed" sections and "the filed text", and line 112 says that sections 1.5, 3.6
and 3.7 "are new". A reader of the roadmap repository has no filed text. The numbering can be
explained without it (the minor id of a section is kept across the family: 1.1, 2.2, 2.3, 3.4).

## N02 — The dependency list of 2.2 omits two things its text uses directly

Step 4 of 2.2(d) uses the map `1 + εδ` of CrystalsAndSyntomicWindowsPartII §1.1(c), and (S4), (S5)
and Step 1 use reductions and test rings (AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b)). The
Dependencies paragraph of Layer 2 (lines 596–598) lists neither for 2.2. Both are reached through 1.1,
so no edge between roadmaps is lost; adding them makes the list match the text.

## N03 — No supplier-contract entry for AbelianSchemesAndArithmeticModuli

3.4(i) relies on AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2 (all found on
main, including the Check on `(2) ⊂ ℤ/4`), and Scope lists them as comparisons only, but
`## Exact supplier contracts` has no `### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli`. An
entry marked "comparison only" would complete the list.

## N04 — 1.5 and 3.6 carry no source locator

Both are derived in full from 1.1 and 3.4, and the Conventions say their routes are written here. One
sentence in each ("no source states this; it is derived here from …") would tell a reader not to
look for one.

## Questions for the author

- 1.1(f) derives "`1 − pa` is a unit in a weakly complete ring" in two lines, and the contract for
  AbelianDualityAndLiftingPartII §1.1(a) (lines 1185–1188) calls the unit fact this roadmap's use.
  The Scope bullet at line 1094 lists "rings with `1 − pa` a unit" among what is cited and not
  restated. The text of that supplier in this checkout (`packages/AbelianDualityAndLiftingPartII/design/README.md`,
  1.1(a)(i)) states the unit fact and that `p` lies in the Jacobson radical. Which holds at the
  supplier's current package? If it states the fact, cite it and drop the derivation; if not, drop the
  phrase from line 1094. I could not read that package's head, so this is a question.

## The adversarial pass

`Suggested.lean` has no declaration, so the table is of README statements. Blocks are (Lie, vector);
`D = diag(p, 1)`, `E = diag(1, p)`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a) factorisation clause ⇔ `ker π ⊆ pR` | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`; `π = id` | `p²ℤ ⊆ pℤ`; `x ∉ pℤ[x]` but `x ↦ 0`; `0 ⊆ pR` | holds | none |
| 1.1(c) Check, (S5) is an inclusion | `p = 0` in `T ≠ 0`, `n ≥ 1`, `ρ = id` | `ker H(id) = 0`; `vec(M(T)) ≅ T^(2n) ≠ 0`; `vec(p·M(T)) = 0` | holds | none |
| 1.1(d)(iv) | `u = p(a + εb)` | `H(e₀)`: `vec(pa) = 0` ⇒ `pa = 0`, `u = ε·pb` | holds | none |
| 1.1(e) shape modulo `p` | `L(p·id)` | `p·1`; first block `Tan(p·id) = 0` modulo `p` | holds | none |
| 1.1(f)(ii) route | general; `e = [[1,0],[c,0]]`, `a = (1, c̄)ᵀ`, `b = (1, 0)` over `ℤ_p → 𝔽_p` | `ρ(i₀) = aba = a`; `j₀i₀ = d·b₀i₀ = 1`; `g² = g`, `ug = g = ue`, `ρ(u) = 1`; instance: `i₀ = (1, c)ᵀ`, `j₀ = (1, 0)`, `i₀j₀ = e`; naive `a₀b₀ = [[1,0],[c+p,0]] ≠ e` | holds | none |
| 1.1(f) parenthesis, `1 − pa` a unit | sum `b` of `(aⁿ)` | `(1 − pa)(1 + pa + … + p^(n−1)a^(n−1)) = 1 − pⁿaⁿ` | holds | none |
| 1.1(g)(ii), (iv); Check "`D`, not `E`" | `v = (v₁, v₂)`; `p = 0` in `T` | `Dv ≡ (0, v₂)`; kernel of `pt_ρ`: `v₁ = pu`, `x = ins(u, v₂)`; `ins(1, 0) = vec(p, 0) = 0` when `p = 0` | holds | none |
| 1.5 Check, rescaled shell | `A = s(1 + pN₀)` | (S12): `jet′(pv) = vec(ε·pAv) = vec′(ε·pv)`; (S7), (S13): `A = 1` when `p = 0`; `u = id`, `vec v = vec′(A⁻¹v)`, so `U_s = A⁻¹` | holds | none |
| 2.2(b) (S3) | `vec(w) = 0` | `x = i(−u)` trivial modulo `p` ⇒ `p ∣ u` (injectivity of `i` over `T/pT`), weak logarithm `(0, −u)`, `w = 0` | holds | none |
| 2.2(b) Check, pushout fails (S5) | `T = ℤ_p`, `n ≥ 1`, `y` trivial modulo `p`, `q(y) ≠ 0` | `κ°(y)` dies under `T → T/pT`; `κ°(y) = vec°(w)` forces `y = i(u)`, `q(y) = 0` | holds | none |
| 2.2(d) Steps 4, 5 | arc `(S, i₁, left, right, δ, ℓ)` | `(1 + εδ)(w x) = w(x) + εδ(w x)` against `w(x) + w(τ(pu′)) = w(x)`; `right(w y) − left(w y) = pℓ(δ(w y)) = 0`, `right(w y) = p·w(x)`, `left(w y) = 0` | holds | none |
| 2.3(a), (b) | `X = Y`, `ι = r = id`; general | `e = 1`; `tr(e) = tr(JI) = 2n_X`; (S3): `v = s(JI)v`; (S5): `vec(v) = vec(s(IJ)v) = vec_X(s(J)v)` | holds | none |
| 2.3(c) rank `0` | `A = Spec k`, `B = Spec R`; also `B` of rank 1 with `j = r = 0` | first: `H_Λ = 0` at every ring, `H_m = 0`; second: `H_m(s) = H_Λ(s∘γ)` at non-test rings need not be `0`; the README claims `0` only at test rings | holds | none |
| 3.4(b)(i), Check on shapes | `Φ ≡ [[0,0],[b,M]]`, `V ≡ [[t,0],[a,0]]`; `n = 1`, `t = b = 1`, `a = M = 0` | `VΦ ≡ 0`; `ΦV ≡ [[0,0],[bt + Ma, 0]]`; instance `[[0,0],[1,0]]` | holds | none |
| 3.4(c)(iii), (iv) | `L(1_(u,u′)) = 1 + εΛ₁` | `εp∇(w) = εΛ₁w + εpδ(w)`, so `Λ₁ = pG`; `m_p∘(1 + εδ) = 1 + εpδ`, `H(m_p)jet(v) = jet(pv)` | holds | none |
| 3.4(d)(i)–(iii), (vii), (x) | general | `pΦu = ΦV·Dv = pDv`; `ΦVv = DEv = ΦPEv`; `Φd(ins v) = ΦDv − D(σ∘v) = Φ(Dv − P(σ∘v))`; `Φ∇(dq) = Φθ(q) − ΦV(σ∘θ q)` | holds | none |
| 3.4(d) display laws | `x`, `a ∈ T` | `F(Dx) = PED(σ∘x) = p·F₁(Dx)`; `pa·x = D(E(ax))`, `F₁ = PE·σ(a)(σ∘x) = σ(a)F(x)`; `F(x₁,0) + F₁(0,x₂) = P(σ∘x)`; `Φ(F₁(Dx)) = D(σ∘x) = σ∘(Dx)` | holds | none |
| 3.4(d) Checks | `σ₁(a + bε) = σ(a)`; `p = 2`, `T = ℤ_2`, `σ = id` | `σ₁(x) − x^p = p(t − a^(p−1)bε)`; frame constant `σ(2a) = 2σ_div(2a)`, so `2`, against `2 − [4]` for the Dieudonné frame | holds | none |
| 3.4(e) three-term complex | `x ∈ M(T)` | `∇(Dx − P(σ∘x)) − ∇(Dx) + PE(σ∘∇(Dx)) = −∇(P(σ∘x)) + V(σ∘∇(Dx)) = 0` by (L7) | holds | none |
| 3.4(g) (C4) direction | `y = (σ∘s_x, Frob∘r_x)` | `V : (A, r_y) → (A, r_x)`, so `c_(y,x)(V)`, as `map y x` in OAI26lib Theory.lean | holds | none |
| 3.6(a)–(d) | `σ(U)⁻¹ = 1 + pN`, `U = 1 + pN′` | `G′U = UG − δ(U)`; `Φ′ = σ(U)ΦU⁻¹`; `D(1 + END) = (1 + pN)D`; `Φ′UPW = σ(U)DW = D`; `WE = E(1 + pN)`, `P′E = V′`; `D⁻¹UD = 1 + EN′D` | holds | none |
| 3.6 Check, swapped formula | `U = (1 + pT)·1` over `GW`, `σ(T) = T^p` | `1 + pN₀ = (1 + pT)⁻¹`; `V′Φ″ = p((1 + pT)/(1 + pT^p))²`, and `(1 + pT)² ≠ (1 + pT^p)²` | holds | none |
| 3.6 Check, sign of `G′` | `U = u·1` | `G′ = G − u⁻¹δ(u)`; `δ(1 + pT) = pT` for `δ = T d/dT` | holds | none |
| 3.6 Check, non-test ring | rank-`0` model, `s : R → R[1/p]` | `R ≠ 0` (`k` is a domain), `1 − p·(1/p) = 0` not a unit, so not weakly complete; `Q(s) = 0`, `Q′(s) = ℤ/2` | holds | none |
| 3.7(a) | `C = [[a,b],[c,d]]`, `n = 1` | `D⁻¹CD = [[a, b/p],[pc, d]]`; `Φ_Y P_Y σ(D⁻¹CD) = σ(C)D = σ(C)Φ_X P_X = Φ_Y C P_X`; `C·F₁(Dx) = P_Yσ(D⁻¹CDx) = F₁(CDx)` | holds | none |
| Layer 3 Example | `n = 1`, `p = 3`, `P = [[0,1],[1,0]]`, `σ = id` | `F₁(3, 1) = P(1, 1) = (1, 1)`; `P(3, 1) = (1, 3)` | holds | none |

## Supplier citations of the changed sections

The four family suppliers are not on main and not open pull requests; they are earlier in the merge
order and their texts were read at `packages/<Name>/design/README.md` of this checkout. The ids are
those the three `### Dependencies` paragraphs give for each section.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes | yes | `D`, `E` for every natural `p`; dual numbers of a test ring; lifts need both extensions universal for all rings, which a base has |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes | its paragraph "Dual numbers", for every natural `p` |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes | yes | 1.1(a)(i) there also states the unit fact (see the question) |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes | yes | 1.2(i): kernel in the radical of `pR`, covers a reduction |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f), 4.4(g) | yes | yes | 2.2(f) asks `δ∘s = 0`, which Step 4 has; 4.4(g)(iii) asks `p ∣ v`, which (S3) derives |
| 2.2 | AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) | yes | yes | universality for a class of rings is a parameter there |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | yes | yes | §1.1 is the statement of the class; OAI26lib WeakUniversality.lean has the same fields |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | the model's maps are called `i`, `r` there and `j`, `r` here |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes | yes | 2.3(i): `Ṽ` kills vector points, `pc∘ṽ = 0` |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | yes, on main | yes | §0.11 is over the Dieudonné–Witt frame, as the README says; §0.13 (comparison) also found |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) | yes | yes | `GW`, Checks only |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes | yes | naturality of `Fr` and `V` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | yes, on main | yes | morphisms of displays |

## Mechanical checks

Dependency check, as run:

    depcheck: 169 roadmaps, 1017 edges, 0 problem(s)

Section check, as run:

    sections: 0 finding(s) against ef03e9becf27 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Read in full: `README.md` (1216 lines), `Suggested.lean` (43 lines), the filed text, `sources.toml`,
  `additions.json` (no addition; none was planned).
- Declarations read: 0 (the file declares none). Headlines listed from the README: the lifted case
  (2.2(d)), models (2.3(c)), the crystal (3.4(b)–(d)), crystal theories (3.4(g), (h)). None is
  statable at the pins: no shells, homomorphisms of fibres, universal vector extensions in cocycle
  form or weak logarithm in Mathlib or Tau Ceti, and Tau Ceti's `RingTheory/DisplayFrame` has
  `DisplayFrame`, `IsPFrame`, `Hom`, `NormalPair` and `Tilde` but no display or window structure. The
  docstring says so for each. The lifting lemmas of 1.1(f) are statements on free matrices and are
  rightly kept out. No padding, no `set_option`, no `lemma`.
- Targets read: 7 sections (1.1 with (a)–(g), 1.5, 2.2, 2.3, 3.4 with (a)–(i), 3.6, 3.7); 25 rows of
  computed instances above; no stated result, Check or Example found false.
- Checks tested: 50 Checks and 9 Examples evaluated against the statements of their sections; none
  false, none vacuous. The Checks of 1.5, 2.2(b) (the pushout) and 3.6 (the swapped formula, the sign
  of `G′`) each exclude a named wrong model.
- Pinned declarations opened, 12: Mathlib `RingHom.map_det`, `Ring.mem_jacobson_iff`,
  `Ideal.isUnit_of_sub_one_mem_jacobson`, `Matrix.isUnit_iff_isUnit_det`,
  `Matrix.mulVec_surjective_iff_isUnit`; Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift`,
  `TauCeti.DisplayFrame.ofFrobeniusLift`, `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`,
  `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`, `TauCeti.NormalPair`, `Submodule.NormalDecomposition`;
  each exists in the file the contracts name, with the hypotheses the README states (`p` regular and
  in the Jacobson radical for the frame).
- Sibling citations checked: 17 rows above (about 60 clause ids), all found; plus
  AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 on main.
- Locators verified: Lau14 Section 2.1 (frames, windows, normal representations, base change:
  Lau14 lines 508–541) and Lemma 2.3 (`V♯(F₁(x)) = 1 ⊗ x`: Lau14 lines 558–567); OAI26TCD §13.3.1,
  Definition 13.10 on printed p. 68, (13.2) and (13.4) on printed p. 69 (OAI26TCD lines 3399–3445);
  OAI26lib: 18 of the 35 files opened (Theory, Shell, Q, Display, Response, FAction, Theta, LiftQuot,
  Summand, Package, Point, MatrixLift, Arrow, TheoryProof, Model, LiftArc, WeakUniversality,
  Assembly/BirchSwinnertonDyer), and every declaration name the README gives for them is there
  (about 250 names), including the 14 fields of `Shell`, the two fields of `Theory`, `Model` with
  its 12 fields and the two closed terms of the assembly file.
- Ownership: no roadmap on main or open pull request states shells, initial shells, crystal theories,
  or displays over the frame of a Frobenius lift (searched by object); the end goal of the Summary is
  stated in DivisorClassesOnSurfacesOverFiniteFields as the README says.
- Policy: the pull request changes only this package's folder and its report; no pull-request number,
  no machine path in the README or the Lean file.
- Filed text: 4 sections compared; departures: R01. The repointing of the display of a `p`-divisible
  group from §0.11 to §0.13 of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII is a corrected slip
  (§0.13 on main is "Displays and p-divisible groups"). The citations of
  AbelianSchemesAndArithmeticModuli, filed on a needs line as comparison only, are carried in 3.4(i)
  and in Scope. Added beyond the filed text and checked: 1.5, 3.6, 3.7, Lau14, and the Checks.

Source independence: 7 passages compared with 3 sources (the docstrings of Display.lean, Theory.lean,
Q.lean and Model.lean of OAI26lib; Lau14 Section 2.1 and Lemma 2.3; OAI26TCD Definition 13.10), none
shared beyond formulas; largest share OAI26lib, 25 of 31 locators; contents compared with OAI26lib's
file list: the order 1.1 → 2.2 → 2.3 → 3.4 is forced by the needs lines (2.2 needs 1.1; 2.3 needs
1.1 and 2.2; 3.4 needs 1.1 and 2.3), three layers against 35 files, and 1.5, 3.6, 3.7 have no file:
independent.

Research link: The crystal is the step at the characteristic of the formal proof that finiteness of
one primary part of Ш gives the Birch–Swinnerton-Dyer formula over function fields (OpenAI, 2026); its
display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary, Lau14
Section 2.1 and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's lean/OAI carries every headline and notion (18 files opened), which meets the tests of published mathematics, personal mathematics and fit. Field: arithmetic geometry. Lau14 (Algebra & Number Theory 8, 2014, venue not opened at the publisher) carries only the frame language.

## Not verifiable

- The four family suppliers at the heads of their own packages. This checkout has their design texts
  only, and the list of board packages given to this pass is empty, so the clause ids were checked
  against the designs. An id that a later package round changed would not show here.
- 17 files of OAI26lib were not opened (ArrowJet, LinearBasics, Tangent, LiftShell, LiftProblem,
  LiftSolution, LiftLinear, LiftInitial, Faint, HasLog, Arc, SummandPoints, SummandShell,
  SummandInitial, ModelInitial, Scalar, Coord); their declaration names are unchecked.
- Nothing of OAI26lib was built; that its terms are accepted by Lean was not tested, here or by the
  package.
- The published version of Lau14 was not opened; "Section 2A" for arXiv Section 2.1 rests on the
  citation of the same paper in FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3 on main.
- Ownership against open pull requests was checked through the search of their heads; ownership
  against other board packages was not, beyond the family's own folders.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TCD are read from github.com/openai/math at commit 25d68c0; the filed text says its LICENSE is Apache 2.0 with the copyright placeholder unfilled. `sources.toml` records them as author-page.
- Not tested: 17 of the 35 files of OAI26lib, the source with the largest share of locators, were not opened; wording and names were compared for the other 18 only.
- Fact: every headline rests on a machine-written, unrefereed Lean development that nobody on this board has built; `Suggested.lean` therefore states no theorem (0 declarations).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f1c8bbf7261b74c0d618ce9ba91ac5fc957fb4a9", "job": "RT-CrystalsAndSyntomicWindowsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
