<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48443#issuecomment-8155564673 -->
Red team round 2 pass b (claude) of 0b65900

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (15 with the cited files of OAI26lib, their docstrings included, 1 with OAI26TCD §13.2.2), none shared; largest share OAI26lib, 44 of 48 source citations in the README; contents compared with the folder layout of OAI26lib under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`: independent (its folder SelmerFiltrations is spread over 1.1, 2.2 and 2.3, GlobalFunctionFields and DualAbelianFamily.lean share Layer 1 with it, and the order 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines).

**Research link:** The headline 3.7(e) is the hypothesis of the syntomic window comparison used in the formal proof, in the OpenAI Math Release collection (2026), that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; 2.3(e) and 2.8 are forms of Lang's theorem (S. Lang, 1956). Rests on the README Summary and on OAI26lib and OAI26TCD as read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": it meets the tests of published and personal mathematics and of fit for the deep tails, cells and disks, which OAI26lib carries (class `TailPackage` and the cited files, read at commit 25d68c0; unrefereed). The field is arithmetic geometry. 2.8, 3.9 and the added §2.11 are written here from Lang's theorem and standard deformation theory.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Both findings of
round 1 are repaired at this head and the repairs introduced no error. The whole README (1485 lines),
the whole `Suggested.lean` (105 lines) and the addition unit (86 lines) were read again; every
statement, Check and example was recomputed, the statements of Layers 1–3 were set beside the
declarations of the formal library that their locators name, and the sections written here without a
formal counterpart (1.10, 2.8, 3.9, the uniqueness clause of 1.1(c), and the added §2.11) were proved
through by hand. No stated result was found false, and no sentence beside the results either.

Source independence: 16 passages compared with 2 sources (15 with the cited files of OAI26lib, their
docstrings included, 1 with OAI26TCD §13.2.2), none shared; largest share OAI26lib, 44 of 48 source
citations in the README; contents compared with the folder layout of OAI26lib under
`lean/OAI/AlgebraicGeometry/FunctionFieldBSD`: independent (its folder SelmerFiltrations is spread over
1.1, 2.2 and 2.3, GlobalFunctionFields and DualAbelianFamily.lean share Layer 1 with it, and the order
1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines).

Research link: The headline 3.7(e) is the hypothesis of the syntomic window comparison used in the formal proof, in the OpenAI Math Release collection (2026), that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; 2.3(e) and 2.8 are forms of Lang's theorem (S. Lang, 1956). Rests on the README Summary and on OAI26lib and OAI26TCD as read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": it meets the tests of published and personal mathematics and of fit for the deep tails, cells and disks, which OAI26lib carries (class `TailPackage` and the cited files, read at commit 25d68c0; unrefereed). The field is arithmetic geometry. 2.8, 3.9 and the added §2.11 are written here from Lang's theorem and standard deformation theory.

## Earlier findings at this head

Round 1 had two findings (both in pass b), seven small corrections and four format notes over the two
passes.

- **Pass b, F01 (1.10 dropped the projectivity of `A`, `D`): repaired.** The first bullet of 1.10
  (line 394) now reads "a dual pair `(A, D, P)` over `U` … whose abelian schemes are projective:
  abelian schemes `A` and `D` over `U`, each projective over `U` in the sense of the Conventions of
  AbelianDualityAndLifting (by its §1.1(a), clause (a3), these are its good projective commutative
  groups over `U`, the abelian schemes of the formal library)". The recall in 1.1(g) (line 335) says
  "a dual pair of projective abelian schemes `A`, `D` over the torus", the Summary (line 13) "a
  projective abelian scheme `A` over the torus", and the status of 1.10 (lines 431–437) says that the
  closed terms are for these families and that the theorem of 1.10 does not use projectivity. Checked
  against the supplier: AbelianDualityAndLifting §1.1(a), clause (a3), at its open head says exactly
  that the projective abelian schemes are the abelian schemes of the formal library. No new error: the
  zero family (`A = D = U`, identity of `U` a closed immersion into `U × Proj ℤ[x₀] = U`) and the
  constant elliptic family of the Check of 2.3(e) (`E_U ⊂ ℙ²_U`) are still families.
- **Pass b, F02 (supplier ids without a section sign): repaired.** The needs lines of 1.1, 1.10, 2.2,
  3.4, 3.5, 3.6, 3.7, 3.9 and the three Dependencies paragraphs now write, for example,
  "NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1; … CrystalsAndSyntomicWindowsPartVI §1.1"
  (lines 384–386). The section check now reads six supplier heads and reports nothing (output below).
  The two roadmaps that keep the plain form, CrystalsAndSyntomicWindows and
  AbelianDualityAndLiftingPartII, are still neither on main nor in an open pull request (I looked:
  each has only a design on the board), so the reason the repair gave for keeping it still holds. I
  also confirmed that the plain ids are not misread as this roadmap's own: the needs line of 1.1 holds
  "CrystalsAndSyntomicWindows 1.1" and "CrystalsAndSyntomicWindows 2.3", and the section check reports
  no cycle.
- **Pass a, C01 and pass b, C03 (the tangent module said to be absent): repaired.** The Conventions
  (lines 152–159) and the module docstring now name `TauCeti.FunctorOfPoints.tangentSpace`,
  `TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap`,
  `TauCeti.FunctorOfPoints.IsInfinitesimallyLinear` and
  `TauCeti.FunctorOfPoints.isInfinitesimallyLinear_yoneda`; all four exist at the pin
  (AlgebraicGeometry/FunctorOfPoints/Infinitesimal), and the last is the only instance there.
- **Pass a, C02 (2.8 without a source locator): repaired.** "Relation to 2.3" now ends "which the
  manuscript OAI26TCD cites in its §13.2.2 as its reference [45, Theorem 1] (S. Lang, 1956)". The
  citation is at OAI26TCD line 3321, on the page whose running head prints 67, inside §13.2.2.
- **Pass a, C03 (needs of 3.6 and 3.7 omitted 1.1): repaired** (lines 1094 and 1199).
- **Pass a, C04 and pass b, C02 (`ℓ` called periodic): repaired.** The Conventions (lines 69–73) say
  "returning series … the word *periodic* being kept there for the `p`-adic notion of its §1.1(g)",
  which is what the design of CrystalsAndSyntomicWindows §1.1(a), (g) says.
- **Pass b, N01 (good test ring undefined): repaired** (Conventions, lines 74–77); the definition
  agrees with the Conventions of CrystalsAndSyntomicWindowsPartVI at its open head.
- **Pass b, N02: repaired** (the addition unit now says "Neighbours, each of another generality and
  used by no route").
- **Pass a, N01:** settled with F02. **Pass a, N02 and pass b, C01:** disputed by the repair, each
  with a reason. I checked both reasons and they hold: the id §2.11 is not yet a section of the
  supplier on main, and no text I can read has a section 1.27 of FunctionFieldLeadingTerms (its design
  cites TransferToTheTorus §1.1 for families). Not raised again.

## C01 — The finite-projectivity clause of 1.1(g) has no declaration of the formal library, although the Conventions say every statement of 1.1–3.7 has one

A reader of "Routes and statuses" (lines 118–120) takes every statement of 1.1–3.7 outside the listed
exceptions (2.8, 3.9, the uniqueness clause of 1.1(c), §2.11) to have a closed term in the library at
its locator. The clause of 1.1(g) "the tangent module of `G_N` at `s` is a finite projective
`O(R)`-module whose base change along `invU` is the tangent module at `s` transported along `invU`"
(lines 347–351) has none: the declarations named for (g) in SelmerFiltrations/Defs.lean (ProbeEnd, ar,
path, geo, Family.grid, Family.along, Family.along_map, Family.coord_tanMap, Family.hits_map,
Family.BothGaps, Family.slack, Family.disk, Family.disk_map, Family.expandDisk and the others) are
definitions and naturality lemmas, and I read that file from ProbeEnd to Family.deep without finding
the clause; it is also not in the filed §1(g). The clause is true and its route is complete (the
pull-back of the finite locally free `ω` of NeronModelsAndSemistableAbelianVarieties §1.11 along `s`,
and its dual by AbelianDualityAndLifting §1.1(g)), so nothing else changes: add "the finite-projectivity
clause of 1.1(g)" to the list of what is written here.

## N01 — The last Check of the added §2.11 shows only that the route of (iii) needs `i ≤ j`; one more line would show that the statement does

For `𝔾_m` over `ℤ_p` with `p` odd, `j = 1`, `i = 2`, both `G_1/G_3 = (1 + pℤ_p)/(1 + p³ℤ_p)` and
`Lie ⊗ (p)/(p³)` are cyclic of order `p²`, so they are isomorphic and only the map of the route fails.
For `p = 2` the statement itself fails: `G_1/G_3 = (1 + 2ℤ_2)/(1 + 8ℤ_2) ≅ (ℤ/8)^× ≅ ℤ/2 × ℤ/2`, while
`Lie ⊗ (2)/(8) ≅ ℤ/4`. A sentence with this instance would make the Check a negative control of the
hypothesis `i ≤ j` and not only of the proof.

## N02 — In 2.2(e) (line 583) "an `σ`-semilinear map" should read "a `σ`-semilinear map".

## Verified sound

Counts: 4 declarations of `Suggested.lean` read (3 definitions, 1 theorem); 41 README clauses and
the 5 clauses of the addition read as targets; 23 Checks blocks (43 Check items) and 9 examples
recomputed; 16 source locators opened (15 in OAI26lib, by file and declaration, 1 in OAI26TCD) and
every library name of the supplier contracts opened at the pins; 27 supplier citations checked on the
needs lines and 6 comparison citations.

Filed text: 7 sections compared; departures: none (§1(g), families, is carried as corrected in round 1, pass b, F01; families over a window are stated in 1.10 because their filed owner, TransferToTheTorus, is not earlier in the merge order; 1.10, 2.8, 3.9, the uniqueness clause of 1.1(c) and clause (v) of §2.11 are beyond the filed text).

### `Suggested.lean`

| declaration | context | compared with | result |
| --- | --- | --- | --- |
| `pointOver O R` | no section variables; explicit `[CommRing O] [CommRing R] [Algebra O R]` | 2.8, "the morphisms `pointOver O R ⟶ G` over `Spec O`" | `Over.mk (Spec.map (algebraMap O R))`; real body |
| `transport f x` | explicit binders; `f : R →ₐ[O] R'` | Conventions, `G(f)`, `x ↦ x ∘ Spec f` | `Over.homMk (Spec.map f) ≫ x`, source `pointOver O R'`, target `G`; direction correct |
| `congruenceLevel G I` | `[GrpObj G]`, `I : Ideal R` | 2.8, points whose transport to `R/I` is the identity | `{x | transport (Ideal.Quotient.mkₐ O I) x = 1}`, the unit of Mathlib's `Hom.group` |
| `level_lang` | all hypotheses in its own signature: `Fact p.Prime`, `Field K`, `Finite K`, `CharP K p`, `Field k`, `IsAlgClosed k`, `Algebra K k`, `Nat.card K = p ^ e`, `0 < d`, `e ∣ d`, `τ`, `hτ`, `GrpObj`, `IsCommMonObj`, `Smooth`, `IsSeparated`, `QuasiCompact`, `1 ≤ j` | 2.8(a) | same generality (below) |

On `level_lang`. The algebra structure of `k[[u]]` over `K[[u]]` is Mathlib's
`PowerSeries.algebraPowerSeries`, the coefficientwise map, as 2.8 says. `k` has characteristic `p`
because `K → k` is a map of fields. `hτ` determines `τ` (the `p^d`-th power is injective on a field of
characteristic `p`), and the map it determines is `K[[u]]`-linear exactly because `e ∣ d`
(`x^(p^d) = x` on `K`). Mathlib's `Smooth` is locally of finite presentation, so with `QuasiCompact`
the group is of finite type as in the README. The category `Over (Spec O)` carries Mathlib's global
cartesian structure (AlgebraicGeometry/Pullbacks.lean), so a `GrpObj` is a group scheme over `O`.
Instances: `G = 𝔾_m`, `x = 1 + u^j z`, `x/τ(x) ≡ 1 + u^j(z − φ^d z)`, onto `k` since `y^(p^d) − y = c`
has a root; `G = ℤ/2` constant, every level with `j ≥ 1` is trivial and the statement holds; with
`j = 0` it would fail (`x/τ(x) = 1` on `ℤ/2`), and `hj` excludes it; with `d = 0`, `τ = id` and the
image is `1`, and `hd` excludes it. One-tactic probe: no library lemma gives it; the three
definitions are needed to state it. The module docstring names the headlines that are not stated
(3.7(e), 3.9, 2.3(e), 2.2(f)) with the carriers they lack.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, `φ` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | `φ = a⁻¹` | none |
| Conventions, `ι_v` | `T + T⁻²` at `∞` | `T⁻¹ + T²`; agrees with NeronModelsAndHeights §1.1(a) | same | none |
| 1.1(a) | `v = ∞` | `toLaur_∞(X) = T⁻¹`, `ι_∞(T⁻¹) = T^((−1)(−1)) = T`; `torusInclusion` at the pin is `Spec(Polynomial.toLaurent)` then chart `1` | as stated | none |
| 1.1(b) lift | `𝔞 = 0` | `R/0ⁿ = R` for `n ≥ 1`, completion `R`, `g = f` | holds | none |
| 1.1(b) criterion | `t ↦ X²` on `k[[t]]`; `𝔽_p[[t]] → 𝔽_(p²)[[X]]` | image `k[[X²]]`, not onto; residue map not onto | both hypotheses needed | none |
| 1.1(c) | `v = ∞` | `e_∞(T⁻¹) = X`, `T ↦ X⁻¹ = ι_∞(T)`; uniqueness from agreement on `O_v` and continuity | holds | none |
| 1.1(d) | one injective map; `R^I → R`; `(start, stop)` on `ℤ/4`, `w = 2`; `I` empty | `2ω ↦ (0, 0)`; empty family forces `R = 0` | joint iff `w` regular; (i)–(iii) hold | none |
| 1.1(e) pair ring | `ω ↦ w` | `stop(ω²) = w² = stop(wω)`; `tangent_g(ω²) = ε² = 0 = g(w)ε` | ring maps | none |
| 1.1(e) matching | `𝔾_a`, `𝔾_m`, `w = 0`, `w` a unit | `x − wt ∈ w²R`; `x ≡ 1 + wt`; `x = 0`, every `t`; every `x`, every `t` | as in the Checks | none |
| 1.1(f) | `𝔾_a`, `e = u⁻¹` | `t = u^(j+1)a`; gap `1`, not `0` (`u⁻¹ ∉ O`); `cell_1(j) = u^(j+1)O + u^(2j−2)O`; `j = 2`: `u²O`; `j ≤ 1`: all of `O` (`w = 1`) | as in the Check | none |
| 1.1(g), (h) | zero family; `ar_v → geo_v`, `φ` | all `0`; disks carried, so base change and `φ` preserve | a Selmer condition | none (C01 on the status of one clause) |
| 1.10 | zero family; `a_U = 0`, `A_η ≠ 0` | `a_η = η_w`; composite through the unit is not the arrow of `N` | existence needs Cartesian | none |
| 2.2(a) definition | Tau Ceti `IsCompleteFiltration` at the pin | antitone, separated, limits: the three clauses for `n ↦ F(n + i)` | same notion | none |
| 2.2(a) cofinal | `3ⁿℤ` on `ℤ` and `ℤ_3` | `2a + 1 ∈ 3ⁿℤ` for all `n` impossible; limit `−1/2` | route recomputed, holds | none |
| 2.2(a) onto | `×3` on `ℤ_3` | `3ⁿ − 3x ∉ 3^(n+1)ℤ_3`; `1 ≠ 3x` | graded hypothesis needed; `surjOn` at the pin asks only separatedness of the target | none |
| 2.2(a) extension | `ℝ[[t]] → ℝ[t]` non-additive bijection | `f(F(n)) = G(n)`, `Σ tʳ` has no limit | additivity needed; route recomputed (`c − y_n = (c − c_n) + b_n`) | none |
| 2.2(b) | `𝔾_a`; `Pair(wa) → Pair(w)`; `k[s,t]_(s,t)/(st)` | `ω ↦ aω`: `a²wω = wa·aω`; `x = wt + w²r ∈ waR ⇔ t ∈ aR`; `0 − s·t = 0`, `t ≢ 0` mod `s` | holds; domain needed | none |
| 2.2(c) | `x² = 1 + t` over `𝔽_p[t]_(t)`, `p` odd | `1 + t` not a square in `𝔽_p(t)` | completeness needed; the Mathlib lemma asks only `IsAdicComplete` | none |
| 2.2(d) | `𝔾_a`, `R = k[[u]]`, `w = u^l` | `x = wt` matches `t`; `U(wⁿ) = wⁿR` complete from `1` | holds | none |
| 2.2(e) | `cut_w`, `M = R` | `M/wM`; `t` dies iff `t ∈ wM` | holds | N02 |
| 2.2(f) lattices | `𝔾_a`, `e = u⁻¹`, `γ = 1` | `L_j = u^(j+1)O`; `uⁿt ∈ L_j` for `n ≥ j + 1`; `t ∈ L_(n+j) ⇔ t = uⁿt′`, `t′ ∈ L_j` (`j ≥ 1`) | holds | none |
| 2.2(f) levels | `𝔾_m`, char `p` | `(1 + u^l y)^p = 1 + u^(pl)y^p ∈ level(2l)` | holds | none |
| 2.2(f) cells | `γ = 1`, `j = 4` | `level(5) = cell_1(4) = u⁵O ≤ level(3)`; next step needs `3γ + 1 ≤ j` | sandwich attained below | none |
| 2.3(a), (b) | `𝔽_4`, `p = 2`; `c_i` generating `𝔽_(p^(2^i))` | `φ(α) = α + 1`; no common finite field | holds | none |
| 2.3(c)–(e) | constant elliptic family, `ar_v` | nonzero signal in `𝔽_p^I`; `x − φ^d x = 0` on `𝔽_p((T))` | (e) fails for `ar_v`, as the Check says | none |
| 2.8(a) | `𝔾_m`; `ℤ/2`, `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1` | graded map `z − φ^d z`, onto `k`; `0` on `ℤ/2`; identity; `φ(α) = α² ≠ α` | each hypothesis needed, statement holds | none |
| 2.8(b) | `𝔾_a` | fixed ring of coefficientwise `φ^d` is `𝔽_(p^d)[[u]]` | holds | none |
| 2.8, last Check | `𝔾_a` over `𝔽_2[[u]]`, twist by `α` | `α·φ(α⁻¹z) = α·α·φ(z) = α²φ(z)`, at `1`: `α² ≠ 1` | naturality of (v) is what fixes the action | none |
| 3.4(c) | `(n, Cn)`; `C′ = 2C` | `2ⁿ ≤ Cn` fails for large `n`; `C(n+1) ≤ 2Cn`; `2Cn ≤ j ⇒ Cn ≤ ⌊j/2⌋` | holds | none |
| 3.4(d) | `σ(ω) = w^(p−1)ω`, `δ(ω) = λω` | `σ(ω)² = w^(2p−1)ω = σ(w)σ(ω)`; `ω^p = w^(p−1)ω`; `δσ(ω) = p w^(p−1)λω = pσδ(ω)` once `σ(λ) = λ`, which follows from `δσ(w) = pσδ(w)` and regularity | a Frobenius lift with `δσ = pσδ` | none |
| 3.4(d) fibre | `px = wa + pⁿb` | `w̄ā = 0` in `S`, so `a = pa′`, `x ∈ (w, p^(n−1))` | `p` regular on `F` | none |
| 3.4(e), (f) | library statements `lift`, `stop_trc`, `near_kernel`, `near_adv`, `lift_matches`, `gather` | same hypotheses and conclusions | faithful | none |
| 3.5(a) | `W_n`, `d ≥ 1` | `1 − φ^d` onto by Part I §1.1(f)(ii) | holds | none |
| 3.5(b) | `j = 16…19`; `p = 3`, `n = 1`; `(3 + u)²` in `W_2((u))` | `2⌊3j/4⌋ − (j + 1 + ⌊j/4⌋) = 3, 2, 3, 4`; `3r = 0 ⇒ r ∈ 3W_2`; `6u + u²` | estimates and Checks hold | none |
| 3.6(a) | `key`, `D` against `diag(1, p)` | digit `0` on `I₁` iff `z_i ∈ pW_n` | holds | none |
| 3.6(c) | `j ≤ h_i + b′`, `4(Cn + b′) ≤ j`; `2b′ + Cn + 1 ≤ j` | `h_i − Cn ≥ 3j/4`; `2h_i − Cn ≥ j + 1` | holds | none |
| 3.7(b)–(c) | library `Good`, `Steady`, `d_exact`, `lift_inj` | same hypotheses (`Steady` at `n` and `n + 1`) | faithful | none |
| 3.7(d) | `ℤ²`, `f(x, y) = (x, x + y)` | `f^d(1, 0) = (1, d)`; with `N`: `f^(deN)x = x` | `N` needed; route recomputed | none |
| 3.7(e) | zero family; quantifiers of `TailPackage.tail` | `∃ C, ∀ n > 0, ∀ j ≥ C·n`; `Tail` reads `d.geo` only | same order of quantifiers | none |
| 3.9 | lattice `M·𝔽_p[[u]]^I` | `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I` (apply `M⁻¹`) | equal gaps; route uses only the geometric gap | none |
| §2.11 (i), (ii) | `ℤ/2`; `𝔾_m` over `ℤ_p` | `G_j` trivial; `1 + p^jℤ_p` | hold | none |
| §2.11 (iii) | `𝔾_m`, `p = 2`, `j = i = 1`; `j = 1`, `i = 2` | `(1 + 2ℤ_2)/(1 + 4ℤ_2) ≅ ℤ/2`; `(ℤ/8)^×` against `ℤ/4` | holds for `i ≤ j`, fails beyond | N01 |
| §2.11 (iii), ideal form | `λ : 𝔦_e/𝔦_e² → 𝔦/𝔧` | `r + t ↦ r + λ(t)` is a ring map since `λ(t)λ(t′) ∈ 𝔦² ⊆ 𝔧` | onto by lifting | none |
| §2.11 (iv), (v) | `−1 ∈ 𝔾_m(ℤ_2)`; `f = φ^d` on `k[[u]]` | `(−1)² = 1`; `ℓ ⊗ a ↦ ℓ′ ⊗ f(a)` gives `1 ⊗ φ^d` | hold | none |

### Other points checked

- The addition: the supplier on main ends Layer 2 with `### 2.9`; the open head of
  NeronModelsAndHeights adds `### 2.10` there (and `### 1.12`, `### 1.13` to Layer 1), so `2.11` is
  free; the unit has the form of the last unit (a `###` heading, the needs line closing the route
  paragraph, a Checks list); SchemeAndStackFoundations §3.8 on main states the invariant differentials
  it uses; the six Mathlib declarations of its needs line exist at the pin; its first Check agrees
  with the hypotheses of §2.6 there (complete, perfect residue field). It states no gap and carries no
  record line.
