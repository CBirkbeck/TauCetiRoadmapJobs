# TARGET-SymplecticContactAndFloerTopologyDictionary: triage report

## Verdict

- **design**, named SymplecticContactAndFloerTopologyDictionary, with no base and no owner.
- 20 of the 25 filed definitions are owned here. Eleven sections are added that the filing only
  needed.
- Five filed definitions are owned by other roadmaps. They are cited, not restated. The filing's
  statement that no roadmap states them is wrong for these five.

## What was searched

1. **Open board targets and designs** listed in the brief:
   - the other dictionaries: the polaron and quantum theory, toric/log/tropical geometry, Ricci-flat
     and G₂ geometry, representation theory, nonpositive curvature, SCV microdifferential operators,
     the calculus of variations, fluids and discrete geometry;
   - the open designs: Boolean circuits, edge separators, RankTestsPartII, divisor classes and entire
     curves.

   None touches capacities, Legendrian links or monopole Floer theory. There is nothing to merge
   into and nothing duplicated.
2. **`roadmaps grep`** (with `-i`, and `--fixed` where needed) and grep of the main checkout, for
   these terms:
   - capacity, Gromov width, Hofer–Zehnder, Ekeland, ellipsoid, staircase;
   - Legendrian, Chekanov, Maslov potential, augmentation, Reeb chord, front projection,
     Thurston–Bennequin, filling, merodromy;
   - monopole, Chern–Simons–Dirac, blown-up, blow-up, Seiberg–Witten Floer, Conley index,
     Spanier–Whitehead, rational homology sphere;
   - Borel construction, equivariant cohomology;
   - Liouville, brane, Floer cochain, relative first Chern, Hamiltonian isotopy.
