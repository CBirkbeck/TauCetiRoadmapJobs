# Review of EulerSystemsAndKolyvaginSystems (pull request #4800 at 7de5ab8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `651443e`. The change repairs all four small corrections and the format note of the previous review: §8.1 now names its suppliers (IntegralIwasawaTheory §§0.2a–0.2b for the tower and its uniform layers, SelmerIwasawaCohomology §3.0 for the completed group algebra and its quotient ideals), lists them in its `*Needs:*` line, the Layer 8 dependencies and a new supplier contract, and requires a nonempty index type. Each sentence of the new contract was read in the supplier at this head and recomputed on small instances; all hold. Accepted, with no finding, no small correction and no format note; one licence point and one untested source remain for the human reviewers.

## Previous findings

The previous review (of `651443e`) had no finding (no R01). Its small corrections and format note, for the record:

- C01 — repaired: §8.1 now reads "the corresponding completed group algebra and quotient ideals use SelmerIwasawaCohomology §3.0 (coordinates and the augmentation regular sequence)".
- C02 — repaired: the `*Needs:*` line of §8.1 and the Layer 8 dependencies begin with "IntegralIwasawaTheory §§0.2a–0.2b; SelmerIwasawaCohomology §3.0"; a contract "From IntegralIwasawaTheory §§0.2a–0.2b" is added.
- C03 — repaired: "with a finite nonempty index type I for the `Z_p^d`-extension, where `d = Nat.card I`".
- C04 — repaired: the description now says the pull request "also updates the two downstream roadmaps", names §8.1 and §0.1, and that the dependencies and supplier contracts are updated.
- N01 — repaired: "`MvZpExtension p I K K∞`"; the index type no longer shares a letter with the involution, and the top field is `K∞`.

No repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.1: `Z_p^d`-extension is `MvZpExtension p I K K∞`, `I` finite nonempty, `d = Nat.card I` | `I = Fin 1`, `Fin 2`, empty, infinite | `Γ ≅ ℤ_p`; `ℤ_p²`; empty: `d = 0`, now excluded by "nonempty", matching `d ≥ 1`; infinite excluded by "finite" | true; argument order `(p, index, K, L)` matches the supplier's structure | none |
| Contract: uniform layers `K_n` have Galois groups `(ℤ/pⁿℤ)^d`, compatibly with restriction and coordinatewise reduction | `d=1,n=1`; `d=2,n=1`; `n=0`; `m=2,n=1,d=1` | orders `p`; `p²`; 1 with `K_0=K`; restriction `ℤ/p² → ℤ/p` is reduction, kernel of order `p = [K_2:K_1]` | true; supplier §0.2b states the identification, its compatibility and `[K_n:K]=p^(nd)` | none |
| Contract: every finite intermediate field lies in some `K_n` | `F` of degree `p^a`; `d=2`, subgroup `pℤ_p × ℤ_p` | quotient of order `p^a` is killed by `p^a`, so `p^aΓ ⊆ Gal(K∞/F)`, `F ⊆ K_a`; the index-`p` field lies in `K_1` (degree `p²`) and is no layer | true; supplier §0.2b states it with the bound `K_a` | none |
| §8.1: quotient ideals of `Λ → Λ_F` from SelmerIwasawaCohomology §3.0 | `d=1`, `F=K`; `d=1`, `F=K_1`, `O=𝔽_p`-reduction; `d=2`, `Γ′ = pℤ_p × ℤ_p` | `(γ−1)`, quotient `O`; `(X^p)`, quotient `𝔽_p[C_p]`; `(γ₁^p−1, γ₂−1)`, quotient `O[C_p]`, rank `p = [F:K]` | true; §3.0 covers every closed `Γ′ ≅ ℤ_p^{r′}`, and `O` (complete DVR finite over `ℤ_p`) meets its hypothesis on `R` | none |
| Contract: "The admissibility condition of §8.1 is additional and remains here" | cyclotomic `ℤ_p`-extension of `ℚ`; anticyclotomic `ℤ_3`-extension of `ℚ(√−7)` | both are `MvZpExtension` with `I = Fin 1`; the first admissible, the second not (5 inert in `K`, splits completely): the structure does not decide admissibility | true; supplier §0.2b says the no-split-prime hypothesis is not part of the structure | none |

