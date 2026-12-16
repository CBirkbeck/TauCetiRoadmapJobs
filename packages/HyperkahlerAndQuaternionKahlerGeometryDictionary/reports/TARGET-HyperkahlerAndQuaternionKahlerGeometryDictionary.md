# TARGET-HyperkahlerAndQuaternionKahlerGeometryDictionary: triage report

**Verdict: design.** Name `HyperkahlerAndQuaternionKahlerGeometryDictionary` (the suggested name),
no base, no owner. The brief for the design job is
`packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/target.md`, and the sources are in
`packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/sources.toml` (`sources check`: 0
problems). No text is requested, and there is no `needs-references.toml`.

## What was filed

The brief's copy of the target is truncated, so the full statement was read from board issue
#34610 in TauCetiProject/TauCetiRoadmapJobs. It files a dictionary roadmap of 17 definitions in 9
layers, with checks and Needs lines:

- gravitational instanton and Gibbons–Hawking ansatz;
- ALG and ALG* manifolds, and their model ends;
- quaternion-Kähler structure and hyperkähler triple;
- ALF, ALH and ALH* manifolds;
- hyperkähler quotient and conjugate special coordinates;
- Nakajima metric and the moduli space of `SU(2)` monopoles;
- twistor sphere and Taub–NUT space.

It adds the rules "one place per notion", "no gaps", "one numbered section per definition with
its own Needs line" and "`Suggested.lean` declares what the pinned libraries can express". It lists
four known sources (SZ24, CVZ24, KR24, Hum26) and gives the licence class as "Unknown". Nothing in
the issue or in any fetched text asked for an action, so nothing suspicious is quoted here.

## Step 0: consolidation with open targets and designs

