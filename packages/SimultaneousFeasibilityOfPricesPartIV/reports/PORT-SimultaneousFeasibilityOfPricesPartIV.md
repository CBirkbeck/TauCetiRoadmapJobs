# PORT-SimultaneousFeasibilityOfPricesPartIV

Port of the accepted package `packages/SimultaneousFeasibilityOfPricesPartIV` into the roadmap folder `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/` (`README.md`, `Suggested.lean`, `metadata.toml`).

- Branch: `roadmap/simultaneous-feasibility-of-prices-part-iv`, from `bcb75a8`.
- Head commit: `9e15a1be1ff36abbad407def8383b14793669e63` ("SimultaneousFeasibilityOfPricesPartIV: roadmap (README, Suggested.lean, metadata)").
- Build (`lake build TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIV.Suggested`): `Build completed successfully (380 jobs).` Warnings: 0. The file declares nothing, so there is no `sorry` warning either.
- Gate: `gate SimultaneousFeasibilityOfPricesPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- Fingerprints: `check_fingerprint_changes.py --base origin/main` reports 0 sections changed. The roadmap is new, so no entry is needed. Run against the local `main` ref, which is stale, the script lists unrelated roadmaps; that is not this change.

## Draft pull request body

The roadmap serves three end goals, each reached by formal assemblies in the openai/math collection from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies go through the realization theorem of SimultaneousArithmeticRealizationPartV, which applies the inventory theorem of SimultaneousFeasibilityOfPricesPartII to the wallet bank of a ready expedition. This Part IV builds that bank. For every environment, palette and expedition, if the expedition is ready, the wallets of its states form a wallet bank for its extra laws. The bank's three moves are proved at every state. Peeling a block off a state leaves a state, and the joint cold price bounds the price of the first block plus the price of the second after the peel. Producing mints n ≥ 2 linear sibling copies of the kernel or the image of a bundle with a production press. Executing makes one split with an armed split that uses a fresh fuel seat and a dummy, and bounds the discrepancy after it. Along the way the roadmap proves a data-processing bound for trace prices along any homomorphism of abelian groups. All statements concern limiting prices of tests on traces and hold for an arbitrary number field.

## Roadmaps this one depends on that are still pull requests

- On *Needs:* lines (read by the dependency and section checks): SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV.
- Cited in the text, in the Dependencies paragraphs and under `## Exact supplier contracts`, but on no *Needs:* line: SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts. Neither is a pull request. Both exist only as board designs (see Unresolved).
- Named for comparison or as consumers only, so not dependencies: PressureLawsAndTaggedPacketsPartV, EntropyAndSourceCoding (on main), ActivationOfProjectedProductsPartIV (disambiguation only), SimultaneousFeasibilityOfPricesPartII, SimultaneousArithmeticRealizationPartIV and SimultaneousArithmeticRealizationPartV, plus the three end goals.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form. It states nothing, and its module docstring names the five headline theorems (5.20, 1.2(a), 3.12(f), 4.19(d), 2.4(c)), each with the carriers it lacks at the pins: traces, limiting prices, bids and the entropy at a foot; wallets and wallet banks; expeditions, stages and cuts. I re-checked that verdict against the pins: no trace, test with depths, wallet or expedition exists in the pinned Mathlib or Tau Ceti. The file is kept byte for byte. Its one import, `Mathlib.Algebra.Group.Hom.Defs`, exists at the pin, and the module builds. With no declaration there is nothing to `#check @`, so the scratch comparison of elaborated types was vacuous and changed nothing.

## Supplier replacements and duplication removals

None.

- **Mathlib names, checked at the pin.** `AddMonoidHom` is at Mathlib/Algebra/Group/Hom/Defs.lean:145. `map_div` (line 469) carries `to_additive`, which generates `map_sub`. `Finset.prod_le_prod` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean:121) is the ordered-monoid lemma, and its additive form is `Finset.sum_le_sum`. The README's contract lines are correct at this pin.
- **Duplication sweep by object**, over main and the open roadmap pull requests at their heads (`roadmaps grep -i --readme-only`):
  - "armed split", "production press", "peel cut", "anchored bid" and "comparison triple" match nothing.
  - "Wallet bank" and "ready expedition" match only SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII and SimultaneousArithmeticRealizationPartIV. All three leave the bank of a ready expedition to this roadmap ("in the section that family numbers 20"). Part II's §0.12(e) defines the bank as a structure, and its §5.17(e) consumes it.
  - "Secant" matches only unrelated or Part III text.
  - "Data processing":
    - SimultaneousArithmeticRealizationPartIV §1.1(d) is a start-trace instance and cites this roadmap's §2.4(c) as its supplier.
    - SimultaneousFeasibilityOfPricesPartII §0.10(e) concerns fares of tables on contexts, a different object.
    - PressureLawsAndTaggedPacketsPartV and the hits on main are Shannon-entropy statements, named in 2.4 for comparison only.
