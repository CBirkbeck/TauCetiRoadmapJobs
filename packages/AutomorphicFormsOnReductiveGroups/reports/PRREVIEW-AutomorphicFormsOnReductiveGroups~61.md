# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `b25317f`. The change replaces the citations of the supplier gap on reductive enveloping centres by LieHighestWeight §9.2, gives §4.1's *Needs:* paragraph the section ReductiveGroups §5.1 with two locators in Milne, and names §AG2.0.9 in one consumer sentence; each citation was opened at this head, the Milne locators were read with their printed pages, and the central-character statements were recomputed on `gl₂`. Accepted with one small correction, not blocking: LieHighestWeight §9.4, on `main` since this branch was written, states the central characters and the orbit theorem that §2.2 and its contract still derive from §§9.2 and 7.1. No format note; nothing is left for a human to decide.

## C01 — §2.2 and its supplier contract derive the reductive central characters and orbit theorem that LieHighestWeight §9.4 states

A reader of §2.2 is sent to §9.2 and §7.1 and to a three-line derivation in the contract, while the supplier has a section whose subject is exactly this, and whose own list of consumers says that this roadmap's §2.2 uses it. §2.2 says (line 327) "Characters of `Z(U(𝔤))` are the `χ_λ`, `λ∈𝔥^*` … `χ_λ=χ_μ` exactly when `μ∈Wλ`"; its *Needs:* paragraph (line 329) cites "LieHighestWeight §9.2 … and §7.1's orbit theorem for central characters", and the contract paragraph (line 1613) derives the statement: "Under the first equivalence the Verma module of `𝔤` of highest weight `λ−ρ` … gives `χ_λ=χ_μ` exactly when `μ∈Wλ`."

LieHighestWeight §9.4 (*Reductive central characters and the ordinary orbit theorem*, in `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`) states all three facts with the same `ρ`-translated label: the centre acts on the reductive Verma module of highest weight `λ−ρ` by `χ_λ`; `χ_λ=χ_μ` if and only if `μ∈Wλ`; and every algebra character of the centre is some `χ_λ`. The last is the only one the derivation in the contract does not reach: §9.2 and §7.1's orbit theorem give equality of two `χ`'s, not that they exhaust the characters. The derivation itself is correct (the table below), so no stated result is affected.

The smallest change: in §2.2's *Needs:* paragraph add "LieHighestWeight §9.4 for the central characters `χ_λ`, their exhaustiveness and the orbit theorem", and in the contract paragraph replace the sentence beginning "Under the first equivalence" by one saying that §9.4 states these, keeping the description of what §9.2 supplies.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `7bbc75a`) had no finding; its two small corrections are accounted for here.

