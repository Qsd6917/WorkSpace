"""
宠物小屋模块
处理宠物生活空间的显示、主题和装饰品管理
"""
import json
import os
from typing import Dict, List, Tuple, Optional
from dataclasses import dataclass, asdict
from pathlib import Path

from renderer import ImageRenderer


@dataclass
class Decoration:
    """装饰品数据类"""
    name: str
    symbol: str
    position: Tuple[int, int]
    description: str = ""


@dataclass
class HabitatTheme:
    """小屋主题数据类"""
    name: str
    description: str
    background_symbol: str
    background_color: str
    decorations: List[Decoration]


class Habitat:
    """宠物小屋类"""
    
    def __init__(self, pet_name: str = "TerminalMaid"):
        self.pet_name = pet_name
        self.available_themes: Dict[str, HabitatTheme] = {}
        self.current_theme_name: str = "default"
        self.decorations: List[Decoration] = []
        self.renderer = ImageRenderer(target_width=32)
        
        # 初始化默认主题
        self._init_default_themes()
    
    def _init_default_themes(self):
        """初始化默认小屋主题"""
        # 默认主题 - 简约房间
        default_theme = HabitatTheme(
            name="default",
            description="简约温馨的房间",
            background_symbol=".",
            background_color="#f0f0f0",
            decorations=[]
        )
        self.available_themes["default"] = default_theme
        
        # 森林主题
        forest_theme = HabitatTheme(
            name="forest",
            description="绿色森林环境",
            background_symbol="~",
            background_color="#2e8b57",
            decorations=[
                Decoration("Tree", "♣", (5, 5), "一棵小树"),
                Decoration("Flower", "❀", (25, 8), "一朵小花")
            ]
        )
        self.available_themes["forest"] = forest_theme
        
        # 海洋主题
        ocean_theme = HabitatTheme(
            name="ocean",
            description="蓝色海洋世界",
            background_symbol="≈",
            background_color="#1e90ff",
            decorations=[
                Decoration("Starfish", "*", (10, 10), "海星"),
                Decoration("Seaweed", "§", (20, 15), "海草")
            ]
        )
        self.available_themes["ocean"] = ocean_theme
        
        # 城市主题
        city_theme = HabitatTheme(
            name="city",
            description="都市夜景",
            background_symbol="·",
            background_color="#696969",
            decorations=[
                Decoration("Building", "█", (3, 3), "建筑物"),
                Decoration("Streetlight", "I", (28, 5), "路灯")
            ]
        )
        self.available_themes["city"] = city_theme
    
    def get_current_theme(self) -> HabitatTheme:
        """获取当前主题"""
        return self.available_themes.get(self.current_theme_name, 
                                       self.available_themes["default"])
    
    def switch_to_next_theme(self):
        """切换到下一个主题"""
        theme_names = list(self.available_themes.keys())
        current_index = theme_names.index(self.current_theme_name)
        next_index = (current_index + 1) % len(theme_names)
        self.current_theme_name = theme_names[next_index]
        # 更新装饰品为当前主题的装饰品
        self.decorations = self.get_current_theme().decorations.copy()
    
    def add_decoration(self, decoration: Decoration):
        """添加装饰品"""
        self.decorations.append(decoration)
    
    def remove_decoration(self, name: str):
        """移除装饰品"""
        self.decorations = [d for d in self.decorations if d.name != name]
    
    def get_available_themes(self) -> List[str]:
        """获取所有可用主题名称"""
        return list(self.available_themes.keys())
    
    def render_habitat(self, width: int = 32, height: int = 10) -> str:
        """渲染小屋显示内容"""
        theme = self.get_current_theme()
        
        # 创建一个二维数组表示小屋
        habitat_grid = []
        for y in range(height):
            row = []
            for x in range(width):
                row.append(theme.background_symbol)
            habitat_grid.append(row)
        
        # 添加装饰品到网格
        for decoration in self.decorations:
            pos_x, pos_y = decoration.position
            if 0 <= pos_y < height and 0 <= pos_x < width:
                habitat_grid[pos_y][pos_x] = decoration.symbol
        
        # 转换为字符串输出
        result = ""
        for row in habitat_grid:
            result += "".join(row) + "\n"
        
        return result.strip()
    
    def to_dict(self) -> dict:
        """将小屋状态转换为字典，用于保存"""
        return {
            "current_theme": self.current_theme_name,
            "decorations": [
                {
                    "name": d.name,
                    "symbol": d.symbol,
                    "position": d.position,
                    "description": d.description
                }
                for d in self.decorations
            ]
        }
    
    def from_dict(self, data: dict):
        """从字典加载小屋状态"""
        self.current_theme_name = data.get("current_theme", "default")
        self.decorations = []
        
        for dec_data in data.get("decorations", []):
            decoration = Decoration(
                name=dec_data["name"],
                symbol=dec_data["symbol"],
                position=tuple(dec_data["position"]),
                description=dec_data.get("description", "")
            )
            self.decorations.append(decoration)