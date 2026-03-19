# STM32CubeIDE Blank Project - How To Use

This file is the stable setup guide for students.

If `README.md` is replaced by student project notes, keep this file so the Codespaces setup instructions remain available.

## What Happens Automatically

When this repository is opened in GitHub Codespaces:
- A dev container is created using Ubuntu 24.04.
- STM32 VS Code extensions are installed.
- Embedded build tools are installed (for example `arm-none-eabi-gcc`, `cmake`, `ninja`, `openocd`).

## Student Steps

1. Open this repository on GitHub.
2. Select `Code` -> `Codespaces` -> `Create codespace on main`.
3. Wait for the container setup to finish.
4. In VS Code, confirm STM32 extensions are installed.
5. Start coding/building your STM32 project.

## Generate .bin From ELF - You must add this! 

At the bottom of your project CMakeLists.txt, add the following block so each build also creates a `.bin` file:

	# Create .bin from the ELF using the toolchain objcopy
	add_custom_command(TARGET ${CMAKE_PROJECT_NAME} POST_BUILD
		COMMAND ${CMAKE_OBJCOPY} -O binary
			$<TARGET_FILE:${CMAKE_PROJECT_NAME}>
			${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_PROJECT_NAME}.bin
		BYPRODUCTS
			${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_PROJECT_NAME}.bin
		COMMENT "Generating .bin from ELF"
	)

After a successful build, the `.bin` output is in your build folder:
- `${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_PROJECT_NAME}.bin`
- For example build/Debug/Unit_4_Blinky.bin 

Students can download this `.bin` file from Codespaces and flash hardware locally.

## Important Notes

- GitHub-hosted Codespaces usually cannot access local USB hardware tools (such as ST-LINK) directly.
- Codespaces is ideal for editing/building/checking code.
- Flashing and live hardware debugging are typically done in a local environment.

## Setup Files In This Repo

- `.devcontainer/devcontainer.json`
- `.devcontainer/setup.sh`

