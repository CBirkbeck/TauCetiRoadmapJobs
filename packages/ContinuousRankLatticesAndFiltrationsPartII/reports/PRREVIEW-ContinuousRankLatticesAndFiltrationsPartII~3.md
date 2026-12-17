# Review of ContinuousRankLatticesAndFiltrationsPartII (pull request #7002 at 2b663c1)

**Verdict:** accepted

**Summary.** Possibly out of scope: every headline is located only in AAC26, a machine-written, unrefereed Lean repository; KL97, the one refereed source, is a comparison for 6.2–6.3. Accepted with no finding: this is an incremental re-review of the one README line changed since `f9de014`, and of the title and description. The changed consumer entry is now true against LatticeSystemsWithRealScalingAndPlaces at its open head, and the description no longer claims that roadmap as a consumer. Two small corrections (two statements that the neighbouring roadmap also states and claims, and a supplier list in the description that names a roadmap the README does not use) and two format notes carried over, none blocking. Scope and the licence of AAC26 remain for the human reviewers.

## C01 — Squared Busemann limits (3.1) and the Hadamard property of 𝔉(L) (7.2(a)) are also stated, and claimed, by LatticeSystemsWithRealScalingAndPlaces

A reader of the two roadmaps finds each statement twice and cannot tell which to cite. Under Scope and ownership this README lists "squared Busemann limits of rays of any constant speed" (line 1201) and the cone theorem (line 1206) as owned here. LatticeSystemsWithRealScalingAndPlaces, now an open roadmap earlier in the merge order, states the same convergence, Lipschitz bound, scaling law, concavity and inequality (c) in its 12.1 (`TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/README.md`, line 990), obtains the Hadamard property of the L² filtrations from its 2.2 applied to the shift lattice of 2.4, and says in its boundary paragraph (line 1263) that both "are owned here, and this roadmap is the one to cite for them". The changed entry under Downstream consumers (line 1182) now records the double statement correctly, but the ownership list does not.

The smallest repair is one sentence where the ownership list names these two items, saying that LatticeSystemsWithRealScalingAndPlaces 12.1 and 2.2 with 2.4 state them as well and which roadmap a consumer cites. Alternatively 3.1 could cite that roadmap's 12.1 and keep only what it adds (the route through 1.1); the supply would run downward, so the merge order allows either.

## C02 — The description's "Depends on" and "Merge order" blocks list ArithmeticTensorPricesPartII as a supplier, which the README does not use

The `depends-on` block lists "#6991 ArithmeticTensorPricesPartII" among "suppliers still open; they merge first", and the `merge-order` block places that pull request and SpectralPointsOfPlacedTensors before this one. The README names ArithmeticTensorPricesPartII once, in Scope and ownership (line 1245), as a neighbour: "It shares only CATZeroSpaces as a supplier." No `*Needs:*` line, no supplier contract and no import cites it, and the description's own prose says that "everything else named in the README is a consumer or a related roadmap, not a prerequisite". As it stands the pull request waits for two roadmaps it does not use. The suppliers still open are ContinuousRankLatticesAndFiltrations and LengthSpacesAndPointedLimitsDictionary; both blocks are generated, so the repair is to regenerate them with those two alone.

The rest of the title and description agrees with this head: it says that the pull request adds the roadmap, its summary matches the README's overview, and the sentence on later work now reads as the README's Downstream consumers do.

## N01 — Eleven `*Needs:*` lines cite the base roadmap as "base k.n"

Carried over unchanged. 11 `*Needs:*` lines write "base 3.3, 4.4, …" (for example 7.2, line 773). The Conventions define the abbreviation, but a `*Needs:*` line is where a supplier is named; "ContinuousRankLatticesAndFiltrations 3.3, 4.4, …" there would let the lines be read alone.

## N02 — The KL97 page is that of the two lemmas, not of the whole of §2.4.2

Carried over unchanged. Lines 711 and 1329 give "§2.4.2, Lemma 2.4.2 and Lemma 2.4.4 (p. 132)"; §2.4.1 and the opening of §2.4.2 are on p. 131. Would read more exactly as "§§2.4.1–2.4.2 (pp. 131–132), Lemmas 2.4.2 and 2.4.4 (p. 132)".

## Previous findings

The previous report, of `f9de014`, had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: line 1182 now ends "It uses nothing here: it states the Hadamard property of its L² points (its 2.2, 2.4) and squared Busemann limits (its 12.1) itself."
- C02 — repaired: the description now reads "Later work on entropy profiles and heights of filtered binary forms rests on the cone of filtrations and the canonical filtration."
- N01 — not repaired: restated above as N01.
- N02 — not repaired: restated above as N02.

## Verified sound

