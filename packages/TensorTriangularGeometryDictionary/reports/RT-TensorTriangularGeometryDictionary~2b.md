<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35490#issuecomment-7754613962 -->
Red team round 2 pass b (claude) of 37d5c53

Verdict: needs_changes

**Source independence:** 36 passages compared with 7 sources, none shared; largest share Balmer2010, 28 of 168 keyed citations in the body (BarthelHeardSanders2023Strat 25, BalmerFavi2011 22); contents compared with Balmer2010: independent.

**Research link:** The vocabulary is that of Balmer (2005, 2010), Balmer–Favi (2011), Benson–Iyengar–Krause (2008–2012) and Barthel–Heard–Sanders (2023); the stratification theorems of Barthel–Heard–Sanders (2023), Barthel–Castellana–Heard–Naumann–Pol (2025) and Balmer–Gallauer (2025) are stated in it. Rests on the README's "Downstream consumers" and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 4.1(i) asks for a uniqueness that fails: the Verdier quotient carries more than one tt-structure for which q is a tt-functor

   The first sentence of 4.1(i), line 640, says "K/J carries a unique tt-structure for which the
   quotient functor q is a tt-functor". With tt-functors as 1.1 defines them (strong monoidal, the
   structure maps being isomorphisms) this is false, so the target cannot be proved as written, and
   the source cited for it claims no uniqueness: Balmer2005 Remark 3.10 says only that the quotient
   inherits a tensor structure and that q is ⊗-triangulated (Prop 3.11 is the
   homeomorphism). Witness: take J = ⟨0⟩ and K the perfect complexes over ℚ, so K/J ≅ K. Beside
   (⊗, α, λ, ρ, σ) the data (⊗, α, −λ, −ρ, σ) is again a symmetric monoidal structure (the pentagon is
   unchanged and the triangle identity (id ⊗ λ′)α = ρ′ ⊗ id holds with both sides negated), it has the
   same shift compatibilities, and the identity functor is strong monoidal from the first to the
   second with tensorator the identity and unit isomorphism −id_1 (the unit axiom reads
   (−λ)(−1 ⊗ id) = λ). So q is a tt-functor for both, and they differ since λ ≠ −λ. The smallest
   repair: "K/J carries a tt-structure for which the quotient functor q is a tt-functor, unique up to
   a unique monoidal isomorphism compatible with q" (or drop "unique": the next sentence already
   states the universal property). On the witness the two structures are identified by exactly that
   isomorphism (tensorator the identity, unit −1).

One finding (S01, P2), two small corrections and two format notes. Every round-1 remark is repaired
at this head, and no repair introduced an error.

## Round 1: finding by finding

- **Pass a F01 and pass b F01 (P2), the graded ring after restriction to U(cone s): repaired.**
  4.2(ii), lines 689–696, now reads "The graded ring of the M-family q_U ∘ φ has in degree m ∈ M
  the colimit over k ≥ 0 of Hom(1, φ(m + k|s|)) along multiplication by s … When |s| is invertible
  in M, in particular when M is a group, this ring is R•_φ[1/s] … When M is cancellative, it is the
  part of R•_φ[1/s], graded by the group completion of M, in the degrees of M". Recomputed: constant
  family on ℕ over a field, s = t: each Hom(1, φ(m + k)) = k, transition maps bijective, colimit
  k·tᵐ for m ≥ 0, ring k[t]; the degree-ℕ part of k[t, t⁻¹] is k[t]. Trivial monoid, perfect
  ℤ-complexes, s = p: colim(ℤ → ℤ → ⋯, multiplication by p) = ℤ[1/p]. The negative-control Check
  (lines 709–715) agrees with both.
- **Pass a C01 and pass b C01, the finite E(n)-acyclics: repaired.** Lines 980–984 now derive the
  statement from "⟨E(n)⟩ = ⟨K(0) ∨ ⋯ ∨ K(n)⟩ and the type of a finite spectrum is its least height
  with nonzero Morava K-theory (BordismFormalGroups §6.3)". Opened: §6.3 defines the type by the
  least nonzero finite height and states `⟨E(n)⟩=⟨K(0)∨⋯∨K(n)⟩`; GeneralAlgebraicKTheoryPartII §4.6
  states the generation of ker L_n^(p,f).
