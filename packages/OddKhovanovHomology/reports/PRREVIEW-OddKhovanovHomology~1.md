# Review of OddKhovanovHomology (pull request #7187 at 9c37040)
**Verdict:** needs changes

**Summary.** Needs changes, for six findings. Four are mathematical:
- the odd splitting `Kh_odd ≅ Kh̃_odd⟨1⟩ ⊕ Kh̃_odd⟨−1⟩` is false for the empty diagram, which the roadmap includes;
- §8.2 places the framed link of the Ozsváth–Szabó spectral sequence in `Σ(L₀)` instead of `Σ(L)`;
- §8.2 misdescribes the split-type 2-handle map of their Proposition 6.1;
- a Check of §5.3 claims torsion in the even homology of `T(2, m)` for values of `m` where there is none.

The other two are about the plan:
- the even half of the quasi-alternating headline (Manolescu–Ozsváth) can be stated at the pins but is missing from `Suggested.lean`;
- Layer 6 uses the associativity and the degree-two centre of Khovanov's `Hⁿ`, which no section here provides.

There are also six small corrections and two format notes. One fact is left for the human reviewers: the functoriality layer rests on an unpublished preprint.

## R01 (P2) — The splitting of the odd theory into two copies of the reduced theory fails for the empty diagram, which the roadmap admits

The headline in the Summary and the splitting bullet of §4.4 (line 514) state `C_odd(D) ≅ C°(D)⟨1⟩ ⊕ C°(D)⟨−1⟩` for every planar oriented code. That includes the empty code, whose complex §2.5 itself computes. An implementer would be asked to prove a false statement.

Here is the counterexample. For the empty diagram, §2.5 gives `C(∅) = ℤ_π` in bidegree `(0, 0)`, so `C_odd(∅)` has rank `1`. But `Λ°` of the empty set of circles is `ℤ`, so `C°(∅)⟨1⟩ ⊕ C°(∅)⟨−1⟩` has rank `2`. The route of §4.4 also puts a mark on `D`, which an empty diagram does not have. Ozsváth–Rasmussen–Szabó, Proposition 1.7, is stated for links, and Tau Ceti's Euler-characteristic theorem `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial` carries the hypothesis `0 < componentCount` for the same reason.

The fix is to add "for a diagram with at least one component" to the splitting bullet of §4.4, to the Summary's headline and to the Euler-characteristic step of §5.2 that uses the splitting. The empty diagram, where `Kh_odd = ℤ` in `(0, 0)` and the splitting fails, would make a useful negative-control Check.

## R02 (P2) — §8.2 applies the link surgeries spectral sequence to a link in `Σ(L₀)`, but it must be a link in `Σ(L)`

The third bullet of §8.2 (lines 803–806) applies Theorem 4.1 "to the framed link in `Σ(L₀)` given by the crossings" and concludes convergence to `HF̂(Σ(L))`. But Theorem 4.1 converges to `HF̂` of the ambient manifold, the all-`∞` filling. Applied as written, it would converge to `HF̂(Σ(L₀))`, and `L₀` is never defined for a diagram with many crossings.

In Ozsváth–Szabó, proof of Theorem 6.3 (pp. 34–35), together with the multi-framing set-up of §4 (p. 17), the link sits in `Y = Σ(L)`. It has one component for each crossing, and its `0`- and `1`-surgeries `Y(I)`, `I ∈ {0,1}^ℓ`, are the branched double covers of the complete resolutions. The fix is to say exactly that, citing §8.1 for the triad at each crossing.

## R03 (P2) — The second 2-handle map of Ozsváth–Szabó, Proposition 6.1, is not the map induced by the inclusion

The second bullet of §8.2 (lines 799–801) says that the 2-handle maps between connected sums of `S¹ × S²` "are the quotient and the inclusion-induced maps of exterior algebras". That is right for the first map, which is the merge. It is wrong for the second.

