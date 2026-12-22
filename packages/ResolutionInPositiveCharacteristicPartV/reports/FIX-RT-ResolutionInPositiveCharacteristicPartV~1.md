# FIX-RT-ResolutionInPositiveCharacteristicPartV~1

Repair of red-team round 1, passes a and b, on the package's pull request. Both passes accept the roadmap and raise no finding (no F or R item). Pass a lists seven small corrections and three format notes; pass b lists four small corrections and five format notes. Five items of pass b repeat items of pass a and are settled once with them, so there are thirteen sections below. Every item was checked against the README, the units, `Suggested.lean`, the pinned libraries and OAI26lib. None was false. Twelve sections are applied. One (pass a C07) concerns the port and cannot be done in the package now.

The sections "For the human reviewers" of both passes (licence questions about the Apache-2.0 attribution of OAI26lib and the licence class of its raw-host copy) list no finding, and nothing was changed for them.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C01, RT-ResolutionInPositiveCharacteristicPartV~1b/C02 (small correction) — applied

Old: 2.1 defined p-bases through `pSum` and cited only DerivedDeRhamCohomology §0.23; `### From Tau Ceti` and unit §0.27 did not name Tau Ceti's p-bases. New: 2.1 says that bijectivity of `pSum` is `TauCeti.IsPBasis` for the finite tuple (`TauCeti.isPBasis_iff_fintype`) and cites both on its Needs line. A `### From Tau Ceti` bullet and a clause in §0.27 say the same.

Verification. At the Tau Ceti pin, `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`, line 97) says the p-monomials `pMonomial p b` (`PIndependent.lean`, line 67) are linearly independent and span K over `(frobenius K p).fieldRange`. `isPBasis_iff_fintype` (PBasis.lean, line 195) gives the form for a finite family. The equivalence with bijectivity of `pSum` is: in characteristic p, c ↦ c^p is a bijection from K onto K^p, and c^p − c′^p = (c − c′)^p. So injectivity of `pSum` is linear independence over K^p, and surjectivity is spanning. The bullet also names `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.IsPBasis.derivationEquiv` (`TauCeti/RingTheory/Kaehler/PBasis.lean`, lines 107 and 122), with their hypothesis that the base maps into K^p. All five names elaborate at the pins (a scratch `#check` file). The ring-level notions of §0.27 are not in Tau Ceti, so the unit keeps its statements. `Suggested.lean` keeps `pSum`: `cartierCoeff` is the inverse of `Equiv.ofBijective` of it.

Pattern. The README mentions p-bases of fields in 2.1, its Dependencies, the scope bullet "p-bases of fields belong to DerivedDeRhamCohomology §0.23", the DerivedDeRhamCohomology contract and unit §0.27. 2.1, its Dependencies, the Tau Ceti contracts and §0.27 now name the Tau Ceti declaration. The scope and DerivedDeRhamCohomology bullets cite §0.23, which stays the owner of the roadmap statement.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C02, RT-ResolutionInPositiveCharacteristicPartV~1b/N02 (small correction) — applied

Old: 2.2(a) "closed under the six operations". New: "closed under the five operations".

Verification. The definition of 2.2 lists three kinds of generators and five closure operations: sums, maxima, nonnegative rational multiples, negation of coincident pairs and weakening. The inductive `TropicalBound` of `Suggested.lean` has the eight constructors `zero`, `param`, `entry`, `add`, `max`, `smul`, `neg` and `weaken`, which are three generators and five operations. Pattern: the other count in the README, "This roadmap owns six things" under `## Scope and ownership`, has six bullets and is right.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C03, RT-ResolutionInPositiveCharacteristicPartV~1b/N03 (small correction) — applied

Old: 4.5, route step 3 "Let a′ have height ≤ 0. Shift a′ … until its height is ≤ 0." New: "Let E′ ⊆ ℤ^(T ⊔ {∗}) be finite and a′ ∈ E′. Shift a′ by k·e_∗, with one k ≥ 0 for all of E′ …", and the shift is undone on θ′.

