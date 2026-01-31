# KetoConverter Walkthrough

## Overview
We have built a premium **Recipe Conversion App** that transforms standard recipes into Keto-friendly versions using advanced "Kitchen Chemistry" logic.

## Key Features Implemented

### 1. Chemistry Engine (`ChemistryEngine.swift`)
The core brain of the app. It doesn't just swap text; it understands food science.
- **Moisture Balancing**: If you use Coconut Flour, it tells you to add extra eggs and liquid.
- **Texture Intelligence**: Suggests Powdered Erythritol for frostings to avoid grit.

### 2. Smart Parsing (`ParsingService.swift`)
Uses robust regex and logic to normalize "1 1/2 cups flour" into structured data:
- Amount: `1.5`
- Unit: `cup`
- Ingredient: `flour`

### 3. Glassmorphism UI (`DesignSystem.swift`)
A beautiful, modern interface using iOS 17 standards.
- **Glass Cards**: Floating elements with blurred backgrounds.
- **Adaptive Gradients**: UI themes itself based on usage.
- **Masonry Grid**: Pinterest-style layout for your recipe collection.

### 4. OCR & Vision (`OCRService.swift`)
- **Scan to Cook**: Instantly extract text from recipe cards or cookbooks using the camera.
- **Privacy First**: All processing happens on-device.

## How to Run
1. Open `KetoSwaps.xcodeproj` in Xcode.
2. Select the `KetoSwaps` target (iOS or macOS).
3. Run (Cmd+R).
4. Tap "+" -> "Scan Recipe" (in Simulator, use "Paste Text").

## Next Steps (Polishing)
- **PDF Export**: We need to implement the HTML-to-PDF renderer.
- **Scaling View**: The UI for adjusting servings.
