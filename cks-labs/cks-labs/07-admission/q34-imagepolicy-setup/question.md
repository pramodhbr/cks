# Q34. Enable ImagePolicyWebhook

Files are in `/etc/kubernetes/admission/`. Make the config fail closed (`defaultAllow: false`), set the webhook server to `https://image-bouncer.invalid:1323/image_policy`, and enable the plugin. Creating a Pod must then be refused.