- Ownership: families over a window, joint families, the pair ring with matching, grids and cells
  were searched for by object in the roadmaps on main and at the open heads; no second owner. Mathlib
  has no single declaration for the lift of 1.1(b) (`IsAdicComplete.liftRingHom` takes a compatible
  family, as the route says).
- Policy: no pull-request number, process word, gap, `lemma`, `set_option` or machine path in the
  README, the Lean file or the unit; every section has a needs line and a locator or the words
  "written here".

### Checks run

```text
depcheck: 163 roadmaps, 1092 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeights (#9780 at 2acd001); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | (b): `Ô_v` a complete discrete valuation ring |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | `ω_M` locally free of rank `g`, finite projective on affines |
| 1.1 | NeronModelsAndHeights §1.1 | yes (open head) | yes | (a) `sgn`, `ι_e`, the witness `ι_∞(T + T⁻²)`; (b) the line |
| 1.1 | AbelianDualityAndLifting §1.1 | yes (open head) | yes | (a), (g) tangent modules |
| 1.1 | CrystalsAndSyntomicWindows 1.1 | yes (board design) | yes | (a) returning series, `ℓ` |
| 1.1 | CrystalsAndSyntomicWindows 2.3 | yes (board design) | yes | (g) tangent bases |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (open head) | yes | (g) conditions |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | (a) bases, (c) windows |
| 1.10 | AbelianDualityAndLifting §1.1 | yes (open head) | yes | (a3) projective abelian schemes, (b) dual pairs |
| 1.10 | NeronModelsAndHeights §1.1 | yes (open head) | yes | (b) torus window |
| 1.10 | NeronModelsAndHeights §2.2 | yes (open head) | yes | (a) Néron mapping property over a base |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | yes (the unit of this package, §2.11) | yes | clause (ii) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | yes (`### 1.13` at the open head of NeronModelsAndHeights) | yes | finite locally free, every base change |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2 | yes (open head) | yes | (c) trivial modulo `a`; (a), (e) comparisons |
| 2.2 | AbelianDualityAndLifting §1.1 | yes (open head) | yes | (g) |
| 2.3 | CrystalsAndSyntomicWindows 1.1 | yes (board design) | yes | (a); (f)(ii): `x − φ^d(x)` onto `k` and `W_n` |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | yes (§2.11) | yes | clauses (ii), (iii), (v) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | yes (`### 1.13`) | yes | base change of `Lie` |
| 2.8 | CrystalsAndSyntomicWindows 1.1 | yes (board design) | yes | (f)(ii), for `k = k̄` |
| 3.4 | CrystalsAndSyntomicWindows 1.1; 1.2 | yes (board design) | yes | (c), (h), (j), (l); 1.2(a) |
| 3.4 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (open head) | yes | (e): (L4), (L5), (N) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.2; §2.3 | yes (open head) | yes | probes with a reduction of kernel `(p)`; `Q̄` and its maps |
| 3.4 | AbelianDualityAndLiftingPartII 1.1; 1.2; 3.5 | yes (board design) | yes | weak completion relative to a subring; universal vector extensions; models |
| 3.5 | CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | supports; (c): `top x = Dx − P·σ(x)`, `bot̄` |
| 3.6 | CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindowsPartIV §3.4; CrystalsAndSyntomicWindowsPartVI §2.3 | yes | yes | (h); (e); the maps modulo `pⁿ` |
| 3.7 | CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindowsPartIV §3.4; CrystalsAndSyntomicWindowsPartVI §1.1, §2.2, §2.3, §3.6, §3.7; AbelianDualityAndLiftingPartII 1.2; 3.5 | yes | yes | §3.7(a): tail sides, `Tail(c, d, n, j)`, "only the geometric half of `d` enters"; §3.6: `tail(n, j)` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1; §3.7 | yes (open head) | yes | (g); (a) |
| NeronModelsAndSemistableAbelianVarieties 2.11 | SchemeAndStackFoundations §3.8 | yes (main, `### 3.8 Invariant differentials and the pullback of forms along Abel–Jacobi`) | yes | the needs line of the unit this package adds: `invariant_differentials`, `Ω¹_{G/S} ≅ f^* e^* Ω¹_{G/S}` for a group scheme over any base `S`, which gives `ω_G = e^* Ω¹` as used in clauses (ii) and (v) |

