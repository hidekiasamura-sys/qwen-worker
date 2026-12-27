FROM runpod/worker-comfyui:5.10.0-base
RUN python3 - <<'PYEOF'
import os, urllib.request
files=[
("unet/flux1-dev-kontext_fp8_scaled.safetensors","https://huggingface.co/Comfy-Org/flux1-kontext-dev_ComfyUI/resolve/main/split_files/diffusion_models/flux1-dev-kontext_fp8_scaled.safetensors"),
("clip/t5xxl_fp8_e4m3fn_scaled.safetensors","https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp8_e4m3fn_scaled.safetensors"),
("clip/clip_l.safetensors","https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/clip_l.safetensors"),
("vae/ae.safetensors","https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors"),
("loras/JD3s_Nudify_Kontext.safetensors","https://huggingface.co/fiojanea/Esan_testi/resolve/main/JD3s_Nudify_Kontext.safetensors"),
]
for rel,url in files:
    dest="/comfyui/models/"+rel
    os.makedirs(os.path.dirname(dest),exist_ok=True)
    print("downloading",rel,flush=True)
    urllib.request.urlretrieve(url,dest)
    print(rel,os.path.getsize(dest),flush=True)
PYEOF