- **Pass a C02, the docstring's reason for Layer 4: repaired.** The second "not statable" bullet of
  `Suggested.lean` now says that the pretriangulation lives on `MorphismProperty.Localization` and
  the monoidal structure on `LocalizedMonoidal`, "which carries no shift and no pretriangulation".
  At the pin no declaration mentioning `LocalizedMonoidal` mentions a shift or a triangulation, and
  no `IsMonoidal` instance mentions `trW`, in Mathlib or Tau Ceti.
- **Pass b C02, the sign attributed to EnhancedDerivedSheaves: repaired.** Lines 260–263: "has the
  structure of the first item, by the stable monoidal comparison of EnhancedDerivedSheaves
  §E5:abstract.4. For `D∞(O)` that section's Check gives the sign −1". Opened: the section's Check
  for `D∞(O)` says exactly this, and its stable monoidal comparison gives compatibility with
  suspension and triangles only.
- **Pass b C03, the unused injectivity hypothesis: repaired.** Lines 598–600 no longer ask for it
  and give the reason (Hom(φ(g), φ(h)) ≅ Hom(1, φ(h − g))).
- **Pass b N01: repaired.** 0.2 stands in the *Needs:* line of 4.1 (line 656) and in its
  Dependencies line (line 731).
- **Pass b N02: repaired.** Summary, line 30: "closed under suspension and desuspension".
- **Pass a N01 and pass b N03, the Neeman entry of DGAInfinity's reference list: settled** as not
  actionable in the package (the package carries the unit alone); the reason is right, and the note
  is not raised again.

## C01 — The Check of 8.1 on group cohomology opens with a sentence that contradicts the definition it tests

Line 1159 begins "Canonical actions need not come from End*(1)", but 8.1 defines a canonical action
as one that factors through a ring map θ: R → End*(1) (lines 1121–1124), so every canonical action
comes from End*(1). The body of the Check says what is meant: H*(G, k) acts canonically "without
being End*(1)" (Tate cohomology, with Ĥ⁻¹(G, k) = k ≠ 0). Would read correctly as "The ring of a
canonical action need not be End*(1)".

## C02 — 5.3(iv) and its Check do not say why the Lean statement asks for a nonempty family

Lines 821–823 state `localizingClosure_iff_triangEnvelope` "for a nonempty family G … adding 0 to R
changes neither side", and the Check at lines 839–840 says that for R = ∅ both sides are the zero
objects "so (iv) holds there too". That is true of the thick closure as mathematics, but not of
Mathlib's `ObjectProperty.triangEnvelope`: it is built from shifts, binary products, retracts and
extensions of members of the family (`Mathlib/CategoryTheory/Triangulated/Generators.lean`, where
`IsTriangulated` for it assumes `P.Nonempty`), so the envelope of the empty family is empty and
does not contain 0, while `localizingClosure` of the empty family contains 0. A reader who drops
`[Nonempty ι]` on the strength of the Check gets a false statement at X = 0. One clause would do:
"Mathlib's `triangEnvelope` of the empty family is empty, which is why the Lean statement asks for
a nonempty family".

## N01 — The 6.4 Remark could name the roadmap on main that plans the separation theorem it cites

The Remark cites BurklundHahnLevySchlank2023 Theorem A for T(n + 1)-local spectra that are not
K(n + 1)-local. ChromaticHomotopyTheory, on main, names this statement in its "Scope and ownership"
as the target of its Part II. Nothing is planned twice (the Remark only cites); a pointer "(the
Part II target named in ChromaticHomotopyTheory's scope)" would tell a reader where a proof is
planned.

## N02 — "of even degree" in 4.2(ii) is a sufficient condition, not the meaning of "central"

Line 687: "homogeneous and central in R•_φ (for the powers of one invertible: of even degree)". For
ε_u = 1 every homogeneous element is central. "for instance of even degree" would say it.

## The pass: declarations of `Suggested.lean`

Context: no `variable` or `include` line; every declaration carries its own binders. The elaborated
types supplied with the package (8 declarations) were compared one by one with the README; none
lost a binder. I ran no Lean.

