# PORT-RestrictionSpacesOfStationsPartIII

- Branch: `roadmap/restriction-spaces-of-stations-part-iii`
- Head commit: `ada686ad698288cdc558b21599a0271330768bdc` (`ada686a`), one commit on `d72692a`, message `RestrictionSpacesOfStationsPartIII: roadmap (README, Suggested.lean, metadata)`.
- Folder: `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/{README.md,Suggested.lean,metadata.toml}`; nothing outside it changed.

## Build

`lake build TauCetiRoadmap.RestrictionSpacesOfStationsPartIII.Suggested`:

    warning: TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/Suggested.lean:66:8: declaration uses `sorry`
    warning: TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/Suggested.lean:76:8: declaration uses `sorry`
    Build completed successfully (6236 jobs).

Warning count: 2, both `declaration uses 'sorry'` (the two theorems of 0.14). No other warning, no error.

## Gate

(Quoted with the pull-request number of the section-check note left out.)

    gate RestrictionSpacesOfStationsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 139 roadmaps, 690 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check (`gate --sections`), with the pull-request number of its first line left out, as in the gate note above:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3)
    sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves the rank identity for elliptic curves over ℚ stated in RankAndOrderOfVanishing: for every elliptic curve E over ℚ, the order at s = 1 of a meromorphic continuation of its L-series equals the rank of E(ℚ). Through the same family it also serves the location of every zero of the completed L-function of such a curve on the line Re s = 1 (ZerosOfEllipticLFunctions) and the finiteness of Tate–Shafarevich groups of abelian varieties over number fields (TateShafarevichFiniteness), both stated given named inputs. All three are reached through RestrictionSpacesOfStationsPartVI, whose headline gives every fair boat a printing whose plates satisfy the nine pages, the gauge law and the air page, and through InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervals, which apply the consequences derived here and prove or assume the contracts stated here. This third of six parts derives what the pages of RestrictionSpacesOfStationsPartII give for arbitrary station plates, each page a named hypothesis: scalars and clearing denominators, integrality and coherence of local families at a prime, the section maps, branch actions, evaluation of sections at cold slots (the product of the evaluations at a legal family of pairwise apart live slots is injective below and surjective above the critical width, the sum of their fine lengths), and flights between lattice modes, with a toll at most s.t·(2·diff(p) + 3·log p) up to an error tiny at G and a gap bill that joins any two modes. It also states the contracts of rebasing field by field, with the exact constants that later roadmaps prove or assume: grid actions, column bills, quotes and the raw sale, synchronised and good cuts, rooted and watered plates, spans and rebased sheets, sound rolling families, the gain law, the mesh law and the upgrade. Layer 0 is classical and holds for every number field. For a Galois number field K, a prime p and a ring map v : K → ℂ_p, the automorphisms of K inertial at v are as many as the ramification index of p, and p does not divide the discriminant exactly when the identity is the only one. These two statements are the headlines of the companion Lean file. The layer also proves the elementary laws of the local differents.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets (Conventions: R_K), an open roadmap pull request.
- PressureLawsAndTaggedPacketsPartIII (Conventions: Unram, diffLog; §3.6(a)), an open roadmap pull request (the section check read it at head 2c122f3).
- RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are neither on main nor in an open roadmap pull request. They are accepted designs on the board, and the board's merge order places them before this roadmap (lines 528, 526, 529, 621 and 623 against 624). This roadmap uses them throughout Layers 1 and 2, citing them in the Dependencies paragraphs, the routes and the supplier contracts. They must reach the content repository before this one.

IdelicReciprocityCountsAndCyclotomicClassGroups (§1.2(e)) is on main, under ShortGRH.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file byte for byte. It already meets the form: one definition (`IsInertialAt`) and the two headline theorems of 0.14 that are statable at the pins, with no padding, no sorry'd data and no `set_option`. Its module docstring names the headlines of Layers 1 and 2 as not statable, together with the carriers they lack. The one earlier padding theorem (`log_rootDiscr_eq_sum`, 0.14(b)) had already left the file at the package stage; 0.14(b) is stated in the README.

Signatures were checked mechanically. I appended `#check @…` for the three declarations, plus `#min_imports`, to the file, built the module once with the brief's command, and restored the file; the restored file is identical to the package file. The elaborated types:

