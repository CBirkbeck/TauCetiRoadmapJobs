# Review of RefinedTraceMethodsPartII (pull request #10918 at a309255)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `56b665d`. The corrected definition of a pre-prismatic δ-pair in §8.1 now agrees with akn-delta Definition 2.2. The old wording accepted the pair (ℤ[√−5], ℤ[√−5]/9) at p = 3, which the source excludes. The added sentence (every generator on every open where the ideal is principal satisfies the unit condition) is true, and was checked by computation. There is no finding. There are two small corrections, both about untouched text and neither blocking: the inherited Witt-vector gap is now stated by QWittVectors §1.10 on `main`, and 73 extraction line numbers remain as locators. There are no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: README §§6.2 and 7.2, the Layer 6 and 7 Dependencies and the supplier contracts still declare the gap `bigwitt-ptypical-decomposition`, which QWittVectors §1.10 on `main` now states

The gap token stands at README lines 510, 512, 526, 546, 550 and 564. The contract "What QWittVectors must provide" stands at line 893. So a reader, and the automatic checks, still count as missing a statement that a supplier already owns.

QWittVectors §1.10 on `main` ("Prime-to-p decomposition of big Witt rings") proves the isomorphism `W_S(R) ≅ ∏_{d ∈ S ∩ J_p} W_{P_S(d)}(R)` for every commutative ring in which the elements of S prime to p are units, so for every ℤ_(p)-algebra. It also gives:
- the restriction law;
- the reindexing of F_n and V_n for n prime to p, with the factor n;
- F_p and V_p as the p-typical F and V.

By its §1.5, `W_{P_S(d)}` is the p-typical `W_{s_S(d)}`. That is the contract word for word. The consumer list of QWittVectors already names this roadmap's §§6.2 and 7.2.

In a separate pull request, the repair is:
- replace each `gap bigwitt-ptypical-decomposition` by `QWittVectors §1.10`;
- turn the contract bullet at line 893 into an entry under the QWittVectors supplier heading that cites §1.10.

## C02 — Untouched text: the README still cites sources by line numbers of a text extraction

There are 73 locators of the form "line N" or "lines N–M". Two examples in §8.1's own bullets are "akn-delta Definition 2.1, line 296" (line 574) and "akn-delta Proposition 9.14, line 1974" (line 575). A reader holding the arXiv or published text cannot resolve them. The theorem or definition number already given next to each is enough: drop the line numbers. The two such locators the previous round found in the `Suggested.lean` docstrings are gone (they now read "hn-cusp, p. 1" and "hesselholt-cusp-polytopes §1, before Corollary 1.6").

## Previous findings

The previous report, of another pull request's head, had no finding. Its two small corrections stand as follows:
- C01 (inherited gap `bigwitt-ptypical-decomposition`): not repaired. It lies in untouched text, and the repair is now a citation of QWittVectors §1.10 (C01 above).
- C02 (extraction line numbers): repaired in `Suggested.lean`, not in the README (C02 above).

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| §8.1 pre-prismatic δ-pair (changed) | p = 3, A′ = ℤ[√−5], φ = id, R = A′/9, I = 9·(2, 1+√−5) | φ = id lifts Frobenius: `(√−5)³ = −5√−5 ≡ √−5` mod 3; `a²+5b² = 2` has no solution, so I is invertible but not principal | old text: vacuous on D(1), so the pair is accepted |
| same (changed) | any Zariski cover of Spec A′ | some D(g) contains a prime over 3, so R_g ≠ 0; d ∈ I ⊆ 9A′; `δ(18) = (18 − 5832)/3 = −1938 ∈ 3A′`, nilpotent in R_g | new text refuses; akn-delta Def. 2.2 (line 307, p. 8) refuses: they agree |
| §8.1 added sentence: every generator on every principal open | ℤ_p, I = (p), R = 𝔽_p; generators −p, p+p²; general D(h) | `δ(−p) = −1 − (−1)^p p^{p−1} ≡ −1`; `δ(p+p²) ≡ 1` mod p. General: `s·x = c·d` in A′ gives `s^p δ(x) = c^p δ(d)` in R/p | units on each D(hg_i), so on D(h), so in `(R_h)^∧_p`: holds |
| same, degenerate open | D(h) where `IA′_h = A′_h` | then the generator is a unit of A′_h and maps to 0 in R, so R_h = 0 | holds trivially |
| Check (ℤ_p, ℤ/p²) under the new text | p = 2, d = 4; p = 3, d = 9 | Spec ℤ_p is local, so the cover contains Spec ℤ_p; `δ(4) = (4−16)/2 = −6 ∈ 2ℤ_2`; `δ(9) = (9−729)/3 = −240 ∈ 3ℤ_3` | not pre-prismatic, as the Check says |
| Check (ℤ_p, 𝔽_p) under the new text | p = 2, 3; cover {D(1)}, d = p | `δ(2) = −1`; `δ(3) = −8 ≡ 1` mod 3: units of 𝔽_p | pre-prismatic, as the Check says |
| §8.1 replacement by `A′[δ(I)^{−1}]^∧_{(p,I)}` (affected) | the ℤ[√−5] pair | `δ(18) = −2·3·17·19` inverts 3, so the completion is 0 and has no map to R ≠ 0 | false under the old text, restored by the new one (hypothesis of akn-delta Rem. 2.3, line 311) |
| §8.3 agreement property (affected, sampled) | akn-delta Def. 9.2, (\$) and Prop. 9.15 | Def. 9.2 (line 1844) says "pre-prismatic as exhibited by an ideal I"; prism replacement line 1851; (\$) line 1991; Prop. 9.15 line 2010 | README's wording fits the new definition |
| `ncard_cuspTruncationSet` (unchanged) | (a, b, r) = (2, 3, 0) | S = {1, 2, 3, 4, 6}; `2·5 + 2 = 12 = 3·4 + 0` | holds |
| `ncard_cuspCoprimeSet` (unchanged) | (2, 3, 0) | T = {1}; `2·1 = 1·1·2` | holds |
| `card_noCyclicRepetition` (unchanged) | (d, m) = (3, 2), (3, 1), (0, 1) | 6 words vs `2² + 2 = 6`; 0 vs `2 − 2 = 0`; 0 vs `−1 + 1 = 0` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.1 | PrismaticCohomology §§0.55–0.56 | yes, `main` (heading of 0.55, label of 0.56) | yes: free and cofree δ-rings | unchanged; the changed sentence applies δ only on A′ |
| §8.1 | PrismaticCohomology §§0.73–0.76 | yes, `main` | yes: prisms and their maps, Breuil–Kisin prism | unchanged; used by the replacement sentence |
| §8.1 | DerivedDeRhamCohomology Layer 5 | yes, `main` | yes: cotangent complex and Tor-amplitude | unchanged; not used by the changed sentence |

