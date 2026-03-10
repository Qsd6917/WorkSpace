import json
import os
import time
import psutil
import random

from habitat import Habitat

class Pet:
    def __init__(self, name="TerminalMaid"):
        self.name = name
        self.state_file = "pet_state.json"
        
        # 基础属性 (0-100)
        self.hunger = 100    # 饱食度
        self.energy = 100    # 精力
        self.mood = 100      # 心情
        self.affection = 0   # 亲密度
        self.level = 1       # 等级
        
        # 系统状态
        self.cpu_percent = 0
        self.memory_percent = 0
        self.environment = {
            "is_night": False,
            "battery_charging": False,
            "battery_percent": 100
        }
        
        # 宠物小屋
        self.habitat = Habitat(name)
        
        # 内部计时
        self.last_update = time.time()
        
        self.load_state()

    def load_state(self):
        if os.path.exists(self.state_file):
            try:
                with open(self.state_file, 'r', encoding='utf-8') as f:
                    data = json.load(f)
                    self.hunger = data.get('hunger', 100)
                    self.energy = data.get('energy', 100)
                    self.mood = data.get('mood', 100)
                    self.affection = data.get('affection', 0)
                    self.level = data.get('level', 1)
                    
                    # 加载小屋状态
                    habitat_data = data.get('habitat', {})
                    if habitat_data:
                        self.habitat.from_dict(habitat_data)
            except Exception as e:
                print(f"Failed to load state: {e}")

    def save_state(self):
        data = {
            'hunger': self.hunger,
            'energy': self.energy,
            'mood': self.mood,
            'affection': self.affection,
            'level': self.level,
            'last_save': time.time(),
            'habitat': self.habitat.to_dict()
        }
        try:
            with open(self.state_file, 'w', encoding='utf-8') as f:
                json.dump(data, f, ensure_ascii=False, indent=2)
        except Exception as e:
            print(f"Failed to save state: {e}")

    def update_system_stats(self):
        self.cpu_percent = psutil.cpu_percent(interval=None)
        self.memory_percent = psutil.virtual_memory().percent
        
        # 环境感知
        # 时间
        hour = time.localtime().tm_hour
        self.environment["is_night"] = 2 <= hour < 6
        
        # 电池
        battery = psutil.sensors_battery()
        if battery:
            self.environment["battery_percent"] = battery.percent
            self.environment["battery_charging"] = battery.power_plugged
        else:
            self.environment["battery_charging"] = True # 假设台式机一直插电

        # 网络感知 (简单的流量检测)
        net_io = psutil.net_io_counters()
        # 计算速率需要保存上一次的值，这里简化为判断总流量是否很大（不准确），或者只判断连接状态
        # 更好的方式是判断是否有活动接口
        stats = psutil.net_if_stats()
        self.environment["network_online"] = any(s.isup for s in stats.values())
        
        # 简单的流量“风吹”效果检测 (如果这一秒流量剧增)
        # 这里需要保存 last_bytes_recv
        if not hasattr(self, "last_bytes_recv"):
             self.last_bytes_recv = net_io.bytes_recv
        
        bytes_recv = net_io.bytes_recv
        speed = bytes_recv - self.last_bytes_recv
        self.last_bytes_recv = bytes_recv
        
        self.environment["high_traffic"] = speed > 1024 * 1024 # > 1MB/s

    def tick(self):
        """每秒调用一次，更新状态"""
        current_time = time.time()
        delta = current_time - self.last_update
        
        # 随着时间自然消耗
        # 每分钟消耗 1 点饱食度和精力
        decay_rate = delta / 60.0
        
        self.hunger = max(0, self.hunger - decay_rate * 2) # 饿得快一点
        self.energy = max(0, self.energy - decay_rate)
        self.mood = max(0, self.mood - decay_rate)
        
        # 更新系统信息
        self.update_system_stats()
        
        self.last_update = current_time
        
        # 自动保存 (每 30 秒保存一次，或者在退出时保存)
        # 这里为了简化，我们在 UI 层处理退出保存，或者定期调用 save_state

    def get_status(self):
        """根据当前属性和系统状态返回状态枚举"""
        # 优先级：系统压力 > 生理需求 > 心理需求
        
        if self.cpu_percent > 80:
            return "TIRED"
        if self.memory_percent > 80:
            return "DIZZY"
        
        # 深夜模式
        if self.environment["is_night"]:
            # 如果正在互动（energy高）也许还是醒着的，但这里简单处理为睡觉
            # 或者我们可以加一个 "NIGHT" 状态，UI 显示黑眼圈
            return "SLEEPING"
            
        if self.energy < 20:
            return "SLEEPING"
        if self.hunger < 30:
            # 这里可以用一个 hungry 状态，但暂时复用 dizzy 或 tired，或者新增
            # 为了简单，我们先返回 NORMAL，但 UI 会显示提示
            pass
            
        if self.mood > 80 and self.affection > 50:
            return "HAPPY"
            
        return "NORMAL"

    def feed(self):
        if self.hunger < 100:
            self.hunger = min(100, self.hunger + 20)
            self.affection = min(100, self.affection + 1)
            self.mood = min(100, self.mood + 5)
            return "Yummy! 谢谢主人！"
        return "我不饿哦~"

    def play(self):
        if self.energy > 20:
            self.mood = min(100, self.mood + 20)
            self.energy = max(0, self.energy - 10)
            self.affection = min(100, self.affection + 2)
            return "好开心！最喜欢主人了！"
        else:
            return "我好累，想休息一下..."

    def sleep(self):
        self.energy = 100
        return "Zzz... (休息好了)"

    def chat(self):
        """随机对话，根据环境变化"""
        from assets import QUOTES
        self.mood = min(100, self.mood + 2)
        
        # 优先处理特殊状态
        if self.cpu_percent > 90:
            return "呜呜... CPU 好烫... 要融化了..."
        
        if self.environment["is_night"]:
            return "哈欠... 主人还不睡吗？熬夜对皮肤不好哦..."
            
        if self.environment["battery_charging"]:
            return "正在补充能量... 感觉充满干劲！"
            
        if not self.environment.get("battery_charging", True) and self.environment.get("battery_percent", 100) < 20:
            return "肚子好饿... (电量不足)"

        return random.choice(QUOTES)

    def switch_habitat_theme(self):
        """切换小屋主题"""
        self.habitat.switch_to_next_theme()
        current_theme = self.habitat.get_current_theme()
        return f"小屋主题已切换到: {current_theme.name} ({current_theme.description})"

    def get_habitat_display(self):
        """获取小屋显示内容"""
        return self.habitat.render_habitat()
