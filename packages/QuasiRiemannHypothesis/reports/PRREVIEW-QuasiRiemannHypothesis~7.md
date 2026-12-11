# Review of QuasiRiemannHypothesis (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 71 lines changed since `8d0b573`. Accepted: the rewritten last Check of §5.4a was recomputed and is true (`(ω/·)_3` is norm-composed through the cubic character modulo `9`; `(2/·)_3` takes the values `ω²` and `ω` at the two conjugate primes of norm `7` and so is not), and `PrimitiveRayClassCharacter.of_induced` is now credited to Tau Ceti, where it is declared. There is no finding; one small correction (the description still does not say that this roadmap receives §5.4a, nor that its statement is derived) and one format note remain, neither blocking. The scope and licence questions for the human reviewers are unchanged.

## C01 — The description does not say that this roadmap receives §5.4a, and its sentence on added sections does not fit it

The description says "49 existing roadmaps receive 196 sections, […] each a theorem published before 20 November 2026 and stated in the generality of its source", and then lists the additions that are derived instead; §5.4a is not in that list, and the prose names this roadmap nowhere. §5.4a says of its own statements (a) and (b) that they are Milne V, Proposition 3.3 applied to `ℚ(ζ_m)/ℚ` and "are not printed there as a statement" (line 917). A reader of the description cannot tell that the identification which stood in GeneralizedRiemannHypothesisFromWindowBounds §5.6 on main now lives here.

A clause that would be right, in the list of derived additions: "QuasiRiemannHypothesis §5.4a, the identification of the characters of the abelian extensions `L/K`, `L` abelian over `ℚ`, with the primitive norm-composed characters of `K`, is derived from Milne V, Proposition 3.3 and Example 3.2".

## N01 — `heilbronn1967` is cited with the chapter's page range only (lines 917 and 2669–2671)

A section or theorem number for the factorization of the zeta function of an abelian extension would let a reader find it.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 (earlier) — repaired: the *Needs:* line of §5.4a has "LFunctions Layer 5 (`PrimitiveRayClassCharacter.of`); Tau Ceti `TauCeti.LFunctions.PrimitiveRayClassCharacter.of_induced`"; the From Tau Ceti contract lists `.of_induced`; the sentence in the LFunctions contract is gone.
- C02 (earlier) — repaired: the Check now computes `(ω/𝔭)_3 = ω^((N𝔭−1)/3) = χ(N𝔭)` for `χ` modulo `9`, and `(2/·)_3 = ω², ω` at `1 + 3ω`, `1 + 3ω²`; all values recomputed, true.
- C03 (earlier) — not repaired: the description's prose still has no clause for §5.4a; written again as C01 above.
- N01 (earlier) — not repaired: `heilbronn1967` still "chapter VIII, 204–230"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.4a Check 4, `(ω/·)_3` | norms `4, 7, 13, 19, 25` | `ω^((N−1)/3) = ω, ω², ω, 1, ω²`; `χ(2)=ω²` mod `9`: `χ(4)=ω`, `χ(7)=χ(2⁴)=ω²`, `χ(13)=χ(4)=ω`, `χ(19)=1`, `χ(25)=χ(7)=ω²` | equal; holds also at `(2)`, so "`𝔭 ∤ 6`" is safe | none |
| §5.4a Check 4, class field of `(ω/·)_3` | `m = 9` | `ω^(1/3) = ζ_9`, `K(ζ_9) = ℚ(ζ_9)`, degree `3` over `K`; (b) at `m = 9` gives a character of `Gal(K(ζ_9)/K)` | holds | none |
| §5.4a Check 4, `(2/·)_3` | `1 + 3ω`, `1 + 3ω²` | norm `1 − 3 + 9 = 7`; `ω ≡ −3⁻¹ = −5 = 2 (mod 7)`, `2² + 2 + 1 = 7`; `2² = 4 ≡ ω²`. Conjugate: `ω ≡ 4`, `4 ≡ ω` | values `ω²`, `ω` differ | none |
| §5.4a Check 4, conclusion | conjugation on ideals | `N(𝔭̄) = N(𝔭)`, so `χ ∘ N` and its primitive character agree at `𝔭`, `𝔭̄`; `(2/·)_3` does not; (a) contrapositive; `Gal(ℚ(ω, 2^(1/3))/ℚ) = S_3` | holds | none |
| §5.4a Check 4 against §2 Checks | `(10/(1 + 3ω))_3` at line 1119 | there `2 ≡ ω (mod 1 + 3ω)` and `10² ≡ 2`; here `ω ≡ 2`, `(2/·) = 4 ≡ ω²`; `(10/·) = (2/·)(5/·)`: `5² = 25 ≡ 4 = ω²`, product `ω⁴ = ω` | consistent | none |
| §5.4a route, last step (cited by the changed *Needs:*) | `of_induced` at the pin | `of (χ.induced h) = of χ` for `h : 𝔪 ∣ 𝔫`; applied to both characters induced to `𝔐` | holds | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `8d0b573`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4a | ClassFieldTheory C.6 | yes, on main | yes | arithmetic Frobenius, cyclotomic normalisation (Milne V, Example 3.2) |
| §5.4a | ClassFieldTheory Layer 12 | yes, on main | yes | `abelianConductor`, `rayClassArtinMap`, splitting law and surjectivity for admissible moduli |
| §5.4a | ClassFieldTheory §13.1 | yes, on main | yes | `kroneckerWeber` |
| §5.4a | LFunctions Layer 5 | yes, on main | yes | `PrimitiveRayClassCharacter.of` only; `of_induced` now cited as Tau Ceti |

