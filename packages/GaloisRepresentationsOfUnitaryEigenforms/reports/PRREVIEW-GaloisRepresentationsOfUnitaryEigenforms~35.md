# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #7294 at 84a6ba6)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `913e97b`. The three small corrections of the previous review are all repaired: the origin paragraph of 2.3 now attributes the argument without invariant theory to the formal proof, the proof route is marked as separate from it, the list of results taken from other roadmaps names IntegralHeckeAndGaloisDeterminants §§0.2, 0.5 and 1.2, and the description states the removed method and the dropped dependency on 2.1. Accepted; no finding, no small correction and no format note, and nothing is left for a human to decide beyond the final approval.

## Previous findings

- C01 — repaired: "This stronger hypothesis lets [ShortProof] reconstruct the representation by a trace-pairing and Wedderburn argument without invariant theory", and the route opens "*Proof route* (separate from [ShortProof])" (2.3, lines 458–459 and 465).
- C02 — repaired: the list has "Pseudocharacters, their comparison with determinants over `ℚ`-algebras, and semisimple reconstruction over an algebraically closed field (2.3): `IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2`" (lines 2455–2456).
- C03 — repaired: the description says "This removes the dependency on §2.1" and "Replace the detailed account of the ShortProof method with the route through the supplier".

## Verified sound

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | IntegralHeckeAndGaloisDeterminants §0.2 | yes, on main (heading 0.2, label *Pseudocharacters*) | yes | pseudocharacter of dimension `d` over any commutative ring; the route's three polynomial families are its three conditions |
| 2.3 | IntegralHeckeAndGaloisDeterminants §0.5 | yes, on main (heading 0.5, label *Over ℚ-algebras determinants are pseudocharacters*) | yes | needs a `ℚ`-algebra; `k` has characteristic 0 |
| 2.3 | IntegralHeckeAndGaloisDeterminants §1.2 | yes, on main (heading 1.2, label *Semisimple reconstruction of field determinants*) | yes | `k` algebraically closed, `d ≥ 1`; the route treats `n = 0` apart |
| Results taken from other roadmaps (2.3 entry) | IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2 | yes, as above | yes | the entry names exactly the three sections of the `*Needs:*` line of 2.3 |

Adversarial table:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.3 statement (cited by the changed text, itself unchanged) | `n = 0`; `n = 1`, `G = ℤ/2`; `S_3` identity at `x_i = 1`, `n = 2` against wrong `T(1) = 3` | `n = 0`: `X_g` vanishes on rank-0 traces, `T = 0`. `n = 1`: `X_gX_h − X_{gh}`, `X_1 − 1` force a character `±1`. `8 − 12 + 4 = 0`; `27 − 27 + 6 = 6 ≠ 0` | holds; route's normalisation `X_1 − n` needed and listed | none |
| Origin sentence of 2.3: the hypothesis is stronger than the pseudocharacter relations | the three pseudocharacter families among all trace identities, `n = 1` | `X_1 − 1`, `X_{gh} − X_{hg}`, `X_gX_h − X_{gh}` are trace identities of rank 1, so the hypothesis contains them; `X_g^2 − 1` for `g² = 1` is a further one | true | none |

The rows of the previous review for the steps of the route stand as in the previous review, of `913e97b`: the route's mathematics is unchanged by this diff (only its opening words).

- Changed passages read: 3 (origin sentence of 2.3, opening of its proof route, the new entry of the list of results taken from other roadmaps); statement of 2.3 and its `*Needs:*` line identical to `913e97b`.
- Cross-roadmap citations resolved: 3 of 3 on main; the supplier's folder is identical at this head and on main.
- Seeded sample: 2.3 is not in the sample; no sampled target lies in changed or affected text.
- Record: against the merge base, no heading, layer, statement or Check removed; `Suggested.lean` unchanged (no declaration).
- Fingerprints: two units recorded `editorial` (2.3, and the unit holding the list of results taken from other roadmaps). 2.3's statement is word for word the base's, with the same hypotheses and conclusion; the other gains one list entry. Both kinds are right.
- Dependency check: `depcheck: 55 roadmaps, 198 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1710116a25b0 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head, the targeted build included; not re-elaborated here, the Lean file being unchanged and without declarations. No file changed outside the folder other than the pull request's own fingerprint-change record.
- Pull request text: title and description read against the head; each sentence holds (the origin paragraph does name the trace-pairing and Wedderburn argument; the statement and the rank-zero case are kept).

Overlap check: read CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists, IdelicReciprocityCountsAndCyclotomicClassGroups, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared with the changed passages. The reconstruction of a representation from a determinant is owned by IntegralHeckeAndGaloisDeterminants §1.2, which 2.3 cites. The open pull request that divides large layers into sections conflicts with this one in other roadmaps' files only, none of them in this folder.

Source independence: 3 passages compared with 0 sources (changed passages only: they cite no source text, only supplier sections and the formal proof), none shared; the largest share of locators was not recounted and the contents were not compared, the diff adding, removing and reordering no layer.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups over CM fields, in a weak form, and compares them in Layer 10 with the standard ones (Chenevier–Harris, Caraiani, Labesse as the README cites them); 2.3 is the Taylor (1991) and Rouquier (1996) pseudocharacter theorem in a weak form. Rests on the README.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more; the route it adopts is Chenevier's determinants (Proposition 1.27, Theorem 2.12), read in arXiv:0809.0415v2; its published venue was not verified from a publisher's page.

## Not verifiable

- That the formal proof's declarations listed under 2.3 realise a trace-pairing and Wedderburn argument: the formal proof's source was not opened; the sentence agrees with the method paragraph of the README at the merge base.
- Taylor (1991), Theorem 1, and Rouquier (1996), named in the origin paragraph of 2.3: not opened; the change does not rest on them.

## Source issues

- none

## For the human reviewers

- none
