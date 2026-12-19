# Review of ArithmeticGaloisDuality (pull request #7247 at 9bb12c3)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 101 changed lines since `c41578b`. The three added sections (§R02.3.1a, §R02.4.4a, §R02.4.5c), their citations, the two changed scope sentences and the pull request's text were checked; `Suggested.lean` is unchanged and elaborates. Two findings, both a missing hypothesis shown by an explicit instance: the first conclusion of Neumann's theorem in §R02.4.4a fails when `𝓜/𝓛` ramifies outside `S`, and the family of decomposition groups of §R02.3.1a is not continuous at the point `∗` when `T` is infinite. §R02.4.5c is sound. One small correction and three format notes, none blocking; the text of Neukirch–Schmidt–Wingberg could not be read, which is left to the human reviewers.

## R01 (P2) — In §R02.4.4a, `H²(Gal(𝓜/𝓛), ℤ/p) = 0` is asserted with no condition on the ramification of `𝓜/𝓛`, and it fails when `𝓜/𝓛` ramifies outside `S`

The statement reads (lines 3642–3645): "If `𝓜` is `p`-`S`-closed and `𝓛` is `p`-`S_p`-closed, then `H²(Gal(𝓜/𝓛), ℤ/p) = 0`, so `cd_p Gal(𝓜/𝓛) ≤ 1` when `𝓜/𝓛` is a pro-`p` extension; if moreover `𝓜 ⊆ 𝓛_S` …". An implementer would try to prove the first clause for every Galois `𝓜/𝓛`, and a consumer could apply it to a pro-`p` extension that ramifies outside `S`.

Take `p = 3`, `S = {3, ∞}`, `𝓛 = ℚ_S(3)`, which is `3`-`S_3`-closed. Let `𝓜` be the compositum of the finite Galois `3`-extensions of `ℚ` that are unramified outside `{3, 7}` and have ramification index dividing `3` at `7`. The condition at `7` is stable under composita, because inertia at `7` in a pro-`3` group is tame, hence procyclic, and a cyclic subgroup of a product of groups of exponent `3` has order at most `3`. So `𝓜/ℚ` is Galois, contains `𝓛`, and `𝓜/𝓛` is pro-`3`. `𝓜` is `3`-`S`-closed: for a `ℤ/3`-extension `𝓜′/𝓜` unramified outside `S`, the Galois closure of `𝓜′` over `ℚ` is pro-`3`, unramified outside `{3, 7}`, and has the same ramification index at `7` as `𝓜`, so it lies in `𝓜`. But `𝓜` contains the cubic subfield of `ℚ(μ_7)`, totally ramified at `7`, while `𝓛/ℚ` is unramified at `7`; so `Gal(𝓜/𝓛)` contains an inertia group of order `3`. A pro-`3` group with an element of order `3` has `cd_3 = ∞`, and a pro-`p` group `G` has `cd G ≤ 1` exactly when `H²(G, ℤ/p) = 0`. Hence `H²(Gal(𝓜/𝓛), ℤ/3) ≠ 0`, with both hypotheses of the first clause satisfied. The section's own proof sketch shows where the condition enters: `H¹(Gal(𝓜/𝓛), 𝒪_{𝓜,S}^×)` is not controlled by `S`-class groups alone once a prime outside `S` ramifies; each such prime contributes its ramification index.

The smallest change: make `𝓜 ⊆ 𝓛_S` a hypothesis of the whole statement (both corollaries satisfy it: `k_S(p) ⊆ (k_T(p))_S` and `k_S ⊆ (k_S(c))_S`), or give the first case the exact extra hypothesis of [NSW, Thm. 10.4.2 (i)]; and add the instance above as a Check that the condition is needed. The text of the book could not be opened for this review (see Not verifiable), so which of the two the source has is the author's to confirm.

## R02 (P2) — In §R02.3.1a, the decomposition groups with the trivial group at `∗` are not a continuous family when `T` is infinite

Lines 1656–1658 say: "The decomposition groups `D_{s(𝔓)}(𝓜/𝓛)` and the inertia groups `I_{s(𝔓)}(𝓜/𝓛)`, `𝔓 ∈ T(𝓛)`, with the trivial group at `∗`, are continuous families of subgroups of `Gal(𝓜/𝓛)`", and the proof sketch (lines 1668–1669) justifies it by "a condition at a finite level". For the decomposition groups this is false at `∗`, so the free product "of the decomposition groups over `T`" is defined on a family that ProfiniteCohomology §14.1 does not accept as a bundle.

