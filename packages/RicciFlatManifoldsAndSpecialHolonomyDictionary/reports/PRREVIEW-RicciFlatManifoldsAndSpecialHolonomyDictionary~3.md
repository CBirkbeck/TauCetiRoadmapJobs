# Review of RicciFlatManifoldsAndSpecialHolonomyDictionary (pull request #9035 at 21b1eb5)
**Verdict:** needs changes

**Summary.** Changes are needed because §9.3 still attributes diffeomorphism invariance to a supplier section from which this revision removed that result. The earlier Summary and spin-terminology corrections are repaired. There is one small correction to the PR description and one carried format note, neither blocking; no new question requires human adjudication.

## R01 (P2) — Section 9.3 still imports diffeomorphism invariance from a section that no longer states it

The inference from different Betti numbers to different deformation classes needs the diffeomorphism theorem, so its prerequisite must point to a section that supplies it. In `TauCetiRoadmap/RicciFlatManifoldsAndSpecialHolonomyDictionary/README.md`, §9.3, lines 1236–1238, says “ComplexKahlerGeometry §1.5 proves that it is an equivalence relation and that deformation equivalent manifolds are diffeomorphic”. This revision removes that theorem from `TauCetiRoadmap/ComplexKahlerGeometry/README.md`, §1.5: lines 319–325 now require equivalence and equality of complex dimensions only. The third Check of §9.3, lines 1278–1280, still uses diffeomorphism invariance to separate a K3 surface from a complex two-torus.

The existing owner is `TauCetiRoadmap/SmoothBundlesConnections/README.md`, §B1.5, lines 663–674: proper surjective submersions over connected bases have diffeomorphic fibres. The dictionary's own supplier contract already names this route at lines 1590–1594. Attribute the diffeomorphism conclusion there and in §9.3 to §B1.5, explicitly derive it along the finite chain of families, and include SmoothBundlesConnections §B1.5 in §9.3's Needs and Layer 9's Dependencies. This repairs the citation without restoring the deleted dependency inside ComplexKahlerGeometry.

## Deferred findings

- D01 — stands

## C01 — The description should name GL(7, ℝ) as the group with the open orbit

Both the `roadmap-summary` block and the prose paragraph beginning “This roadmap is the dictionary” attach “with open orbit” to the stabiliser G₂. This leaves the acting group unclear: G₂ fixes φ₀, so its orbit of φ₀ is a singleton. The README's first headline, lines 22–26, and `Suggested.lean`, lines 169–171, instead specify the GL(7, ℝ)-orbit. In both places, write “G₂ is a compact fourteen-dimensional subgroup of SO(7), and the GL(7, ℝ)-orbit of φ₀ is open.”

## N01 — The two conventions for q in §§7.1–7.2 still differ by a factor of two

In `TauCetiRoadmap/RicciFlatManifoldsAndSpecialHolonomyDictionary/README.md`, line 929 uses `ω_a ∧ ω_a = 2 q_aa μ₀`, while line 939 introduces q without the factor 2. Defining q when first used with one convention would remove the ambiguity; the normalised Q is unchanged.

## Previous findings

The previous report had no blocking findings.

- C01 — not repaired: deferred (D01).
- C02 — repaired: the Summary, lines 7–14, now names all seven research programmes listed under Downstream consumers.
- C03 — repaired: §§5.3 and 6.2 now distinguish diffeomorphisms preserving P from spin diffeomorphisms with a chosen lift.
- N01 — not repaired: the two q conventions remain at lines 929 and 939; carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary's research motivation | Compare the named programmes with Downstream consumers and seven sources | Seven named programmes; seven matching entries; no new target | Supported | Previous C02 repaired |
| §5.3 spin homotopy relation | Identity on connected spin T⁷ | Two lifts +1, −1; both pull φ₀ back to φ₀; one underlying identity | Same homotopy relation | Previous C03 repaired |
| §6.2 spin quotient | Identity on T⁷ and T⁷ ⊔ T⁷, contained-holonomy variant | Kernel sizes 2 and 4; every kernel element sends g to g; orbit sets agree | Lift choices do not change quotient | Previous C03 repaired |
| §6.2 quotient maps and isotopy Check | Translation x ↦ x+a on flat T⁷ | f_t(x)=x+ta; df_t=Id; f_t*P=P, f_t*g=g; [g] maps to [g] twice | Stated quotient direction | Terminology repaired |
| §9.3 diffeomorphism/Betti consequence | K3 surface versus complex two-torus | Complex dimensions 2=2; b₂(K3)=3+19=22, b₂(T⁴)=binom(4,2)=6 | Dimension equality alone does not supply the Check | R01 |
| §9.3 fibre comparison | Elliptic curves at τ=i and τ=exp(πi/3) | Both underlying real tori: b₁=2, b₂=1; holomorphic automorphism orders 4 and 6 | Ehresmann supplies diffeomorphism, not biholomorphism | R01 |
| PR description's orbit | φ₀ under G₂ and under scalar matrices in GL(7, ℝ) | G₂ orbit={φ₀}; (t Id)*φ₀=t³φ₀; t→1 gives distinct nearby forms | Acting group must be explicit | C01 |
| §§7.1–7.2 normalisation | Standard hyperkähler triple, μ=μ₀ | q=Id versus 2Id; determinants 1 versus 8; Q=Id in both | Normalised statement unchanged | N01 |

