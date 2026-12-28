# FIX-RT-AbelianDualityOnTori~1: repair of red-team round 1 (passes a and b)

Pass a: no finding, two small corrections, three format notes. Pass b: one finding (P2), two small
corrections, four format notes. All verified. Applied: the finding and every correction; the notes
where they make the text clearer. Two notes concern renumbering at merge time and the pull-request
description, which no edit of this package settles.

## RT-AbelianDualityOnTori~1b/F01 (P2) — applied

`additions/open-curve-top-duality.md`, sketch: "(the column `a = 0` of the same spectral sequence for
the sheaf `Hom(F, μ_ℓ)`)" → the degree-`0` edge of Hochschild–Serre for the profinite cover `U_k̄ → U`
(SchemeAndStackFoundations §2.15, already on the needs line): `H⁰(U, −) = H⁰(U_k̄, −)^Gal`, and Galois
invariants equal `φ`-invariants. New negative-control Check: `U = 𝔾_m`, `F = μ_ℓ`.

## RT-AbelianDualityOnTori~1a/C01 (small correction) — applied

(RE) cited "SchemeAndStackFoundations §2.28" (Conventions; Scope and ownership). That id is the torsion
section at the DivisorClassesOnSurfacesOverFiniteFieldsPartIII head, the Godement section at the
RankGapsOnThickCrosses head, and main already uses 2.26. Both places now name it by layer and title:
"the section of SchemeAndStackFoundations Layer 2 on torsion of cohomology above the non-torsion locus".

## RT-AbelianDualityOnTori~1a/C02 (small correction) — applied

Recomputed: with `y ↦ (0, y)`, `δ_h(z) = −n·t` again. So `tr(cup_n x) = deg̅(x_k̄)/n` in both
conventions, and (b) is existential (`−tr`). The third Check of §R02.4.10 is replaced by that identity,
which detects extending `+deg` instead of `−deg`. The sketch now says `H¹(C̄)` is the cokernel through
the connecting map `∂̄`.

## RT-AbelianDualityOnTori~1b/C01 (small correction) — applied

The contract with SchemeAndStackFoundations now says that the Godement section of its Layer 2 is "the
section RankGapsOnThickCrosses writes into that layer". I checked this at the head of the pull request
that adds RankGapsOnThickCrosses: SchemeAndStackFoundations has `### 2.28 Godement cochains on the small
étale site` there, and RankGapsOnThickCrosses cites it. RankGapsOnThickCrosses is earlier in the merge
order.

## RT-AbelianDualityOnTori~1b/C02 (small correction) — applied

I took the docstring option. The module docstring of `Suggested.lean` now says that none of the four
headline statements is statable at the pins. Of the statements that go with them, only the assembly
lemma (README 2.6 (d)) is: it concerns abelian groups, with `Splits` and `Lock`, and no geometric
object. The filed §6 (d) keeps it in place.

## RT-AbelianDualityOnTori~1a/N01, RT-AbelianDualityOnTori~1b/N02 (format note) — not actionable in this package: a renumbering at merge time

EtaleCohomologyFoundations §F.9 is also added by the pull request of TwistedBundlesAndHermitianPencilsPartIV
and by its board package, each for a different section. Whichever merges second renumbers its addition and
its citations; the worker places the unit. No change.

## RT-AbelianDualityOnTori~1a/N02, RT-AbelianDualityOnTori~1b/N01 (format note) — applied differently

NeronModelsAndHeights is now readable at the head of its open pull request, with §1.1 (a), (b) as
cited. The needs lines of 1.1, 1.5, 1.13 and 3.11 now carry "NeronModelsAndHeights §1.1", and the
Conventions note names three suppliers; the section check resolves them. The three board-only suppliers
and the four added units stay as they were.

## RT-AbelianDualityOnTori~1a/N03 (format note) — applied

1.5, second Check: "`φ(βT³) = (β² + β)T³` in the Check of the Conventions has order `3`" → "With `β` as
in the Check of the Conventions, `φ(βT³) = (β² + β)T³` has order `3`". (The Conventions Check computes
`φ(βT)`; `φ(β) = β⁴ = β² + β` there.)

## RT-AbelianDualityOnTori~1b/N03 (format note) — not actionable in this package: the pull-request description is the worker's

