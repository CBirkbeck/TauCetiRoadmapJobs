Triage (claude) of REPORT-SpecialFunctionsTheta~2 at aa9bcef
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsTheta/Suggested.lean` (Layer 7,
lines 306–309) defines

    def siegelUpperHalfSpace (ι : Type*) [Fintype ι] : Set (Matrix ι ι ℂ) :=
      {Ω | Ωᵀ = Ω ∧ (Ω.map Complex.im).PosDef}

and the file header says the definitions are roadmap-local copies of the definitions the README
pins. `TauCetiRoadmap/SpecialFunctionsTheta/README.md` makes this a planned Tau Ceti declaration:
the conventions bullet **Names** (README lines 90–94) says the names "live in the Tau Ceti
namespace" and lists `siegelUpperHalfSpace ι`; the genus-`g` convention (README line 131) has
every statement needing convergence carry `Ω ∈ siegelUpperHalfSpace ι`; and 7.1 (README line 840)
lists `siegelUpperHalfSpace ι` as its first item. So the roadmap plans a new definition
`TauCeti.siegelUpperHalfSpace ι`. The roadmap text at main is the same as at the commit the
reporter read (only `PROGRESS.md`, `STATUS.md` and `metadata.toml` differ).

**Read in the pinned Tau Ceti (rev `f98bd9c3c208`).**
`TauCeti/Analysis/Complex/SiegelUpperHalfSpace.lean`, line 123:

    def SiegelUpperHalfSpace (g : ℕ) : Set (Matrix (Fin g) (Fin g) ℂ) :=
      {Ω | Ωᵀ = Ω ∧ (Ω.map Complex.im).PosDef}

The body is character for character that of the roadmap's definition, so at `ι = Fin g` the two
sets are the same term. The same file has `mem_siegelUpperHalfSpace_iff` (by `Iff.rfl`),
`SiegelUpperHalfSpace.transpose_eq`, `SiegelUpperHalfSpace.posDef_im`, and the actions of
`GSp⁺_{2g}(ℝ)` and of `Matrix.symplecticGroup (Fin g) ℤ` on this set. The file entered Tau Ceti on
2026-11-25; the roadmap's README and `Suggested.lean` were last changed on 2026-11-20. The
roadmap therefore predates the declaration and has not been reconciled with it: its paragraph
**Neighbouring statements** (README lines 1128–1132) compares `siegelUpperHalfSpace ι` only with
the subtypes of SiegelModularForms 0.3 and MetaplecticAutomorphicForms 8.10 and says nothing of
the pinned library's own `Set`-valued definition. The pinned Tau Ceti has no declaration named
`siegelUpperHalfSpace` and no Riemann theta function.

**Why this is a defect and not a permitted choice.** The index type `ι` is a legitimate
generality (the genus-one pin `riemannTheta_unique_eq` uses `ι = Unit`), and that part is the
roadmap's to choose. What is not a choice is planning, in the `TauCeti` namespace, a second
definition of an object the pinned library already has, under a name differing only in the case
of its first letter, without naming the existing one: a Tau Ceti declaration is existing work to
build on. The report is right in substance; its classification as a stale name is loose (the
roadmap's name was never a Tau Ceti name; the object acquired an owner after the roadmap was
written), and the correction below is stated accordingly.

**The two pins the report names, checked by hand.**

- `summable_norm_riemannThetaCharTerm` uses of the membership only that
  `x ⬝ᵥ (Im Ω) x > 0` for real `x ≠ 0`: the norm of the term is
  `exp(−π (n+a)·Im Ω (n+a) − 2π (n+a)·Im z)`, bounded by a Gaussian once the form of `Im Ω` is
  bounded below by `c‖x‖²`, `c > 0`. Symmetry of `Ω` is not used.
- `riemannTheta_add_lattice` uses only `Ωᵀm′ = Ωm′`: with `N = n + m′`,
  `n·Ωn + 2n·Ωm′ = N·ΩN − m′·Ωm′ + (n·Ωm′ − m′·Ωn)`, the bracket vanishes because
  `m′·Ωn = (Ωᵀm′)·n`, the term `2πi n·m` is an integer multiple of `2πi`, and
  `2πi n·z = 2πi N·z − 2πi m′·z`; reindexing `n ↦ n + m′` is a bijection of `ℤ^g`, so the
  identity of `tsum`s holds with no convergence hypothesis. Positivity is not used.

So both pins are true as stated and are instances of statements with weaker hypotheses.

**Read in the linked pull requests (as data).** In the diff of Tau Ceti pull request 57523, the
file `TauCeti/Analysis/SpecialFunctions/RiemannTheta/Basic.lean` states, for
`{ι : Type*} [Fintype ι]`, `summable_norm_riemannThetaCharTerm` with hypothesis
`∀ x : ι → ℝ, x ≠ 0 → 0 < x ⬝ᵥ (Ω.map Complex.im *ᵥ x)` and `riemannTheta_add_lattice` with
hypothesis `Ωᵀ *ᵥ intVec m' = Ω *ᵥ intVec m'`; the definitions `riemannThetaCharTerm`,
`riemannThetaChar`, `riemannTheta` and the conclusions agree with the pins, and the proofs shown
contain no `sorry`. It adds no definition of the Siegel set and refers to
`TauCeti.SiegelUpperHalfSpace g` in its module docstring. Pull request 62696
(`TauCeti/Analysis/SpecialFunctions/RiemannTheta/Parity.lean`) states the parity results,
including `card_even_riemannThetaChar`, with the same positivity hypothesis and no Siegel set. I
did not build either file. Taken from the reporter only: that the pins at `ι = Fin g` are closed
by the two one-line terms quoted in the account (plausible from the statements above, since
`Matrix.PosDef.dotProduct_mulVec_pos` and `hΩ.1` supply exactly these hypotheses, but not
elaborated here).

**Not examined.** Whether the remaining Layer 7 pins (`existsUnique_eq_sum_riemannThetaChar`,
`riemannTheta_mul_four`, `riemannTheta_symplectic`) hold under weaker hypotheses than membership.
Two open roadmap pull requests (7627, 8205) carry this folder with the same text; neither changes
the definition.

## Correction

The roadmap should not plan a second Siegel set. Layer 7 keeps its finite index type `ι` and all
its targets; the items below are restated, none is removed.

1. Conventions, bullet **Names**, `TauCetiRoadmap/SpecialFunctionsTheta/README.md` (lines 90–94
   and 126–131): remove `siegelUpperHalfSpace ι` from the names this roadmap adds. State instead
   that the Siegel upper half-space is Tau Ceti's `TauCeti.SiegelUpperHalfSpace g`
   (`TauCeti/Analysis/Complex/SiegelUpperHalfSpace.lean`), a `Set` of matrices over `Fin g`, and
   that the genus-`g` statements of this roadmap, being over an arbitrary finite `ι`, carry the
   two conditions that define membership, `Ωᵀ = Ω` and `(Ω.map im).PosDef`, written out (or the
   part of them a statement uses); at `ι = Fin g` these are `Ω ∈ TauCeti.SiegelUpperHalfSpace g`
   by `TauCeti.mem_siegelUpperHalfSpace_iff`.

2. Layer 7, 7.1, `TauCetiRoadmap/SpecialFunctionsTheta/README.md` (line 840): restate the first
   item as the domain condition rather than a new definition: `Ω : Matrix ι ι ℂ` symmetric with
   `(Ω.map im).PosDef`, which for `ι = Fin g` is membership in `TauCeti.SiegelUpperHalfSpace g`.
   The convergence item of 7.1 holds whenever the quadratic form of `Im Ω` is positive on nonzero
   real vectors, and the quasi-periodicity of 7.2 whenever `Ωᵀm′ = Ωm′`; the items may say so.

3. **Neighbouring statements**, `TauCetiRoadmap/SpecialFunctionsTheta/README.md` (lines
   1128–1132): replace the sentence that `siegelUpperHalfSpace ι` is the underlying set kept over
   a finite type by one naming `TauCeti.SiegelUpperHalfSpace g` as the existing set that this
   roadmap uses at `ι = Fin g`, with the comparison to SiegelModularForms 0.3 and
   MetaplecticAutomorphicForms 8.10 unchanged.

4. Layer 7, `TauCetiRoadmap/SpecialFunctionsTheta/Suggested.lean`: delete the local
   `def siegelUpperHalfSpace` and restate the pins that mention it with explicit hypotheses:
   - `summable_norm_riemannThetaCharTerm`:
     `(hΩ : ∀ x : ι → ℝ, x ≠ 0 → 0 < x ⬝ᵥ (Ω.map Complex.im *ᵥ x))`;
   - `riemannTheta_add_lattice`: `(hshift : Ωᵀ *ᵥ intVec m' = Ω *ᵥ intVec m')`;
   - `card_even_riemannThetaChar`, `existsUnique_eq_sum_riemannThetaChar`,
     `riemannTheta_mul_four`: `(hΩ : Ωᵀ = Ω ∧ (Ω.map Complex.im).PosDef)`, or the part used;
   - `riemannTheta_symplectic`: the set `{Ω | Ωᵀ = Ω ∧ (Ω.map Complex.im).PosDef}` written out in
     `ContinuousOn` and in the quantifier and conclusion.

   The first two forms are those of `TauCeti.summable_norm_riemannThetaCharTerm` and
   `TauCeti.riemannTheta_add_lattice` as merged. The file header's list of roadmap-local copies
   needs no change, since it does not name the Siegel set.

An alternative a person may prefer, which is a change to Tau Ceti rather than to the roadmap:
generalise `TauCeti.SiegelUpperHalfSpace` to a finite index type and have Layer 7 use it; the
roadmap would then cite that declaration and still add no definition of its own.
