import React, { createContext, useContext, useEffect, useState } from 'react';

type Theme = 'light' | 'dark' | 'dlut-blue';

interface ThemeContextType {
  theme: Theme;
  toggleTheme: () => void;
  setTheme: (theme: Theme) => void;
}

const ThemeContext = createContext<ThemeContextType | undefined>(undefined);

export const ThemeProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [theme, setTheme] = useState<Theme>(() => {
    const saved = localStorage.getItem('dlut_gpa_theme');
    if (saved === 'dark' || saved === 'light' || saved === 'dlut-blue') return saved as Theme;
    return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
  });

  useEffect(() => {
    const root = window.document.documentElement;
    
    // 移除所有主题类
    root.classList.remove('light', 'dark', 'dlut-blue');
    
    // 添加当前主题类
    root.classList.add(theme);
    
    // 设置主题变量
    if (theme === 'dlut-blue') {
      // 设置大工蓝主题变量
      root.style.setProperty('--color-primary', '212 100% 34%'); // #005BAC
      root.style.setProperty('--color-primary-dark', '212 80% 50%'); // #0077CC
    }
    
    localStorage.setItem('dlut_gpa_theme', theme);
  }, [theme]);

  const toggleTheme = () => {
    setTheme(prev => {
      if (prev === 'light') return 'dark';
      if (prev === 'dark') return 'dlut-blue';
      return 'light';
    });
  };

  return (
    <ThemeContext.Provider value={{ theme, toggleTheme, setTheme }}>
      {children}
    </ThemeContext.Provider>
  );
};

export const useTheme = () => {
  const context = useContext(ThemeContext);
  if (context === undefined) {
    throw new Error('useTheme must be used within a ThemeProvider');
  }
  return context;
};