from textual.app import App, ComposeResult
from textual.containers import Container, Vertical, Horizontal
from textual.widgets import Header, Footer, Static, Button, ProgressBar, Label
from textual.reactive import reactive
from textual.binding import Binding
import psutil
import time
import random

from pet import Pet
import assets

class HabitatDisplay(Static):
    """显示宠物小屋"""
    
    def __init__(self, pet, **kwargs):
        super().__init__(**kwargs)
        self.pet = pet
        
    def on_mount(self) -> None:
        # 每秒更新一次小屋显示
        self.set_interval(1.0, self.update_habitat_display)
        
    def update_habitat_display(self) -> None:
        """更新小屋显示内容"""
        habitat_text = self.pet.get_habitat_display()
        self.update(habitat_text)

class SystemMonitor(Static):
    """显示系统资源占用"""
    cpu_usage = reactive(0.0)
    mem_usage = reactive(0.0)

    def on_mount(self) -> None:
        self.set_interval(1, self.update_stats)

    def update_stats(self) -> None:
        self.cpu_usage = psutil.cpu_percent()
        self.mem_usage = psutil.virtual_memory().percent
        
    def watch_cpu_usage(self, usage: float) -> None:
        self.update_display()
        
    def watch_mem_usage(self, usage: float) -> None:
        self.update_display()

    def update_display(self) -> None:
        self.update(f"CPU: {self.cpu_usage:5.1f}% | RAM: {self.mem_usage:5.1f}%")

from renderer import ImageRenderer

class PetDisplay(Static):
    """显示宠物形象"""
    state = reactive("NORMAL")
    blink_active = reactive(False)
    
    def on_mount(self) -> None:
        self.renderer = ImageRenderer(target_width=32)
        self.set_interval(0.1, self.animate)
        self.blink_timer = 0
        self.blink_interval = 30 # 3 seconds approx

    def animate(self) -> None:
        """处理动画帧"""
        # 眨眼逻辑 (仅在正常状态下)
        if self.state == "NORMAL":
            self.blink_timer += 1
            if self.blink_timer >= self.blink_interval:
                self.blink_active = True
                if self.blink_timer >= self.blink_interval + 2: # 眨眼持续 0.2s
                    self.blink_active = False
                    self.blink_timer = 0
                    self.blink_interval = random.randint(20, 50) # 随机下次眨眼时间
        else:
            self.blink_active = False

        self.update_art()

    def update_art(self) -> None:
        # Determine image file based on state
        base_path = "assets/skins/default"
        image_name = "normal.png"
        
        if self.state == "TIRED":
            image_name = "tired.png"
        elif self.state == "DIZZY":
            image_name = "tired.png" # Reuse tired for now or generate dizzy
        elif self.state == "HAPPY":
            image_name = "happy.png"
        elif self.state == "SLEEPING":
            image_name = "sleeping.png"
        else:
            # 正常状态处理眨眼
            if self.blink_active:
                image_name = "blink.png"
            else:
                image_name = "normal.png"
        
        try:
            art = self.renderer.render_image(f"{base_path}/{image_name}")
            self.update(art)
        except Exception as e:
            self.update(f"Error rendering: {e}")

    def watch_state(self, state: str) -> None:
        self.update_art()
        
    def on_click(self) -> None:
        """点击交互"""
        self.app.action_pet()


class PetStats(Static):
    """显示宠物状态数值"""
    
    def compose(self) -> ComposeResult:
        with Vertical():
            with Horizontal(classes="stat-row"):
                yield Label("饱食度:", classes="stat-label")
                yield ProgressBar(total=100, id="hunger-bar", classes="stat-bar")
            with Horizontal(classes="stat-row"):
                yield Label("精力值:", classes="stat-label")
                yield ProgressBar(total=100, id="energy-bar", classes="stat-bar")
            with Horizontal(classes="stat-row"):
                yield Label("心情值:", classes="stat-label")
                yield ProgressBar(total=100, id="mood-bar", classes="stat-bar")
            with Horizontal(classes="stat-row"):
                yield Label("亲密度:", classes="stat-label")
                yield ProgressBar(total=100, id="affection-bar", classes="stat-bar")

    def update_stats(self, pet: Pet):
        self.query_one("#hunger-bar", ProgressBar).progress = pet.hunger
        self.query_one("#energy-bar", ProgressBar).progress = pet.energy
        self.query_one("#mood-bar", ProgressBar).progress = pet.mood
        self.query_one("#affection-bar", ProgressBar).progress = pet.affection

class DialogueBox(Static):
    """显示对话"""
    text = reactive("主人，欢迎回来！")

    def watch_text(self, text: str) -> None:
        self.update(assets.BUBBLE_TEMPLATE.format(text))

