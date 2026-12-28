# FIX-RT-CrystalsAndSyntomicWindowsPartVII~1

This round answers two red-team reviews:

- RT-CrystalsAndSyntomicWindowsPartVII~1a: verdict accepted. It lists no finding, four small
  corrections (C01–C04) and two format notes (N01, N02).
- RT-CrystalsAndSyntomicWindowsPartVII~1b: verdict needs_changes. It lists two findings (F01, F02),
  three small corrections (C01–C03) and two format notes (N01, N02).

Each finding has its own section below. Where an item overlaps a finding, it is settled in that
finding's section. Small corrections and notes have a section only where I dispute them. All
other small corrections were applied, and the section "Small corrections and notes applied"
lists them.

## RT-CrystalsAndSyntomicWindowsPartVII~1b/F01 (P2) — applied

The finding is right.

- In the formal library, `Family` (DualAbelianFamily.lean) has the field `dual : DualPair A D P`
  (OAI26lib, DualAbelianFamily.lean line 26 of the file).
- `DualPair` (AbelianVarieties/Bi.lean) has the fields `left : A.AbVar` and `right : D.AbVar`
  (file lines 58–60).
- `AGp.AbVar` extends `Good` with the field `projective : IsProjective G.alg.π`
  (NumberTheory/Transcendence/MixedTate/AV/Motive.lean, file lines 48–49).
- AbelianDualityAndLifting §1.1(b), at the head of its pull request, ends: a dual pair of
  *projective* abelian schemes is a dual pair in the library's sense. Its clause (a3) says that
  projectivity over a general base is not asserted.

So 1.10 had dropped a hypothesis of the notion that the Conventions say it writes out. The
statuses of 1.1(g), 1.1(h) and 3.4–3.7 had therefore claimed closed terms at a generality the
library does not have.

What changed:

- **1.10, first bullet.** Old: "a dual pair … : abelian schemes `A` and `D` over `U` and a
  biadditive class …". New: "a dual pair … whose abelian schemes are projective: abelian schemes
  `A` and `D` over `U`, each projective over `U` in the sense of the Conventions of
  AbelianDualityAndLifting (by its §1.1(a), clause (a3), these are its good projective
  commutative groups …)".
- **Status of 1.10.** A sentence is added. It says that projectivity is the library's
  hypothesis, gives the locator (`Family.dual`, `DualPair.left`/`.right`), says that the closed
  terms are for these families, and says that the theorem of 1.10 does not use projectivity.
- **Zero-family Check of 1.10.** It now says why the identity of `U` is projective.

Pattern, repaired everywhere the notion is recalled:

- the Summary ("a projective abelian scheme `A` over the torus");
- the parenthesis of 1.1(g) that recalls 1.10;
- the Layer 1 Dependencies ("AbelianDualityAndLifting §1.1 (its clauses (a) and (b): projective
  abelian schemes, by clause (a3), and dual pairs)");
- Scope and ownership;
- the AbelianDualityAndLifting contract (projective morphisms, and clause (a3)).

The OAI26lib entry of `sources.toml` and the References now also list AbelianVarieties/Bi.lean.

Sibling: FunctionFieldLeadingTerms' accepted design also takes abelian schemes to be good and
projective (its Conventions, "Groups"). The two notions now agree.

## RT-CrystalsAndSyntomicWindowsPartVII~1b/F02, RT-CrystalsAndSyntomicWindowsPartVII~1a/N01 (P2) — applied

The finding is right, and its pattern is wider than the thirteen places it names.

I tested a scratch copy of the README with the section check:

- with section signs on NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIII,
  CrystalsAndSyntomicWindowsPartIV and AbelianDualityAndLifting, the check read all four open
  heads (#9780, #9802, #9807, #9810) and resolved every id;
- AbelianDualityAndLifting is now also an open roadmap pull request (#9810);
- a second test showed that CrystalsAndSyntomicWindowsPartVI is open too (#9837 at 9fd16aa), and
  its sections 1.1, 2.2, 2.3, 3.6 and 3.7, with the clauses used, are there.

What changed:

- `§` was added before every id of these five roadmaps on the lines of needs of 1.1, 1.10, 2.2,
  3.4, 3.5, 3.6, 3.7 and 3.9, and in the Dependencies of Layers 1, 2 and 3. For example,
  `NeronModelsAndHeights 2.2` → `NeronModelsAndHeights §2.2`.
- **Conventions, "Citations of other roadmaps".** The bare form is now kept only for
  CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII.

Those two are still board packages. A control with `CrystalsAndSyntomicWindows §1.1` and
`AbelianDualityAndLiftingPartII §1.1` gave `UNRESOLVED: … no roadmap has that name` (15 lines),
so for them the signed form cannot pass the check yet.

## RT-CrystalsAndSyntomicWindowsPartVII~1a/N02 (note) — disputed

The note asks for `NeronModelsAndSemistableAbelianVarieties §2.11` on the lines of needs of 2.2
and 2.8. On a scratch copy, the section check refused that form twice:

`UNRESOLVED: …README.md:644: NeronModelsAndSemistableAbelianVarieties §2.11: mentioned in the README, never defined`

It refused it again at line 791. The addition is applied to the supplier only when the package
is ported, so the needs lines keep the layer-and-title form. The Conventions paragraph on
citations now says this for sections that this roadmap adds, as it already did for
NeronModelsAndHeights' additions. The prose keeps citing §2.11 by its id.

## RT-CrystalsAndSyntomicWindowsPartVII~1b/C01 (small correction) — disputed

The correction asks the Scope sentence on 1.10 to name "FunctionFieldLeadingTerms §1.27" as a
second statement of families. I can find that section nowhere I can read:

- not in the board's accepted design of FunctionFieldLeadingTerms;
- not in any branch of the board;
- not in an open pull request (`roadmaps grep 'families over (a )?window'`: no match).

That design cites TransferToTheTorus §1.1 for families (its Conventions and its contract "From
TauCetiRoadmap.TransferToTheTorus"). Citing an unverifiable id would add a dangling citation. The
Scope sentence already names the owner, TransferToTheTorus.

The part of C01 that concerns the hypotheses is settled by F01. If a later FunctionFieldLeadingTerms
text states families, it comes after this roadmap in the merge order and should cite 1.10.

## Small corrections and notes applied

- **~1a/C01, ~1b/C03.** The Conventions ("Acceptance test") and the module docstring of
  `Suggested.lean` no longer say that the tangent module is absent. They now name
  `TauCeti.FunctorOfPoints.tangentSpace`, its semilinear base change
  `TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap` and
  `TauCeti.FunctorOfPoints.IsInfinitesimallyLinear`. They also say what is missing:
  - infinitesimal linearity is proved only for corepresentable functors
    (`TauCeti.FunctorOfPoints.isInfinitesimallyLinear_yoneda`, the only instance at the pin:
    InfinitesimallyLinear.lean:411);
  - so there is no module structure for a group over a base scheme that need not be affine.

  The decision not to state 2.2(f) stands.
- **~1a/C02.** 2.8, "Relation to 2.3" gains: "Like 2.3(e), (a) is a form of Lang's theorem, which
  OAI26TCD cites in its §13.2.2 as its reference [45, Theorem 1] (S. Lang, 1956)". I checked the
  locator: OAI26TCD lines 3197, 3321, 3857. The `cited_for` of OAI26TCD gained 2.8, and the
  References entry was updated to match. No new source key was added: the citation goes through
  the manuscript, as in 2.3.
- **~1a/C03.** 1.1 was added to the lines of needs of 3.6 (it uses `slack_v` and the disks of
  1.1(g)) and 3.7 (it uses `deep_b(j)` of 1.1(h)), and to the Layer 3 Dependencies.
- **~1a/C04, ~1b/C02.** `ℓ` is now "the returning series" in the Conventions, 1.1(g), 2.3(a), the
  Layer 1 Dependencies, Scope and the contract. The Conventions say that the word *periodic* is
  kept, as in CrystalsAndSyntomicWindows, for the `p`-adic notion of its §1.1(g).

  The filed clause of 2.3(b) now states its content: a series returns under `φ` exactly when its
  coefficients lie in one finite subfield, that is, when it lies in `ℓ`. It is marked as the
  description of `ℓ` in CrystalsAndSyntomicWindows §1.1(a), since returning under `φ = a⁻¹` and
  under `a` are the same.
- **~1b/N01.** The Conventions define a *good test ring*: weakly complete at `p` (with the
  AbelianDualityAndLiftingPartII §1.1(a) citation), with `p` a nonzerodivisor. This is the
  convention of Part III (open head, Conventions) and Part VI. The Conventions also note that Part
  I's test rings allow `p = 0`.
- **~1b/N02.** The addition unit now reads "Neighbours, each of another generality and used by no
  route:".

## Adversarial pass on the changed and added text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.10 with projective `A`, `D` | zero family `A = D = U` | `Proj ℤ[x₀] = Spec ℤ`; identity `U → U × Spec ℤ = U` is a closed immersion | projective, still a family | Check says so |
| same | constant family `E_U`, `E ⊂ ℙ²_(𝔽_p)` an elliptic curve | `E_U → ℙ²_U = U ×_ℤ ℙ²_ℤ` closed immersion | projective; the Check of 2.3(e) still applies | none |
| same, the theorem | `a_U` Cartesian; any `A` | the route uses only `A ≅ G_N ×_B U` and fibre duality | projectivity unused by the theorem, needed only for the library's closed terms | said in the status |
| 1.1(g) recall, Summary | as 1.10 | same notion | agree | reworded |
| 2.3(b) series clause | `Σ T^i` (all `c_i = 1`); `c_i` generating `𝔽_(p^(2^i))`; `α ∈ 𝔽_4∖𝔽_2` constant | `φ(1) = 1`, period 1; no `m` with all `c_i ∈ 𝔽_(p^m)`; `φ²(α) = α` | returns ⇔ coefficients in `𝔽_(p^m)` for some `m` (`φ^m(c) = c ⇔ c^(p^m) = c`) | reworded |
| Conventions, `ℓ` | `α` above | returning under `a` (`a²(α) = α`) and under `φ` (`φ²(α) = α`) alike | same set | reworded |
| Conventions, good test ring | `ℤ_p`; `k̄((u))`; `ℤ` at `p = 3` | weakly complete, `p` regular: good; `p = 0`: a test ring of Part I but not good; `1 − 3` not a unit: not weakly complete | definition separates them | added |
| 2.8 Lang locator | `𝔾_m`, `d = 1`, `K = 𝔽_p` | graded map `z ↦ z − φ(z)`; `z = y^p` gives Artin–Schreier `y^p − y = c`, Lang's map `F(y) − y` | agrees with Lang's theorem for the pro-unipotent level | added |
| needs of 3.6, 3.7 | `γ = slack_v` (1.1(g)), `disk_(geo_v)` (1.1(g)), `deep_b(j)` (1.1(h)) | 1.1 precedes Layer 3; no cycle | edge correct | 1.1 added |
| tangent-space sentence | instances of `IsInfinitesimallyLinear` at the pin | one, `isInfinitesimallyLinear_yoneda` (InfinitesimallyLinear.lean:411); `instModule` needs the class (line 319); base change along `φ : A ⟶ A'` in `CommAlgCat R` (BaseChange.lean:112) | affine only | reworded |
| signed citations | the 5 roadmaps × ids | each id is a `###` heading at its head (see table) | resolve | signs added |

The other Checks that use the changed objects were recomputed:

- the 1.10 Checks (zero family; `a_U = 0`);
- the 2.3(a) Check (`φ(α) = α + 1`);
- the 2.3(b) Check (a non-returning series).

All agree with the reworded text.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NeronModelsAndHeights §1.1 | yes (#9780 head, `### 1.1`) | yes | (a) Laurent rings and ends; (b) the line `Line_p` |
| 1.1 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | (a) groups over a base; (g) tangent modules, `Hom_R(s^*ω_G, R)` |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (#9837 head) | yes | (g) conditions |
| 1.10 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | (a3) projective abelian schemes; (b) dual pairs, ending with the formal library's sense |
| 1.10 | NeronModelsAndHeights §1.1 | yes (#9780 head) | yes | (b) the line and its torus window |
| 1.10 | NeronModelsAndHeights §2.2 | yes (#9780 head) | yes | (a) Néron models of a commutative group over `Spec K` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2 | yes (#9802 head) | yes | (a) gluing, (c) congruence subgroups, (e) first-order parts |
| 2.2 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | (g) |
| 3.4 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (#9807 head) | yes | (e) packages, (L4), (L5), first-order law (N) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.2 | yes (#9837 head) | yes | (a) probes, (f) the lifts of the torus |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes (#9837 head) | yes | `Q̄`, `ins̄`, `point̄`, `liftP` with `liftP∘point̄ = pⁿ` |
| 3.5 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes (#9837 head) | yes | (c) `d̄`, `θ̄`, `bot̄` |
| 3.6 | 1.1 | yes | yes | (g) slack, disks |
| 3.6 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (#9807 head) | yes | (e) |
| 3.6 | CrystalsAndSyntomicWindowsPartVI §2.3 | yes (#9837 head) | yes | the maps modulo `pⁿ` |
| 3.7 | 1.1 | yes | yes | (g) disks, (h) `deep_b(j)` |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (#9807 head) | yes | (e) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §§1.1, 2.2, 2.3, 3.6, 3.7 | yes (#9837 head) | yes | (g) conditions; (f) local probes; `Q̄`; `tail(n, j)` at the opening of 3.6; tail vectors at the opening of 3.7; (a) tail sides and `Tail(c, d, n, j)` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.7 | yes (#9837 head) | yes | (g); (a) |

These citations were unchanged and were checked again in their accepted board texts:

- CrystalsAndSyntomicWindows 1.1, 1.2 and 2.3;
- AbelianDualityAndLiftingPartII 1.1, 1.2 and 3.5;
- the NeronModelsAndSemistableAbelianVarieties Layer 1 Lie-bundle section: §1.13 at the #9780
  head, which adds it.

## Checks

- **Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean`, run
  from the content checkout, exited 0. Its only message was
  `Suggested.lean:92:8: warning: declaration uses `sorry`` (`level_lang`). Only the module
  docstring changed.
- **Elaborated signatures.** I put `#check @name` for `pointOver`, `transport`, `congruenceLevel`
  and `level_lang` in one scratch file and elaborated it. The types are unchanged from the
  worker's `signatures.md`, and every binder of 2.8(a) is present: `Fact p.Prime`, `Finite K`,
  `CharP K p`, `IsAlgClosed k`, `Nat.card K = p ^ e`, `0 < d`, `e ∣ d`, `hτ`, `GrpObj`,
  `IsCommMonObj`, `Smooth`, `IsSeparated`, `QuasiCompact` and `1 ≤ j`.
- **The new Tau Ceti names.** They are not imported by `Suggested.lean`, and their object files
  are not built at the pin. I checked them at the pinned source instead:
  - `tangentSpace`: TangentSpace.lean:61;
  - `IsInfinitesimallyLinear`: InfinitesimallyLinear.lean:71;
  - `isInfinitesimallyLinear_yoneda`: InfinitesimallyLinear.lean:411;
  - `tangentSpace.baseChangeSemilinearMap`: BaseChange.lean:112.

  All four are in the namespace `TauCeti.FunctorOfPoints`.
- **Dependency check**, on the final README (the same output as the run before the Part VI signs
  were added). There is no UPWARD, CYCLE or moved line.

```text
depcheck: 162 roadmaps, 1084 edges, 0 problem(s)
```

- **Section check**, on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeights (#9780 at 2acd001); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

  Before this round, the check read only DivisorClassesOnSurfacesOverFiniteFieldsPartIII. It now
  reads the five supplier heads whose ids carry the sign.

## For the maintainer

- No section id, Lean name or supplier addition changed. The addition unit changed only in its
  "Neighbours" sentence. `additions.json` and `plan.json` are unchanged.
- The supplier citations now depend on five open roadmap pull requests: #9780, #9802, #9807,
  #9810 and #9837. All five are earlier in the merge order. The new sign on
  CrystalsAndSyntomicWindowsPartVI ids makes #9837 a dependency of this roadmap; before this round
  the section check did not read it.
- Once CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII are in pull requests, their
  ids can take the sign too, and the Conventions exception can then be dropped.
- r1b asked why 2.8 assumes `G` commutative. The route applies 2.2(a) (onto), which is for
  additive maps of abelian groups. It also needs `x ↦ x·G(φ^d)(x)⁻¹` to be a homomorphism, which
  needs commutativity. `Suggested.lean` carries `IsCommMonObj` to match. Nothing was changed.
- Ownership against open pull requests: the open heads were searched for families over a window
  (no match besides this roadmap). Nothing new is owned by this round.

## Beyond the filed text

- 1.10: projectivity of `A`, `D` stated explicitly, with the sentence on the library's closed
  terms.
- The Conventions definition of a good test ring.
- The sentence in the Conventions and the docstring naming Tau Ceti's tangent space of a functor
  of points.
- The Lang locator in 2.8.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1(g) family ("TransferToTheTorus: abelian schemes A, D over the torus in duality …") and "Owned elsewhere" (TransferToTheTorus §1(a), families) | 1.10, 1.1(g), Summary | corrected: RT-CrystalsAndSyntomicWindowsPartVII~1b/F01. Filed "abelian schemes A, D over the torus in duality" → "a dual pair of projective abelian schemes" (the library's notion) |
| §1(g) `expand_v` ("the periodic series") | 1.1(g) | reworded: "the returning series `ℓ`", the same set |
| §3(a) ("a periodic series x ∈ Lg") | 2.3(a) | reworded: "a returning series `x ∈ ℓ`" |
| §3(b) ("returns … iff it is a periodic series ((a))") | 2.3(b) | reworded: "iff all its coefficients lie in one finite subfield, that is, iff it lies in `ℓ`", marked as the description in CrystalsAndSyntomicWindows §1.1(a) |
| "Owned elsewhere", Part I's periodic series | Scope; contract of CrystalsAndSyntomicWindows | reworded ("returning series") |
| §1, §2, §4, §5, §6, §7 Needs | needs lines of 1.1, 1.10, 2.2, 3.4, 3.5, 3.6, 3.7 (and 3.9) | reworded: section signs on the ids of the open suppliers; 1.1 added to 3.6 and 3.7 (RT-CrystalsAndSyntomicWindowsPartVII~1a/C03) |
| §3 Known (Lang) | 2.3 remark; 2.8 "Relation to 2.3" | same in 2.3; the locator repeated in 2.8, which is beyond the filed text |
