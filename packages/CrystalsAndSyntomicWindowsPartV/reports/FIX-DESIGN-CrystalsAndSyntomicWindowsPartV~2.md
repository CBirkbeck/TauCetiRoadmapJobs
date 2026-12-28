# FIX-DESIGN-CrystalsAndSyntomicWindowsPartV~2: repair of the design, round 2

Review answered: REV-DESIGN-CrystalsAndSyntomicWindowsPartV (head 35a194c): one finding (F01, P2), four
small corrections (C01–C04), two format notes (N01, N02) and one question for the author. Files changed:
`packages/CrystalsAndSyntomicWindowsPartV/design/README.md`, `packages/CrystalsAndSyntomicWindowsPartV/design/plan.json`,
`packages/CrystalsAndSyntomicWindowsPartV/sources.toml`. Every finding is right and has been applied. C03 needs
no edit at this stage, as the correction itself says.

## F01 (P2) — applied

Old → new: §1.1 (a) proved its first claim from §0.3. Now it states the claim and cites Tau Ceti
`Matrix.pow_finrank_residueKer_dvd_det` with `ϖ = p`, giving the reason that `R` is local with maximal ideal
`pR` and `k` its residue field. The Needs line of §1.1, the Dependencies, "Already in the library", "From
Tau Ceti", Provenance, Scope, and plan 1.1a/0.3 follow.

Evidence. At the Tau Ceti pin f98bd9c (the `rev` of `lake-manifest.json` and the plan baseline),
`TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean:151` declares `Matrix.pow_finrank_residueKer_dvd_det` in the
section with `[CommRing R] [IsLocalRing R]` (lines 67, 73), with `hϖ : maximalIdeal R = Ideal.span {ϖ}` and
conclusion `ϖ ^ finrank (ResidueField R) A.residueKer ∣ A.det`. `Matrix.residueKer` (line 79) is the kernel of
`(A.map (residue R)).mulVecLin`. The identification in §1.1 (a) works as follows. Since `π : R → k` is local
and `k` is a field, `x` is a unit exactly when `π(x) ≠ 0`. So the non-units are `ker π`, a proper ideal, `R` is
local with maximal ideal `ker π = pR`, and the induced `ResidueField R ≅ k` carries `A.map (residue R)` to
`M mod π`. A field isomorphism preserves kernel dimensions.

Repair of the pattern. I searched the README for every other use of the determinant bound:
- §0.3 now says in one clause that its local principal case is the declaration and that §0.3 drops locality
  and principality. The pin has no such general form: `IdealDivisibility.lean` has the column-ideal and
  `pow_card` bounds only, and `ResidueKernel.lean` is local.
- The Provenance line for §0.3, the Scope sentence ("generalises …; §1.1 (a) uses the library's case") and
  the plan's 0.3 statement say the same.
- §0.3 stays as the general form, the review's own option. Its Check over `ℤ` with `𝔪 = 2ℤ` lies outside the
  declaration's hypotheses.
- §1.1 (e) uses (a) only through its statement, so it is unchanged.

I took §0.3 off the Needs line of §1.1, because the route of (a) no longer uses it. "§1.1 (a) needs §0.3"
became "§1.1 (a) needs Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` and AbelianDualityAndLiftingPartII
1.1" (the reduction at `p`, which the plan already listed for 1.1a). In `design/plan.json` the 1.1a
prerequisite `target:0.3` became `tauceti:Matrix.pow_finrank_residueKer_dvd_det`.

## C01 (small correction) — applied

Old → new: the second headline of the Summary now ends "given the Frobenius-polynomial hypothesis, the
identity of degrees with determinants on Tate modules, and the image and degree theorems for isogenies". Its
hypotheses now match §2.2 (f), "Given (FP), (Det) and (Isog)". No other headline of the Summary leaves out an
input its layer assumes: the first names (Isog), (AS) and the models ((UV), (Mod)); the third, "the six inputs
of the first two headlines", is unchanged.

## C02 (small correction) — applied

Old → new: in the Check of §1.1 (b) on `[p]`, "for `E` ordinary it contains the constant group `ℤ/p`, whose
coordinate ring has idempotents …" became "its coordinate ring has an idempotent `e ≠ 0` vanishing at the
identity, the complement of the identity component (over an algebraic closure the kernel contains the
constant group `ℤ/p`), and `e^p = e ≠ 0 = ι(e)^p`".

The check behind the new wording. The coordinate ring `Λ` of `E[p]` is a product of local Artinian factors.
The identity factor has dimension `p`, the order of the connected part, and `dim Λ = p²`. So for `E` ordinary
there is another factor, and `e = (0, 1)` has `ι(e) = 0` and `e ≠ 0`. The other Checks on ordinary curves in
§1.1 count points over `𝔽̄_p` or `Ω`, where `ℤ/p` is constant, so they are unchanged.

