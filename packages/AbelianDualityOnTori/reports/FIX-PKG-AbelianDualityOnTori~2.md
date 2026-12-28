# FIX-PKG-AbelianDualityOnTori~2: repair of the package after REV-PKG-AbelianDualityOnTori

One review: REV-PKG-AbelianDualityOnTori (verdict needs_changes), with two findings (F01, F02), seven
small corrections (C01–C07) and four format notes (N01–N04). The adversarial table of the review also
names an "R01"; that label is not a finding of this review (it matches F01, the only finding on 1.5),
and nothing separate is owed to it. Files changed: `packages/AbelianDualityOnTori/README.md`,
`packages/AbelianDualityOnTori/Suggested.lean` (module docstring only),
`packages/AbelianDualityOnTori/additions/open-curve-gm-trace.md` and
`packages/AbelianDualityOnTori/sources.toml`. The plan, `additions.json`, `metadata.toml` and the
other three units are unchanged.

## F01 (P2) — applied

Verified. The filed text ("Owned elsewhere": "conditions (g)") and the accepted design's contract both
cite CrystalsAndSyntomicWindowsPartVI §1.1 (g), and the package dropped it. Clause (g) of that design
(packages/CrystalsAndSyntomicWindowsPartVI/design/README.md, the bold label **(g) Conditions.**)
defines a condition as subgroups `ar_v ⊆ A(tip_v)`, `geo_v ⊆ A(tipᵍ_v)` with base change mapping the
first into the second and `geo_v` stable under `φ`. The unit condition is one, because base change and
`φ` keep orders (1.5 (a)).

Changed: 1.5 (a) "The unit condition on `𝔾_m` takes …" → "… (a condition in the sense of
CrystalsAndSyntomicWindowsPartVI §1.1 (g)) takes …", with the reason it is one. That roadmap is now on
the 1.5 *Needs:* line and in Layer 1's Dependencies ("§1.5 needs CrystalsAndSyntomicWindowsPartVI
§1.1"). "Conditions (g)" is restored in the contract, and "conditions" in Scope and ownership.

## F02 (P2) — applied

Verified. `additions/open-curve-gm-trace.md` cites Stacks, Lemma 59.57.6 (Tag 0DV3). Before this
repair neither this README nor ArithmeticGaloisDuality's README gave that locator. The lemma says what
the sketch uses: part (1), `Hⁱ(G, M)` is torsion for `i > 0` for a profinite `G` (Stacks line 4191; the
extraction prints the chapter-relative number 57.6, and the chapter is 59).

Changed: in the README's entry for §R02.4.10 under `### From TauCetiRoadmap.ArithmeticGaloisDuality`,
after the Milne reference, I added "its route uses that positive-degree cohomology of a profinite group
is torsion (Stacks, Lemma 59.57.6, Tag 0DV3)". The manifest already records the locator. Pattern: I
compared every locator in the four units with the README. The other units cite only Milne II
Proposition 2.3 (d), Lemma 2.4, Proposition 2.6, Theorem 3.1, Corollary 3.3, and Stacks 59.75, 59.75.3,
59.75.5, 59.75.6. All of these are already given in the README.

## Small corrections and format notes

All applied except N01 and N02, which ask for nothing at this stage. None is disputed.

- C01: in unit §R02.4.10 I added the sentence fixing `RΓ(Y, −)`: complexes that compute étale
  cohomology, strictly functorial in `Y` and in the sheaf, and exact in each degree on short exact
  sequences, for instance Godement complexes; the statement holds for each choice. Why the choice does
  not matter: `h_*` is a map of δ-functors from `H^i(U, −)`, which is universal, and it is an isomorphism
  in degree 0. To match, the route of 3.11 (e) now says "with the Godement complexes as that section's
  choice of complexes, its fibre … is the compact complex of `GM_p`".
- C02: the Conventions bullet on goodness now ends: "For `GM_p` that goodness is also clause (a) of
  ArithmeticGaloisDuality §R02.4.10, read through the dictionary of 3.11 (e)."
