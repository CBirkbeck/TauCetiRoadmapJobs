# Review of ArithmeticGaloisDuality (pull request #7247 at 3eab654)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 154 changed lines since `ef656da`. Changes are needed because the Neumann proof sketch takes cohomology over a field that need not be contained in its numerator field. The new layer, its supplier and consumer interfaces, the page correction, fingerprints, description and automatic checks were examined; there are no small corrections and two format notes. The new layer's NSW source text remains unavailable for verification by this review.

## R01 (P2) — The cyclotomic step in the Neumann proof needs to extend the numerator field too.

The proposed Kummer step is not defined for all the theorem's inputs. In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, §R02.7.2, line 7554, the sketch says “`𝓛' = 𝓛(μ_p)`, the Kummer sequence identifies `H²(𝓜/𝓛')`”. Nothing assumes `μ_p ⊆ 𝓜`. For example take `p = 3` and `𝓜 = 𝓛` a real closure of `ℚ`, with `S` all places. A real closed field has no nontrivial Galois pro-3 extension, so both closedness hypotheses hold, and the identity extension is unramified. But `𝓛(μ₃)/𝓛` has degree two: `X² + X + 1` has discriminant `−3`, which is not a square in this ordered field. Thus `𝓛'` is not a subfield of `𝓜`.

Introduce the compositum `𝓜' = 𝓜𝓛'` and formulate the Kummer calculation over `𝓜'/𝓛'`. State the restriction/inflation and prime-to-`p` descent that return its conclusion to `𝓜/𝓛`, including the coefficient twist. Keep the theorem's existing generality; requiring roots of unity would unnecessarily narrow it.

## N01 — Untouched text: the tower comparison names in §D7.1 still omit their namespace.

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4625–4626, 4648, 7831–7832 and 8074, the three `Tower` names need the prefix `TauCeti.CompactCoefficients`. Their declarations are in `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`, lines 144, 209 and 233. This inherited note belongs to a separate change.

## N02 — The module docstring does not account for the new layer's headlines.

The deferred-signature list in `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`, lines 30–47, ends with the old layers. Add the new prime-space/free-product, Neumann and restricted-localization targets and explain which arithmetic carriers or maps prevent stating each at the pins; the existing explanation of the full Poitou–Tate sequence already identifies part of the localization obstacle.

## Previous findings

The preceding report had no open blocking findings. Its two recorded repairs remain present under the new section ids:

- R01 — repaired: §R02.7.2, lines 7538–7539, says “suppose that `𝓜 ⊆ 𝓛_S`”; the ramification-at-7 Check remains, lines 7569–7574.
- R02 — repaired: §R02.7.1, lines 7504–7510, limits unconditional decomposition-group continuity to finite `T` and includes the splitting condition at `∗` in the free-product definition.
- N01 — not repaired; retained above as an untouched-text format note.

## Verified sound

The table concerns the changed statements and their checks; it does not certify the inaccessible NSW locators. The seeded targets outside changed or affected passages were not reopened. The changed locator in §D7.6a was checked against Milne's Poitou–Tate statement.

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| R02.7.1, finite prime space | `𝓛=K`, `T={v}` | Inverse limit of singleton sets: one point | Primes of `K` over `v`: one | Agrees | None |
| R02.7.1, infinite prime space | `𝓛=K`, all finite primes | Constant inverse system: `T ∪ {∗}` | Cofinite neighbourhoods of `∗`; each prime isolated | Compactification agrees | None |
| R02.7.1, action and quotient | `𝓛=ℚ(i)`, `T={5}` | Two primes, transitive `C₂` action | Orbit set has one element | Quotient is `T` | None |
| R02.7.1, restriction and section | `ℚ(i)/ℚ`, `T={5}` | Map from two points to one | Choose either prime; composite is identity | Section exists | None |
| R02.7.1, decomposition image | `ℚ(i)/ℚ`, primes `3,5` | Residue degrees `2,1` | Decomposition orders `2,1` | Images agree | None |
| R02.7.1, inertia image | `ℚ(i)/ℚ`, primes `2,3` | Ramification indices `2,1` | Inertia orders `2,1` | Images agree | None |
| R02.7.1, continuity at finite primes | `ℚ(i)/ℚ`, base `ℚ` | Every prime is an isolated point | Any subgroup-containment locus is locally open there | Agrees | None |
| R02.7.1, inertia at infinity | Same extension; `U=1` | Containment locus excludes only `2` | Complement is finite | Open at `∗` | None |
| R02.7.1, decomposition at infinity | Same extension; `U=1` | Containment locus consists of `p ≡ 1 mod 4` | Infinitely many `p ≡ 3 mod 4` omitted | Not open at `∗` | None |
| R02.7.1, free-product definition | Identity extension; one prime | Local group `1`; free product `1` | Global group `1`; canonical map identity | Definition satisfied | None |
| R02.7.1, cyclotomic finiteness Check | `p=2`, `ℓ=3` | `2` has order `2·3^(n−1)` modulo `3^n` | Closure of `2^ℤ` is `ℤ₃ˣ`; index `1` | One prime in the tower | None |
| R02.7.1, dummy-point Check | `𝓛=K`, infinite `T` | Compactification adds exactly one point | Assigned group at that point has order `1` | Convention explicit | None |
| R02.7.2, closedness definition | Real closure `F` of `ℚ`, `p=3` | Finite absolute Galois group `C₂` | No nontrivial pro-3 quotient | `F` is 3-closed | None |
| R02.7.2, Neumann conclusion | `𝓜=𝓛=F` as above | `Gal(𝓜/𝓛)=1`; positive cohomology `0` | Required vanishing `0`; `cd₃=0` | Conclusion passes | None |
| R02.7.2, first corollary | `S=T` | Relative Galois group `1` | `cd_p=0 ≤ 1` | Agrees | None |
| R02.7.2, inflation corollary | `c` all finite groups | Source and target groups identical | Inflation identity in every degree | Agrees | None |
| R02.7.2, cyclotomic proof step | `𝓜=𝓛=F`, `p=3` | `[𝓛(μ₃):𝓛]=2` | `[𝓜:𝓛]=1`; no inclusion `𝓛'⊆𝓜` | Expression undefined | R01 |
| R02.7.2, real-place negative control | `ℚ`, `p=2`, `S={2,∞}` | Conjugation restricts nontrivially to `ℚ(i)` | Retraction to `C₂`; `Hⁱ(C₂,𝔽₂)=𝔽₂` | Nonzero classes in all positive degrees | None |
| R02.7.2, relative dyadic Check | `S=T={2,∞}` | Relative group `1`, dimension `0` | Absolute group contains `C₂`, dimension `∞` | Distinction holds | None |
| R02.7.2, ramification-at-7 control | Stated bounded-inertia compositum | Cubic cyclotomic subfield gives inertia order at least `3` | Tame bound gives order at most `3` | Order `3`; pro-3 group not free | None |
| R02.7.3, localization exact sequence | `A=0`, any finite `T` | Both Sha groups `0` | Local product, cokernel and dual `0` | Exact | None |
| R02.7.3, empty-set Check | `T=∅` | Two Sha groups equal | Empty local product and cokernel `0` | Identity followed by zero | None |
| R02.7.3, annihilator calculation | Pair `𝔽₃²` with dot product; image spanned by `(1,0)` | Cokernel has dimension `1`, order `3` | Annihilator spanned by `(0,1)`, order `3` | Dual-cokernel direction correct | None |
| R02.7.3, all-place specialization | `S` all places | Vanishing imposed on complement of finite `T` | Same kernel quotient as R02.4.5a(2) | Conventions agree | None |
| R02.7 Examples, total ramification | `ℚ(μ_{p^n})/ℚ`, place `p` | `e=φ(p^n)`, `f=1` | Number of primes `φ(p^n)/(e f)=1` | Limit one point | None |
| R02.7 Examples, finite free pro-p groups | `1`, `C_p` | `cd_p(1)=0`; `H²(C_p,𝔽_p)=𝔽_p` | `C_p` has infinite dimension | Only trivial finite group allowed | None |
| D7.6a, finite-level duality at corrected locator | Zero coefficient module | Both Sha groups `0` | Duals `0`, unique pairing perfect | Milne I.4.10(a) has required orientation | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.7.1 | ArithmeticGaloisRepresentations §2.1 | yes | yes | Stabilizer/inertia definitions and restriction images, README lines 1238–1253. |
| R02.7.1 | ProfiniteCohomology §0.3 | yes | yes, orbitwise | Coset sections; apply separately above each base prime and extend at `∗`. |
| R02.7.1 | ProfiniteCohomology §14.1 | yes, this PR | yes | Continuous subgroup families and universal free product, lines 3652–3673. |
| R02.7.2 | ClassFieldTheory Layer 5 | yes | yes | Local Brauer invariant and its restriction behaviour. |
| R02.7.2 | ClassFieldTheory Layer 11 | yes | yes | Global class formation and reciprocity, beginning at line 1508. |
| R02.7.2 | ClassFieldTheory §13.1 | yes | yes | Principal ideal theorem explicitly retained as a target, lines 1840–1843. |
| R02.7.2 | ProfiniteCohomology Layer 9 | yes | yes | Hilbert 90, Galois coefficients and Kummer sequence. |
| R02.7.2 | ProfiniteCohomology Layer 11 | yes | yes | Cohomological dimension and pro-p criteria; does not repair the field mismatch R01. |
| D7.6a | DerivedModuleAlgebra §1.M.1 | yes | yes | Matlis duality over complete Noetherian local rings with finite residue field. |

Downstream use: StableSetsOfPrimes §4.1's local free-product expression, 3 clauses: prime index space → R02.7.1; decomposition/inertia family → ArithmeticGaloisRepresentations §2.1 and R02.7.1; universal product → ProfiniteCohomology §14.1. Its decomposition factors are indexed by finite `R`; the possibly infinite family uses inertia.

Downstream use: StableSetsOfPrimes §§4.2–4.3's Neumann input, 3 clauses: closed fields and ramification hypothesis → R02.7.2; vanishing and inflation → R02.7.2; cohomological dimension → ProfiniteCohomology Layer 11. R01 concerns the proposed proof, not a missing clause in the conclusion.

Downstream use: StableSetsOfPrimes §3.2's localization defect, 3 clauses: finite coefficients and finite prescribed set → R02.7.3; partial and full Sha kernels → R02.7.3; dual of localization cokernel → R02.7.3 via R02.4.2–R02.4.3.

- Record comparison: all 8 old layer ids and subjects retained; 1 new layer and 3 numbered sections; 0 Lean changes and 0 changes outside the three declared folders and fingerprint record.
- Sources: 1 changed locator checked against source text, Milne ADT I.4.10(a), printed pp. 56–57; NSW's author page checked, but its advertised PDF returned that page instead of the book.
- Libraries: 3 tower adapters opened at the pin, `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`, lines 144, 209, 233; enclosing namespaces at 68, 70, 88.
- Supplier references: 9 external needs entries resolved above; all 4 new consumer citations checked in StableSetsOfPrimes §§3.2, 4.1–4.3.
- Checks: the worker reports every automatic check passed, including targeted build and supplier-gap check; direct elaboration succeeded with 12 `sorry` warnings only.
- Independent dependency output: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Signatures: fresh `#check @name` probe of all 18 actual named declarations succeeded; the nineteenth scanner entry was a word from prose. Flagged binder omissions do not alter the changed statements; no Lean target changed, so one-tactic probes were not repeated.
- Fingerprints and PR text: existing-unit changes are editorial (overview and page locator); description names the added last layer, its three sections and ProfiniteCohomology Layer 14. `core = true` is present. Filed text: none found.

Overlap check: read the available main scope/overview material of SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, NoncommutativeAndEquivariantIwasawa, EulerSystemsAndKolyvaginSystems, GlobalGaloisDeformations and DeformationAndDerivedPatchingAlgebra, and this PR's ProfiniteCohomology and StableSetsOfPrimes interfaces. Arithmetic duality and the arithmetic prime spaces belong here; local stabilizers to ArithmeticGaloisRepresentations; abstract free products to ProfiniteCohomology; Selmer constructions to SelmerIwasawaCohomology; spectral-sequence infrastructure to NoncommutativeAndEquivariantIwasawa; Euler/Kolyvagin systems and deformation/patching applications remain with their named roadmaps. Object searches found the existing all-place localization specialization here, not a competing owner of the added restricted-ramification result. Open-head scope and conflict verification remains limited as recorded below.

Source independence: changed passages only; 1 passage compared with 1 source, Milne ADT, with no copied prose found. NSW accounts for 9 of the 10 locator occurrences in the new layer and changed page citation, counting the proof's §10.4 pointer. Its text and detailed contents were not obtained, so neither the new prose nor arrangement could be certified against it. The new layer groups prime spaces, closed fields and localization defects for one consumer; that observation is not a substitute for the unavailable source comparison.

Research link: the added layer provides the prime-space, cohomological and localization inputs used for stable-set Riemann existence and dimension results in StableSetsOfPrimes §§3.2, 4.1–4.3, which cite Ivanov (2016). This connection rests on those README statements; the arithmetic tools are attributed to Neukirch–Schmidt–Wingberg, Chapters IX–X.

Scope: mainstream mathematics — arithmetic Galois cohomology; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323, second edition (2008), verified on the publisher and author pages. The added targets are established number-field theory, with no source owned by `0stellensatz` identified; the existing Galois-cohomology library and cited suppliers provide their foundation.

Venue evidence: [Springer book record](https://link.springer.com/book/10.1007/978-3-540-37889-1), [Schmidt's book page](https://www.mathi.uni-heidelberg.de/~schmidt/NSW2e/).

## Not verifiable

- NSW Definitions 10.1.8–10.1.9 and 10.4.1, Theorem 10.4.2, Corollaries 10.4.4 and 10.4.8, Lemmas 10.4.6 and 9.2.2: the author's advertised Version 2.3 PDF resolved to its HTML landing page through both source service and browser; no theorem text or printed pages were returned.
- Detailed ownership/conflicts at open heads #3027, #3403, #6712 and #1813: their checkouts were not in the supplied open-head list. Search results were available; no merge conflict was independently reproduced, so none is raised as a correction.
- The full Kummer/descent argument and the higher-degree reductions in R02.7.2 were not source-certified; the explicit field-containment counterexample in R01 does not depend on that certification.

## Source issues

- none

## For the human reviewers

- Not tested: NSW is the principal source for the new layer. Its publisher and author records are readable, but the advertised PDF returned HTML; the new wording, exact locators and detailed arrangement still require comparison with the book.