In Ozsváth–Szabó, Proposition 6.1 (p. 32), the second map sends `ξ · Θ` to `ξ ∧ [K″] · Θ″`. It includes `Λ*H₁(Y)` into `Λ*H₁(Y″)` and then multiplies by the class `[K″]` of the new circle. This wedge is what makes `d¹` Khovanov's split.

Here is the witness for `k = 0`. Surgery on an unknot in `S³` gives `S¹ × S²`. The inclusion-induced map sends `Θ` to `Θ″`, while the actual map sends it to `[K″] · Θ″`, the other generator. The fix is "and the inclusion followed by exterior multiplication by the class of the new circle".

## R04 (P2) — The even half of the quasi-alternating headline can be stated at the pins but is missing from `Suggested.lean`

The Summary lists as a headline that for quasi-alternating links "the same holds for marked reduced even Khovanov homology". §5.3 proves it as Manolescu–Ozsváth's theorem, and no other roadmap owns it. The module docstring calls the quasi-alternating theorems unstatable because they are "statements about the complex of Layer 2". But the even statement uses only Tau Ceti's `TauCeti.OrientedPDCode.reducedKhovanovComplex`, `jonesPolynomial`, `TauCeti.PDCode.resolveCrossing` and `ReidemeisterEquiv`.

The following, with its two small definitions, elaborates at the pins against those modules (only the `sorry` warning):

```lean
noncomputable def det {n : ℕ} (D : TauCeti.OrientedPDCode n) : ℝ :=
  ‖LaurentPolynomial.eval₂ (Int.castRingHom ℂ) (Units.mk0 Complex.I Complex.I_ne_zero)
    D.jonesPolynomial‖
inductive IsQuasiAlternating : (Σ n, TauCeti.OrientedPDCode n) → Prop
  | unknot (b : Bool) : IsQuasiAlternating ⟨0, TauCeti.OrientedPDCode.unknot b⟩
  | equiv {n m} {D : TauCeti.OrientedPDCode n} {D' : TauCeti.OrientedPDCode m}
      (h : D.ReidemeisterEquiv D') : IsQuasiAlternating ⟨n, D⟩ → IsQuasiAlternating ⟨m, D'⟩
  | resolve {n} (D : TauCeti.OrientedPDCode (n + 1)) (c) (D₀ D₁ : TauCeti.OrientedPDCode n)
      (h₀ : D₀.toPDCode = D.toPDCode.resolveCrossing c true)
      (h₁ : D₁.toPDCode = D.toPDCode.resolveCrossing c false)
      (q₀ : IsQuasiAlternating ⟨n, D₀⟩) (q₁ : IsQuasiAlternating ⟨n, D₁⟩)
      (d₀ : det D₀ ≠ 0) (d₁ : det D₁ ≠ 0) (h : det D = det D₀ + det D₁) : IsQuasiAlternating ⟨n + 1, D⟩
theorem free_reducedKhovanovHomology {n} (D : TauCeti.OrientedPDCode n) (hD : D.toPDCode.IsPlanar)
    (x : D.toPDCode.Mark) (hQA : IsQuasiAlternating ⟨n, D⟩) :
    (∀ i j : ℤ, Module.Free ℤ ((D.reducedKhovanovComplex x hD ℤ j).homology i)) ∧
      ∑ᶠ (i : ℤ) (j : ℤ), (Module.finrank ℤ ((D.reducedKhovanovComplex x hD ℤ j).homology i) : ℝ) = det D := by
  sorry
```

The fix is to state this theorem, or the author's own form of it, in `Suggested.lean`, and to narrow the docstring's sentence to the odd statements.

## R05 (P2) — Layer 6 uses the associativity and the centre of Khovanov's `Hⁿ`, which no section here or supplier provides

