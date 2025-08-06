/** @type {import('next').NextConfig} */
const nextConfig = {
  basePath: '/tech',
  assetPrefix: '/tech',
  trailingSlash: false,
  reactStrictMode: true,

  // async redirects() {
  //   return [
  //     {
  //       source: '/',
  //       destination: '/tech/',
  //       permanent: false,
  //     },
  //     {
  //       source: '/tech',
  //       destination: '/tech/',
  //       permanent: false,
  //     },
  //   ];
  // },
};

module.exports = nextConfig;
