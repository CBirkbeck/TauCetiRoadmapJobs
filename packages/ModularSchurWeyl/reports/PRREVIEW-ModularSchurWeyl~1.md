# Review of ModularSchurWeyl (pull request #3520 at 14ba541)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons. The comparison of the Schur algebra with the centralizer of place permutations is constructed both here and in the open roadmap StratifiedAlgebras (§S8.2), so it has two owners. The reverse commutant for `d < n` is stated over fields only, although it holds over every commutative ring and the README's own source says so. `Suggested.lean` states the reverse commutant over fields only, so the README's headline over commutative rings for `n ≤ d` is missing from it. Every Check, convention and worked value I recomputed is correct. There are four small corrections and four format notes, none blocking; the human reviewers are asked to note which sources could not be read.

## R01 (P2) — The Schur-algebra/centralizer comparison of Layer 0 is also constructed by StratifiedAlgebras §S8.2, so it has two owners

An implementer cannot tell which roadmap the comparison belongs to, and the two texts disagree about it. The scope section here says (line 327) "StratifiedAlgebras §S8.2 takes the identification of Layer 0 for its characteristic-two Schur algebra example". At the head of pull request #3393 (489f689, the commit this README links), `TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/README.md` does not take it: line 311 identifies `S_k(n,r)` with the centralizer of right place permutations by the same matrix `f(∏ x_{i_a j_a})` and ends "This proof includes finite fields and `r = 0`"; its supplier paragraph says "S8.2 constructs the tensor-centralizer comparison from matrix coordinates", and its scope says S8 owns "its Schur-algebra comparison". ModularSchurWeyl is named nowhere in that README.

The smallest change that makes the text true: one owner. Layer 0 here is the general form (every commutative ring, base change, and the Lean statement), so it is the natural owner; then §S8.2 has to replace its construction by a citation of Layer 0, and until it does the scope sentence here should say what §S8.2 states at its head (the field case, proved there) and that Layer 0 is the commutative-ring form of which it is the specialization. If instead §S8.2 keeps the field case, cite it here and say in one clause how Layer 0 differs. Either way the two roadmaps must not cite each other: see C04.

## R02 (P2) — The reverse commutant for `d < n` is stated over fields only, but it holds over every commutative ring

The Summary contrasts "over every commutative ring when `d ≥ n` and over every field when `d < n`", and Layer 3 proves the second case for a field `k` only. A reader concludes that the statement fails, or is unknown, over `ℤ` or `ℤ/4` when `d < n`. It does not: Benson–Doty, the source cited for this result, record in Remark 4.6(a) (p. 10) that `kS_r → End_{U_k}(V^{⊗r})` is surjective for every commutative ring `k`, and in the proof of Theorem 4.3 that `U_k → End_{S_r}(V^{⊗r})` is surjective for every commutative ring, so the commutant of `U_k` is that of `S_k(n,r)`. The reference line of the README cites only their §3, (2) and (3), which is the field statement.

The layer already contains almost everything the general statement needs. Over `ℤ` the place image is a saturated sublattice of `End_{S_ℤ}(T_ℤ)` (its Härterich basis stays independent modulo every prime, by Layer 3 over `𝔽_p`) of the same rank (the count over `ℚ`), so the two are equal. For a commutative ring `R`, a resolution of `T_ℤ` by finitely generated projective `S_ℤ(d,n)`-modules gives `0 → End_{S_ℤ}(T_ℤ) ⊗ R → End_{S_R}(T_R) → Tor₁(Ext¹_{S_ℤ}(T_ℤ,T_ℤ), R) → 0`, and `Ext¹_{S_ℤ}(T_ℤ,T_ℤ)` is finitely generated and vanishes after `⊗ 𝔽_p` and `⊗ ℚ` because `Ext¹(Δ(λ),∇(μ)) = 0` over every field, which Layer 3 uses already. The smallest change: state the `d < n` reverse commutant over every commutative ring, with the field case as the step it rests on, and add the universal-coefficient step as a target; the Summary then reads "over every commutative ring". Remark 4.6(a) itself is too brief to be the proof (see Source issues).

