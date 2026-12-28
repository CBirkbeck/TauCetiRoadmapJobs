<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48322#issuecomment-8146093292 -->
Red team round 2 pass a (claude) of 12da7f1

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (the laws of a display in 3.4(d) against Lau14 lines 522–537; the `V♯` sentence against Lau14 lines 560–563; the base change of 3.7(b) against Lau14 lines 538–541; the contact of 3.4(i) against OAI26TCD lines 3399–3407; 3.4(g) against the text of OAI26lib Theory.lean; the display paragraph against the module text of Display.lean; 2.3(c) against Model.lean; 2.3(a) against Summand.lean; 1.1(a) against Arrow.lean), none shared beyond formulas and standard names; largest share OAI26lib, 22 of 26 locator groups; contents compared with OAI26lib's folder CrystallineCohomology (a set of Lean files, with no table of contents): independent. The order 1.1 → 2.2 → 2.3 → 3.4 is forced by the needs lines (2.2 needs 1.1; 2.3 needs 1.1 and 2.2; 3.4 needs 1.1 and 2.3), three layers stand against 30 files, and 1.5, 3.6 and 3.7 have no file.

**Research link:** Layer 3 builds the crystal used at the characteristic in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary, OAI26lib (Theory.lean, the assembly file) and Lau14 Section 2.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's lean/OAI carries every headline and notion (35 files matched, 11 read), which meets the tests of published mathematics, personal mathematics and importance. Field: arithmetic geometry (mathematics). Lau14 (Algebra & Number Theory 8, 2014, per the arXiv record and Tau Ceti's citations) carries only the frame language. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The one finding of round 1 (the hedged status of the closed crystal theory) is repaired,
and the repair is borne out by the named development, which I opened again. The other round-1 remarks
are repaired or were declined for reasons that hold at this head; no repair introduced an error in a
stated result. The full pass was run again: every identity, route and Check of the seven sections was
recomputed, every supplier clause was opened in the supplier's current text, every library name was
opened at the pins, and 335 declaration names of the formal library were matched against its files.
No stated result, Check or Example was found false. Accepted; four small corrections and one format
note, none blocking.

Source independence: 9 passages compared with 3 sources (the laws of a display in 3.4(d) against Lau14 lines 522–537; the `V♯` sentence against Lau14 lines 560–563; the base change of 3.7(b) against Lau14 lines 538–541; the contact of 3.4(i) against OAI26TCD lines 3399–3407; 3.4(g) against the text of OAI26lib Theory.lean; the display paragraph against the module text of Display.lean; 2.3(c) against Model.lean; 2.3(a) against Summand.lean; 1.1(a) against Arrow.lean), none shared beyond formulas and standard names; largest share OAI26lib, 22 of 26 locator groups; contents compared with OAI26lib's folder CrystallineCohomology (a set of Lean files, with no table of contents): independent. The order 1.1 → 2.2 → 2.3 → 3.4 is forced by the needs lines (2.2 needs 1.1; 2.3 needs 1.1 and 2.2; 3.4 needs 1.1 and 2.3), three layers stand against 30 files, and 1.5, 3.6 and 3.7 have no file.

Research link: Layer 3 builds the crystal used at the characteristic in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary, OAI26lib (Theory.lean, the assembly file) and Lau14 Section 2.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's lean/OAI carries every headline and notion (35 files matched, 11 read), which meets the tests of published mathematics, personal mathematics and importance. Field: arithmetic geometry (mathematics). Lau14 (Algebra & Number Theory 8, 2014, per the arXiv record and Tau Ceti's citations) carries only the frame language. No cited author matches the pull request's author.

## Round 1: finding by finding

Round 1 had one finding, raised by both passes, and thirteen lesser remarks.

