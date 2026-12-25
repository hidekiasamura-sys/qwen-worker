FROM runpod/worker-comfyui:5.10.0-base
# Models baked in for fast cold start (public weights only, no secrets)
RUN mkdir -p /comfyui/models/unet /comfyui/models/clip /comfyui/models/vae /comfyui/models/loras && \
    cd /tmp && \
    curl -L -o /comfyui/models/unet/qwen_image_edit_2511_int8_convrot.safetensors https://huggingface.co/Comfy-Org/Qwen-Image-Edit/resolve/main/split_files/diffusion_models/qwen_image_edit_2511_int8_convrot.safetensors && \
    curl -L -o /comfyui/models/clip/qwen_2.5_vl_7b_fp8_scaled.safetensors https://huggingface.co/Comfy-Org/Qwen-Image/resolve/main/split_files/text_encoders/qwen_2.5_vl_7b_fp8_scaled.safetensors && \
    curl -L -o /comfyui/models/vae/qwen_image_vae.safetensors https://huggingface.co/Comfy-Org/Qwen-Image/resolve/main/split_files/vae/qwen_image_vae.safetensors && \
    curl -L -o /comfyui/models/loras/Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors https://huggingface.co/lightx2v/Qwen-Image-Edit-2511-Lightning/resolve/main/Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors && \
    curl -L -o /comfyui/models/loras/qwen-image-edit-plus-nsfw-lora.safetensors https://huggingface.co/ScottzillaSystems/qwen-image-edit-plus-nsfw-lora/resolve/main/qwen-image-edit-plus-nsfw-lora.safetensors && \
    ls -lh /comfyui/models/unet /comfyui/models/clip /comfyui/models/vae /comfyui/models/loras
