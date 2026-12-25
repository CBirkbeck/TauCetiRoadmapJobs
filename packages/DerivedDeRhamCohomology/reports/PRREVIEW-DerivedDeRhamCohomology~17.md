# Review of DerivedDeRhamCohomology (pull request #7897 at 7146d9a)

**Verdict:** accepted

**Summary.** An incremental re-review of 7 changed lines since `0fcf12c`, all in the route and the needs line of §0.27, the section this pull request adds. The change repairs the one mathematical point of the previous review: the route of §0.27(c) now says why the facts of §0.23 on differentials over `F_p` apply to differentials over the perfect field `k`, and the needs line names the two Tau Ceti declarations that state them over such a base. The added sentence is true, both declarations exist at the pin with the generality used, and the description now describes this folder's change correctly. There is no finding; one small correction and two format notes, all carried and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: §0.23 is realised by the pinned Tau Ceti, and `Suggested.lean` still restates it with `sorry`

For a separate pull request. §0.27 identifies the p-basis of §0.23 with `TauCeti.IsPBasis`, while §0.23 (README lines 296–334) names only its own `DerivedDeRham.IsPBasis` and does not say the library proves it. The pinned Tau Ceti has `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.exists_isPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`) and `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `TauCeti.finiteDimensional_kaehlerDifferential_iff` (`TauCeti/RingTheory/Kaehler/PBasis.lean`), the last three over any base whose image lies in the `p`-th powers, so over `ZMod p`. `Suggested.lean` lines 51–80 still state `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` with `sorry`. A later revision would keep §0.23's statements, add an `*In Tau Ceti:*` line naming these declarations, and drop the `sorry` restatements the library proves.

## N01 — The roadmap's own lists do not record §0.27

The downstream consumers name PurityForFlatCohomology §1.2 as the user of §0.26 but not ResolutionInPositiveCharacteristicPartV §7.3 as the user of §0.27, and "From Tau Ceti" under the supplier contracts does not list the Tau Ceti declarations §0.27 uses. One line in each place would record them.

## N02 — Untouched text: the module docstring of `Suggested.lean` does not mention §0.27

The docstring (lines 10–15) lists by README section the statements the file makes on pinned carriers; the list omits §0.27. An addition leaves old lines as they are, so this is for a later revision.

## Previous findings

The previous report had no finding (R). Its other remarks:

- C01 (route of §0.27(c) applies §0.23 over `k`) — repaired: "(§0.23; `k`, being perfect, lies in the `p`-th powers of every field containing it, so differentials over `k` and over `F_p` agree)", and the needs line names both declarations.
- C02 (description on the supplier folders) — repaired: the description now reads "DerivedDeRhamCohomology §0.27 (four definitions and three theorems appended to its `Suggested.lean`) … no other line of those folders changes".
- C03 (§0.23 realised at the pin) — not repaired, untouched text: written again as C01.
- N01 — not repaired: written again as N01.
- N02 — not repaired, untouched text: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Added clause: perfect `k` lies in `K^p` for every field `K ⊇ k`, so `Ω_(K/k) = Ω_(K/F_p)` | `K = k(t)`, `k` perfect; negative control `k = 𝔽_p(s)`, `K = k(s^(1/p))` | `k = k^p ⊆ K^p`, `d(a^p) = 0`, so `K·dk = 0` and both are `K·dt`; control: `Ω_(K/k) = K·du`, also `Ω_(K/F_p) = K·du` but `{u}` p-basis while `K/k` inseparable: perfectness is what gives `trdeg` | True | None |
| `dim_κ Ω_(κ/k) = trdeg_k κ` through §0.23 and `TauCeti.IsPBasis.kaehlerBasis` | `κ = k`; `κ = k(t)`; `κ = k(s,t)` | `0 = 0`; `1 = 1`; `2 = 2`; the declaration takes any base `R` with image in `k^p` (hypothesis `hR`), so the base `k` is admitted | True | None |
| Last step of (c): differentials a basis of `Ω_(L/k)` ⇒ p-basis of `L`, by `TauCeti.isPBasis_iff_linearIndependent_and_span_D` | `R = k[t]_(t)`, `L = k(t)`, family `{t}`; `{t²}` at `p = 2` | `dt` basis ⇒ `{t}` p-basis; `d(t²) = 0` not a basis, and `{t²}` not a p-basis | True; the iff is stated at the pin with the same `hR` | None |
| Needs line of §0.27 against the route | each route step | §0.23, perfect-field formal smoothness, separating transcendence basis, conormal injectivity, dimension formula, regular ⇒ formally smooth, the two p-basis/differential declarations: each step has a named provider | Complete | None |

The rows for the untouched statements stand as in the previous review, of `0fcf12c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.27 | DerivedDeRhamCohomology §0.23 (this roadmap) | yes | yes: p-basis ⇔ differentials form a basis, over `F_p` | the passage over `k` is now stated and its declarations named |

§0.27 cites no other roadmap.

- Library declarations opened at the pin: `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`), both with the hypothesis that the base's image lies in the Frobenius range; 2 of 2 exist as cited.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eleven `sorry` warnings, nothing else; the file is unchanged since `0fcf12c`.
- Dependency check: `depcheck: 131 roadmaps, 623 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 53d7dd4294cb`. Signs of the needs lines: 0 problems. The worker's automatic checks all passed.
- Record: against the merge base, 0 headings removed, 1 added (§0.27); 120 insertions, 0 deletions; the 7 changed lines lie inside §0.27, the pull request's own section; no line that `main` has is altered. No file changes outside the pull request's three folders.
- The seeded sample (15 targets) lies outside the changed and affected passages; the README flags no locator as unverified.
- Pull request text: the title and the description's prose agree with this folder's change at this head (one new section at the end of Layer 0, seven declarations appended, nothing removed or renumbered).
- Consumer: ResolutionInPositiveCharacteristicPartV §7.3 cites §0.27(a)–(c) as before; the change alters no statement it uses.
- Filed text: none found.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII (main) and the open PrismaticCohomology and AInfCohomology; nothing shared with §0.27. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; the two changed passages (one clause of the route, two names on the needs line) cite no source and were compared with the 3 cached texts of this roadmap, none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 develop Bhatt's (2012) p-adic derived de Rham cohomology and its recovery of Fontaine's period rings (README summary, Bhatt12). The added §0.27 is the standard theory of rings with a p-basis, used by ResolutionInPositiveCharacteristicPartV §7.3 for regularity at blow-up points.

Scope: mainstream mathematics — §0.27 is stated in Berthelot–Messing (Grothendieck Festschrift I, Progr. Math. 86, Birkhäuser 1990), de Jong (Publ. Math. IHÉS 82, 1995), Tyc (Proc. AMS 103, 1988) and Kimura–Niitsuma (J. Math. Soc. Japan 32, 1980). Venues taken from the bibliographies of arXiv:1810.11853 and arXiv:2510.10582 and from the AMS index.

## Filed text

Filed text: none found.

## Not verifiable

- Berthelot–Messing 1990, de Jong 1995, Tyc 1988 and Kimura–Niitsuma 1980 were not opened in this round (the scope line is carried from the previous review); §0.27 cites none of them.

## Source issues

- none

## For the human reviewers

- none
