#!/usr/bin/env python3
"""
一个简单的Python工具脚本
包含一些常用的实用函数
"""

import os
import sys
import json
import argparse
from datetime import datetime
from pathlib import Path


def greet(name="World"):
    """问候函数"""
    return f"Hello, {name}! Welcome to Python."


def calculate_fibonacci(n):
    """计算斐波那契数列的第n项"""
    if n <= 0:
        return []
    elif n == 1:
        return [0]
    elif n == 2:
        return [0, 1]

    fib_sequence = [0, 1]
    for i in range(2, n):
        fib_sequence.append(fib_sequence[i-1] + fib_sequence[i-2])

    return fib_sequence


def find_files(directory, extension=None):
    """在目录中查找文件"""
    path = Path(directory)
    if not path.exists():
        return []

    if extension:
        pattern = f"*.{extension.lstrip('.')}"
        return list(path.rglob(pattern))
    else:
        return list(path.rglob("*"))


def read_json_file(file_path):
    """读取JSON文件"""
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            return json.load(f)
    except FileNotFoundError:
        print(f"错误：找不到文件 {file_path}")
        return None
    except json.JSONDecodeError:
        print(f"错误：无法解析JSON文件 {file_path}")
        return None


def write_json_file(data, file_path):
    """写入JSON文件"""
    try:
        with open(file_path, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
        return True
    except Exception as e:
        print(f"错误：无法写入JSON文件 {file_path}: {e}")
        return False


def get_current_time():
    """获取当前时间"""
    return datetime.now().strftime("%Y-%m-%d %H:%M:%S")


def main():
    """主函数，演示各种功能"""
    parser = argparse.ArgumentParser(description='简单的Python工具集')
    parser.add_argument('--greet', '-g', nargs='?', const='World', help='问候某人')
    parser.add_argument('--fib', '-f', type=int, help='计算斐波那契数列')
    parser.add_argument('--find', '-fd', help='查找指定目录中的文件')
    parser.add_argument('--ext', '-e', help='与--find一起使用，指定文件扩展名')
    parser.add_argument('--time', '-t', action='store_true', help='显示当前时间')

    args = parser.parse_args()

    if args.greet:
        print(greet(args.greet))

    if args.fib:
        fib_result = calculate_fibonacci(args.fib)
        print(f"斐波那契数列前{args.fib}项: {fib_result}")

    if args.find:
        files = find_files(args.find, args.ext)
        print(f"在 {args.find} 中找到 {len(files)} 个文件:")
        for file in files[:10]:  # 只显示前10个文件
            print(f"  {file}")
        if len(files) > 10:
            print(f"  ... 还有 {len(files) - 10} 个文件")

    if args.time:
        print(f"当前时间: {get_current_time()}")

    # 如果没有提供参数，则运行所有示例
    if len(sys.argv) == 1:
        print("="*50)
        print("简单Python工具脚本示例")
        print("="*50)

        # 示例1: 问候
        print("\n1. 问候功能:")
        print(f"   {greet()}")
        print(f"   {greet('Python用户')}")

        # 示例2: 斐波那契数列
        print("\n2. 斐波那契数列 (前10项):")
        fib_result = calculate_fibonacci(10)
        print(f"   {fib_result}")

        # 示例3: 当前时间
        print(f"\n3. 当前时间: {get_current_time()}")

        # 示例4: 文件查找 (查找当前目录下的.py文件)
        print(f"\n4. 查找当前目录下的.py文件:")
        py_files = find_files('.', 'py')
        print(f"   找到了 {len(py_files)} 个Python文件")
        print("   前5个:", py_files[:5])

        print("\n使用方法:")
        print("  python scripts/maintenance/simple_utils.py --greet [姓名]     # 问候某人")
        print("  python scripts/maintenance/simple_utils.py --fib 10           # 计算斐波那契数列")
        print("  python scripts/maintenance/simple_utils.py --find . --ext py  # 查找特定类型的文件")
        print("  python scripts/maintenance/simple_utils.py --time             # 显示当前时间")


if __name__ == "__main__":
    main()