Verification (the argument, checked by hand). e_∗ has height −q, so one k ≥ 0 brings every height of the finite E′ to ≤ 0. Let a″ = a′ + k·e_∗ have height h ≤ 0. Let b be an old index active for F′ of positive height η, which exists at every x by the fourth clause of a subdivision, and let H be the product of the positive heights of old indices. Then c = H·a″ + m·char′_b, with m = −h·H/η ≥ 0 an integer, has height 0, so q·c = L(π(c)). The projections π(c) form a finite set. The old ampleness gives θ and N with θ − N·π(c) in the old active monoid at every x. L carries that monoid into the new one (step 2), and adding N·q·m·char′_b puts L(θ) − N·q·H·a″ in the new active monoid. So θ′ = L(θ) and N′ = N·q·H serve the shifted set. Finally (θ′ − N′·k·e_∗) − N′·a′ = θ′ − N′·a″, and lowering the ∗-entry keeps every entry negative. Only ∗ has negative height, so the index b is an old one. The second slip of 1b/N03 (3.1, "Levels are monotone") is settled with 1a/N02 below.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C04, RT-ResolutionInPositiveCharacteristicPartV~1b/C04 (small correction) — applied

Old: "*Parts III, IV, VI and VII.* ResolutionInPositiveCharacteristicPartIII and its successors own the simultaneous refinement …". New: "*Parts III and IV.* ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartIV own the statement of the simultaneous refinement, the first named input of Part II, and the first layers of the argument behind it. The rest of that argument is outside this roadmap."

Verification. The board's main branch has packages for Parts II, III, IV and V only (`git ls-tree main packages/`). Part VI's design and Part VII's triage exist only on job branches, not on board main. Neither is a roadmap on content main or an open roadmap pull request. The new wording is the filed scope's own: "Parts III and IV of this roadmap hold the simultaneous refinement statement, Part II's first named input (Part II §4), and the first layers of the argument behind it". Pattern: no other line of the README, the Lean file or the units names Part VI or VII. `## Downstream consumers` names only Parts II and III.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C05, RT-ResolutionInPositiveCharacteristicPartV~1b/C03 (small correction) — applied

Old: the route of §0.27(c) used the conormal sequence, separating transcendence bases, the dimension formula and free differentials, with a Needs line naming carriers only. New: one paragraph reduces the dimension formula to minimal primes. The route says that a regular R is formally smooth, with free differentials of rank trdeg_k R. The Needs line names six declarations.

The six names, each opened at the pins and elaborated in a scratch `#check` file:
- Mathlib `Algebra.FormallySmooth.of_perfectField` (`RingTheory/Smooth/Field.lean`, line 54; for an extension essentially of finite type of a perfect field, which κ is over k).
- Mathlib `exists_isTranscendenceBasis_and_isSeparable_of_perfectField` (`FieldTheory/SeparablyGenerated.lean`, line 312).
- Tau Ceti `KaehlerDifferential.kerCotangentToTensor_injective_of_formallySmooth` (`TauCeti/RingTheory/Kaehler/Conormal.lean`, line 89; injectivity of `I/I² → S ⊗ Ω` for a surjection onto a formally smooth algebra, here R → κ).
- Tau Ceti `Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField` and `PrimeSpectrum.topologicalKrullDimAt_eq_ringKrullDim_localization_add_toNat_trdeg_residueField` (`TauCeti/RingTheory/KrullDimension/FiniteType.lean`, lines 553 and 612). Pass a wrote the second without its namespace `PrimeSpectrum`.
- Tau Ceti `TauCeti.formallySmooth_of_isRegularLocalRing` (`TauCeti/RingTheory/RegularLocalRing/Smooth.lean`, line 118; regular, essentially of finite type, with formally smooth residue field).