The rows for the untouched statements stand as in the previous review, of `651443e`.

- Source locators checked against the text: 0. The diff adds no locator and alters no statement that a sampled target cites; the fifteen seeded targets lie outside the changed passages.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §0.2a and §0.2b at this head (structure with `galEquiv : Gal(L/K) ≃ₜ* Multiplicative (ι → ℤ_[p])`; layer Galois groups with restriction; degree `p^(nd)` for a finite index type; finite intermediate fields inside a uniform layer; empty index type equivalent to a trivial extension); SelmerIwasawaCohomology §3.0 on `main` (coordinates, augmentation regular sequence for closed subgroups).
- Library declarations opened: none is cited by the change; `MvZpExtension` is a declaration of IntegralIwasawaTheory's `Suggested.lean` at this head (signature `(p : ℕ) [Fact p.Prime] (ι K L : Type*)`), not of the pinned Tau Ceti.
- Record: against the merge base no layer, section or item is removed, retitled or renumbered; one heading added (the new supplier contract); 0 Lean declarations changed.
- References: the three changed entries add links only. The Arizona Winter School archive page lists Rubin's "General Euler systems" with the file the README links; the Princeton page is "Euler Systems" by Karl Rubin (2000, Annals of Mathematics Studies).
- Dependency check: `depcheck: 37 roadmaps, 173 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Outside this folder the pull request changes only the two folders that are its own.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean` (unchanged): two warnings, both `declaration uses sorry` (102:8, 120:8). No headline statement is added, removed or restated.
- The pull request's title and description read against this head: no sentence contradicted; the change to this folder (§8.1, dependencies, supplier contract, nothing removed or renumbered) is stated.

Overlap check: read SelmerIwasawaCohomology (§3.0), HeegnerPointEulerSystems and ModularIwasawaMainConjecturesPartII (§0.1 at this head), with IntegralIwasawaTheory §§0.2a–0.2b; the `Z_p^d`-tower carrier and its layers are owned by IntegralIwasawaTheory §0.2b and cited here; the multivariable completed group algebra and its quotient ideals by SelmerIwasawaCohomology §3.0; admissibility (no finite prime splits completely) stays with §8.1 here. EulerSystemsCyclotomicMainConjecture was not reread: the change touches nothing it names. Nine other open pull requests change this roadmap and all merge cleanly with this one; no cited id is dropped by an open pull request, and this one drops none.

Source independence: changed passages only; 2 passages (the rewritten sentences of §8.1 and the new supplier contract) compared with 2 texts, IntegralIwasawaTheory §0.2b of this pull request and SelmerIwasawaCohomology §3.0, no sentence shared; neither has a counterpart in a cited source. Largest share of locators: Rubin, Euler Systems, not legally readable here. Arrangement not compared (no layer added, removed or reordered).

Research link: The roadmap formalises the Euler-system and Kolyvagin-system bounds on Selmer groups of Rubin (2000), Mazur–Rubin (2004, 2016) and Howard (2004), with the higher-rank theory of Burns–Sano and Burns–Sakamoto–Sano (2018); Layer 8 gives Rubin's Iwasawa divisibilities (Theorems II.3.2–II.3.8) over `Z_p^d`-towers. Rests on the README's layers and References.

## Not verifiable

- Rubin, Euler Systems, Definition II.1.1(ii), cited in the untouched clauses of the changed paragraph of §8.1: no copy on an author's or publisher's page could be read. The change alters no locator.
- The added link `https://doi.org/10.1090/memo/0799`: it redirects to the American Mathematical Society's page for Memoirs no. 0799, which refused the request; the page's content was not read.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, References: the Rubin "Euler Systems" links point to the Arizona Winter School note archive (which lists the draft under Rubin's name) and to W. Stein's page, the Mazur–Rubin link to C. Cornut's page; publisher records are now linked beside them.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators and the one §8.1 cites, could not be read legally; the changed passages were checked by computation and against the supplier sections only.