| round-1 remark | state at this head | witness |
|---|---|---|
| pass a F01 = pass b F01 (P1): the status of 3.4(h) carried as "the repository's own account" | repaired | 3.4(h), line 897, now ends "this definition is closed."; the Conventions, lines 58–59, read "This roadmap reads the collection's proofs as text and does not build them", which is the caveat of the filed text (board issue 45404, the paragraph on statuses). I opened OAI26lib, Assembly/BirchSwinnertonDyer.lean: the weak-universality term is a `theorem` with no binder whose type is the class (OAI26lib lines 369–371 of that file's extraction), and the crystal theory is a definition applying the instance of `Theory` to that term alone (lines 374–377). No other hedge of a status is left: I searched the README and the Lean docstring for "account", "asserts", "according", "claims". |
| pass a C01 = pass b C02: the needs lines name the four family suppliers without section ids | not repaired; declined until the port, and the reason holds | The four suppliers are still design texts on the board: none is on main, none is an open pull request (I looked for each name in both places). The ids are in the three `### Dependencies` paragraphs in signed form, and I opened every one (table below). It remains due when the suppliers are readable as roadmaps. |
| pass a C02: "use" and "state" in the present tense for later parts | not repaired; declined, and the reason holds | The filed targets of the later parts do cite these sections: CrystalsAndSyntomicWindowsPartV cites §4(e) and §4(g), CrystalsAndSyntomicWindowsPartVII §4(e), FunctionFieldLeadingTermsPartIII §4(g), (h); the design of CrystalsAndSyntomicWindowsPartVI cites 3.4(d) and 3.4(e). One slip in the repair's account, outside the package: CrystalsAndSyntomicWindowsPartV has a filed target on the board, not an accepted design. |
| pass a N01: board vocabulary ("filed", "are new") | repaired | No occurrence of "filed" is left in the README; the Conventions, lines 102–113, explain the short ids without it. |
| pass a N02: the dependency list of 2.2 | repaired | Layer 2 Dependencies, lines 600–603, now list CrystalsAndSyntomicWindowsPartII §1.1(c) and AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b); the needs line of 2.2 names CrystalsAndSyntomicWindowsPartII. |
| pass a N03: no contract entry for AbelianSchemesAndArithmeticModuli | not repaired; declined (nothing is consumed) | The reason holds for the contracts. The needs line is another matter: C04 below. |
| pass a N04: 1.5 and 3.6 carry no locator | not repaired; declined | Both say "Route, written here" and name their inputs; nothing is lost. |
| pass b C01: the Check of 3.4(g) on the direction of (C4) | repaired | Lines 884–888: "`c_(x,y)(V)` is defined only when `r_y = r_x`". Recomputed: `V ∈ Hom((A, r_y), (A, r_x))`; for `T = ℤ_p`, `σ = id`, `S = 𝔽_p`: `s_y = s_x`, `r_y = Frob∘r_x = r_x`, so `y = x`. |
| pass b C03: Tau Ceti's tilde module not named | repaired | Conventions lines 123–125, the module docstring, the contract at lines 1152–1157 and one sentence of 3.4(d), lines 769–772. The sentence is true: `[e]` for a Lie unit vector goes to `F(e) = PEe = Pe`, `[e]₁` for a vector unit vector to `F₁(De) = Pe`, so the matrix is `P`. The declarations exist at the pin (TauCeti/RingTheory/DisplayFrame/Tilde.lean: `Tilde`, `tildeBasis`). The Scope bullet the repair extended now misattributes the tilde module: C03 below. |
| pass b C04: the first Check of 1.1(a) at `p = 1` | repaired | Lines 148–150. Recomputed at `p = 0` (`(ℤ/0)[x] = ℤ[x]` kills `0`, not `x`), `p = 1` (`pR = R`, every surjection qualifies), `p = 2`, `p = 4` (`x ≠ 0` in `(ℤ/4)[x]`). |
| pass b N01: Lau's word "window" | repaired | 3.4(d), lines 763–764: "as the laws of his windows"; Lau14 line 522. |
| pass b N02: `j` against `i` for the model's section | repaired | Contract line 1214: "`j`, `r` with `r∘j = id` (written `i`, `r` there)"; the supplier's 3.5(e) writes `i` over `(id_k, π)`. |

## C01 — The Check of 2.2(b) on the kernel of `κ` asks only that `p` be regular, and its argument needs a test ring