- Source locators read against the text: 2 (`milnecft2020` V Example 3.2 and Proposition 3.3, p. 157, lines 7003–7027), both as the README gives them. The changed Check cites no source; of the seeded sample only §5.4a lies in the change.
- Library declarations opened at the pinned Tau Ceti: 7. `PrimitiveRayClassCharacter.of_induced` (`TauCeti/NumberTheory/LFunctions/Hecke/Primitive/Basic.lean`, namespace `TauCeti.LFunctions.PrimitiveRayClassCharacter`), `RayClassGroup.hom_ext` (`…/NumberField/Global/RayClass/Integral.lean`), `RayClassCharacter.induced` (`…/RayClass/Character/Basic.lean`), `rayClassArtinMap`, `rayClassArtinMap_surjective`, `rayClassArtinMap_idealClass` (`…/ClassFieldTheory/Global/AdmissibleModulus/Reciprocity.lean`), `abelianConductor`, `kroneckerWeber`.
- Cross-roadmap citations resolved on main: 4 (table above). GeneralizedRiemannHypothesisFromWindowBounds and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions cite §5.4a at this head.
- Against main the folder's change is the README only (77 insertions, 8 deletions): one heading added (§5.4a), no layer or item removed or retitled, no Lean declaration changed. `PROGRESS.md` and `STATUS.md` in the change since `8d0b573` are main's generated files, arrived by the merge of main. Nothing outside the pull request's own roadmap folders is changed.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`.
- `Suggested.lean` (unchanged): elaboration at the head's pins gives 10 `declaration uses sorry` warnings and nothing else.

Overlap check: read RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions and LFunctions as in the previous review, and GeneralizedRiemannHypothesisFromWindowBounds and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions at this head; the identification of §5.4a has one owner, this roadmap; `PrimitiveRayClassCharacter` is LFunctions' and Tau Ceti's, consumed here. The one other open pull request that changes this folder merges cleanly with this head and the description's merge order places it after this one.

Source independence: changed passages only; 1 passage (the rewritten Check) compared with 1 source (`milnecft2020` V §3, lines 7003–7027), none shared: the Check is the roadmap's own computation; largest share `openai2026quasiRH`, as in the previous review; contents not compared, the change adding, removing and reordering no layer. `heilbronn1967` could not be read.

Research link: Layer 10 is the first stage of the `7/8` theorem of the OpenAI preprint (2026), retold by Liu (2026); Layer 11 gives Vinogradov's conjecture (Tao 2015); Layers 6 and 8 use Blomer–Goldmakher–Louvel (2014) and Dunn–Radziwiłł (2024); §5.4a is class field theory (Milne 2020, V 3.2–3.3). Rests on the README and `milnecft2020`.

## Not verifiable

- `heilbronn1967` (Cassels–Fröhlich, *Algebraic Number Theory*, 1967, chapter VIII): not among the texts held for this roadmap; not read. It is cited for background only, not for (a) or (b).
- The sampled targets other than §5.4a were not re-read: the change does not touch or affect them.

## Source issues

- none

## For the human reviewers

- Scope: the headline `11/12` half-plane rests on `openai2026quasiRH`, which README lines 19–20 call "an unrefereed preprint", and on `liu2026improved`; the README names no refereed source for it. Not changed by this pull request.
- Licence: `heilbronn1967`, added by this pull request (README lines 917, 2669), has no entry in the roadmap's sources manifest; its text was not read and its status is unrecorded.
- Scope: §5.4a's statement is, by its own words (line 917), not printed in its source; it is derived from Milne V, Proposition 3.3.
- Decision applied: the identification that left GeneralizedRiemannHypothesisFromWindowBounds §5.6 is stated in full in §5.4a here, and the roadmap of consequences (§0.3) cites it; nothing beyond the decisions was found in this folder.