| declaration | README | instances tried, values on each side | result |
|---|---|---|---|
| `IsThickTensorIdeal` (structure) | 1.3 | zero category: every `P` with the three fields contains 0 and is iso-closed (retracts), so `P = ⊤`; README Check "the only thick ⊗-ideal is the whole category". Left tensoring only; two-sided in a symmetric category by iso-closure | agrees |
| `Spc` (structure) | 2.1 | zero category: `ne_top` fails for every thick ideal, type empty; README Spc(0) = ∅. Perfect complexes over a field: carrier = zero objects is the one point | agrees |
| `TopologicalSpace (Spc C)` (instance, real body) | 2.1 | generated by U(X); U(X) ∩ U(Y) = U(X ⊕ Y) and U(0) = everything, so the generators are a basis, as README 2.1(i) | agrees |
| `spectralSpace_spc` | 2.1(iii) | Mathlib `SpectralSpace` = T₀, compact, quasi-sober, quasi-separated, prespectral. Empty space (zero category): all five hold. Two discrete points (k × k): hold. No smallness is needed in Lean since the primes form a type | true as typed, at README generality (first item of 1.1 only) |
| `CentralRing` (abbrev) and its `CommRing` instance (real bodies) | 3.1 | `mul_comm` from `TauCeti.scalar_comm` (opened: `a ≫ b = b ≫ a` for endomorphisms of the unit of any monoidal category). D(R): End(1) = R | agrees |
| `exists_continuous_comparisonMap` | 3.2(i)–(ii) | ℤ, P_(p): cone(p) = ℤ/p ∉ P, cone(q) = ℤ/q ∈ P, cone(0) = ℤ ⊕ ℤ[1] ∉ P, so the set is (p), a prime; cone(1) = 0 ∈ P so 1 is outside. Opposite reading would contain 1. Zero category: `Spc` empty, ρ the empty map. The iff over all triangles on f fixes ρ, so the existential is not vacuous; independence of the cone by iso-closure of primes | true as typed |
| `exists_triangle_localizingClosure` | 5.3(ii) | index of the coproduct at each stage is Σ (i, n), Hom(G i⟦n⟧, X_k): a `Type v`, so `HasCoproducts.{v}` suffices; ι empty: S = 0 (in `localizingClosure`, which contains 0 by its `IsTriangulated` instance), L = X; D(ℤ), G = {ℤ/p}: S = fibre of X → X[1/p]. Orthogonality is asked for every shift, matching "R closed under Σ^(±1)" | true as typed |
| `localizingClosure_iff_triangEnvelope` | 5.3(iv) | ← is the pinned `triangEnvelope_le_localizingClosure`; → is Neeman's Lemma 2.2. ι empty would fail at X = 0 (envelope of ∅ is empty), hence `[Nonempty ι]`; D(k), G = {k}: compact = finite total dimension = envelope of k | true as typed (see C02) |

Headline theorems of the Summary: (1) spectrality of Spc and the comparison maps: the spectrum and
the ungraded map are stated; the graded and 2-ring maps are named as not statable (no homogeneous
spectrum of a monoid-graded ε-commutative ring; checked: `ProjectiveSpectrum` is for `ℕ`-graded
commutative rings, `ShiftedHom` has no graded-ring instance). (2) central localization: named as not
statable. (3) localization at compact objects: both parts stated; the smashing corollary named as
not statable. (4) Balmer–Favi support: named as not statable (`Functor.CommShift₂` has only the
instances `precomp₁`, `precomp₂` and those for natural transformations at the pin). No padding: every
definition serves a stated headline, and no declaration follows from one library lemma (the easy
half of the last theorem is pinned, the other half is the content).

## The pass: README targets (values computed)