§6.2 (lines 682–684) asserts that the `p = 1` algebra "is Khovanov's arc algebra `Hⁿ` …, associative". The last bullet of §6.3 (lines 721–723) proves `Hⁿ ⊗ ℤ[i] ≄ OH^n_τ ≄ OH^n_C ⊗ ℤ[i]` from two facts:
- `Hⁿ` is associative;
- the centre of `Hⁿ` is nonzero in quantum degree two (Naisse–Vaz, proof of Proposition 5.21, uses its graded rank `1 + 3q² + 2q⁴` for `n = 2`).

Neither fact is a target of this roadmap. `*Needs:*` of §6.3 lists only §6.2, `GaussianInt` and `ZMod`. Lines 867–869 declare KhovanovArcAlgebras "cited and not consumed". Yet KhovanovArcAlgebras §2.3 (associativity of `Hⁿ`) and §2.6 (its centre, with the central elements `∑_a x_{a,i}` in degree two) state exactly these facts. So a contributor proving §6.3 meets two unowned prerequisites, and the object `Hⁿ` is planned in two roadmaps with no citation between them.

The fix is either of these:
- Cite KhovanovArcAlgebras §§2.3 and 2.6 in the `*Needs:*` lines of §§6.2–6.3 and in the supplier contracts, and name that roadmap in the description's dependency paragraph.
- Since it is still a pull request, state the two facts here in a section of their own, with a sentence saying they belong to KhovanovArcAlgebras Layer 2.

## R06 (P2) — The Check of §5.3 on `T(2, m)` asserts even torsion where there is none

The second Check of §5.3 (lines 638–639) says that `T(2, m)` "has `ℤ/2` summands" in even homology, for the `m ≥ 1` of the preceding paragraph. It is false for `m = 1` (the unknot) and `m = 2` (the Hopf link, `ℤ` in `(0,0)`, `(0,2)`, `(2,4)`, `(2,6)`, as §5.1 itself lists).

The supplier's own table, KhovanovHomology §6.4, has torsion only at `(2r+1, m+4r)` with `1 ≤ r ≤ ⌊(m−1)/2⌋`, so only for `m ≥ 3`. The fix is "for `m ≥ 3`, while its even homology has `ℤ/2` summands".

## C01 — The README and `Suggested.lean` give the arrow bit two different meanings

Conventions 4 (line 89) defines `true` at `c` as "tail on the arc of the `0`-resolution through slot `0`". The docstring of `CrossingArrows` defines it as "tail on the arc of the `1`-resolution through slot `0`".

In Tau Ceti, `slotSmoothing` makes the `0`-resolution pair slots `0–1`, `2–3` when `overPair = true`, and slots `0–3`, `1–2` when `overPair = false`. Two cases follow, with slots counterclockwise and the README's clockwise quarter turn:
- At an `overPair = true` crossing: if the `0`-resolution arrow has its tail on the arc `{0,1}`, the turned arrow has its tail on the arc `{3,0}`. The two descriptions agree.
- At an `overPair = false` crossing: if it has its tail on the arc `{0,3}`, the turned arrow has its tail on the arc `{2,3}`. The descriptions disagree.

No stated result changes, since §3.1 makes the complex independent of the arrows, but an implementer would get the split element wrong at half the crossings. The fix is to use one description in both places.

## C02 — §2.3 cites the wrong half of Ozsváth–Rasmussen–Szabó, Lemma 2.1

`σ_Y = π` holds on faces of type `A` and on ladybugs of kind `Y`. So the parity needed for `σ_Y` is the lemma's second sentence, "`A` and `Y`" (p. 6). The parenthesis on line 287 says the lemma "counts faces of types A and X", which is the count for `σ_X`. Say "`A` and `Y` (and `A` and `X` for `σ_X`)".

## C03 — The route showing that `T(2, m)` is quasi-alternating fails at `m = 1`

At `m = 1`, the resolution "closure of `σ₁^{m−1}`" (line 629) is the two-component unlink, which has determinant `0` and is not in the class. So the inductive step applies only for `m ≥ 2`. The case `m = 1` is the unknot, reached by one first move. Say so.

