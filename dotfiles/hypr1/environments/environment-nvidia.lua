-- =========================================================
-- ENVIRONMENT : NVIDIA
-- =========================================================

-- -----------------------------------------------------
-- NVIDIA Environment Variables
-- https://wiki.hypr.land/Nvidia/
-- -----------------------------------------------------
hl.config.env = {

	LIBVA_DRIVER_NAME = "nvidia",
	GBM_BACKEND = "nvidia-drm",
	__GLX_VENDOR_LIBRARY_NAME = "nvidia",

	-- __GL_VRR_ALLOWED = "1",
	-- WLR_DRM_NO_ATOMIC = "1",
}

-- -----------------------------------------------------
-- Cursor Settings
-- -----------------------------------------------------
hl.config.cursor = {

	no_hardware_cursors = true,
}

