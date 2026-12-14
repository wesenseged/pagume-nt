function update()
	noctalia.setUpdateInterval(1000)
	barWidget.setText("Meow")
	barWidget.setGlyph("cat")
end

function onClick()
	noctalia.notify("Kitty", "Welcome")
end