- C03: I added §1.3 to the 3.11 *Needs:* line and to its Dependencies (3.11 (c) uses the tame class).
  "SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)" is now
  on the *Needs:* lines and in the Dependencies of 1.13 and 3.11. Pattern repair: 2.8 (e) also needs it,
  because it passes (RE) for `CategoryTheory.Sheaf.H` to the cohomology of `C(F)`, so I added it to 2.8
  too. I also listed the section in the SchemeAndStackFoundations contract. Checks that cite a later
  section now say "used by this Check only": the two Checks of 1.4 and the Check of 2.7, as the review
  named, and by the same pattern the first Check of 1.1 (2.8 (c)) and the Check of 1.2 on `𝔾_m` at `p`
  (1.3). The Conventions Checks stand before any section and owe no line of needs.
- C04: at the first mention of GaloisActionOnEtaleCohomology §2.7 (a) (the Conventions bullet on
  goodness), the README now names the section by its title, *The Frobenius fibre sequence over a finite
  field and rational descent of Picard groups*, and says that DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  writes it. I checked the title at #8864. The pull-request description is outside this package; the
  ids are listed under "Ids only an open revision defines" below.
- C05: the route of 1.2 (c) now cites Tau Ceti `AlgebraicGeometry.LocallyQuasiFinite.of_formallyUnramified`
  (AlgebraicGeometry/Morphisms/LocallyQuasiFinite.lean: formally unramified and locally of finite type
  give locally quasi-finite; Mathlib's instance makes étale morphisms formally unramified) and Mathlib
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (AlgebraicGeometry/ZariskisMainTheorem.lean)
  for "proper and étale, hence finite". The review named only the Mathlib lemma, but the pinned Mathlib
  has no instance from étale to locally quasi-finite, so the Tau Ceti instance supplies that step.
  EtaleCohomologyFoundations §F.0.2 is kept for finite étale covers and their sections. Both names are
  on the 1.2 *Needs:* line and in the contracts.
- C06: 1.2 (a) now says that lisse is what EtaleCohomologyFoundations §F.0.1 calls finite lisse. It
  also says that Tau Ceti's `CategoryTheory.Sheaf.IsFiniteLisse` (ModuleSheaf.lean, finitely generated
  values) differs over `Λ = ℤ` (the constant `ℤ`) and agrees, for a sheaf killed by `n`, over `ℤ/n`.
- C07: the Comparison of 1.1 now names ArithmeticGaloisDuality §D7.5 beside §R02.4.5, as filed. On main,
  §D7.5 takes up `C_c(G_(K,S), X)` for continuous cochains. The contract's mention of §D7.5 now has a
  use.
- N01: no change. The four family suppliers are still in no pull request of the roadmap repository:
  `citations.md` finds no roadmap of those names on main or in an open pull request.
- N02: no change. The overlap report lists the same three adders of EtaleCohomologyFoundations §F.9.
  The second to merge renumbers its addition and its citations.
- N03: `sources.toml` now gives Suz20 the year 2020 (Nagoya Math. J. 240). The version note keeps arXiv
  v4 (preprint of 2018) as the text read.
- N04: the module docstring of `Suggested.lean` now lists the headlines in the Summary's four groups:
  the duality statement, the calibrated trace, the step away from the characteristic (with the tame
  class and the assembly lemma), and compact supports. The list of what is not statable follows the same
  groups. No declaration changed.

## Checks

- `lake env lean packages/AbelianDualityOnTori/Suggested.lean` (from the content checkout): one
  message, `Suggested.lean:74:8: warning: declaration uses 'sorry'`, and no error.
- `#check @Splits`, `#check @Lock` and `#check @splits_of_forall_prime_lock` in a scratch copy elaborate
  to the same types as before. Splits and Lock carry only their `AddCommGroup` binders. The theorem has
  `[AddGroup.FG Y]` in its own signature. This matches 2.6 (b)–(d). No signature changed.
