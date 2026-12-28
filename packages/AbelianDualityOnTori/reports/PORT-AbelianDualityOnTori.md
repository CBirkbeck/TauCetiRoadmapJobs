# PORT-AbelianDualityOnTori

- Branch: `roadmap/abelian-duality-on-tori`, head `3f6cbd817eb2d3ab905beb4ad42890476ecc2785`
  (`AbelianDualityOnTori: roadmap (README, Suggested.lean, metadata)`), on top of the worker's commit
  `8949b442c` that applies the four supplier additions.
- Files: `TauCetiRoadmap/AbelianDualityOnTori/README.md`, `Suggested.lean`, `metadata.toml`
  (`topic = "math.AG"`, `core = true`: arithmetic geometry, a core area, as the family's other folders).
- Build: `lake build TauCetiRoadmap.AbelianDualityOnTori.Suggested` ends
  `Build completed successfully (3124 jobs).` with one warning, `Suggested.lean:79:8: declaration uses
  'sorry'` (the one theorem); warning count 1, and `sorry` is the only warning.
- Gate: `gate AbelianDualityOnTori: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0
  forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0
  target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0
  section-needs=0 section-check=0 OK`.

## Draft pull request body

Adds AbelianDualityOnTori, the first of two parts whose end goal is the Birch–Swinnerton-Dyer theorem
for abelian varieties over global function fields (finiteness of Ш, and the rank and leading-coefficient
formula), which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those inputs,
that the formula follows once one primary part of Ш is finite, is derived in the FunctionFieldLeadingTerms
roadmaps through a duality for abelian schemes over the torus `U_p = Spec 𝔽_p[T, T⁻¹]`; this part states
that duality, in the form of the OpenAI formal library, and proves everything it needs away from the
characteristic, and AbelianDualityOnToriPartII proves it at `p`. The roadmap builds compact cohomology
`HC^i` on the torus with supports through the two Laurent ends `𝔽_p((T))`, lisse, pulling and tame
coefficients with the comparison `H^i(C(F)) ≅ H^i_c(U_p, F_U)` and the top-degree statement for lisse
coefficients killed by a prime `ℓ ≠ p`, the algebra of characters, locks and splittings (with the
assembly lemma as its Lean acceptance test), the pairing of `HC²(A)` with the points `D(U_p)` of a dual
abelian scheme through extension boundaries, a calibrated trace `HC³(𝔾_m) → ℚ/ℤ`, and the lock at every
prime `ℓ ≠ p`. Four general statements its routes need are added to their homes as new sections at the
ends of layers: EtaleCohomologyFoundations §F.0.A3 (specialization maps and finite locally constant
sheaves) and §F.9 (compact support on a curve as a fibre over the henselian local fields), and
ArithmeticGaloisDuality §R02.4.9 (top-degree duality on an open curve over a finite field) and §R02.4.10
(a trace on compactly supported `H³` of `𝔾_m` on an open curve).

## Roadmaps this one depends on that are still pull requests

- AbelianDualityAndLifting (open, new roadmap): §§1.1, 2.3, 2.4 and 3.6, now cited by signed ids on the
  lines of needs.
- NeronModelsAndHeights (open, new roadmap): §1.1.
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open, new roadmap): §1.2; its pull request also
  writes GaloisActionOnEtaleCohomology §2.7 (*The Frobenius fibre sequence over a finite field and
  rational descent of Picard groups*), cited by id in the Conventions, 1.4 and Scope and ownership, and
  the SchemeAndStackFoundations section *Torsion of cohomology above the non-torsion locus* (§2.28 at
  that head), cited by layer and title for (RE).
- RankGapsOnThickCrosses (open, new roadmap): its pull request writes the SchemeAndStackFoundations
  section *Godement cochains on the small étale site* (§2.28 at that head; it was §2.27 when the package
  was reviewed), cited by layer and title on the lines of needs of 1.13, 2.8 and 3.11.
- Not yet pull requests, earlier in the merge order (board packages): CrystalsAndSyntomicWindows and
  CrystalsAndSyntomicWindowsPartVI (§1.1 of each). Their sections were read in their board designs.