Downstream use: the agreement property of §8.3 on relatively qrsp pairs, 4 clauses:
- relatively qrsp pair → §8.1, with the new definition;
- chosen prism (A′, I) → §8.1 replacement sentence (akn-delta Remark 2.3);
- `Δ_{R/A′}` → PrismaticCohomology §§2.1–2.13;
- naturality in the choice → §8.3.

- Source locators checked against the text:
  - akn-delta Definition 2.2, §1.1 with Definitions 9.1–9.2, Remark 2.3, and §9 after Definition 9.2, for §8.1;
  - the agreement axiom (\$) and Proposition 9.15, for §8.3.
- Seeded sample: of the fifteen sampled targets, §8.1 is changed and §8.3 is affected. Both were checked (rows above); the other thirteen lie in untouched, unaffected text.
- Library: no declaration for δ-pairs or pre-prismatic pairs in the pinned Mathlib or Tau Ceti (searched by object).
- Fingerprints: §8.1 is recorded as `strengthened`, and the check reads it the same way. That is right: the new definition refuses the ℤ[√−5] pair the old one accepted.
- Automatic checks: all pass at this head, the targeted build included. They note one inherited gap (C01) and a bare `import Mathlib` (no remark). Dependency check: `depcheck: 160 roadmaps, 1132 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 56b665dd031e`.
- Elaboration: `Suggested.lean` gives three `sorry` warnings (lines 63, 71, 79) and nothing else. The file is unchanged since the merge base.
- Outside the folder: only the pull request's own fingerprint record.
- Pull request text: the title and description were read against the head. "One sentence is added", "Nothing else in 8.1 changes", "`Suggested.lean` … is unchanged" and the `strengthened` record all agree with the diff. The example and the generator argument check out (rows above). No sentence is contradicted.
- Filed text: none found.

Overlap check: read RefinedTraceMethods, PrismaticCohomologyPartIII and PrismaticCohomology (`main`), and this README at the head of the one other open pull request that carries it (identical to `main`, merges cleanly). Pre-prismatic δ-pairs in the sense of akn-delta are owned here alone. The "δ-pairs" of PrismaticCohomology §0.73 and PrismaticCohomologyPartII are pairs of a ring and an ideal, a different object. Nothing shared.

Source independence: changed passages only. 2 passages were compared with 1 source (akn-delta Definition 2.2). The only shared run is "an invertible ideal I" (4 words, forced). The largest share is akn24, 52 of about 237 locator mentions. Contents were not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 5–7 and 9 are the computations of Hesselholt (2005), Speirs (2019), Hesselholt–Nikolaus (2019), Riggenbach (2022) and Antieau–Krause–Nikolaus (2024). The changed §8.1 is the input category of Antieau–Krause–Nikolaus's prismatic cohomology relative to δ-rings (2023), used by akn24. Rests on the README summary and References, and on akn-delta §§2, 9.

Scope: mainstream mathematics — the headline targets rest on hn-cusp (Contemp. Math. 749, AMS, 2020), hesselholt-axes (Nagoya Math. J. 185, 2007) and speirs-trunc (Adv. Math., per its arXiv listing). Venues checked on publisher, author and arXiv pages. The change is a correction adding no target; no cited author is the pull request's author.

## Not verifiable

- larsen-mixed and bach-hypersurfaces (§2.6): settled as uncertified; the change does not touch them.
- speirs-trunc: only the arXiv listing's "to appear in Advances in Mathematics" was seen; volume and pages were not confirmed.

## Source issues

- **Misprint** in akn-delta at Definition 2.2, p. 8: the source says δ(d) must map to a unit of the p-completion of R, where d is a generator of I on an open; it should say the p-completed localization of R on that open; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