- Dependency check, last run after the last README edit: `depcheck: 171 roadmaps, 1055 edges, 0 problem(s)`.
  An earlier run in this round counted 178 roadmaps and 1065 edges, also with 0 problems. There is no
  UPWARD or CYCLE line.
- Section check:

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
  sections: 0 finding(s) against c59372da15fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- Local worker checks, run with the worker's own Python: `additions.package_problems` [],
  `package.gap_reference_problems` [], `board.file_problems` [] for every changed file, and the README
  and Lean scans of the gate all 0 (LaTeX, TeX residue, pull-request numbers, private paths, layer and
  target ids, long fences, process residue, Lean residue and hygiene, sorry'd data, `set_option`,
  imports). `sources check` on the manifest: 0 problems.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, accepted design on the board | yes | opening (fibre, sign), (a)–(c), (e), (f), (i) |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | yes, design on the board | yes | (a) `k`, `G_k`, `L_k`, `φ` |
| 1.1 | NeronModelsAndHeights §1.1 | yes, design on the board | yes | (a) `G_p`, `L_p`, `ι_v`; (b) the torus in `ℙ¹` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 head f01f9a3 | yes | `A_s`, stalks (a), pull-back (c) |
| 1.2 | EtaleCohomologyFoundations §F.0.1 | yes, main | yes | locally constant sheaves, stalks; "finite lisse sheaves are those with finite values" (C06) |
| 1.2 | EtaleCohomologyFoundations §F.0.2 | yes, main | yes | finite étale covers and their sections; "proper and étale, hence finite" now cited to Mathlib and Tau Ceti (C05) |
| 1.2 | EtaleCohomologyFoundations Layer EC.2 | added by this package as §F.0.A3 | yes | the criterion, locally noetherian case |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, design on the board | yes | commutative groups over a base |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 | yes | stalks are points over strict localisations |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | pockets and `C` |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | `G_k` |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, accepted design on the board | yes | (g) conditions: the unit condition satisfies both requirements (F01) |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (b) `K[T, T⁻¹]` a principal ideal domain |
| 1.5 | NeronModelsAndHeights §1.1 | yes | yes | ends and `ι_v` |
| 1.5 | SchemeAndStackFoundations §2.11 | yes, main | yes | `hilbert90` |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 | yes | sheaf of points of `𝔾_m` over `K` |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e) pockets and `C` |
| 1.13 | NeronModelsAndHeights §1.1 | yes | yes | (b) ends are closed points with discrete valuation local rings |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | yes, main | yes | `RΓ_c` on torsion coefficients |
| 1.13 | EtaleCohomologyFoundations Layer EC.5 | added by this package as §F.9 | yes | `X = ℙ¹` over `𝔽_p`, points `0`, `∞` |
| 1.13 | DefectOfValuedFields §4.1 | yes, main | yes | henselian field separably closed in its completion |
| 1.13 | SchemeAndStackFoundations §2.15 | yes, main | yes | `etale_galois_comparison` |
| 1.13 | SchemeAndStackFoundations Layer 2 | Layer 2 on main; the Godement section is §2.27 at #7685 (not on main) | yes | `etaleGodement_cohomology`: Godement global sections compute `H^q`; cited by layer and title, as CrystalsAndSyntomicWindowsPartVI does |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e) maps of pockets act termwise |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 | yes | stalks |
| 2.7 | SchemeAndStackFoundations §2.1 | yes, main | yes | inverse and direct image adjunction |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e), (i) end classes |
| 2.8 | AbelianDualityAndLifting §1.1 | yes | yes | groups over a base |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 | yes | stalks are points over strictly henselian rings |
| 2.8 | SchemeAndStackFoundations Layer 2 | as for 1.13 | yes | (e): `H^i(C(F))` compared with `CategoryTheory.Sheaf.H` before (RE) applies |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a)–(c), (e), (i) |
| 3.11 | NeronModelsAndHeights §1.1 | yes | yes | (b) ends of degree one |
| 3.11 | SchemeAndStackFoundations §2.16 | yes, main | yes | `curve_Gm_cohomology` |
| 3.11 | SchemeAndStackFoundations Layer 2 | as for 1.13 | yes | (c) steps 1–2 and (e): the pocket complexes compute `CategoryTheory.Sheaf.H` |
| 3.11 | ArithmeticGaloisDuality Layer R02.4 | added by this package as §R02.4.10 | yes | `U = U_p`; with C01's choice of complexes |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15 and 2.16 | yes, main | yes | `hilbert90`, `hochschildSerre_galois_covering`, `etale_cohomology_limits`, `curve_Gm_cohomology` |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.5 (a), unit condition as a condition (g) | `x = 1 + T ∈ L_p^×`; `y = β + T ∈ L_k^×` (`𝔽_8 = 𝔽_2(β)`); `T`; `geo_v = L_k^×` | `ord(c x) = ord x = 0`, so `c x ∈ geo_0`; `φ y = (β² + β) + T`, order `0`, so it stays in `geo_0`; `T` has order `1` and is in neither kernel; the wrong variant `geo_v = L_k^×` is also a condition, so the kernel must be named | true | citation added (F01) |
| F02 locator | Stacks Lemma 59.57.6 (1) on `H²(Ẑ, Γ(U_k̄, O)^×)` for `U_p` | `Γ = k^× × T^ℤ`: `H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ`, torsion and nonzero | lemma covers the use | README clause added |
| §R02.4.10 with C01's choice | Godement; any strict δ-functorial model; `F = ℤ/n` constant on `Spec 𝔽_q` | `H^0`: `F(U) = F(U_k̄)^φ` on both sides; `H^i(U, −)` universal, `H^i(W)` a δ-functor, `h_*` iso in degree 0, so iso everywhere; constant `ℤ/n`: `H⁰ = H¹ = ℤ/n`, `H² = 0` on both | statement independent of the choice | sentence added (C01) |
| Conventions: goodness of `GM_p` from §R02.4.10 (a) | dictionary for `U = U_p`: `K̂_i = L_p` through `ι_v`, `K̂_i ⊗ k̄ = L_k`; `φ` geometric | `ar = C(GM_p)`, `geo = C` of the geometric pocket, `hs = h`; (a) holds for either Frobenius | true | sentence added (C02) |
| 3.11 needs 1.3 | cycle search | 1.3 needs 1.1 and 1.2 only; nothing in Layers 1–2 needs 3.11 | no cycle; section check 0 findings | needs added (C03) |
| 1.2 (a) against `IsFiniteLisse` | constant `ℤ` over `Λ = ℤ`; constant `ℤ/ℓ` over `ℤ/ℓ`; `j_!(ℤ/2)` | `ℤ` finitely generated but infinite: `IsFiniteLisse`, not lisse; `ℤ/ℓ`: both; `j_!(ℤ/2)`: neither (specialization map `0 → ℤ/2`) | sentence true in both directions | sentence added (C06) |
| 1.2 (c) route: proper + étale ⇒ finite | `S ⊔ S → S`; `Spec Frac(R) → Spec R`, `R` a strictly henselian DVR | first proper, étale, finite; second étale, not proper, not finite (the Check of 1.2) | cited lemmas apply exactly to the first | citations replaced (C05) |
| 1.1 Comparison with §D7.5 | sign conventions | §D7.5: `d(a, b) = (da, −res a − db)`; here `(dx, f x − dy)`; `(a, b) ↦ (a, −b)` identifies the two fibres | the comparison holds (both are fibres of restriction) | citation added (C07) |
| Checks marked "used by this Check only" | 1.4: `H²(Spec G_k, μ_ℓ)`; `#H³(C(F))` for `ℤ/ℓ`, `(p, ℓ) = (7, 3)`; 2.7: `#H³` for `n = 3` | `0` (§2.14); `gcd(3, 6) = 3` and `#μ_3(𝔽_7) = 3`; `3` elements | values unchanged | wording only (C03) |

