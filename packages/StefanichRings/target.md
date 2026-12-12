Verdict: design
Name: StefanichRings
Base: none
Owner: none

## Scope

StefanichRings is the second Part of the planned family PresentableHigherCategories, after PresentableNCategories
(open pull request #5451, board package `packages/PresentableNCategories/`). It owns Stefanich rings as the
algebraic objects of Scholze–Stefanich's theory: the ∞-category `StRing`, the notation of Gestalten
(`Gest = StRingᵒᵖ`, `Gest(A)`, `O(X)_n = A_n`), maps and relative algebras, and the five classes of maps (n-affine,
n-prim, n-proper, n-suave, n-étale), with their stability, cancellation and ambidexterity. It also owns the levels of
affineness, including 1-affineness, and two bridges: to the two-level notions of AnalyticStacks §7.3, and to
descendability in EnhancedDerivedSheaves §E5:descent. The roadmap is statement-level: it states definitions and the
notes' numbered results with locators and plans no proof routes. The board creates `TauCetiRoadmap/StefanichRings/`.
Moving it into `PresentableHigherCategories/` and writing the family index are a separate step.

It is general higher algebra on quasicategories, with EnhancedDerivedSheaves' conventions and PresentableNCategories'
`Pr^L_κ`, `nPr` and homotopy bicategories. Geometry enters only through Gestalten presented as colimits of affine
Gestalten. By the levelwise-limit law (T3) their Stefanich rings are levelwise limits, so no descent theorem is
needed to define them.

### The cardinal

Fix a regular cardinal κ as in PresentableNCategories (Conventions, "The cardinal"). Every result that the notes
prove using countable presentation is stated for uncountable κ: Propositions 6.2, 6.6, 6.10, 6.13, 6.14, and
everything that cites them. "κ-presented", "κ-small" and "κ-compact" replace the notes' "countably presented",
"countable" and "ℵ₁-compact" (Gest, paragraph after Theorem 7.1, p. 60). A κ-presented A-algebra is a κ-compact
object of `StRing_{A/}`. The notes' κ = ℵ₁ is one instance.

The design marks the statements that hold for every regular κ. Candidates are the definitions, the levelwise limits
and shifting (Gest Proposition 6.4 rests only on `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}`, PresentableNCategories §5.1).
Shifting is not compatible with change of κ (Gest p. 49). No universe is enlarged.

### Corrections to the filed statement (binding on the design)

1. **`StRing` and its sequence description are PresentableNCategories §5.3.** That section proves that the tower
   `CAlg(Ani) → CAlg(1Pr) → ⋯` has a colimit in `Pr^L_κ` for every regular κ. It identifies the colimit with the
   limit along `End(1)` and with the sequences `(A_0, A_1, …)`, `A_n ≅ End_{A_{n+1}}(1)`. It proves that each
   `CAlg(nPr)` embeds fully faithfully, left adjoint to `A ↦ A_n`; the case n = 1 is Gest Remark 3.14. It also
   carries the Checks on the image of the initial object and on the terminal sequence `(∗, 0, 0, …)`. That
   section says the roadmap owning Stefanich rings "owns its name and further theory".

   So this roadmap defines `StRing` as that colimit, citing PresentableNCategories §5.3 for existence and for the
   limit and sequence descriptions, and does not restate them. Export (a) here is the name, `Gest`, `Gest(A)`,
   `O(X)_n`, `StRing_{A/}` and κ-presented algebras. The "definition intrinsic, presentation a theorem" principle
   is met there. The filed (a) and the parts of (c) for the initial ring, `Gest(C)` and the terminal ring are
   restated here only as laws citing §5.3. The laws of RationalAnalyticPrismatization §0.1 that concern
   `Pr^L_κ`, Gabriel–Ulmer duality, the tower and Gest Example 3.12 belong to PresentableNCategories (§§0.2, 1.2,
   2.1–2.2, 4.2, 5.1–5.3), as do its first three Checks (§§0.2, 4.1, 4.2).

2. **Descendability (filed export (h)) is a bridge, not a new notion.** The notes use descendability only in Mathew's
   sense (Mat16 Definition 3.18), for the commutative algebra `f_{0,*}(1)` of a *stable* `O(X)_1`. This happens in
   Gest Corollaries 8.15 and 8.16 (Appendix to Lecture VIII, p. 75), the proof of Proposition 8.4 (p. 70) and
   Lectures IX–XIII. Corollaries 8.15–8.16 are surjectivity criteria, so they concern effective epimorphisms, which
   belong to Gestalten. The notes never use descendability for a non-stable `A_n`, so nothing non-stable is
   defined (the filed trap is honoured by omission). T9 below is the bridge.

3. **1-affineness (filed export (i)) is the notes' notion, not the paper's.** Stefanich's *Tannaka duality and
   1-affineness* (Ste23) does not work with Stefanich rings or `Pr^L_κ`. Its affineness theorems are about
   quasicoherent sheaves of categories in different 2-categories:
   - complete Grothendieck prestable categories (`Groth_comp`), for quasi-compact geometric stacks with
     quasi-affine diagonal (Ste23 Theorem 3.3.2 and Corollary 3.3.5, pp. 37–38; Theorem 1.0.5);
   - Grothendieck abelian categories (`Groth_1`), with affine diagonal (Ste23 Theorem 5.4.2 and Corollary 5.4.4,
     p. 59; Theorem 1.0.4).

   They are not statements about Stefanich rings, and stating them would need Grothendieck prestable categories,
   completed tensor products and almost rigid algebras (Ste23 §2), which are not this roadmap's objects.
   Gaitsgory's 1-affineness (Gai15 Definition 1.3.7, p. 13; Theorems 2.1.1, 2.2.2, 2.2.6, p. 15) is likewise
   stated for DG categories and only at the 2-categorical level. Gest Warning 6.8 (p. 51) says exactly this.

   So export (i) is the notes' notion: n-affine at n = 1 (Gest Definition 6.5), which asks the module-category
   identification at every level m ≥ 1 (Warning 6.8). It includes the results the notes prove about lowering the
   level of affineness and the notes' examples (T7). Ste23 and Gai15 are recorded as compare-only, with the
   difference of setting stated; they are not targets. Ste23's Tannaka duality (Theorem 1.0.3, Gest Theorem 1.9)
   stays out of scope, as filed.

4. **Additions from the notes, owned here.**
   - Gest Lemma 6.15 (p. 55): lowering the level of affineness along a section.
   - Gest Proposition 8.1(1) (p. 67): `f` (n+1)-affine and `Δf` n-prim give `Δf` n-affine; it follows from Lemma
     6.15 and Proposition 6.6.
   - Gest Proposition 7.5 (p. 62): n-suave A-algebras are stable under κ-small limits, the formation of
     `(B/A)^!_m` turns them into colimits, and base change commutes with them. The notes call it the suave analogue
     of Proposition 6.10(ii) (p. 56), and it concerns classes of maps of Stefanich rings, not étale slices.
   - The Stefanich-ring instance of Gest Lemma 6.3. PresentableNCategories §6.2 states the general form and leaves
     the instance here.
   - Gest Warning 6.8.
   - The functoriality the filer asks for: base change `g^* : StRing_{A/} → StRing_{C/}` and the naturality of
     `(B/A)_n`.
5. **Moved to Gestalten (boundaries; no target here rests on them).**
   - Gest Proposition 8.1(2): its proof needs the surjectivity of the truncation `Y → Gest_X((O(Y)/O(X))_{n+1})`
     (Gest Corollary 8.14, p. 74). That corollary assumes f eventually suave, a hypothesis Proposition 8.1 does not
     print and which Lecture VIII's convention of working in n-étale slices (p. 66) supplies; the Gestalten design
     must restore it.
   - The projective-line clause of the first sentence of RationalAnalyticPrismatization's Layer 0 Examples, and its
     §0.4 projective-line Check (Gest §8.8, p. 68). They use locality on the target (Gest Proposition 7.9) and
     colimits of étale Gestalten (Gest Corollary 7.8). The rest of that sentence is taken over.
   - The Stefanich rings of fpqc stacks (Gest Lectures IV–V: Theorem 4.8, Theorem 5.2, Corollaries 5.3–5.5,
     Remark 6.17). They are a geometric source of Gestalten built by fpqc descent, like transmutation (Lecture IX).
     They are also where descent of `Mod_{D(A)}(1Pr)` along covers is proved: Theorem 4.8 at n = 1, in `Pr^L_κ`.
     PresentableNCategories' target named them for "StefanichRings and Gestalten". This triage assigns them to
     Gestalten, so this Part stays algebraic.
   - The general lemmas on adjoints and (co)limits in objects of `2Pr` (Gest Lemmas 6.11, 7.6, 8.13) are proof
     inputs, not targets. If a later proof needs them, their home is PresentableNCategories Layer 7.
6. **Checks the notes assert without proof.**
   - "`⋃_n Aⁿ` is not n-affine for any n" (RationalAnalyticPrismatization §0.2) is announced in Gest Remark 5.6
     (p. 46) as something "we will later see" and is not proved later in the notes. The design either justifies it
     or replaces it by Gest §8.5 (pp. 66–67), which proves that `⊔_n B^{n+1}(ℤ/2)` over `Gest(D(ℚ))` is not
     n-affine for any n.
   - The de Rham Check (paragraph after Proposition 6.10, p. 53) and the 1-affineness of `∗ → B²G_m` (Warning 6.7)
     are asserted in the notes; the design must justify each Check it keeps.
   - The de Rham stack is defined here, as the filed trap asks: as the Gestalt colimit of the Čech nerve of
     `X → X^dR`, whose terms are the formal completions of `X^{n+1}` along the diagonal (the description in Gest
     §8.10 and Proposition 8.4, pp. 69–70). Each term is a sequential colimit of affine Gestalten, so the Stefanich
     ring is a levelwise limit (T3). It needs no roadmap's de Rham stack. Take `X = A¹` over a field of
     characteristic 0, and note that for X a point every diagonal is an identity.
7. **The bridge to AnalyticStacks §7.3 has an exact source.** Rodríguez Camargo's Remark 2.5.2(2)–(3) (RC26a,
   p. 19) states the compatibility of RC26a Definition 2.5.1 with Gest Definition 6.16 for κ-presented maps of
   1-affine Gestalten over V. It notes that such maps are 1-proper and 2-étale (Gest Propositions 6.10(i),
   6.13(i), 6.21). T8 states the comparison for all six two-level classes, not only 0-prim.

