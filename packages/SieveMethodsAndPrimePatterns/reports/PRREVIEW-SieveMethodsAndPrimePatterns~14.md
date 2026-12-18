# Review of SieveMethodsAndPrimePatterns (pull request #7214 at e93baed)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f50dae0`. The checks covered the new two-sentence paragraph in §2.4, the sections of PrimeDetectingSieves it cites, every other section of this README that could state either identity, and the supplier direction. The paragraph is true. No section of this README states Heath-Brown's or Buchstab's identity. PrimeDetectingSieves states them, at this head, in §0.3 and §0.2, in the order the sentence gives. The tools do not read the sentence as a supplier edge, so it creates no cycle with PrimeDetectingSieves, which takes §1.2 from this roadmap. Accepted with no findings and two format notes, neither blocking. One question for the human reviewers is carried over from the earlier review: two sources are cited in untouched text with no recorded copy.

## N01 — The new statement of where these identities belong appears only in §2.4
The section Scope and ownership (line 4168) says that this roadmap "also owns Vaughan's identity" but does not name PrimeDetectingSieves, so a reader looking up ownership there will not learn where these two identities live. The author could add one clause there, for example "Heath-Brown's identity and Buchstab's identity for sifted sums belong to PrimeDetectingSieves §§0.3 and 0.2", and keep the sentence at line 1927 or drop it.

## N02 — Downstream consumers does not list PrimeDetectingSieves
PrimeDetectingSieves, which this pull request adds, takes `SieveBrun.fundamental_estimate` (§1.2) in its §§1.4 and 3.2, and lists it among its supplier contracts. A bullet such as "PrimeDetectingSieves: Brun's fundamental estimate `SieveBrun.fundamental_estimate` (§1.2)" under Downstream consumers (lines 4008–4020) would record this.

## Verified sound

Previous findings: the review of 66e58fc had none, so there is nothing to repair.

**Adversarial table** (the diff changes no statement. The rows are for the identity the new sentence says this subsection states, for the two statements it cites, and for its claim that neither is restated).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.4 Vaughan's identity with boundary term, `SieveVaughan.vaughan_identity` | (U,V,n) = (2,3,30), (2,2,2); every 0≤U,V≤7 with 1≤n≤199 | 0 = Λ(30); log 2 = Λ(2), carried by the boundary term 1_{n≤V}Λ(n); 12 736 triples, 0 failures at 10⁻⁹ | holds |
| PrimeDetectingSieves §0.3 Heath-Brown's identity, cited | (K,z,n) = (2,2,4), (3,2,8), (2,3,9); every 1≤K≤3, 1≤z≤7, 1≤n≤z^K | both sides log 2, log 2, log 3; 952 cases, 0 failures | holds; an identity for Λ, as the sentence's first clause frames it |
| PrimeDetectingSieves §0.2 Buchstab's identity, cited | w = 1_[1,30], d=1, z₁=2, z₂=6; 200 random real weights on [1,X], X≤120, d≤5, real z₁≤z₂ | 8 = 30 − 15 − 5 − 2; 200 cases, 0 failures | holds in its convention p ≥ z |
| "not restated here" | README searched for Buchstab, Heath-Brown's identity and sifted-sum recursions; §5.2 read | 0 statements of either identity; §5.2's Rosser brackets are stated without Buchstab's identity | true |

**Citations of the changed section**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4, paragraph at line 1927 | PrimeDetectingSieves §0.3 | yes, at this head (`TauCetiRoadmap/PrimeDetectingSieves/README.md`, "0.3 Heath-Brown's identity") | yes: Heath-Brown's identity for Λ, with its companion for μ | a pointer, not a supplier: no statement of §2.4 uses it |
| §2.4, paragraph at line 1927 | PrimeDetectingSieves §0.2 | yes, at this head ("0.2 Buchstab's identity") | yes: the one-step and iterated Buchstab identity for S(w; d, z) | a pointer, not a supplier |

