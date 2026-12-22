# Triage report: TARGET-ObstructionToMixingPartIII (board issue #41708)

**Verdict:** `part-ii`. Name ObstructionToMixingPartIII, base ObstructionToMixing.

## Why `part-ii`

- The filing is Part III of a three-part roadmap whose Parts I and II are the open board targets
  ObstructionToMixing (#41706) and ObstructionToMixingPartII (#41707).
  - Both are claimed. Neither has a triage file on this board branch.
  - No board pull request mentions them: `gh pr list --search Obstruction` on the jobs repository
    returned nothing.
  - Triage read their issue bodies (read-only `gh issue view`).
- This part continues Parts I and II in the same direction. It reads their stages, stocks, stakes,
  switches and masks in a length category, and it holds the roadmap's headline (§21).
- The family's other Part III triages follow the same pattern: HyperfiniteLengthCategoriesPartIII
  and SamplingFromExpandingNetsPartII are `part-ii` with Part I as base. So the base is
  ObstructionToMixing.

## Consolidation (step 0)

Each open target and design was compared by object, not by name. No overlap was found.
- **Parts I and II** (#41706, #41707). Different sections of one roadmap; no section is planned twice.
  - Part I has stages, prices, the cube obstruction (§12(c)), the one-bit step and tapes (§§1–27).
  - Part II has actions, panel activation, the stock of a stage, parades, the walk and stakes
    (§§1–22).
  - Part III cites both and restates neither. This was checked section by section against their
    issue texts.
- **SamplingFromExpandingNets I–II** (#42916, #42911). Part III cites:
  - their rigs, lasers, menus, nets, Port, Sampling, echo and Synchrony (§§1, 3–7, 21);
  - the sampling theorem (Part II §19(b)).

  Their triages already list this part as a consumer: SEN Part I's C1, and SEN-II's C8 and
  Consumers.
- **HyperfiniteLengthCategories I–III** (#42849, #42868, #42875): the framework, cited. Their
  triages list this part as a consumer.
- **SimultaneousArithmeticRealization** (#42823) and **ActivationOfProjectedProductsPartII**
  (#42698): vocabulary, cited. Both triages list OTM-III's exact citations (SAR G1 table: §§1(e),
  2(d)–(e), 6(a), (f)).
- **VerticalFluxReduction II–III** (#42192, #42193), **InterpolationAtRetainedPlacesPartV**
  (#41812) and **RestrictionToSynchronizedIntervalsPartVIII** (#42334) apply the veto. They are
  consumers, not overlaps:
  - VFR-III's "compiled housing action" builds an action on its stone and then applies §21(b);
  - IRP-V takes §21(d) as hypothesis (1).
- **Homonyms checked:**
  - the switches of ControlledPermutationNetworks (its triage already says they are other
    objects);
  - the stocks and payloads of RestrictionSpacesOfStations and PressureLawsAndTaggedPacketsPartXII;
  - the decoders of PressureLawsAndTaggedPacketsPartX;
  - "rays/spin/waves" of ExtractionOfGaussianFlagsPartV (other objects, as SEN-II's C5 says).

## Duplicate search (step 1)

`roadmaps grep` on main and on all open roadmap pull requests:

| Pattern | Result |
| --- | --- |
| `obstruction to mixing\|ObstructionToMixing` | no match |
| `negacyclic\|nega-cyclic\|X\^n \+ 1` | no match |
| `signed cell table`, `internal stock\|stock of a stage` | no match |
| `expanding net\|expands on` | no match |
| `signed permutation` | only ReductiveGroups (Weyl group matrices) |
| `hyperfinite` | only VonNeumannAlgebras (hyperfinite factors) |
| `length categor` | only finite-length categories (K-theory, smooth representations), Gabriel's sense |
| `Tate.Shafarevich` | only arithmetic duality and Chabauty; no Theorem 12.9 |
| `rotor` | only "horotorus" (GeometricTopology) |

Pinned libraries:
- Mathlib has no negacyclic shift. Tau Ceti has only `TauCeti.apply_comp_finCycle_of_anticyclic`
  (`TauCeti/Logic/Equiv/Fin/Basic.lean`) and the anticyclic word weights of
  `RepresentationTheory/Quiver/...`. Both are other objects.
- Neither library has the collection's framework (internal types, scales, length categories at a
  scale). The board's HyperfiniteLengthCategories designs own it.

So nothing owns this target.

## Supplier citations checked (step 5)

**Supplier texts.** Every supplier section the filing cites was read in the supplier's filed text
on the board (`packages/<Name>/filed.md`), and the content matches the use:
- **HyperfiniteLengthCategories:** §6(e) (idx infinite), §10(c) (legal maps on testable types are
  internal).
- **HyperfiniteLengthCategoriesPartII:**
  - §7(d), §8(e)–(f), §12, §13(e) (telescoping for legal f : ℕˢ → R_G);
  - §14(b), (c), (e) (K = 510000000 and c = 57/100000 appear in its filing).
- **HyperfiniteLengthCategoriesPartIII:** §9(c) (modularity), §14(a), §17(d) (dim Π = Σ dim),
  §18(c).
- **SamplingFromExpandingNets:**
  - §1(a), §4 (rigs, lasers), §6(c) (Port with 2^50 ≤ h ≤ q, 2^40·s ≤ h);
  - §7(a)–(c) (Sampling, phase, echo, Synchrony), §21 (the synchrony theorem).
- **SimultaneousArithmeticRealization:** §1(e) (Fits), §2(b) (Missing), §2(c) (Vote, Square),
  §2(d)–(e) (sectors, activation, Ready), §6(a), (f) (pins).
- **ActivationOfProjectedProductsPartII:** §14(a), (c), (e).

**Parts I and II.** The clauses of Parts I and II that the routes lean on were read in their issue
texts:
- Part I: §12(c), §15 (the palette bounds, exactly as Part III lists them), §26 (with (c)) and §27
  (with (b)–(c)).
- Part II:
  - §1 (actions), §10, §14 (parades with ready tables), §15 (the walk), §16(c) (1/A³ ≤ coin ≤ 1);
  - §§17–18 (switches, baskets, Advance), §19, §20(a)–(c) (stake(input) ≤ A/rows, the head bound);
  - §21(c)–(d) (stake(lost(suite f)) ≤ 1/A^100).

**Additions.** The filing asks no supplier for an addition. "Idempot" has no hit in the filed texts
or triages of HyperfiniteLengthCategories Parts I, III, IV and VI. A search of Parts II and III
found no averaging-selection or classification statement. So G1 and G2 have no existing owner, and
§18(d) stays here at its filed generality.

**Mathlib names checked at the pin:**
- `Int.negOnePow`, `Int.negOnePow_add` (`Mathlib/Algebra/Ring/NegOnePow.lean`);
- `Int.ediv_emod_unique''` (`Mathlib/Data/Int/Lemmas.lean`);
- `Finset.exists_subset_card_eq` (`Mathlib/Data/Finset/Card.lean`).

## Sources (step 6)

Both sources were fetched through the sources service into the package manifest. Both are
author-page (Apache-2.0) and certified. Nothing is missing.

**OAI26TSF** (M2, `paper.pdf` at commit 25d68c0). Printed pages were read from the running heads:

| Place in M2 | Witness | Printed page |
| --- | --- | --- |
| Theorem 11.23 | OAI26TSF line 15722 | 315 |
| Theorem 11.24 | OAI26TSF line 15740 | 316 |
| Theorem 12.3 | line 16396 | 329 |
| §12.3 | line 16841 | 338 |
| Theorem 12.9 | lines 16847–16879 | 338–339 |
| Lemma 12.12 | line 16908 | 340 |
| §12.4.2 | line 16979 | 341 |
| "Lengths of repeated copies" | line 17191 | 345 |
| "One matrix for all occurrences of a bit" | line 17222 | 346 |
| end of the proof | line 17356 | 348 |

These pages agree with SamplingFromExpandingNets' triage (Theorem 12.9 p. 338, §12.4.2 p. 341,
"One matrix" p. 346). The statement of Theorem 12.9 agrees with the filing's account in §22: e_13,
e_19, e_28, e_21, the volume in [99, 101], H0 = ⌈d^0.000001⌉, H0/(log d)^10 fair bits and C = 100.

**OAI26lib** (the Lean at commit 25d68c0). It is keyed by `Geo/Relative.lean`. Seventeen more files
were read through a scratch manifest: Production, Geo/Goal, Reel, Console, Attic, Sync, Clock,
Realize, Assemble, Kine, Rotor, Glide, Cross, Window and Select. Extraction line = file line + 4.
- `Relative.lean:52` is `theorem relative (sam : NeedsSampling) : Goal` (OAI26lib line 56).
  NeedsSampling is at file line 34. `Live.track` is at file lines 21–31, matching the filed §20
  Source.
- `Production.lean:37` is `have geo := Geo.relative (fun c V => SAM.sampling c V)` inside
  `production`.
- `Goal.lean:21–40` holds Active, Veto, Can and Goal. Veto quantifies over h : EjS 2 ≤ G, dim V = 1,
  ker(id + id) = ⊥ and active actions, as the filing says.
- Reel has spin, carry, twist, turn and glue with the laws of §1. Console has chip and play with the
  §11 laws. Attic's public `size` is §13(c), and its deficit argument is private (the basis of G2).
  Sync has loss and synthesize, with §18(d) as the private `shared`. Clock has phase and clock.
  Realize has Live and realize. Assemble has buildCube and block. Kine has reads, cols_rate,
  input_dim and laser. Rotor has rotor, zero, period and half. Cross has tally and square. Window
  has proj, view, view_sup and view_disj (instances of G1). Select has select.

## Generality (step 3)

- **G1:** the calculus of idempotents on an object of a length category, behind §12(a)–(b).
- **G2:** the classification of bounded, additive, bijection-invariant legal residue functions on
  internal subsets, behind §13(c). The Lean proves it only for the basket deficit.
- **G3:** seat lengths dim seats(M) = dim V·res(★stake M) without dim V = 1.

The filed forms stay final targets. The negacyclic reading of §1 is a comparison only. M2's
approximate form of Theorem 12.9 is not adopted: no source route exists, and the Lean splits it
between this veto and VerticalFluxReduction.

## Notes

- Untrusted text: nothing in the issue bodies or the fetched files asked for any action outside the
  job.
- The `roadmaps grep` for `monomial matri` finished in the background. It found only monomial
  matrices of Weyl groups (ReductiveGroups, ReductiveGroupsPartII) and changes of theta bases
  (ArakelovGeometryAndAbelianHeights). Those are other objects.
- No `needs-references.toml` was written, because no text is missing.
