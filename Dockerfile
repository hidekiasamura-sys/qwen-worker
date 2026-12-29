FROM runpod/worker-comfyui:5.10.0-base
RUN python3 - <<'PYEOF'
import os, urllib.request
files=[
("unet/qwen_image_edit_2511_int8_convrot.safetensors","https://huggingface.co/Comfy-Org/Qwen-Image-Edit/resolve/main/split_files/diffusion_models/qwen_image_edit_2511_int8_convrot.safetensors"),
("clip/qwen_2.5_vl_7b_fp8_scaled.safetensors","https://huggingface.co/Comfy-Org/Qwen-Image/resolve/main/split_files/text_encoders/qwen_2.5_vl_7b_fp8_scaled.safetensors"),
("vae/qwen_image_vae.safetensors","https://huggingface.co/Comfy-Org/Qwen-Image/resolve/main/split_files/vae/qwen_image_vae.safetensors"),
("loras/Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors","https://huggingface.co/lightx2v/Qwen-Image-Edit-2511-Lightning/resolve/main/Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors"),
("loras/Qwen-Image-Edit-Unblur-Upscale_20.safetensors","https://huggingface.co/prithivMLmods/Qwen-Image-Edit-2511-Unblur-Upscale/resolve/main/Qwen-Image-Edit-Unblur-Upscale_20.safetensors"),
("loras/Qwen_Image_Edit_2511_All_included_v2.safetensors","https://huggingface.co/RunningHubAI/rh-qwen2511nsfw-lora/resolve/main/Qwen_Image_Edit_2511_All_included_with_extra_gay_v2.0.safetensors"),
("loras/SEXGOD_FemaleNudity_QwenEdit_2511_v2.safetensors","https://huggingface.co/SexGod1979/QwenEdit_2511_FemaleNudity/resolve/main/SEXGOD_FemaleNudity_QwenEdit_2511_v2.safetensors"),
("loras/qwen-image-edit-plus-nsfw-lora.safetensors","https://huggingface.co/ScottzillaSystems/qwen-image-edit-plus-nsfw-lora/resolve/main/qwen-image-edit-plus-nsfw-lora.safetensors"),
]
for rel,url in files:
    dest="/comfyui/models/"+rel
    os.makedirs(os.path.dirname(dest),exist_ok=True)
    print("downloading",rel,flush=True)
    urllib.request.urlretrieve(url,dest)
    print(rel,os.path.getsize(dest),flush=True)
PYEOF
