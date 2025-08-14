const createExpoWebpackConfigAsync = require('@expo/webpack-config');

module.exports = async function (env, argv) {
  const config = await createExpoWebpackConfigAsync(
    {
      ...env,
      babel: {
        dangerouslyAddModulePathsToTranspile: [
          '@expo/vector-icons',
          'react-native-safe-area-context',
          'react-native-screens',
          'react-native-gesture-handler',
          'react-native-reanimated',
          'react-native-svg',
          'expo-linear-gradient',
          'expo-secure-store',
          'expo-crypto',
          'expo-local-authentication',
          'expo-splash-screen',
        ],
      },
    },
    argv
  );

  // Customize the config before returning it.
  config.resolve.alias = {
    ...config.resolve.alias,
    // Add any custom aliases here
    '@': './src',
  };

  // Handle crypto modules for web
  config.resolve.fallback = {
    ...config.resolve.fallback,
    crypto: require.resolve('crypto-browserify'),
    stream: require.resolve('stream-browserify'),
    buffer: require.resolve('buffer/'),
  };

  return config;
};