The review's C01 asked the description to name the two revisions above (the pull requests of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII and of RankGapsOnThickCrosses) as the source of those
sections. At their heads both now number a different section §2.28, so one will renumber; the README
names both sections by title and is unaffected.

### Ids only an open revision defines

- GaloisActionOnEtaleCohomology §2.7 (a): defined at the head of the DivisorClassesOnSurfacesOverFiniteFieldsPartIII pull request.
- The two SchemeAndStackFoundations sections above are cited by layer and title, not by number.
- EtaleCohomologyFoundations §F.9: the overlap tool reports it as defined by the TwistedBundlesAndHermitianPencilsPartIV
  pull request. That is a false lead for this roadmap, which cites its own unit, applied on this branch;
  the two units share an id (below).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the Lean form: the one headline statement that is
statable at the pins (the assembly lemma `splits_of_forall_prime_lock`, README 2.6 (d)) with the two
definitions it needs (`Splits`, `Lock`), no sorry'd data, no padding, and a module docstring naming the
headlines that are not statable and what each lacks. Two docstring edits only:

- the sentence on the abelian étale sheaf of points now says the pins have it *as a sheaf of abelian
  groups on the small étale site* only for `𝔾_m` and `μ_n`: the pinned Tau Ceti has a sheaf of
  (nonabelian) groups `GrpCat` of a group object on a subcanonical site
  (`CategoryTheory/Sites/NonabelianCohomology/GrpObj.lean`, `uliftYonedaGrp`), which does not give the
  abelian sheaf `A_s` with stalks and pull-backs that the tame class and the pairing need;
- a line break moved so that no docstring line starts with the word "class" (the signature tool read
  "class killed by `n`" as a declaration).

I rechecked the "not statable" claims at the pins: no compact complex of a pocket, no frames, no
compact-support étale cohomology, no abelian sheaf of points of a commutative group scheme on the small
étale site, no biextensions by `𝔾_m` (searched Mathlib `9a422c5` and Tau Ceti `f98bd9c`).

Binder check: `#check @Splits`, `#check @Lock`, `#check @splits_of_forall_prime_lock` were appended to
the module, elaborated with the module build, and removed again. `Splits` has `{X Y} [AddCommGroup X]
[AddCommGroup Y] (d : X →+ Y)`; `Lock` has four types, four `AddCommGroup` instances and
`d d' f g`; the theorem has `[AddGroup.FG Y]`, `d` and the hypothesis at every prime. Every binder is in
the declaration's own signature (the file has no `variable`), and each type matches README 2.6 (b)–(d).
Nothing changed.

## Supplier replacements and duplication removals

No statement was removed and no new supplier replaced a restatement. Changes to citations:

- Lines of needs of 1.2, 1.3, 2.8, 3.9, 3.10 and 3.12 cite AbelianDualityAndLifting by section id
  (`§1.1`, `§§1.1 and 3.6`, `§3.6`, `§§1.1, 2.3 and 3.6`) instead of "the section of
  AbelianDualityAndLifting that the Dependencies of this layer list" (the review's N01): that roadmap is
  now an open pull request whose head has these sections. CrystalsAndSyntomicWindows and
  CrystalsAndSyntomicWindowsPartVI keep the pointer form, because they are not yet in the repository and
  the section check refuses their ids as UNRESOLVED (tested: ten UNRESOLVED lines with signed ids); the
  Conventions bullet on citations now names only those two.
- Lines of needs of 1.2, 1.13, 2.14 and 3.11 cite the four supplier additions by the ids they carry on
  this branch (EtaleCohomologyFoundations §§F.0.A3 and F.9, ArithmeticGaloisDuality §§R02.4.9 and
  R02.4.10) instead of by layer and description.