The second Check of 2.2(b) (lines 440–442) says that the kernel of `κ` contains every point trivial
modulo `p` with `p·x = 0` "when `p` is regular on `T`", because the weak logarithm `v` of `x` has
`p·v = 0` "(additivity and uniqueness)". A reader who takes `T = ℤ` or `T = ℚ` has neither tool: the
supplier proves that a weak logarithm exists, and that it is unique, only over a test ring, that is
for `T` weakly complete (CrystalsAndSyntomicWindowsPartIII §4.4(f), in its current text: existence
"`R` a test ring at `p`", uniqueness "over a test ring"). Over `ℚ` the definition of §4.4(a) is
vacuous (the only ring under `ℚ` killing a power of `p` is `0`), so every vector is a weak logarithm of
every point and the argument does not run. The third Check of the same clause says "at a good test
ring `T`". Say the same here: "at a good test ring `T`".

## C02 — The Check of 3.4(d) at `p = 2` says Zink's frame has a constant different from `2`, which holds over `ℤ_2` and not over every ring

The last Check of 3.4(d) (lines 791–793) contrasts `F_σ`, a `2`-frame, with "Zink's frame, whose
constant `2 − [4]` differs from `2`", and cites the Checks of
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3. That Check says more: `2 − [4]` equals `2`
exactly when `4R = 0`, so over `ℤ/4` or `𝔽_2` the Dieudonné frame is a `2`-frame, and it is over
`ℤ_2` that the constant, with ghost components `2 − 4^(2ⁿ)`, differs from `2`. The instance the README
names, `T = ℤ_2`, is the right one; the sentence would be exact as "unlike Zink's frame over `ℤ_2`,
whose constant `2 − [4]` differs from `2`".

## C03 — The tilde module and the base change of displays are stated by FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.8 and 0.12, which the roadmap does not cite

3.4(d) uses the tilde module `τ M₁` and its basis in normal coordinates (lines 769–772), and 3.7(b)
uses the base change of a display along a strict map of frames, with the rule that it applies `φ` to
the matrix of the normal representation (lines 1016–1020). Both are sections of a roadmap on main:
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.8 (the invariant tilde module, `φ*L ⊕ φ*T` in
normal coordinates) and §0.12 (base change of displays along a strict frame map; §0.9 for the tilde
module). The needs lines of 3.4 and 3.7, the Layer 3 Dependencies and the contract list give only
§§0.3, 0.6 and 0.11, and 3.7(b) cites Lau14 for the base change. The Scope bullet at lines 1109–1112
names "the tilde module" and then gives §§0.3, 0.6 and 0.11, none of which is the tilde section, so a
reader who follows it does not find the object. Add §0.8 to the needs line and the Dependencies of
3.4, §0.12 to those of 3.7, both to the Scope bullet and the contract list; the Lau14 locator can stay
beside §0.12. No new edge between roadmaps arises: that roadmap is already a supplier.

## C04 — The needs line of 3.4 omits AbelianSchemesAndArithmeticModuli, whose four sections 3.4(i) describes

3.4(i) says what AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2 state (all four
found on main, with the Check on `(2) ⊂ ℤ/4ℤ`), and the filed text (board issue 45404, the needs line
of §4) lists them as "comparison only". The needs line of 3.4 (lines 938–945) and the Layer 3
Dependencies (lines 1058–1061) do not name that roadmap, so the only record of the edge is the prose
of (i) and of Scope. The needs line of 3.6 already shows a form for this: "2.3 (for the last Check
only)". The same form would serve here: "AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and
A4.CR.7.2 (for the comparison of (i) only)". This is not the round-1 note on the contract list, which
was declined because nothing is consumed; a needs line says what a section's text uses, and (i) is
text of 3.4.

## N01 — The six needs lines still name the four family suppliers without ids

Carried from round 1, where both passes raised it and the repair deferred it to the port for a reason
that still holds (the suppliers are design texts on the board). When they are readable as roadmaps,
the signed ids of the three `### Dependencies` paragraphs go on the needs lines of 1.1, 2.2, 2.3, 3.4,
3.6 and 3.7, in the form `CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), …`.

