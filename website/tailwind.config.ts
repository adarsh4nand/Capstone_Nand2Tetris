import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        olive: {
          dark: "#450A0A",
          DEFAULT: "#B91C1C",
          light: "#EF4444",
        },
        cream: {
          DEFAULT: "#FEE2E2",
          dark: "#FECACA",
          light: "#FFF1F2",
        },
        ivory: {
          DEFAULT: "#FFF7F7",
          soft: "#FFF1F2",
        },
        gold: {
          DEFAULT: "#FCA5A5",
          light: "#FECACA",
          dark: "#991B1B",
        },
        sage: {
          DEFAULT: "#FECACA",
          light: "#FEE2E2",
          dark: "#B91C1C",
        },
        forest: {
          DEFAULT: "#3B0A0A",
          text: "#3B0A0A",
          muted: "#7F1D1D",
        },
        border: {
          DEFAULT: "#FECACA",
          dark: "#FCA5A5",
          light: "#FFF1F2",
        },
      },
      fontFamily: {
        serif: ["Cormorant Garamond", "Playfair Display", "Georgia", "serif"],
        sans: ["Plus Jakarta Sans", "-apple-system", "BlinkMacSystemFont", "Segoe UI", "Roboto", "sans-serif"],
        mono: ["JetBrains Mono", "Fira Code", "Courier New", "monospace"],
      },
      borderRadius: {
        'editorial': '1.25rem',
        'pill': '9999px',
      },
      boxShadow: {
        'editorial': '0 4px 20px -2px rgba(185, 28, 28, 0.08)',
        'card': '0 2px 12px rgba(185, 28, 28, 0.06)',
        'lifted': '0 12px 48px -4px rgba(69, 10, 10, 0.16)',
      },
    },
  },
  plugins: [],
};
export default config;