### Coincidences with RationalAnalyticPrismatization (list in Scope and ownership)

RationalAnalyticPrismatization (main) is replaced, not consumed. Its Layer 0 is to cite this roadmap through a
separate change. Every Gest locator below was checked against the notes (sha a993f882…).

| RationalAnalyticPrismatization | Gest | Here | Relation |
| --- | --- | --- | --- |
| Conventions, indexing of `A_n`, `O(X)_n`; "κ-presented" | Definition 6.1 and p. 47; §7.4, p. 65; p. 60 | (a) | same; κ from PresentableNCategories |
| §0.1, `StRing` (colimit, limit, sequences) | Definitions 3.13, 6.1, pp. 28, 47 | (a), citing PresentableNCategories §5.3 | same; existence and sequences are §5.3 |
| §0.1, Gestalten, `Gest(A)`, `O(X)_n` | Definition 1.26, p. 14 | (a) | same |
| §0.1, maps, `f^*_{n−1}`, `f_{n−1,*}`, `(B/A)_n` | paragraph after Definition 6.1, p. 47 | (b) | same |
| §0.1, Proposition 6.2 | Proposition 6.2, pp. 47–48 | (b) | same |
| §0.1 laws: initial ring, `Gest(C)` | p. 47; Remark 3.14, p. 28 | (c) | same; sequences from PresentableNCategories §5.3 |
| §0.1 law: levelwise limits | §6.2, p. 50; proofs of Propositions 7.5, 7.9 | (c) | same |
| §0.1 law: shifting | Proposition 6.4, p. 49 | (c) | same |
| §0.1 Check: terminal ring | §8.2, p. 66 | (c) | same; `(∗, 0, 0, …)` is a PresentableNCategories §5.3 Check |
| §0.2 (definition, Proposition 6.6, laws, four Checks) | Definition 6.5, Proposition 6.6, Warning 6.7, §8.2, pp. 50–51, 66 | (d) | same; `⋃ Aⁿ` Check to be justified or replaced (correction 6) |
| §0.3 (definitions, Propositions 6.10, 6.13, 6.14, `f_*`, Checks) | pp. 52–55 | (e) | same; de Rham Check defined here (correction 6) |
| §0.4, n-suave, n-étale, Propositions 6.18, 6.20, 6.21, Lemma 6.22 | pp. 56–59 | (f) | same; the criterion itself is PresentableNCategories §8.2 |
| §0.4 Checks: identity, affine line, empty Gestalt | §§8.1, 8.6, 8.2, pp. 66–67 | (f) | same |
| §0.4 Check: comparison with AnalyticStacks §7.3 | RC26a Remark 2.5.2 | (g) | extended to the six two-level classes |
| Layer 0 Examples, first sentence | §§8.2, 8.6 | (f) | same, without the projective-line clause (correction 5) |

