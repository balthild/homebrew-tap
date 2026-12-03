cask "calendar-shouter" do
	name "CalendarShouter"
	desc "Intrusive, non-overlookable alerts for your scheduled events"
	homepage "https://github.com/balthild/CalendarShouter"

	version "0.2.1"
	sha256 "9f55cc8c025e31f73e7086d3c293b1379eddb3ab3356f4b8b42fe6de0e9f590a"
	url "https://github.com/balthild/CalendarShouter/releases/download/v#{version}/CalendarShouter-v#{version}.dmg"

	depends_on arch: :arm64
	depends_on macos: :sequoia

	app "CalendarShouter.app"

	preflight_steps do
		run "xattr", args: [
			"-rd", "com.apple.quarantine",
			"{{staged_path}}/CalendarShouter.app",
		]
	end
end