Verification of the added step. R is Noetherian. If a nonzero polynomial vanished on an algebraically independent family modulo each minimal prime 𝔮, the product of these polynomials (nonzero, since polynomial rings over k are domains) would take a nilpotent value on the family, and a power of it would vanish there, contradicting independence. Independence modulo 𝔮 lifts. So trdeg_k R is the largest trdeg_k(R/𝔮). For the local domain R/𝔮 = (A/𝔮′)_𝔭 with A finitely generated, trdeg_k(R/𝔮) = dim(A/𝔮′) = ht(𝔭/𝔮′) + dim(A/𝔭) = dim(R/𝔮) + trdeg_k κ, and the largest dim(R/𝔮) is dim R. Instances: k[x, y]/(xy) at the origin gives 1 = 1 + 0; k[x, y, z]/(xy, xz) at the origin (a plane and a line) gives 2 = 2 + 0; k[η]/(η²) gives 0 = 0 + 0. The free-rank step: Ω_(R/k) is finitely generated and projective over the local R, hence free, of rank dim_L Ω_(L/k) = trdeg_k L = trdeg_k R, L being separably generated over the perfect k. A generating family with at most that many members is then a basis. No statement of §0.27 changed, so its `.lean` unit is unchanged.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C06, RT-ResolutionInPositiveCharacteristicPartV~1b/C01 (small correction) — applied

Old: the Checks of 2.1 (the line, the cusp with denominator t², orthogonality of (t)) stated frames of k[t] and k[t², t³] without a hypothesis on k. New: "**Checks.** Let k be perfect: over an imperfect k, such as 𝔽_p(s), k(t) has degree p² over its p-th powers, so no single element is a p-basis of k(t)."

Verification. [𝔽_p(s, t) : 𝔽_p(s^p, t^p)] = p², so a p-basis of k(t) has two members, while trdeg = 1 leaves room for one coordinate. For perfect k, [k(t) : k(t^p)] = p, so t, and t² for p = 3 (3 ∤ 2), are p-bases. The opening sentence covers the three Checks of 2.1. Pattern: the other Checks on these frames already assume k perfect. 2.3 and 2.4 use "the line of 1.2", whose Check opens "Let k be perfect". Layers 3 and 7 assume it in their opening sentences. The Checks of Layers 4–6 involve no p-basis. The Checks of 1.3 and 1.4 use valuations and weights only.

## RT-ResolutionInPositiveCharacteristicPartV~1a/C07 (small correction) — not actionable in this package: the section check refuses these ids until the four sections are on main, so the port writes them

The pass asks that, once ported, the `*Needs:*` lines of 3.2, 6.2 and 7.3 cite PurityForFlatCohomology §5.11, LocalUniformization §2.6, SchemeAndStackFoundations §4.26 and DerivedDeRhamCohomology §0.27 by id, instead of the supplier layer with the section's title.

Evidence that the package cannot do it now. I tried it on a scratch copy of the README with those four citations written by id. `gate --sections` then reports five blocking lines (`UNRESOLVED: … PurityForFlatCohomology §5.11: not in the README`, and the same for `LocalUniformization §2.6` at 6.2 and at 7.3, `DerivedDeRhamCohomology §0.27` and `SchemeAndStackFoundations §4.26`), "5 finding(s) against 99ec78925b4b". The package README gives "0 finding(s)". Two of the sections are this package's own additions, which the section check does not apply. The other two are added by the open pull request of ResolutionInPositiveCharacteristic to roadmaps already on main, and the check reads those roadmaps at main. Pass b made the same test and reached the same result. The Route and Dependencies paragraphs already cite the four sections by id, so the record is exact there. The port, which applies the additions, is where the Needs lines take the ids.

## RT-ResolutionInPositiveCharacteristicPartV~1a/N01 (format note) — applied

Old: 3.3, route step 2, "… with p-th power coefficients, since k is perfect." New: "… since K has characteristic p."

Verification. (Σ c_m·m)^p = Σ c_m^p·m^p holds in any ring of characteristic p, and c_m^p ∈ k whatever k is. With p = 2 and k = 𝔽_2(s), (s + t)² = s² + t². Perfectness enters 3.1(b), through surjectivity of c ↦ c^q, and 3.2, through σ = Frobenius⁻¹. Pattern: the other "as k is perfect" and "being perfect" uses (the Check of 7.2 on k[t]_(t), 7.3 step 3, the dimension-zero Check of 7.4) use perfectness, since k must lie in the p-th powers, and they stay.

