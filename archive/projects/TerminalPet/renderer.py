from PIL import Image
from rich.text import Text
from rich.style import Style
from rich.color import Color

class ImageRenderer:
    def __init__(self, target_width=32):
        self.target_width = target_width
        self.cache = {}

    def render_image(self, image_path: str, width: int = None) -> Text:
        """
        Render an image to a Rich Text object using upper half block characters (▀).
        This allows 2 vertical pixels per character cell.
        """
        if width is None:
            width = self.target_width

        cache_key = (image_path, width)
        if cache_key in self.cache:
            return self.cache[cache_key]

        try:
            with Image.open(image_path) as img:
                # Convert to RGB
                img = img.convert("RGB")
                
                # Calculate height to maintain aspect ratio
                # Terminal character aspect ratio is roughly 1:2 (width:height)
                # But since we use half-blocks (2 pixels per char), the effective pixel aspect ratio is 1:1 within the char logic
                # So we just resize normally? 
                # No, if we map 1 pixel to 1 sub-block (half char), then:
                # 1 char height = 2 pixels height.
                # So we resize image to (width, height * 2) roughly?
                # Let's say we want output width W chars. That is W pixels wide.
                # We want output height H chars. That is 2H pixels high.
                
                aspect_ratio = img.height / img.width
                # Target width in chars = W
                # Target height in chars = H
                # We resize image to (W, H*2) pixels
                
                target_pixel_width = width
                target_pixel_height = int(width * aspect_ratio)
                
                # Ensure even height for half-block rendering
                if target_pixel_height % 2 != 0:
                    target_pixel_height += 1
                
                resized_img = img.resize((target_pixel_width, target_pixel_height), Image.Resampling.NEAREST)
                
                result = Text()
                
                pixels = resized_img.load()
                
                for y in range(0, target_pixel_height, 2):
                    for x in range(target_pixel_width):
                        # Top pixel color (foreground)
                        r1, g1, b1 = pixels[x, y]
                        # Bottom pixel color (background)
                        # Check bounds for odd height images (though we forced even)
                        if y + 1 < target_pixel_height:
                            r2, g2, b2 = pixels[x, y+1]
                        else:
                            r2, g2, b2 = (0, 0, 0)
                        
                        color_top = Color.from_rgb(r1, g1, b1)
                        color_bottom = Color.from_rgb(r2, g2, b2)
                        
                        # Upper half block: ▀
                        # Foreground color applies to the upper half
                        # Background color applies to the lower half
                        style = Style(color=color_top, bgcolor=color_bottom)
                        result.append("▀", style=style)
                    result.append("\n")
                
                self.cache[cache_key] = result
                return result
                
        except Exception as e:
            return Text(f"Error loading image: {e}", style="red")

    def clear_cache(self):
        self.cache = {}
