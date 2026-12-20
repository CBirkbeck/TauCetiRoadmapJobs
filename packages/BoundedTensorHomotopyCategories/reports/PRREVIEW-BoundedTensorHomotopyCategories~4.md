# Review of BoundedTensorHomotopyCategories (pull request #6828 at 01045e2)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: the folder now has a `Suggested.lean` that states the splitting theorem and the Hom-vanishing detection of §1.2 on Tau Ceti's bounded carrier, it elaborates with `sorry` as the only warning, and both statements were recomputed on split complexes. The three earlier small corrections and two format notes are applied, and the new source line of §1.4 agrees with Ostrik §2.4. There is one small correction and one format note, none blocking; the one open point for a human is the unread Kashiwara–Schapira text, as before.

## C01 — `metadata.toml` has no `core = true` line.

The file holds `topic = "math.CT"` only. The roadmap builds homological algebra (tensor structures on `Kᵇ(C)` and `Dᵇ(C)`), which is one of the core areas, and each of the nine `math.CT` roadmaps on main carries the key; without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — The module docstring of `Suggested.lean` has no title line.

It opens "These are suggested forms, not an exhaustive checklist." A first line "Bounded tensor homotopy categories: target signatures" would match the other roadmaps' files; the rest of the docstring already says what is stated and what is not.

## Previous findings

- R01 — repaired: `Suggested.lean` declares `split` and `homVanishing_nonpositive` under `namespace TauCetiRoadmap.BoundedTensorHomotopyCategories`; §1.2 now reads "`Suggested.lean` states the splitting as `split` and the detection of concentration in degrees ≤0 as `homVanishing_nonpositive`."
- C01 — repaired: §0.1 "Finite biproducts on this strict carrier are the instance `HasFiniteBiproducts (TauCeti.HomotopyCategory.Bounded C)`"; §0.2 "The octahedral axiom on the bounded carrier is Mathlib's instance `IsTriangulated P.FullSubcategory`"; both supplier lists name them.
- C02 — repaired: "This roadmap equips Tau Ceti's bounded homotopy category … with its tensor, braided and rigid structures, and descends the tensor product to the bounded derived category".
- C03 — repaired: the description now says "The new bounded `Suggested.lean` states `split` and `homVanishing_nonpositive`" and no longer claims zero findings.
- N01 — repaired: "Source: Ostrik §2.4, where the comparison Kᵇ(T_q)→Dᵇ(C_q) before Proposition 2.7 is a tensor functor for the exact tensor product of C_q".
- N02 — repaired: "A bounded complex is *split* if it is isomorphic in Kᵇ(C) to a finite direct sum of objects placed in single degrees, as in Comes–Ostrik §4.1."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `split` (Lean, §1.2) | `K = 0`; `K = A` in degree 3; `C` the zero category | `s = ∅`, empty coproduct is zero, `K ≅ 0`; `s = {3}`, `A 3 = A`; one object per degree suffices since `C` has finite sums | true as stated; `simp` does not close it | none |
| `homVanishing_nonpositive` (Lean, §1.2) | split `K = ⊕Hⁱ` in degree `i`; target `A` in degree `m = −n > 0` | `Hom(K, A in degree m) = Hom(Hᵐ(K), A)`; zero for all `A` ⇔ `Hᵐ = 0`; over `m > 0` ⇔ `Hⁱ(K) = 0` for `i > 0`; `K = 0`: both sides hold | true, both directions; `simp` does not close it | none |
| Lean against the README convention | `A[n]` in degree `−n` | `singleFunctor C (−n)` is the single functor of degree `−n` (`Bounded/Basic.lean`, `singleFunctors … .functor n`) | docstring and README agree | none |
| §0.1 finite biproducts, replete closure | instance search with `[Preadditive C] [HasZeroObject C] [HasBinaryBiproducts C]` | `HasFiniteBiproducts (Bounded C)`: found; `(ιOfLE P.le_isoClosure).IsEquivalence`: found; `ObjectProperty.isoClosure` in `ObjectProperty/ClosedUnderIsomorphisms.lean` | true | none |
| §0.2 octahedral axiom | `IsTriangulated (Bounded C)` | found, through the instance of `Mathlib/CategoryTheory/Triangulated/Subcategory.lean` | true | none |
| §1.2 definition of split | Comes–Ostrik §4.1 | the source's split object is one isomorphic to a finite sum of shifted objects of the additive category | agrees | none |
| §1.4 source line | Ostrik §2.4 | the functor `Kᵇ(T_q) → Dᵇ(C_q)` is stated to be a tensor functor, then Proposition 2.7 gives the equivalence | supports the citation; the descent is the roadmap's own target, as the line says | none |