| statement | instances tried | values | result |
|---|---|---|---|
| 0.1 ε-commutativity consequences | r ∈ R₀, s of degree n | ε(0, n)² = ε(0, n), a unit, so 1; R₀ central | holds |
| 0.1(i) | maximal homogeneous ideal missing powers of x; zero ring | (p + Ra)(p + Rb) ⊆ p + Rab by ε-commutativity; R = 0 gives ∅ | holds |
| 0.1(iii) surjectivity | q ⊂ R₀ | (qR)₀ = Σ qᵢ(rᵢ)₀ = q | holds; Balmer2010 Remark 5.5 |
| 0.1 Checks | k[t], \|t\| = 2; k[t, t⁻¹], \|t\| = 1, char 2 and ≠ 2; odd x with 2 invertible | {(0), (t)}; one point; t² = −t² forces 2 = 0; x² = 0 ∈ p | hold |
| 0.2 | one-object 2-ring; zero 2-ring | Spec A; ∅ | hold; definitions match DellAmbrogioStevenson2014 Def 2.1, 2.3, 2.12, 2.21, 2.27, 2.45, Notation 2.46 |
| 1.1(ii) and non-example | product K₁ × K₂; unsigned graded vector spaces | (−1, −1); +1 ≠ −1 for char ≠ 2 | hold |
| 1.2 Checks | ℤ/p in D(ℤ); ⊕_ℕ ℤ | RHom(ℤ/p, ℤ) = ℤ/p[−1]; not compact | hold |
| 1.3 negative control | pairs (V, W), x = (0, k) | x ⊗ x = (0, 0); triangle axiom of the truncated tensor holds | holds |
| 1.4 Checks | torsion complexes in D(ℤ) | (1, 1, …) ∈ ∏ ℤ/n has infinite order | holds |
| 2.1(vi) and negative control | zero category | condition holds vacuously, Spc = ∅ not local | K ≠ 0 needed, as stated |
| 2.2(ii)–(iv) | zero category; K₁ × K₂; D(ℤ) | zero ideal = K not prime; (1, 0) ⊗ (0, 1) = 0; ℤ/p ⊗ ℤ/q = 0 | hold |
| 3.1(ii) consequence | cone(f)^(⊗n) = 0 | ⟨cone f⟩ = ⟨cone(f)^(⊗n)⟩ = zero objects, f invertible | holds |
| 3.2(i) | f, g with cone(f + g) ∈ P | (f + g)^(⊗3) ⊗ id on cone f ⊗ cone g vanishes termwise; 0 ∈ ρ(P), 1 ∉ ρ(P) | holds |
| 3.2(v) | constant family on ℕ over a field | non-units of k[t]: (t); f + g a unit forces the degree invertible in M, then non-unit = non-isomorphism | holds for every monoid |
| 4.1(i) | J = ⟨0⟩, perfect ℚ-complexes | two tt-structures, unitors λ and −λ | **S01** |
| 4.1 Checks | S = isomorphisms; S ∋ 0; S = integers prime to p | J_S = 0; cone(0) = Σg ⊕ h generates K; End(ℤ) = ℤ_(p) | hold |
| 4.2(i) | U = U(x) | K_Z = √⟨x⟩; P ⊇ K_Z iff x ∈ P | holds |
| 4.2(ii) | see round 1 above; ε_φ = ±1 | s²r = ε(\|s\|, \|r\|)² r s² = r s² | holds |
| 4.2 Checks | K₁ × K₂; k[x₁, x₂, …] ∖ {m} | K_Z = 0 × K₂; V(f₁..f_r) ∋ (x₁..x_N) ≠ m, so K_Z = 0 | hold |
| 5.1 Check | compactness read in sets | Hom(x, 0) is a point, not ∅ | holds |
| 5.2 negative control | S = perfect complexes in D(ℤ) | S^⊥ = 0, ^⊥(S^⊥) = D(ℤ) ≠ S | holds |
| 5.3(ii) | Hom(r, hocolim X_k) | colim of Hom(r, X_k) with zero transition images = 0 | holds |
| 6.1 Checks | ∏_ℕ D(k) | (1, 1, …) ∈ ∏ₙ ⊕ᵢ not in ⊕ᵢ ∏ₙ | unit not compact |
| 6.2(iii) and Checks | derived p-completion | L(ℚ) = 0, ℤ_p ⊗ ℚ = ℚ_p ≠ 0 | not smashing |
| 6.3 Checks | T₁ × T₂, Y = Spc(T₂^c) | (T^c)_Y = 0 × T₂^c, e_Y = (0, 1); agrees with 6.2 | hold |
| 6.4 Remark | n = 1, n ≥ 2 | L₁ = L₁^f; height 2 fails, so L_n ≠ L_n^f for n ≥ 2; agrees with the worked example | holds |
| 7.1 Checks | D(ℤ); p-local finite spectra | g((p)) = Σ⁻¹ℤ/p^∞, g((0)) = ℚ, ℚ ⊗ ℤ/p^∞ = 0; nonempty Thomason sets are {C_m : m ≥ n} ∪ {C_∞}, so C_∞ is not weakly visible | hold |
| 7.2 | one-point spectrum | Supp injective iff the only ideals are 0 and T | holds |
| 8.1(ii) | q minimal in the support (descending chains of primes stop in a Noetherian ring) | Hom*(c, l)_q is q-torsion and nonzero; kernel of r nonzero gives Hom*(c//r, l)_q ≠ 0 | argument sound |
| 8.1 Checks | R = 0; kG | T = 0; Ĥ⁻¹ = ker N / I_G = k | hold; wording C01 |
| 8.2 Checks | Dynkin A₂ | 5 localizing subcategories, not a power set | agrees with BensonIyengarKrause2011 Example 4.6 |
| 9.1 Checks and (iii) | D(ℤ) | hom(Σ⁻¹ℤ/p^∞, ℤ/p) = ℤ/p; RHom(ℚ, ℤ/p) = 0; hom(g, g) at (p) is ℤ_p with cosupport {(p)}; DVR: Ext¹(K, A) = Â/A | hold |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | DGAInfinity §5.5 | yes, on main | yes | compact objects of a triangulated category with coproducts |
| 5.1 | DGAInfinity §5.6 | the package's addition | yes | next free id of Layer 5 (last unit 5.5; DGAInfinity names no bare §5.6 of its own); form of §5.5 (heading, glued *Needs:*, Checks) |
| 5.1 | DGAInfinity §6.4 | yes, on main | yes | "generation as the vanishing of the objects right orthogonal to all shifts" |
| 4.1, 5.3 | GeneralAlgebraicKTheory §11.4a | yes, on main | yes | pretriangulation and octahedral axiom of `Karoubi T`; fully faithful, summand-dense comparison |
| 3.1, 8.1, Conventions | LocalizationOfDGCategories §0.3 | yes, at its open head (new roadmap) | yes | Z*(T), sign s_(X⟦1⟧) = (−1)ⁿ(s_X)⟦1⟧ in its Convention 5 |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, at its open head | yes | J_S, fractions; its Check also has ℤ_(p) |
| Scope | LocalizationOfDGCategories §3.3 | yes, at its open head | yes | Neeman's comparison for DG modules |
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, on main | yes | see round 1 |
| 6.1 (Remark) | EnhancedDerivedSheaves §E5:presentability.1, .4 | yes, on main | yes | compact generation; rigid presentable categories |
| 5.3 (Check) | EnhancedDerivedSheaves §E5:presentability.3 | yes, on main | yes | compact objects of Ind(C/D) are Idem(C/D) |
| 1.1 (Check) | SchemeAndStackFoundations §2.18 | yes, on main | yes | derived categories of quasi-coherent complexes |
| 3.1 (Check) | HopfologicalAlgebra §2.2 | yes, on main | yes | stable category with descended tensor product |
| Conventions, 6.2 (Remark) | AnalyticStacks §2.5 | yes, on main | yes | idempotent algebras are closed subsets; its Check has R[1/f] |
| 6.2 (Remark) | BordismFormalGroups §6.1 | yes, on main | yes | spectral Bousfield localization |
| 6.4 (Remark) | BordismFormalGroups §§6.3, 6.4 | yes, on main | yes | type, ⟨E(n)⟩; Hopkins–Ravenel smashing theorem |
| 6.2, 6.3, 6.4 | GeneralAlgebraicKTheoryPartII §§4.5, 4.6 | yes, on main | yes | finite chromatic localizations; kernels, smashing |

Dependency check:

    depcheck: 35 roadmaps, 137 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**The addition (DGAInfinity §5.6).** The statement is about any pretriangulated category with small
coproducts, in the generality of §5.5's definition, and is not shaped by this roadmap. Its route is
complete: shifts by the equivalence, the third vertex by the five lemma on the five-term sequences
(the outer four terms are compact by shift closure), summands by retracts of bijections. It cites
Neeman with the locator this README gives (Def 0.2, p. 548), carries no record line and no gap.
A search of the pinned Mathlib and Tau Ceti for compact objects of a triangulated category found
no such statement, and no roadmap on main or open states the thickness.

## Verified sound

- Declarations read: 9 (two structures, one abbreviation, two instances, four theorems), each
  against the README and the supplied elaborated types.
- Targets read: 26 sections, with the Summary, Conventions, Worked examples, Scope and contracts;
  every line of both files.
- Checks tested: 115 read, each evaluated against its section; the computed ones are in the table.
  None is false; none found vacuous.
- Locators opened this round: 36 (Balmer2010 Def 1.2, Def 1.5, Prop 2.13, Thm 2.15, Thm 5.4,
  Remark 5.5, Cor 5.6, Remark 5.7, Construction 6.1, Remark 6.2; Balmer2005 Remark 3.10, Prop 3.11;
  DellAmbrogioStevenson2014 Def 2.1, 2.3, 2.12, 2.21, Cor 2.25, Def 2.27, Example 2.29, Def 2.45,
  Notation 2.46, Thm 2.47, Def 3.1, Examples 3.2; BarthelHeardSanders2023Strat Remark 2.4, Thm 4.1,
  Remark 9.2, Remark 11.11; BensonIyengarKrause2011 Examples 4.6 and 7.4; Vishik2024 Prop 5.2,
  Thm 5.3, Cor 5.4, Thm 5.13; BurklundHahnLevySchlank2023 Theorem A). All support the claims, except
  the uniqueness of S01.
- Library names opened at the pins: `ObjectProperty.triangEnvelope` and `triangEnvelope_le_iff`,
  `ObjectProperty.localizingClosure` with its instances and `triangEnvelope_le_localizingClosure`,
  `SpectralSpace`, `TauCeti.scalar_comm`, `TauCeti.PicardGroupoid`, `ProjectiveSpectrum`,
  `Functor.CommShift₂Int`, `Karoubi.instPretriangulated`, `Karoubi.instMonoidalCategory`,
  `tensorRightHomEquivOfIso`, `TrWLocalization.isZero_obj_iff`, `trW_isInvertedBy_iff`.
- Sibling citations checked: 16 rows above.
- Ownership: no roadmap on main and none of the open heads states the Balmer spectrum, thick
  ⊗-ideals of a triangulated category, comparison maps, smashing ideals of a tt-category or
  Balmer–Favi support; no `Suggested.lean` declares one of this file's names. EnhancedDerivedSheaves
  has thick tensor closures in stable ∞-categories, which the Scope section records.
- Policy: no pull-request number, process word, machine path, extraction line number, `lemma`,
  `set_option` or gap in the README, the Lean file or the addition; `sources.toml` holds no path.
- Wording: the passages opened were set beside the README's text. The closest is
  DellAmbrogioStevenson2014 Notation 2.46 (a list of closure conditions, which can be written in
  one way only). No sentence is reproduced.
- Arrangement: Balmer2010's sections run basics, morphisms and actions, central localization,
  local categories, comparison maps, structure sheaves, surjectivity, examples. The roadmap puts
  local categories in Layer 2, comparison maps (Layer 3) before localization (Layer 4), omits the
  sheaves and surjectivity, and Layers 5–9 come from other sources. No run of layers maps onto it.

Source independence: 36 passages compared with 7 sources, none shared; largest share Balmer2010, 28 of 168 keyed citations in the body (BarthelHeardSanders2023Strat 25, BalmerFavi2011 22); contents compared with Balmer2010: independent.

Research link: The vocabulary is that of Balmer (2005, 2010), Balmer–Favi (2011), Benson–Iyengar–Krause (2008–2012) and Barthel–Heard–Sanders (2023); the stratification theorems of Barthel–Heard–Sanders (2023), Barthel–Castellana–Heard–Naumann–Pol (2025) and Balmer–Gallauer (2025) are stated in it. Rests on the README's "Downstream consumers" and the sources read.

## Not verifiable

- HoveyPalmieriStrickland1997 (Thm 2.1.3(d), Thm 3.3.3, Appendix A): cited by locator only; each
  statement is also cited from a source that was read.
- Elaboration: I ran no Lean; the comparison used the elaborated types supplied with the package.
- The locators not reopened this round (about 180) were read against the texts in round 1 by both
  passes; I relied on that for them.
- BalmerGallauer2025 Remark 12.8, Def 14.9 and Construction 14.12, and the BensonIyengarKrause2008
  locators, were not reopened this round.

## Source issues

- **Gap** in Balmer2010 at Proposition 4.2, printed p. 14: the source says five conditions are equivalent for every tensor triangulated category; it should be for a nonzero one, since the zero category satisfies the last and has empty spectrum; affects a stated result.

## For the human reviewers

- **Scope.** The roadmap proves no classification theorem by design (README line 9); its stated headlines are foundational results of Balmer (2005, 2010) and Neeman (1992). Whether a dictionary of this kind is wanted is yours to decide.
- **Licence.** Balmer2010, BalmerFavi2011 and BalmerGallauer2025 are author's versions from an author's page (`sources.toml`, class author-page); their numbering was not compared with the journal versions.
- **Merge order.** 3.1(iii), 8.1 and a Check of 4.1 rest on LocalizationOfDGCategories §§0.3 and 5.1, a new roadmap that is still an open pull request and not on main; this roadmap cannot merge before it.
- **Statability.** Whether central localization at a subset of End(1) should be stated by moving Mathlib's pretriangulation onto `LocalizedMonoidal` by hand (round 1's question) remains open; the docstring now states the obstruction accurately.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "37d5c532dabfdf593a0ec04c340772cda53a2017", "job": "RT-TensorTriangularGeometryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
