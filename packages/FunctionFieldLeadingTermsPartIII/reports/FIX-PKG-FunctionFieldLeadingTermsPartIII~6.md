# FIX-PKG-FunctionFieldLeadingTermsPartIII~6

This round answers the review REV-PKG-FunctionFieldLeadingTermsPartIII~5. That review has:
- one finding, F01 (P2);
- three small corrections, C01, C02 and C03;
- no format notes.

Its section for the human reviewers lists no finding, and its "Questions for the author" are not
findings; the notes below answer both questions.

Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`,
`additions.json` and `additions/` are unchanged.

## F01 (P2) — applied

**Old → new.** 3.10(b) "`KT(f)` is the statement: …" → "`KT(f)` is the leading-term statement of
FunctionFieldLeadingTermsPartIV §4.16(b) for `f` …; over the window of the line it reads: …". The
recalled text is unchanged. 3.10(c) → "The torus class is FunctionFieldLeadingTermsPartIV §4.17(a)".
"TransferToTheTorus plans them" → Part IV states both, and TransferToTheTorus plans the proof of the
transfer class. 3.10 and 3.12 now cite `FunctionFieldLeadingTermsPartIV §§4.16 and 4.17`.

**The finding is right.** FunctionFieldLeadingTermsPartIV is open as content PR #9893, head 17cf8a3.
There:
- §4.16(a) defines `lead(f, d)` for a family over a window of any base.
- §4.16(b) defines `KT(f)`: under one finite primary part of `Ш(A_η)` and finite generation of `A_η(K)`
  and `D_η(K)`, for every height `h` and every regulator `d > 0`, `Ш(A_η)` is finite and some `L` with
  `IsL(p, A, L)` has the lead `(rank A_η, lead(f, d))`.
- §4.17(a) is the torus class, and §4.17(b) is the transfer class.
- Its Scope owns "the leading value and the leading-term statement `KT(f)` of a family over a window,
  the torus class and the transfer class". It says that "the proof of the torus class (4.17 (a)) [is]
  not treated here".
- No Needs line of Part IV cites this roadmap. Its §5.14 names our §3.10 only in provenance, and its
  Needs line is "nothing beyond the libraries".

ORDER.txt lists FunctionFieldLeadingTermsPartIV (line 565) before this roadmap (line 568), so Part IV
is the earlier owner. The proof of the torus class under twelve classes (the Theorem of 3.10) and 3.12
stay here, as Part IV's Scope leaves them.

TransferToTheTorus has a filed target on the board (`packages/TransferToTheTorus/filed.md`) and no
design yet. Its filed headline §1(f) is the transfer class, from nine classes, the first of them the
torus class. So "TransferToTheTorus plans the proof of the transfer class" is what its filed text
says. "TransferToTheTorus plans the statement over a window of any base" was no longer right.

**Every occurrence repaired** (README):
- *Summary.* "carries it to every base through TransferToTheTorus" → "… through the transfer class,
  whose proof from the form over the torus TransferToTheTorus plans". This also answers the review's
  second question.
- *Conventions, the family's suppliers.* "3.10 states the statement over the torus and the torus class
  for the window of the line and says where the general forms are planned" → "the leading-term
  statement `KT(f)`, the torus class and the transfer class [are] those of
  FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a) and 4.17(b), and 3.10 recalls the first two for
  the window of the line".
- *Conventions, Names.* "`KT(f)` (3.10)" → "`KT(f)` (3.10(b), after FunctionFieldLeadingTermsPartIV
  §4.16(b))".
- *3.10(b), (c)* and the paragraph after them, as above.
- *3.10, closing paragraph.* "which FunctionFieldLeadingTermsPartIV deduces over every base from this
  input, the transfer and the factors at the ends" → "… deduces over every base (its §4.10) from the
  transfer class, whose proof TransferToTheTorus plans from this input, and the factors at the ends".
- *3.10 and 3.12 Needs lines.* `FunctionFieldLeadingTermsPartIV §§4.16 and 4.17` added. 3.12 states its
  clauses "under the hypotheses of `KT(f)`" and concludes the torus class, so it uses both sections
  too. The Conventions require every section used to be cited on the Needs line.
- *Layer 3 Dependencies.* The same, for 3.10 and 3.12.
- *Scope and ownership.*
  - Own list: "the statement over the torus `KT(f)` and the torus class for the window of the line
    (3.10(b), (c)), the input over the torus under twelve classes (3.10) …" → "the input over the
    torus, that is the torus class proved under twelve classes (3.10) and under the classes its
    suppliers leave (3.12)".
  - TransferToTheTorus bullet → "plans the proof of the transfer class (FunctionFieldLeadingTermsPartIV
    §4.17(b)) from the torus class and further classes".
  - FunctionFieldLeadingTermsPartIV bullet: now lists `KT(f)` with its leading value (§4.16), the
    torus class and the transfer class (§4.17), with the sign, Euler-product and formula sections (C03).
- *Exact supplier contracts.* New subsection `### From TauCetiRoadmap.FunctionFieldLeadingTermsPartIV`:
  - §4.16(a), (b) and §4.17(a), for 3.10 and 3.12;
  - §4.17(b) is named in 3.10 and not used.

