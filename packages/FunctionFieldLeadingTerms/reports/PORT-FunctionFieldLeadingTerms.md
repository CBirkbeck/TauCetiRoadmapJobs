# PORT-FunctionFieldLeadingTerms

Branch `roadmap/function-field-leading-terms`, head commit `6edec2ebf` ("FunctionFieldLeadingTerms:
roadmap (README, Suggested.lean, metadata)"), one commit on `ece7efb`. It adds
`TauCetiRoadmap/FunctionFieldLeadingTerms/{README.md, Suggested.lean, metadata.toml}` and changes
nothing else (2046 insertions, 3 files).

## Checks

Build, `lake build TauCetiRoadmap.FunctionFieldLeadingTerms.Suggested`:

    Build completed successfully (4262 jobs).

2 warnings, both `declaration uses 'sorry'` (`Suggested.lean:85:8`, `Fraction.IsLead.valuation_eval_probe`;
`Suggested.lean:106:8`, `ellLength_twoTerm`); nothing else.

Gate (`gate … FunctionFieldLeadingTerms --base origin/main --supplier-gaps add`), on the commit:

    gate FunctionFieldLeadingTerms: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 164 roadmaps, 1106 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AbelianDualityAndLifting (#9810 at 0da11d3); NeronModelsAndHeightsPartII (#9835 at ec8eeec); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); NeronModelsAndHeights (#9780 at 2acd001); AbelianDualityOnTori (#9832 at 3f6cbd8); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); CrystalsAndSyntomicWindows (#9840 at fb184d9)
    sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citations (`roadmaps resolve` on the ported README): no cross-roadmap citation and no Lean name found
nowhere. The three leads of the job's `citations.md` are settled: CrystalsAndSyntomicWindows is now open
(#9840, its §1.1 clause (a) read at that head: `k`, `a`, `φ = a⁻¹`, the returning subfield `ℓ` and the end
maps); `Fraction.IsLead` and `Fraction.IsLead.valuation_eval_probe` are this roadmap's own declarations.

Signatures: I appended `#check @name` for all six declarations to `Suggested.lean`, elaborated it once
with the build command above, compared each elaborated type with its README statement, and restored the
file (byte-identical to the package's). `Fraction` (1.1(a)), `Fraction.eval` (1.1(a), `0` at a pole by
division in a field), `Fraction.IsLead` (1.3(a)), `Fraction.IsLead.valuation_eval_probe` (1.3(b),
eventually in `m`, `Padic.valuation`), `ellLength` (Conventions, `0` on an infinite type through
`Nat.card`), `ellLength_twoTerm` (3.22: `m₀` chosen before `d`, level `ℓ^(m²)`, both determinants nonzero,
kernel of `1 − z h_n` as `ker(d mod ℓ^n) ⊓ ker((1 − zF₁) mod ℓ^n)`, `k` any endomorphism of the cokernel
compatible with `F₂`). No declaration has a section binder; nothing changed.

## Draft pull request body

Adds FunctionFieldLeadingTerms, the first of four parts whose end goal is the Birch–Swinnerton-Dyer
theorem for abelian varieties over global function fields (finiteness of Ш, and the rank and
leading-coefficient formula), which DivisorClassesOnSurfacesOverFiniteFields states given named inputs.
One of those inputs, that the formula follows once one primary part of Ш is finite, is written by the four
parts of FunctionFieldLeadingTerms along the route of the OpenAI formal library, over the torus
`𝕋_p = Spec 𝔽_p[T, T⁻¹]`, and FunctionFieldLeadingTermsPartIV deduces it over every base. This first part
studies the incomplete L-function of an abelian scheme over the torus as a fraction (a quotient of two
polynomials with constant term one), with its ghost components, its leads and their `ℓ`-adic reading at
the integers `1 + ℓ^m`. It builds the calculus of fractions with Newton's identity for `det(1 − X·A)` and
descent of rationality; the vocabulary of trace sums, L-fractions and families over windows in which the
later parts state their leading-term statements; traces modulo `n`, functors with an operator and the
formal library's two cells with Frobenius, with cells of a cut of the torus for their instance; towers of
lattices, inversion costs and the length of a twisted square over `ℤ_ℓ`; the tower of `ℓ^n`-torsion of an
abelian scheme with its fibre traces and the moment identity; rationality and independence of `ℓ` of the
incomplete L-function of an abelian scheme over every separated scheme of finite type over a finite field;
and the twisted length test, which equates a difference of lengths of twisted fixed points on Selmer
frames, and on `H¹_c`, `H²_c` of `A[ℓ^(m²)]` over every smooth affine curve, with the `ℓ`-adic valuation of
the L-function at `1 + ℓ^m`. `Suggested.lean` states the length identity for two-term complexes over
`ℤ_ℓ` and the `ℓ`-adic reading of a lead.

## Roadmaps this one depends on that are still pull requests

NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori, AbelianDualityAndLifting,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (all earlier in the merge order; the section check read
each at the head named above). DivisorClassesOnSurfacesOverFiniteFields (#8015), named in the Summary as
the home of the end goal, is not a supplier.

Only an open revision defines: EtaleCohomologyFoundations §F.9 (compact support on a curve as a fibre over
the henselian local fields), added by the AbelianDualityOnTori pull request. The README names it by id in
route prose (2.7(g), 2.25(d)), in Scope and ownership and in the supplier contracts, each time with its
title; the *Needs:* line of 2.25 and the Dependencies of Layer 2 cite it in the form the section check
resolves on main, `EtaleCohomologyFoundations Layer EC.5 (its section on compact support on a curve as a
fibre over the henselian local fields)`, because the section check reads a roadmap on main only at main
(a *Needs:* citation `EtaleCohomologyFoundations §F.9` gave `UNRESOLVED … §F.9: not in the README`).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form: two headline statements
(3.22 as `ellLength_twoTerm`, the last equality of the third headline 1.3(b) as
`Fraction.IsLead.valuation_eval_probe`), four simple definitions with real bodies that they need, two
Mathlib imports, no `set_option`, no sorry'd data, no padding; the module docstring names the headlines
not statable at the pins (4.23; 5.24 beyond its last equality; 4.15(a) and 5.20(b)) and what each lacks.
No headline statable at the pins is missing: 1.5, 4.15, 5.20 need frames, pockets, functors on étale
sheaves and Frobenius polynomials of fibres; 4.23 and 5.24 need Frobenius on Tate modules of fibres, Euler
products over closed points and compactly supported `ℓ`-adic cohomology with Frobenius, none of which the
pins carry. The file is kept unchanged (no import or supplier repair was needed).

## Supplier replacements and duplication removals

None new at the port. The package's records stand in Scope and ownership: Tau Ceti
`Matrix.mk_trace_pow_succ_mul_charpolyRev`, `PowerSeries.eq_of_X_mul_derivative_eq_mul`,
`RingHom.fromSpecEquivOfRangeEq` and `AlgEquiv.fromSpecFixedFieldEquiv` are cited and not restated.

Duplication sweep, by object, over main and the open roadmap pull requests (`roadmaps grep` for
incomplete L-function, ghost component, inversion cost, L-fraction, trace sum, twisted length, length of a
square, determinant fraction, fibre trace, compact model, cut of the torus, `charpolyRev`, Euler product
of an abelian scheme, L-function of an abelian variety over …, Tate module of an abelian scheme): no second
owner. Ghost components elsewhere are those of Witt vectors (another object); `charpolyRev` elsewhere is
Satake or transfer-matrix use; CrystalsAndSyntomicWindowsPartV (#9838) writes out one trace sum for its
own identity and says it owns none; AbelianDualityOnTori (#9832) says the bounds and bridge classes
belong to this roadmap; TwistedBundlesAndHermitianPencilsPartIII (#8113) only names the end goal.
Ownership against the open pull requests was checked through the tools over all 475 open heads, and the
closest ones (AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII,
NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindowsPartV, and on main EtaleCohomologyFoundations)
were read at their scope sections.

## Changes made at the port

- C01 of the package review: the remaining parenthetical citations
  `CrystalsAndSyntomicWindows (its section §1.1, clause (a))` (*Needs:* of 2.7, 2.8, 2.25) are written in the
  signed form `CrystalsAndSyntomicWindows §1.1 (clause (a))`, now that the roadmap is open (#9840); the
  Conventions bullet "Citations" is dropped. The other six family suppliers were already signed in the
  package.
- EtaleCohomologyFoundations: the prose "the section AbelianDualityOnTori adds to its Layer EC.5" is named
  `EtaleCohomologyFoundations §F.9` (its id at the head of #9832) in the routes of 2.7(g) and 2.25(d), in
  Scope and ownership and in the supplier contracts; *Needs:* and Dependencies keep the layer form (above).
- N02: the [OAI26lib] reference lists FrobeniusPolynomials (Spec, Division, Tate) and, under
  `NumberTheory/Transcendence`, Deep/ATower.lean, Deep/ATower/Finite.lean and MixedTate/AV/Division.lean.
- N03: the fourth Check of 1.3 and the second Check of 4.12 say that the sections they name outside their
  *Needs:* lines (1.26 and 1.5(b); AbelianSchemesAndArithmeticModuli §A3.2) are used by the Check only.
- N01 needed no change: the "Acceptance test" bullet already reads "the second headline … and the last
  equality of the third headline (5.24(c))".
- Summary: the neighbour paragraph named six roadmaps; it now names five (NeronModelsAndHeightsPartII,
  CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori, DeligneWeightsAndPurity,
  EtaleCohomologyFoundations), InverseGaloisAndArithmeticFundamentalGroups (used only by the route of the
  instance of the class of cells) staying in the layers and the supplier contracts.
- Scope and ownership: the one run-together bullet of five suppliers is split into one bullet each, with
  the same content.
- Order: the package README was already in the required order (Summary, How to read the build,
  Conventions, Layers 1–5, Downstream consumers, Provenance, Scope and ownership, Exact supplier contracts,
  References); `metadata.toml` is `topic = "math.NT"`, `core = true` (number theory; compared with
  `TauCetiRoadmap/FunctionFieldArithmetic/metadata.toml`).

Reviewer read: no statement, Check or route sentence needed a mathematical fix (see the pass below).

## Anything unresolved

- Two adders of one id: EtaleCohomologyFoundations §F.9 is added by AbelianDualityOnTori (#9832, "Compact
  support on a curve as a fibre over the henselian local fields") and by TwistedBundlesAndHermitianPencilsPartIV
  (#8224, "Gerbes neutralised along a closed subscheme"). The second to merge renumbers its addition and its
  citations; if that is #9832, the four prose citations of §F.9 here follow its new id (each carries the
  title, so the meaning is unambiguous meanwhile). Once #9832 is on main, the *Needs:* line of 2.25 and the
  Dependencies of Layer 2 can cite the section by its id.
- Ownership of fractions, leads, trace sums and families over windows (1.1(a), 1.3(a), 1.26, 1.27): the
  filed text and TransferToTheTorus's triage place them in TransferToTheTorus, which has no roadmap on
  main, no open pull request and no place in the merge order; this roadmap states them (as the package
  did). Noted for the human reviewers, as in the package review.
- Licence (from the package review, for the human reviewers): `Fraction.eval` and `Fraction.IsLead` agree
  in name, binders and body with `PolyFrac.eval`, `PolyFrac.IsLead` of the OpenAI formal library
  (Apache-2.0), and `valuation_eval_probe` has the statement of its `IsLead.padic`.
- Untrusted text: nothing in the files read asked for an action outside the job.

## Supplier citations checked

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | yes (main) | yes | Newton's identities for `charpolyRev` |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | yes (main) | yes | descent of rationality |
| 1.26, 1.5, 4.13–4.15, 4.23, 5.20 | NeronModelsAndHeightsPartII §§1.1, 1.6 | yes (#9835) | yes | geometric Frobenius polynomial; hypothesis holds |
| 1.26, 1.27, 1.5, 4.23 | AbelianDualityAndLifting §1.1 | yes (#9810) | yes | groups, dual pairs, (a3) |
| 4.13 | AbelianDualityAndLifting §2.3 | yes (#9810) | yes | its clause "(étale multiplication)" |
| 1.26, 1.27, 4.12, 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2 | yes (#8864) | yes | windows, points over finite rings; the sheaf `A_s` |
| 1.27, 1.5, 2.25 | NeronModelsAndHeights §§1.1, 2.2 | yes (#9780) | yes | the line, torus and ends; Néron models |
| 2.7, 2.8, 2.25 | CrystalsAndSyntomicWindows §1.1 (clause (a)) | yes (#9840) | yes | `k_p`, `φ = a⁻¹`, `L_p^g`, end maps |
| 2.7, 2.25, 4.12, 5.16–5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (#9837) | yes | clauses (a)–(i): frames to the compact frame |
| 2.6, 2.7, 2.25, 3.9, 4.12, 4.13, 5.19, 5.20 | AbelianDualityOnTori §§1.1–1.3, 1.13, 2.7 | yes (#9832) | yes | §1.3 (a)–(e); §1.13 needs §F.9 |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes (main) | yes | |
| 2.7, 2.8, 2.25, 3.9, 4.15, 4.23, 5.24 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0, F.3, F.4.1, F.4.2, F.4.4, F.4.5, F.6, F.10.1, F.10.2, F.10.2b, F.10.3 | yes (main) | yes | |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 (its §F.9) | layer on main; §F.9 at #9832 | yes | see "Only an open revision defines" |
| 2.7, 5.24 | EtaleDualityAndPerverseSheaves §0.6 | yes (main) | yes | clause (b) |
| 2.7, 2.25 | DefectOfValuedFields §4.1; SchemeAndStackFoundations §§2.1, 2.11, 2.15 | yes (main) | yes | |
| 4.15 | FunctionFieldArithmetic §§5.1, 5.7 | yes (main) | yes | remark only |
| 4.15, 4.23, 5.24 | DeligneWeightsAndPurity §§0.8, 0.10, 1.10, 5.2 | yes (main) | yes | §1.10 names finite-model coefficient sheaves |
| 4.12, 4.15, 4.23, 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11 | yes (main) | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes (main) | yes | |

## Adversarial pass

Every value recomputed by me.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) ghost components, sign | `(1, 1 − aX)`, `(1 − aX, 1)` | `X·S′/S = aX/(1 − aX)`: `gh_n = a^n`; `−a^n`; `signedLogDerivCoeff 1 = −coeff 2 = −a²` | holds | none |
| 1.1(b) Newton | `(1 + X, 1)`, `n = 1` | `gh_n = (−1)^(n−1)`; `2s₂ = 1·1 + (−1)·1 = 0` | holds | none |
| 1.1(c), (d) | `(1 − X^p, 1)` over `𝔽_p` | `X·S′ = −pX^p = 0`, all `gh_n = 0`, not cross-equal to `1` | hypothesis needed | none |
| 1.2 | swap `[[0,1],[1,0]]`; `(a)` | `1 − X²`, `X·P′/P = −2X²/(1 − X²)`: `gh₁ = 0`, `gh₂ = −2 = −tr(I)`; `(1 + aX)`: `gh₁ = a` vs `−a` | sign pinned | none |
| 1.3(a), (b) | `((1 − X)², 1 − 2X)`; `(1 − 3X, 1)` at `2`; `(1 − 4X, 1)` at `3`; `(1, 1 − X)` | lead `(2, −1)`, value `ℓ^(2m)/(−1 − 2ℓ^m)`, `v = 2m`; `−2(1 + 3·2^(m−1))`: `v = 3` at `m = 1`, `1` for `m ≥ 2`; `−3(1 + 4·3^(m−1))`: `v = 1`; `1/(−ℓ^m)`: `v = −m` | "for large `m`" needed; negative `r` right | none |
| 1.3(c) | `P` constant; `P = (X − c)^k R` | `k = 0`, `C = 1`; `v = km + kv(c) + v(R(c)) ≤ (k + 1)m` for large `m` | holds | none |
| 1.4 | `ℚ ⊂ ℚ₁₁`, `X² − X − 1`; `𝔽_p ⊂ 𝔽_p(t)`, `(1 − tX^p, 1)` | `4² ≡ 5 mod 11`; `gh_n = −(α^n + β^n)`, cross-equal to `(1 − X − X², 1)`; all `gh_n = 0`, no `M` | holds; char 0 needed | none |
| 1.26 | `E` over `Spec 𝔽_p`; `U = Spec 𝔽_(p²)` | den `(1 − α⁻¹X)(1 − β⁻¹X) = 1 − (a/p)X + X²/p`, `gh_n = (α^n + β^n)/p^n`; morphisms from `Spec 𝔽_p`: 0, from `Spec 𝔽_(p²)`: 2 | holds | none |
| 1.5 | `E × 𝕋_p`; `p = 2`, `y² + xy = x³ + x² + 1` | `gh_n = (α^n + β^n)(1 − p^(−n))`; values at `1`: `(p + 1 − a)/p`, `p + 1 − a`, lead `(0, 1/p)`; points `(0,1), ∞`, `a = 1`, `Δ = a₆ = 1`, `gh₁ = 1/2` | `a > 0` | none |
| 2.6(a), (b) | `ℤ/4`, `ℤ/4 ⊕ ℤ/2`; `A ↦ A[ℓ]` on `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` | `tr₂ = 0`, `tr₄(id) = 0`; `ℤ/ℓ → ℓℤ/ℓ² → ℤ/ℓ` with second map `ℓx ↦ 0` | junk values; not good at `ℓ²` | none |
| 2.7(d) trace sign | constant `ℤ/ℓ^k` | `#Fix(p, r) = p^r − 1`; `−1 + p^r` from `H¹_c` (Frobenius `1`) and `H²_c` (Frobenius `p`) | holds; opposite sign gives `1 − p^r` | none |
| 2.7(g) chart condition | char 3, `ℤ/2`, disks `T ↦ X²` | `H¹_c` of the pocket: extension of `ker = ℤ/2` by `coker(ℤ/2 → (ℤ/2)²) = ℤ/2`, order 4; fibre from `ℙ¹`: order 2 | condition needed | none |
| 2.8 | `p = 2`, `r = 1, 2` | `{1}`; `𝔽₄^×` and `{x ≠ 0 : x⁴ = x}`, 3 each; `φ²∘i = i` on `𝔽₄` | holds | none |
| 2.25(b), (c) | `Z = {1}`; `p = 2`, `Z = {1, T² + T + 1}`; `Z = ∅`; `ℓ = p` | `C₁ = coker(A → A²) ≅ A`, `C₂ = A(−1)`, `d = 0`; `χ = (2 − 3) − 2 = −3`, `tr(φ | C₂) = 2`, `tr(φ² | C₂) = 12`, `−tr C₁ + tr C₂ = 2^r − 1 = 1, 3`; `C₂ = 0` vs `A(−1)`; `H¹(𝔸¹, ℤ/p)` infinite; `M[ℓ] = ℓ^(k−1)M` from the two exact sequences | holds | none |
| 3.9 | `H_n = ℤ/ℓ` constant; `diag(1,1)`, `diag(1, 1 + ℓ^r)` | `ker(H_(n+1) → H₁) = 0 ≠ H_n`; traces `2`, `2 + ℓ^r`, equal mod `ℓ^r` | criterion fails where it should | none |
| 3.10(a), (b) | `(ℓ)`; `(ℓ⁵)`, `n = 2`; square `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id`; `n = 0, 1` | kernel length `1`; `2 ≠ 5`, no cost 2; `1 − 0 = 1 − 0`; cost `0` forces `A`, `B` invertible: `0 − 0 = 0` | holds | none |
| 3.10(c) | `x ↦ x^p` on `𝔽_p⟦t⟧/t^n`, `n ≥ 2` | image `⊂ 𝔽_p⟦t^p⟧`: contains `1`, not `t` | linearity needed | none |
| 3.11 | `d = 0`, `F = (1)`, `G = (c)` | `ker(−ℓ^m)` of length `m` for `m ≤ ⌊n/2⌋` | holds | none |
| 3.22, `ellLength_twoTerm` | `ι = {∗}, κ = ∅, F₁ = (1)`; `d = (ℓ)`, `F₁ = F₂ = (1)`; `ι = κ = ∅` | `m − 0 = m`; `1 − 1 = m − m` (`1 − z` kills `ℤ/ℓ`); all `0`, dets `1` | holds; `m₀` independent of `d` | none |
| 4.12 | `E × 𝕋_p`, `ℓ ≠ p` | stalks `(ℤ/ℓ^n)²`, rank `2 = 2 dim E` | holds | none |
| 4.13, 4.14 | `p = 2`, `a = 1`, `ℓ = 3` | `t = a/p = 1/2 ≡ 2 mod 3`; moment at `r = 1`: `(p − 1)a/p` both sides | geometric convention | none |
| 4.15 | `E × 𝕋_p` | `H¹_c`: `1 − (a/p)T + T²/p`; `H²_c = V_ℓE(−1)`, eigenvalues `p/α = β`, `p/β = α`: `1 − aT + pT²` | agrees with 1.5 | none |
| 4.23 | `Spec k`; `𝔸¹`; empty `X`; relative dimension 0 | `(1 − (a/q)T + T²/q)⁻¹`, sign `(−1)^(0+1)`; `gh_n = α^n + β^n`, `(1 − aT + qT²)⁻¹` on `H²_c`; `L = 1`, `L = 1` | holds | none |
| 5.16 | `ar = 0`, `geo = ℤ` in degree 0 or 1 | fibre of `v` in degrees 0, 1: `H¹ = ℤ/ℓ^(m²)`, twist `−ℓ^m`, kernel length `m`; degree 1: value `−m` | holds | none |
| 5.17 | `ar = geo = ℤ`, `res = Φ = id` | `W = fibre(0)`: `H⁰ = H¹ = ℤ`; `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0` | `F` not good, `fib(id_F)` good | none |
| 5.18(d), 5.19 | `U = 0`, `L_v = D_v = ℤ`; `Y = ℤ/ℓ^(2n)` | `H¹(C) = ℤ²`, total complex acyclic; `H¹(fibre(ℓ^n)) = ℤ/ℓ^n` | `i ≥ 2` and "onto" needed | none |
| 5.24 | `𝔽₃`, `y² = x³ − x`, `ℓ = 2`; `U = ℙ¹`; `U` empty | 4 points, `a = 0`; `3 + z² = 4(1 + 2^(m−1) + 2^(2m−2))`, `1 + 3z² = 4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both odd cofactors for `m ≥ 2`, value `0`; `H⁰_c = E[ℓ^n] ≠ 0`; all zero, `L = 1` | holds; affineness needed | none |
| Conventions, `len_ℓ` | `A₃ → S₃ → C₂` | `0, 1, 1` at `2`; `1, 1, 0` at `3` | holds | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary, Conventions (Numbering), Scope and ownership | reworded |
| Statuses (T1; "proved in the collection's Lean development") | Conventions, *Statuses* | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; citations followed to the ids the board gives (NH I §1 → NeronModelsAndHeights §1.1; NH II §1 → NeronModelsAndHeightsPartII §1.1; CSW §1(a) → CrystalsAndSyntomicWindows §1.1 (a); CSW VI §1 → CrystalsAndSyntomicWindowsPartVI §1.1; DAS I §§1–3, 7 → AbelianDualityOnTori §§1.1–1.3, 1.13, 2.7; AbelianDualityAndLifting §1 → its §§1.1 and 2.3; DIV-III §2 → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2); TransferToTheTorus §1(a)–(c): moved (no roadmap of that name on main, in a pull request or in the merge order), stated here as 1.1(a), 1.3(a), 1.26, 1.27 |
| Notation | Conventions | reworded |
| §1 | 1.1 | (a) moved (the recalled fraction operations stated here); (b), (c) same; (d) added |
| §2 | 1.2 | reworded (`Det(A)`) |
| §3 | 1.3 | (a) moved (as §1); (b), (c) same; (b) stated in Lean |
| §4 | 1.4 | same |
| §5 | 1.5, with 1.26 and 1.27 | reworded; statuses as filed (the first class proved in 4.15, the second stated here and proved in FunctionFieldLeadingTermsPartIV) |
| §6 | 2.6 | reworded (a site with a conservative set of points) |
| §7 | 2.7, its instance through 2.25 | reworded; corrected: F04 (the design's repair, FIX-DESIGN-FunctionFieldLeadingTerms~2: the route of (e) through the cells of a cut, 2.25, in place of EtaleCohomologyFoundations §F.10.4); "DAS I §1" is AbelianDualityOnTori §1.13 and, over `k_p`, 2.25(d); the compact support as a fibre is EtaleCohomologyFoundations §F.9 |
| §8 | 2.8 | same |
| §9 | 3.9 | reworded |
| §10 | 3.10 | same; (c) added |
| §11 | 3.11 | same |
| §12 | 4.12 | same; (e) added |
| §13 | 4.13 | same; (b) added; the filed "AbelianDualityAndLifting §1 (Addition 6)" followed to its §2.3, clause (étale multiplication) |
| §14 | 4.14 | same; (b) added |
| §15 | 4.15 | same; (b)(ii) with DeligneWeightsAndPurity §§1.10, 5.2 |
| §16 | 5.16 | same |
| §17 | 5.17 | same |
| §18 | 5.18 | same |
| §19 | 5.19 | same |
| §20 | 5.20 | same; (c) added |
| §21 | "Provenance: the formal library and the manuscript" | moved (printed page numbers) |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- The sections 1.26, 1.27 (the vocabulary moved down from TransferToTheTorus), 2.25 (cells of a cut and the
  comparison over `k_p`), 3.22, 4.23 and 5.24, and the general forms 1.1(d), 3.10(c), 4.12(e), 4.13(b),
  4.14(b), 5.20(c), as in the accepted package; their Checks; the Lean statements `ellLength_twoTerm` and
  `Fraction.IsLead.valuation_eval_probe` with their four definitions.
- At the port: the id §F.9 for the compact-support section of EtaleCohomologyFoundations (the filed
  "DAS I §1 … its addition at ECF §§0.7, F.2.5" points to it), and the two "used by the Check only"
  sentences. No new statement.

## Doubts about the filed text

None new. The package's doubts stand: TransferToTheTorus cannot supply this roadmap (no place in the
order); the bridge class's clause (5), and clauses (3), (4) for non-torsion `R`, have no cited theorem and
are stated only, as filed; "the bridge of DIV-III §2(e)" in §9(b) names nothing that
DivisorClassesOnSurfacesOverFiniteFieldsPartIII states, and the remark is made on Mathlib's site; "MS l.n"
line numbers are not printed in the manuscript, so printed theorem and page numbers are used.


Pull request: #9842 (roadmap/function-field-leading-terms at 6edec2e)