## RT-ResolutionInPositiveCharacteristicPartV~1a/N02, RT-ResolutionInPositiveCharacteristicPartV~1b/N03 (format note) — applied

Old: 3.1 API "Levels are monotone: V^N·V^M = V^(N+M)." New: "Levels are monotone, V^N ⊆ V^M for N ≤ M, since 1 ∈ V; and they multiply, V^N·V^M = V^(N+M)." This settles the second slip of 1b/N03. Its first slip is settled with 1a/C03 above.

Check: for V = span{1, t}, V¹ ⊆ V² = span{1, t, t²}, and V⁰ = k ⊆ V. The hypothesis 1 ∈ V is needed: for V = span{t}, V¹ = span{t} ⊄ span{t²} = V².

## RT-ResolutionInPositiveCharacteristicPartV~1a/N03 (format note) — applied

Old: the Check "The last clause reads only old indices" of 4.3 ended at "against (a)". New: one sentence is appended: "The remainder of τ is r_τ = 1, not reduced modulo q: reduced, it would be 0, no old index would have positive remainder, and the fourth clause could not hold."

Check: J = ∅, T = {τ}, r = 1, q = 1. Reduced modulo 1, every remainder is 0. The only old index is τ, so the fourth clause (some old index of positive remainder is active for F′ at x) fails at the one point x. With the stated remainder r_τ = 1, the new character of τ has height 1 and ∗-entry 0, so it is e_τ, as an axis of F′ must have. Pattern: 4.6 step 1 uses r ∈ [0, q)^T, where r_t mod q = r_t, so no other statement depends on the distinction.

## RT-ResolutionInPositiveCharacteristicPartV~1b/N01 (format note) — applied

Old: thirty lines referred to "the filing": twenty-nine `*Status (as filed):*` labels (some with "§3 of the filing (here 4.3–4.6)"), and the Statuses convention. New: `*Status:*`, with this roadmap's ids ("T1 given 4.3–4.6", "T1 given 2.4 and 5.3"). The two remarks on K essentially of finite type now cite OAI26lib's statements.

Details. Every status (T1, T2, "T1 given …") is unchanged; only the label and the references into the filed numbering changed, with the translations the README itself gave. There is one exception, a plain slip. 5.5 is filed §4(c), whose filed status is "T1 given §3", and filed §3 is 4.3–4.6 here. The README had translated it as "(here 4.7)". It now reads "T1 given 4.3–4.6, through 4.7", since the route of 5.5 applies 4.7, which is itself T1 given 4.3–4.6 (filed §4(a)). The remark in 1.3 now reads: "The form of (c) for marked algebras in OAI26lib (G/MarkedAlgebra/Basic.lean: exists_dominating) assumes K essentially of finite type over k. The form here, like LV/Center.lean: exists_dominating, assumes only finite transcendence degree." These are OAI26lib, MarkedAlgebra/Basic.lean line 133 (`[Algebra.EssFiniteType k K]`) and LogValuation/Center.lean lines 95–96 (`enatTrdeg k K < ⊤`) of the service's extractions. The remark in 6.2 now cites G/Center/Blowup.lean: exists_saturated_blowup, which assumes `[Algebra.EssFiniteType k K]` (line 229). The Statuses convention now reads "Each section carries a status saying how far OAI26lib takes its route", and Layers 1 and 2 carry "the statuses that ResolutionInPositiveCharacteristicPartII gives the same statements". No roadmap on content main writes "the filing" or "Status (as filed)" (`grep -r` over `TauCetiRoadmap/*/README.md`: none). No occurrence is left in the README, the units or `Suggested.lean`.

## RT-ResolutionInPositiveCharacteristicPartV~1b/N04 (format note) — applied

Old: the Conventions defined `IsInfinitesimal` by abs(a) < r for every real r > 0 only. New: one sentence says that this is Mathlib's measure 0 < mk(a) of the Archimedean class `ArchimedeanClass.mk`, the language of `Hyperreal.archimedeanClassMk_epsilon_pos`. The docstring of `IsInfinitesimal` in `Suggested.lean` gains the same sentence; its type is unchanged.

