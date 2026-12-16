# Repair report: FIX-RT-TensorTriangularGeometryDictionary~2

Review b raises one finding (F01, P2): 4.1(i) claims a tt-structure on the Verdier quotient that is
unique on the nose. It holds. Review a's N01 makes the same point as a format note, so one section
settles both. Every small correction and format note of the two reviews also has its own section.
None is disputed.

Files changed: `packages/TensorTriangularGeometryDictionary/README.md` and `Suggested.lean` (one
docstring only). `metadata.toml`, `sources.toml`, `additions.json`, `additions/` and
`design/plan.json` are unchanged.

## RT-TensorTriangularGeometryDictionary~2b/F01, RT-TensorTriangularGeometryDictionary~2a/N01 (P2) — applied

4.1(i): "K/J carries a unique tt-structure for which the quotient functor q is a tt-functor" →
"K/J carries a tt-structure for which the quotient functor q is a tt-functor, unique up to a unique
monoidal isomorphism compatible with q". The reviewer's witness is added as the last Check of 4.1.

Evidence that the finding holds. Balmer2005 Remark 3.10 (Balmer2005 lines 496–507) says only that
the quotient inherits a ⊗-structure and that q is ⊗-triangulated. It claims no uniqueness.

I recomputed the witness on perfect ℚ-complexes with J = ⟨0⟩:
- The triangle identity has both sides negated, by bilinearity of ⊗ on morphisms.
- The pentagon and the hexagons involve only α and σ.
- The shift squares of −λ are the negated squares of λ.
- The identity functor with tensorator id and unit map ε = −id_1 satisfies λ ∘ (ε ⊗ id) = −λ.

The structures differ because λ_ℚ ≠ −λ_ℚ.

Why the repaired statement holds: q × q is a localization. A natural isomorphism between the two
tensor bifunctors is therefore determined by its restriction μ₂ ∘ μ₁⁻¹ along q × q, and that
restriction also defines it. The monoidal and shift axioms are checked after composing with q.

Pattern: I grepped for "unique". The 5.2(ii) triangle ("unique up to unique isomorphism") is
right, and 2.1(iii), 2.1(vi) and 3.2(v) are about points and ideals. `Suggested.lean` does not
state 4.1: its docstring lists it as not statable and makes no uniqueness claim.

## RT-TensorTriangularGeometryDictionary~2a/C01, RT-TensorTriangularGeometryDictionary~2b/C02 (small correction) — applied

5.3(iv): added "The family is nonempty because Mathlib's envelope of the empty class is empty, not
the class of zero objects, while Loc⟨∅⟩ contains 0. Nothing is lost: adding 0 to R changes neither
side". The R = ∅ Check now says `ObjectProperty.triangEnvelope` agrees with the thick closure only
for nonempty R. The Lean docstring got the same clause.

Evidence at the pin: a scratch `example` proving `(⊥ : ObjectProperty C).triangEnvelope = ⊥` by
`simp` from Mathlib's `limitsClosure_bot`, `retractClosure_bot` and `extensionProductIter_bot`
elaborated. Tau Ceti's `localizingClosure` has an `IsTriangulated` instance with no nonemptiness
hypothesis (`TauCeti/CategoryTheory/Triangulated/LocalizingClosure.lean`), so it contains 0. The
Check names no Lean counterpart; it compares the thick closure with the library's notion.

## RT-TensorTriangularGeometryDictionary~2a/N02 (format note) — applied

4.2 *Needs:* "1.2, 2.1, 3.2, 4.1" → "0.1, 1.2, 2.1, 3.1, 3.2, 4.1". 7.2 adds "6.4 for the
Remarks". 8.1 adds "3.2 and 7.1 for the Remark", and the Remark's forward pointer "(8.2)" →
"(8.2, below)". The three Dependencies lines follow. A scripted scan of every section found no
other omission.

The other hits of the scan are source locators (for example Balmer2010 Remark 6.2 and
BensonIyengarKrause2008 Thm 8.2), Dependencies lines, and explanatory forward pointers in 0.1
(to 3.1) and 1.1 (to 2.1 and 3.2). None of these is a use. No section order changes.

## RT-TensorTriangularGeometryDictionary~2b/C01 (small correction) — applied

8.1 Check: "Canonical actions need not come from End*(1)." → "The ring of a canonical action need
not be End*(1)." The rest of the Check is unchanged. By 8.1's definition every canonical action
factors through θ: R → End*(1). Here θ: H*(G, k) → Ĥ*(G, k) is not surjective, because
Ĥ⁻¹(G, k) = k.

## RT-TensorTriangularGeometryDictionary~2b/N01 (format note) — applied differently

Added the pointer to Scope and ownership's "Not stated." list, not to the 6.4 Remark: Scope is
where the README says what other roadmaps own. New bullet: "the existence, at every
prime and height n ≥ 2, of a T(n)-local spectrum that is not K(n)-local (BurklundHahnLevySchlank2023
Theorem A) … is the separation target of ChromaticHomotopyTheory, Part II".

Checked on main: ChromaticHomotopyTheory's Scope and ownership has the label
"**ChromaticHomotopyTheory, Part II.**" and states that target "at every prime and every n≥2".
BurklundHahnLevySchlank2023 Theorem A (line 98) is stated for every prime and every n + 1 ≥ 2. The
bullet adds no dependency edge: the depcheck counts are unchanged.

## RT-TensorTriangularGeometryDictionary~2b/N02 (format note) — applied

4.2(ii): "(for the powers of one invertible: of even degree)" → "(for the powers of one
invertible, for instance any s of even degree)". The item was reflowed. Since ε(2k, n) = ε_u^(2kn)
= 1, even degree suffices. With ε_u = 1, every homogeneous element is central. 4.1(iv)'s "S of
even degree" describes Balmer2010's own setting and stays.