Under RT-AbelianDualityOnTori~1a/C01, the README no longer cites the id SchemeAndStackFoundations §2.28.
GaloisActionOnEtaleCohomology §2.7 (a) is free on main, defined only at the head that adds
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and already named by title and writer. Naming those pull
requests in the description is the worker's job: no file here holds it.

## RT-AbelianDualityOnTori~1b/N04 (format note) — applied

Provenance: "III, Lemma 8.1 (p. 289) and Appendix B" → "…, Appendix B, Proposition B.4 and Corollary
B.5 (pp. 314–315)", as filed ("B.4–5"). MilneADT: B.4 at line 11279 (running head 314), B.5 at line
11317 (running head 315); OAI26TCD line 3195 cites "[51, III, B.4–5]". The MilneADT locator in
`sources.toml` has the same addition.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §R02.4.9 sketch: `H⁰(U, G) = H⁰(U_k̄, G)^φ` | `U = 𝔾_m/𝔽_q`, `G = Hom(μ_ℓ, μ_ℓ) = ℤ/ℓ` | `H⁰(𝔾_(m,k̄), ℤ/ℓ) = ℤ/ℓ`, `φ` trivial, invariants `ℤ/ℓ`; `H⁰(𝔾_m, ℤ/ℓ) = ℤ/ℓ` | true | new Check |
| same, twisted | `G = μ_ℓ` (`F = ℤ/ℓ`), `(q, ℓ) = (3, 2), (5, 3), (7, 3)` | `φ` acts on `ℤ/ℓ(1)` by `q`: invariants of orders `2, 1, 3`; `#μ_ℓ(𝔽_q) = gcd(ℓ, q − 1) = 2, 1, 3` | true; matches Checks 1–2 of the unit and of 2.14 | none |
| same, the refuted reason | `E₂^(0,0)` of the compact-support sequence, `G = ℤ/ℓ` | `H⁰_c(𝔾_(m,k̄), ℤ/ℓ) = 0` (support of a section is open and closed in `U_k̄` and `U_k̄` is not closed in `X_k̄`) against `ℤ/ℓ` | old reason false | removed |
| Galois invariants = `φ`-invariants | `Ẑ` on `ℤ/3(1)` over `𝔽_5` (`φ ↦ ×2`) | `φ`-fixed: `{x : 2x = x} = 0`; `Ẑ`-fixed: `0` (stabilisers open, hence closed, and `⟨φ⟩` dense) | equal | none |
| §R02.4.10 sketch, convention `y ↦ (0, y)` | cocycles `(a₁, a₂)`, `(u₁, u₂)` with `H³(h/n)(a) = [(0, z)]` | `h a₂ = z + n u₁ − du₂`; `(0, z) + n(a₁, u₁) = (n a₁, z + n u₁) = d(a₂, −u₂)`; `δ_h(z) = −n·t` | same as with `y ↦ (0, −y)` | Check replaced |
| §R02.4.10, wrong construction | `U = 𝔾_m`, `u = (T, 1)`, `n = 6`; `w = +deg` on `im δ_h` | `deg̅ = 1`; correct `tr = 1/6`; wrong `−1/6 = 5/6` | detected by the new Check | none |
| §R02.4.10, `deg̅` through `∂̄` | other convention: `∂̄′ = −∂̄`, `deg̅′ := deg̅ ∘ (∂̄′∂̄⁻¹)` | `deg̅′(∂̄′ u) = Σ deg(x_i)·ord_i(u_i)`; `tr′ = −tr` | formula of (b) unchanged in both | sketch names `∂̄` |
| 1.5, second Check | `𝔽_8`, `β³ = β + 1` | `β⁴ = β(β + 1) = β² + β`; `φ(βT³) = (β² + β)T³`, order `3` | true | wording only |
| (RE) citation | torsion section at the DivisorClassesOnSurfacesOverFiniteFieldsPartIII head: `X` noetherian, `Hⁱ` torsion for `i > d` if no point has closure of dimension above `d` | `X = Spec 𝔽_q`, `d = 0`, `F = ℤ`: `H² = ℚ/ℤ` torsion | true; title-citation only | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.5, 1.13, 3.11 | NeronModelsAndHeights §1.1 | head of its open pull request | yes: (a) `G_p`, `L_p`, signs, `ι_e`; (b) the torus and its ends | id newly on the needs lines |
| §R02.4.9 (unit) | SchemeAndStackFoundations §2.15 | main | yes: `hochschildSerre_galois_covering`, continuous version for a profinite Galois covering | already on the needs line |
| Conventions, Scope (RE) | SchemeAndStackFoundations Layer 2, section on torsion above the non-torsion locus | head that adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII (`### 2.28`) | yes | cited by title |
| SchemeAndStackFoundations contract | SchemeAndStackFoundations Layer 2, Godement section | head that adds RankGapsOnThickCrosses (`### 2.28`) | yes: `etaleGodement` from geometric points | writer now named |