## Answers to the questions for the author

- Stating the trace where it can cite GaloisActionOnEtaleCohomology §2.7 (a): the accepted design
  places the trace in ArithmeticGaloisDuality Layer R02.4, beside the invariant map of §R02.4.5, and a
  package does not re-plan it. Its clause (a) is short and self-contained (Hochschild–Serre with two
  columns), and the Conventions now say that it gives the goodness of the compact frame of `GM_p`.
- Suzuki's numbering in the Nagoya version: still not checked. The manifest's version note says so, and
  the Provenance cites only the arXiv v4 numbers, which the manuscript also uses.

## Ids only an open revision defines

- SchemeAndStackFoundations §2.28 (Conventions, Scope and ownership): defined at #8864
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII) as *Torsion of cohomology above the non-torsion
  locus*. #7685 gives the same number to *Divisor sequences and Euler characteristics along nilpotent
  ideals*, so one of the two will renumber. The README names the section by its title and by the
  roadmap that writes it.
- GaloisActionOnEtaleCohomology §2.7 (a) (Conventions, 1.4, Scope and ownership): defined at #8864. The
  README now also names it by its title.
- The Godement section of SchemeAndStackFoundations Layer 2 (now on the lines of needs of 1.13, 2.8 and
  3.11): §2.27 at #7685. It is cited by layer and title, with no id, because #8864 gives §2.27 to another
  section.
