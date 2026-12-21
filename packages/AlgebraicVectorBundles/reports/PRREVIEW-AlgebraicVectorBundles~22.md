# Review of AlgebraicVectorBundles (pull request #6894 at 73174ec)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 229 changed lines since `ef656da`. The added affine tensor comparisons, their sources and library inputs, the repaired supplier contracts, fingerprints and Lean signatures were checked; the previous blocking finding is repaired. One finding remains: Layer 5's headline can be stated at the pins, but the acceptance test omits it on the mistaken ground that monoidal structures are data. There is one small locator correction, no format notes, and no question requiring a human decision.

## R01 (P2) — The affine monoidal headline is statable at the pins and is absent from Suggested.lean

The acceptance test has no statement testing the new layer. In `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean`, lines 56–59, the reason given is “monoidal structures and natural isomorphisms are data.” Existence of such data with specified comparisons is a proposition: neither a new carrier nor a sorry'd definition is needed. The following probe elaborates at the pins with only its `sorry` warning, including the comparison maps required by README §5.1 item 1:

```lean
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Affine
import TauCeti.AlgebraicGeometry.Modules.Tilde.Monoidal
open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry
open Functor.LaxMonoidal
universe u
example (A : CommRingCat.{u}) :
    ∃ h : (AlgebraicGeometry.tildeEquiv (R := A)).functor.Monoidal,
      letI := h
      (∀ M N, (μ (AlgebraicGeometry.tildeEquiv (R := A)).functor M N).hom =
        μ (tilde.functor A) M N) ∧
      (ε (AlgebraicGeometry.tildeEquiv (R := A)).functor).hom = ε (tilde.functor A) := by
  sorry
```

This is the monoidal part of the promised headline, not a proposed replacement for its symmetry and coherence clauses. State the Layer 5 headline as existence of the native structures with the specified maps and compatibilities, and revise the docstring accordingly. In particular, retain the symmetry and inverse-equivalence requirements of §5.1 when completing the signature. The existing relative-Spec headline already uses `Nonempty` to state existence of adjunction data in precisely this way (line 212).

## C01 — Two Stacks tags identify sections rather than the lemmas named beside them

The Check in §5.1 of `TauCetiRoadmap/AlgebraicVectorBundles/README.md`, lines 798–799, pairs Lemma 30.8.1 with Tag 01XS and Lemma 27.10.2 with Tag 01MM. The numbered lemmas support the computations, but their tags are 01XT and 01MS, respectively; 01XS and 01MM identify the containing sections. Use the lemma tags beside the lemma numbers, or explicitly label the existing tags as section links. The references list may continue citing the sections.

## Verified sound

Previous review dispositions:

- R01 repaired: §5.2 item 1 says “Tau Ceti's `Scheme.Modules.shortExact_map_tensorLeft` already proves” the exactness, adds it to the inputs and removes the duplicate Lean target. The pinned theorem is in `TauCeti/AlgebraicGeometry/VectorBundle/Dual/Basic.lean:208`.
- C01 repaired: §5.2 item 5 names “`FiniteLocallyFreeSheaf.exactPairingObjDual`”; its evaluation has source `dual E ⊗ E`.
- C02 repaired: §5.2 says “need not be abelian”; its Check now expressly concludes this on `Spec k[t]`.
- N01 repaired: the unused dualizability criterion is absent from §5.2's Needs paragraph.
- The previous question is resolved: §5.1 says “need not be an equivalence or strong monoidal” and gives the `ℙ¹` counterexample.