## R03 (P2) — `Suggested.lean` states the reverse commutant over fields only, so the README's commutative-ring headline for `n ≤ d` is absent

The README's Layer 0 result is "over every commutative ring `R`" for `d ≥ n` (line 84), and `TauCeti.permTensorActionAlgHom_injective_of_le` is already at that generality; but `centralizer_centralizer_range_permTensorActionAlgHom` takes `[Field k]`, and its docstring files Layer 0 under "over every field". The Lean file therefore tests less than the README promises. The ring form is statable at the pins: the same statement with `(R : Type*) [CommRing R] (d n : ℕ) (h : n ≤ d)` elaborates against the pinned Tau Ceti with `sorry` as its only warning (I checked it on a copy).

The smallest change: add that statement beside the field one. If R02 is taken up, a single statement over `[CommRing R]` with no hypothesis on `d` and `n` replaces both.

## C01 — The images `F(∇(λ)) ≅ S^λ` and `F(Δ(λ)) ≅ S_λ` are restricted to characteristic `p > 0`, though the argument given is characteristic-free

Layer 2 says (line 179) "For the rest of this layer, `k` has characteristic `p>0` and `d ≥ n`" before the polytabloid computation, and the Summary says "In characteristic `p>0` it takes the costandard module…". The computation (column wedges map to polytabloids; exactness of `F`; transpose duality) uses no hypothesis on the characteristic. State the two isomorphisms for every field and keep `p > 0` for the simple labels and decomposition numbers, where SymmetricGroupBlocks needs it.

## C02 — "IntegralRepresentations §1.2" names no roadmap

Layer 2 cites "IntegralRepresentations §1.2" (line 156) and "§1.2(d) of IntegralRepresentations" (line 173). The supplier is IntegralRepresentationsOfGeneralLinearGroups, and with IntegralWeylModulesOfGeneralLinearGroups beside it in the same family the short form is ambiguous. Use the full name.

## C03 — The module docstring of `Suggested.lean` does not say which headline theorems it leaves out, or why

It says the file "is not exhaustive" and lists the two statements it gives. Härterich's lemma, the three images under the Schur functor and the equality of decomposition numbers are headlines of the Summary and are not stated; a reader cannot tell an omission from a carrier that is missing. Name each and what it lacks: the Schur-functor statements need `∇(λ)`, `Δ(λ)`, `L(λ)` for `GL_d` (ReductiveGroups §10B, not at the pin) and the lower labels `D_λ`. For Härterich's lemma the pieces of `y_st` are at the pin (`TauCeti.YoungTableau.relabelPerm`, `TauCeti.StandardYoungTableau.rowSuperstandard`, `TauCeti.YoungTableau.rowSubgroup`); either state the kernel with a short definition of `y_st`, or say that the transport from `Fin μ.card` to `Fin n` is what keeps it out.

## C04 — The description lists StratifiedAlgebras as a supplier that merges first, and says it uses Layer 0

The description says "StratifiedAlgebras §S8.2 in #3393 uses the Layer 0 identification" and lists #3393 under "suppliers still open; they merge first". The README consumes nothing from StratifiedAlgebras (its supplier contracts have no such section), so #3393 is a consumer, not a supplier; and at its head §S8.2 does not use Layer 0 (R01). The text that would be right: "Depends on #3512. StratifiedAlgebras §S8.2 (#3393) states the field case of the Layer 0 comparison; the ownership is settled as in the scope section", with #3393 removed from the list of suppliers.

## N01 — The README writes its mathematics in LaTeX (`$…$`, `$$…$$`, `\mathfrak`, `\operatorname`) throughout