Not taken over (Gestalten): the rest of §0.4 (effective epimorphisms, images, locality, the projective-line Check) and
all of §0.5 (transmutation).

### Boundaries (named in Scope and ownership; no target rests on them)

- Gestalten (planned Part G3; not on main, in an open pull request or on the board):
  - effective epimorphisms, surjectivity and images (Gest Propositions 8.6–8.11, Lemma 8.13, Corollaries 8.14–8.16);
  - locality on the target (Proposition 7.9);
  - the étale slices as countable topoi (Theorems 7.1, 7.7, Corollary 7.8);
  - Proposition 8.1(2);
  - the Stefanich rings of fpqc stacks (Lectures IV–V);
  - transmutation of six-functor formalisms, six functors on Gestalten, Cartier duality (Lectures IX–XIII);
  - the projective line (§8.8).
- The (∞, n)-categorical meaning of adjoints in `A_{m+1}` beyond PresentableNCategories Layer 7: EnrichedCategoryTheory
  and HigherCategories (not on main).
- The suave/prim calculus of six-functor formalisms and kernels: AnalyticStacks §§0.7–0.10. Its (∞, 2)-categorical
  form: SixFunctorFormalisms (not on main).
- Tannaka duality (Ste23 Theorem 1.0.3, Gest Theorem 1.9), and the affineness theorems for sheaves of Grothendieck
  prestable or abelian categories (Ste23 Theorems 1.0.4–1.0.5, 3.3.2, 5.4.2). No roadmap owns them. Grothendieck
  prestable ∞-categories are planned only in #2270 (InfinityCategoryTheory/PrestableInfinityCategories, open and
  contested).