## C04 — The docstring's reason why Layer 6 cannot be stated is not the README's construction

The module docstring says that the odd arc algebras cannot be stated because "the pins have no chronological cobordisms". But §§6.1–6.2 build `OH^n_C` from skew exterior algebras and the maps of §1.3, without chronological cobordisms. Name the carrier that is actually missing, such as the circles of the glued diagrams `W(b)a` and the contraction choices.

## C05 — Seven declarations of `Suggested.lean` close in one tactic

On a copy of the file:
- `pi_sq` closes by one `rw` chain ending in `AdjoinRoot.mk_self`;
- `castHom_comp_toEven` and `castHom_comp_toOdd` close by `ext <;> simp [toEven/toOdd, toZModTwo]`;
- `gen_mul_self` and `gen_mul_gen_of_ne` close by `rw` and `exact RingQuot.mkAlgHom_rel`;
- `splitElement_mul_gen` and `splitElement_swap` each close by one `simp` call, the first using `gen_mul_self` and `gen_mul_gen_of_ne`.

So they ask an implementer for nothing. Several restate the defining relations. Either mark them as sanity checks of the definitions, or keep them as README Checks. The remaining Layer 1 statements (`exists_basis`, the two `exists_algEquiv_*`, `nonempty_baseChange`, `prod_mul_prod`, the pullback pair) are real targets.

## C06 — The References give the wrong title for Lubawski–Putyra

arXiv:1407.5987 and Algebr. Geom. Topol. 16 (2016), 2021–2044, carry the title *Mirror links have dual odd and generalized Khovanov homology*. "The reduction of parameters" is the name of its Theorem 5.4.

## N01 — Pull-request numbers in the Scope section

Lines 867–869 cite "PR 3776", "PR 3778", "PR 3774" and "PR 3771". Name the roadmaps only.

## N02 — Four declarations have no docstring

`pi_sq`, `castHom_comp_toOdd`, `gen_mul_self` and `gen_mul_gen_of_ne` have no docstring.

## Questions for the author

- §6.1 says a contraction "never contract[s] an arc before an arc surrounding it". Naisse–Vaz, §3, words the condition as never contracting *two* arcs before the one surrounding them. Your reading (outer arc always first) gives a subset of their `C_n`, which contains Remark 3.1's choice. Every "for every `C`" statement still holds on that subset. Is the narrower class intended? I could not settle what their wording means for a single nested arc.

## Verified sound

