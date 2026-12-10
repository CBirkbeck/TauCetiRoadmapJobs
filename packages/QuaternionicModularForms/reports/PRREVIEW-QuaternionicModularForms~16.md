# Review of QuaternionicModularForms (pull request #5144 at 4f8d072)

**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `15d8cfd`, together with a first reading of the pull request's title and description against this head. The two small corrections the change addresses are repaired: the opening summary now states what §§2.8, 2.9 and 3.5 build, and the irreducibility of `W` in §3.5 is now derived from a Tau Ceti theorem that exists at the pin and says what is used. The description agrees with the head. Accepted with no finding, one small correction and one format note, both carried over in untouched text and neither blocking; two licence questions remain for the human reviewers.

## C01 — Untouched text: README §1.3 (line 660) and References (line 1967) place Buzzard's weight dictionary in §8; it is in §9

A reader who opens §8 of *Eigenvarieties* for `k=n+2`, `w=v+n+1` does not find it. In the author's copy §8 ends on p. 66 and §9 ("Classical automorphic forms") begins on p. 67; the sentence setting `k=n+2` and `w=v+n+1` is on p. 70, in §9 (buzzard-eigen lines 2374 and 2510–2511). The page is right, the section is not. Write "§9, p. 70" in both places. The pull request did not write this text; it can go in a separate change.

## N01 — "For `D` not split" in the Splittings item of §2.8 (line 1217) restricts nothing

§2.8 assumes throughout that `D` is a division algebra, so the clause reads as a case distinction that is not there. "For `x∈G⁺` (so `det x_τ>0` on `Σ_s`)" says what is meant.

## Previous findings

The previous report (of `15d8cfd`, accepted) had no finding; its small corrections and format note are accounted for here.

- C01 (summary omits §§2.8, 2.9, 3.5) — repaired: lines 25–30, "For a quaternion division algebra `D` over a totally real field the roadmap also builds the finite-dimensional spaces of forms holomorphic … (§2.8) … (§2.9) … (§3.5)".
- C02 (irreducibility of `W` for `#Σ_r≥2` had no input) — repaired: lines 1503–1507 cite `TauCeti.SU2.isIrreducible_symPower` per factor and `Representation.isIrreducible_externalTensor` "applied by induction on `#Σ_r`"; contract entry and Needs line added.
- C03 (Buzzard §8 for §9) — not repaired: lines 660 and 1967 still read "§8, p. 70". Written again as C01.
- N01 ("For `D` not split") — not repaired: line 1217 unchanged. Written again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §3.5 irreducibility of `W` (changed) | `#Σ_r=0,1,2`; pinned theorem | `#Σ_r=0`: `W=ℂ`, irreducible; `1`: `Sym^n`, SU(2) theorem; `2`: `Sym^{n₁}⊠Sym^{n₂}`, theorem needs `IsAlgClosed k`, first factor finite-dimensional: both hold over `ℂ` | Pass |
| §3.5 uniqueness of `⟨,⟩_W` up to positive scalar | `W` irreducible under compact group | two invariant positive forms differ by an intertwiner, scalar by Schur; positivity gives `c>0`; `det^{v_τ}` trivial on norm-one groups | Pass |
| Contract entry for `isIrreducible_externalTensor` (added) | declaration at pin | `[Field k] [Monoid G] [Monoid H] [IsAlgClosed k] [FiniteDimensional k V]`, `ρ`, `σ` irreducible ⟹ `ρ.externalTensor σ` irreducible; file `TauCeti/RepresentationTheory/Tensor/External.lean` | Pass |
| Summary paragraph (added) against §§2.8, 2.9, 3.5 | each clause | finite dimension: §2.8 Finiteness (division algebra); definite identification and lowering operators: §2.9; pairings, adjoints, eigenbases at good places: §3.5 | Pass |
| §2.9 `Φ_φ`, §3.5 adjoint and good-place displays (form changed only) | text before and after | formulas identical character for character; now indented code blocks inside their list items | Pass |
| Description: "twelve sections to six roadmaps", "README files only (6)" | table rows; diffstat against base | `1+3+2+3+2+1=12`; 6 files, all `README.md` | Pass |
| Description: three amended sentences in this README | diff against merge base | 4 removed lines: Scope, Generality, Convention 3 as described; the fourth (reading guide) only gains text at its end | Pass |
| Description: skipped ids 2.7, 3.4; sections at ends of layers | headings at head | Layer 2 ends 2.6, 2.8, 2.9; Layer 3 ends 3.3, 3.5 | Pass |
| Description: conflicts with other open pull requests | overlap facts | conflicts lie in AutomorphicGaloisRepresentationsPartII and QuaternionArithmetic only, as the description says; none in this folder | Pass |