## Final targets

Notation: A is a Stefanich ring, `A_n ∈ CAlg(nPr)`, f : A → B a map. "Has a right (left) adjoint in `A_{m+1}`" means
a κ-good adjoint in PresentableNCategories' `h₂^κ(A_{m+1})` (§§7.1, 7.3–7.4), never an adjoint in the underlying
∞-category. For m = 0 this is a colimit-preserving, κ-good, `A_m`-linear adjoint (§7.4). The indices are exactly
those of RationalAnalyticPrismatization §0.1: `f^*_{n−1} : A_n → B_n`, `(B/A)_n = f_{n,*}(1) ∈ CAlg(A_{n+1})`.

**T1 (a) Stefanich rings and Gestalten.**
- Define `StRing` as the colimit of `CAlg(Ani) → CAlg(1Pr) → ⋯` in `Pr^L_κ` (PresentableNCategories §5.3; Gest
  Definitions 3.13 and 6.1, pp. 28, 47). The limit and sequence descriptions are cited from §5.3. `A_0` is only a
  commutative monoid in anima (Gest footnote 17, p. 47).
- `Gest := StRingᵒᵖ`, `Gest(A)`, and `O(X)_n := A_n` for `X = Gest(A)` (Gest Definition 1.26, p. 14; §7.4, p. 65).
- `StRing_{A/}` is κ-compactly generated, and κ-presented A-algebras are its κ-compact objects.
- For n-affine Y over X, `Y = Gest_X((O(Y)/O(X))_n)` (Gest §7.4).
- Check: a Stefanich ring need not be n-affine over its base for any n (correction 6). So `StRing` is not the
  union of the `CAlg(nPr)`, as the PresentableNCategories §1.4 Check shows for `Pr^L_κ`.

**T2 (b) Maps, relative algebras and Stefanich A-algebras.**
- A map is a compatible family `f^*_{n−1} : A_n → B_n` in `CAlg(nPr)`, n ≥ 1. Its right adjoints `f_{n−1,*}` are lax
  symmetric monoidal (GeneralizedCohomology §2.11).