**Searched and left as they are:**
- The Theorem of 3.10 ("Then the torus class holds: `KT(f)` for every prime `p` …") and 3.12(a)–(c).
  They are this roadmap's theorems about the cited statement.
- The Checks of 3.10 and the Layer 3 Examples. They recompute the same lead on Part IV's definition
  (table below).
- `Suggested.lean`. Its docstring names 3.10 only as not statable and never names `KT` or
  TransferToTheTorus.

## C01 (small correction) — not actionable in this package: §RD.6.100 enters the supplier's README only when the worker applies the unit at the port

The review keeps this for the port and does not reopen it, and the reason holds. The content checkout
(main at 151a7047e) has no occurrence of `RD.6.100` in
`TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md` (grep count 0). `roadmaps
resolve` reports the same against main and the two open revisions (#4629, #6810). So 2.6's Needs line
keeps the layer form. At the port it should read `PadicDifferentialEquationsAndRigidCohomology
§RD.6.100`.

## C02 (small correction) — not actionable in this package: AbelianDualityAndLiftingPartII has no roadmap pull request, so its signed ids are refused

`roadmaps show AbelianDualityAndLiftingPartII` still answers "no roadmap AbelianDualityAndLiftingPartII
on main or in an open roadmap pull request". `roadmaps resolve` gives the same lead. The bare form keeps
the roadmap-level edge.

The cited sections were re-read at the board head 265e022:
- (UV) is §1.2(e): "no class argument is used".
- (Mod) is §3.5(e).
- §3.9 gives (Mod) "with no named class".

For the port, as the review lists:
- `AbelianDualityAndLiftingPartII §§1.2 and 3.5` on the 3.10 Needs line;
- `AbelianDualityAndLiftingPartII §§1.2 and 3.9` on the 3.12 Needs line;
- the same in the Layer 3 Dependencies;
- delete the second sentence of the Conventions bullet "Citations on the lines of needs".

## C03 (small correction) — applied

**Old → new.**
- *Downstream consumers.* "plans to name … plans to deduce … the last of which it plans to prove" →
  Part IV states `KT(f)` and the two classes (§§4.16, 4.17). It names 3.10 in its §5.14 provenance and
  deduces the formula from the transfer class and five other classes (§4.10). The class of the sign
  is its §3.9(c), given (R₀).
- *3.12 Status.* "is planned to be proved by FunctionFieldLeadingTermsPartIV" →
  "FunctionFieldLeadingTermsPartIV §3.9(c) given the resolution statement (R₀) over `𝔽_p` for every
  prime `p`".
- *Provenance.* "as FunctionFieldLeadingTermsPartIV plans to show" → "§4.10(e), (f) states"; "is planned
  in FunctionFieldLeadingTermsPartIV" → "is FunctionFieldLeadingTermsPartIV §2.3(c), given the
  Frobenius-polynomial hypothesis".

**Checked at 17cf8a3:**
- §3.9(c): "the class of the sign on the torus holds given (R₀)_(𝔽_p) for every prime `p` alone".
- §4.10 assumes six classes: local factors, the Frobenius-polynomial hypothesis, Mordell–Weil, Néron
  models, the transfer class and the dual. That is the transfer class and five classes of other
  roadmaps.
- §4.10(e), (f): the end factors restored and `lead(f, d)/u·(log p)^r = formula`.
- §2.3(c): the incomplete Euler product converges to `L(z)` near `0`, given the Frobenius-polynomial
  hypothesis.

The Scope bullet for Part IV took the same section ids (the pattern).

## Checks

**Elaboration.** I ran `lake env lean` on `Suggested.lean` from the content checkout. It exits 0 with
two warnings, both `declaration uses 'sorry'`, at 59:8 and 90:8, and nothing else. The file is
unchanged this round.

**`#check @name`.** I appended `#check @` lines for `windowMatrix`, `dwork_trace_formula_window`,
`Readout` and `readouts_at_every_prime` to a scratch copy of the file and elaborated it once. The
elaborated types are unchanged:
- `dwork_trace_formula_window` keeps `[CommRing S]`, `[CommRing R]`, `[Fintype I]`, `[DecidableEq I]`
  and `[Fintype ι]`, with `1 < q`, `c < M`, `0 < d`, the support bound and the power-sum hypothesis.
- `readouts_at_every_prime` keeps `[AddGroup.FG X]`, `[AddGroup.FG Y]`, `IsAddTorsion S`, the finite
  `ℓ₀`-primary part, `0 < a`, `0 < d`, `0 < ν` and the eventual readout.

They agree with README 2.6(a), 3.9(b) and 3.9(e).

**Dependency check** (`gate --depcheck … --movable`), on the final README:

```text
depcheck: 168 roadmaps, 1162 edges, 0 problem(s)
```

The new edge to FunctionFieldLeadingTermsPartIV raises the count from 1161 to 1162. There is no UPWARD,
CYCLE or `moved:` line.

**Section check** (`gate --sections`), on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 37595dd); CrystalsAndSyntomicWindows (#9840 at aac8f86); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 8baeff7); FunctionFieldLeadingTermsPartII (#9869 at 2ed5406); FunctionFieldLeadingTermsPartIV (#9893 at 17cf8a3); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against 151a7047e236 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Two heads moved since the review:
- FunctionFieldLeadingTermsPartII, ccd0601 → 2ed5406. I re-read §§3.9(a), (b), 3.12(b), 4.13(a), (b)
  and 4.21(b) there; each states what 3.10 and 3.12 use.
- CrystalsAndSyntomicWindowsPartVII, 01b9836 → 8baeff7. I re-read §1.1(h) (the deep condition) and
  §3.7(e) (the class of deep tails, "The instance takes no class argument").

**Citations.** `roadmaps resolve` finds two leads, the same as the worker's: AbelianDualityAndLiftingPartII
(C02) and §RD.6.100 (C01). Both are expected.

**Residue scan of the added lines.** None of the added lines contains "now", "removed", "so far",
"current", "round", "review", "optional", "deferred", a `#` number, a gap token or a machine path.

## Supplier citations of the changed sections

Heads as in the section check above. AbelianDualityAndLiftingPartII was read at its board head
265e022.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.10 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes, PR #9893 at 17cf8a3 | yes | 4.16(a), (b): `lead(f, d)` and `KT(f)` over a window of any base; 4.17(a): the torus class over the window of the line; new this round |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes, PR #9842 at 8ed44a0 | yes | fractions; leads (a), (b); classes of rationality and of the sign (a), (b); trace sums and L-fractions (a), (b); families (a), (b); inversion cost; the twisted length test; its class (a) |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes, PR #9869 at 2ed5406 | yes | the package and its class (b); good depths with `#Q = volume·p^((2j−1)d)` and the depth package (b) |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (b) `K[T, T⁻¹]` a principal ideal domain; (c)–(l) as the contract lists |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (g) the class of crystal theories; (h) the construction |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | (e) the crystalline trace identity, "Given the six inputs" |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7 | yes | yes | 1.1(h) the frame of a condition; 3.6(d) the window comparison relation; 3.7(e) the syntomic window comparison |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 | yes, at 8baeff7 | yes | 1.1(h) the deep condition; 3.7(e) the class of deep tails |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | (b) `Splits(d)` |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes | yes | 1.1(b) the line, its torus and ends; 3.4(c) volumes |
| 3.10 | NeronModelsAndHeightsPartII §§1.1 and 3.3 | yes | yes | the Frobenius polynomial of a fibre; 3.3(b) heights, (d) regulators |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes | `Ш`; 2.3(a) `Ш` torsion |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 and 3.5 (unsigned, C02) | yes, board head 265e022 | yes | 1.2(e) (UV); 3.5(e) (Mod) |
| 3.12 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes, PR #9893 at 17cf8a3 | yes | the hypotheses of `KT(f)` (4.16(b)) and the torus class (4.17(a)), which (a)–(c) use; new this round |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes, PR #9842 | yes | 1.3(a) leads with nonzero value; 2.7(e) the class of cells; 4.23(d) rationality with no hypothesis; 5.20(c) the class of cells gives the twisted length test |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes, PR #9869 at 2ed5406 | yes | (b) of each: the class of the arithmetic package holds; the depth package holds with no hypothesis |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality; its instance takes no class argument |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (h) the crystal theory built from weak universality |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | (e), a hypothesis of (b), (c) |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | (g) the general form of the comparison |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes, at 8baeff7 | yes | (e) deep tails, no class argument |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a) `Ш` torsion for every commutative group scheme of finite type |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 and 3.9 (unsigned, C02) | yes, board head 265e022 | yes | 1.2(e) (UV) for a principal ideal domain, "no class argument is used"; 3.9 (Mod) "with no named class" |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.10(b) = FunctionFieldLeadingTermsPartIV §4.16(b) at the window of the line | constant elliptic curve `E` over `𝔽_p`, `N₀ = #E(𝔽_p)`; zero family | Part IV: `lead(f, 1) = N₀²/(p·N₀²) = 1/p`, and `1` for the zero family. Here: `1·1·(N₀²/p)/N₀² = 1/p`; `1·1·1/(1·1) = 1` | same lead `(0, 1/p)`, `(0, 1)` | cite Part IV, keep the recall |
| junk values of `lead(f, d)` | Part IV reads orders by `Nat.card` (`0` if infinite; quotient `0` if a torsion order is `0`) | under `KT(f)`'s hypotheses `A_η(K)`, `D_η(K)` are finitely generated, so torsion orders are at least `1`; `Ш` is finite in the conclusion | no junk value is reached; the recall's `#tor`, `#Ш` agree | none |
| ends of the window | window of the line (NeronModelsAndHeights §1.1(b)) | ends `{0, ∞}`; Part IV `volume(N, ends of w)` = `volume(N, {0, ∞})` | agree | none |
| 3.10(c) = Part IV §4.17(a) | quantifiers | both: every prime `p`, every family over the window of the line over `𝔽_p` (open `𝕋_p`) | same class | cite |
| paraphrase of the transfer class (3.10, paragraph after (c)) | zero triple; constant curve `E ⊗ 𝔽_p(T)` with Néron model `E × ℙ¹` | each is the generic data of a family over a window with `KT` (Part IV 4.16 Checks), so the property passes to it | matches Part IV §4.17(b) | none beyond the new sentence |
| "TransferToTheTorus plans the proof of the transfer class from the torus class" | its filed §1(f) | hypotheses (1)–(9), (1) = the torus class; conclusion: the transfer class | true of the filed text | sentence restated |
| 3.12 status: sign = Part IV §3.9(c) given (R₀) | constant curve over the torus | Part IV 3.9 Check: lead `(0, 1/p)`, positive; 3.12 Check: `(0, −1/p)` has the same readouts and only the sign excludes it | consistent | restated |
| Downstream: "transfer class and five classes of other roadmaps" | Part IV §4.10 statement | hypotheses: local factors, Frobenius-polynomial, Mordell–Weil (NeronModelsAndHeightsPartII), Néron models (NeronModelsAndHeights), dual (AbelianDualityAndLifting), transfer (own) | 1 + 5 | restated |
| Provenance: Part IV §4.10(e), (f) | constant curve | `u = (N₀/p)²`; `lead(f, 1)/u = (1/p)/(N₀/p)² = p/N₀²`, the formula `1·1·p·1/N₀²` | agree | restated |
| Provenance: Part IV §2.3(c) | constant curve, `n = 1` | `gh_1(L) = a(1 − 1/p) = (p − 1)·(a/p)`: the `p − 1` points of `𝕋_p(𝔽_p)` with trace `a/p`, the two ends left out | incomplete product over the torus, as stated | restated |
| no cycle through the new edge | Part IV's Needs lines | no Needs line of Part IV names this roadmap; §5.14 "nothing beyond the libraries"; depcheck 1162 edges, 0 problems | no cycle | none |

## Notes for the maintainer

- **No name or id changed.** No Lean name and no section id changed. 3.10(b), (c) keep their letters
  and recall the statements for the window of the line.
- **A new supplier.** This roadmap now cites FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 (content
  PR #9893, new roadmap, earlier in the merge order) on the Needs lines of 3.10 and 3.12. Part IV's
  Downstream consumers already describe this roadmap's §3.10 as deriving its torus class with `KT(f)`
  of its §4.16(b).
- **Design file not changed.** `design/plan.json` still describes 3.10(b), (c) as stated here and
  names TransferToTheTorus as their general owner. The brief allows only the removal of a gap entry,
  so the plan is unchanged. The README is the text.
- **The review's first question** asks whether 3.12(c) should take (R₀) over `𝔽_p` in place of the class
  of the sign, citing FunctionFieldLeadingTermsPartIV §3.9(c). That would be a new clause beyond what
  F01 needs, so I did not add it. The 3.12 status now names that section as the home of the class of
  the sign given (R₀).
- **The review's second question** (Summary, "through TransferToTheTorus"): yes, the transfer class is
  meant. The Summary now says so (F01).
- **At the port.** C01 and C02 above say what to change.

## Beyond the filed text

- The citations of FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 (where the filed citations of
  TransferToTheTorus §1(d), (e) now point).
- The sentences naming Part IV §§2.3(c), 3.9(c), 4.10 and 5.14.
- The supplier-contract subsection for Part IV.

## Filed text

| Filed section (board issue #45412) | In the roadmap | Row |
| --- | --- | --- |
| §10, its citations TransferToTheTorus §1(d), (e) (`KT(f)`, the torus class) | 3.10(b), (c); Conventions; contracts | cited: FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a). The board placed that text in FunctionFieldLeadingTermsPartIV, earlier in the merge order, so the citation follows it there. 3.10(b) recalls the filed statement for the window of the line, unchanged. 3.10's statement stays `corrected: F01, F02` (FIX-PKG~2) |
| §10, "TransferToTheTorus §1(f)" (the transfer) | 3.10's closing paragraphs, Scope | cited: FunctionFieldLeadingTermsPartIV §4.17(b) for the transfer class; its proof stays with TransferToTheTorus, whose filed headline it is |
