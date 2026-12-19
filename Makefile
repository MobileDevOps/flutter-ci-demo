.PHONY: update install doctor prepare

update:
	brew update

install: update
	brew install --cask flutter

doctor:
	flutter doctor

prepare:
	flutter precache