- `(B/A)_n := f_{n,*}(1) ∈ CAlg(A_{n+1})`, n ≥ 0, maps to `B_n` under the forgetful functor
  `CAlg(A_{n+1}) → CAlg(nPr)` (Gest p. 47).
- Gest Proposition 6.2 (pp. 47–48): for n ≥ 1, `CAlg(A_n) → StRing_{A/}` is fully faithful, left adjoint to
  `B ↦ (B/A)_{n−1}`. Through `B ↦ ((B/A)_0, (B/A)_1, …)`, `StRing_{A/}` is the colimit in `1Pr` of
  `CAlg(A_1) → CAlg(A_2) → ⋯`, equivalently the limit along `End(1)`.
- Functoriality: `(B/A)_n` is natural in B and transitive along A → B → C. Base change
  `g^* : StRing_{A/} → StRing_{C/}`, `B ↦ B ⊗_A C`, is the pushout and is left adjoint to restriction. The notes
  describe it by "spectrification" (Gest §6.2, p. 50); state that only as a description of the left adjoint.

**T3 (c) Laws.**
- `(∗, Ani, 1Pr, 2Pr, …)` is initial, and every A receives compatible symmetric monoidal maps `(n−1)Pr → A_n`
  (Gest p. 47; the sequence is PresentableNCategories §5.3).
- `C ∈ CAlg(1Pr)` defines `Gest(C)` fully faithfully (Gest Remark 3.14, p. 28 = PresentableNCategories §5.3, n = 1).
- Small limits of Stefanich rings, and of A-algebras with their relative algebras, are computed levelwise. Dually,
  colimits of Gestalten are computed levelwise on their rings (Gest §6.2, p. 50).
- For every n ≥ 0, `Mod_{A_n}(1Pr) → A_{n+1}` is fully faithful on dualizable objects and on κ-filtered colimits of
  them (Gest Lemma 6.3, p. 49; PresentableNCategories §6.2 with `End_{A_{n+1}}(1) ≅ A_n`).
- Shifting: `StRing ≃ StRing_{(nPr, (n+1)Pr, …)/}` (Gest Proposition 6.4, p. 49).
- The terminal Stefanich ring is the zero ring, whose Gestalt ∅ is initial (Gest §8.2, p. 66).

**T4 (d) n-affine maps.**
- Definition: Gest Definition 6.5 (p. 50), with its module-category reformulation at every level m ≥ n (p. 51).
- Gest Proposition 6.6 (p. 51): stability under all small colimits in `StRing_{A/}`; (i) `Mod_{(B/A)_m}(A_{m+1})
  ≃ B_{m+1}` for m ≥ n; (ii) base change, with `g^*_m(B/A)_m ≅ (B ⊗_A C/C)_m`; (iii) left cancellation. Hence
  stability under composition, base change, diagonals and retracts, and under limits of Gestalten over a fixed base.
- n-affine implies (n+1)-affine.
- Gest Warning 6.7 (p. 51), the map `∗ → B²G_m` over a field, as a Check: the level-n module condition alone does
  not characterize n-affineness.
- Checks: the identity is n-affine with `(A/A)_n = 1`; `Gest(D(S))` over `Gest(D(R))` is 0-affine with relative
  algebra S; the empty Gestalt (Gest §8.2).

**T5 (e) n-prim and n-proper maps.**
- Definitions: Gest Definitions 6.9 (p. 52) and 6.12 (p. 54).
- Gest Proposition 6.10 (pp. 52–53), with "countable" read as "κ-small", and Proposition 6.13 (p. 55), all parts.
  Every n-prim (n-proper) map is (n+1)-prim ((n+1)-proper).
- For 0-prim f, `f^* : O(X)_1 → O(Y)_1` has a colimit-preserving κ-good `O(X)_1`-linear right adjoint `f_*` that
  commutes with base change (Gest p. 52; Proposition 6.10(iii)).
- Rigid commutative algebras of an object M of `CAlg(2Pr)`: R is rigid when 1 → R has a right adjoint in M and
  `R ⊗ R → R` has one in `Mod_{R⊗R}(M)`. Gest Proposition 6.14 (p. 55): a κ-presented 1-affine B is 0-proper iff
  `(B/A)_1` is rigid in `A_2`. Name this apart from EnhancedDerivedSheaves' *IsRigid* (§E5:presentability.4) and
  compare the two in the stable case. Gest compares with Gaitsgory–Rozenblyum's rigidity only in words (p. 55).