The rows of the previous review for untouched statements stand as in the previous review, of `f617d64`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary (changed paragraph) | DeligneInterpolationCategories | yes, an open new roadmap | named as a source of examples, not a supplier | no edge |
| Exact supplier contracts (unchanged) | EtaleDualityAndPerverseSheaves §2.1 | yes, on main | yes | for consumers only, as the README says |

- Source locators checked against the text: 2 (Comes–Ostrik §4.1, ComesOstrik13 line 656; Ostrik §2.4 and Proposition 2.7, Ostrik lines 216–222).
- Library declarations opened at the pins: 6 (`TauCeti.HomotopyCategory.Bounded.singleFunctor` and `singleFunctors` in `HomotopyCategory/Bounded/Basic.lean`; Mathlib `ObjectProperty.isoClosure`, the `IsTriangulated P.FullSubcategory` instance, `HomotopyCategory.homologyFunctor`; three instance probes).
- Cross-roadmap citations resolved: 2 (table above). The consumers in this pull request cite §§0.1–0.2 and 1.1–1.4 here; no id changed.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BoundedTensorHomotopyCategories/Suggested.lean`: two `sorry` warnings, nothing else. `#check` of both declarations compared with §1.2: no binder lost (each carries `C`, `[Abelian C]`, `hC`, `K` in its own signature). One-tactic probe (`simp`) on a copy of the file: neither closes.
- The pull request's text against this head: title and description agree with the folder (a new roadmap, the two Lean statements, the reused instances, the Ostrik §2.4 citation).
- Overlap check: read RealizationAndSimpleMindedCollections, OcneanuRigidity, UniversalAbelianTensorFactorizations (as in the previous review; the change adds no object); nothing newly shared; the tensor product on `Dᵇ(C)` at the triangulated level stays owned here, its ∞-categorical enhancement by RealizationAndSimpleMindedCollections §6.5.

Source independence: changed passages only; 3 passages compared with 2 sources (Comes–Ostrik §4.1, Ostrik §2.4), none shared; largest share Comes–Ostrik, 8 of 13 locators; no layer added, removed or reordered, so the arrangement was not compared again. Kashiwara–Schapira could not be read.

Research link: The roadmap supplies the homological input of Comes–Ostrik (2014; arXiv:1304.3491), who build Deligne's abelian envelope of Rep(S_d) as the heart of a t-structure on Kᵇ(Rep(S_d)), and of Ostrik (arXiv:math/0509530), who extends functors from tilting modules through Kᵇ; rests on the README's references and both texts as read.

Scope: mainstream mathematics — Comes–Ostrik, Algebra & Number Theory 8 (2014) 473–496 (journal reference and DOI on the arXiv record) states the bounded tensor homotopy category, splitting and detection; Kashiwara–Schapira, Springer Grundlehren (as its bibliography gives it). No cited author is the pull request's author. The lowest rung is the pinned Tau Ceti's `Kᵇ(C)`.

## Not verifiable

- Kashiwara–Schapira, *Categories and Sheaves*, §11: paywalled; the locator is a whole chapter and was not checked.
- The journal of Ostrik's paper (arXiv:math/0509530): its arXiv record lists no journal reference; it carries no headline target here.

Automatic checks set aside as false positives: the file under `goals/fingerprint-changes/` was reported as a change outside the roadmap folders, but it is the record the repository's contributing rules require when a pull request changes what sections of a roadmap on main require (here Layer 10 of QuantumGroupsAtRootsOfUnity); the files of the two other folders of this pull request were reported as not being supplier additions, but they are the pull request's own folders and are reviewed separately; "not in the merge order" is expected for a new roadmap; a "declaration" named `on` was read out of the words "structure on" in the module docstring.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kashiwara–Schapira, *Categories and Sheaves* (cited as "§11" in the references) is paywalled; wording and arrangement were not compared with it. The source with the largest share, Comes–Ostrik, was read.
