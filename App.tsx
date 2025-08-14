/**
 * Cryptal Wallet - Main App Entry Point
 */

import React, { useEffect } from 'react';
import { StatusBar } from 'expo-status-bar';
import { NavigationContainer } from '@react-navigation/native';
import { createStackNavigator } from '@react-navigation/stack';
import { QueryClient, QueryClientProvider } from '@tanstack/react-query';
import { GestureHandlerRootView } from 'react-native-gesture-handler';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import * as SplashScreen from 'expo-splash-screen';

// Screens
import { OnboardingScreen } from '@/screens/Onboarding/OnboardingScreen';
import { MainTabNavigator } from '@/navigation/MainTabNavigator';
import { UnlockScreen } from '@/screens/Auth/UnlockScreen';
import { SendScreen } from '@/screens/Transaction/SendScreen';
import { ReceiveScreen } from '@/screens/Transaction/ReceiveScreen';
import { SwapScreen } from '@/screens/DeFi/SwapScreen';
import { BridgeScreen } from '@/screens/DeFi/BridgeScreen';
import { YieldScreen } from '@/screens/DeFi/YieldScreen';
import { FiatScreen } from '@/screens/Fiat/FiatScreen';
import { SettingsScreen } from '@/screens/Settings/SettingsScreen';

// Store
import { useWalletStore } from '@/store/walletStore';

// Types
export type RootStackParamList = {
  Onboarding: undefined;
  Unlock: undefined;
  Main: undefined;
  Send: { chainId?: number; tokenAddress?: string };
  Receive: { chainId?: number };
  Swap: { chainId?: number };
  Bridge: { fromChainId?: number; toChainId?: number };
  Yield: undefined;
  Fiat: { type?: 'buy' | 'sell' };
  Settings: undefined;
};

const Stack = createStackNavigator<RootStackParamList>();
const queryClient = new QueryClient();

// Keep splash screen visible while loading
SplashScreen.preventAutoHideAsync();

export default function App() {
  const { wallet, isWalletLocked, initializeWallet } = useWalletStore();

  useEffect(() => {
    async function prepare() {
      try {
        // Try to load existing wallet
        await initializeWallet();
      } catch (e) {
        console.warn(e);
      } finally {
        // Hide splash screen
        await SplashScreen.hideAsync();
      }
    }

    prepare();
  }, []);

  const getInitialRoute = (): keyof RootStackParamList => {
    if (!wallet) {
      return 'Onboarding';
    } else if (isWalletLocked) {
      return 'Unlock';
    } else {
      return 'Main';
    }
  };

  return (
    <QueryClientProvider client={queryClient}>
      <GestureHandlerRootView style={{ flex: 1 }}>
        <SafeAreaProvider>
          <NavigationContainer>
            <Stack.Navigator
              initialRouteName={getInitialRoute()}
              screenOptions={{
                headerShown: false,
                gestureEnabled: true,
                cardStyle: { backgroundColor: '#0A0B0F' },
              }}
            >
              <Stack.Screen 
                name="Onboarding" 
                component={OnboardingScreen}
                options={{ gestureEnabled: false }}
              />
              <Stack.Screen 
                name="Unlock" 
                component={UnlockScreen}
                options={{ gestureEnabled: false }}
              />
              <Stack.Screen 
                name="Main" 
                component={MainTabNavigator}
                options={{ gestureEnabled: false }}
              />
              <Stack.Screen 
                name="Send" 
                component={SendScreen}
                options={{
                  presentation: 'modal',
                  headerShown: true,
                  title: 'Send',
                }}
              />
              <Stack.Screen 
                name="Receive" 
                component={ReceiveScreen}
                options={{
                  presentation: 'modal',
                  headerShown: true,
                  title: 'Receive',
                }}
              />
              <Stack.Screen 
                name="Swap" 
                component={SwapScreen}
                options={{
                  presentation: 'modal',
                  headerShown: true,
                  title: 'Swap',
                }}
              />
              <Stack.Screen 
                name="Bridge" 
                component={BridgeScreen}
                options={{
                  presentation: 'modal',
                  headerShown: true,
                  title: 'Bridge',
                }}
              />
              <Stack.Screen 
                name="Yield" 
                component={YieldScreen}
                options={{
                  presentation: 'modal',
                  headerShown: true,
                  title: 'Yield Opportunities',
                }}
              />
              <Stack.Screen 
                name="Fiat" 
                component={FiatScreen}
                options={{
                  presentation: 'modal',
                  headerShown: true,
                  title: 'Buy & Sell',
                }}
              />
              <Stack.Screen 
                name="Settings" 
                component={SettingsScreen}
                options={{
                  headerShown: true,
                  title: 'Settings',
                }}
              />
            </Stack.Navigator>
          </NavigationContainer>
          <StatusBar style="light" />
        </SafeAreaProvider>
      </GestureHandlerRootView>
    </QueryClientProvider>
  );
}