- Checks: identities; `G_a = Gest(D(k[x]))` over `Gest(D(k))` is κ-presented and 0-affine, hence 0-proper (Gest §8.6,
  p. 67); the de Rham stack of `A¹` is 0-prim with non-0-prim diagonal (correction 6), so 0-prim is not stable
  under diagonals.

**T6 (f) n-suave and n-étale maps, ambidexterity.**
- Definitions: Gest Definition 6.16 (p. 56), with the commutative coalgebras `(B/A)^!_m = f_{m♯}(1)` of `A_{m+1}`
  dual to `(B/A)_m` (p. 56; coalgebras as algebras in the opposite symmetric monoidal ∞-category, EnhancedDerivedSheaves
  §E5:abstract.2), and Definition 6.19 (p. 58).
- Gest Propositions 6.18 (p. 57), 6.20 (p. 58) and 7.5 (p. 62).
- Gest Lemma 6.22 (p. 59), stated for a map of `CAlg(PrL)` with linear left and right adjoints.
- Gest Proposition 6.21 (p. 58): if f and Δf are n-prim, f is (n+1)-suave; if f and Δf are n-suave, f is
  (n+1)-prim. Hence n-proper ⇒ (n+1)-étale and n-étale ⇒ (n+1)-proper, with `f_{m♯} ≅ f_{m,*}` for m ≥ n+1,
  preserving dualizable objects. This rests on PresentableNCategories §8.2 applied in `h₂^κ(A_{m+2})`, m + 2 ≥ 3.
  It is not the ambidexterity of limits and colimits in `nPr` (PresentableNCategories Conventions).
- Checks: the identity is 0-affine, 0-proper and 0-étale (Gest §8.1, p. 66); `G_a` over `Gest(D(k))` is 0-proper and
  1-étale but not 0-suave, since `M ↦ M ⊗_k k[x]` does not preserve infinite products (Gest §8.6); the empty
  Gestalt is 0-étale (Gest §8.2; Proposition 7.5 for the empty index category, its diagonals being isomorphisms).

**T7 (i) Levels of affineness and 1-affineness.**
- For a Gestalt X over `Gest(A)` presented as a colimit of affine Gestalten, `O(X)_n` is the levelwise limit (T3).
  X is 1-affine over `Gest(A)` iff `Mod_{O(X)_1}(A_2) → O(X)_2` is an equivalence and the same holds at every higher
  level (Gest Definition 6.5 with n = 1 and its reformulation, pp. 50–51). Gest Warning 6.8 (p. 51): the literature's
  notion (Gai15 Definition 1.3.7) is the level-2 condition alone.
- Gest Lemma 6.15 (p. 55) and Proposition 8.1(1) (p. 67).
- Checks from Gest Lecture VIII, each with the notes' hypotheses:
  - ∅ is 1-affine and 1-proper; it is not 0-affine over the initial ring, and is 0-affine after base change to
    `Gest(Ani_∗)` (§8.2, p. 66);
  - finite sets are 1-affine, and 0-affine when `A_1` is semiadditive (§8.3, p. 66);
  - countable sets are 1-affine, and 0-affine when `A_1` is countably semiadditive (§8.4, p. 66);
  - `B^{n+1}(ℤ/2)` over `Gest(D(ℚ))` is 0-proper and not n-affine (§8.5, pp. 66–67);
  - `∗ → B²G_m` is 1-affine and not 0-affine (Warning 6.7).