| target | instances tried | values computed on each side | result |
|---|---|---|---|
| 3.1 squared Busemann limits, against LatticeSystemsWithRealScalingAndPlaces 12.1, which the changed entry cites | ℝ, γ(t) = ct; c = 2; c = 0; inequality (c) at n | f_t(n) = (c²t² − (ct − n)²)/(2t) = cn − n²/(2t) → cn in both; c = 2 gives 2n; c = 0 gives −n²/(2t) → 0; (n − c)² = n² + c² − 2cn | the two statements agree; the entry is true |
| 7.2(a), against that roadmap's 2.2 for the shift lattice of 2.4 | K², x = 1_(ℓ₁), y = 1_(ℓ₂) | here m = (1/2)·(x ∗ y) with d(x, m)² = 1/4 = d(x, y)²/4; there M_(1/2) = const_(1/2) with (1/2)(1/2)² + (1/2)(1/2)² = 1/4 | same midpoint and distance; the entry is true |
| the consumer entry, line 1182 | that roadmap's `*Needs:*` lines, boundary paragraph and Lean header | no `*Needs:*` line there cites this roadmap; line 1263 there: nothing depends on it; its Lean file declares `exists_tendsto_sqBusemann` in its own namespace | "uses nothing here" holds |

The rows of the previous review for the statements the change does not touch stand as in that review, of `f9de014`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | LatticeSystemsWithRealScalingAndPlaces 2.2 | open head, earlier in the merge order | yes | (a): the L² points of a shift lattice are a complete CAT(0) metric space |
| Downstream consumers | LatticeSystemsWithRealScalingAndPlaces 2.4 | open head | yes | the L² filtrations of a continuous rank lattice are the L² points of a shift lattice, with the base's distance |
| Downstream consumers | LatticeSystemsWithRealScalingAndPlaces 12.1 | open head | yes | squared Busemann limits of rays of speed c ≥ 0 in a pseudometric space, (a)–(d) |

Overlap check: read LatticeSystemsWithRealScalingAndPlaces (open), ContinuousRankLatticesAndFiltrations (open), CATZeroSpaces (main and its open revision), RealisationOfMatrixRankFunctionals and ArithmeticTensorPricesPartII; shared: squared Busemann limits and the Hadamard property of 𝔉(L), which LatticeSystemsWithRealScalingAndPlaces states and claims (C01); nothing else shared. No open pull request changes this folder, drops an id it cites, or adds an id it adds.

Dependency check output: `depcheck: 38 roadmaps, 127 edges, 0 problem(s)`.

Source independence: changed passages only: 1 passage (the consumer entry of line 1182) compared with 2 sources and with the cited roadmap's boundary paragraph, none shared: it restates no source; largest share AAC26, 30 of 32 section locators, as in the previous review; the arrangement was not compared again, since the change adds, removes and reorders no layer.

Research link: 6.2–6.3 extend Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4, the ultralimit lemmas behind their quasi-isometric rigidity theorems; 10.3 is a continuous Harder–Narasimhan filtration, compared in its Checks with Tau Ceti's Harder–Narasimhan series; 7.2 identifies 𝔉(L) for subspaces of Kⁿ with weighted flags. Rests on the README and KL97.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (CAT(0) geometry, modular lattices), but the published-mathematics test fails: the cone theorem (7.2), opposite filtrations (9.1–9.2), the canonical filtration (10.3) and the notions continuous rank lattice, L² filtration and box sum are located only in AAC26, a machine-written GitHub Lean repository, unrefereed by its own reference entry. KL97, Publ. Math. IHÉS 86 (1997), verified from the Numdam file's running heads, is a comparison for 6.2–6.3 only. The README cites no other source.

- Source locators checked in this round: 0; the change touches no locator, and the seeded sample falls outside the changed line.
- Cross-roadmap citations resolved: 3, at the open head of LatticeSystemsWithRealScalingAndPlaces (README lines 196, 237, 990, 1263).
- Library declarations opened: 0 new; the change touches no Lean statement.
- The folder's change since `f9de014` is one README line; nothing outside the folder changed, and the pull request changes no file outside the folder.
- The automatic checks all passed; the dependency check shows no problem.
- `Suggested.lean` elaborates at the pins: 19 `sorry` warnings and no other message; no `set_option`.
- Title and description read against the head: one generated block wrong (C02), the prose agrees.

## Not verifiable

- The description's count of earlier review and red-team rounds is a statement about the process and was not checked.

Automatic checks set aside as false positives: the citation resolver lists `IsConeStructure.basedPairing_smul_smul`, `IsConeStructure.basedPairing_add_le`, `IsConeStructure.boxSum_isometry_of_opposite` and `IsConeStructure.exists_isFlatSet_of_compatible` as found nowhere, but all four are declared in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` inside the roadmap's namespace.

## Source issues

- none

## For the human reviewers

- Scope: every section's locator is AAC26, a machine-written, unrefereed Lean repository (README, References); KL97 is cited only as a comparison for 6.2–6.3. No refereed source is cited for 7.2, 9.1–9.2 or 10.3.
- Licence: AAC26 is a public GitHub repository at commit 91ea0fd, recorded in the manifest as an author page; its licence is yours to read. `IsConeStructure` states the three axioms of the source's class in SS/CAT0Geometry/RadialMetricAction.lean under other names.
- Double statement: LatticeSystemsWithRealScalingAndPlaces, now an open pull request earlier in the merge order, states this roadmap's 7.2(a) (its 2.2 via 2.4) and 3.1 (its 12.1) and claims both (its README, line 1263); which roadmap owns them is yours to settle (C01).