## C03 (small correction) — applied differently

No edit. The correction itself says that the signed form cannot be used now and that the package signs these
citations once the suppliers have READMEs the tools read. I checked that this still holds:
- none of CrystalsAndSyntomicWindows, its Parts III and IV, AbelianDualityAndLifting, its Part II,
  NeronModelsAndHeightsPartII or TransferToTheTorus has a folder under `TauCetiRoadmap/` on main;
- none is in `roadmaps list` (548 open roadmap pull requests);
- none is in `board/merge-order/ORDER.txt`;
- the designs are board submissions only: CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII
  merged into the board's main (board PRs 48147, 48143); Part III, Part IV and AbelianDualityAndLifting open
  (48179, 48178, 48149).

The citations I changed (Part III `3.3`, AbelianDualityAndLifting `3.5 (c)`) keep the bare form of the
others.

## C04 (small correction) — applied

Old → new: `CrystalsAndSyntomicWindowsPartIII 1.3 (d)` / `1.3` became `3.3 (d)` / `3.3` at every occurrence:
- §1.1 (e), three times;
- the Needs line of §1.1 and the Layer 1 Dependencies;
- Scope and ownership and the supplier contract;
- in plan.json, the 1.1e prerequisite and the supplier sections.

Evidence: the Part III design at board PR 48179 (head 704630e) has sections 1.1, 1.5, 2.2, 3.3, 3.6, 4.4 and
4.7. Its "3.3 Coordinates" clause (d), "Tangent maps of lifts", proves `Tan(q′)∘Tan(f̃) = Tan(f)∘Tan(q)` and
`Tan(f̃)(i(εv)) = i′(ε·L_f(v))`, the two facts §1.1 (e) uses. The filed text cites it as "Part III §3(d)".

Same pattern: the Conventions cited good test rings to "CrystalsAndSyntomicWindowsPartIII, Notation". That
design defines them in its Conventions (the bullet on weak completeness), not in its "Notation" bullet, so I
corrected it there and in the Scope and contract lines ("its Conventions").

## N01 (format note) — applied

Old → new: in the planned §R07.1.45, the locator no longer covers the whole statement. It now reads:
- "The isomorphism is Stix 2012, Proposition 48, p. 43, whose proof takes the same lifts";
- "Demazure 1972, Chapter II, §5, is the reference Stix gives for his section on characteristic `p`, which
  contains it";
- "the equality `r = dim_k Lie N` is step (iii) of the route".

The References, the manifest and the plan's gap detail follow.

Evidence:
- Stix12 line 2269 (printed p. 43): Proposition 48 states only the algebra isomorphism. Its proof, lines
  2272–2285, takes lifts of a basis of `𝔪/𝔪²`.
- Stix12 line 2219: §8.5, "Characteristic p > 0", gives "[De72] Chapter II.5" as its references.
- Stix12 line 4001: [De72] is Demazure, *Lectures on p-divisible groups*, LNM 302 (1972).

The sources service found only Springer's paywalled page (DOI 10.1007/bfb0060741, title "Lectures on
p-Divisible Groups"). It recorded `Dem72` as `uncertified`, cited by the locator Stix gives and no other, as
the rules on unread published works allow.

## N02 (format note) — applied

Old → new: the second example of Layer 1 cites `AbelianDualityAndLifting 3.5 (c)`. The contract "From
TauCetiRoadmap.AbelianDualityAndLifting" lists "3.5 (c) (for an abelian variety `A` over a field of
characteristic `p`, the Verschiebung is an isogeny of degree `p^(dim A)`; used only in the second example of
Layer 1)". Scope and ownership and the plan's supplier list (`3.5(c)`) say the same.

Evidence: the AbelianDualityAndLifting design at board PR 48149 (head d70d3be) §3.5 (c) states that `V_a` is an
isogeny of degree `(pⁿ)^(dim A)` over a field of characteristic `p`. The example uses `n = 1`. The example's
own computation is unchanged: `det(P·E) = det P · p^(dim A)`, with `E` having `dim A` entries `p`.

## The question for the author (no edit)

