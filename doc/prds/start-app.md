# Run the gherkin app

> **Document Status:** In progress
> **Last Updated:** [09-12-2026] 

---

## Executive Summary

**Product Name:** Start the gherkin app using cli.

**Problem Statement:**

The project will be used as cli tool. The basic cli interface should be implemented.

**Proposed Solution:**

The best approach is using `OptionParser` class from the ruby standard library. It's a generic and very simple approach to support the basic cli interface and cli params.

**Acceptance Criteria:**
- The app is executed and can print all given params.
- The app should support cli arguments (aka params, explained below).
- The app supports default values for some params.
- Unit tests pass.
- Linter does not show any errors.

---

## Goals & Success Criteria

### User Goals
1. User should be able to run the app with next params: `url`, `feature`, `provider` (optional), `model` (optional), `api_key` (can be read from env).
2. The params `provider` and `model` should have a default values (`openrouter` and `nvidia/nemotron-3-ultra-550b-a55b:free`).

### Non-Goals (Out of Scope)
- Any other logic is out scope in this release.
- The app should not read features, request pages or make requests to llm.

---

## Use Cases

### Key Use Cases

#### Use Case 1: Start the app with default params
**Actor:** developer / qa engineer
**Preconditions:** nothing 
**Flow:**
1. User run `gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" --feature="features/check_title.feature" --api_key="openrouter-api-key"`
2. System prints all params in stdout (include `provider` and `model`).

**Expected Outcome:**
```bash
url: "https://www.selenium.dev/selenium/web/web-form.html"
feature: "features/check_title.feature"
api_key: "openrouter-api-key"
provider: "openrouter"
model: "nvidia/nemotron-3-ultra-550b:a55b:free"
```

#### Use Case 2: Pass an api key via env
**Actor:** developer / qa engineer
**Preconditions:** add api key to env: `export GHERKIN_API_KEY="openrouter-api-key"`.
**Flow**:
1. User run `gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" --feature="features/check_title.feature"`
2. System prints all params to stdout (include `provider` and `model`).

**Expected Outcome:** output has string:
```bash
url: "https://www.selenium.dev/selenium/web/web-form.html"
feature: "features/check_title.feature"
api_key: "openrouter-api-key"
provider: "openrouter"
model: "nvidia/nemotron-3-ultra-550b:a55b:free"
```

### Use Case 3: Define provder and model params explicitly
**Actor:** developer / qa engineer
**Preconditions:** nothing
**Flow:**
1. User run `gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" --feature="features/check_title.feature" --api_key="openrouter-api-key" --provider="openrouter" --model="nvidia/nemotron-3-ultra-550b:a55b:free"`
2. System prints all params to stdout.

**Expected Outcome:** output has string:
```bash
url:
```
```bash
url: "https://www.selenium.dev/selenium/web/web-form.html"
feature: "features/check_title.feature"
api_key: "openrouter-api-key"
provider: "openrouter"
model: "nvidia/nemotron-3-ultra-550b:a55b:free"
```

### Use Case 4: URL param is omitted
**Actor:** developer / qa engineer
**Preconditions:** nothing
**Flow:**
1. User runs `gherkin --feature="features/check_title.feature" --api_key="openrouter-api-key"`
2. The systems prints error to stderr.

**Expected Outcome:** output has string:
```bash
Param url is missed
```

### Use Case 5: feature param is omitted
**Actor:** developer / qa engineer
**Precondition:** nothing
**Flow:**
1. The user runs `gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" --api_key="openrouter-api-key"`
2. The system prints error to stderr.

**Expected Outcome:** output has a string:
```bash
Param feature is missed
```

### Use Case 6: api_key param is omitted
**Actor:** developer / qa engineer
**Precondition:** nothing
**Flow:**
1. The user runs `gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" --feature="features/check_title.feature"`
2. The system prints error to stderr.

**Expected Outcome:** output has a string:
```bash
Param api_key is missed
```

---

## User Experience & Design

### User Flow Diagram
![sequence](https://github.com/nav-mike/gherkin/blob/main/doc/sequence.png "sequence diagram")

---

## Technical Specifications

### System Architecture

One file `lib/gherkin.rb` with all new logic. `bin/gherkin` like main executable file.

### Data Model

File for storing config: `lib/config.rb`

### Support & Documentation
- **User Documentation:** update `README.md` with example of running the app.
