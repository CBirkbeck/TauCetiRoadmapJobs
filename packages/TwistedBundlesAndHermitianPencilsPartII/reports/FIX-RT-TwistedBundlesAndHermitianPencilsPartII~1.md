# FIX-RT-TwistedBundlesAndHermitianPencilsPartII~1

This round repairs red-team round 1. There were two reviews:

- `RT-TwistedBundlesAndHermitianPencilsPartII~1a`: one finding (F01, P2), four small corrections
  (C01–C04) and three format notes (N01–N03);
- `RT-TwistedBundlesAndHermitianPencilsPartII~1b`: no finding, four small corrections (C01–C04)
  and five format notes (N01–N05).

The finding is applied. Every small correction is applied, except the two on shared addition ids.
Those need no edit in this package (below). One format note, raised by both reviews, is disputed
with a probe of the section check. The other format notes are applied.

## RT-TwistedBundlesAndHermitianPencilsPartII~1a/F01 (P2) — applied

Verified: the clause H²(X, 𝔾_m)[n] = 0 uses no Chern class, and it elaborates at the pins.

- Old: the docstring and Convention (vi) called all of 4.2 not statable.
- New: README 4.2(d), the hypersurface form, with its route, status and Needs, stated in Lean as
  `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero`.
- That bullet and (vi) are narrowed to the c₁ clauses.

**Evidence.** The carriers are Tau Ceti `AlgebraicGeometry.Scheme.GmEtale` (file
`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`) and Mathlib
`CategoryTheory.Sheaf.H`.

- No instance binders are needed. `HasSheafify` and `HasExt.{u}` for
  `Sheaf (smallEtaleTopology X) AddCommGrpCat.{u}` are instances at the pin. They come from
  `Mathlib/AlgebraicGeometry/Sites/AffineEtale.lean` (`isGrothendieckAbelian_sheaf_smallEtaleTopology`)
  together with `Mathlib.CategoryTheory.Abelian.GrothendieckCategory.HasExt`.
- `AffineEtale` has to be imported publicly, because the module system hides it otherwise. The
  first elaboration without it failed with `failed to synthesize HasSheafify`.
- `#check @` prints `Sheaf.H.{u,u,u,u+1} (Scheme.GmEtale (endpointSurface k (p ^ e + 1))) 2 : Type u`.
- The same carrier, `(GmEtale X).H 2`, is the tree's convention for H²(X, 𝔾_m). PurityForFlatCohomology's
  `Suggested.lean` uses it, and so does SchemeAndStackFoundations at the head of the revision that
  defines its `CohomologicalBrauer`.

**Where else.** I searched the whole roadmap for the same "not statable" claim.

- The Layer 4 introduction now says that the factorisation also kills H²(X, 𝔾_m)[n].
- The supplier contracts (From Mathlib, From Tau Ceti) and Scope and ownership name the two new
  library carriers.
- Convention (v) lists 4.2(d) among the clauses with no counterpart in the continuous numbering.
- 4.2(c)'s T_ℓ H²(X_S, 𝔾_m) = 0 is a direct consequence of (d), so it is not stated in Lean.

## RT-TwistedBundlesAndHermitianPencilsPartII~1a/N03, RT-TwistedBundlesAndHermitianPencilsPartII~1b/N01 (format note) — disputed

Both notes ask the `*Needs:*` lines of 1.1, 2.1 and 2.2 to cite the added supplier sections by id
(AlgebraicVectorBundles §4.3 and so on). The reviews themselves say "once the units are in the
suppliers".

The section check reads this README against main, where those ids do not exist yet. It applies no
addition unit. I probed this: a scratch copy of the README whose 1.1 Needs line reads
`AlgebraicVectorBundles §§4.1, 4.2 and 4.3` gives a blocking finding:

```
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:272: AlgebraicVectorBundles §4.3: not in the README
sections: 1 finding(s) against 025543fe4931 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The present form gives 0 findings: "Supplier Layer N (its section on …, the section this roadmap
adds at the end of that layer)". The ids stay in the routes, the Dependencies, Scope and the
contracts, where the addition check needs them. The Needs lines can cite the ids after the port.

## Small corrections and format notes applied

- **~1a/C02 (Part III and DivisorClassesOnSurfacesOverFiniteFields have no README yet).** These
  texts now say "planned":
  - the Summary ("both of which DivisorClassesOnSurfacesOverFiniteFields is planned to state";
    "whose planned geometric deformation statement");
  - the Part III bullet of the overview;
  - the Downstream consumers paragraph;
  - the Layer 4 introduction (same pattern).

  "(its §7)" is kept, because the filed text cites DCS §7. It is the §7 of that roadmap's filed
  target, which DCS's triage lists as J7, "the filed §7(d)", OAI26TCD Theorem 3.11.
- **~1a/C03, ~1b/C03.** `exists_digit_decomposition` is deleted from `Suggested.lean`. README
  4.3(a) stays as a target without the name. Convention (vi) and the module docstring say why: it
  is algebra on arbitrary abelian groups, and the lattice it serves is not statable.
- **~1b/C02.** `exists_planeSheet_birational_pow_add_one` is deleted from `Suggested.lean`. The
  second sentence of README 2.2(d) keeps the statement, without the name. Convention (vi) and the
  docstring say that it follows at once from `exists_planeSheet_birational`. A Lean probe confirms
  this in four tactic lines: take e = d₀ + 1, and use `Nat.lt_pow_self` with n ≥ 2.
- **~1a/C04, ~1b/C04, ~1a/N01.**
  - The Needs line of 4.2 now cites EtaleCohomologyFoundations §§0.9, F.0.4, F.3 and F.10.2. §0.9
    is on main ("Algebraic cycle classes and the projective bundle formula").
  - The Layer 4 Dependencies paragraph now has RankGapsOnThickCrosses §1.1,
    SchemeAndStackFoundations §2.22 and PurityForFlatCohomology §§7.9 and 8.10. It also has
    EtaleCohomologyFoundations §0.9 "for the Check on ℙ²_k".
  - Layer 2's paragraph now has StableReduction §2.5 for 2.2.
  - The other Dependencies paragraphs were compared item by item with their Needs lines. They agree.
- **~1b/C01.** In the References, "Lemmas 0FD8 and 0FD9 (Section 0FD4)" becomes "(Section 0FVD)".
  The source has "48. Enriques-Severi-Zariski / 0FVD" at StacksVarieties lines 5072–5073 and the
  Bertini section 0FD4 at line 4943. The manifest's StacksVarieties locator now names Section
  33.48, tag 0FVD, for the two lemmas as well.
- **~1a/N02, ~1b/N04.** In `additions/amag-very-ample-composites.md`, the Needs line now lists
  Tau Ceti `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle` with the Tau Ceti names.
  It is declared at `TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.lean`, namespace at line 65.
- **~1b/N03.** In `sources.toml`, the two `version_note` fields now name the roadmaps
  (TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, DivisorClassesOnSurfacesOverFiniteFields)
  in place of board package paths.
- **~1b/N05.** The Layer 3 Example now says that the zeros of the ink depend on how the corner values
  are listed. With the endpoint's Y-values listed as (−1, 1), the first zero moves to (1 : 1). The
  ink is nonzero at (1 : 0) and (0 : 1) for every listing.
- **~1a/C01, ~1b/N02 (shared addition ids).** I verified both overlaps:
  - AlgebraicModuliForArithmeticGeometry §1.10 is also added at the head of RankGapsOnThickCrosses,
    as "Detection of cohomology on thickenings";
  - SchemeAndStackFoundations §4.26 is also added at the head of ResolutionInPositiveCharacteristic,
    as "Ideal sheaves monomial along a strict normal crossings support".

  Neither review asks for an edit now. The ids are the main-rule ids that the worker's check
  accepts: main's SchemeAndStackFoundations Layer 4 ends at §4.25, and its
  AlgebraicModuliForArithmeticGeometry Layer 1 at §1.7a. The second roadmap to merge renumbers
  its addition and its citations at the port. If the blow-up unit moves off §4.26, the
  connectedness unit (§4.27) and every README citation of both move with it.

## Checks

**Elaboration.** I ran `lake env lean packages/TwistedBundlesAndHermitianPencilsPartII/Suggested.lean`
from the content checkout:

- exit code 0, with no errors;
- four warnings, each "declaration uses `sorry`", at lines 196, 208, 247 and 267.

The only object file used that was new to this file, `TauCeti.AlgebraicGeometry.Sites.Etale.MultiplicativeGroup`,
was present.

**Signatures.** I elaborated a scratch copy with `#check @name` for all 19 declarations, and with
two probes: the derivation of the deleted degree-n^e + 1 form, and "(n : k) ≠ 0 ⇒ 1 ≤ n". Both
probes elaborate.