| target | instances tried | values computed (roadmap / check) | result |
| --- | --- | --- | --- |
| 1.1 covering ring | units; `(3,1)`; `(1,0)` | units `(±1,±1)` = `±1, ±π`; `2+π ↦ (3,1)`; `(1,0)`: `1≢0` | true |
| 1.2 basis, `p²=1` | action `gen s·T` | relations on `T`: exponents differ by `[s<t]`, needs `p²=1` | true; `(1−p²)st=0` shows need |
| 1.3 split | `s·a`, `s·b`; split∘merge | `s·a = p ba = ab = s·b`; `μ(s)=(1+p)m` | true |
| 1.4 even/odd specializations (sample) | `p=−1`, char 2; finite `S` | `v² = Σ_{s<t} r_s r_t(st+ts)=0` ⇒ exterior; `R[ε]^{⊗S}` at `p=1` | true; `[Finite S]` in Lean |
| 2.2 faces (sample) | ladybug; two split circles; Hopf face | composites `(1+π)m'`; `σ=π`; `π(1+π)=1+π`; kinds = ORS Fig. 2 (rendered) | true |
| 2.3 cocycle | ORS Lemma 2.1 | `σ_Y=π` on A, Y; lemma has a+x, a+y even | true; cite (C02) |
| 2.4 sign assignments (sample) | 2 crossings, `σ=π`; cube sign at `π=1` | `1≠−π`; path signs `n_c+n_d+1` vs `n_c+n_d` | true |
| 2.5 complex | positive kink | ranks 4, 2; `H⁰` in `q=±1` (kernel `a−b`, `ab`) | true |
| 2.6 pullback | single circle | `{(a,b): a≡b}`; kernel `0×2ℤ` (PS Lemma 2.1, Cor. 2.2, (6), (7)) | true |
| 3.1 independence (sample) | ORS L2.3, MW L3–4 | reversal multiplies splits by π; `rβ/rα=ϵ′/ϵ` | true |
| 3.4 smooth links (sample) | KhovanovHomology §§4.3, 4.6, 8.6, 8.8 | sections exist (main) | true |
| 4.2 Euler char (sample) | trefoil | `q+q³+q⁵−q⁹ = (q+q⁻¹)(q²+q⁶−q⁸)`; Tau Ceti needs `0<components` | true |
| 4.4 reduced (sample) | 2-unlink; empty | `Kh̃` in `(0,±1)` ⇒ `ℤ,ℤ²,ℤ`; empty: rank 1 vs 2 | false at ∅ (R01) |
| 4.5 mirror (sample) | UCT for dual | free `(i,j)→(−i,−j)`, torsion `→(1−i,−j)`; LP Thm 5.9 | true |
| 4.6 reversal | `n₋+2l`, `n₊−2l` | `i−2l`, `j−2l−4l=j−6l`; = KhovanovHomology §5.5 | true |
| 5.1 small links (sample) | trefoil, Hopf | `Kh̃` `(0,2),(2,6),(3,8)` split to six; δ=2,2,2 | true |
| 5.2 det bound (sample) | `(−1)^i(−i)^j` | `= i^{2i−j} = i^{−δ}`; trefoil 3, T(3,4) `|−3|` | true |
| 5.3 QA | m=1,2 checks | T(2,2) torsion-free; `σ₁⁰` closure det 0 | Check false (R06); route (C03) |
| 5.4 T(3,4) (sample) | ORS §5 p. 15 | odd `q⁶+q¹⁰t²+q¹⁶t⁵`, δ=6,6,6; even δ 6 and 4 | true |
| 6.1 contraction (sample) | NV §3, Rem. 3.1 | left-to-right, splits left-to-right | true; question on order |
| 6.2 / 6.3 | NV Prop. 3.2 example; 5.8–5.21 | `yz=α(b₁−b₂)`, `x(yz)=−αb₁b₂`; `φ_C=ψ_C/2`; `G²` misprint noted | true; unowned `Hⁿ` facts (R05) |
| 7.2 functoriality (sample) | MW Thm 1, 5, Cor 1, L14 | target `Kom` mod `±1, ±π`; Putyra Conj. 12.1 | true |
| 7.3 S³ failure (sample) | MW Thm 3, intro p. 3 | infinite family; ribbon; unlinked torus ↦ 0; `(1+π)m` at `π=−1` | true |
| 8.2 spectral sequence (sample) | OSz Thm 4.1, 6.1, 6.3; `k=0` | ambient `Σ(L)` not `Σ(L₀)`; `Θ ↦ [K″]Θ″` not `Θ″` | two misstatements (R02, R03) |
| Conventions 4 vs `CrossingArrows` | `overPair` true/false | agree / disagree after cw turn | (C01) |
| Headline: QA even | Lean statement at the pins | elaborates with `det`, `IsQuasiAlternating` | statable, absent (R04) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | KhovanovHomology §1.5 | yes | yes | merge/split dichotomy |
| 2.2 | KhovanovHomology §§1.6, 1.8, 8.2–8.3 | yes | yes | §1.8 classifies two-crossing faces |
| 2.3 | KhovanovHomology §1.8 | yes | partly | three-crossing classification done here |
| 2.4 | KhovanovHomology §3.1 | yes | yes | cube sign `(−1)^{#\{b<a\}}` |
| 3.2 | KhovanovHomology §§1.3, 1.8, 4.2, 4.4 | yes | yes | |
| 3.3 | KhovanovHomology §4.2 | yes | yes | |
| 3.4 | KhovanovHomology §§4.3, 4.6, 8.6, 8.8 | yes | yes | |
| 3.5, 4.4, 5.4 | KhovanovHomology §6.1 | yes | yes | Smith normal form |
| 4.1, 5.1 | KhovanovHomology §5.2 | yes | yes | |
| 4.3, 5.3 | KhovanovHomology §§1.7, 5.1 | yes | yes | |
| 4.4, 5.3 | KhovanovHomology §§5.7–5.9, 6.3–6.4 | yes | yes | §6.4 contradicts the Check (R06) |
| 4.5 | KhovanovHomology §5.4 | yes | yes | |
| 4.6 | KhovanovHomology §5.5 | yes | yes | same `(2l, 6l)` |
| 6.1 | TemperleyLieb §§2.1, 3.3; KhovanovHomology §1.8 | yes | yes | |
| 6.2–6.3 | (none for `Hⁿ`) | — | — | KhovanovArcAlgebras §§2.3, 2.6 needed (R05) |
| 7.1–7.2 | KhovanovHomology §§7.1–7.5, 7.8 | yes | yes | |
| 8.1 | GeometricTopology §§1.4, 4.4, 5.1, 5.2 | yes | yes | §4.4: `det` = order of `H₁` |
| 8.2 | HeegaardFloer §§6.8, 6.9, 7.3, 8.2 (R2a), Examples | yes | yes | R2a: polygon arrows, hypercube differential |