The review covers the change, not a fresh certification of Layers 1–4. The seeded targets in those layers retain their statements; §1.3's added contracts were checked against its existing coordinate formulas. The following rows include context computations for the unchanged headlines as well as every item of the new layer.

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| §1.1 stalk pullback | origin in affine line, structure sheaf | `k ⊗ k[t]_(t) = k` | pulled-back stalk `k` | agree; unchanged |
| §1.2 tensor pullback | `ℤ → 𝔽₂`, `M=N=ℤ/4` | `𝔽₂ ⊗ (ℤ/4 ⊗ ℤ/4)=𝔽₂` | `𝔽₂ ⊗_𝔽₂ 𝔽₂=𝔽₂` | agree; unchanged |
| §1.3 free coordinates and tensor unit | `t=2g` over `ℤ/4` | coefficient of `t⊗t` is `4=0` | product of coefficients `2·2=0` | contracts preserve intended map |
| §1.3 pullback coordinates | `ℤ → 𝔽₂`, `2g` and `g` | coordinates reduce to `0,1` | pulled-back coordinates `0,1` | agree |
| §2.1 flat exactness | localization `ℤ → ℚ`, multiplication by 2 | kernel `0`, cokernel `0` after localization | multiplication by 2 on `ℚ` invertible | agree; unchanged |
| §2.2 internal Hom | `M=ℤ/2,N=ℤ`, nonflat reduction to `𝔽₂` | `𝔽₂⊗Hom(ℤ/2,ℤ)=0` | `Hom(𝔽₂,𝔽₂)=𝔽₂` | flatness necessary; unchanged |
| §3.1 powers | `M=k²`, `n=0,1,2` | symmetric ranks `1,2,3` | exterior ranks `1,2,1` | preserved by field extension; unchanged |
| §3.2 determinant extension | `0→k→k²→k→0` | `e₁⊗e₂` maps to `e₁∧e₂` | reversed order `e₂∧e₁=−e₁∧e₂` | sign `−1`; unchanged |
| §3.3 graded determinant | two rank-one modules | graded symmetry `(-1)^(1·1)=−1` | determinant of swap matrix `−1` | agree; unchanged |
| §4.1 recognition | `α₂` over `𝔽₂` | `Sym(A₁)=𝔽₂[t]`, `t²≠0` | coordinate algebra `𝔽₂[t]/t²` | excluded; unchanged |
| §4.2 adjunction and unit | `ℙ¹_k → Spec k` | global function algebra `k` | affinization `Spec k`, not `ℙ¹_k` | unit not invertible; unchanged |
| §5.1 category and unit | zero ring; `A=k` | zero category; unit module `k` | empty scheme modules; unit sheaf `𝒪` | agree |
| §5.1 item 1 | `M=A²,N=A³` | tensor rank `6`, unit rank `1` | associated tensor rank `6`, unit rank `1` | agree; signature missing R01 |
| §5.1 item 2 | `X=Spec ℤ`, pure sections `2,3` | global tensor comparison sends `2⊗3` to `6` | sectionwise product `6` | agree |
| §5.1 item 3 | `A=ℤ,f=2`, `1/2` and `3/4` | tensor localization coordinate `3/8` | `(1·3)/(2·4)=3/8` | agree |
| §5.1 item 3, degenerate open | `f=0` | localization zero module | sections on empty open zero | agree |
| §5.1 item 4 | `ℤ→𝔽₂`, `M=N=ℤ/4` | pullback tensor `𝔽₂` | scalar-extension tensor `𝔽₂` | agree without flatness |
| §5.1 Checks, infinite rank | `M=k^(ℕ)` | sections have countable basis | module has countable basis | no finite-dimensional restriction |
| §5.1 Checks, exactness | `2:ℤ→ℤ`, tensor `ℤ/2` | injective before tensor | zero map on nonzero `ℤ/2` | failure of exactness as stated |
| §5.1 Checks, simple unit | ideal `(t)⊂k[t]` | nonzero element `t` | quotient `k≠0` | proper nonzero subobject |
| §5.1 Checks, projective line | `𝒪(1),𝒪(−1)` | `k²⊗0=0` | `Γ(𝒪)=k` | comparison `0→k`; C01 |
| §5.2 coherent category | `A=ℤ`, cokernel of 2 | module cokernel `ℤ/2` finitely presented | coherent sheaf `(ℤ/2)~` | agrees under Noetherian hypothesis |
| §5.2 item 1 | `E=𝒪²`, sequence of modules | two copies of each kernel and cokernel | tensor by free rank two | exact; cited pin |
| §5.2 item 2 | two rank-one objects | inclusion sends tensor map to identity | unit comparison identity | agree |
| §5.2 item 3 | `A=ℤ`, `M=ℤ/2,N=ℤ/3` | `M⊗N=0` | associated tensor sheaf zero | agrees; finiteness hypotheses retained |
| §5.2 item 4 | projective `P=A²` | both routes give `(A²)~` | component is identity of `(A²)~` | agrees, inverses likewise |
| §5.2 item 5 | `P=ℤ²`, functional `(2,3)`, vector `(5,7)` | module evaluation `10+21=31` | sheaf-dual evaluation `31` | correct order |
| §5.2 item 5, zero rank | `P=0` | evaluation `0→A` zero | evaluation of zero sheaf zero | agrees |
| §5.2 Checks, abelian failure | multiplication by `t` in projectives over `k[t]` | mono and epi by torsion-freeness | inverse would require `1/t∈k[t]` | nonisomorphism as claimed |
| §5.2 Checks, varying rank | `Spec(k×k)`, module `k×k²` | ranks `(1,2)` | dual ranks `(1,2)` | locally constant, not constant |

