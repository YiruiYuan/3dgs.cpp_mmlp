import os

# 目标文件夹路径
folder = '/home/eric/Desktop/plysave'

# 遍历该目录下的所有 .ply 文件
for filename in os.listdir(folder):
    if filename.endswith('.ply'):
        # 只处理数字命名的文件
        name_without_ext = filename[:-4]
        if name_without_ext.isdigit():
            number = int(name_without_ext)
            if number < 1000:
                new_name = f"{number:04d}.ply"  # 补零到4位
                old_path = os.path.join(folder, filename)
                new_path = os.path.join(folder, new_name)

                # 避免重命名冲突
                if old_path != new_path:
                    os.rename(old_path, new_path)
                    print(f"Renamed: {filename} -> {new_name}")