Verification. Mathlib at the pin has no `Hyperreal.Infinitesimal`. Its `Analysis/Real/Hyperreal.lean` header says that `ArchimedeanClass` measures infinitesimals by `0 < mk x`. In `Algebra/Order/Ring/Archimedean.lean`, `mk_one` (line 59) gives mk 1 = 0. `lt_of_pos_of_archimedean` and `lt_of_neg_of_archimedean` (lines 175–185) give −r < a < r for every real r > 0 when 0 < mk a. Conversely, mk 1 < mk a means n·abs(a) < 1 for every n, which follows from abs(a) < 1/n. Instances: ε (class positive, infinitesimal); 1 (class 0, not infinitesimal); 0 (class ⊤, infinitesimal); ω (negative class, not infinitesimal).

## RT-ResolutionInPositiveCharacteristicPartV~1b/N05 (format note) — applied

Old: the Needs line of 6.2 cited ResolutionInPositiveCharacteristic §§3.1 and 3.3 only, and that of 1.2 cited §3.3 for "smoothness off a subspace, resolving". New: 6.2 adds "ResolutionInPositiveCharacteristic §3.2 (domination)", and its Dependencies paragraph reads "§§3.1–3.3". The parenthetical of 1.2 reads "(smoothness off a subspace, blow-up points, resolving)".

Verification. The route of 6.2, step 5 ("It is local and dominated by R"), uses domination. At the head of the open pull request that adds ResolutionInPositiveCharacteristic, its §3.2 *Localisations and domination* defines domination (S ⊆ R, and every element of S that is a unit of R is a unit of S), and ResolutionInPositiveCharacteristic is already a supplier. For 1.2, the Checks use blow-up points and the monomial boundary ideal. Both are inside "resolves" of ResolutionInPositiveCharacteristic §3.3, the section 1.2 cites. That section rests on LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 itself, so 1.2 gains no new supplier. Pattern: "dominat" occurs elsewhere only in 1.3 and in 6.2's own steps 2 and 4, where it is domination of a local ring by a valuation ring (Mathlib `LocalSubring.exists_le_valuationSubring`, on 1.3's Needs line).

## Checks run