§1.1 (c), step (2), says that `E → A` is onto on points with values in a field. That surjectivity is part of
the definition of a vector extension: the AbelianDualityAndLiftingPartII design (board main, from board PR
48143) §1.2 (b) requires `q` onto on the points over every `s`, and adds that every such extension has this
property because the fibre over a point is a `𝔾_aⁿ`-torsor over an affine scheme, trivial by its 1.2 (a).
CrystalsAndSyntomicWindows 2.3 (d) recalls the same clause in its design (board PR 48147). So the surjectivity
holds on all points, in particular on points with values in a field. The vanishing the question names enters
through that 1.2 (a): a `𝔾_a`-torsor is trivial over every affine scheme, because `H¹` of a quasi-coherent
sheaf vanishes there. AbelianDualityAndLiftingPartII
1.2 is already on the Needs line of §1.1. The text is unchanged because the review raised no remark.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3, the clause on the local principal case | `R = ℤ_p`, `ϖ = p`, `M = diag(1, p)`; `R` a field (`ϖ = 0`), `M` invertible and singular; `N = 0`; `R = ℤ_(2)`, `M = [[2,1],[2,3]]`; `ϖ = −p` | reduction `diag(1,0)`, kernel dimension `1`, `p ∣ p`; invertible: `0^0 = 1 ∣ det`; singular: `0^c ∣ det` iff `det = 0`; `1 ∣ 1`; reduction `[[0,1],[0,1]]`, kernel dimension `1`, `2 ∣ 4`; a unit multiple gives the same ideal | true, and equal to §0.3 there since `(ϖR)^c = ϖ^c R` and `dim ker = N − r` | the clause added |
| §1.1 (a), first claim as the citation | `π : ℤ_(2) → 𝔽_2`; `π_W : W(𝔽_q) → 𝔽_q`; `π : ℤ → 𝔽_2` (not local); `M = diag(1, …, 1, 2)` over `ℤ_(2)`; `N = 0` | units of `ℤ_(2)` are exactly the `x` with `π(x) = 1`, maximal ideal `2ℤ_(2) = ker π`; `W` local with maximal ideal `pW = ker π_W`; `3` maps to a unit but is no unit of `ℤ`, so the declaration does not apply (§0.3 still gives the bound there); kernel dimension `1`, `2 ∣ 2`; `1 ∣ 1` | true under the stated locality | route replaced by the citation |
| §1.1 (a), second claim | `p = 2`, `n = 3`, `d = 2` in `ℤ_(2)`; `n = 8`, `d = 2`; `n = p^d` | `3` a unit, `3 ∣ 4`; `8 ∤ 4`; `a = d`, `b = 1` | true, route unchanged | none |
| Check of §1.1 (b), ordinary `[p]` | `E` ordinary over `𝔽_p` with no rational point of order `p`; `E` ordinary over an imperfect field; `E` supersingular | `Λ = Λ° × Λ′`, `dim Λ° = p < p² = dim Λ`, `e = (0, 1)`: `ι(e) = 0`, `e^p = e ≠ 0`; the same split holds over every field (the identity factor is one of the local factors); supersingular: `Λ` local, `k[u]/(u^(p²))`, `u^p ≠ 0` | true; the old "contains `ℤ/p`" failed over `𝔽_p` without a rational `p`-torsion point | reworded |
| Summary, second headline | compared with §2.2 (f) and (b) | (FP), (Det), (Isog) on both sides; route of (f) uses (Isog) for the surjectivity criterion and rank = degree | consistent | (Isog) added |
| §1.1 (e) with Part III 3.3 (d) | `f = id`, `V = U` (the design's own Check); `f = [n]` | both identities trivial; `Tan(f̃)` on the vector block is `n·`, as `f_vec = n` | the cited clause states both facts used, with `L_f = f_vec` at a field | id corrected |
| Second example of Layer 1 with ADL 3.5 (c) | `dim A = 1`, `n = 1`; `dim A = 0` | `deg Ver = p`, `det(P·E) = det P · p`; empty index set: `det = 1 = p^0` | consistent | locator `(c)` added |
| §R07.1.45 locator | Stix Prop. 48 against the three conclusions | the isomorphism is stated; `r = dim Lie N` is not displayed there (it is route step (iii)); the order follows from the isomorphism, `dim Λ = p^r` | attribution now exact | reworded |

## Supplier citations of the changed section

§1.1 is the changed unit that cites roadmaps. I checked every roadmap citation on its Needs line. The rows
for the family suppliers whose ids this round touched or added are read in their board designs. Those roadmaps
are not on main or in roadmap pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes (main, "A3.1 Isogenies over a base") | yes | kernel finite locally free of rank the rank of `f`, `f` an fppf torsor under it; (d) (ii), (iii) |
| 1.1 | SchemeAndStackFoundations §3.8 | yes (main) | yes | `invariant_differentials`: `Ω¹_(G/S) ≅ f^* e^* Ω¹_(G/S)`; (d) (i) |
| 1.1 | SchemeAndStackFoundations §4.1 | yes (main) | yes | `etale_iff_formallyEtale` for `f` locally of finite presentation; (d) (i) |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1 | yes (main; last unit R07.1.44) | planned addition §R07.1.45 | the structure of height-one group schemes, the `gaps` entry `height-one-finite-group-schemes`; (b) (3) |
| 1.1 | CrystalsAndSyntomicWindowsPartIII 3.3 | yes (board design, PR 48179 head 704630e) | yes | 3.3 (d), "Tangent maps of lifts": both tangent identities; (e) |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes (board design, from board PR 48143) | yes | 1.1 (b): a reduction at `p` is onto with `ker π = pR`; now also named for (a) in the Dependencies; already on the Needs line |

## Checks

Dependency check (the command of the brief), after the edits:

    candidate: CrystalsAndSyntomicWindowsPartV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 179 roadmaps, 1068 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (the command of the brief), after the edits:

    sections: 0 finding(s) against 6000cdf600fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the README lists only the two planned additions, AbelianSchemesAndArithmeticModuli §A6.44
and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45. Planned additions are no defect at the design stage.
The resolver did not check Lean names outside the roadmap repository ("no pinned Lake packages on this host").
I checked the new names `Matrix.pow_finrank_residueKer_dvd_det` (`ResidueKernel.lean:151`) and
`Matrix.residueKer` (`:79`) by hand at the pin.

Worker checks, run locally with the worker's python on the edited files:
- `validate_plan`: `[]`;
- `design_summary`: "3 layers, 4 targets, 26 tests, 2 gaps (2 for suppliers)", unchanged;
- `coverage_problems`, `citation_table_problems` and `sign_problems` (names: the folders on main plus
  `ORDER.txt`): `[]`;
- `file_problems` on the four files: `[]`;
- `manifest_text_problems` on `sources.toml`: `[]`;
- the README scans: all clear, apart from the expected `scan_no_imports` hit at line 1, a Lean-file scan run on
  a README.

Lean: a design has no `Suggested.lean`, so nothing was elaborated and no `#check` file was needed. The design
adds no declaration.

## Sources

- Added: `Dem72` (Demazure, *Lectures on p-Divisible Groups*, LNM 302, 1972), `uncertified`, paywalled, at the
  locator Stix 2012 gives, Chapter II, §5. Its `version_note` says so.
- Read for this round: Stix12, Proposition 48 and §8.5 (lines 2219, 2269–2285, 4001 of the worker's
  extraction).
- No text is missing; `needs-references.toml` was not written.

## Ownership against open work

The round adds no construction. It replaces a planned proof by a citation of the pinned Tau Ceti. I searched
the pin for a general form of §0.3 (a determinant in a power of a maximal ideal given by the corank) and found
none, so §0.3 keeps its owner. The overlap report lists no open pull request that changes this roadmap or
drops an id it cites.

## For the maintainer

- No id that another roadmap cites changed. The family consumers (FunctionFieldLeadingTermsPartIII and
  PartIV) cite §2.2 (e), which is untouched.
- §0.3 is now cited by no other section of this roadmap. It stays as the general form, the review's option,
  and Scope and ownership says why.
- The seven family suppliers are still cited in the bare form (C03). The package signs them once their
  READMEs are on main or in roadmap pull requests.

## Beyond the filed text

- The citation of Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` in §1.1 (a), §0.3, Scope and the supplier
  contracts. The filed route of §1(a) is replaced by that citation, under the "cite, do not restate" rule.
- `Dem72` beside Stix 2012 for the planned §R07.1.45.
- `AbelianDualityAndLifting 3.5 (c)` listed among the supplier contracts (used by an example).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1(a) | §1.1 (a) | first claim cited: Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` (F01). The declaration is stated for a local ring with `maximalIdeal R = Ideal.span {ϖ}`, the kernel taken over `ResidueField R`; the filed claim is its case `ϖ = p`, `R` local by the locality of `π`, `k ≅ ResidueField R`. Same content; the filed rank-normal-form route is no longer written out. Second claim and its route reworded as before |
| §1(e) | §1.1 (e) | reworded; the filed citation "Part III §3(d)" follows that text to the id its design gives, CrystalsAndSyntomicWindowsPartIII 3.3 (d) (C04) |
| §1 Needs | Needs of §1.1 and Layer 1 Dependencies | reworded: (a) needs the Tau Ceti declaration (the filed "(a) Mathlib Matrix.rank, Matrix.det" is now that citation); Part III id 3.3 |
| Addition (2) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45, Exact supplier contracts | statement, route and Checks unchanged; the design's Stix locator scoped to the isomorphism and Demazure 1972 added (N01) |
| Notation (good test ring) | Conventions (Rings at `p`) | reworded; the citation names Part III's Conventions |
| Why it matters (end goal) | Summary | not touched; the second headline gains (Isog) (C01), which §2.2 (f) has |
