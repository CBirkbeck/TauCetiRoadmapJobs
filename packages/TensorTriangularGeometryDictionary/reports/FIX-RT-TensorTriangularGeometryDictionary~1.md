# Repair report: FIX-RT-TensorTriangularGeometryDictionary~1

Both reviews raise the same blocking finding (F01): the graded ring of a monoid-graded family after
restriction to U(cone s), README 4.2(ii). It holds and is settled once below. Every small
correction and format note of the two reviews also has its own section. Files changed:
`packages/TensorTriangularGeometryDictionary/README.md`, `Suggested.lean` (module docstring only)
and `sources.toml`. `additions.json`, `additions/`, `design/plan.json` and `metadata.toml` are
unchanged.

## RT-TensorTriangularGeometryDictionary~1a/F01, RT-TensorTriangularGeometryDictionary~1b/F01 (P2) — applied

4.2(ii): "its graded central ring is R•_φ[1/s]" → the ring of q_U ∘ φ is, in degree m ∈ M,
colim_k Hom(1, φ(m + k|s|)) along s. This is R•_φ[1/s] when |s| is invertible in M, and its part in
the degrees of M when M is cancellative (BalmerGallauer2025 Def 14.9, Construction 14.12). Added
the witness as a negative-control Check.

Evidence the finding holds: Balmer2010 Lemma 6.9 (Balmer2010 line 1091) is for the ℤ-graded ring of
the powers of one invertible u. BalmerGallauer2025 Construction 14.12 (BalmerGallauer2025 line 2830,
printed p. 54) takes the twist-zero part of the localized ring. Witness: the constant family on ℕ
over a field k, s = t. Then cone(t) = 0, K(U) = K, and the ring is k[t], not k[t, t⁻¹].

Where the reviewers' wording differs: review b's "the degree-m part of R•_φ[1/s] when M is
cancellative" is the clause I kept. Review a's "all of R•_φ[1/s] when |s| is invertible in M" is
kept too. For a non-cancellative M, "the part of R•_φ[1/s] in the degrees of M" is not well defined,
because M → M[−|s|] need not be injective. So for general M the text states only the colimit
formula, which holds for every M.

Pattern search (`[1/s]`, `S⁻¹R`, `Lemma 6.9`, `6.10`, every use of 4.2): 4.1(iv)'s "S⁻¹R" is about
central 2-rings. Those are closed under duals and graded by a group, so 4.1(iv) is unaffected. The
4.2 Check with ℤ[1/p] uses the trivial monoid, where |s| = 0 is invertible. 6.3(iii) cites 4.2 only
for K(U). No other occurrence. `Suggested.lean` does not state 4.2. Its docstring names 4.2 as not
statable and does not mention the ring.

## RT-TensorTriangularGeometryDictionary~1a/C01, RT-TensorTriangularGeometryDictionary~1b/C01 (small correction) — applied

6.4 Remark: "finite acyclics are … type at least n + 1 (GeneralAlgebraicKTheoryPartII §4.6)" → that
follows from ⟨E(n)⟩ = ⟨K(0) ∨ ⋯ ∨ K(n)⟩ and the definition of type (BordismFormalGroups §6.3), and
these spectra generate ker L_n^(p,f) (GeneralAlgebraicKTheoryPartII §4.6). §6.3 was added to 6.4's
*Needs:*, Dependencies, the BordismFormalGroups supplier list and the Scope bullet.

## RT-TensorTriangularGeometryDictionary~1a/C02 (small correction) — applied

`Suggested.lean` docstring, central-localization bullet: "needs its tensor-triangulated structure"
→ `Spc` needs one type with both a pretriangulation and a monoidal structure. At the pins the
pretriangulation is on `MorphismProperty.Localization`, the monoidal structure on the shiftless
synonym `LocalizedMonoidal`, and `trW` has no `IsMonoidal` instance. "As tensor-triangulated
categories" also needs `CommShift₂Int`.