- C01 — repaired: the description no longer has the sentence "#4856 keeps the two gap citations of Layer 2's Dependencies …"; its text on this roadmap now names only the §9.2 and §4.1 changes, and the shared-folder paragraph gives the order against #3027.
- C02 — repaired: `Suggested.lean` states no theorem and its docstring says "the pinned Tau Ceti proves the headline of §2.1"; §2.1 keeps its statement and has the line "*In Tau Ceti:* `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`" (README line 295).

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.2 / contract: `χ_λ` is the central character of the Verma module of highest weight `λ−ρ`; `χ_λ=χ_μ` iff `μ∈Wλ` | `gl₂`, `λ=(c,a)`, `ρ(h)=1`; abelian `𝔤=ℂ` | Casimir `h²+2h+4fe` on highest weight `a−1`: `(a−1)²+2(a−1)=a²−1`, even in `a`; `I` acts by `c`. Abelian: `W=1`, `ρ=0`, `χ_λ=χ_μ` iff `λ=μ` | true; `(c,1)~(c,−1)`, not `(c′,1)` |
| Contract derivation: `w·(ν−ρ)=wν−ρ` with the dot action `w·ν=w(ν+ρ)−ρ` | `sl₂`, `ν=a`, `w=s` | `s·(a−1)=s(a)−1=−a−1`; untranslated labels `1,−1` give Casimir values `3` and `−1` | true; the `ρ`-shift is needed |
| Contract: `ev_ζ⊗χ′ = ev_ζ′⊗χ″` iff `ζ=ζ′` and `χ′=χ″` | evaluate on `a⊗1` and `1⊗c` | first gives `ev_ζ(a)=ev_ζ′(a)`, second `χ′(c)=χ″(c)` | true; central coordinate never moved |
| §2.2: every character of `Z(U(𝔤))` is a `χ_λ` (touched by C01) | pinned `TauCeti.exists_eq_reductiveCentralCharacter` | declared for every `χ : center →ₐ K`, in `CentralCharacter/Reductive/Points.lean` | true; stated by LieHighestWeight §9.4, not by §9.2 or §7.1 (C01) |
| §4.1 *Needs:*: in characteristic zero an algebraic subgroup of `𝔾_a` is trivial or `𝔾_a` | `k=ℚ`; control `k=𝔽_p` | char 0: a proper subgroup has dimension 0, is étale, and is trivial; char `p`: `α_p = ker(X^p)` is neither | true as stated; characteristic hypothesis needed |
| §4.1 *Needs:*: central normal series with quotients subgroups of `𝔾_a` | `U₃` | centre `𝔾_a`, quotient `𝔾_a²`: series `1 ⊂ Z ⊂ U₃` with quotients `𝔾_a`, `𝔾_a²` refined to `𝔾_a` steps | true; Milne Prop. 14.21 as ReductiveGroups §5.1 cites it |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | LieHighestWeight §9.2 | yes, at this head ("9.2 Reductive enveloping centers and the actual invariant maps") | yes: `U(L)≃Sym(z(L))⊗U([L,L])`, its restriction to centres, the raw/dot and translated/ordinary isomorphisms, filtration compatibility, central-character evaluations | exhaustiveness and the orbit theorem are §9.4's (C01) |
| §2.2 | LieHighestWeight §§7.1 and 7.2 | yes | yes: dot action `w·λ=w(λ+ρ)−ρ`, `TauCeti.harishChandraIso`, `TauCeti.vermaCentralCharacter_eq_iff` | declaration opened at the pin |
| §2.2 | ArithmeticLocallySymmetricSpaces ALS.F.7 | resolved by the section check | clause unchanged by this pull request | not reread |
| Layer 2 Dependencies | LieHighestWeight Layers 3, 7 and 9, and §9.2 | yes | yes | as §2.2 |
| §4.1 | ReductiveGroups §5.1 | yes, at this head ("5.1 Unipotent groups"; the section is this pull request's own division of Layer 5) | yes: "a unipotent group has a central normal series with quotients subgroups of `𝔾_a`" | the characteristic-zero clause is carried by the two Milne locators |
| §4.1 | ArithmeticLocallySymmetricSpaces ALS.F.6; AdelicAlgebraicGroups §§2.2, 3.1, 3.4 and 3.5 | resolved by the section check | clauses unchanged by this pull request | not reread |
| Downstream consumers | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes, on `main` ("AG2.0.9 Rationality of the good Hecke polynomials") | yes | a consumer, not a supplier |

- Source locators checked against the text: 3 in Milne. Proposition 14.21, printed p. 284 (`milne` line 11847); Remark 14.24(a), printed p. 285 (line 11884, running head "b. Unipotent algebraic groups 285"); 14.63, printed p. 299 (line 12417, running head "g. Split and wound unipotent groups 299"). Each supports the clause it is cited for.
- Library declarations opened at the pin: 7. `Subalgebra.centralizer_range_includeRight_eq_center_tensorProduct` (Mathlib `Algebra/Algebra/Subalgebra/Centralizer.lean`, `[Module.Free R A]`); `TauCeti.UniversalEnvelopingAlgebra.prodEquivTensor` (`Algebra/Lie/UniversalEnveloping/Prod.lean`), `symmetricAlgebraEquiv` (`…/Abelian.lean`); `TauCeti.harishChandraIso`, `TauCeti.vermaCentralCharacter_eq_iff` (`…/CentralCharacter/Isomorphism.lean`, conclusion `∃ w, w·lam = mu`); `TauCeti.exists_eq_reductiveCentralCharacter`; `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`.
- Cross-roadmap citations resolved: 7 rows above; no `gap:` token and no "must provide" remains in the README.
- Record against the merge base: 0 headings and 0 Lean declarations removed or added, 8 layers on both sides; the seeded sample has no target in a changed passage (the changed passages are in How to read the build, §2.2, Layer 2's Dependencies, §4.1's *Needs:*, the downstream consumers, Scope and ownership, the supplier contracts and the references).
- Automatic checks: all passed. Dependency check: `depcheck: 110 roadmaps, 509 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives no message; the file declares nothing, so there is no one-tactic probe and no signature to compare. Its docstring names each headline as proved at the pin (§2.1) or not statable, with the missing carriers.
- Pull request text: the three sentences on this roadmap agree with the head (§9.2 for the gap citations; ReductiveGroups §5.1 and Milne 14.24(a), 14.63 in §4.1); "91 READMEs and 15 `Suggested.lean` files" recounted: 91 and 15; the only path outside a roadmap folder is the pull request's own fingerprint record. ReductiveGroups §5.1 is listed as absent at the head of #7831: that head predates the section, which this pull request itself adds, so nothing is dropped.
- Filed text: none found.
- Downstream use: not repeated in a review of a change; the change adds no target and no headline.

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors; nothing shared. The one overlap the change touches is with its supplier: LieHighestWeight §9.4 owns the reductive central characters and orbit theorem (C01).

Source independence: changed passages only; 2 passages (§4.1's *Needs:* clause and the new reference entry) compared with 1 source (`milne`), none shared beyond the dozen words the statement forces; largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the earlier review); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

Scope: mainstream mathematics — automorphic forms and real reductive groups: Bernstein–Krötz, Israel J. Math. 199 (2014); Vogan, Ann. of Math. 120 (1984); Kostant, Ann. of Math. 74 (1961); Lapid, Israel J. Math. 112 (1999), venues verified in Crossref's records; Borel–Jacquet and Flath, Proc. Sympos. Pure Math. 33 (1979), as the README gives them. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives were not checked; the record lists this roadmap once, as `editorial` for 79 sections.
- Borel–Jacquet, §1.1, p. 189 (cited on a line whose parenthetical changed; the locator itself is untouched): no readable copy, as in the previous reviews.
- The description's totals of sections whose fingerprint changes (2468, 2420 editorial, 48 strengthened) were not recounted.

## Source issues

- none

## For the human reviewers

- none