- Downstream use: unified complex and its even/odd specializations, 9 clauses: code → Tau Ceti `OrientedPDCode`, `IsPlanar`; arrows → `CrossingArrows` + §2.1; vertices → §1.2 on `ResolvedCircle`; edges → §1.3, §2.1; σ_Y → §2.2; ε → §§2.3–2.4; complex → §2.5; even → `khovanovComplex`, `resolutionCubeBaseChangeIso`; pullback → §2.6, Mathlib `pullback`.
- Downstream use: Reidemeister invariance, 4 clauses: `ReidemeisterEquiv` → Tau Ceti; local maps → §3.2 (KhovanovHomology §§1.3, 1.8, 4.2, 4.4); sign extension → §2.4; `HomotopyEquiv` → Mathlib.
- Downstream use: QA freeness, 6 clauses: class → §5.3 with `resolveCrossing`, `ReidemeisterEquiv`, `unknot`; det → §5.2 / `jonesPolynomial`; `Kh̃_odd` → §4.4 (nonempty, R01); skein → §4.3; UCT → §4.1; even half → Tau Ceti `reducedKhovanovComplex` (the statement in R04 elaborates).
- Source locators checked against the text: about 90, in ORS (24), MW (21), NV (19), OSz (10), Putyra (7), PS (4), LP (3), Shumakovitch (2), MO (1) and Khovanov 2002 (1). Figures rendered and read: ORS Fig. 1–3 and MW Fig. 6.
- Library declarations opened at the pins: `cubeState`, `slotSmoothing`, `PDCode.overPair`, `CircleTensor`, `circleBasis`, `circleQuantumGrading`, `khovanovComplex`, `reducedKhovanovComplex`, `resolveCrossing`, `Mark`, `ReidemeisterEquiv`, `unknot`, `khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`, `BranchedCover` (surfaces only), `LaurentPolynomial.eval₂`.
- Cross-roadmap citations resolved on main: 41 distinct sections (31 KhovanovHomology, 2 TemperleyLieb, 4 GeometricTopology, 4 HeegaardFloer). All exist; the text of 22 was read. Also read: KhovanovHomology at #7229's head, whose former-numbering paragraph maps the cited Layers 1 and 8, §4.3 and §§7.1–7.4 to LinkDiagrams, so the citations stay valid; and KhovanovArcAlgebras at its head.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning. `#check` of all 24 declarations matches the README's generality (`[Finite S]` on the circle-tensor comparison; no `p² = 1` on base change, which holds without it).
- One-tactic probe: 7 of the 17 sorried theorems close (C05). The statement in R04 elaborates as printed.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`.
- Automatic checks: the only failure is pull-request numbers in the README (N01). No changes outside the folder, no hidden characters, no machine paths.
- Overlap check: read KhovanovHomology (main and #7229), KhovanovArcAlgebras, AnnularKhovanovHomology, EquivariantKhovanovHomology, KnottedSurfaceMovies and EquivariantGlNLinkHomology. The only shared object is Khovanov's arc algebra `Hⁿ`, whose owner is KhovanovArcAlgebras (R05). Quasi-alternating links and odd Khovanov homology are owned nowhere else.

Source independence: about 90 locators and 11 further prose passages compared with 11 sources by a 7-word run scan and reading. The shared runs are titles, theorem phrases of at most 10 words (MW Theorem 3, Corollary 1, introduction p. 3) and one convention of about 11 words (MW §3.1). Largest share: Ozsváth–Rasmussen–Szabó, 31 of 104 author citations. Contents compared with ORS §§1–5: Layers 2–5 follow its order, but that order is forced by the *Needs:* chain (§3.3 ← §2.5; §4.4 ← §3.3, §4.3; §5.3 ← §§4.1, 4.3–4.4, 5.2), and each layer draws on three or more sources. Independent.

Research link: Layers 2–5 build the odd Khovanov homology of Ozsváth–Rasmussen–Szabó (2013), introduced to lift over `ℤ` the branched double cover spectral sequence of Ozsváth–Szabó (2005) (ORS Conjecture 1.9; Layer 8). Layer 7 is Migdail–Wehrli's (2024) proof of Putyra's functoriality conjecture (2014, Conjecture 12.1). This rests on the sources read.

Scope: mainstream mathematics — the headline targets are in Ozsváth–Rasmussen–Szabó (Algebr. Geom. Topol. 13, 2013), Putyra (Banach Center Publ. 103, 2014), Putyra–Shumakovitch (J. Knot Theory Ramifications 25, 2016), Naisse–Vaz (Fund. Math. 241, 2018) and Ozsváth–Szabó (Adv. Math. 194, 2005), checked against the arXiv journal references and Crossref. Functoriality rests on the Migdail–Wehrli preprint; its notions are refereed (Putyra).

## Not verifiable

- The Migdail–Wehrli venue: arXiv:2410.23455v2 has no journal reference and Crossref finds none.
- The Gökova proceedings venue of Manolescu–Ozsváth: only the arXiv text was read.
- Bloom, Scaduto, Naisse–Putyra, Schelstraete–Vaz, Ellis–Lauda, Brundan–Ellis and Grigsby–Wehrli: cited only for scope boundaries; not opened.

## Source issues

- **Misprint** in Naisse–Vaz at Theorem 5.13, p. 29: the source says the twist is defined on `N₂(G² × ℤ)`; it should be `N₂(Gⁿ × ℤ)`, as the proof and Lemma 5.12 use; affects nothing.
- **Misprint** in Ozsváth–Rasmussen–Szabó at §1.3, p. 5: the source says the differential lowers the homological grading `M` by one; it should say it raises `M` by one, since edges go from `I` to `J` with one more `1`; affects nothing.

## For the human reviewers

- The functoriality headline (Layer 7) and the type `X`/`Y` comparison (§3.5) rest on Migdail–Wehrli, arXiv:2410.23455v2, which has no journal reference. The notions it uses are in Putyra (Banach Center Publ. 103, 2014) and Ozsváth–Rasmussen–Szabó (Algebr. Geom. Topol. 13, 2013).