Rows for untouched statements stand as in the previous review of 4113bca.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on smooth finite-rank bundle sections |
| 5.3 | GeometricTopology §3.1 | yes | yes | Diffeomorphisms; smooth isotopies give paths |
| 5.3 | SpinGeometry §4.5 | yes | yes | Underlying maps preserve P; a spin diffeomorphism includes a lift |
| 6.2 | ComplexKahlerGeometry §5.3 | yes | yes | Smooth-section topology; M is closed |
| 6.2 | GeometricTopology §3.1 | yes | yes | Topological group for compact M |
| 6.2 | SpinGeometry §4.5 | yes | yes | Preserving subgroup contains isotopy endpoints |
| 6.2 | RiemannianGeometry §1.4 | yes | yes | Holonomy, pullback conjugation and constant scaling |
| 9.3 | ComplexKahlerGeometry §1.5 | yes | partly | Families and dimension invariance remain; diffeomorphism conclusion removed: R01 |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | Hodge decomposition; projective submanifolds are compact Kähler |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert schemes for projective schemes over a field |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | Scheme analytification |
| 9.3 | K3Surfaces §§1.1 and 2.1 | yes | yes | Analytic K3 surfaces, simple connectivity and cup lattice |
| 9.3 | K3Surfaces §3.1 | yes | yes | Proper analytic families; differentiable local trivialisation |
| 9.3 supplier contract | SmoothBundlesConnections §B1.5 | yes, on main | yes | Correct owner of the missing section-level prerequisite in R01 |

- Source checks: CGN25 Introduction, Theorems 4–5 and §1.1; CH24 Introduction; LZ26 Theorem 1.1; Liu24 Abstract; DHMV24 Abstract; MSYZ25 Theorem 0.2; Cha16 Theorems 1.2–1.3. The changed sampled passage is §6.2; §9.3 was also checked because its supplier changed.
- Pinned declarations read: `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` in `TauCeti/Topology/VectorBundle/OrthonormalFrame/Twist.lean:312`; `Diffeomorph.orientationPreservingSubgroup` in `TauCeti/Geometry/Manifold/Orientation/Preserving.lean:918`; `TauCeti.Diffeotopy` in `TauCeti/Geometry/Diffeomorphism/Diffeotopy/Basic.lean:102`.
- Fourteen cross-roadmap citation rows above; changed supplier passages read at this head, unchanged suppliers checked on main. The ownership search confirms SmoothBundlesConnections §B1.5 already owns Ehresmann's theorem.
- Automatic checks: the worker reports all checks passed at 21b1eb5, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside.
- Independent dependency check: `depcheck: 161 roadmaps, 850 edges, 0 problem(s)`. Independent section check output:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
      sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Independent `lake env lean` elaboration passed with six `sorry` warnings only. All 11 supplied elaborated types were read; no binders changed. Suggested.lean is byte-for-byte unchanged since 4113bca, so the earlier one-tactic probes stand.
- Filed text: 3 sections compared (homotopy, G₂-metric moduli, K3^[n]-type, board issue 41467); departures: none. The added motivation names existing consumers; it adds no target.
- Outside-folder diff: only the four declared supplier folders and the declared fingerprint record; no other changes. This new folder has no base-unit fingerprint transitions; metadata retains `topic = "math.DG"`, `core = true`.

Overlap check: the previous scope audit of HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry, K3Surfaces, PositiveScalarCurvature and SymplecticContactAndFloerTopologyDictionary stands; no object was added or reassigned here. Definite and hyperkähler triples/rotations remain with the first, calibrated forms with the second, K3 geometry with the third. The new supplier mismatch concerns SmoothBundlesConnections §B1.5, not a second owner. The shared ComplexComparisonPartII id remains D01.

Source independence: changed passages only; 9 passages compared with 7 sources, no copied expression beyond standard terminology. Largest locator share remains CHNP15, 38 of 157, as counted in the previous review; no locator or layer changed, so its independent-arrangement assessment stands.

Research link: Layers 5, 6 and 8 are the notions in which Crowley–Goette–Nordström (2025) state the ν̄-invariant and G₂ moduli; Layers 2–3 those of Conlon–Hein (2024); Layer 7 those of Liu (2024); Layer 9 those of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the README's Downstream consumers and on CGN25 §§1.1, 2.1–2.3, CH24 §1.2, DHMV24 §2, read.

Scope: mainstream mathematics — differential and complex geometry; headline targets in CHNP15 (Duke Math. J. 164, 2015), FY17 (Duke Math. J. 167, 2018), CGN25 (Invent. Math. 239, 2025), Huy99 (Invent. Math. 135, 1999), DHMV24 (J. Amer. Math. Soc. 37, 2024); venues from the filed DOIs and the sources' own headers, publisher pages not opened; no cited author is the pull request's author.

## Not verifiable

- CdlO90 remains settled as uncertified; its unchanged locator was not reopened. No changed passage needed its text.

## Source issues

- none

## For the human reviewers

- none