## Declarations and targets

`Suggested.lean` declares nothing: a module docstring and an empty namespace
`TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV`. There is therefore no elaborated signature to
compare. Headline theorems (from the Summary) and their state:

| headline | README | statable at the pins? | what I checked |
|---|---|---|---|
| the lifted case | 2.2(d) | no | Neither library has groups given by points over a base with a universal vector extension in cocycle form, homomorphisms of fibres, the weak logarithm, or shells; searched the pinned Tau Ceti and Mathlib for `UniversalVectorExtension`, `WeakLog`, `InitialShell` and a structure `Shell`: nothing of this kind. |
| models | 2.3(c) | no | Also lacks the class of weak universality and models. |
| the crystal | 3.4(b)–(d) | no | `Φ`, `V`, `P` exist only through an initial shell. Tau Ceti has `DisplayFrame.ofFrobeniusLift`, `NormalPair`, `Tilde`, and no display structure (searched the pinned library for a structure of that name). A version on free matrices would be algebra on its hypotheses, not a headline. |
| crystal theories | 3.4(g), (h) | no | Built on the carriers above. |

The docstring names each of the four with the carriers it lacks, and says why the matrix lemmas of
1.1(f), which are statable, are not stated. Nothing is padding (nothing is declared).

Bold targets read, with the section context each stands in: 1.1(a)–(g) (`p` a natural number);
1.5(a)–(c) (two initial shells on one base, test rings); 2.2(a)–(d) (`p` prime); 2.3(a), (b) (`p` a
natural number, `R_X` a test ring), 2.3(c) (the prime of a model, given weak universality);
3.4(a), (c), (g) (`p` a natural number), 3.4(b), (d) (`p` prime; (d) at a good test ring),
3.4(e), (f), (h) (the prime of a model), 3.4(i) (comparison, no target); 3.6(a)–(e) and 3.7(a), (b)
(`p` prime, good test rings). 30 clauses in all.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) factorisation clause, "equivalently `ker π ⊆ pR`" | `R → R/pR`; `p = 0, 1` | (⇒) `R → R/pR` kills `p`, so it kills `ker π`; (⇐) a map killing `p` kills `pR ⊇ ker π` and `π` is onto. `p = 1`: `pR = R`. `p = 0`: `π` injective | true | none |
| 1.1(b) `e₀^*(f[ε]) = f`, `m_a^*(f[ε]) = f[ε]` | — | `(e₀∘c)^*f = id^*f`; `(m_a∘c)^*f = c^*f` | true | none |
| 1.1(c) Check, (S5) an inclusion | `p = 0` in `T ≠ 0`, `n ≥ 1` | `ker H(id) = 0`; `vec(M(T)) ≅ T^(2n) ≠ 0`; in general `ker H(ρ) = vec(p·M(T))` by (S5), (S2), (S3) at `S = T/pT` | true | none |
| 1.1(d)(iii) | `p = 0`; `p` regular | `p = 0`: `τ(v) = i(u)`, `(0, u) = εw` gives `w₁ = 0`, `u = εw₂`, `v = (0, w₂) = w`. `p` regular: `vec(ε·pv) = vec(ε·pw)` | true | none |
| 1.1(d)(iv), (v) | — | `u = p(a + εb)`, `H(e₀)` gives `pa = 0`, `u = ε·pb`; (v): `x − jet(w)` killed by `H(e₀)` and `H(ρ[ε])`, so `x = jet(w + pv)` | true | none |
| 1.1(e) shape modulo `p` | `(0, w)`; `p·id` | `[[Tan f, 0], [∗, L_f]]`; `L(p·id) = p·1 ≡ 0` and `Tan(p·id) = 0` | consistent | none |
| 1.1(e) Check, zero shell initial for `n = 0` | (R1)–(R4) | all groups `0`, `x ∈ E_X(s_j) = 0` in (R3); the only maps out of `0` | true | none |
| 1.1(f)(i), (ii) | `ℤ → 𝔽_p`, `1 + p`; `e = [[1,0],[c,0]]` over `ℤ_p` | `1 + p ≥ 3` not a unit of `ℤ`. `e² = e`; `ba = 1`; `ab = ρ(e)`; `a₀b₀ = [[1,0],[c+p,0]] ≠ e`; `i₀ = ea₀ = (1, c)ᵀ`, `d = 1`, `j₀ = b₀e = (1, 0)`, `i₀j₀ = e`, `j₀i₀ = 1`. In general `ug = g − g + g = g`, `ue = g` | true | none |
| 1.1(f), "`1 − pa` is a unit" | `xₙ = aⁿ` | products of `n ≤ n + 1` elements of `{a}`: linear growth; `(1 − pa)·Σ_(i<n) pⁱaⁱ = 1 − pⁿaⁿ` | true | none |
| 1.1(g) `ins`, Check "`D`, not `E`" | `v = (1, 0)`; `p = 0` in `T` | `vec(v) ∈ Q` iff `j(v₁) = 0` for all `j` iff `v₁ ∈ pT`; `D·M(T) = {v₁ ∈ pT}`; `E(1, 0) = (1, 0) ∉`. `p = 0`: `ins(1, 0) = vec(0) = 0` | true | none |
| 1.1(g)(iv) exactness | — | `pt_ρ(x) = 0` gives `x = vec(v)`, `ρ∘v = (0, w)`, `v₁ = pu`, `x = ins(u, v₂)` | true | none |
| 1.5 Check, the rescaled shell | (S2), (S3), (S5), (S7), (S9)–(S13), (R2), (R4) | with `A = s(1 + pN₀)`: `jet′(pv) = vec(ε·pAv) = vec′_(c∘s)(ε·pv)`; `A = 1` when `p = 0`; `id` is a response with `lin = A⁻¹`, so `U_s = A⁻¹` | true; the wrong model `U = A` is excluded by (R2) | none |
| 2.2(b) (S3), (S12), `Rel` a subgroup | `x = i(−u)` | `i(−u)` trivial mod `p` iff `p ∣ u`; weak logarithm `(0, −u)`; `w = −((0, u) + (0, −u)) = 0`; `τ(pv) ↦ vec(ε·pv)` | true | none |
| 2.2(b) Check, kernel of `κ` | `T = ℚ` | every vector is a weak logarithm of every point over `ℚ` (the definition is vacuous); uniqueness is cited over test rings only | the argument needs a test ring | C01 |
| 2.2(b) Check, vector points alone | `T = ℤ_p`, `n ≥ 1` | `y` trivial mod `p` with `q(y) ≠ 0`; `κ°(y) = vec°(w)` forces `y = i(u)` | true | none |
| 2.2(d) Steps 4, 5 | the arc | `(1 + εδ)(w) = c(w) + w(τ(pu′)) = c(w)`, so `δ(w) = 0`; `right(w(y)) − left(w(y)) = p·ℓ(δ w(y)) = 0`, `p·w(x) = 0` | true | none |
| 2.3(a) | `X = Y`, identities; trace | `e = 1`; `tr(e) = tr(IJ) = tr(JI) = 2n_X` | true | none |
| 2.3(b) (S3), (S5), (S7), (S8), (S12) | — | `s(J)s(I) = 1`; `vec(v) = pr(vec v) = vec_X(s(J)v)`; `sp(ι̃(i w)) = vec(s(I)(0, w))`; `q(x) = r(ι(q x)) = 0`; `jet_X(pv) = vec_X(ε·pv)` | true | none |
| 2.3(c) | `n = 0`, `B = Spec R` | `H_Λ = 0` at every ring, `H_m = 0`; `ker π = pR`; `[r]∘[j] = [r∘j] = id` | true | none |
| 3.4(b) Check, shapes modulo `p` | `n = 1`, `Tan V = b = 1`, `a = M = 0` | `VΦ ≡ 0` by shapes; `ΦV ≡ [[0,0],[b·Tan V + M·a, 0]] = [[0,0],[1,0]]` | true | none |
| 3.4(c)(ii), (iii), (iv) | `v` a basis vector; `a₀ = p` | `(1 + εpδ′)∘φ = m_(a₀)∘φ[ε]∘(1 + εpδ)`; `L(1) = 1 + εΛ₁`, `p∇ = pδ + Λ₁`, so `∇ = δ + G`; `m_p∘(1 + εδ) = 1 + εpδ` | true; the sign of `G` is fixed by the Leibniz rule | none |
| 3.4(d)(i)–(iii), (vii), (x), (xii) | — | `ΦP = D`; `Φv = Du′ = ΦPu′`; `ΦPE = DE = p = ΦV`; `Φ(Dv − Pσv) = ΦDv − Dσv`; `Φ∇(dq) = Φθ(q) − pσθ(q)` with `p = ΦV`; `p·d(q) = ε·pv` | true | none |
| 3.4(d) display laws | `n = 1`, `p = 3`, `P = [[0,1],[1,0]]`, `σ = id` | `F(Dx) = PEDσx = p·F₁(Dx)`; `F₁(pa·x) = PEσ(a)σx = σ(a)F(x)`; `Φ = DP⁻¹ = [[0,3],[1,0]]`, `V = PE = [[0,3],[1,0]]`, `VΦ = 3`; `F₁(3, 1) = (1, 1)`, `P(3, 1) = (1, 3)`; `Φ(F₁(Dx)) = Dσx` | true; the wrong model "`P` is `F₁`" is excluded | none |
| 3.4(d) Check, `p = 2` | `R = ℤ_2`, `ℤ/4`, `𝔽_2` | `2 − [4] = 2` iff `4R = 0`; ghost components over `ℤ_2`: `−2, −14, −254` | true over `ℤ_2` only | C02 |
| 3.4(e) three-term complex | — | composite `−∇(Pσx) + Vσ∇(Dx) = 0` by (L7); `∇(dq) − θ(q) + Vσθ(q) = 0` by (L6) | true | none |
| 3.4(g) (C4) and its Check | `T = ℤ_p`, `σ = id` | `y = x`; direction as `Ver_s : (X, σ∘s) → (X, s)` | true | none |
| 3.6(a)–(d) | `U = u·1`; `U = (1 + pT)·1` on `GW` | `G′ = G − u⁻¹δ(u)`; `Φ′U = σ(U)Φ`; `D(1 + END) = (1 + pN)D`; `WE = Eσ(U)⁻¹`; swapped variant gives `p·((1 + pT)/(1 + pT^p))² ≠ p`; `N₀ = −T(1 + pT)⁻¹` | true | none |
| 3.6 last Check | `R[1/p]` | `1 − p·(1/p) = 0` not a unit, so not weakly complete; `R ≠ 0` as `k` is a domain | true | none |
| 3.7(a) | `n = 1`, `C = [[a,b],[c,d]]`; `g = p·id` | `D⁻¹CD = [[a, b/p],[pc, d]]`; `Dσ(D⁻¹CD) = σ(C)D`; `CF = F C`, `CF₁(Dx) = P_Yσ(D⁻¹CDx) = F₁(CDx)` | true | none |
| Layer 3 Examples, `n = 0` | — | (L1), (D3), (D4) give `Q(s) ≅ A(r) = 0` at good test rings | consistent with the Check of 3.4(e) | none |