- **Scope and ownership of the closest roadmaps** (SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV): nothing is owned twice.
- **Ownership against open pull requests** was checked against all 122 listed heads through the tools above.
- **Overlap report:** no pull request changes this roadmap, no cited id is dropped, and there is no second copy.

## Small corrections made in the port

1. **REV-PKG N03, applied.** The symbol Ω appeared once, in 2.4(c), and was never introduced. The Conventions bullet "Tests and traces" now says that a signal valued in F is a map Ω → F out of the symbol space Ω of the environment (ActivationOfProjectedProducts §1.1). SimultaneousFeasibilityOfPricesPartIII's Conventions place Ω in ActivationOfProjectedProducts §§1.1–1.2, and the AOPP target puts "the symbol space Ω" in filed §1, the family's §1.1.
2. **Clarity fix in the paragraph after 5.20.** It said readiness clause (1) fixes every weight at 1/[K : ℚ] "for the field K of the environment". In this README K is also the shape of K × I. The sentence now reads "for the number field K of the environment (a field, not the shape K of K × I)". The mathematics is unchanged; SimultaneousFeasibilityOfPricesPartIII §2.6(1) states the clause with the same K.

The other remarks of the accepted review (C01, N01, N02) and of the two red-team rounds were already applied in the package README (FIX-RT~1, FIX-RT~2). I confirmed they are present:
- the Part III sections are on the *Needs:* lines;
- `moving` is in the Locators line of 3.10;
- the comparison in 2.4 names "the second statement of the section *Entropy of products of independent labels in groups*".

