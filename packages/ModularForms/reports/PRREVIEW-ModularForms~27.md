# Review of ModularForms (pull request #8183 at a98cf0b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `5a4b73b`, and of the title and description. §2.1 now names the three Tau Ceti declarations that prove it in every rank, its restatement has left `Suggested.lean`, and the Summary says n≥0; each was checked at the pin and is right. Accepted with no finding and three small corrections, none blocking: the fingerprint record was written for the earlier head and classifies nothing at this one, the description's sentence about that record does not describe the file, and (untouched text) 13 locators are line numbers of a text extraction. Nothing is left for a human to decide.

## C01 — The fingerprint record was computed for the earlier head and classifies none of the 39 changes at this one

`goals/fingerprint-changes/ModularForms-a43bb8c0.toml` holds two section entries, §2.1 `90cb753511dd → b4b9cc58cb0d` (`strengthened`) and §2.2 `c3b2184079de → f1f6b23b6b73` (`editorial`). This head edits the Summary, which enters every section's fingerprint, and §2.1 again, so the fingerprints at this head are different: §2.1 is now `7335195d7017` and §2.2 `409a7c8164a3`. Run against the merge base, the repository's fingerprint check reports "39 sections of 1 roadmap change fingerprint … 0 editorial, 0 strengthened, 39 unclassified; 2 problems with the record files", the two problems being that each entry "classifies nothing". The other 37 sections have no entry of any kind.