The rows for the untouched statements stand as in the previous review, of `15d8cfd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.5 | AdelicAlgebraicGroups §5.3 | yes (`### 5.3 Definite quaternion groups`, on main) | yes | finite stabilisers modulo centre, class sets |
| §3.5 | ArithmeticLocallySymmetricSpaces ALS.3.1 | yes (on main) | yes | Hecke ring acting on invariants; translation then trace |

- Source locators checked against the text: 0 new (the changed passages carry none); the §9 placement of C01 stands as read in the previous round.
- Library declarations opened at the pin: `Representation.isIrreducible_externalTensor` (`TauCeti/RepresentationTheory/Tensor/External.lean`), with its variable block.
- Cross-roadmap citations resolved on main: 2 (table above).
- Automatic checks at this head: all passed (the eight TeX hits of the previous round are gone with the indented code blocks). `lake env lean` on `TauCetiRoadmap/QuaternionicModularForms/Suggested.lean`: exit 0, no output; the file is unchanged and declares nothing, so there is no signature to `#check` and nothing to probe for padding.
- Dependency check: `depcheck: 33 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The diff outside the six folders of this pull request is empty.
- Module docstring of `Suggested.lean`: the new summary paragraph introduces §§2.8–3.5 as what the roadmap "also builds", not among its end theorems, so the docstring's list of headlines is still complete.

Overlap check: read AutomorphicGaloisRepresentations, CompactOperators, GL2AutomorphicRepresentationsAndTransfer; nothing shared by the changed passages (the owners recorded in the previous review are unchanged).

Source independence: changed passages only; 3 added passages (summary paragraph, contract entry, §3.5 irreducibility sentence) cite no source and were read against the 2 sources in the cache, none shared; largest share williams, about 15 of about 40 locators, unchanged; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 3–5 are the overconvergent quaternionic forms and Fredholm theory of Buzzard, *Eigenvarieties* (2007), Loeffler (arXiv:0901.2279) and Liu–Wan–Xiao (arXiv:1412.2584), used for eigenvarieties over totally real fields; §§2.8–3.5 add holomorphic forms on Shimura curves and their higher-dimensional analogues, whose Jacquet–Langlands comparison is left to consumers. Rests on the README's References and Downstream consumers.

## Not verifiable

- Harder (1987), §3, Gross (1999) and Loeffler, Proposition 3.8.1: cited by locator only, not in the sources cache; untouched by this change.
- The description's figures from the repository's cycle and topic scripts: not run by this review.
- The description's statements about the five other roadmaps of the pull request (their sources, ranges and conflicts) belong to their own reviews; only what concerns this folder was checked here.

## Source issues

- **Error** in williams at Theorem 1.3, p. 5: the source decomposes `GL₂(𝔸_K)` into `h` double cosets for `Ω₁(𝔫)`, one per ideal class; it should be indexed by `Kˣ\𝔸_{K,f}ˣ/det Ω₁(𝔫)`, of order `h·#((𝒪_K/𝔫)ˣ/image of 𝒪_Kˣ)`; affects a stated result.

## For the human reviewers

- **Licence.** The description names liubaiying101/extended-riemann-hypothesis-totally-real-CM (its pull request 12) as the survey behind the new sections. `Suggested.lean` is unchanged and declares nothing, and the README quotes no code from it. Its licence was not read.
- **Licence.** The README's "Existing Lean work" section (unchanged) links WilliamCoram/PhD at `eefb3d9`. Its licence was not read.
