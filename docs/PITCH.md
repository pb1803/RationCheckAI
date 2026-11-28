# RationCheck AI — Round 2 pitch

## Problem
Ration beneficiaries may have difficulty interpreting entitlements and receipts, especially when written interfaces or intermediaries are barriers.

## Users
Start with Maharashtra PHH and AAY households. Hindi, Marathi and English voice interactions. Pilot goal: 100 households, with consent-based evaluation.

## Core workflow
Speak about the ration transaction → confirm card category, month, eligible members and quantities → compare verified base rules with reported receipt and received quantities → speak the result → correct and reconfirm → generate self-reported PDF statement.

## Dependencies
Flutter, native device/browser speech recognition and TTS, curated Maharashtra NFSA base entitlement rules, PDF SDK. No mandatory secret keys or login. Speech support can require network and installed language packs. No live government API or independently verified receipt.

## Impact and risks
Proposed targets: 90% independent voice completion, 95% critical field extraction and 100% validated deterministic calculations, median verification under 60 seconds. Not yet measured. Main risks: outdated rules and misrecognition; mitigate with explicit confirmation and source links. Partial collection is not a monthly shortfall. No automatic accusation or complaint.

## Launch plan
Validate with real consenting users in Maharashtra, improve speech and rule coverage, work with local assistance organizations, then expand to other states after verifying rules and languages. Essential access remains free in the proposed model.