## Supplier citations

Every section is new in this pull request. The four family suppliers were read in their current texts
on the board (design texts; none has a package yet), the other two on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes | yes | (l) is stated for every natural number `p`; 1.2(a) gives the dual numbers of a test ring |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes | its paragraph *Dual numbers* |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes | yes | 1.1(a)(i) states that `1 − pa` is a unit and that `p` lies in the Jacobson radical |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes | yes | 1.2(i): kernel in the radical of `pR`, which covers a reduction |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c) | yes | yes | the edge map |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f), 4.4(g) | yes | yes | existence in 4.4(f) needs `p` prime, an arc-liftable group and a test ring: all in scope in 2.2 |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.2(b), 1.2(c) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | yes | yes | 1.1 is the class as 2.3(c) restates it |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | `k` a domain and a principal ideal ring; `i`, `r` there |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes | yes | 2.3(b) gives both naturalities; 2.3(i) needs an abelian scheme, which a universal vector extension has |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | yes (main) | yes | the tilde module of 3.4(d) is its §0.8: C03 |
| 3.4 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 (in the text of (i), not on the needs line) | yes (main) | yes | comparison only: C04 |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) (Checks only) | yes | yes | `GW` with `σ(T) = T^p` |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes | yes | `Fr∘f = f^(p)∘Fr`, `V∘f^(p) = f∘V` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | yes (main) | yes | the base change of (b) is its §0.12: C03 |