The open jobs in the brief are TARGET-TriangulatedGenerationAndDecompositionsDictionary (#34611),
DESIGN-HarmonicMapsDictionary (#35722) and DESIGN-DonaldsonThomasTheoryDictionary (#35705). I
compared them by mathematical object. Their target files mention no hyperkähler structure,
gravitational instanton, quaternion-Kähler structure, Nakajima or quiver variety, hyperkähler
moment map or monopole. HarmonicMaps works with harmonic maps into Hadamard spaces and
DonaldsonThomas with moduli of sheaves; neither defines a hyperkähler quotient. So there is no
overlap, and nothing to merge.

## Step 1: is it planned already?

Searches used `roadmaps grep` (main and the heads of the 317 open roadmap pull requests),
`roadmaps show`, `roadmaps list` and the board package index.

| searched | found |
|---|---|
| `hyperk(ä\|a)hler` | K3Surfaces §2.1 (the K3 triple `I, J, K` from the Ricci-flat metric) and §5.2 (the K3 twistor family); passing mentions elsewhere. No general definition. |
| gravitational instanton | nothing on main or in open pull requests. LengthSpacesAndPointedLimitsDictionary (#6314) names "gravitational-instanton roadmaps" only as future consumers. |
| Gibbons–Hawking | HorizonThermodynamics and CosmologyFLRW: the Gibbons–Hawking de Sitter temperature, a different notion. No ansatz. |
| Taub–NUT, ALE, ALF, ALG, ALH | nothing |
| quaternion-Kähler, quaternionic Kähler | no match |
| hyperkähler quotient / reduction | no match. HamiltonianReduction §§R1.3, R3.0, R3.0a own the symplectic moment maps, level data and regular reduction. |
| special Kähler | no match |
| Nakajima, ADHM | no metric. DAHAQuantumInvariants §3.1 constructs `Hilb_d(ℂ²)` as a scheme (on SchemeAndStackFoundations §4.14). |
| monopole, Bogomolny | no monopole moduli. YangMillsConnectionsAndCaloricGauge has connections and gauge on `ℝ^d` (§§1.1, 1.3, 3.1), with no Higgs field. |
| twistor | K3Surfaces §5.2 only |
| quaternionic hyperbolic | none. SpecialFunctionsRankOneSymmetricSpaces is real hyperbolic only. RiemannianGeometry §1.3 has the `ℍP^d` quotient metric. |

The filing names two roadmaps as owners of excluded topics: CompactHyperkahlerManifolds and
NoncompactCalabiYauManifolds. I checked top-level roadmap folders, nested folders
(`TauCetiRoadmap/*/<Name>`) and `Completed/`, open pull requests and the board. Neither exists.

The filing also names "pr 3270 NilmanifoldsAndNilsequences" as the supplier of Heisenberg
nilmanifolds. #3270 is an outside pull request and its roadmap is not in `merge-order/ORDER.txt`,
so it cannot supply. The brief uses instead:

- SmoothBundlesConnections B6.2 (circle bundles of degree `b` over `T²`);
- ComplexKahlerGeometry §8.2 (nilmanifold torus bundles);
- the explicit quotients of CVZ24 (2.1)–(2.3) and HSVZ22 §2.1.

Library checks, at the Tau Ceti revision pinned by the content checkout (`f98bd9c`) and its
Mathlib:

- Mathlib has `Quaternion`, `InnerProductSpace.HarmonicAt`/`HarmonicOnNhd`, `ZLattice` and
  pointwise Riemannian bundles.
- Tau Ceti has:
  - `TauCeti.SmoothTwoForm.IsKahler`;
  - `TauCeti.SmoothTwoForm.IsMomentMap` and `IsEquivariantMomentMap`;
  - `TauCeti.SmoothForm.descendedForm`;
  - `TauCeti.SmoothForm.hodgeStar`, a Hodge star of smooth forms on an oriented Riemannian
    manifold (`Geometry/Manifold/Riemannian/HodgeStar/Basic.lean`);
  - self-dual forms (`Geometry/Manifold/Riemannian/SelfDual/Basic.lean`);
  - `riemannianVolume`, and the curvature norm `riemannCurvatureNorm`;
  - `CovariantDerivative.iteratedCovariantDerivative`
    (`Geometry/Manifold/VectorBundle/CovariantDerivative/IteratedCovariantDerivative.lean`);
  - `derivBilinearTensor`.
- A declaration-name search found no Einstein, holonomy-group, hyperkähler or quaternion-Kähler
  predicate. Tau Ceti's Heisenberg material is Lie-algebraic only.

**Conclusion:** the general objects are unplanned. The only existing pieces are special cases
(K3Surfaces) and the general machinery this roadmap builds on (Kähler, moment maps, reduction,
circle bundles, cones).

## Step 2: new roadmap or Part II

New roadmap. The filed objects are new: hyperkähler and quaternion-Kähler structures, quotients,
the Gibbons–Hawking ansatz, model ends, special Kähler coordinates and moduli metrics. They are
not extensions of one existing roadmap's own development:

- ComplexKahlerGeometry develops Kähler identities and Hodge theory, and is used here only through
  §§1.4, 5.1, 6.1, 7.6 and 8.2;
- HamiltonianReduction supplies one section's worth (2.2);
- K3Surfaces is itself a consumer-level special case.

A Part II of any of these would put unrelated objects (monopoles, special Kähler geometry,
quaternionic hyperbolic space) into a roadmap about something else.

## Step 3: generality, and corrections to the filing

The brief keeps every filed definition and states each as generally as its sources do. The
changes:

1. **ALE added.** SZ24, Theorem 1.2 (SZ24 line 89–94) lists ALE among the six asymptotic types,
   and CC21 §2 gives the model (CC21 line 167–168). The filing defines the other five types but not
   ALE.
2. **ALG with all eight `β`, including `β = 1`.** The filed "ALG manifold" includes `β = 1`, but the
   filed "ALG model end" copies CVZ24's Table 2.1, which omits it (CVZ24 line 340–345). SZ24,
   Definition 6.11, includes it (SZ24 line 2052). The brief unifies on SZ24. That ALG₁ instantons
   do not exist is a theorem (SZ24, Remark 6.14, line 2063–2065), not part of the definition.
3. **ALG lattice restriction.** For `β = 1/2` (and `β = 1`) every lattice occurs; `τ` is forced
   only for the other values (CVZ24 Table 2.1). The filed wording is right.
4. **ALF with every `k ∈ ℤ`.** The filed ALF model restricts `A_k` to `k ≥ −1`. SZ24,
   Definition 6.8, allows every integer (SZ24 line 2018–2021). `k ≥ 0` for non-flat instantons is
   proved in SZ24's proof of Theorem 6.9 (line 2044–2047, citing Minerbe and Biquard–Minerbe).
5. **Filed ALF Check 3 replaced.** `ℂ²/{±1}` is singular, so it is not an ALE manifold. The brief
   uses Eguchi–Hanson (Hit92 §3.8, line 338).
6. **ALG* involution (catch in SZ24).** SZ24, Definition 6.12(2) (line 2059–2060), says the `ℤ/2`
   covers "the rotation by π on `S¹`". I checked this by computation:
   - With the Gibbons–Hawking triple over base coordinates `(x, y, θ₂)`, the map
     `(x, y, θ₂) ↦ (−x, −y, θ₂ + π)` has determinant `+1` on the base, so it lifts only keeping the
     fibre orientation (`dθ = ∗dV` must be preserved).
   - It then preserves one form of the triple and negates the other two. Its fibre monodromy is
     unipotent, not `I*`.
   - CVZ24's `ι` (CVZ24 line 273–275) reflects the base circle and reverses the fibre. It
     preserves all three forms, and it is also the filing's involution. The brief follows CVZ24 and
     records the catch.
7. **ALG* normalisation.** SZ24 writes `V = k log r` with no circle length (line 2058). CVZ24 uses
   `κ₀ + (ν/π) log r` with `θ₃` of period `2π²/ν`, which gives degree `2ν` on each torus (CVZ24 line
   241–253). The filing uses `κ₀ + (k/L) log r` on `S¹_L`, which gives degree `k`. CVZ24's and the
   filing's are self-consistent. SZ24's is not, unless the circle is normalised. The brief states
   `I_k` by its degree and lists this as a risk.
8. **Gravitational instanton.** Flat examples are allowed, as filed and as in SZ24 §1 (line
   80–82). CVZ24, Definition 1.2 (line 28–29), adds "non-flat"; this is kept as a separate
   hypothesis.
9. **Sign of the triple.** CVZ24 (line 25–27) notes that a triple with
   `ω_a ∧ ω_b = 2δ_ab dvol` determines a hyperkähler structure only after possibly replacing `ω₃`
   by `−ω₃`. The filed hyperkähler triple omits this. The brief requires an orientation convention
   fixing it, and also records SZ24's normalised-determinant form (Definitions 2.9–2.10, line
   342–354).
10. **Hyperkähler quotient.** The filing asks for the HKLR theorem to be proved. The brief states
    it as a basic fact with the definition, proved as in Hit92 (Theorem 3 from Theorem 2,
    Newlander–Nirenberg; Hit92 line 246–251, 270–274). The filed hypothesis "compact `G` acting
    freely on `μ⁻¹(ζ)`" gives a regular value. The brief records this as a check, since
    HamiltonianReduction §R3.0a works with regular values.
11. **Nakajima metric.** The filed text defines `g_n` "by identifying" `Hilb^n(ℂ²)` with the ADHM
    quotient, which is Nakajima's theorem (Nak99, uncertified). The brief states the ADHM
    hyperkähler quotient as the definition and cites the identification. The filing is rank one;
    the brief allows every rank `r` (NY03 §3.3, line 1258–1263, algebraic description). The full
    `r = 1` hyperkähler construction is read in Car11 §2 (line 153–195), which was fetched for this
    purpose because NY03 gives only the algebraic quotient.
12. **Monopole moduli.** The filed definition builds in "smooth `4k`-manifold, complete,
    hyperkähler", the splitting `M_k ≅ ℝ³ × (S¹ × M̃⁰_k)/(ℤ/k)` and the Atiyah–Hitchin
    identification; its Check 1 is the dimension count. These are theorems (AH88, Taubes; KS15 line
    92–94 and 117–119 record them). The brief keeps the definition (KS15 (1.1)–(1.7), line 73–116)
    and cites the theorems. It replaces the dimension check by the Bogomolny ⇒ second-order
    implication, gauge invariance and the charge-one solution.
13. **Quaternion-Kähler.** The filed "equivalently `Hol(g) ⊆ Sp(m)Sp(1)`" needs a Riemannian
    holonomy group, which neither library has. The brief states the parallel-subbundle definition
    (Hum26 §2.3.2, line 636–643) and leaves the holonomy form as optional through
    SmoothBundlesConnections B5.2. It adds `ℍH^m` (filed only in a check) as its own section,
    because nothing owns it. The curvature check uses Hum26 (2.27) (line 646–647): planes
    `span(v, Jv)` have curvature `−4`.
14. **Conjugate special coordinates.** The sign `Re w_j = −y_j` is Freed's (Fre99, Definition 1.37,
    line 355–356). Without it the formula for `ω` changes sign. Special Kähler manifolds (filed only
    as a Needs) get their own section (Fre99, Definition 1.1, line 90–93).
15. **Order.** The filing puts model ends (Layer 5) after the ALG and ALG* manifolds (Layer 2) that
    use them, and the twistor sphere and Taub–NUT last. The brief orders by construction, ends
    before the manifolds asymptotic to them, in eight layers 0–7.

## Step 4: name

`HyperkahlerAndQuaternionKahlerGeometryDictionary`, as suggested. It describes the content. No
roadmap or board package uses the name.

## Step 5: suppliers and consumers

Suppliers (all on main except #6314) are listed with sections in `target.md`:

- ComplexKahlerGeometry, DifferentialGeometry, RiemannianGeometry, SmoothBundlesConnections;
- SymplecticGeometry/HamiltonianReduction, K3Surfaces (checks only),
  YangMillsConnectionsAndCaloricGauge, ComplexTori;
- DAHAQuantumInvariants and ComplexComparisonPartII (only for a cited identification);
- LengthSpacesAndPointedLimitsDictionary (open pull request #6314, in the merge order at line 482
  of `merge-order/ORDER.txt`).

Every cited section id was confirmed in the main READMEs.

Open pull requests touching a supplier, and what I checked:

| pull request | suppliers | check |
|---|---|---|
| #6314 | LengthSpacesAndPointedLimitsDictionary (new) | open-pull-request supplier; §3.1 and §3.5 (cone `C_β`) read at its head |
| #4352 | HamiltonianReduction, SmoothBundlesConnections | R1.3 renamed "Momentum maps and their operations"; R1.3, R3.0, R3.0a, B2.2, B4.2, B5.2, B6.2, B6.5 ids unchanged |
| #5317 | YangMillsConnectionsAndCaloricGauge | §1.3 and §3.1 present |
| #3027 | ComplexKahlerGeometry, ComplexComparisonPartII | CKG §§1.4, 5.1, 6.1, 7.6, 8.2 present |
| #5417 | "mark the core roadmaps" (many suppliers) | CKG §§1.4, 5.1, 6.1, 7.6, 8.2 present |
| #334 | DifferentialGeometry | an old proposal to split DifferentialGeometry ("differential forms and smooth flows"); its README has no Layer 12. If it merged, the 12.3/12.4 citations would move. The brief cites main. |
| #2772, #5319 | K3SurfacesAndSymplecticBoundedness | not a supplier (only K3Surfaces is) |

Consumers, all future research roadmaps: gravitational-instanton classification and Torelli
(SZ24, CVZ24); hyperkähler collapse on K3 (SZ24, HSVZ22); `L²`-cohomology of hyperkähler moduli
spaces (KR24, Theorems 4.5 and 6.5, line 1165 and 1582); entropy rigidity (Hum26).
LengthSpacesAndPointedLimitsDictionary is a supplier, not a consumer.

## Step 6: sources

All fetched through `sources fetch`. Witnesses used above are `<id> line N` in the service's
texts.

- **Certified, open-repository (arXiv):**
  - SZ24 2108.12991v2;
  - CVZ24 2112.07504v2;
  - KR24 2103.16655v3;
  - Hum26 2409.11197v3;
  - Fre99 hep-th/9712042v2;
  - NY03 math/0311058v1;
  - KS15 1512.02979v1;
  - CC21 1505.01790v2;
  - Hei12 1003.2646v3;
  - HSVZ22 1807.09367v1;
  - Car11 0811.3870v1, added in this run for 7.1.
- **Certified, open-repository (Numdam):** Hit92, Séminaire Bourbaki exposé 748.
- **Uncertified, cited by locator only.** No statement rests on these alone:
  - HKLR87, DOI 10.1007/BF01214418, §3. The DOI is paywalled. A Project Euclid fetch was recorded
    as certified, but its text was a bot-protection page, so I rewrote the entry by hand as
    uncertified. Witness: Hit92.
  - Sal82, DOI 10.1007/BF01393378, §1. EuDML/GDZ gave only a landing or viewer page, which was
    recorded as certified; rewritten as uncertified. Witness: Hum26 §2.3.2.
  - Bes87, Chapter 14: paywalled.
  - Nak99, Chapter 2: the AMS host refuses the service. Its locator is the one NY03 §3.3 gives.
  - AH88, Proposition 3.8: the publisher's host is in no licence class. Its locator is the one KS15
    gives.

  The Nak99 and AH88 fetches first wrote `[[missing]]` entries. I replaced them with uncertified
  manifest entries (cited for theorems only) and deleted the requests file, so no request is
  pending.
- **Metadata fixes.**
  - Hit92 was fetched by URL without authors, title or year; added by hand.
  - Every entry's `locator` and `cited_for` now name the brief's items.
  - Hei12 records its published JAMS title and DOI with a version note (the arXiv title differs).
  - Car11 records its published title.
  - KR24's published DOI, as given in the filing, was not added because I did not verify it; its
    version note names the journal.
- **Numbering.** All locators are into the arXiv versions read. The design must check them
  against the published versions or cite the arXiv versions; `target.md` says so.
- **Process note.** To find the cached text of each source, I re-fetched the cached works into a
  scratch copy of the manifest. That copy stays in scratch, and the package manifest was not
  touched by it.

## Risks passed to the design

Listed in `target.md` § Risks:

- analytic carriers for decay and finite energy: present at the pins, but they need assembling,
  and there is no Einstein or holonomy predicate;
- normalisation conflicts (ALG*, the ALG gluing direction, the sign of `ω₃`);
- definitions that hide theorems (Nakajima, monopoles, HKLR);
- new foundations (`ℍH^m`, monopole `L²` kernels);
- uncertified sources;
- the two named-but-missing roadmaps.