- `IsInertialAt : (p : ℕ) → [Fact (Nat.Prime p)] → {K : Type u_1} → [Field K] → (K →+* ℂ_[p]) → Gal(K/ℚ) → Prop`
- `card_isInertialAt_eq_ramificationIdxIn : ∀ (p : ℕ) [Fact (Nat.Prime p)] (K : Type u_1) [Field K] [NumberField K] [IsGalois ℚ K] (v : K →+* ℂ_[p]), Nat.card {σ // IsInertialAt p v σ} = (Ideal.span {↑p}).ramificationIdxIn (𝓞 K)`
- `not_dvd_discr_iff_forall_isInertialAt_eq_one : ∀ (p : ℕ) [Fact (Nat.Prime p)] (K : Type u_1) [Field K] [NumberField K] [IsGalois ℚ K] (v : K →+* ℂ_[p]), ¬↑p ∣ discr K ↔ ∀ (σ : Gal(K/ℚ)), IsInertialAt p v σ → σ = 1`

Each matches README 0.14 ((a) for a Galois number field, every prime and every ring map into ℂ_p). There is no `variable` block, so no binder could be lost. `#min_imports` printed "Imports are minimal" for the four Mathlib modules of the header, and nothing changed.

## Supplier replacements and duplication removals

None in this port. What the package already cites stays cited and is listed under Scope and ownership. That covers Mathlib's `Ideal.inertia`, `Ideal.card_inertia_eq_ramificationIdxIn` and `NumberField.not_dvd_discr_iff_isUnramifiedIn`, and Tau Ceti's `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean, read at the pin). It also covers Unram, diffLog and Unram ⟺ e_p = 1 (PressureLawsAndTaggedPacketsPartIII), R_K (PressureLawsAndTaggedPackets) and the prime of an embedding (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)). 0.14(a) differs from the Mathlib and Tau Ceti statements by the reading at an embedding, 0.14(a)(i), so it stays.

Every Mathlib and Tau Ceti name in the README was grepped at the pins of this worktree's manifest, and all exist: `PadicComplex`, `Ideal.inertia` (an `abbrev`), `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdxIn`, `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr` (`|discr K| ^ (finrank ℚ K)⁻¹`), `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, and the two Tau Ceti theorems.

**Duplication sweep, by object, on main and at the heads of all open roadmap pull requests (`roadmaps grep`).** These terms have no match outside this roadmap: gap bill, synchronised cut, rolling family, critical width, grid action, sepBill/ratioBill, station plate/parameters, `IsInertialAt`, rebased sheet. "Inertial at" occurs only in SelmerBoundsForAnticyclotomicTwists, as elements of an absolute Galois group, which is another notion. "diffLog" occurs only in PressureLawsAndTaggedPacketsPartIII, which defines it and states Unram ⟺ e_p = 1 and the lower bound at ramified primes. It does not state nonnegativity, vanishing or the sum of 0.14(b). Root discriminants appear only in other contexts (bounds, CM periods); none states the factorisation identity. IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 defines inertia groups at places of an algebraic closure Ω for the absolute Galois group. That is not the reading at a ring map K → ℂ_p for Gal(K/ℚ) of a finite Galois K, so there is no second owner. "Mesh law" occurs once in PressureLawsAndTaggedPacketsPartIII §2.5 as a homonym. Of the closest open roadmaps by vocabulary, I read the overview, headings and §1.4 of SamplingFromExpandingNetsPartII: its *toll* toll_y(p) of a mask (§1.4(c)) is another homonym, and it shares no object. The package review read SimultaneousArithmeticRealizationPartII and PartIII and PressureLawsAndTaggedPacketsPartII and PartIV, and the README's "Words with other meanings elsewhere" lists their homonyms. Nothing was removed.