## Mechanical checks

Dependency check:

    depcheck: 161 roadmaps, 1040 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check:

    sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The pull request changes only the package's folder (its README, `Suggested.lean`, `additions.json`,
`metadata.toml`, `sources.toml` and two reports); `additions.json` is empty and the README holds no
gap and no "must provide" line.

## Verified sound

- Declarations read: 0 (the file declares none); the module docstring read in full. Targets read: 30
  clauses in 7 sections, with all 3 `### Examples` lists.
- Checks tested: 50 (every Check of 1.1, 1.5, 2.2, 2.3, 3.4, 3.6, 3.7), each recomputed; two are
  bounded more tightly by C01 and C02, none is false at the instance it names.
- Sibling citations checked: 20 rows, 61 clause ids, each opened in the supplier's current text.
- Library names opened at the pins: `RingHom.map_det`, `Ring.mem_jacobson_iff`,
  `Ideal.isUnit_of_sub_one_mem_jacobson`, `Matrix.isUnit_iff_isUnit_det`,
  `Matrix.mulVec_surjective_iff_isUnit` (Mathlib); `TauCeti.DeltaRing.IsFrobeniusLift` (for a natural
  number `p`), `TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift`,
  `Hom.ofFrobeniusLift`, `TauCeti.NormalPair`, `Submodule.NormalDecomposition`,
  `TauCeti.DisplayFrame.Tilde`, `tildeBasis`. All exist with the hypotheses the README gives.