## Checks run

- **Elaboration.** I ran `lake env lean packages/TensorTriangularGeometryDictionary/Suggested.lean`
  from the content checkout. It exited 0. The only output was four `declaration uses 'sorry'`
  warnings, at lines 114, 142, 162 and 180 (the four theorems).
- **Mechanical `#check`.** I put `#check @name` for all 7 declarations in one scratch copy and
  elaborated it once. The declarations are `IsThickTensorIdeal`, `Spc`, `spectralSpace_spc`,
  `CentralRing`, `exists_continuous_comparisonMap`, `exists_triangle_localizingClosure` and
  `localizingClosure_iff_triangEnvelope`. Each type keeps all its binders and agrees with its
  README statement. `localizingClosure_iff_triangEnvelope` still carries `[Nonempty ι]`. No type
  changed, since only a docstring was edited.
- **Dependency check** (the brief's command), on the edited README:

      depcheck: 35 roadmaps, 137 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. On the unedited README it gives the same line, so the
  Scope bullet naming ChromaticHomotopyTheory (on main) adds no edge.
- **Gate.** I ran it on a scratch git copy of README, `Suggested.lean` and `metadata.toml`
  (base = package at HEAD), after the last edit: `set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`.
- **Citation resolver** on the edited README found no missing cross-roadmap citation and no missing
  Lean name.
- **Line widths.** No added line exceeds 100 characters.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | GeneralAlgebraicKTheory §11.4a | yes, on main | yes | triangulated idempotent completion (unchanged citation) |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, at its open head (new roadmap) | yes | central localization of a triangulated category (unchanged) |
| 5.3(vi) | GeneralAlgebraicKTheory §11.4a | yes, on main | yes | Karoubi envelope of the quotient (unchanged) |
| 5.3 (Check) | EnhancedDerivedSheaves §E5:presentability.3 | yes, on main | yes | Verdier quotients and compactness (unchanged) |
| 8.1 | LocalizationOfDGCategories §0.3 | yes, at its open head | yes | graded centre `Z*(T)` (unchanged) |
| Scope (new bullet) | ChromaticHomotopyTheory, Scope and ownership (Part II) | yes, on main | yes | names the T(n)/K(n) separation at every prime and n ≥ 2 as its Part II target; a pointer, not a need |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1(i), original "unique" | J = ⟨0⟩, perfect ℚ-complexes | (⊗, α, λ, ρ, σ) and (⊗, α, −λ, −ρ, σ): triangle sides −(id ⊗ λ)α = −(ρ ⊗ id); identity functor with ε = −id_1 gives λ(−id) = −λ; λ_ℚ ≠ −λ_ℚ | false on the nose | restated up to unique iso |
| 4.1(i), repaired | same witness; J = K; 𝔽₂ coefficients | comparison (id, μ = id, ε = −id_1), forced by compatibility with q; K/K = 0, every structure map is 0, one structure; over 𝔽₂, λ = −λ, the two structures coincide | holds | none |
| 4.1 new Check | perfect ℚ-complexes | as in the first row; the shift squares of −λ are the negatives of those of λ (Σ additive) | holds | Check added |
| 4.2(ii) "for instance even degree" | M = ℤ, ε = ε_u^(mn); ε_u = 1; ε_u = −1, char ≠ 2, s odd | ε(2k, n) = 1, central; ε_u = 1: every s central; s odd with odd r ≠ 0: rs = −sr, not central | sufficient, not necessary, as now worded | wording |
| 4.2 *Needs:* | uses in (ii) | D(s), D(s²) = D(s): 0.1(i); U(cone s²) = U(cone s): 3.1(ii) | both earlier; no cycle | Needs extended |
| 5.3(iv) sentence | R = ∅; R = {0}; R ∋ r ≠ 0 | `triangEnvelope ⊥ = ⊥` (scratch proof); Loc⟨∅⟩ = zero objects; R = {0}: both sides the zero objects; nonempty R: envelope = thick closure by `triangEnvelope_le_iff` and the `[P.Nonempty]` instance | holds | sentence added |
| 5.3 Check R = ∅ | T = 0; D(ℤ) | thick closure of ∅ = {0} ≠ ∅ = envelope in both | holds | clause added |
| 7.2 Remarks need 6.4 | telescope property in the Remarks | defined in 6.4; 6.4 < 7.2 | no cycle | Needs extended |
| 8.1 Remark needs 3.2, 7.1 | ρ_φ, Balmer–Favi support | defined in 3.2 and 7.1; 8.2 forward, marked "below" | no cycle | Needs extended |
| 8.1 Check reworded | kG, char k divides \|G\|; G = C_p, k = 𝔽_p | H⁻¹ = 0, Ĥ⁻¹(C_p, 𝔽_p) = ker N / I = 𝔽_p; θ: H* → Ĥ* not onto | holds | wording |
| Scope bullet (BHLS) | p = 2, n = 2; n = 1 excluded | Theorem A for n + 1 ≥ 2 at every prime; height 1: T(1) and K(1) agree | matches ChromaticHomotopyTheory's Part II target | bullet added |

## For the maintainer

- No Lean name changed, was added or was removed. No section id changed. Other roadmaps cite
  nothing that changed.
- The new Scope bullet points at ChromaticHomotopyTheory (on main) as the owner of the
  telescope-separation target. It is a pointer, not a supplier, and it adds no dependency edge.
- Ownership against open pull requests: I introduced no new construction. The repairs restate
  existing items and add one pointer to a roadmap on main.
- The review texts contain no instructions addressed to the repairer.