- Compare only, with the difference of setting stated:
  - Gai15 Theorems 2.1.1, 2.2.2, 2.2.6 and §9.3;
  - Ste23 Theorems 3.3.2 and 5.4.2 (correction 3);
  - AnalyticStacks §0.12(d) with §§1.2 and 1.5. For the Gestalt of the Čech nerve of a !-cover of a Künneth
    formalism, (d) is the level-2 identification, but in `Pr^L`, not `Pr^L_κ`. The two differ for fpqc covers (Gest
    Remark 4.9, p. 33), and the `Pr^L_κ` form is Gest Theorem 4.8 (Gestalten's).

**T8 (g) Bridge to AnalyticStacks §7.3.**
- Setting: V a κ-presentable stable symmetric monoidal ∞-category and `Pr_V = Mod_V(Pr^L_κ)`. By Gest Proposition
  6.2 at level 2 (`CAlg(Pr_V) = CAlg(Gest(V)_2)`), X ↦ `Gest_{Gest(V)}(D(X))` is a fully faithful functor from
  `1Aff_V` to Gestalten over `Gest(V)`. Its image is the 1-affine ones, and it carries `0Aff_V` onto the 0-affine
  ones.
- Prove, for f : Y → X in `1Aff_V` with `D(X) → D(Y)` κ-presented: f is 1-suave, 1-étale, 0-suave, 0-étale, 0-prim
  or 0-proper in the sense of AnalyticStacks §7.3 (RC26a Definition 2.5.1, p. 19) iff its image is so in the sense of
  T5–T6. Every such map is 1-proper and 2-étale (RC26a Remark 2.5.2(2)–(3), p. 19).
- State exactly where the definitions differ:
  - RC26a's 1-étale uses the diagonals `Y → Y^{Sⁿ/X}`, while Gest's uses iterated diagonals; identify them.
  - RC26a's 0-suave asks only the right adjoint of `f_! : f_{1♯}D(Y) → D(X)`, while Gest's also asks the level-1
    left adjoint of f^*; they agree through the dualizability of `D(Y)` in `Pr_X`, RC26a Remark 2.5.2(1).
  - RC26a's 0-prim is Gest's condition at the lowest level, the higher levels holding automatically for κ-presented
    1-affine maps (Gest Proposition 6.10(i)).
- Checks: `Spec ℤ[T] → Spec ℤ` for `V = D(ℤ)` and `k[x]` over k for `V = D(k)` are 0-prim, 0-proper and 1-étale and
  not 0-suave on both sides. The identity has all six properties.

**T9 (h) Bridge to EnhancedDerivedSheaves §E5:descent.**
- For A with `A_1` stable (for instance any A under `Gest(Sp)`), call f : A → B descendable when `(B/A)_0 =
  f_{0,*}(1)` is descendable in `CAlg(A_1)` in the sense of §E5:descent (*IsDescendable*; Mat16 Definition 3.18).
  This is the notion of Gest Corollaries 8.15–8.16 (p. 75).
- State the permanence that follows from §E5:descent (*moduleDescent*) and nothing more: base change of descendable
  0-prim maps along g : A → C with `C_1` stable (Gest Proposition 6.10(iii) and exactness of `g^*_0`), and
  composition where `B_1` is a module category over `A_1` (e.g. f 0-affine).
- Checks: for `A = Gest(D(R))` and B 0-affine with relative algebra S, f is descendable iff R → S is. `ℤ → ℤ/p` is
  not descendable (§E5:descent Examples). The surjectivity criteria that use descendability are Gestalten's
  (correction 2).

Suggested.lean: no headline is expected to be statable at the pins. Mathlib and Tau Ceti have quasicategories,
`SSet.catInfty`, `SSet.spaces`, `SSet.SymmetricMonoidal` and bicategories, but no κ-compact objects, presentable
∞-categories, commutative algebras or module ∞-categories in an ∞-category. PresentableNCategories' Suggested.lean
states nothing for the same reason. The design checks this and says so in the header if it holds.

## Suppliers

- **PresentableNCategories** (board package, open pull request #5451; merge order 468, so this roadmap must come
  after it). By the filed export letters:
  - (a) `Pr^L_κ`, §0.2 (with §0.3 for `Pr^R_κ`);
  - (c) `Pr^L_κ ∈ CAlg(Pr^L_κ)`, §§2.1–2.2;
  - (d) presentability of `CAlg(C)` and `Mod_C(Pr^L_κ)`, §§3.3–3.4;
  - (e) `A ↦ Mod_A(C)`, `End(1)`, base change, §§3.2, 4.1–4.2;
  - (f) the tower and its colimit, §§5.1–5.3, with §5.5;
  - (g) dualizable objects, §§6.1–6.3;
  - (h) homotopy bicategories and adjoints of linear functors, §§7.1–7.4 (`h₂^κ` is the notes' bicategory);
  - (i) the ambidexterity criterion, §8.2 with §8.1, for objects of `nPr`, n ≥ 3;
  - (j) colimits in `Pr^L_κ` as limits along right adjoints, §1.4, and κ-small limits, §1.3.
- **EnhancedDerivedSheaves** (main):
  - §E5:abstract.1–.2: *commutativeAlgebras*, *moduleObjects*, *extensionScalars*; coalgebras through the
    opposite category;
  - §E5:presentability.2: *PrL*, *presentable_limit*, *presentable_limit_right*, *categoricalModuleBaseChange*;
  - §E5:descent: *IsDescendable*, *moduleDescent*;
  - compare only: §E5:presentability.4 (*IsRigid*, *IsDualizablePresentable*).
- **GeneralizedCohomology** §2.11 (main): relative adjunctions; the right adjoint of a symmetric monoidal functor is lax
  symmetric monoidal.
- **AnalyticStacks** (main):
  - §7.3, for T8;
  - §§0.12, 1.2 and 1.5, as compare-only for T7 and in the Checks of T9;
  - compare only: §§0.8–0.10 (suave and prim maps of six-functor formalisms) and §2.5 (idempotent algebras).

  AnalyticStacks does not consume this roadmap, so there is no cycle.

## Consumers

- **Gestalten** (planned Part G3 of the family; not yet filed): every export.
- **RationalAnalyticPrismatization** (main): once its §§0.1–0.4 are replaced by citations of (a)–(g), its §0.5
  (transmutation), §2.2 (six functors on Gelfand stacks from 0-affine and 0-proper maps), §2.7 and §10.2 consume them.
  That roadmap precedes this one in the merge order (417), so the replacement is a later change to it.

## Sources

All sources are certified in `packages/StefanichRings/sources.toml`; none is missing and no `needs-references.toml`
is written.

- **Gest**: P. Scholze, *Geometry and higher category theory*, lecture notes on joint work with G. Stefanich, author
  page (`licence_class = "author-page"`), February 2026, 121 pages; printed page = PDF page. It is the same file as
  PresentableNCategories' Gest entry (sha a993f882…), and RationalAnalyticPrismatization's locators agree with it.
  Locators are in the manifest and above.
- **Ste23**: G. Stefanich, *Tannaka duality and 1-affineness*, arXiv:2311.04515v1, the only version (open repository).
  Compare-only and boundary (correction 3).
- **RC26a**: J. E. Rodríguez Camargo, *Cartier duality for gerbes of vector bundles*, arXiv:2512.24967v3 (open
  repository; the key AnalyticStacks uses). Definition 2.5.1, Remark 2.5.2, Lemma 2.5.3, p. 19.
- **Mat16**: A. Mathew, *The Galois group of a stable homotopy theory*, arXiv:1404.2156v2 (open repository; the key
  AnalyticStacks uses). Definition 3.18, Proposition 3.20.
- **Gai15**: D. Gaitsgory, *Sheaves of categories and the notion of 1-affineness*, arXiv:1306.4304v4 (open repository).
  Definition 1.3.7, Theorems 2.1.1, 2.2.2, 2.2.6, §9.3. Compare-only.

## Risks

- **Statement-level only.** The only source for most targets is lecture notes, with no paper. A later version may
  renumber; the locators are tied to the February 2026 copy. Several Checks are asserted, not proved, in the notes
  (correction 6), and the design must justify each one it keeps.
- **Supplier still a pull request.** PresentableNCategories (#5451) is not on main, so its section ids may move.
  Its §5.3 text currently names RationalAnalyticPrismatization as the owner of `StRing`'s name and further theory;
  that sentence should point here once this roadmap exists.
- **Owners still to come.** Gestalten does not exist yet, so the boundaries assigned to it (correction 5) have no
  owner until it is filed. Gest Proposition 8.1(2) needs a hypothesis restored there.
- **`Pr^L` versus `Pr^L_κ`.** AnalyticStacks §0.12 works in `Pr^L`, while Gestalten's levels live in `Pr^L_κ`. Any
  statement linking 1-affineness to !-descent must not identify the two (Gest Remark 4.9).
- **Bridge details.** T8 depends on identifying the diagonals of RC26a with Gest's iterated diagonals. It also
  depends on κ-presentation of `D(X) → D(Y)` matching κ-presentation of the Stefanich algebra.
- **Lean.** No Lean statement is expected; the roadmap's acceptance test is then its header alone.
- **Overlap until the change lands.** Until RationalAnalyticPrismatization's Layer 0 is replaced, two roadmaps on
  main and the board state the same theory. The coincidence table must stay accurate.
