# Engineering review and Round 2 readiness

## Findings from 1.0
- Fixed sequence/keyword rules were not an open dialogue; no model, no OCR, no source retrieval, no independent card explanation.
- Voice pause was 4 seconds; repeated TTS configuration increased delay.
- Missing iOS minimum deployment target caused CI failure.
- No measured physical-device accuracy, latency or user impact. Do not claim otherwise.

## 2.0 architecture
- Real native ML Kit OCR (Latin + Devanagari) for Android/iOS, Tesseract for Docker web. Raw OCR stays on device/session for mobile; browser image is sent to the local app server after consent, then discarded.
- Card fields are proposals, not government validation. No inference from color or ID; unknown and non-NFSA categories abstain.
- Multilingual local retrieval over official source-linked facts for entitlement, price, portability, services, category, grievances and partial collection. Optional local Ollama model adds generative conversation for unresolved queries and structured field proposals; explicit confirmation required. This is small lexical retrieval plus generation, not a vector database or a trained custom model.
- Deterministic base rules remain the authority for calculations; no automatic complaint or fraud claim.
- Shorter speech pause, cached TTS settings, optional hands-free mode and measured text processing latency (not speech latency).
- Android min SDK 24, iOS deployment 15.5 due to native OCR. iOS build remains unsigned.
- No API keys. For optional local model, run docker compose --profile ai up --build and allow model download. Open localhost:3000, enable model in settings. On mobile use a trusted HTTPS instance of the app server; no model endpoint is assumed or preconfigured. No actual external deployment has been made.

## Judging checklist
- [ ] Physical Android voice test in Hindi/Marathi/English, accents, mixed language and noise.
- [ ] Upload real or synthetic card photo with consent; verify fields against image; no fabricated card ID.
- [ ] Ask portability and correction questions during an audit; retain context.
- [ ] Test unresolved question with optional Ollama profile, confirm/reject model proposal.
- [ ] Verify partial collection safety and report share.
- [ ] Verify Docker fresh clone startup with no keys; measure model warm/cold latency separately.
- [ ] Confirm latest CI APK and iOS build results.
- [ ] Record genuine 3-minute demo, update pitch PDF with actual screenshots, submit once.

Limitations: no live government API, no full multi-state allocation engine, no PDF card ingestion, no model trained by the project, no verified real-device or citizen pilot measurements. Optional model can hallucinate; source-grounded suggestions are not official advice. Local FAQ mode remains bounded. The actual private organizer rubric is not available beyond dashboard requirements.