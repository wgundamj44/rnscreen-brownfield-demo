import React from 'react';
import { NavigationContainer } from '@react-navigation/native';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { View, Text, Button, StyleSheet, NativeModules } from 'react-native';

const Stack = createNativeStackNavigator();

const { NavigationBridge } = NativeModules;

function HomeScreen({ navigation }) {
  return (
    <View style={styles.container}>
      <Text style={styles.title}>React Native Home Screen</Text>
      <Text style={styles.subtitle}>Welcome to React Navigation!</Text>

      <View style={styles.buttonContainer}>
        <Button
          title="Go to Details (RN Screen)"
          onPress={() => navigation.navigate('Details')}
        />
      </View>

      <View style={styles.buttonContainer}>
        <Button
          title="Go to Native Screen"
          onPress={() => {
            if (NavigationBridge && NavigationBridge.navigateToNative) {
              NavigationBridge.navigateToNative();
            } else {
              console.warn('NavigationBridge not available');
            }
          }}
          color="#841584"
        />
      </View>
    </View>
  );
}

function DetailsScreen({ navigation }) {
  return (
    <View style={styles.container}>
      <Text style={styles.title}>Details Screen</Text>
      <Text style={styles.subtitle}>This is another React Native screen</Text>

      <View style={styles.buttonContainer}>
        <Button
          title="Go Back"
          onPress={() => navigation.goBack()}
        />
      </View>

      <View style={styles.buttonContainer}>
        <Button
          title="Go to Native Screen"
          onPress={() => {
            if (NavigationBridge && NavigationBridge.navigateToNative) {
              NavigationBridge.navigateToNative();
            } else {
              console.warn('NavigationBridge not available');
            }
          }}
          color="#841584"
        />
      </View>
    </View>
  );
}

export default function App() {
  return (
    <NavigationContainer>
      <Stack.Navigator initialRouteName="Home">
        <Stack.Screen
          name="Home"
          component={HomeScreen}
          options={{ title: 'RN Home' }}
        />
        <Stack.Screen
          name="Details"
          component={DetailsScreen}
          options={{ title: 'RN Details' }}
        />
      </Stack.Navigator>
    </NavigationContainer>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#f5f5f5',
    padding: 20,
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    marginBottom: 10,
    color: '#333',
  },
  subtitle: {
    fontSize: 16,
    marginBottom: 30,
    color: '#666',
  },
  buttonContainer: {
    marginVertical: 10,
    width: '80%',
  },
});
