import React from 'react';
import { getContrastRatio } from '../../utils/contrast';

const PaletteColor = ({ name, color, textColor, label }: { name: string, color: string, textColor: string, label: string }) => {
  const ratio = getContrastRatio(color, textColor);
  const passAA = ratio >= 4.5;
  const passAALarge = ratio >= 3.0;

  return (
    <div className="p-4 rounded-lg shadow-md flex flex-col gap-2" style={{ backgroundColor: color, color: textColor }}>
      <div className="font-bold text-lg">{name}</div>
      <div className="text-sm opacity-80">{label}</div>
      <div className="mt-2 flex items-center gap-2">
        <span className="font-mono text-xs bg-black/10 px-2 py-1 rounded">Ratio: {ratio.toFixed(2)}:1</span>
        {passAA ? (
          <span className="text-xs bg-green-500/20 text-green-700 px-2 py-1 rounded border border-green-500/30">AA Pass</span>
        ) : passAALarge ? (
           <span className="text-xs bg-yellow-500/20 text-yellow-700 px-2 py-1 rounded border border-yellow-500/30">Large Text Only</span>
        ) : (
          <span className="text-xs bg-red-500/20 text-red-700 px-2 py-1 rounded border border-red-500/30">Fail</span>
        )}
      </div>
    </div>
  );
};

export const DesignSystem = () => {
  return (
    <div className="p-8 space-y-8 bg-background min-h-screen text-main">
      <h1 className="text-3xl font-bold mb-6">Design System & Contrast Check</h1>
      
      <section>
        <h2 className="text-xl font-semibold mb-4">Light Mode Palette (Option A)</h2>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          <PaletteColor 
            name="Primary" 
            color="#005BAC" 
            textColor="#FFFFFF" 
            label="Buttons, Headers" 
          />
          <PaletteColor 
            name="Surface" 
            color="#FFFFFF" 
            textColor="#005BAC" 
            label="Card Background vs Primary Text" 
          />
          <PaletteColor 
            name="Background" 
            color="#F8FAFC" 
            textColor="#1E293B" 
            label="Page Background vs Main Text" 
          />
        </div>
      </section>

      <section>
        <h2 className="text-xl font-semibold mb-4">Dark Mode Palette (Option A)</h2>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4 bg-gray-900 p-6 rounded-xl">
          <PaletteColor 
            name="Primary Dark" 
            color="#60A5FA" 
            textColor="#1F2937" 
            label="Buttons, Accents" 
          />
          <PaletteColor 
            name="Surface Dark" 
            color="#1F2937" 
            textColor="#F3F4F6" 
            label="Card Background vs Text" 
          />
          <PaletteColor 
            name="Background Dark" 
            color="#111827" 
            textColor="#F3F4F6" 
            label="Page Background vs Text" 
          />
        </div>
      </section>
    </div>
  );
};
