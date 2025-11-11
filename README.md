# RN Screen Demo

iOS app with React Native integration featuring React Navigation and native screen navigation.

## Overview

This app demonstrates:
- React Native integration into an existing iOS app
- React Navigation (@react-navigation/native-stack) for RN screen navigation
- Navigation from React Native screens to native iOS screens
- Navigation from native iOS screens to React Native screens

## Architecture

### Native Side (iOS)
- **ViewController**: The initial native screen with a button to launch React Native
- **ReactNativeViewController**: Hosts the React Native app
- **NativeDetailViewController**: A native screen that can be navigated to from React Native
- **NavigationBridge**: Native module that handles navigation from RN to native screens
- **AppDelegate**: Conforms to `RCTBridgeDelegate` and provides the JS bundle URL

### React Native Side (JavaScript)
- **index.js**: Entry point that registers the "RNScreenDemo" component
- **App.js**: Main React Native app with React Navigation stack navigator
  - **HomeScreen**: Initial RN screen with buttons to navigate to RN Details or Native screen
  - **DetailsScreen**: Second RN screen with similar navigation options

## Setup

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Install iOS dependencies:**
   ```bash
   RCT_USE_RN_DEP=1 RCT_USE_PREBUILT_RNCORE=1 pod install
   ```

## Running the App

### Start Metro Bundler
In the project root:
```bash
npx react-native start
```

### Run on iOS
Open the workspace in Xcode:
```bash
open rn-screen-demo.xcworkspace
```

Then build and run from Xcode, or use:
```bash
npx react-native run-ios
```

## Navigation Flow

1. App starts with native **ViewController** (Native Home)
2. Tap "Launch React Native Screen" → Opens **ReactNativeViewController** with RN content
3. In React Native:
   - Tap "Go to Details (RN Screen)" → Navigate to another RN screen
   - Tap "Go to Native Screen" → Opens **NativeDetailViewController** (native iOS)
4. Use native navigation bar back button to return

## Technologies

- **React Native**: 0.82.1
- **React**: 19.0.0
- **React Navigation**: @react-navigation/native & @react-navigation/native-stack
- **iOS Platform**: 15.1+
- **CocoaPods**: For iOS dependency management
- **Hermes**: Enabled for better performance

## Project Structure

```
rn-screen-demo/
├── rn-screen-demo/              # iOS native app
│   ├── AppDelegate.h/m          # React Native bridge setup
│   ├── ViewController.h/m       # Initial native screen
│   ├── ReactNativeViewController.h/m  # RN container
│   ├── NativeDetailViewController.h/m # Native detail screen
│   ├── NavigationBridge.h/m     # Native module for navigation
│   └── Info.plist              # App configuration
├── App.js                       # React Native main component
├── index.js                     # RN entry point
├── package.json                 # NPM dependencies
├── Podfile                      # CocoaPods dependencies
└── README.md                    # This file
```

## Key Implementation Details

### React Native Bridge Setup
The AppDelegate implements `RCTBridgeDelegate` and provides the JS bundle URL for dev/production.

### Native Module (NavigationBridge)
Exposes `navigateToNative()` method to JavaScript, which pushes a native view controller onto the navigation stack.

### React Native View Controller
Creates an RCTBridge and RCTRootView to host the React Native content with the module name "RNScreenDemo".

## Notes

- The app uses React Native's New Architecture (enabled in Info.plist)
- Metro bundler must be running for development builds
- Navigation uses native UINavigationController for seamless transitions
- App Transport Security is configured to allow localhost connections for Metro