- EtaleCohomologyFoundations §F.9: added by this package, and also by #8224 and by the board package
  TwistedBundlesAndHermitianPencilsPartIV (N02).

The description of the pull request should name #8864 and #7685 as the revisions these ids come from.

## For the maintainer

- No name that another roadmap cites changed. No section id, Lean name or layer changed.
- The unit §R02.4.10 changed only inside its body: one sentence was added to the statement's preamble.
  Its id, title, needs line and placement are as before; `additions.package_problems` is [].
- CrystalsAndSyntomicWindowsPartVI's design already lists this roadmap as a consumer of 1.1 (g). The new
  edge 1.5 → that roadmap's §1.1 adds no cycle; the dependency check reports 0 problems.

## Beyond the filed text

- 1.2 (a): the comparison with EtaleCohomologyFoundations §F.0.1 and with Tau Ceti's
  `CategoryTheory.Sheaf.IsFiniteLisse`. 1.2 (c): the citations of Tau Ceti
  `AlgebraicGeometry.LocallyQuasiFinite.of_formallyUnramified` and Mathlib
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`.
- The Godement section of SchemeAndStackFoundations Layer 2 on the needs of 1.13, 2.8 and 3.11, and in
  the contracts.
- The Conventions sentence that clause (a) of ArithmeticGaloisDuality §R02.4.10 gives the goodness for
  `GM_p`. The sentence of §R02.4.10 fixing its complexes.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Owned elsewhere | supplier contract with CrystalsAndSyntomicWindowsPartVI; Scope and ownership | cited: CrystalsAndSyntomicWindowsPartVI §1.1 (g), "conditions (g)", now carried as filed |
| §1 | §1.1, Comparison | reworded; the Comparison now cites ArithmeticGaloisDuality §§R02.4.5 and D7.5, as filed |
| §2 | §1.2 | same statements; (a) gains the comparison with finite lisse sheaves; the route of (c) cites Mathlib and Tau Ceti for "proper and étale, hence finite" |
| §4 | §1.4 | same; Checks only reworded |
| §5 | §1.5 | same; (a) cites the notion of condition it uses (CrystalsAndSyntomicWindowsPartVI §1.1 (g)) |
| §7 | §2.7 | same; a Check reworded |
| §8 | §2.8 | same; one need added |
| §11 | §3.11; ArithmeticGaloisDuality §R02.4.10 (the filed second addition) | reworded as before; needs §1.3 and the Godement section; the unit fixes its choice of complexes |