- Locators verified: Lau14 Section 2.1 (windows, normal representations, base change: lines 515–541)
  and Lemma 2.3 (lines 558–563); OAI26TCD Section 13.3.1, Definition 13.10 on the page printed 68 and
  (13.2) on the page printed 69 (lines 3399–3414), (13.4) at line 3445; OAI26lib: all 35 files named
  exist at the manifest's commit, and 334 of the 335 declaration names the README lists were found in
  the file it gives (the last is "the instance of Theory", which is `theoryInst` there). Read in
  full or in the relevant part: Arrow, Response, Summand, Model, Q, Display, Theta, Theory, LiftQuot,
  WeakUniversality and the assembly file.
- Ownership: searched the roadmaps on main and the open pull requests for shells, initial shells,
  crystal theories and the weak logarithm; no other owner (the only matches are unrelated uses of
  the words, in OperatorAlgebraDynamics and NewtonPolygons). The board's other packages were checked for
  the family only.
- Filed text: 4 sections compared (with the paragraphs on scope, statuses, ownership and notation);
  departures: none. The one section number changed from the filed text (§0.13 for the display of a
  `p`-divisible group, filed as §0.11) is a plain slip, listed as such in the design's report; §0.13 on
  main is "Displays and p-divisible groups".

## Not verifiable

- The four family suppliers have no package yet; their clause ids were checked against the design
  texts on the board, and a later round of theirs could move one.
- Nothing of OAI26lib was built; that Lean accepts its terms was not tested.
- The published version of Lau14 was not opened; "Section 2A" and the page numbers rest on Tau Ceti's
  citations of the same paper and on FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3 on main.
- 24 of the 35 files of OAI26lib were matched by declaration name only, not read.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TCD come from github.com/openai/math at commit 25d68c0; `sources.toml` records Apache-2.0 and class author-page; the filed text says the licence's copyright placeholder is not filled in.
- Not tested: nobody on this board has built OAI26lib; every headline rests on it, read as text. `Suggested.lean` states no theorem.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "12da7f1c368fc28b098d785f60393d6af75b97b9", "job": "RT-CrystalsAndSyntomicWindowsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