- **Elaboration.** `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`, run from the content checkout, exits 0 in 6.5 s. It prints exactly eight `declaration uses 'sorry'` warnings (lines 251, 401, 429, 532, 632, 643, 663 and 678, the eight headline theorems) and no other diagnostic. The five Tau Ceti modules behind the names added this round have object files newer than their sources. `Suggested.lean` imports only Mathlib, as before.
- **Signatures.** A scratch copy of the file with `#check @name` for all 62 declarations elaborates with exit 0. Each elaborated type, whitespace-normalised, equals the type recorded in the worker's signature list: 62 of 62, no difference. The only edit to `Suggested.lean` is a docstring sentence on `IsInfinitesimal`. No binder correction was needed.
- **Names added this round.** A scratch file importing the needed Mathlib and Tau Ceti modules elaborates `#check @` of all thirteen library names the README and unit §0.27 gain (exit 0, no error). These are `ArchimedeanClass.mk`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `TauCeti.IsPBasis`, `TauCeti.pMonomial`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv` and the six of the C05 section.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 76 roadmaps, 273 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
  sections: 0 finding(s) against 99ec78925b4b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Full gate on a scratch copy** (README, `Suggested.lean`, `metadata.toml`). Every count is 0 except `git=1`, which comes from the copy not being a git repository: set_option, blob, latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids, depcheck, metadata, stray-files and source-material.
- **Supplier additions.** The worker's `additions.package_problems` on the package, with `design/plan.json` and content main, reports 0 problems.

No gate failures were listed for this round. No source was fetched, and `needs-references.toml` was not written. The new OAI26lib locators (MarkedAlgebra/Basic.lean, LogValuation/Center.lean and Center/Blowup.lean) are files that `sources.toml` already records under OAI26lib.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1: bijectivity of `pSum` is `TauCeti.IsPBasis` | K = 𝔽_p(t) with x = (t); x = (t^p); r = 0; p = 2 | (t): monomials 1, …, t^(p−1) form a basis over 𝔽_p(t^p), and `pSum` is bijective. (t^p): the image of `pSum` lies in K^p ≠ K, so neither holds. r = 0: `pSum` is c ↦ c^p, bijective iff K is perfect, as `TauCeti.isPBasis_empty_iff_perfectRing` says. p = 2: (c + c′)² = c² + c′² keeps the reduction | equivalent on each | none |
| 2.1 Checks need k perfect | k = 𝔽_p(s); k = 𝔽_p; cusp at p = 3 | [𝔽_p(s, t) : 𝔽_p(s^p, t^p)] = p², so (t) is not a p-basis; [𝔽_p(t) : 𝔽_p(t^p)] = p; t² ∉ k(t³), so it is a 3-basis | Checks true for perfect k only | opening sentence added |
| 2.2(a) induction with five operations | count of the constructors | generators zero, param, entry; operations add, max, smul, neg, weaken | 3 + 5 | "five" |
| Conventions: infinitesimal iff 0 < mk(a) | ε, 1, 0, ω | mk ε > 0 and abs(ε) < r; mk 1 = 0 and abs(1) < 1/2 fails; mk 0 = ⊤ and abs(0) < r; mk ω < 0 and ω > r | agree on each | sentence added |
| 3.1 API: monotone levels | V = span{1, t}; V = span{t}, which lacks 1 | V⁰ = k ⊆ V ⊆ V²; span{t} ⊄ span{t²} | 1 ∈ V needed and given | bullet restated |
| 3.3 step 2 without perfectness | p = 2, k = 𝔽_2(s) | (s + t)² = s² + t² with s² ∈ k | characteristic suffices | wording |
| 4.3 Check, axis remainder | J = ∅, T = {τ}, r = 1, q = 1 | stated remainder 1, new character e_τ, clause four holds at τ; reduced remainder 0, no old index of positive remainder, clause four fails | the reduced variant has no subdivision | sentence added |
| 4.5(b) step 3 | T = {τ}, r = (1), q = 1; a′ = (2, 0) and (0, 1) | heights 2·1 − 0 = 2 and 0 − 1 = −1; k = 2 gives (2, 2) of height 0; e_∗ has height −1; (θ′ − 2N′·e_∗) − N′·a′ = θ′ − N′·(a′ + 2e_∗) | shift is undone with all entries < 0 | reworded |
| 4.5(b) retraction | h = 0; h < 0 with η = 1, H = 1 | m = 0 and c = H·a″; m = −h ≥ 0 and c = a″ − h·char′_b of height h − h = 0 | m ≥ 0 because h ≤ 0 | none |
| Scope: Parts III and IV | filed scope paragraph; board main | filed: "Parts III and IV … hold the simultaneous refinement statement … and the first layers of the argument"; board main: packages II–V only | matches the filed scope | reworded |
| §0.27(c): trdeg via minimal primes | k[x, y]/(xy) at 0; k[x, y, z]/(xy, xz) at 0; k[η]/(η²) | 1 = max(1, 1) = 1 + 0; 2 = max(2, 1) = 2 + 0; 0 = 0 + 0 | formula holds without "domain" | sentence added |
| §0.27(c): free differentials | R = k[t]_(t); R = k (n = 0) | Ω = R·dt of rank 1 = trdeg, {t} a basis; Ω = 0 of rank 0, empty family | holds | clause added |
| 6.2 Needs with §3.2 | route step 5 | "dominated by R" is §3.2's notion of domination | need listed | added |
| Status lines | the 8 lines with references, against the filed statuses of §§1–7 | each "T1 given §n of the filing (here X)" becomes "T1 given X"; filed §4 "(a), (c) T1 given §3" gives 4.7 "T1 given 4.3–4.6" and 5.5 "T1 given 4.3–4.6, through 4.7" (it said "given 4.7"); the other 27 agree with §§1–3 and 5–7 | statuses as filed | wording; one slip |

The Checks that use the changed objects were recomputed: the three Checks of 2.1 for perfect k; the line of 2.3 and 2.4 (frame (t), d = 1, orthogonal for −δ·ord_t); the 4.3 Checks (index-2 frame: remainders 0, 0, 1, 1, new radii (0, 0, 2); the axis Check above); the 4.5 Checks (monoid {u + v even, abs(u) ≤ −v}; anchored θ = (−1)); and the §0.27 Checks (k[t]_(t); the cusp with derivation space of dimension 2 > 1; 𝔽_p(s^(1/p)); k[η]/(η²)). All hold as written.

## Ownership and overlaps

No construction was added. The new sentences name library declarations that the roadmap uses (Tau Ceti p-bases, the Mathlib Archimedean classes, and the Tau Ceti and Mathlib inputs of §0.27(c)), so no owner had to be searched for. The overlap list (`scratch/overlaps.md`) shows no open pull request changing this roadmap, no dropped id and no second adder of §0.27 or §5.11.

## For the maintainer

- No Lean name changed, was added or was removed. No section id changed. No status changed. Only the `*Status:*` label and its references into the filed numbering were reworded, and the reference of 5.5 was corrected from 4.7 to 4.3–4.6 (filed §3).
- Unit §0.27 (`additions/p-bases-of-local-rings.md`) gains a clause on `TauCeti.IsPBasis`, a paragraph on the dimension formula and six names on its Needs line. Its statement and its `.lean` unit are unchanged. Unit §5.11, `additions.json`, `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged.
- At the port, the `*Needs:*` lines of 3.2, 6.2 and 7.3 should switch from "Supplier Layer N (its section on …)" to the ids PurityForFlatCohomology §5.11, LocalUniformization §2.6, SchemeAndStackFoundations §4.26 and DerivedDeRhamCohomology §0.27 (pass a, C07). The section check refuses them before then.

