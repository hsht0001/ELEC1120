# STM32CubeIDE Blank Project
This repository is configured for GitHub Codespaces with a dev container.

When a student opens this repo in Codespaces, the environment will automatically:
- Start an Ubuntu 24.04 dev container.
- Install STM32 VS Code extensions.
- Install common STM32 build tools (`arm-none-eabi-gcc`, `cmake`, `ninja`, `openocd`, etc.).

## Student Workflow

1. Open the repository on GitHub.
2. Click `Code` -> `Codespaces` -> `Create codespace on main`.
3. Wait for container creation to finish.
4. Open the VS Code Extensions panel and confirm STM32 extensions are installed.

## Dev Container Files

- `.devcontainer/devcontainer.json`: container definition and extension auto-install list.
- `.devcontainer/setup.sh`: post-create script that installs CLI toolchain packages.

## Notes

- Hardware USB debug probes (for example ST-LINK) are typically not available directly inside GitHub-hosted Codespaces.
- Codespaces is best for code editing, static analysis, and building. Flashing/debugging on real hardware is usually done locally.

## Build Output For Flashing - You must add this!

Students should add this to the bottom of their project CMakeLists.txt to produce a `.bin` file from the ELF:

	# Create .bin from the ELF using the toolchain objcopy
	add_custom_command(TARGET ${CMAKE_PROJECT_NAME} POST_BUILD
		COMMAND ${CMAKE_OBJCOPY} -O binary
			$<TARGET_FILE:${CMAKE_PROJECT_NAME}>
			${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_PROJECT_NAME}.bin
		BYPRODUCTS
			${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_PROJECT_NAME}.bin
		COMMENT "Generating .bin from ELF"
	)

For the first task this will generate - For example build/Debug/Unit_4_Blinky.bin 


The generated file can be downloaded from Codespaces and flashed on local hardware.