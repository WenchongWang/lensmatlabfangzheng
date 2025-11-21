import os
import subprocess
import sys

# 获取当前脚本所在目录
script_dir = os.path.dirname(os.path.abspath(__file__))
work_dir = r"D:\BaiduNetdiskDownload\5轴vircut副本 - 副本 (2)"

# 切换到工作目录
os.chdir(work_dir)
print(f"当前工作目录: {os.getcwd()}")

# 初始化 git 仓库
result = subprocess.run(["git", "init"], capture_output=True, text=True)
print(result.stdout)
if result.stderr:
    print(result.stderr, file=sys.stderr)

# 添加远程仓库
result = subprocess.run(["git", "remote", "add", "origin", "https://github.com/WenchongWang/lensmatlabfangzheng.git"], capture_output=True, text=True)
if result.returncode != 0:
    # 如果远程仓库已存在,则更新
    subprocess.run(["git", "remote", "set-url", "origin", "https://github.com/WenchongWang/lensmatlabfangzheng.git"], capture_output=True, text=True)
    print("已更新远程仓库地址")
else:
    print("已添加远程仓库地址")

print("Git 仓库初始化完成!")