- `### From TauCetiRoadmap.AbelianDualityAndLifting` now lists §2.4 (the dual), which Scope and the
  provenance section already named (the review's C02).

Duplication sweep, by object, against main and the open roadmap pull requests (`roadmaps grep`):
bijective specialization maps; Frobenius coinvariants of `H²_c` and `H³_c(U, 𝔾_m)`, `H³_c(U, μ_ℓ)`;
calibrated traces and `Lock(d, …)`; compact support through the henselian local fields; `Splits(d)` and
kernels divisible within themselves; lifting over strictly local schemes. The only hits are
AbelianDualityOnToriPartII, which cites this roadmap for all of these, and an unrelated use of henselian
local fields in DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 (Ш of abelian schemes over a
window). Nothing has two owners; nothing removed.

Ownership against open work: the objects this roadmap owns (lisse, pulling and tame coefficients; the
comparison of 1.13; the algebra of 2.6; torsion pockets; the pairing, trace and step at `ℓ`) are stated by
no roadmap on main, at no open head and in no board package I could read; AbelianDualityOnToriPartII and
the FunctionFieldLeadingTerms packages cite them here. No declaration of `Suggested.lean` shares a fully
qualified name with a declaration of another roadmap.

## Review remarks applied

- C01: in this report and the description (above).
- C02: applied (contract with AbelianDualityAndLifting lists §2.4).
- C03: already applied in the package text (`§§1.1, 1.1 (a)–(c), 1.2 (a), 1.3 (a)–(e), 1.13 and 2.7 (b)`).
- N01: applied where the supplier is now in the repository (AbelianDualityAndLifting); not for the two
  CrystalsAndSyntomicWindows roadmaps (reason above).
- N02: stands; see Unresolved.
- N03: applied: Downstream consumers now says DivisorClassesOnSurfacesOverFiniteFields "takes the input
  that the formula follows once one primary part of Ш is finite from the theorem of Kato and Trihan, and
  does not use this roadmap". I read that roadmap's §5.3 (a) at its open head: the theorem of Kato and
  Trihan in exactly that form. I left out a section id so that a prose remark adds no dependency.
- N04: its three points were already settled in the package text (3.12 needs 3.9; the Check of 1.13
  says "used by this Check only"; the Check of 1.5 reads "with `β` as in the Check of the Conventions,
  `φ(βT³) = (β² + β)T³`", which follows from `φ(βT) = (β² + β)T`).

Other edits, from my read as an upstream reviewer:

- Summary: shortened, and the end goal is stated in the first sentence with the chain
  (FunctionFieldLeadingTerms, this part, AbelianDualityOnToriPartII). The step-away headline now states
  its hypothesis as 3.12 (d) does (a trace taking `1/n` on a class killed by `n` for each `n`, which
  every calibrated trace does) and says in mathematics what the lock at `ℓ` is. Before, it said "for
  such a trace" and "the lock" without defining it. The compact-supports headline now says "pulls", as
  1.13 does. It is still about 600 words including formulas. It has four headlines with their real
  hypotheses, so I kept it at that length.
- One over-long line in a Check of 1.1 wrapped.

## Unresolved

- EtaleCohomologyFoundations §F.9 is also added by the pull request of TwistedBundlesAndHermitianPencilsPartIV (there
  *Gerbes neutralised along a closed subscheme*) and by its board package: the second to merge renumbers
  its addition and its citations. In the merge order this roadmap (line 563) precedes
  TwistedBundlesAndHermitianPencilsPartIV (line 586).
- `roadmaps resolve` lists five citations found nowhere. They are expected and not defects: CrystalsAndSyntomicWindowsPartVI §1.1 and
  CrystalsAndSyntomicWindows §1.1 are board packages earlier in the merge order, and
  ArithmeticGaloisDuality §§R02.4.9, R02.4.10 and EtaleCohomologyFoundations §F.0.A3 are the additions
  on this branch, which the tool reads against main. §F.9 is not listed because another head also has that id.
- The published numbering of Suzuki's Theorem 3.1.3 and Proposition 3.2.1 (Nagoya) is still unchecked;
  the README cites them only in the provenance section, with the manifest's arXiv v4 numbering.
- Scope question carried from the review, for a human: the roadmap restates the OpenAI formal library's
  statements (Apache-2.0), and `Lock`, `Splits` and the assembly theorem agree in name and binder names
  with that library's `CompactSupportDuality/Lock.lean` and `Splits.lean`.

## Mechanical checks

Dependency check:

    depcheck: 154 roadmaps, 1019 edges, 0 problem(s)

No UPWARD, CYCLE or moved line for this roadmap.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityAndLifting (#9810 at 71c17c1)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Library names: every backticked Mathlib and Tau Ceti name of the README was found at the pins, among them
`AlgebraicGeometry.LocallyQuasiFinite.of_formallyUnramified` (Tau Ceti
`AlgebraicGeometry/Morphisms/LocallyQuasiFinite.lean`, an instance), `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel`
(`CategoryTheory/Sites/LocallyConstant/Module.lean`, under `[IsNoetherianRing Λ]`),
`CategoryTheory.Sheaf.IsFiniteLisse` (`AlgebraicGeometry/Sites/Etale/ModuleSheaf.lean`),
`LaurentPolynomial.instIsPrincipalIdealRing` (Tau Ceti `Algebra/Polynomial/Laurent/PrincipalIdealRing.lean`),
`TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and `subsingleton_spec`,
`AlgebraicGeometry.Scheme.GmEtale` and `muEtale` (namespace `AlgebraicGeometry.Scheme`), Mathlib
`CategoryTheory.Sheaf.H` (`CategoryTheory/Sites/SheafCohomology/Basic.lean`),
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`, the two five/four lemmas, the
`CharacterModule` declarations and `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`. The roadmap
names cited from suppliers (`hilbert90`, `finite_pushforward_exact`, `gabber_affine_proper_base_change`,
`etale_galois_comparison`, `etale_cohomology_limits`, `hochschildSerre_galois_covering`,
`curve_Gm_cohomology`, `affineArtinVanishing`) are in SchemeAndStackFoundations and
EtaleCohomologyFoundations on main.

## Supplier citations of the changed lines of needs

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | EtaleCohomologyFoundations §F.0.A3 | yes, this branch (end of Layer EC.2) | yes | criterion on schemes whose quasi-compact opens have finitely many irreducible components; locally noetherian is a case |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a) commutative groups over a base, (a3) |
| 1.3 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a3) projective abelian schemes |
| 1.13 | EtaleCohomologyFoundations §F.9 | yes, this branch (end of Layer EC.5) | yes | `RΓc(U, F)` as the fibre over `Spec K^h_i`, `F` with torsion stalks, `X` proper with DVR local rings at the `x_i` |
| 2.8 | AbelianDualityAndLifting §1.1 | yes, open head | yes | groups and points over a base |
| 2.14 | ArithmeticGaloisDuality §R02.4.9 | yes, this branch (end of Layer R02.4) | yes | finiteness, vanishing above `3`, `#H³_c(U, μ_ℓ) = ℓ`, duality, coinvariants, `H²(U_k̄, F) = 0` |
| 3.9 | AbelianDualityAndLifting §§1.1 and 3.6 | yes, open head | yes | (b) dual pairs; §3.6 opening and (a) biextensions, classes, flips; (d) row extensions exist |
| 3.10 | AbelianDualityAndLifting §3.6 | yes, open head | yes | (b) bends; (d) maps along bends, the Baer sum, the split row at `0` |
| 3.11 | ArithmeticGaloisDuality §R02.4.10 | yes, this branch | yes | (a) `h/n` quasi-isomorphism; (b) trace with the calibration formula; (c) value `1/n` when the degrees have gcd `1` |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3 and 3.6 | yes, open head | yes | (étale multiplication) in §2.3; §3.6 (e) (divide) and (realize) over every scheme, whose case `S = Spec k` is the restated form |

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `ι_∞`, signs of the ends | `T + T⁻²`; global unit `T` | `ι_∞(T + T⁻²) = T⁻¹ + T²`; `ord_0(T) + ord_∞(T⁻¹) = 1 − 1 = 0`; with `ι_∞ = ι_0` the sum is `2` | true | none |
| Conventions: geometric Frobenius | `𝔽_8 = 𝔽_2(β)`, `β³ = β + 1` | inverse of squaring is `x ↦ x⁴`; `β⁴ = β·β³ = β² + β`; square gives `β²` | true | none |
| Conventions: fibre sign | `f = 0 : ℤ → ℤ` in degree `0` | fibre: `H⁰ = ℤ`, `H¹ = ℤ·[(0, 1)]`; `δ(1) = [(0, −1)]` | true | none |
| Conventions: `frac` | `m = 3`, `n = 2`, `z = 1` | `frac_6(3) = 3/6 = 1/2 = frac_2(1)` | true | none |
| Conventions: (RE) as a case of the torsion section | `dim X ≤ d`, a field (`d = 0`), `K[T, T⁻¹]` (`d = 1`) | no point has a closure of dimension `> d`, so the stalk hypothesis of SchemeAndStackFoundations §2.28 (at the open head) is empty and `Hⁱ` is torsion for `i > d` | true | none |
| 1.1, 2.8 (c): `endPair` and global units | `(T, T⁻¹)`, `(T, 1)`, `(T, T)` | units of `G_p` are `cT^i` with restrictions `(cT^i, cT^(−i))`; only the first pair is global; order sums `0`, `1`, `2` | true | none |
| 1.2 (a), (b): lisse, specialization | constant `ℤ/ℓ`; `j_!(ℤ/2)` on `𝔸¹`; `ℓ` on `ℤ/ℓ²` | identity maps on `ℤ/ℓ`; specialization map `0 → ℤ/2` not bijective; kernel `ℤ/ℓ` constant | true | none |
| 1.2 (c): lifts over strictly local schemes | `S ⊔ S → S`; open immersion of the generic point of a strictly henselian trait; `Spec ℂ → Spec ℝ` | `2` lifts, `1` through the marked point; not proper, `0` lifts; `ℝ` not strictly local, no section | true | none |
| 1.2 (d), 1.3: tameness | `n = p`, `n = 1`, `n = 0`, `n = ℓ ≠ p` on `𝔾_m`; `g = 0` | `T` not a `p`-th power in `𝔽_p(T)^sep`; `n = 1` all fields hold; `gcd(0, p) = p` excluded; `x^ℓ − c` has derivative `ℓx^(ℓ−1)`, a unit; rank `n^(2g) = 1` for `g = 0` | true | none |
| 1.4, 2.14, §R02.4.9: Top | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`, constant `ℤ/ℓ`; `μ_ℓ`; `ℓ = 1` | coinvariants of `p^(±1)` on `ℤ/ℓ(−1)`: `ℤ/2`, `0`, `ℤ/3`; `#μ_ℓ(𝔽_p) = 2, 1, 3 = gcd(ℓ, p − 1)`; `μ_ℓ`: trivial action on `ℤ/ℓ`, order `ℓ`; `ℓ = 1`: all groups `0` | true | none |
| 1.4 (a)(i) | `ℙ¹_k` against `Spec G_k` | `H²(ℙ¹_k, μ_ℓ) = ℤ/ℓ`; affine curve: `0` by Artin vanishing | true | none |
| 1.5 (a)–(c) | `T + T²`; `βT³`; `ℤ[√−5]`; `R = K = ℤ` | orders `1`, `−2`, sum `−1`; `φ(βT³) = (β² + β)T³`, order `3`; class number `2`; `Pic ℤ = 0` | true | none |
| 1.13, §F.9 | degree `0`, `ℤ/ℓ`; `𝔸¹ ⊂ ℙ¹` over separably closed `k`; `K^h_0` against `𝔽_p((T))` | kernel of `ℤ/ℓ → (ℤ/ℓ)²` is `0`; `H¹(K^h_∞, ℤ/ℓ) = ℤ/ℓ` between `H¹(𝔸¹) = H²(𝔸¹) = 0`, so `H²_c = ℤ/ℓ`; countable against uncountable, Galois groups isomorphic (henselian + Krasner) | true | none |
| 2.6 (a)–(c) | `ℤ/2 × ℤ/2`, `ℤ/6`; `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2`; non-additive `f`, `g` | `4`, `6` characters; `X/2X ≅ ℤ/2 ≅ Hom(2ℤ/4ℤ, ℚ/ℤ)`; non-additive `f` forces `q(0)(1) = 1/3`; non-additive `g` onto `(ℤ/2)²` against `ℤ/4` | true | none |
| 2.6 (d), `splits_of_forall_prime_lock` | `Y = 0`; `X = 0, Y = ℚ`; `X = 0, Y = ℤ/3, ℓ = 2`; reduction `ℤ → ℤ/2` | `Y = 0`: lock at `ℓ` ⇔ `X = ℓX`, Splits ⇔ `X` divisible; `Y = ℚ`: every lock holds, `d = 0` misses `Hom(ℚ, ℚ/ℤ) ≠ 0`, so `[AddGroup.FG Y]` is needed and present; `ℤ/3`: lock at `2` holds, lock at `3` fails for `χ(1) = 1/3`; `ℤ → ℤ/2` onto but `2 = 2·1`, `1 ∉ 2ℤ` | true; README = Lean | none |
| 2.7 (b), 2.8 (d), (e) | `n = p` on `𝔾_m`; `0 → ℤ →2 ℤ → ℤ/2`, `n = 2`; `ℚ` | `μ_p = 0` on reduced rings of characteristic `p`; `2`-torsion sequence `0 → 0 → 0 → ℤ/2`, not exact; `ℚ` torsion-free, nonzero, no element killed by a prime | true | none |
| 2.7 (c) | `2·id` on the `2`- and `3`-torsion pockets of `𝔾_m`, `p ∉ {2, 3}` | `0` on a group killed by `2`; bijective on `H³` of order `3` | true | none |
| 3.9 | `A = D = 0`; sign; `ord_0 − ord_∞` | all groups `0`, `d = 0` splits; `−tr`, `−d`, `Splits(−d) ⇔ Splits(d)`; global unit `T`, `n = 4`: `2/4 ≠ 0 = tr(0)` | true | none |
| 3.10 (d) | `ℤ/4`, `f(1) = 1/4`; `(ℤ/2)²` | `e = id`; every value killed by `2`, `1/4` not taken | true | none |
| 3.11 (a), (d), (e) | cocycle identity; `(T, 1)`, `(T, T)`, `n = 6`; dictionary for `U_p` | `d(a₂, −u₂) = (n a₁, n u₁ − z)` gives `δ_hs(z) = −n t`, `tr(cup_n x) = deg(z)/n`; traces `1/6`, `2/6`; degrees of `0`, `∞` are `1`, gcd `1`; `𝔽_p((T)) ⊗ k = L_k` | true | none |
| 3.11 Check `H²(U_p, 𝔾_m)` | Hochschild–Serre for `U_k → U_p` | `H¹ = Pic(k[T, T⁻¹]) = 0`, `H²(U_k, 𝔾_m) = 0`; `H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ`; local invariant of `χ ∪ T` at `0` is `χ(φ)·1 ≠ 0`, so `HC²(GM_p) = 0` | true | none |
| 3.12 (c) step (2) | `F` killed by `ℓ`, `M` with `M_U = μ_ℓ` | richness + Kummer: `x` with `ℓx = 0`, `tr(x) = 1/ℓ` comes from `H³(C(M))`, of order `ℓ`, so `inv = frac_ℓ ∘ e`; `Hom(Y, ℤ/ℓ) ≅ Hom(Y, ℚ/ℤ)` for `Y` killed by `ℓ` | true | none |
| 3.12 Checks | `X = 0, Y = ℤ/3, ℓ = 2`; `ℤ/ℓ → 𝔾_m` over `𝔽_q` | lock holds, `d = 0` misses two characters; maps `1 ↦ ζ`, `ζ ∈ μ_ℓ(𝔽_q)`, one homomorphism each | true | none |
| Summary, step headline (new wording) | hypothesis "takes `1/n` on a class killed by `n`" against 3.10 (d) "rich" | the same property; calibrated ⇒ rich is 3.11 (d) | agrees with 3.12 (d) | wording |
| Summary, lock in words | `Lock(d, d, ℓ, ℓ)` unfolded | `d(x′) = χ ∘ ℓ ⇒ ∃ x, ℓx = x′ ∧ d(x) = χ`, the definition in 2.6 (c) and in `Lock` | agrees | wording |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership; Downstream consumers | reworded; end goal as filed (Summary rewritten shorter, same claims) |
| Statuses paragraph | Conventions, Statuses | reworded |
| Notation | Conventions | reworded |
| Owned elsewhere | Conventions; 1.1; Scope and ownership; supplier contracts | cited: NeronModelsAndHeights §1.1 (a), (b); CrystalsAndSyntomicWindows §1.1 (a), (b); CrystalsAndSyntomicWindowsPartVI §1.1 (opening, (a)–(c), (e)–(g), (i)); AbelianDualityAndLifting Conventions, §§1.1, 2.3, 2.4 (now also in the contract), 3.6 (a)–(e); DIV-III "§2" followed to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, "(RE), its SSF §2.14 addition" to the SchemeAndStackFoundations section *Torsion of cohomology above the non-torsion locus*, "GAEC §2.5 addition" to GaloisActionOnEtaleCohomology §2.7 (a), the names that text has at the DivisorClassesOnSurfacesOverFiniteFieldsPartIII head |
| Deep terms | Conventions (named statements); provenance section | reworded |
| §1 | §1.1; Comparison; §1.13 | moved; the filed addition is EtaleCohomologyFoundations §F.9 (applied on this branch, now cited by id) |
| §2 | §1.2 | reworded; the filed addition is EtaleCohomologyFoundations §F.0.A3 (cited by id) |
| §3 | §1.3 | same |
| §4 | §1.4; §2.14 | same; the filed addition is ArithmeticGaloisDuality §R02.4.9 (cited by id) |
| §5 | §1.5 | same |
| §6 | §2.6 | corrected: F02 (of the first design review): filed "f : K → X onto the n-torsion of X" and "g : X → L … onto with kernel nX" read "an additive `f`" and "an additive `g`" |
| §7 | §2.7 | same |
| §8 | §2.8 | same |
| §9 | §3.9 | same |
| §10 | §3.10 | same |
| §11 | §3.11 | reworded; the second filed addition is ArithmeticGaloisDuality §R02.4.10 (cited by id) |
| §12 | §3.12 | same; needs line cites AbelianDualityAndLifting §§1.1, 2.3 and 3.6 by id |
| The manuscript | provenance section, *The manuscript* | reworded |
| Why it matters | Summary (end goal and chain in the first sentence), Summary's paragraph on suppliers | reworded |

This port changed no statement of a filed section; the touched rows are citation forms (§§2, 4, 11, 12,
Owned elsewhere) and the Summary's wording (Scope paragraph, Why it matters).

## Beyond the filed text

- Unchanged from the package: §1.13, §2.14, 1.3 (e), 3.11 (e), 3.12 (d); the Lean headline
  `splits_of_forall_prime_lock` with `Splits` and `Lock`; the Checks listed in the package's report;
  the comparison with Tau Ceti `CategoryTheory.Sheaf.IsFiniteLisse` and the citations of Tau Ceti and
  Mathlib declarations in 1.2.
- This port: the Summary states the lock at `ℓ` in words and the hypothesis of the step as 3.12 (d) has
  it; the contract with AbelianDualityAndLifting lists §2.4; Downstream consumers names the Kato–Trihan
  input of DivisorClassesOnSurfacesOverFiniteFields (read at that roadmap's §5.3 (a), open head).

## Doubts about the filed text

- Kept from the package: the filed slips "SSF §2.14 addition", "DIV-III §2(c)" and "the first clause of the
  GAEC §2.5 addition" are followed to the sections that text has now (see the row Owned elsewhere).
  Filed §2 (d) uses "tame" from §3 (b), which would make a cycle §2 ↔ §3; 1.2 (d) writes the three fields
  out.
- The filed additions "to ECF §§F.0.1, F.2.5, AGD §R02.4.5 twice" stand as new sections at the ends of
  those layers (EtaleCohomologyFoundations §§F.0.A3, F.9; ArithmeticGaloisDuality §§R02.4.9, R02.4.10),
  as the supplier-addition rule requires: a citation followed, not a change of content.
- No filed statement was found false. The formal library's closed terms were read as text, not checked by
  a kernel.


Pull request: #9832 (roadmap/abelian-duality-on-tori at 3f6cbd8)