I tested this at the pin in a scratch file. `Pretriangulated P.trW.Localization` synthesizes, and
so does `MonoidalCategory (LocalizedMonoidal P.trW.Q P.trW (Iso.refl _))`.
`HasShift (LocalizedMonoidal …) ℤ` fails with "failed to synthesize". A grep for `trW` together with
`Monoidal` finds nothing in Mathlib or Tau Ceti.

## RT-TensorTriangularGeometryDictionary~1b/C02 (small correction) — applied

1.1 Check: "the homotopy category … is a tt-category, and the symmetry … is −1 (§E5:abstract.4)" →
the homotopy category has the structure of the first item, by §E5:abstract.4's stable monoidal
comparison. For `D∞(O)`, that section's Check gives the sign −1, in agreement with (ii). The
EnhancedDerivedSheaves supplier entry now reads the same way.

## RT-TensorTriangularGeometryDictionary~1b/C03 (small correction) — applied

3.2 Check on G-families: removed "injective on isomorphism classes". Added the reason the
equivalence holds: g ↦ φ(g), with Hom(φ(g), φ(h)) ≅ Hom(1, φ(h − g)), is fully faithful onto the
replete image. The constant family on ℤ is an instance, and both sides there are equivalent to
{1}, with ring R_K.

## RT-TensorTriangularGeometryDictionary~1b/N01 (format note) — applied

Added 0.2 to the *Needs:* line of 4.1 and to its Dependencies line. 4.1 uses 0.2(iv), the
homogeneous multiplicative systems and the calculus of fractions.

## RT-TensorTriangularGeometryDictionary~1b/N02 (format note) — applied

Summary, third headline: "closed under suspension" → "closed under suspension and desuspension", as
in 5.3. The bullet was reflowed.

## RT-TensorTriangularGeometryDictionary~1a/N01, RT-TensorTriangularGeometryDictionary~1b/N03 (format note) — not actionable in this package: a board package carries the supplier unit alone, not lines of the supplier's References list

The note is true: DGAInfinity's `## References` has no Neeman entry. But a package addition is the
unit `additions/compact-objects-thick.md` and nothing else. The unit already gives Neeman's full
citation inline, with the locator this README gives (Def 0.2, p. 548). The reference-list line
belongs to the port of the unit into DGAInfinity.

## Checks run

- **Elaboration.** `lake env lean packages/TensorTriangularGeometryDictionary/Suggested.lean`, run
  from the content checkout, exited 0. The only output was four `declaration uses 'sorry'`
  warnings, at lines 114, 142, 162 and 178 (the four theorems).
- **Mechanical `#check`.** I appended `#check @name` for all 7 declarations (`IsThickTensorIdeal`,
  `Spc`, `spectralSpace_spc`, `CentralRing`, `exists_continuous_comparisonMap`,
  `exists_triangle_localizingClosure`, `localizingClosure_iff_triangEnvelope`) to a scratch copy and
  elaborated it once. Each elaborated type keeps all its binders and agrees with its README
  statement. Nothing changed, as expected: no declaration was edited, only the module docstring.