The house style is Unicode with code spans (`S_R(d,n)`, `(R^d)^{⊗n}`), and no other README on main uses dollar delimiters. Headings are affected too (Layer 3's title), so its anchor changes when converted.

## N02 — Three links into the roadmap repository are pinned to commits

The StratifiedAlgebras link (line 331) and the two SymmetricGroupBlocks links (line 381) point at blobs of open pull requests and go stale at merge. The roadmap name and section, which the text already gives, suffice; a relative path can replace them once the suppliers are on main.

## N03 — `Suggested.lean` has no `import Mathlib` line

It opens with `module` and two `public import TauCeti.…` lines. The expected form is `import Mathlib` first, then the Tau Ceti modules used.

## N04 — Locators stand only in the reference list

No layer carries a locator at its claim except Murphy's Lemma 4.16, no layer has a `*Needs:*` line, and the Akin–Buchsbaum–Weyman entry has no locator at all. A locator in parentheses at each theorem, and one for that entry, would let a reader check each claim where it is made.

## Questions for the author

- Kleshchev–Nakano §§1.2 and 2.1 are cited for the images of simple, Weyl and costandard modules "over an algebraically closed field"; the README states them over every field of characteristic `p`. I could not read the paper (below). Does the README's own argument in Layer 2 carry the descent, with SymmetricGroupBlocks §1.3 supplying that the prime field splits `𝔖_n`? I believe so from the text, and ask only that the reference line say that the source is for the algebraically closed case and the layer's argument for the rest.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `Φ_R` is an algebra map (Layer 0; Lean `exists_schurAlgebra_equiv_centralizer`) | `d=2,n=1`; `n=0`; `d=0<n`; pinned degree-one law | dual of `x₁₂`: `v₂↦v₁`; `n=0`: entry 1; `d=0`: both sides 0; pin: `(f*g)(x_ij)=Σ f(x_ik)g(x_kj)` | true; transposed order is an anti-map | none |
| Check, `𝔽₂`, `d=n=2` | monomials; `GL₂(𝔽₂)≅S₃` on `V⊗V=P(1)⊕V` | 10 monomials; image `2+4=6`; commutant `2+1=3`; reverse commutant 2 | true | none |
| Reverse commutant, `d ≥ n`, commutative ring | `w=(1,…,n)`; zero ring; `n=0` | `ξ·v_w=v_J`; projector onto `v_w·RS_n`; coefficients read off distinct words | true | Lean lacks it (R03) |
| Faithful iff `d ≥ n` for `R ≠ 0` | `d=1,n=2` over `ℤ` | `1−(12)` acts by 0 | true; pinned iff needs `Nontrivial R` | none |
| Layer 1 Check (seeded sample) | `n=3`, `π=(12)`, `v₁₃₂` | `w∘(23)=132`; `(12)(23)`: `1→2,2→3,3→1`, word `231`; place action gives `312` | true | none |
| Corner isomorphism `kS_n ≅ eSe` | `π` on `v_wσ` | `v_w(πσ)`: letters permuted, places fixed | true | none |
| Induced-module convention (Layer 2) | `d=1`, `λ=(1)`; general `b`, `b⁻` | `F(g)=g⁻¹`, `a·F=aF`: weight `+1`; `p(yb)=λ(b)p(y)`; `F_p(gb⁻)=λ(b⁻)⁻¹F_p(g)` | agrees with ReductiveGroups §10B | none |
| `F(∇(λ))≅S^λ`, `F(Δ(λ))≅S_λ` | `n=p=3`, `λ=(2,1)` | sum-zero plane: socle trivial, head sign; `(12)` has matrix `[[−1,1],[0,1]]`, eigenlines differ | true; holds in every characteristic | C01 |
| `F(L(λ))≅D_λ` or 0 | `p=3,n=3`; `L(p)` | `D_(2,1)=D^(3)`; `D_(1³)=sgn`; `(3)` not restricted: `3−0=3` | true | none |
| `[∇(λ):L(μ)]=[S^λ:D_μ]=[S^{λ′}:D^{μ′}]` | `p=3,n=5`, `λ=(4,1)`, `μ=(3,2)` | `S^(4,1)=D^(4,1)`; `D_(3,2)=D^(2,2,1)⊗sgn=D^(4,1)`; `S^(2,1,1,1)=D^(2,2,1)`; four mixed forms 0 | true | none |
| Dominance of the labels | bound `[S^λ:D_ν]≠0 ⇒ ν⊴λ` | from `D_ν=D^{ν′}⊗sgn`, `S^λ⊗sgn≅(S^{λ′})*`: `ν′⊵λ′` | agrees with SymmetricGroupBlocks §1.5 | none |
| `d(t)` and `y_st` conventions | `λ=(3,1)`, `t′=14/2/3` | `d(t′)`: `4→2,2→3,3→4`, `=(234)`; `d⁻¹(12)d=(14)`; pairing 1; inverse gives `(13)`, pairing `1−1=0` | agrees with TypeAHeckeAlgebras §1.2 (`relabelPerm t t^λ`) | none |
| Murphy pairing lemma | shape `(3,2)`, `u=123/45`, `s=135/24` | rows of `s` ∩ columns of `u`: trivial, value 1; rows of `u` ∩ columns of `s`: `{1,(12)}`, value 0 | true, direction as in Doty Lemma 10 | none |
| Härterich's lemma | `ℤ`, `d=1,n=2`; general ring | kernel `=ℤ(1−(12))=ℤy_(2)`; `ℓ(λ)>d` would give `y_(1,1)=1`; minimal-pair coefficient `±b≠0` in any ring | true over commutative rings | none |
| Rank of the place image | `d=2`, `n=3,4` | `1+4=5`; `1+9+4=14` | true | none |
| Check, `GL₂(𝔽₂)` on `T`, `n=3` | `V^{⊗3}=3V⊕P(1)` | `9+2=11` | true | none |
| Reverse commutant, `d<n` (Lean `centralizer_centralizer_range_permTensorActionAlgHom`) | `d=0<n`; `n=0`; field vs ring | `End(0)=0`, both sides equal; `n=0`: both `k`; holds over rings (Benson–Doty 4.6(a) and the Ext argument) | true as stated; narrower than known | R02 |
| Padding probe | `simp`, `rfl` on both statements | neither closes; goals remain as stated | not padding | none |
| Supplier use of the `ℚ` lemmas | pinned hypotheses | `[Field k] [Infinite k]`, and `NeZero (d ! : k)` with `d` the degree there | as the README says | none |

- Source locators checked against the text: 11 (Benson–Doty §3 (2), (3), Remarks 4.6(a), (c); Doty Lemmas 9, 10, Proposition 11, Corollary 12, Lemma 13, Propositions 14, 15).
- Library declarations opened at the pin: 16, all present with the hypotheses the README gives (among them `TauCeti.SchurAlgebra`, `SchurAlgebra.basis`, `SchurAlgebra.equivMatrix` in `TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`; `TauCeti.permTensorActionAlgHom_injective_of_le`, `_injective_iff` in `TauCeti/RepresentationTheory/Symmetric/TensorAction/Faithful.lean`; `IsIdempotentElem.cornerFunctor`; `TauCeti.ExactK0.map`).
- Cross-roadmap citations resolved: 14 sections in 7 roadmaps (ReductiveGroups §§1.1, 10B, 10D; IntegralRepresentationsOfGeneralLinearGroups §§1.1, 1.2(c),(d); SymmetricGroupBlocks §§1.1–1.5 at 7abd935; TypeAHeckeAlgebras §§1.1, 1.2; LanglandsParameterStacks §4.1; GrothendieckEulerForms §§2.2, 4.1; StratifiedAlgebras §S8.2 at 489f689). One does not say what is claimed of it (R01); one name is abbreviated (C02).
- Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; `#check`-level comparison of the two elaborated types with the README shows no lost binder.
- Automatic checks: the text scanners' hits are all real and all of form (N01, N02, N03); the targeted build passed.
- Downstream use: `S_R(d,n) ≅ End_{RS_n}(T)` with its matrix, 5 clauses: Schur algebra → `TauCeti.SchurAlgebra`; `T` → Mathlib `PiTensorProduct`; place action → `TauCeti.permTensorActionAlgHom`; centralizer → Mathlib `Subalgebra.centralizer`; matrix → `SchurAlgebra.basis`, `TauCeti.tensorPowerBasis`. In Lean.
- Downstream use: `[∇(λ):L(μ)] = [S^λ:D_μ]` for restricted `μ`, 6 clauses: `∇(λ)`, `L(μ)` → ReductiveGroups §10B; polynomial modules as `S_k(d,n)`-modules → ReductiveGroups §10D and Layer 0; `F` → Layer 1 and `IsIdempotentElem.cornerFunctor`; `∇(λ) ≅ P_k(λ)` → Layer 2 and IntegralRepresentationsOfGeneralLinearGroups §1.2; `S^λ`, `D_μ` → SymmetricGroupBlocks §§1.1, 1.5; multiplicity → `TauCeti.jordanHolderMultiplicity`. Not statable at the pins (C03).

Overlap check: read SymmetricGroupBlocks, SchurWeyl, TypeAHeckeAlgebras, and StratifiedAlgebras; the Schur-functor images and comparison of decomposition numbers: owner ModularSchurWeyl (SymmetricGroupBlocks hands them over in its scope); Murphy's basis: owner TypeAHeckeAlgebras, cited; characteristic-zero Schur–Weyl: owner SchurWeyl, its pinned lemmas cited; the Schur-algebra/centralizer comparison: two owners, ModularSchurWeyl and StratifiedAlgebras (R01).

Source independence: 7 passages compared with 2 sources (Benson–Doty §3 and Remark 4.6(c); Doty Lemma 9, Lemma 10, Proposition 11, Lemma 13–Proposition 15, and (3.2)), none shared beyond formulas and standard names; largest share Doty, 6 of 16 locators; contents compared with Doty (§1 introduction, §2, §3): only Layer 3 corresponds to a section (§3), Layers 0–2 to none: independent. Green, Murphy, Härterich, Akin–Buchsbaum–Weyman and Kleshchev–Nakano could not be read.

Research link: Layers 0 and 3 are the Schur–Weyl duality of Benson–Doty (2009) and Doty (2009) with Härterich's lemma (1999); Layers 1–2 are Green's Schur functor and the comparison Kleshchev–Nakano (2001) use for cohomology of general linear and symmetric groups. Rests on the README's references and the two texts read.

## Not verifiable

- Green, *Polynomial Representations of GLₙ*, Theorem (2.6c) and §6: paywalled; corroborated only through Benson–Doty §3, which cites (2.6c) for the comparison.
- Murphy (1995), Lemma 4.16: paywalled; corroborated through Doty's Lemma 10, which cites it with the same statement.
- Härterich (1999), Lemma 3: paywalled; corroborated through Doty's Proposition 11.
- Akin–Buchsbaum–Weyman (1982): paywalled; the README gives no locator.
- Kleshchev–Nakano (2001), §§1.2 and 2.1: the publisher's page is on a host the sources service does not classify; not read.
- The "Scope agreement" comment linked from the scope section and the description: not read; the review compares the two READMEs at their heads.

## Source issues

- **Misprint** in Doty, *Schur–Weyl duality in positive characteristic* (arXiv:math/0610591v3) at (3.2), p. 9: the source says strict dominance of tableaux means strict dominance of the truncated shapes for each `s ≤ r`, impossible at `s = 1`; it should be `S ⊵ T` with `S ≠ T`; affects nothing.
- **Gap** in Benson–Doty, *Schur–Weyl duality over finite fields* (arXiv:0805.1235v2) at Remark 4.6(a), p. 10: the source says surjectivity of `kS_r → End_{U_k}(V^{⊗r})` for every commutative ring follows from the integral case by right exactness; it should also show that the integral commutant surjects onto the commutant over `k` after base change; affects nothing.

## For the human reviewers

- Not tested: Green, Murphy (1995), Härterich (1999) and Akin–Buchsbaum–Weyman are paywalled and Kleshchev–Nakano's host is unclassified; their locators were checked only through Benson–Doty and Doty, which were read.
- Scope: Layer 3's proof route has the same sequence of steps as Doty §3 (Lemma 9 to Proposition 15), in the README's own words and extended from integral domains and infinite fields to commutative rings and all fields.
- Scope: ownership of the Schur-algebra/centralizer comparison between this pull request and #3393 rests on a linked comment the review did not read; the two READMEs at their heads disagree (R01).
