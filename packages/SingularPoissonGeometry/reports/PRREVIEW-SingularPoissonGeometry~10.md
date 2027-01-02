# Review of SingularPoissonGeometry (pull request #10052 at 389792d)
**Verdict:** accepted

**Summary.** SingularPoissonGeometry is ready for human approval. Restoring both generated GRH files resolved the only finding and made the pull request description accurate. There are no remaining findings, small corrections or format notes. The earlier questions about source access and attribution remain for human reviewers.

## Previous findings

- R01 — repaired: `umbrellas/GRH.toml` and `umbrellas/GRH-targets.md` match the merge base `bedeb343ae3f` byte for byte. All five changed files are in the two roadmap folders.

## Verified sound

| Statement | Instances tried | Computed on construction | Computed on asserted side | Result | Change |
|---|---|---|---|---|---|
| §3.3(4) using DifferentialGeometry §1.6 | A = [0,1], f(t) = t³, m = 2, α = 0, x = 1/2, y = 3/4 | f(y) = 27/64. Taylor polynomial at x gives 13/32. Remainder = 1/64 | For h = y − x the remainder is h³. Dividing its norm by h² gives 1/4 here and tends uniformly to zero | Same compact jet condition | None |
| GRH references to DifferentialGeometry §1.6 | `62d2bec` → `389792d` | 1 → 0 targets, 4 → 0 references, 1 → 0 TOML entries | Merge base has 0 targets, 0 references and 0 entries | Exact match | R01 and C01 resolved |

Rows for untouched statements stand as in the previous review, of `62d2bec`.

- Source locators checked against the text: 0. No changed passage fell in the seeded sample.
- Pinned declarations opened: Mathlib `GroupTheory/GroupAction/Defs.lean:286` and Tau Ceti under `Geometry/Symplectic/Hamiltonian/` in `Reduction/SingularPoisson/SmoothFunctions.lean:126,165,467` and `MomentMap/OrbitType/Poisson/SmoothFunctions.lean:114`.
- Cross-roadmap citations: 0 changed. Verified all 8 supplier roadmaps in the description, including DifferentialGeometry §1.6 at README line 1007 and its use at lines 565–569 and 653–654 here.
- Dependency check: `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Targeted build and supplier-gap check passed. Direct elaboration gave only 10 `sorry` warnings. No fingerprint changes. The metadata has `core = true`.
- All 19 declarations passed `#check @name` with no lost hypotheses. `Smooth` retains both Sikorski structures and `IsChart` retains the source structure. Line 38 is prose.
- Overlap check: read Orbifolds (compact orbit strata), LieGroupoidsPoisson (smooth leaves), HamiltonianReduction (reduced strata), HamiltonianSystems, GeometricQuantization, IntegrableSystems and ConvexityToric. None duplicates the singular leaf comparison. DifferentialGeometry owns Whitney extension.
- Filed text: none found.

Source independence: changed passages only, 0 passages compared with 0 sources. The largest share remains Śniatycki, 39 of 77 author-named locator groups. No layer changed. The previous contents comparison stands, with Śniatycki’s text and subsection order unread.

Research link: [Sjamaar and Lerman (1991), abstract](https://annals.math.princeton.edu/1991/134-2/p05), build Hamiltonian dynamics on stratified spaces using the reduced Poisson algebra of Arms, Cushman and Gotay (1991). [Arms, Cushman and Gotay, §4](https://www.pims.math.ca/~gotay/ACG.pdf), apply compact invariant theory to functions on orbit spaces.

Scope: mainstream mathematics — symplectic geometry. Publisher listings confirm [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) (Cambridge 2013), [Schwarz](https://www.sciencedirect.com/author/7201633538/gerald-w-schwarz) (Topology 14, 1975), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5) (Springer 2001), [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05) (Annals 134, 1991). [ACG title page](https://www.pims.math.ca/~gotay/ACG.pdf) gives Springer MSRI 22, 1991. No author or repository owner matches tobiasdiez. §1.1 directly uses Mathlib topology and calculus.

## Filed text

Filed text: none found.

## Not verifiable

- No new locators required verification. The previous review could reach Tougeron, pp. 68–78, only through a paywalled Springer listing.

Automatic checks set aside as false positives: The exponents at README lines 659–660 lie in a single multiline code span. The local instances at `Suggested.lean` lines 150, 167 and 190 select the action of ρ defined at lines 143–145. An arbitrary action could give different orbits.

## Source issues

- none

## For the human reviewers

- Can the dominant source, Śniatycki (README References), be checked for wording and subsection order in Chapters 2–4 and 6? Only chapter-level contents were accessible.
- Can the inaccessible primary locators be checked in print, particularly Sjamaar–Lerman for §§4.3–4.5 and Field and Pflaum for §3.4?
- Michor's author copy is marked as a March 2005 draft with no explicit reuse licence; no copied exposition was found. Does the attribution suffice for the proof outline in §3.4?
