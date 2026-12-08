# Review of EulerSystemsAndKolyvaginSystems (pull request #4800 at 651443e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `77d86a9`. The change is one passage of §8.1, which hands the `Z_p^d`-tower carrier, its uniform layers and their cofinality to IntegralIwasawaTheory §§0.2a–0.2b (added by the same pull request); each handed-over statement was recomputed on small instances and read in the supplier's text at this head, and all hold. Accepted, with no finding; four small corrections (an unnamed supplier, the supplier missing from the `*Needs:*` line, the empty index type, the description) and one format note, none blocking. One licence point and one untested source are left for the human reviewers.

## C01 — "The multivariate Iwasawa algebra API" names no supplier; the one that provides it is SelmerIwasawaCohomology §3.0

In §8.1 (line 4348) the added sentence ends "the corresponding completed group algebra and quotient ideals are supplied by the multivariate Iwasawa algebra API". No roadmap, section or library module has that name, so an implementer cannot tell where the kernel of `Λ → Λ_F` comes from. The supplier exists: SelmerIwasawaCohomology §3.0 on `main` proves, for a closed `Γ′ ≅ ℤ_p^{r′}` in `Γ₀`, that the elements `γ_i^{p^{a_i}} − 1` form a regular sequence with quotient `R⟦Γ/Γ′⟧`; with `Γ′ = pⁿΓ` this is the quotient to the `n`-th uniform layer. This README's own contract "From SelmerIwasawaCohomology §3.0" and IntegralIwasawaTheory §2.7a at this head both point there.

Smallest change: replace "the multivariate Iwasawa algebra API" by "SelmerIwasawaCohomology §3.0 (coordinates and the augmentation regular sequence)".

## C02 — §8.1 now uses IntegralIwasawaTheory §§0.2a–0.2b, but its `*Needs:*` line, the Layer 8 dependencies and the supplier contracts do not list them

The `*Needs:*` line of §8.1 (line 4387) still reads "`PadicMeasuresIwasawaAlgebras Layer 1`; `TauCetiRoadmap.ClassFieldTheory Layer 12`"; the "This layer uses" paragraph of Layer 8 (line 5725) names no IntegralIwasawaTheory section, and the only contract for that roadmap is "From IntegralIwasawaTheory §12.6" (line 5793). A reader who plans the build from those three places does not learn that the tower carrier of the whole layer comes from §§0.2a–0.2b.

Smallest change: add "IntegralIwasawaTheory §§0.2a–0.2b; SelmerIwasawaCohomology §3.0" to the `*Needs:*` line of §8.1 and to the Layer 8 dependencies, and one contract paragraph saying what is assumed (the structure with its coordinate isomorphism, the uniform layers `K_n` with `Gal(K_n/K) ≅ (ℤ/pⁿ)^d` compatible with restriction, and that every finite intermediate field lies in some `K_n`).

## C03 — "A finite index type" admits the empty type, which is the trivial extension that the next paragraph excludes

The added sentence (line 4348) says "with a finite index type … where `d = Nat.card ι`". For the empty index type `Nat.card` is 0, the Galois group is trivial and `K∞ = K` (IntegralIwasawaTheory §0.2b at this head: an empty index type is equivalent to a trivial extension), while §8.1 requires `d ≥ 1` and says "the trivial extension is excluded". An implementer who writes the binder from this sentence alone gets `[Finite ι]` and a carrier wider than the definition.

Smallest change: "with a finite nonempty index type".

## C04 — The description says the downstream references are left for later; this head makes them

The description's sentence "The corresponding references in downstream roadmaps can be added separately" was written for an earlier head. At this head the pull request changes §8.1 of this roadmap (and §0.1 of ModularIwasawaMainConjecturesPartII) to cite IntegralIwasawaTheory §§0.2a–0.2b, and the title names IntegralIwasawaTheory only.

Text that would be right: "The downstream roadmaps are changed to cite the new sections: EulerSystemsAndKolyvaginSystems §8.1 now takes its `Z_p^d`-tower, uniform layers and cofinality from IntegralIwasawaTheory §§0.2a–0.2b, and ModularIwasawaMainConjecturesPartII §0.1 its tower from §§0.2a–0.2b and 2.7a. No section of either is removed or renumbered."

## N01 — The letters of `MvZpExtension p ι K L` collide with the paragraph's own