Comparisons, each opened: AlgebraicCurves §5.7, ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7 (Lang for
smooth connected groups and for directed inverse limits of smooth geometrically connected affine
groups, as the README says), HeightsRationalPointsAndObstructions §§1.15a, 1.15b and
NeronModelsAndSemistableAbelianVarieties §2.6 exist on main under those ids.

## Not verifiable

- The elaboration of `Suggested.lean`: this pass runs no Lean. The elaborated types supplied with the
  pass were compared with the file and with 2.8(a); they agree.
- The proofs of the routes marked T2 (3.4–3.7) in the formal library: statements and hypotheses were
  compared with the declarations, the proof terms were not replayed, and nothing was built.
- Lang's 1956 article was not opened; it is cited only through the manuscript's reference [45].
- The ids of CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII: the section check reads
  neither roadmap while they are designs on the board; their sections were read by hand in those
  designs.
- The uses listed under "Downstream consumers": the three later parts of FunctionFieldLeadingTerms
  exist on the board only as filed targets; that of Part II names this roadmap's sections 1.1(c), (e), (f) and
  2.3(a); the remaining uses could not be checked against a written roadmap.

## Source issues

- none

## For the human reviewers

- 2.8(a), the only theorem `Suggested.lean` states, has no counterpart in the formal library (README, "written here"); it is derived from the added §2.11 and Lang's theorem for the additive group.
- **Licence.** OAI26lib and OAI26TCD are unrefereed, machine-written texts of github.com/openai/math at commit 25d68c0 under Apache-2.0 (`sources.toml`); README 1.1–3.7 restate that library's statements in prose, and `Suggested.lean` shares no declaration with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0b65900c2cb8e9919b8804a8e2178259357a8fcb", "job": "RT-CrystalsAndSyntomicWindowsPartVII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
