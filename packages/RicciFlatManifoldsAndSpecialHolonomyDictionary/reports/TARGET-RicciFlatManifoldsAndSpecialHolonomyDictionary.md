# Triage report: TARGET-RicciFlatManifoldsAndSpecialHolonomyDictionary

**Verdict: `design`**, name `RicciFlatManifoldsAndSpecialHolonomyDictionary` (unused by any
roadmap, pull request or package). Three of the 22 filed definitions are already owned by an open
pull request and are cited, not planned again. Five prerequisites are missing everywhere and are
to be stated here. Details are in packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/target.md.

## 1. Consolidation with the board

I compared the target, by object, with every open target and design on the board. None plans
these objects, so there is no merge.

- **Packages with files on the board.** I grepped every board package's target.md and filed.md
  for G₂, hyperkähler, Calabi–Yau, Fujiki, Bogomolov, Lagrangian fibration, holonomy,
  hypersymplectic, conifold and "asymptotically conical". The only hits on open designs are in
  SymplecticContactAndFloerTopologyDictionary, where "holonomy" means the holonomy of a local
  system: unrelated.
- **Targets with no file yet.** I read issues #41462, #41463, #41465, #41466, #41468 and #41469
  read-only. Only ToricLogarithmicAndTropicalGeometryDictionary (#41468) mentions Calabi–Yau: its
  "maximally degenerate Calabi–Yau spaces" of the Gross–Siebert programme are a different object.
- **The board packages index** lists no package under review.

## 2. Ownership searches

I searched main and the 438 open roadmap pull requests with `roadmaps grep`, and the pinned Tau
Ceti library with grep.

**Already owned.** HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774, merge order 513) owns
three filed entries:

| Filed entry | Owner section |
| --- | --- |
| Hyperkähler manifold (6 papers) | §1.1 hyperkähler structures, every dimension 4m |
| Hyperkähler rotation | §1.3 twistor sphere and rotations |
| Definite triple of 2-forms | §0.2, with ω_a ∧ ω_b = 2Q_ab μ (SZ24 Definition 2.9) |

The filed "Why it matters" says no roadmap on main or in an open pull request states these
definitions. That is wrong for these three; the claim is disputed in target.md Scope. The same
roadmap's "Scope and ownership" puts compact IHS manifolds and AC Calabi–Yau metrics in higher
dimensions outside it, so the rest of the target does not overlap it.

**Not owned anywhere** (searches returned no match on main or in any open pull request):

- G₂-structures, positive 3-forms, torsion-free G₂ and G₂-holonomy. Patterns: "G₂-structure",
  "positive 3-form", "twisted connected sum", "hypersymplectic", "holonomy G₂".
- The compact G₂ ⊂ SO(7). The only G₂ group anywhere is split G₂ = Aut(O) for octonion algebras
  over fields (ExceptionalThetaCorrespondencesForG2 §0.1); LieHighestWeight only mentions "compact
  G₂/F₄" in a reference. Tau Ceti has the real division octonions `TauCeti.DivisionOctonionReal`
  (Analysis/CayleyDickson/Quaternion.lean) but no G₂.