- The 18 kept declarations have the elaborated types recorded before.
- The new theorem keeps every README hypothesis: `[IsAlgClosed k]`, `[Fact p.Prime]`,
  `[CharP k p]`, `0 < e` and `(n : k) ≠ 0`.
- The file has no `variable`, so no binder can be lost.

**Dependency check** (`gate --depcheck`). On the final README:

```
depcheck: 75 roadmaps, 265 edges, 0 problem(s)
```

The run before the last wording edit, which touched no Needs line, printed
`depcheck: 77 roadmaps, 278 edges, 0 problem(s)`. The reviews saw 76 roadmaps and 276 edges.
These totals drift with the shared board state. The new citation of EtaleCohomologyFoundations
§0.9 names a supplier the roadmap already had. There is no UPWARD and no CYCLE line.

**Citations** (`roadmaps resolve`). It lists only AlgebraicVectorBundles §4.3 and
SchemeAndStackFoundations §4.27, in Convention (iii). These are this package's own addition units,
which are not on main until the port. No Lean name is listed.

**Section check** (`gate --sections`), on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 025543fe4931 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures.** The brief listed none.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | EtaleCohomologyFoundations §0.9 | yes, main | yes: the Kummer c₁ and the projective-bundle formula; over a separably closed field ℙ^m has one Λ(−i) summand in degree 2i, generated by hyperplane powers, so H²(ℙ²_k, μ_n) = ℤ/n·c₁(O(1)) | used by the Check on ℙ²_k |
| 4.2(d) | 4.1(b), 4.1(f), 4.2(a) (this roadmap) | yes | yes | route of (d) |
| 4.2(d) | LefschetzPencilsAndVanishingCycles §2.5, EtaleCohomologyFoundations §§F.0.4 and F.10.2, TwistedBundlesAndHermitianPencils §§1.1 and 3.1 | yes (main; Part I at its open head) | yes, as the reviews' tables record for 4.2 | used only through the route of (a) and (b) |
| AlgebraicModuliForArithmeticGeometry §1.10 (unit) | Tau Ceti `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle` | yes, pin | yes: P_S(E) = Proj_S Sym E | name moved to the Tau Ceti group |

## Adversarial pass on the changed and added text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2(d) / `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero` | n = 1 | 1 • x = x, so the hypothesis is the conclusion | holds | none |
| same | n = 0; n = p | (0 : k) = 0 and (p : k) = 0, both excluded by hn. The Lean probe confirms that hn gives n ≥ 1 | the hypothesis is needed; nothing is claimed at p | none |
| same | p = 3, e = 1, n = 2 | Fermat quartic T⁴ = x⁴ − y⁴ + w⁴ in characteristic 3, a supersingular K3 surface. ρ = b₂ = 22, and H³(X, ℤ_ℓ) is torsion-free for a K3, so Br(X)[ℓ^∞] ≅ (ℚ_ℓ/ℤ_ℓ)^(22−ρ) = 0 | consistent | none |
| same | p = 2, e = 1, n = 3 | T³ = x³ + y³ + w³ in characteristic 2: a smooth cubic surface, rational, with Br = 0 | consistent | none |
| same | negative control: drop the Frobenius structure | a smooth quartic of finite height has ρ ≤ 20, so Br(X)[ℓ] ≅ (ℤ/ℓ)^(22−ρ) ≠ 0 | the special surface is needed, as the existing Check "The Frobenius twist cannot be dropped" says | none |
| route of 4.2(d): chart nonempty | the k-points over c_W = (0 : 1 : 0) | F_(q+1)(0, 1, 0, T) = T^(q+1) + 1 has q + 1 roots in the algebraically closed k, with y + w = 1 ≠ 0 there | the generic point lies in the chart | none |
| route of 4.2(d): smoothness | q + 1 modulo p | q + 1 ≡ 1, so N = q + 1 is a unit, and 4.1(b) applies | holds | none |
| 4.2(d) ⇔ the 𝔾_m-clause of 4.2(b) | X_S for a spectral sheet S with book F_(q+1) | (X_S, p_S, u_S) is a spectral cover of F_(q+1), hence an endpoint model, unique up to unique isomorphism over ℙ²_k (1.1(c)), so X_S ≅ X_(q+1) | same statement | none |
| Lean context | `#check @` | all binders explicit, none dropped; `Sheaf.H.{u,u,u,u+1}`, so H²(X, 𝔾_m) : Type u; HasExt.{u} is Mathlib's Grothendieck-category instance | holds | none |
| Convention (vi): the degree p^e + 1 form "follows at once" | d₀ from `exists_planeSheet_birational`, e = d₀ + 1, n = 2 and n = 3 | 2^(d₀+1) + 1 > d₀; the Lean probe proves it for every n ≥ 2 | holds | Lean statement deleted |
| Layer 3 Example: ink zeros | Y-values of Z listed (1, −1), then (−1, 1) | a_(Y,0) − a_(Y,1) = 2μ_A + 2μ_Z, zero at (1 : −1); then 2μ_A − 2μ_Z, zero at (1 : 1). At (1 : 0) δ = (2)(−2)(2)(−2) = 16 ≠ 0; at (0 : 1) δ = (2)(−2)(2i)(−2i) = −16 ≠ 0 (characteristic ≠ 2) | holds | sentence added |
| Dependencies of Layers 2 and 4 | each item against the Needs lines of 2.1–2.3 and 4.1–4.3 | 2.2: StableReduction §2.5 was missing; 4.2: RankGapsOnThickCrosses §1.1, SchemeAndStackFoundations §2.22 and PurityForFlatCohomology §§7.9 and 8.10 were missing, and ECF §0.9 is new | now equal | paragraphs completed |
| References, StacksVarieties | section tags | 0FD4 = Section 47, Bertini (line 4943); 0FVD = Section 48, Enriques–Severi–Zariski (lines 5072–5073), containing 48.2 = 0FD8 (line 5111) and 48.3 = 0FD9 (line 5173) | the old pointer was wrong | corrected |