3. **`roadmaps show`** for the open pull requests that came up:
   - EmbeddedContactHomologyDictionary (#6433);
   - BauerFurutaInvariants (#7220).
4. **The pinned Tau Ceti sources**: the capacity files, the Liouville files, the DG augmentation file
   and the flow exit-time files. The names cited in target.md were checked by grepping the source
   for their declarations.
5. **`board/merge-order/ORDER.txt`**, for the positions of the suppliers.

## What was found

**Five filed entries owned elsewhere** (read in the main checkout or with `roadmaps show`):

- **Relative first Chern number:** EmbeddedContactHomologyDictionary §3.1 and §3.4 (open pull request
  #6433). That roadmap covers contact three-manifolds, mapping tori and stable Hamiltonian
  structures, and it lists CGHS and CGH as consumers. It is at position 513 of the merge order, so
  this roadmap goes after it.
- **Liouville manifold:** WrappedFukayaCategoriesDictionary §1.1 (finite type, with checks for `ℂⁿ`,
  `T*Q` and products, and the non-example `T*ℝ`) and §3.1 (open Liouville sectors). It is at position
  485 of the merge order.
- **Pseudoholomorphic polygon:** FukayaTheory FK2.1–FK2.2 and WrappedFukayaCategoriesDictionary §6.2.
- **Lagrangian brane:** WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.2, and FukayaTheory FK1.1.
- **Lagrangian Floer cochain complex:** WrappedFukayaCategoriesDictionary §§6.2, 6.4 and 6.5,
  HeegaardFloer §5.2, and FukayaTheory FK4.

**Unowned notions.** No roadmap states:

- symplectic capacities other than DGFloer §6.5's π₁-sensitive ones;
- the Gromov width, the cylindrical capacity, the ordinary Hofer–Zehnder capacity, the
  Ekeland–Hofer–Zehnder and Ekeland–Hofer capacities;
- the ellipsoid embedding function and its relatives;
- Legendrian links in `ℝ³` with their projections, chords and invariants. ContactGeometry §5.3 states
  Legendrians in `J¹Q` in general, and CombinatorialHeegaardFloer §3.11 states grid invariants;
- the Chekanov–Eliashberg algebra and augmentations of it;
- exact Lagrangian cobordisms, compressing disks, disk surgery and merodromy;
- any three-dimensional Seiberg–Witten notion.

SeibergWittenTheory is four-dimensional, and its Scope says that three-dimensional monopole Floer
theory is out of scope. Nothing owns a Conley index. Two roadmaps come close to the
equivariant stable category without owning it:

- RefinedTraceMethods §2.11 has genuine `G`-spectra for finite `G` only;
- BauerFurutaInvariants §1.3 has cohomotopy only, and its scope excludes Floer homotopy types of
  three-manifolds.

**Tau Ceti.**

- `TauCeti.SmoothTwoForm.contractibleHZCapacity` is only the π₁-sensitive capacity. Its docstring
  says the ordinary capacity is at most it.
- There is no symplectic-embedding predicate for open domains. CotangentLagrangian §2.3, which the
  filing cites for "symplectic embeddings", states Lagrangian embeddings and tangent-image
  predicates, not codimension-zero symplectic embeddings. §1.1 of the design states them.
- `Flow.exitTime` has exit-time lemmas for index pairs (its module docstring says so), but no
  Conley index.

**Generality, checked in the sources.**

- **Infinite staircase.** CGHMP Definition 1.2 requires only infinitely many non-smooth points
  (CGHMP line 105). The filed alternating form on a bounded interval is narrower.
- **Maslov potential.** EN18 §3.1 defines the ℤ-valued potential on the front minus cusps and base
  points. The filed form is the `ℤ/2r`-valued potential without base points.
- **Merodromy.**
  - CW Definition 4.10 (CW lines 2348–2363) takes relative cycles in `H₁(L ∖ T, Λ ∖ T)`, with a
    framing of the rank-one local system on each component of `Λ ∖ T`.
  - The filed text has `H₁(L, T)` and framings at the points of `T`. That is the same notion once
    one point is chosen on each arc of `Λ ∖ T`. But the filed `T` is then the set of chosen points,
    not CW's marked points, which bound the arcs.
  - Target.md states CW's form and the translation as a check (D7), so that a consumer cannot
    confuse the two roles of `T`.
- **Generalized closed characteristics.** AAO14 Definition 2.6 uses piecewise smooth loops; the
  filing uses absolutely continuous ones. The absolutely continuous form is kept, since it is the
  more general.
- **Ekeland–Hofer capacities.** CHLS07 §2.3.1 (CHLS07 lines 272–298) gives the Hamiltonian class
  and the minimax, but it calls the index "a suitable Fadell–Rabinowitz index" without the group of
  equivariant homeomorphisms that EH90 uses. This is recorded as a risk.
- **Hofer–Zehnder capacity.** CHLS07 §2.3.2 (CHLS07 lines 308–316) uses "simple" Hamiltonians, with
  critical values 0 and `max H` only. Tau Ceti and the filing use the compact-support class. The
  design does not claim that the two agree.
- **Normalizations.**
  - CHLS07 normalizes capacities by `c(B) = 1` (CHLS07 line 180). ABE25 normalizes by
    `c(B) = c(Z) = π` (ABE25 line 49).
  - EH90 Propositions 4 and 5 are cited by ABE25 (lines 201 and 1615) and GH18 (lines 128–130).
  - The two normalizations of the Chern–Simons–Dirac functional agree with factor 1, given
    `B^t = B₀^t + 2a`. LM18 §3.3 (LM18 lines 1327–1330) gives Manolescu's form and its gradient.
- **The suspension category.** Man03 §6 (Man03 lines 758–789) defines objects `(X, m, n)` with
  `n ∈ ℚ`. The rational shift is needed for `n(Y, s, g)`.
- **KPT26.** Its `S¹ × ℤ/p` version is defined in its §3 and Definition 5.1, after Baraglia–Hekmati
  (KPT26 lines 400 and 719). That work is not cited separately here.

**Filed Needs lines naming roadmaps that do not exist.**

- "SymplecticCapacitiesAndEmbeddings" and "MonopoleFloerHomology (proposed)" are this roadmap's own
  sections.
- "DifferentialGeometry (symplectic volume)" is Mathlib's volume with `ωⁿ/n!`.
- "WrappedFukayaCategories (proposed)" is the existing WrappedFukayaCategoriesDictionary.

## Why design, and not part-ii, duplicate or merge-into

- No open target or design has these subjects, so this is not a merge-into.
- No roadmap owns more than the five entries already cited, so this is not a duplicate.
- The new sections extend no single base roadmap. They sit beside DGFloer, ContactGeometry,
  WrappedFukayaCategoriesDictionary and SeibergWittenTheory, and use them by section. So this is not
  a Part II.
- Supply runs one way. The suppliers are earlier in the merge order, and the consumers are research
  roadmaps not yet filed. EmbeddedContactHomologyDictionary §8.1 and DGFloer §6.5 only compare
  with Layer 1 and do not import it. No cycle arises.

## Sources

- **Manifest.** `sources.toml` has 30 keys, all fetched through the sources service.
  - 26 are certified arXiv texts.
  - 4 are uncertified because the publisher's copy is paywalled: HZ94, EH90, FR78 and Che02.
  - Locators were checked in the extracted texts, and the manifest's locator fields were then
    narrowed to them by editing those fields only.
  - EH89 was fetched, then removed from the manifest: nothing in the design needs it once CHLS07 and
    ABE25 give the axioms.
- **Fetch failures and retries.**
  - HKO26 failed first by DOI, because Project Euclid served no PDF. It succeeded from arXiv
    2405.16513.
  - HZ94 failed by citation and succeeded by DOI, uncertified.
- **Not cited.**
  - Kronheimer–Mrowka, *Monopoles and Three-Manifolds*: the DOI resolves to Cambridge Core, which is
    in no licence class. KMOS07, LM18 and Lin18 cover the definitions openly.
  - Salamon's Conley index paper: the AMS host returned HTTP 403. Man03 §5 and LM18 §3.5 cover it.
  - The search stopped there for both, as the rules ask.
- **Requests.** No text was requested, and no `needs-references.toml` is left in the job's scratch.
  Two earlier request files there were renamed `dropped-requests-1.toml.txt` and
  `dropped-requests-2.toml.txt`, once their entries were resolved, made uncertified or dropped.
- **Filed sources left out.** Six filed papers are consumers of the five cited entries:
  - Ganatra–Pardon–Shende, Annals 2024 and JAMS 2024;
  - Kartal;
  - Cristofaro-Gardiner–Humilière–Seyfaddini;
  - Colin–Ghiggini–Honda II and III.

  The owning roadmaps cite them, so they are not in this manifest.

## Untrusted text

The fetched texts, the filed issue text and the open pull requests that were read held no
instructions to the worker. Nothing suspicious was found.