By ProfiniteCohomology §14.1 a family is continuous when `{x : G_x ⊆ U}` is open for every open subgroup `U`. Take `K = 𝓛 = ℚ`, `𝓜 = ℚ(i)`, `T` all finite primes, so that `T(ℚ) = T ∪ {∗}` (the section's second Check), and `U = 1`. Then `D_p ⊆ U` exactly for `p ≡ 1 mod 4`, so the set is `{p ≡ 1 mod 4} ∪ {∗}`. Every neighbourhood of `∗` in the one-point compactification is cofinite, and there are infinitely many `p ≡ 3 mod 4`; the set is not open. In general, continuity at `∗` holds exactly when every finite subextension of `𝓜/𝓛` is, at some finite level `L`, completely split at all but finitely many primes of `T(L)`. For the inertia groups the claim is true: a finite subextension is defined over some finite `L` and ramifies at finitely many primes of `L`. At a genuine prime `𝔓` both families are continuous, by the finite-level argument of the sketch, and for finite `T` there is no `∗`.

The smallest change: assert continuity for the inertia groups, and for the decomposition groups when `T` is finite; for infinite `T` make continuity at `∗` part of the definition of "`Gal(𝓜/𝓛)` is the free product of the decomposition groups over `T`" (with the criterion above), and correct the last sentence of the sketch accordingly. A Check with `ℚ(i)/ℚ` would record it. StableSetsOfPrimes §4.1 uses decomposition groups over a finite set `R` and inertia groups over `T ∖ S`, so its use is unaffected.

## C01 — "the images in `Gal(𝓜/𝓛)`" of the decomposition groups of ArithmeticGaloisRepresentations §2.1 does not say which subgroup is meant when `𝓛 ≠ K`

Lines 1661–1663 define the decomposition and inertia groups at primes of `𝓜` as "the images in `Gal(𝓜/𝓛)` of ArithmeticGaloisRepresentations §2.1's `GaloisRep.decompositionGroup` and `GaloisRep.inertiaGroup`". Those are subgroups of the absolute Galois group of the number field `K`, which has no map to `Gal(𝓜/𝓛)` unless `𝓛 = K`. What is meant is the image, under restriction `Gal(K^s/𝓛) → Gal(𝓜/𝓛)`, of the intersection of `D_Q` (resp. `I_Q`) with `Gal(K^s/𝓛)`, for `Q` above the given prime of `𝓜`. Saying so fixes the object.

## N01 — The new sections are not named under `## Downstream consumers`, although StableSetsOfPrimes §§3.2, 4.1–4.3 cite §§R02.3.1a, R02.4.4a and R02.4.5c; one line there would let a reader find the consumer.

## N02 — Untouched text: `README.md`, §D7.6a source list (line 6325) cites Milne's Theorem 4.10 (a) at p. 56; the theorem opens on printed p. 56 and part (a) is on p. 57. "pp. 56–57" would be exact.

## N03 — Untouched text: `README.md`, Layer D7 and its echoes (lines 4718, 4741, 7782, 8025) name `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` without their namespace; at the pin they are `TauCeti.CompactCoefficients.Tower.*`.

## Previous findings

The previous review read this folder in another pull request and had no finding. Its small correction concerned that pull request's description and does not apply here. Its two format notes lie in text this change does not touch and are not repaired: "Theorem 4.10 (a), p. 56" still stands (N02 above), and the three tower names still lack their namespace (N03 above).

<details><summary>What was checked</summary>

The automatic checks all passed at this head; their one note is about the form of the import header and is not a remark. The elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean` gives 12 `sorry` warnings and no other message; the file is unchanged against the merge base. The check that every supplier this roadmap names is on main or earlier in the merge order, with no cycle, reports 50 roadmaps, 182 edges and no problem, so the three added sections introduce no upward or cyclic supply; the check of the sections' needs reports no finding. No layer or item of the README at the merge base is removed or retitled; three headings are added. The pull request changes nothing outside its three roadmap folders. The title and description were read against the head: what they say of this folder (three sections, their sources, that §R02.4.5a (2) is the all-places case of §R02.4.5c) agrees with it. The seeded sample of targets lies wholly in untouched text and was not re-read.

</details>

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| §R02.4.4a, first clause: `H²(Gal(𝓜/𝓛), ℤ/p) = 0` | `p = 3`, `S = {3, ∞}`, `𝓛 = ℚ_S(3)`, `𝓜` = max pro-3 ext. unramified outside `{3,7}`, `e_7 ∣ 3` | hypotheses hold: `𝓛` 3-`S_3`-closed, `𝓜` 3-`S`-closed | inertia of order 3 at 7 in `Gal(𝓜/𝓛)`; `cd_3 = ∞`; `H² ≠ 0` | false: R01 |
| §R02.4.4a, with `𝓜 ⊆ 𝓛_S`: Cor. 10.4.4 | `𝓛 = k_T(p)`, `𝓜 = k_S(p)`, `S ⊇ T ⊇ S_p` | `k_T(p)` is `p`-`T`-closed, so `p`-`S_p`-closed; `k_S(p)` `p`-`S`-closed, inside `𝓛_S` | statement gives `cd_p ≤ 1` | consistent; source not read |
| §R02.4.4a, Cor. 10.4.8 | `N = Gal(k_S/k_S(c))`, trivial module `M` | `H¹(N, ℤ/p) = 0` (`c` closed under extensions by `ℤ/p`); `Hⁱ(N, ℤ/p) = 0`, `i ≥ 2`, from the theorem | `Hⁱ(N, M)(p) = 0` for `M = ℤ, ℚ, ℤ/ℓ, ℤ/p`; Hochschild–Serre gives the isomorphism | follows from the repaired theorem |
| §R02.4.4a, Check 1 | `𝓛 = ℚ`, `𝓜 = ℚ_{{2}}(2) ∋ i` | complex conjugation has order 2 in the pro-2 group `Gal(𝓜/ℚ)` | `cd₂ = ∞`, `Hⁱ ≠ 0` for all `i` | true |
| §R02.3.1a: decomposition family continuous | `K = 𝓛 = ℚ`, `𝓜 = ℚ(i)`, `T` all finite primes, `U = 1` | `{x : D_x ⊆ U} = {p ≡ 1 mod 4} ∪ {∗}` | neighbourhoods of `∗` are cofinite; infinitely many `p ≡ 3 mod 4` | false at `∗`: R02 |
| §R02.3.1a: inertia family continuous | finite `𝓛′ = 𝓛L′`, `L′/L` ramified at finite `F ⊆ T(L)` | `I_{s(𝔓)} ⊆ U` for all `𝔓` with `𝔓∣_L ∉ F` | that set is a neighbourhood of `∗` | true |
| §R02.3.1a: continuous section of `T(𝓜) → T(𝓛)` | fibre over a place `v`: `G/D → G/(D·H)`, `G = Gal(𝓜/K)`, `H = Gal(𝓜/𝓛)` | ProfiniteCohomology §0.3 gives a section on each clopen fibre | with `s(∗) = ∗`, preimage of a basic neighbourhood of `∗` omits finitely many fibres | true |
| §R02.3.1a, Check 1 | `K = ℚ`, `T = {p}`, `𝓛 = ℚ(μ_{ℓ^∞})`, `ℓ ≠ p` | closure of `p^ℤ` in `ℤ_ℓ^× ≅ finite × ℤ_ℓ` is an infinite closed subgroup, hence open | number of primes above `p` = its index, finite | true |
| §R02.4.5c exact sequence | `K = ℚ`, `S` all places, `A = ℤ/8`, `A^D = μ_8`, `T = {2}` | `Ш¹(ℚ, μ_8) = 0`; classes of `ℚ^×/8` that are 8th powers at all `v ≠ 2`: `{1, 16}`, order 2 | `coker(H¹(ℚ, ℤ/8) → H¹(ℚ₂, ℤ/8))` has order 2 (the unramified character of order 8 is not global) | 2 = 2, agrees |
| §R02.4.5c, derivation from §§R02.4.2–R02.4.3 | general `S`, finite `T` | image of `H¹(G_S, A^D)` in `P¹` meets `∏_T` in the annihilator of the image of `H¹(G_S, A)` | kernel of localisation at `T` on classes vanishing on `S ∖ T` is `Ш¹_S(K, A^D)` | exact; `T = ∅` gives `0` cokernel |
| §R02.4.5c against §R02.4.5a (2) | `S` all places | `Ш¹(K, all ∖ T; A^D)/Ш¹(K, A^D)` | §R02.4.5a's `Ш¹_T(K, A^D)/Ш¹(K, A^D)` for its finite set `T` | same group |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R02.3.1a | ArithmeticGaloisRepresentations §2.1 | yes, on `main` | yes, for `G_K` and primes of `K̄`; the passage to `Gal(𝓜/𝓛)` is C01 | `GaloisRep.decompositionGroup`, `GaloisRep.inertiaGroup` |
| §R02.3.1a | ProfiniteCohomology §0.3 | yes, on `main` | yes: sections of `G/K → G/H`, applied fibre by fibre | |
| §R02.3.1a | ProfiniteCohomology §14.1 | yes, at this head (added by this pull request) | yes: continuous families, bundles, free pro-`c` product | its definition is the one R02 tests against |
| §R02.4.4a | ClassFieldTheory Layer 5 | yes, on `main` | yes: local invariant, restriction multiplies it by the degree | |
| §R02.4.4a | ClassFieldTheory Layer 11 | yes, on `main` | yes: global class formation | |
| §R02.4.4a | ClassFieldTheory §13.1 | yes, on `main` | yes: the principal ideal theorem is a target of that section | |
| §R02.4.4a | ProfiniteCohomology Layers 9 and 11 | yes, on `main` | yes: Hilbert 90 and Kummer theory; `cd_p`, `scd_p` | |

- Source locators checked against the text: 0 of 8 (all in Neukirch–Schmidt–Wingberg, not readable; see Not verifiable).
- Library declarations opened: none needed by the change; the pinned Mathlib and Tau Ceti have no free product over a profinite space, no `p`-closed fields and no localization defect (searched by object).
- Cross-roadmap citations resolved: 7 (table above); in-roadmap citations §§R02.2.1, R02.3.1, R02.3.3, R02.4.2, R02.4.3, R02.4.4, R02.4.5a resolved to headings of this README.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; three headings added, none removed.
- Dependency check: `depcheck: 50 roadmaps, 182 edges, 0 problem(s)`; section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings, no other message; unchanged file, no signature compared again.
- Changes outside the folder: only the pull request's own folders ProfiniteCohomology and StableSetsOfPrimes.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, NoncommutativeAndEquivariantIwasawa; nothing shared. No roadmap on `main` and no open pull request other than this one states Neumann's theorem, the spaces of primes or the localization defect (searched by object and by the NSW numbers); the other open pull request that changes this folder merges with this head without conflict in it.

Source independence: changed passages only; 0 passages compared with the source, because the one source of the changed passages (Neukirch–Schmidt–Wingberg) could not be read; all 8 new locators are to it. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: the three sections are the tools of Neukirch–Schmidt–Wingberg (2008), Chapters IX–X, behind Riemann's existence theorem and `cd_p G_S = 2`, which Ivanov (2016) extends to stable sets of primes; rests on the README's sections and on StableSetsOfPrimes §§3.2, 4.1–4.3 in this pull request.

Scope: mainstream mathematics — the three added sections state results of Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, Springer Grundlehren 323, 2nd ed. 2008 (publisher and series read on the book's page kept by one of its authors); none is the pull request author's own, and no manuscript of the author is cited.

## Not verifiable

- Neukirch–Schmidt–Wingberg, Defs. 10.1.8, 10.1.9 and 10.4.1, Thm. 10.4.2, Cors. 10.4.4 and 10.4.8, Lemmas 10.4.6 and 9.2.2: the publisher's copy is paywalled, and the request for the electronic edition on the author's page returned that page and not the book. The statements were checked as mathematics only; in particular the exact hypotheses of the two cases of Thm. 10.4.2 were not read.

## Source issues

- none

## For the human reviewers

- Not tested: every locator the change adds is to Neukirch–Schmidt–Wingberg, whose text could not be read; wording and locators of §§R02.3.1a, R02.4.4a and R02.4.5c (`README.md` lines 1647–1677, 3636–3671, 3945–3969) were not compared with the book.