In the same paragraph (line 4348) `ι` is the index type in the added sentence and the involution of `Λ` at the end, and `L` is the field written `K∞` everywhere else in Layer 8. Writing "`MvZpExtension p I K K∞`, with `I` a finite nonempty index type" (or one clause identifying the letters) would remove both.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.1: `Z_p^d`-extension is `MvZpExtension p ι K L`, `ι` finite, `d = Nat.card ι` | `ι = Fin 1`, `Fin 2`, empty, infinite | `Γ ≅ ℤ_p` (rank-one structure via `[Unique ι]`); `ℤ_p²`; `d=0`, `Γ=1`, `K∞=K`; infinite excluded by "finite" (`Nat.card` junk 0) | true for `d ≥ 1`; empty type admitted | C03 |
| §8.1: uniform finite layers and their Galois groups from IntegralIwasawaTheory §0.2b | `d=1,n=1`; `d=2,n=1`; `n=0` | `[K_n:K]=p^{nd}`: `p`; `p²`; 1, `K_0=K`; `Gal(K_n/K) ≅ (ℤ/pⁿ)^d` of the same order | true; supplier states each | none |
| §8.1: uniform layers cofinal among finite intermediate fields | `F` of degree `p^a`; `d=2`, subgroup `pℤ_p × ℤ_p` | quotient of order `p^a` has exponent dividing `p^a`, so `p^aΓ ⊆ Gal(K∞/F)`, `F ⊆ K_a`; index-`p` field lies in `K_1` (degree `p²`), is not a layer | true; agrees with untouched `Λ = lim_F Λ_F` | none |
| §8.1: quotient ideals of `Λ → Λ_{K_n}` | `d=1,n=0`; `d=1,n=1` over `𝔽_p`; `d=2,n=1` | `(γ−1)`, quotient `O`; `(X^p)`, quotient `𝔽_p[C_p]`; `(γ₁^p−1, γ₂^p−1)`, quotient `O[C_p²]`, rank `p² = [K_1:K]` | true; provided by SelmerIwasawaCohomology §3.0, unnamed in the sentence | C01 |
| §8.1 admissibility (untouched clause of the changed sentence) against the new carrier | empty `ι`; `ι = Fin 1`, cyclotomic over `ℚ`, `p` odd | every prime splits completely in `K/K`: not admissible, consistent with the exclusion; Frobenius of `ℓ ≠ p` has infinite order in `ℤ_p`: admissible | consistent | none |
| Lean: `MvZpExtension` as cited | signature at this head, `TauCetiRoadmap/IntegralIwasawaTheory/Suggested.lean` | `(p : ℕ) [Fact p.Prime] (ι K L : Type*)`, fields `isGalois`, `galEquiv : Gal(L/K) ≃ₜ* Multiplicative (ι → ℤ_[p])`: argument order as written in §8.1 | matches | N01 |

- Source locators checked against the text: 0. The diff adds no locator; the seeded sample's fifteen targets lie outside the changed passage, and none of them cites a statement the change alters (the definition of §8.1 is mathematically the same).
- Cross-roadmap citations resolved at this head or on `main`: IntegralIwasawaTheory §0.2a (products of `ℤ_p`, closed subgroups) and §0.2b (structure, `layer`, layer Galois groups with restriction, degree `p^{nd}`, finite intermediate fields inside a uniform layer), both present in this pull request's own revision; SelmerIwasawaCohomology §3.0 on `main` (coordinates, augmentation regular sequence, involution).
- Library declarations opened: `MvZpExtension` is a declaration of IntegralIwasawaTheory's `Suggested.lean` at this head, not of the pinned Tau Ceti; no pinned declaration is cited by the change.
- Record: no layer, section or item removed, retitled or renumbered against the merge base; 0 headings and 0 Lean declarations changed. The API bullets of §8.1 keep their statements.
- Dependency check: `depcheck: 49 roadmaps, 190 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. IntegralIwasawaTheory and SelmerIwasawaCohomology are on `main`. Outside this folder the pull request changes only the two folders that are its own.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean` (unchanged): two warnings, both `declaration uses sorry` (102:8, 120:8). No headline statement is added, removed or restated by the change.
- Previous review (of this folder in another pull request, #4458): it had no finding. Its small correction concerned that pull request's description; its two format notes concern text (§8.41, and a label in §1.12 as that pull request rewrote it) that is not in this head. Nothing carries over.
- Nine other open pull requests change this roadmap; all merge cleanly with this one. No id this README cites is dropped by an open pull request, and this pull request drops none.

Overlap check: read SelmerIwasawaCohomology (§3.0), HeegnerPointEulerSystems and ModularIwasawaMainConjecturesPartII (§0.1 at this head), with IntegralIwasawaTheory §§0.2a–0.2b; the `Z_p^d`-tower carrier and its layers are owned by IntegralIwasawaTheory §0.2b and cited here; the multivariable completed group algebra by SelmerIwasawaCohomology §3.0; admissibility (no finite prime splits completely) stays with §8.1 here. EulerSystemsCyclotomicMainConjecture was not reread: the change touches nothing it names.

Source independence: changed passages only; 1 passage (three added sentences on library interfaces) compared with 1 source text, IntegralIwasawaTheory §0.2b of this pull request, no sentence shared; it has no counterpart in a cited source. Largest share of locators: Rubin, Euler Systems, not legally readable here. Arrangement not compared (no layer added, removed or reordered).

Research link: The roadmap formalises the Euler-system and Kolyvagin-system bounds on Selmer groups of Rubin (2000), Mazur–Rubin (2004, 2016) and Howard (2004), with the higher-rank theory of Burns–Sano and Burns–Sakamoto–Sano (2018); Layer 8 gives Rubin's Iwasawa divisibilities (Theorems II.3.2–II.3.8) over `Z_p^d`-towers. Rests on the README's layers and References.

## Not verifiable

- Rubin, Euler Systems, Definition II.1.1(ii) and Remark II.1.2, cited in the untouched clauses of the changed paragraph: no legal copy could be read (the linked hosts are not the author's page or the publisher). The change alters neither locator.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, References (text already on `main`): the two Rubin "Euler Systems" links and the Mazur–Rubin "Kolyvagin systems" link point to copies on third parties' pages, not an author's page or the publisher.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators and the one §8.1 cites, could not be read legally; the changed passage was checked by computation and against the supplier sections only.