class TerminalPetApp(App):
    """终端宠物主程序"""
    
    CSS = """
    Screen {
        layout: vertical;
        align: center middle;
        background: $surface;
    }

    #main-container {
        width: 60;
        height: auto;
        border: heavy $primary;
        background: $surface-darken-1;
        padding: 1;
    }

    SystemMonitor {
        height: 3;
        content-align: center middle;
        background: $accent;
        color: $text;
        margin-bottom: 1;
        border: solid $secondary;
    }

    PetDisplay {
        height: 14;
        content-align: center middle;
        color: $success;
    }

    HabitatDisplay {
        height: 10;
        content-align: center middle;
        color: $warning;
        border: solid $secondary;
        margin-bottom: 1;
    }

    PetStats {
        height: auto;
        margin-bottom: 1;
    }

    .stat-row {
        height: 1;
        margin-bottom: 0;
    }

    .stat-label {
        width: 10;
        text-align: right;
        margin-right: 1;
    }

    .stat-bar {
        width: 1fr;
    }

    #controls {
        height: 3;
        align: center middle;
        margin-top: 1;
    }

    Button {
        margin: 0 1;
    }

    DialogueBox {
        height: 5;
        content-align: center middle;
        color: $warning;
        text-style: italic;
    }
    """

    BINDINGS = [
        Binding("q", "quit", "Quit"),
        Binding("f", "feed", "Feed"),
        Binding("p", "play", "Play"),
        Binding("s", "sleep", "Sleep"),
        Binding("c", "chat", "Chat"),
        Binding("h", "switch_habitat", "Switch Habitat"),
    ]

    def __init__(self):
        super().__init__()
        self.pet = Pet()
        self.konami_buffer = []
        self.konami_code = ["up", "up", "down", "down", "left", "right", "left", "right", "b", "a"]
        self.last_interaction = time.time()

    def on_key(self, event) -> None:
        self.last_interaction = time.time()
        
        # Konami Code Logic
        if event.key in ["up", "down", "left", "right", "b", "a"]:
            self.konami_buffer.append(event.key)
            if len(self.konami_buffer) > len(self.konami_code):
                self.konami_buffer.pop(0)
            
            if self.konami_buffer == self.konami_code:
                self.activate_god_mode()
                self.konami_buffer = []

    def activate_god_mode(self) -> None:
        self.pet.hunger = 100
        self.pet.energy = 100
        self.pet.mood = 100
        self.pet.affection = 100
        self.query_one(DialogueBox).text = "GOD MODE ACTIVATED! (所有状态回满)"
        self.query_one(PetStats).update_stats(self.pet)
        self.query_one(PetDisplay).state = "HAPPY"

    def compose(self) -> ComposeResult:
        yield Header(show_clock=True)
        with Container(id="main-container"):
            yield SystemMonitor()
            yield PetDisplay()
            yield HabitatDisplay(self.pet)
            yield PetStats()
            yield DialogueBox()
            with Horizontal(id="controls"):
                yield Button("喂食 (F)", id="feed", variant="success")
                yield Button("玩耍 (P)", id="play", variant="primary")
                yield Button("睡觉 (S)", id="sleep", variant="warning")
                yield Button("聊天 (C)", id="chat", variant="default")
                yield Button("切换小屋 (H)", id="switch-habitat", variant="default")
        yield Footer()

    def on_mount(self) -> None:
        """应用启动时"""
        self.set_interval(1.0, self.update_pet_state)
        # 初始刷新
        self.update_pet_state()

    def update_pet_state(self) -> None:
        """定期更新宠物状态"""
        self.pet.tick()
        
        # Idle Detection
        idle_time = time.time() - self.last_interaction
        if idle_time > 60: # 60 seconds idle
            self.pet.mood = max(0, self.pet.mood - 1)
            if idle_time % 20 < 1: # Notify every 20s
                 self.query_one(DialogueBox).text = "好无聊啊... 主人去哪里了？"
                 self.query_one(PetDisplay).state = "SLEEPING" # Or some bored animation

        # 更新 UI
        # 如果不是 Idle 状态或者刚好被 tick 更新覆盖，则正常显示
        if idle_time <= 60:
            self.query_one(PetDisplay).state = self.pet.get_status()
            
        self.query_one(PetStats).update_stats(self.pet)
        
        # 随机对话 (低概率)
        if time.time() % 10 < 1 and idle_time <= 60:  # 只有不 idle 时才说话
            import random
            if random.random() < 0.3: # 30% 概率说话
                self.query_one(DialogueBox).text = self.pet.chat()

    def action_feed(self) -> None:
        msg = self.pet.feed()
        self.query_one(DialogueBox).text = msg
        self.update_pet_state()

    def action_play(self) -> None:
        msg = self.pet.play()
        self.query_one(DialogueBox).text = msg
        self.update_pet_state()

    def action_sleep(self) -> None:
        msg = self.pet.sleep()
        self.query_one(DialogueBox).text = msg
        self.update_pet_state()

    def action_chat(self) -> None:
        msg = self.pet.chat()
        self.query_one(DialogueBox).text = msg

    def action_switch_habitat(self) -> None:
        """切换小屋主题"""
        msg = self.pet.switch_habitat_theme()
        self.query_one(DialogueBox).text = msg
        # 更新小屋显示
        habitat_widget = self.query_one(HabitatDisplay)
        habitat_widget.update_habitat_display()

    def action_pet(self) -> None:
        """摸头交互"""
        self.pet.mood = min(100, self.pet.mood + 5)
        self.pet.affection = min(100, self.pet.affection + 2)
        self.query_one(DialogueBox).text = "嘻嘻~ 好痒~ (心情+5, 亲密度+2)"
        # 临时切换到 HAPPY 状态，持续一小会儿
        # 这里需要更复杂的逻辑来恢复状态，暂时先不做，因为下一次 update_pet_state 会覆盖
        # 但我们可以让 PetDisplay 知道它是被点击了
        self.query_one(PetDisplay).state = "HAPPY"
        self.query_one(PetStats).update_stats(self.pet)

    def on_button_pressed(self, event: Button.Pressed) -> None:
        """按钮点击事件"""
        self.last_interaction = time.time()
        if event.button.id == "feed":
            self.action_feed()
        elif event.button.id == "play":
            self.action_play()
        elif event.button.id == "sleep":
            self.action_sleep()
        elif event.button.id == "chat":
            self.action_chat()
        elif event.button.id == "switch-habitat":
            self.action_switch_habitat()

    def on_unmount(self) -> None:
        """退出时保存"""
        self.pet.save_state()

if __name__ == "__main__":
    app = TerminalPetApp()
    app.run()