- **Dependency check** (the brief's command):

      depcheck: 34 roadmaps, 132 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The new BordismFormalGroups §6.3 citation goes to a roadmap
  already cited, so there is no new edge.
- **Gate.** Run on a scratch git copy of README, `Suggested.lean` and `metadata.toml`, after the last
  reflow: `set_option=0 … depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0
  source-material=0 OK`.
- **Citation resolver** on the changed README: no cross-roadmap citation and no Lean name was found
  missing.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 (Remark) | BordismFormalGroups §6.3 | yes, on main | yes | type = least height with K(n)_*X ≠ 0; `⟨E(n)⟩=⟨K(0)∨⋯∨K(n)⟩` (Theorem 7.3.2(d)) |
| 6.4 (Remark) | BordismFormalGroups §6.4 | yes, on main | yes | Hopkins–Ravenel smashing theorem (unchanged) |
| 6.4 (Remark) | GeneralAlgebraicKTheoryPartII §4.6 | yes, on main | yes | ker L_n^(p,f) generated by finite p-primary spectra of type ≥ n + 1 |
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, on main | yes | stable monoidal comparison (first item of 1.1); sign −1 is the Check of its `D∞(O)` item |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2(ii) colimit formula | M = ℕ, constant family over k, s = t | Hom(1, φ(m + k)) = k, multiplication by t bijective, so colim = k·tᵐ in each degree m ≥ 0: ring k[t] | holds; R•_φ[1/t] = k[t, t⁻¹] is not the answer | negative-control Check added |
| 4.2(ii), \|s\| invertible | M = ℤ, powers of u, s of even degree | colim over k of R_(m + k\|s\|) = degree-m part of R•[1/s] | agrees with Balmer2010 Lemma 6.9 | none |
| 4.2(ii), trivial monoid | perfect ℤ-complexes, s = p | colim of ℤ under multiplication by p = ℤ[1/p] | agrees with the ℤ[1/p] Check | none |
| 4.2(ii), cancellative | M = ℤ × ℕ^N (BalmerGallauer2025) | degrees ℤ × {0} of S⁻¹H•• = O•_G(H) | agrees with Construction 14.12 | none |
| 4.2(ii), s = 0 | zero morphism 1 → φ(m) | U(cone 0) = ∅ since 1 ∉ P; K(∅) = 0; colim along 0 is 0; R[1/0] = 0 | holds | none |
| 4.2(ii), non-cancellative M | M = {0, 1} with 1 + 1 = 1, φ constant at 1, s = e of degree 1 | colim gives k in degrees 0 and 1, so ring k ⊕ k·e = R•_φ, as K(U) = K; R•_φ[1/e] = k, since an invertible idempotent e equals 1 | colimit formula right; "R•_φ[1/s]" would be wrong; text claims R[1/s] only for \|s\| invertible or M cancellative | none |
| 4.2(ii), K = 0 | zero category | every ring 0 on both sides | holds | none |
| 6.4 Remark, finite E(n)-acyclics | n = 0; n = 1 with S/p and the cofibre of a v₁ self-map | n = 0: type ≥ 1 = finite torsion spectra, kernel of rationalization; S/p: K(1)_* ≠ 0, not E(1)-acyclic, type 1; v₁-cofibre: K(0)_* = K(1)_* = 0, type 2, E(1)-acyclic | holds | citation added |
| 1.1 Check (reworded) | `D∞(ℤ)`, ℤ[1] ⊗ ℤ[1] | symmetry −1 = ε_(Σ1) of (ii) | holds | none |
| 3.2 Check without injectivity | constant family φ(n) = 1 on ℤ | companion 2-ring: all objects isomorphic through tʰ⁻ᵍ, Hom = R_K; replete image of 1 ≃ {1}; Spec^h(R_K[t, t⁻¹]) = Spec R_K = Spec({1}) | equivalence and ρ agreement hold | hypothesis dropped |
| Summary, Σ^(±1) | R = {Σⁿℤ/p : n ∈ ℤ} in D(ℤ) | closed under both shifts; matches 5.3 | holds | wording aligned |
| Docstring claim | scratch file at the pin | `Pretriangulated P.trW.Localization`: found; `MonoidalCategory (LocalizedMonoidal …)`: found; `HasShift (LocalizedMonoidal …) ℤ`: not synthesized; no `IsMonoidal` for `trW` (grep) | claim true at the pins | none |

## For the maintainer

- No Lean name changed, was added or was removed. No id changed. Other roadmaps cite nothing that
  changed.
- Review a's question for the author asks whether 4.1(i) could be stated by moving Mathlib's
  pretriangulation onto `LocalizedMonoidal` with `inferInstanceAs`. I did not do it. That would need
  hand-moved shift, zero-object, additivity and pretriangulation instances on the synonym, plus a
  `MorphismProperty.IsMonoidal` hypothesis or proof for `trW`. The docstring now says exactly this.
  Whether that counts as a short statement or an ad hoc encoding is for a human to decide.
- DGAInfinity's References list wants a Neeman entry when the §5.6 unit is ported (see the format
  note above).
- Ownership: I added no new construction. The only new citation is BordismFormalGroups §6.3, a
  roadmap on main this README already cites.
- The review texts contain no instructions addressed to the repairer.