**Ownership.** 0.14 belongs with the places of number fields, at the end of PressureLawsAndTaggedPacketsPartIII Layer 3. That roadmap is still a pull request, so 0.14 is stated here in a section of its own, with a sentence saying where it belongs (`additions.json` records it as this roadmap's own section). Layers 1 and 2 are this roadmap's by the family's division into Parts.

## Edits made in the port

The package README was already in the target order: `**Summary.**`, `## How to read the build`, Conventions, Layers 0–2, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed. Edits, all inside the README:

1. **Review C03 (small correction).** I read the closure rules of legality in the accepted design of HyperfiniteLengthCategories: they are §4.11, and §4.9(d) holds only the calculus. I applied the correction:
   - The Conventions ("Index types and legality") now cite HyperfiniteLengthCategories §§4.9(d) and 4.11.
   - The supplier contract describes §4.9 as plots and legal elements, with §4.9(d), and §4.11 as the closure rules.
   - The Layer 1 Dependencies entry of 1.5 and the Layer 2 entry of 2.7 now read §§4.9 and 4.11.
2. **Review N01 (format note).** The first Check of 1.5 now reads "has the same kernel as ev(s, x), hence the same rank, which is …".
3. **Clarity.** "The library" meant OAI26lib in the layers, but in "Already in the library" (Scope) it means Mathlib and Tau Ceti. In the layers, Conventions and Scope I renamed 17 such uses "OAI26lib" / "OAI26lib's", and "the library declarations" of the Needs bullet became "the Mathlib declarations". "Already in the library" is unchanged.

The review's C02 (`Real.log_nat_eq_sum_factorization`) had been applied at the package stage. Its C01 is under Unresolved. No statement, hypothesis, route, constant or Check value changed.

## Unresolved

- **Review C01, family sections on the `*Needs:*` lines.** The five family suppliers are still neither on main nor in an open roadmap pull request. I probed a scratch copy, giving 1.1's needs line `RestrictionSpacesOfStations §§1.1, 1.2, 1.5 and 1.7; RestrictionSpacesOfStationsPartII §1.2; HyperfiniteLengthCategories §2.5`. The section check returned `sections: 6 finding(s)`, each `UNRESOLVED: … no roadmap has that name`. So, as at the package stage, these citations stay in the Layer Dependencies paragraphs, the routes and the supplier contracts. The Conventions bullet "Needs lines and Dependencies" and the needs lines of 1.3 and 2.8 say so. When the five reach the content repository, each section's list moves from its Dependencies paragraph onto its needs line in the signed form.
- **`roadmaps resolve` leads.** It lists 5 cross-roadmap citations found nowhere (lines 39 and 45: RestrictionSpacesOfStationsPartII §§3.8, RestrictionSpacesOfStations §5.19, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §3.12, HyperfiniteLengthCategories §§4.9). All five are citations of the five board-only roadmaps. Every id the README cites from them exists in their accepted designs on the board, which I checked against the headings: RestrictionSpacesOfStations 1.1–1.7, 5.18, 5.19; RestrictionSpacesOfStationsPartII 1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19; HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9–4.11; HyperfiniteLengthCategoriesPartII 1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14; HyperfiniteLengthCategoriesPartIII 2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17. Their clauses were read at the package stage (FIX-RT reports) and must be checked again if those designs change when packaged. No Lean name was found missing.
- **Questions the package review left to people.** Whether RestrictionToSynchronizedIntervalsPartII and LocalDifferentsThroughEmbeddings will cite 0.14 rather than restate the inertia criterion: both are targets with no design. The licence of the OpenAI texts: Apache-2.0 with the copyright placeholder of its appendix not filled in, as the filed text notes.
- **Length of the Summary.** About 750 words over five paragraphs, above the guideline of about 500 for a long roadmap. It is the package's accepted overview, and I did not rewrite it.
- **Not checked.** The downstream consumers named in the README (RestrictionSpacesOfStationsPartV and PartVI, InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervals, LocalDifferentsThroughEmbeddings) have no folders anywhere, so what each "is to use" was not checked.

No suspicious instruction was found in any text read.

## Supplier citations (sections with a cross-roadmap `*Needs:*` item)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main, `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups` | yes: §1.2(e) says the integers x with ‖σ(x)‖ < 1 form a prime v_σ containing p, and the valuation of σ is equivalent to that of v_σ, for a field with an ultrametric norm making it a normed ℚ_p-algebra | ℂ_p is such a field |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | head of its open pull request | yes: §3.6(a) "Unram(K, p) holds if and only if e_p = 1" for K Galois; its Conventions define Unram(K, p) as p ∤ disc K and diffLog(K, p) = v_p(disc K)·log p/n_K | Layer 3 there is "places and Witt prisms" |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | head of its open pull request | yes: `R_K = log abs(d_K)/n_K`, the root discriminant logarithm | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | as above | yes, through 0.14 | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | as above | yes: rd is the transfer of R_K | |

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `IsInertialAt` (0.14) | σ = 1; ℚ(i), conjugation c at p = 2, 3, 5; ℚ(√−3), c at p = 2 | σ = 1: ‖0‖ = 0 < 1. p = 2: ℤ[i]_(1+i) = ℤ_(2)[i], so cx − x = −2bi with ‖·‖ ≤ 1/2. p = 3: c(i) − i = −2i, ‖·‖ = 1. p = 5 at (2 + i): −2i, ‖·‖ = 1. ℚ(√−3), p = 2 (inert): c(ω) − ω = −√−3, ‖·‖ = 1 | inertial only at the ramified prime; the definition is inertia, not decomposition (c fixes (3) in ℚ(i)) | none |
| `card_isInertialAt_eq_ramificationIdxIn` (0.14(a)(ii)) | ℚ; ℚ(i) at 2, 3; ℚ(√−3) at 3, 7, 2; ℚ(√5) at 5, 2 | ℚ: 1 = e = 1. ℚ(i): 2 = e₂, 1 = e₃. ℚ(√−3): at 3, {1, c} gives 2 = e₃; at 7 = (2 + √−3)(2 − √−3), 1 = e₇; at 2, 1 = e₂. ℚ(√5): at 5, σx − x = −b√5 has ‖·‖ ≤ 5^(−1/2) < 1, so 2 = e₅; at 2 (inert), 1 = e₂ | holds | none |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` (0.14(a)(iii)) | ℚ(i) at 2, 3; ℚ(√5) at 5, 2; ℚ(√−3) at 3; the cubic α³ = α + 1 at 23 | 2 ∣ −4 with c inertial (both sides false); 3 ∤ −4, only 1 (both true); 5 ∣ 5 with c inertial (both false); 2 ∤ 5, only 1 (both true); 3 ∣ −3 with c inertial (both false). Cubic: disc = 4 − 27 = −23, automorphism group trivial, so the right side holds and the left fails | holds for Galois K; fails without `IsGalois`, which the Lean carries (Check of 0.14) | none |
| 0.14(b), laws of diffLog | ℚ; ℚ(i); ℚ(√5); ℚ(ζ₅) (disc 125, degree 4); ℚ(i) with s = {3, 5} | ℚ: 0 = empty sum. ℚ(i): log 2 = 0.693147 = log 4/2. ℚ(√5): log 5/2 = 0.804719 both sides. ℚ(ζ₅): 3·log 5/4 = 1.207078 = log 125/4. s = {3, 5}: 0 ≠ 0.693147 | holds; "s contains the primes of disc K" is needed | none |
| 1.5(e), headline | empty I; one slot; res μ_s = res μ_t = 1 with res x = 3 and 2 | empty I: the target is the zero object, so the map is always surjective and injective exactly when unit·res x = 0. One slot gives (g). Rank 2·unit against dim V(x) = 3·unit (surjective, not injective for unit > 0) and 2·unit (bijective) | consistent with (c), (g) and the Checks | none |
| 1.6(d), headline toll bound | n = 10, s.t = 1/4, p = 2 in ℚ(i); n = 3, s.t = 1/2, p = 3 in ℚ(√−3) (diff = 0.549306, log 3 = 1.098612) | first: toll 0.623832 ≤ 1.213008. Second: ord = ⌈1.5⌉ = 2, ⌈diff/log p⌉ = 1, fares 0.732408 + 1.464816 = 2.197225 ≤ (1/2 + 1/3)(1.098612 + 3.295837) = 3.662041 | holds | none |
| 1.6(e), gap bill | n = 10, p = 2, X = 0.623832, 0.65, −0.3 | step = 9, 10, 0, giving fares 0.623832, 0.693147, 0. Each lies in [X, max(X, 0) + 0.069315]: [0.623832, 0.693147], [0.65, 0.719315], [−0.3, 0.069315] | holds | none |
| 1.6(f) | X ≤ 0 | step = 0, so (f)'s second claim is its first | holds | none |
| 1.5, first Check (reworded) | t = s, unit = 1, res μ_s = 1, res x = 2 | the pair's kernel = ker ev(s, x), so rank = min(2, 1) = 1, against the formula of (c) without apartness, min(2, 2) = 2 | Check true as reworded | N01 wording |
| Conventions, legality (§§4.9(d), 4.11) | a family f(c(i)) with f legal and c a plot; the components of a quote; constant cart on Quota | §4.9(d): a legal function sends plots to plots. §4.11(a): maps applied classwise to plots give plots, so c ↦ c.s, c.x, c.y are legal. §4.10(b): internal maps are legal | the cited sections state what is used | C03 citations |
| Layer 2 Checks (2.12, 2.13) | clause (3) of the mesh law; span (U, U) | cashBound − floor = μν + target/10⁶, so (3) ⟺ μν ≤ 99·target/10⁶; amount 0 and gain 0 | true | none |

Context: `Suggested.lean` has no `variable` or `include`. Each declaration carries `[Fact p.Prime]`, `[Field K]`, and for the theorems `[NumberField K] [IsGalois ℚ K]` (elaborated types above). Generality: the README states (a) for a Galois number field, every prime and every ring map into ℂ_p, and (b) for every number field, which is the Lean generality for (a); (b) is not in the Lean. The named development OAI26lib was opened at commit 25d68c0: `RankCircuits/Place/Inertia.lean` declares `card_padInertia : Nat.card (padInertia v) = padE K p` and `unram_iff_inertia : Unram K p ↔ ∀ σ, IsInertia v σ → σ = 1`, neither ending in `sorry`.

## Filed text

| filed section | here | carried |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere and not restated", notation (unnumbered paragraphs) | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded. Filed citations follow the boards' numbering: Part I §n is RestrictionSpacesOfStations §k.n, Part II §n is RestrictionSpacesOfStationsPartII §k.n, HLC I/II/III §n is HyperfiniteLengthCategories / PartII / PartIII §k.n, and PL III §6 is PressureLawsAndTaggedPacketsPartIII §3.6 (the same text under the numbering it has now; tables in the Conventions). The statuses T1 and definitions are carried |
| §1 | 1.1 | same; (b′) added beside |
| §2 | 1.2 | (a), (b), (d) same. (c) reworded: the hypothesis "an instance of PlaceAPI" is written as the one field of PlaceAPI the filed route uses, which holds wherever PlaceAPI holds, so the filed statement follows; status "T1 given its hypothesis" as filed. (c′) and 0.14 added beside |
| §3 | 1.3 | same (letters B, w renamed A′, y′) |
| §4 | 1.4 | same (res(s, t) written resX(s, t)) |
| §5 | 1.5 | same (resX; u renamed t′); first Check reworded in this port (N01), not the statement |
| §6 | 1.6 | same (modes m, n, o renamed m, m′, m″) |
| §7 | 2.7 | same (u-scoped written κ-scoped); Dependencies now name HyperfiniteLengthCategories §4.11 (C03) |
| §8 | 2.8 | same |
| §9 | 2.9 | same (quote sheet q written Ψ) |
| §10 | 2.10 | same |
| §11 | 2.11 | same |
| §12 | 2.12 | same (L, U written U₀, U₁); (f) added |
| §13 | 2.13 | same (r written Φ); (f) added |
| "Why it matters" end goal | Summary, first two sentences | carried in the README's own words: RankAndOrderOfVanishing, with ZerosOfEllipticLFunctions and TateShafarevichFiniteness |

No row is `corrected`; no filed statement is NOT CARRIED.

## Beyond the filed text

Already beyond it in the package: section 0.14 (inertia at an embedding into ℂ_p and the laws of the local differents, for every number field) and its Lean definition and two theorems; 1.1(b′), 1.2(c′), 2.12(f), 2.13(f); the Checks and the witnesses of the Conventions; the Downstream consumers; the supplier contracts; Mil20 (Milne) as a source for 0.14.

Added in this port:
- the citations of HyperfiniteLengthCategories §§4.9(d) and 4.11 in the Conventions, the contract, and the Dependencies of 1.5 and 2.7 (review C03);
- the rewording of the first Check of 1.5 (review N01);
- "OAI26lib" in place of "the library" where it meant the OpenAI formal library.

## Doubts about the filed text

- Filed status of §2(c) and the classification of the PlaceAPI field it uses: "the collection's term for this field is proved from these two facts (RC/Place/Inertia.lean:81)". I opened `RankCircuits/Place/Inertia.lean` at commit 25d68c0. It has `unram_iff_inertia` and `card_padInertia` with no `sorry`, which bears out the status. No doubt remains.
- I did not reopen the other OAI26lib files or the two manuscripts in this port. The package review read them (191 declaration names on the locator lines, each found in the file named), and no statement or locator changed here.
- No plain slip found in the filed text.


Pull request: #9112 (roadmap/restriction-spaces-of-stations-part-iii at ada686a)