## Maintainer notes

- **Lean names.**
  - Deleted from `Suggested.lean`: `exists_planeSheet_birational_pow_add_one` and
    `exists_digit_decomposition`.
  - Added: `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero`.
  - No roadmap on main, no board package and no open head cites the deleted names. I searched the
    board's packages and the content checkout.
- **Imports added** (all public):
  - `Mathlib.AlgebraicGeometry.Sites.AffineEtale`, for the sheafification and Grothendieck
    instances of the small étale site;
  - `Mathlib.CategoryTheory.Abelian.GrothendieckCategory.HasExt`;
  - `Mathlib.CategoryTheory.Sites.SheafCohomology.Basic`;
  - `TauCeti.AlgebraicGeometry.Sites.Etale.MultiplicativeGroup`.
- **Section ids.** No section id changed. The new clause is 4.2(d), inside the existing §4.2.
- **Shared addition ids.** See ~1a/C01 above. Whichever roadmap merges second renumbers its unit
  and its citations at the port.
- **Ownership.** The new statement is the hypersurface form of this roadmap's own 4.2(b) clause.
  `roadmaps grep` found no other roadmap, on main or at an open head, that states a vanishing of
  H²(−, 𝔾_m)-torsion for Fermat or Hermitian surfaces.
- **Untrusted text.** Nothing in either review asks for anything outside its findings. Nothing was
  suspicious.

## Beyond the filed text

- README 4.2(d), with its route and status, and its Lean statement
  `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero`. It is the hypersurface form of the
  𝔾_m-clause of the filed §15, and the filed §15 stays as 4.2(b).
- The sentence on how the corner values are listed, in the Layer 3 Example.

## Doubts about the filed text

None new. The earlier doubt stands: the OAI26lib files behind the statuses "proved in the
collection's Lean development" are not in the worker's cache, beyond `SurfaceDeformation/Main.lean`.
The statuses stay as filed.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §10 The projection and the positioning | 2.2(d) | reworded, as in the package. The statement is unchanged; its separate Lean form is deleted (it follows from `exists_planeSheet_birational`) |
| §13 The pencil | 3.2, Examples | same. A sentence was added to the Example |
| §15 Chern classes of the endpoint surface | 4.2(b) | reworded, as in the package. Unchanged; the hypersurface form 4.2(d) was added beside it |
| §16 Digit lemma, lattice, endpoint specification | 4.3(a) | reworded, as in the package. The statement is unchanged; its Lean form is deleted |
| Relation to Part III and to DivisorClassesOnSurfacesOverFiniteFields | Downstream consumers | reworded: "is planned to assemble", "is planned to rest"; the filed citation DCS §7 is kept as "(its §7)" |
| Why it matters (end goal) | Summary, first two sentences | reworded: "both of which DivisorClassesOnSurfacesOverFiniteFields is planned to state" |