## Beyond the filed text

Nothing new in substance. The README gains sentences naming library declarations: `TauCeti.IsPBasis` and its companions in 2.1 and the Tau Ceti contracts, Mathlib's Archimedean-class measure in the Conventions, and the inputs of §0.27(c) in that unit. It also gains a Check sentence in 4.3 and the hypothesis "k perfect" on the Checks of 2.1.

## Doubts about the filed text

- A plain slip is corrected: the status of 5.5 (filed §4(c), "T1 given §3") had been translated as "given 4.7", but filed §3 is 4.3–4.6 here. It now reads "T1 given 4.3–4.6, through 4.7". The status itself is the filed one.

## Filed text

| Filed section | Where in the roadmap | Disposition |
|---|---|---|
| Scope | `## Scope and ownership`, bullet *Parts III and IV* | reworded: Parts III and IV hold the simultaneous refinement and the first layers of its argument, as filed |
| What the statuses mean | Conventions, *Statuses* | reworded: statuses T1, T2 and "T1 given …" as filed; the reference to the filing is dropped |
| Statuses (every section) | each section's `*Status:*` line | same: every status as filed; references into the filed numbering are given as this roadmap's ids (filed §3 = 4.3–4.6, §2(a) = 3.3, Part II §8 = 2.4, §2(b) = 5.3, §§2(c), 4(c), 6(c) = 5.4, 5.5, 7.3); 5.5 (filed §4(c), "T1 given §3") now reads "T1 given 4.3–4.6, through 4.7", a slip corrected (Doubts) |
| §1 Needs: Part II §§1(a), 2, 3, 8 | Layers 1–2 (2.1 Checks and text; 2.2(a); the 1.3 status remark) | moved, as before; 2.1 now names Tau Ceti's p-bases and its Checks assume k perfect; 2.2(a) counts five operations |
| §2(a) | 3.3, route step 2; 3.1 API | same (wording of a route step and an API bullet) |
| §3(a) rays, subdivisions | 4.3, Check | corrected: F03 (as in the package report; one Check sentence added) |
| §3(d) | 4.5(b), route step 3 | same (the route step reworded) |
| §5(b) | 6.2, Needs line and status remark | same; the Needs line adds ResolutionInPositiveCharacteristic §3.2 |
| §2 Needs: A-DDR | addition DerivedDeRhamCohomology §0.27 | moved, as before; route of (c) and Needs line completed |