The kinds the record intends are right: §2.1 `strengthened` (rank zero is now required), §2.2 `editorial` (the Laurent sentence only has a meaning for n≥1, which it now says), and the other 37 `editorial` (only the Summary's sentence on Layer 2 moves them). The file has not landed, so it can be written again: `tauceti-roadmap fingerprints --pr 8183 --kinds FILE` with those kinds, or the entries `python3 .github/scripts/check_fingerprint_changes.py --base main` prints. The note of the §2.1 entry speaks of `integralHeckePolynomiality` losing its `NeZero` hypothesis; that declaration no longer exists, so the note would better say that the section now requires rank zero.

## C02 — The description's sentence on the fingerprint record describes a file the head does not have

The description says "The classification belongs in `goals/fingerprint-changes/ModularForms-a43bb8c0.toml`, as a section entry for §2.1 and a roadmap entry for the other 38." The file at this head has a section entry for §2.1, a section entry for §2.2, and no roadmap entry. Once the record is rewritten (C01), make the sentence name what the file holds, for example "a section entry for §2.1, a section entry for §2.2 and a roadmap entry for the other 37". Every other sentence of the title and description agrees with the head.

## C03 — Untouched text: 13 locators in the README and its References are line numbers of a text extraction

As in the previous review: 13 citations of the form "<key> lines N–M" (for example "rhodes-shemanske lines 364–411") remain. No reader holds the file those numbers count. In a separate pull request, replace each by the source's own number or printed page; for Rhodes–Shemanske that is Proposition 3.2 (p. 9), §3.2 (p. 10) and Lemma 3.3 (p. 11).

## Previous findings

The previous report (of `5a4b73b`) had no finding; its small corrections:

- C01 (§2.1 proved at the pin) — repaired: §2.1 carries "*In Tau Ceti:* `HeckeRing.GLn.evalHomLocal_injective`, `HeckeRing.GLn.evalHomLocal_surjective`, `HeckeRing.GLn.polynomialRingEquiv`"; the statement has no name of the roadmap's own; `integralHeckePolynomiality` and its import are gone.
- C02 (Summary said n≥1) — repaired: "for every n≥0 and p prime the p-local integral Hecke ring of GLₙ is a polynomial ring over ℤ".
- C03 (line-number locators) — not repaired, untouched text: raised again as C03 above.

The repairs changed fingerprints the record had classified: C01 above.

## Verified sound

| Statement | Instances tried | Values computed (statement / other side) | Result | Change |
|---|---|---|---|---|
| §2.1: n≥0, p prime, `evalHomLocal n p` bijective, as realised by the *In Tau Ceti* line | all n, p prime; n=0 | probe `⟨evalHomLocal_injective n hp, evalHomLocal_surjective n hp⟩` elaborates for `(n p : ℕ) (hp : p.Prime)`; axioms `propext`, `Classical.choice`, `Quot.sound` | holds; the named declarations prove it with no rank hypothesis | none |
| *In Tau Ceti:* `HeckeRing.GLn.polynomialRingEquiv` | `#check` at the pin | `(n : ℕ) → {p : ℕ} → Nat.Prime p → MvPolynomial (Fin n) ℤ ≃+* ↥(pLocalSubring n p)`; README: ℤ[X₁,…,Xₙ] to the p-local ring | same object, same generality | none |
| Summary sentence on Layer 2 | n=0 | Summary: every n≥0; §2.1: every n≥0; at n=0 both rings ℤ, no variables | agree | none |
| `Suggested.lean` without `integralHeckePolynomiality` | declarations counted; README sentence "contains only the remaining statable headlines" | 10 theorems, none on Layer 2; `evalHomLocal` used nowhere in the file, so the dropped import is not needed | consistent; description's "ten theorems" true | none |
| Fingerprint record against this head | 39 units | record: §2.1 → `b4b9cc58cb0d`, §2.2 → `f1f6b23b6b73`; head: `7335195d7017`, `409a7c8164a3`; 39 unclassified | record stale | C01, C02 |

The rows of the previous review for untouched statements (the rank-zero and p=1 Checks, §2.2, the Tau Ceti contract) stand as in the previous review, of `5a4b73b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | no other roadmap | — | — | its *Needs:* line names only Tau Ceti carriers |

- Change read in full: one Summary sentence, the opening sentence of §2.1 and its new *In Tau Ceti:* line, and in `Suggested.lean` one import, one docstring clause and the removed theorem with its section comment. No layer, section or item removed; nothing changed outside the folder but the pull request's own fingerprint record.
- Library declarations opened at the pin: `TauCeti/NumberTheory/HeckeRing/GLn/PolynomialRing/Presentation.lean` (`evalHomLocal_injective`, `evalHomLocal_surjective`, `polynomialRingEquiv`, each `(n) {p} (hp : p.Prime)` under `variable {n : ℕ}`); one probe proof elaborated.
- Seeded sample: of the 15 sampled targets only §2.1 lies in the change; its locator (Shimura, Theorem 3.20, for n≥1) is unchanged and its text is not held (below). No other sampled target is touched.
- Cross-roadmap: on main no README outside this folder names `integralHeckePolynomiality`, links the old anchor of §2.1, or cites ModularForms §2.1 or §2.2 alone (searched with the roadmap's name as a whole word).
- Fingerprints: kinds intended by the record are right (§2.1 strengthened; §2.2 and the 37 others editorial); the record itself is stale, C01.
- Automatic checks: all passed. Dependency check: `depcheck: 93 roadmaps, 389 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 13ba3b9ce730 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: 10 `sorry` warnings, nothing else.
- Title and description read sentence by sentence against the head and the change from main: the heading change, the removed declaration and import, the ten theorems, the Summary, §2.2 and the contract entry are all as described; one sentence is off, C02.
- Filed text: none found.

Overlap check: read HalfIntegralWeightModularForms, MaassForms, EllipticCurveModularity, ModularSymbolsPadicLFunctions, EllipticCurveModularityPartII, EisensteinIdealAndRationalTorsion, ModularCurvesPartII; nothing shared with the change (none owns a GLₙ Hecke presentation).

Source independence: 3 changed passages compared (changed passages only) with the Tau Ceti presentation docstrings, none shared; no source passage is involved in the change; Shimura's text could not be read; largest share Diamond–Shurman, as counted before (19 of 83 source mentions); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2 is Shimura's integral Hecke polynomiality (Shimura 1971, Theorem 3.20) with the p-adic comparison of Rhodes–Shemanske 1998; the roadmap's headlines are the classical theory under Deligne–Serre 1974, Atkin–Li 1978 and Popa–Zagier 2017. Rests on the README's Summary and References.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Its statement is Shimura 1971, Theorem 3.20 (Iwanami Shoten and Princeton University Press; text not held). The roadmap's sources include Deligne–Serre, Ann. Sci. ÉNS (4) 7 (1974), verified on its Numdam title page.

## Not verifiable

- Shimura 1971, Theorem 3.20 (§2.1): recorded as uncertified, no text held, so its page and hypotheses were not read. The Tau Ceti presentation file attributes the same statement to that theorem.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