- The change is one paragraph of two sentences after the opening paragraph of §2.4 (README line 1927). It adds, removes or renumbers no heading, layer, item, Check or Lean declaration. The six layers of the README at the merge base stand under their ids and titles.
- Dependency check: `depcheck: 43 roadmaps, 147 edges, 0 problem(s)`, against main and again against this head's tree. There is no UPWARD, CYCLE or `moved:` line. PrimeDetectingSieves cites this roadmap's §1.2, and the new sentence adds no edge back.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean` exits 0 with 43 `declaration uses sorry` warnings and nothing else. The file is unchanged since the merge base.
- Automatic checks rerun on this head: every check passed except the one set aside below. The bare `import Mathlib` note is about form and is not raised.
- Ownership, searched by object over main and the 416 open heads: only PrimeDetectingSieves states Heath-Brown's identity, and only PrimeDetectingSieves states Buchstab's identity. ExplicitCharacterSumsAndSieves (main, README line 1605) mentions Buchstab's identity only while describing an outside development, which it assigns to this roadmap's §5.2. That section states the Rosser brackets but not the identity.
- Source text: KED-ANT-18 §18.2, display (18.2.1), at KED-ANT-18 line 510, was opened again. The new paragraph carries no locator and shares no wording with it.
- Pull request text: the description's sentences "adds one boundary paragraph to `SieveMethodsAndPrimePatterns`" and "§2.4 gains a paragraph saying that Heath-Brown's identity and Buchstab's identity for sifted sums are stated in `PrimeDetectingSieves`" match the head. The description also records that this roadmap is revised. No supplier of this roadmap is added or dropped.
- Seeded sample: none of the 15 sampled targets lies in the changed passage or is affected by it, so none was read again. The downstream-use check is for full reviews and was not repeated.

Overlap check: read AnalyticNumberTheoryPartI, ExplicitCharacterSumsAndSieves, ProbabilisticAndMetricNumberTheory. Objects the change names: Heath-Brown's identity and Buchstab's identity for sifted sums are owned by PrimeDetectingSieves (§§0.3, 0.2) and stated nowhere else on main or at an open head. Vaughan's identity is owned by this roadmap (§2.4), and PrimeDetectingSieves lists it as not owned there. The three roadmaps read share none of these. The open pull request that also changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage compared with 1 source (KED-ANT-18 §18.2), none shared; largest share MAYNARD-2015, 35 of 254 locators; the arrangement was not compared again, because no layer was added, removed or reordered.

Research link: Layer 3 is the Bombieri–Vinogradov theorem, Layer 4 is Maynard's bounded gaps (Maynard 2015) and Layer 5 is Chen's theorem (Chen 1973), joint spins (Friedlander–Iwaniec–Mazur–Rubin 2013; Koymans–Milovic 2021) and affine saturation (Bourgain–Gamburd–Sarnak 2010). CircleMethodThreePrimes uses Vaughan's identity, and PrimeDetectingSieves uses Brun's estimate. This rests on the README's summary and references, and on MAYNARD-2015 §1.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources include Maynard, Annals of Mathematics 181 (2015), and Iwaniec, Acta Arithmetica 36 (1980); both venues were verified on the first page of the cached texts. Bombieri's large-sieve note (Acta Arithmetica 18, 1971) was verified the same way.

## Not verifiable

- DAVENPORT-51 and LANG-WEIL-54 (untouched text): cited by locator in the README, with no entry in the manifest and no legal copy found in an earlier round; they were not requested again.
- Settled and cited by locator: FIMR-ERRATUM-2015, BGS-10, DFI-1997 and SCHNEIDER-11 (uncertified); CHEN-73-CN, HR-SIEVE, HR-1974, RICHERT-1969, KM-16RANK-published and KM-KERNEL-PUBLISHED (waived).
- The source locators in PrimeDetectingSieves §§0.2–0.3 (Heath-Brown 1982, Lemma 1; Iwaniec–Kowalski, Proposition 13.3) belong to that roadmap's own review and were not opened here.

Automatic checks set aside as false positives: the check for changes outside the folder lists the six files of the two roadmap folders this pull request adds, DigitalFunctionsAndPrimes and PrimeDetectingSieves, because each has a new `metadata.toml`. They are the pull request's own new roadmaps, not supplier additions to another roadmap.

## Source issues

- none

## For the human reviewers

- **Licence** (untouched text, carried over): DAVENPORT-51 and LANG-WEIL-54 are cited by locator in `TauCetiRoadmap/SieveMethodsAndPrimePatterns/README.md`, but have no `sources.toml` entry and no legal copy was found. A ruling is pending: waive them, or name a legal copy.