The README was already in the upstream order (Summary, Conventions, Layers 1–5, Comparison with the manuscript, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no reordering was needed. Its Summary opens with the end goal and the chain to it. `metadata.toml` is `topic = "math.NT"` and `core = true` (number theory, a core area), the same as Part III.

## Unresolved

- **Two base suppliers have no text in the repository.** SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts are cited throughout:
  - in the routes;
  - in each layer's Dependencies paragraph;
  - under `### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices` and `### From TauCetiRoadmap.ActivationOfProjectedProducts`.

  Neither is on main or in an open pull request; both are board designs. `roadmaps resolve` reports them at README lines 34 and 35. SimultaneousFeasibilityOfPrices is in the merge order (line 550, before this roadmap) and in this brief's list of permitted suppliers. ActivationOfProjectedProducts is in neither. The accepted package keeps these citations off the *Needs:* lines (Conventions, "Needs lines and Dependencies"), so the dependency and section checks see no edge to them. The accepted review passed this to the human reviewers as a question of order, and a port does not re-plan, so the citations are carried as accepted.

  When the two roadmaps are filed, their section ids must match the family numbering listed in this README's Conventions ("The suppliers' numbering"). The citations then need re-verifying, and they could move onto the *Needs:* lines.

  Note for the worker: SimultaneousFeasibilityOfPricesPartII (open, merge order 604) states much of the base's material in its own Layer 0, "each naming the layer of that roadmap in which it belongs". Its §0.12, for example, holds Production, Execution, the twelve laws and the wallet bank, which match what this README uses as SimultaneousFeasibilityOfPrices §3.12. Part II comes later in the merge order than this roadmap (552), so it cannot be cited here as a supplier.
- **Questions the accepted review passed to humans, unchanged.**
  - Scope: headline 2.4(c), data processing for an arbitrary homomorphism, is the roadmap's own generalisation of the library's case φ = right, with no refereed source.
  - Licence: both sources are machine-written and unrefereed, under Apache-2.0.
- **Section tags.** None exist and none were added. A new unit gets its tag from the repository's tool.

## Dependency check

    depcheck: 128 roadmaps, 604 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against bcb75a8b0bb9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations on the *Needs:* lines, resolved at the heads

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.3, 2.4, 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, `### 1.6 Reads, tests and recoverability` at 4300cfd | yes | reads, tests, the order ≤, pull-backs |
| 1.2, 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at 9924448 | yes | clause (o): transitivity; S + T ≤ U iff S ≤ U and T ≤ U; exact(d, f) ≤ exact(e, f) for d ≤ e; a test pulled back along a constant map is ≤ every test |
| 1.1–5.20 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.5, 2.6, 2.7, 3.8, 3.9, 3.10, 4.11, 4.12, 4.13, 5.14, 5.15 | yes, every heading at cd8f9a2 | yes | readiness clauses (1)–(16) of §2.6 read; (1), (3) and (5) as this README uses them |

## Adversarial pass

My own instances and values, for the headlines, the two statements I edited and a sample of the rest.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, the scale | J = l = 10⁶; J = l = 2·10⁶ with L = l³², G = L³², M = G⁶⁴ | M ≥ J^65536 and M ≤ 2^J need 65536·log₂J ≤ J: at 10⁶, 1.306·10⁶ > 10⁶ (not admissible); at 2·10⁶, 1.372·10⁶ ≤ 2·10⁶ (admissible). There G ≥ l¹⁰²⁴ ≥ 21·l² = 8.4·10¹³ ≥ 26 | the scale is nonempty; the stated consequences hold | none (the scale is SimultaneousFeasibilityOfPrices §1.5's) |
| Conventions, Ω (edited) | 2.4(c) with x, y : Ω → F constant | H_τ(G; const) = 0 on both sides. Every bid p of A + x@(−1) + (φ∘x)@0 is ≥ −H_τ(G; x) = 0 (Check of 2.4), so the conclusion 0 ≤ 0 + p holds | consistent | N03 applied |
| 2.4(c), Shannon counterpart | ℤ/4, X and Y independent and uniform on {0, 1}, φ = reduction mod 2 | H(X − Y) = 1.5 bits, H(φ(X − Y)) = 1, H(X) = 1, H(φ(X)) = 1: 1 + 1 = 2 ≤ 1.5 + 1 = 2.5 | holds | none |
| 2.4(c), φ = 0 at a start trace | s = {r}, e(r) = log 2 | bid −0.693147; conclusion 0.693147 ≤ H_τ(G; x − y) | holds (Check of 2.4) | none |
| 1.1(b), sign of the charge | t = 1, Y = hold; one-ticket peel cut with wrate 1, werr 0.01 | p(hold) = 0 = charge − charge; the + t·charge variant gives 0 ≤ 2·(−0.99) = −1.98 | variant refuted | none |
| 2.3(b) | a = {t, t′}, d = 0.5, (wrate, werr) = (2, 0.1) and (1, 0.2) | bid 0.5·2 + 0.1 + 0.5·1 + 0.2 = 1.8; a = ∅ gives 0 | consistent with the one-ticket Check | none |
| 2.5(c), (d) | wr = 1, we = 0.1, fee = 0.01 | (c): 2·1.1 + (−0.9) + 0.07 = 1.37 = 1 + 0.3 + 0.07; (d): 1.37 + (−0.9 + h) = h + 0.47 = h + 4·0.1 + 0.07 | match | none |
| 3.6(d) | n = 3, cold A = 1, cold A³ = 2.5 | loss = max(0, 1 + 2 − 2.5) = 0.5; bound 2.5 − 1 + 0.5 = 2 ≥ cold A + cold A¹ = 2 | holds, with equality | none |
| 3.7(b) | G = 26, loss = 0.5, we = 0.1, dust = 10⁻⁹ | fines = 15.6 (to 7 digits); loss + 5we + dust = 1.0 ≤ 15.6 | holds | none |
| 3.10(c) | kernel d = −1, wr = 1, we = 0.1, b = 0.4; image d = 0.5, score = 0.3 | kernel −1 + 0.1 + 0.8 = −0.1 ≤ 0.4 − 0.6 + 0.2 = 0.0; image −1 + 0.1 + 0.6 = −0.3 ≤ 0.3 + 0.2 + 0.2 = 0.7 | holds | none |
| 3.12(c), public vs live | y = c constant; y only live, with x = 0 | H(x + c) = H(x) both ways; the live variant gives H(G; y) ≤ H(G; 0) = 0 | public is needed | none |
| 4.15(b) | vol I = 0; vol I = 1 | excess 8dust ≤ 16dust; 8dust + 2/G⁶⁴ ≤ 16dust + 16/G⁶⁴ | holds | none |
| 4.16(d) budget | d = 1 and d = −1 | 16fee + 6dust ≤ 22fee ≤ G·fee; 16fee + 4dust ≤ 20fee | holds since G ≥ 26 | none |
| 4.17(d) | l = B = 2·10⁶ | 21·l·B = 8.4·10¹³ ≤ G | holds | none |
| 4.19(c), (d) | we(b) = 0.1, fee = 0.01, G = 26; negative control we(a) = −1 | 0.36 ≤ 26·0.11 = 2.86; with we(a) = −1 the right side is 26·(−0.89) < 0.36, so 2.3(a) is needed | holds under 2.3(a) | none |
| 4.19(d) against Execution | Part II §0.12(c), where the base's Execution is stated | Execution mints (K × I, s) as a hero with rate wr(a), err ≤ we(a) + G·fee(vol) and spent′ ≤ spent + bill(a) − rebate_B(a) + G·fee(vol); 4.13 gives rate wr(a), error we(a) + purse, and 4.19(c) the spent bound with purse = G·fee(vol(K × I)) | match; the Summary's "hero stamp" follows from Execution | none |
| 3.12(f) against Production | the same §0.12(b) | the press stamp has error = fines, rate b or wr(a) − b, and the three bounds of 3.12(d) | match | none |
| 5.20 | ht(y) = 0 and 1 | spent of the empty state is 0 and 1 | readiness clause (5) is needed | none |
| Paragraph after 5.20 (edited) | Part III §2.6(1) | wt(v) = 1/[K : ℚ], K the number field of E | the reworded sentence states the same clause | clarity fix |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary; Conventions ("Sources and statuses", "The family", "Standing data", "Tests and traces", "Stages", "Draws", "Cuts", "Wallet bookkeeping", "Words with other meanings"); Scope and ownership; Exact supplier contracts | reworded. Citations follow the family numbering: "Part I §n" is SimultaneousFeasibilityOfPrices, "Part III §n" SimultaneousFeasibilityOfPricesPartIII and "AOP I §n" ActivationOfProjectedProducts, each at the id given in Conventions, "The suppliers' numbering". PressureLawsAndTaggedPackets §2(a) follows that roadmap's text to its §1.6, where tests and their order now stand |
| §1 | 1.1 | same (reworded) |
| §2 | 1.2 | same (reworded) |
| §3 | 2.3 | reworded. Clause (a) is carried as `cited: SimultaneousFeasibilityOfPrices §5.18(f)`, which states werr ≥ 0 and we ≥ 0 with the same content |
| §4 | 2.4 | same for (a) and (b). Clause (c), the general homomorphism, is added beside (a), which is stated to be its case φ = right |
| §5 | 2.5 | same |
| §6 | 3.6 | same; API bullets added |
| §7 | 3.7 | same ("error" written as fines) |
| §8 | 3.8 | same |
| §9 | 3.9 | reworded (the title says "switches", the word the statement uses) |
| §10 | 3.10 | same |
| §11 | 3.11 | same |
| §12 | 3.12 | same |
| §13 | 4.13 | same |
| §14 | 4.14 | same |
| §15 | 4.15 | same. Clause (a) is kept as a one-line corollary of SimultaneousFeasibilityOfPricesPartIII §4.13(a), as Scope and ownership says |
| §16 | 4.16 | same |
| §17 | 4.17 | same |
| §18 | 4.18 | same; API bullets added to (a) |
| §19 | 4.19 | same |
| §20 | 5.20 | same: statement, route and status as filed |
| §21 | Comparison with the manuscript | reworded; the six items carried |
| Why it matters for the library | Summary (first two sentences: the end goal and the chain through SimultaneousArithmeticRealizationPartV and SimultaneousFeasibilityOfPricesPartII); Downstream consumers | reworded |

Every status is carried as filed: "T1", "definitions and T1", and "proved in the collection's Lean development" where the filed text says so. No section is NOT CARRIED, and no section is `corrected:`.

## Beyond the filed text

- Clause 2.4(c), data processing for any homomorphism of abelian groups. The filed §4(a) is its case φ = right.
- The API bullets of 3.6 and 4.18(a).
- Every Check and Example.
- The paragraph after 5.20 on which clauses of readiness are used. This port adds to it the clarification that K is the number field.
- The Downstream consumers section.
- The Ω clause in the Conventions (this port).

## Doubts about the filed text

- None about the truth of a filed statement.
- The filed "Source" lines carry line ranges of the library files (for example IPC/Peel.lean:22–103). The README cites the files by path and declaration name instead, as the accepted package does. This is not a change of status.
- I did not open the formal library myself. The accepted review read all 29 files at commit 25d68c0 and found the filed statuses borne out.


Pull request: #8871 (roadmap/simultaneous-feasibility-of-prices-part-iv at 9e15a1b)