## Checks

- Elaboration: `lake env lean packages/AbelianDualityOnTori/Suggested.lean` from the content checkout:
  one warning, `78:8: declaration uses 'sorry'` (the theorem), no error. Only the module docstring
  changed.
- `#check @Splits`, `#check @Lock`, `#check @splits_of_forall_prime_lock` in a scratch copy: the
  elaborated types are unchanged and match README 2.6 (b)–(d). `[AddGroup.FG Y]` is in the theorem's
  own signature, and no section binder is lost.
- Dependency check: `depcheck: 161 roadmaps, 1044 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve`: the same six leads as before. Three are suppliers that exist only as board designs
  (AbelianDualityAndLifting, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI); three are
  this package's own units (§§F.0.A3, R02.4.9, R02.4.10).

## Answer to the question for the author (pass b)

Pass b asked whether the `𝔾_m` field of the tame class is statable. I did not state it. Its (bijective)
field needs, for every `f : Y → X` over `U_p`, a map from the stalk of `GmEtale X` at `f(y)` to the stalk
of `GmEtale Y` at `y`. Tau Ceti identifies stalks of a pulled-back sheaf
(`smallEtalePullbackCompSheafFiberIso`), but I found no pinned comparison map `f^*(GmEtale X) → GmEtale Y`.
Stating the `𝔾_m` clause alone would also stand in for the whole class, which the brief forbids.

## For the maintainer

- The README no longer cites the id SchemeAndStackFoundations §2.28: both sections are cited by title,
  which survives the renumbering of the two open heads that both add a `2.28`.
- Ids only an open revision defines, still cited: GaloisActionOnEtaleCohomology §2.7 (a), at the head that
  adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII.
- This package's §F.9 shares its id with the addition of TwistedBundlesAndHermitianPencilsPartIV (pull
  request and board package). Whichever merges second renumbers.
- No Lean name changed, and no name that other roadmaps cite changed.

## Beyond the filed text

- §R02.4.9 (unit): the descent step now has an explicit route through SchemeAndStackFoundations §2.15,
  plus one negative-control Check.
- §R02.4.10 (unit): a Check pinning `tr(cup_n x) = deg̅(x_k̄)/n` for every `x`, and the sketch names `∂̄`.
- The contract with SchemeAndStackFoundations names RankGapsOnThickCrosses as the writer of the Godement
  section.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Preamble, "Deep terms" ((RE) at universe 0, DIV-III §8) | Conventions, named statements; Scope and ownership | cited: the section of SchemeAndStackFoundations Layer 2 on torsion above the non-torsion locus, where DivisorClassesOnSurfacesOverFiniteFieldsPartIII puts that text; now by title rather than by the id §2.28 that the open heads disagree on |
| Preamble, "Owned elsewhere" (NeronModelsAndHeights §1(a), (b)) | needs lines of 1.1, 1.5, 1.13, 3.11 | cited: NeronModelsAndHeights §1.1, now with its id |
| §4 (Needs: the étale-sheaf addition to ArithmeticGaloisDuality) | ArithmeticGaloisDuality §R02.4.9 (unit) | same statement; the descent step of its sketch now takes the reason the filed Needs gives (SchemeAndStackFoundations §2.15) |
| §11 (Needs: the second addition, the trace) | ArithmeticGaloisDuality §R02.4.10 (unit) | same statement; one Check replaced, one sketch phrase made explicit |
| "The manuscript" ([51] III, Lemma 8.1 and B.4–5) | Provenance, *The manuscript* | same as filed: "Appendix B" now reads Proposition B.4 and Corollary B.5, the filed B.4–5 |