- Calabi–Yau cones, AC and ACyl Calabi–Yau, Candelas–de la Ossa. Pattern:
  "Calabi.Yau cone|asymptotically conical|asymptotically cylindrical|conifold|Candelas|...".
  - MinimalModelProgramDictionary §6.2 (#6482) owns the resolved conifold as a variety, with the
    equation xy = zw.
  - MeanCurvatureFlowDictionary §2.4 (#6329) has AC *hypersurfaces*, a different object.
  - DonaldsonThomasTheoryDictionary (#6898) has algebraic Calabi–Yau threefolds.
- A metric Calabi–Yau manifold: none. CalibratedGeometry 5.3 has the normalised holomorphic volume
  form, and its scope excludes exceptional holonomy and associative calibrations
  (CalibratedGeometry README, "Owned elsewhere", last item).
- BBF form, Fujiki constant, K3^[n] type, Lagrangian fibrations: none.
  - "Beauville" hits are Beauville–Laszlo or Beauville's surfaces book.
  - MotivesAndAlgebraicCycles §7.4 uses "K3^[n]-type" in one check without defining it.
  - K3SurfacesAndSymplecticBoundedness has no BBF form.
- The Riemannian holonomy group, spin diffeomorphisms, the C^∞ topology on metrics, and
  deformation equivalence of compact complex manifolds: no section names any of them.
  SmoothBundlesConnections B5.2 has holonomy of principal connections in general.

**Supplier sections checked** (headings read):

- On main:
  - CalibratedGeometry 4.3, 5.3
  - K3Surfaces 2.1, 3.1, 5.2
  - PositiveMass 0.1
  - SmoothBundlesConnections B2.5, B5.2
  - SpinGeometry 4.2, 4.4, 5.0–5.1
  - GeometricTopology 1.3, 3.1
  - SchemeAndStackFoundations 4.14, 5.8 (HRR is algebraic only)
  - EtaleCohomologyFoundations F.2.2, EC.6
  - ComplexComparisonPartII C-1.1, C-1.3
  - ComplexTori
  - FourManifolds
  - Completed/IntegralLattices
  - Completed/HopfRinow
  - CharacteristicClasses (Todd classes)
  - RiemannianGeometry §1.3 (warped products; no holonomy group)
- Open pull requests: LengthSpacesAndPointedLimitsDictionary §3.1 and §2.4 (#6314);
  MinimalModelProgramDictionary §6.2 (#6482); HyperkahlerAndQuaternionKahlerGeometryDictionary
  §§0.2, 1.1–1.3, 2.2, 3.2, 4.2–4.3 (#6774).
- All three open dictionaries are in board/merge-order/ORDER.txt (positions 513, 404, 511), so
  supply runs one way.
- `roadmaps resolve` on target.md: no cross-roadmap citation or Lean name found nowhere.

## 3. Why `design`, not `part-ii` or `duplicate`

- **Not a duplicate.** The core (G₂, Calabi–Yau ends, twisted connected sums, IHS) has no owner;
  only three of 22 entries do.
- **Not a Part II.** It does not continue any one roadmap. It sits beside
  HyperkahlerAndQuaternionKahlerGeometryDictionary and cites it, and that dictionary excludes this
  material by its own scope.

## 4. Corrections and generality

**General forms beside the filed ones** (all filed forms are kept):

- **AC:** the Riemannian AC manifold (CH13 Definition 1.11).
- **ACyl:** the Riemannian ACyl manifold of HHN15 Definition 1.1, and ACyl Calabi–Yau of any
  dimension.
- **Twisted connected sum:** the ϑ-twisted connected sum (Nor23), with the ϑ-hyperkähler rotation
  (Nor23 Definition 1.8).
- **K3^[n] type:** general deformation equivalence first.
- **ℓ-adic BBF form:** transport along explicit lifting data, with Cha16 Theorem 2.4 as the
  instance.

**Homonym.** The twisted-connected-sum "hyperkähler rotation r : Σ₊ → Σ₋" (CHNP15
Definition 3.9) is not HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3's rotation. It is
owned here under a distinct name.

**Order.** "Homotopy of G₂-structures" is listed after the moduli space that needs it; the design
puts it first.

**Filed checks recomputed:**

- (ι_{e₁}φ₀)² ∧ φ₀ = 6e¹²³⁴⁵⁶⁷;
- ω₀³/6 = (i/8)Ω₀ ∧ Ω̄₀ on the Calabi–Yau cylinder;
- the gluing map (θ, t, α, x) ↦ (α, −t, θ, r(x)) and the π/2 rotation relations;
- the conifold degrees;
- P_{K3^[2]}(t) = (t + 6)(t + 4)/8 with P(0) = 3 and a₂ = c_X/4! = 1/8;
- φ₀ = −(−id)*φ₀ with opposite orientation.

All are correct.

**Convention conflicts found** (listed in target.md Risks):

- The filed hypersymplectic entries use two signs for the T³ form.
- With φ₀, the filed check's triple is (ω_I, ω_J, −ω_K), unoriented in
  HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2's sense.
- FY17 eq. (2) and Liu24 eq. (1) use dt¹²³ − Σ dt^i ∧ ω_i.
- The filed definite-triple normalisation (factor 2) differs from the torsion-free entry (no 2).
- CH24 ωⁿ = i^{n²} Ω ∧ Ω̄ against CalibratedGeometry 5.3.

## 5. Sources

**Fetched through the sources service, all open-repository (arXiv) and certified:** CGN25, CH24,
CH13, LZ26, HHN15, CHNP15, Kov03, Nor23, Bry05, FY17, Liu24, Huy99, DHMV24, Cha16, MSYZ25, Mat99,
Mat01, Mat00, SZ24, CVZ24, KR24.

**Paywalled ones resolved to arXiv.** The DOIs of Liu24, LZ26 and MSYZ25 resolved only to
paywalled or PDF-less pages. I found their arXiv ids by web search (2202.07151, 2409.10275,
2408.14775) and refetched under the same keys. The automatic `[[missing]]` entry for Liu24 is
therefore withdrawn.

**Uncertified:** CdlO90 (Elsevier, paywalled), cited by pages 246–268 only.

**Withdrawn:** Beauville 1983 (J. Differential Geom., Project Euclid page with no PDF). The
definitions it would support are restated openly in Huy99 1.1/1.9 and DHMV24 §2.1. Its automatic
`[[missing]]` entry is withdrawn, and the scratch needs-references.toml was removed. **No text is
requested.** `sources check` reports 0 problems.

**Witnesses** (worker extractions):

| Locator | Witness |
| --- | --- |
| CH24 Definitions 1.1–1.4 | CH24 lines 74–118 |
| LZ26 Definition 2.5 | LZ26 lines 187–192 |
| HHN15 Definition 1.1 | HHN15 lines 63–70 |
| CHNP15 eq. (2.2) | CHNP15 line 456 |
| CHNP15 eq. (2.3) | CHNP15 lines 459–465 |
| CHNP15 Definitions 2.11–2.12 | CHNP15 lines 520–530 |
| CHNP15 Definitions 2.29, 2.31, 2.32 | CHNP15 lines 697–727 |
| CHNP15 Definitions 3.1, 3.3 | CHNP15 lines 822–840 |
| CHNP15 Definition 3.5 | CHNP15 lines 868–875 |
| CHNP15 Definition 3.9 | CHNP15 lines 936–938 |
| CHNP15 eqs. (3.10)–(3.11) | CHNP15 lines 943–948 |
| CGN25 eq. (7) | CGN25 lines 364–370 |
| CGN25 eq. (10) | CGN25 lines 398–402 |
| CGN25 Definitions 2.2–2.3 | CGN25 lines 452–466 |
| Nor23 Definition 1.8 | Nor23 lines 329–338 |
| Bry05 Definition 1 | Bry05 lines 79–84 |
| Bry05 Remark 6 | Bry05 lines 568–571 |
| FY17 eq. (2) | FY17 lines 75–77 |
| Liu24 eq. (1) | Liu24 lines 160–163 |
| Liu24 Definition 2.1 | Liu24 lines 268–269 |
| Liu24 eq. (45) | Liu24 lines 1404–1409 |
| Huy99 1.1 | Huy99 lines 123–125 |
| Huy99 1.9 | Huy99 lines 269–271 and 313–314 |
| DHMV24 eq. (3) | DHMV24 lines 212–219 |
| DHMV24 eq. (6) | DHMV24 lines 246–256 |
| DHMV24 §3 | DHMV24 lines 288–292 |
| Cha16 Theorem 2.4 (iii) | Cha16 lines 204–206 |
| Mat99 Theorem 2 and Example | Mat99 lines 43–55 |
| Mat01 Theorem 1 | Mat01 line 12 |
| Mat00 Theorem 1 | Mat00 line 19 |
| MSYZ25 §1 | MSYZ25 lines 61–69 |

## 6. Notes

- Nothing in the issue text, pull requests or fetched pages tried to instruct the worker; nothing
  suspicious to quote.
- No Lean was run (triage writes none).
- Files written:
  - packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/target.md
  - packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml (via the service, with
    locators corrected by hand to the verified ones)
  - this report