No new or changed Needs clause cites another roadmap: §5.2 cites §5.1, and all other new inputs are pinned declarations. The repaired §1.3 contracts likewise add library inputs only.

Downstream use: affine tensor equivalence, 4 clauses: carriers → `tildeEquiv`; canonical comparisons → `tildeMonoidal` and §5.1.1; arbitrary affine schemes → `affineEquiv` and §5.1.2; scalar extension → `tildeEquivFunctorCompPullbackIso` and §5.1.4. The missing Lean acceptance statement is R01.

Downstream use: finite-projective dual comparison, 3 clauses: finite projective equivalence → `finiteProjectiveEquiv`; dual isomorphism → `finiteProjectiveEquivDualIso`; equality with evaluation → §5.2.5 using `exactPairingObjDual`.

- Sources: six numbered locators read in the changed material: EGNO Example 2.3.13, p. 29; Stacks Lemmas 26.7.2, 26.7.5, 30.8.1, 27.10.2 and §30.9 (including Lemmas 30.9.1–2). No new mathematical scope beyond textbook comparisons and requested repairs; no cited author matches jcguu95.
- Pinned library witnesses: `TauCeti/AlgebraicGeometry/Modules/Tilde/Monoidal.lean:171`, `Modules/Quasicoherent/Affine.lean:42`, `VectorBundle/Affine/Monoidal.lean:49`, `VectorBundle/Affine/Dual.lean:54` and `:86`, `VectorBundle/Dual/Basic.lean:208`, `FinitelyPresentedSheaf/Affine.lean:70`; free-basis and tensor-unit inputs opened in `TauCeti/Algebra/Category/ModuleCat/Sheaf/Free/Basic.lean:76` and `:249`, and `Invertible/TensorProduct/Basic.lean:56`.
- Record and fingerprints: all four existing layers and ten numbered sections retained; executable Lean source unchanged against the merge base. Fourteen editorial entries leave requirements unchanged; the colliding parsed key 5.1 is strengthened, with its old supplier paragraph retained. No outside change except the designated fingerprint record; `core = true` present.
- Automatic checks: targeted build and supplier-gap check have no reported failure. Independent dependency output: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: the original module passes `lake env lean` with seven sorry warnings only. A fresh `#check @name` pass covers all 14 actual declarations; no needed binder disappears. No theorem was added or changed, so no new theorem requires a padding probe; the existential headline probe passes independently.
- Pull request description: accurately describes a Layer 5 addition retaining the original ten sections and executable Lean source, the exactness repair, pairing direction and revised negative controls; no removed supplier or headline is concealed.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints and AdicSpacesPartIII on main. SchemeAndStackFoundations owns descent, Proj and Chern classes; FunctorOfPoints owns the affine-functor formulation and its LRS comparison; AdicSpacesPartIII owns formal/analytic comparisons. The present layer owns the ordinary affine sheaf tensor comparison, using the existing library equivalence. Searches of open-roadmap text found derived tensor comparisons rather than another owner of this target; the ownership paragraphs of SchemeAndStackFoundations #7182, #2450, #5447, #6898 and #4629 likewise assign module sheaves, tensor and duals to this roadmap and Tau Ceti. Their differing additions concern descent and flattening, not this affine tensor comparison.

Source independence: changed passages only; 10 passages compared with EGNO, three Stacks chapters and the pinned declaration text, with no copied explanatory passage found. Largest share in the References list: Stacks, 24 tags of 26 locators. The added layer combines Stacks Schemes §26.7 with Cohomology §30.9 and tensor-functor compatibility; it does not follow a run of Stacks sections or EGNO chapters. Existing layer order is unchanged.

Research link: the added layer implements the scheme-theoretic monoidal examples in Etingof–Gelaki–Nikshych–Ostrik (2015), Example 2.3.13. The existing determinant comparison supports the Grothendieck-group determinant named in the README's downstream consumers. This connection rests on the README and the cited textbook example.

Scope: mainstream mathematics — algebraic geometry; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, Example 2.3.13 (publisher/year verified in the authorized final version and [AMS review](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/)). Stacks supplies the affine comparisons. These are textbook targets adjoining native library APIs, not the contributor's personal mathematics.

## Not verifiable

- Hartshorne II, Exercise 5.16 remains uncertified, as previously settled; it concerns unchanged material, not the added layer.

Automatic checks set aside as false positives: the identifier check treats `FiniteLocallyFreeSheaf.finiteProjectiveEquivDualIso_naturality` as a proposed local declaration; it is an existing Tau Ceti theorem in `TauCeti/AlgebraicGeometry/VectorBundle/Affine/Dual.lean:86`.

## Source issues

- none

## For the human reviewers

- none
