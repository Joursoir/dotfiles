MOVE = mv -i
COPY = cp -i

.PHONY: nop bash grub i3 polybar niri waybar fonts

nop:
	@echo "Please, look over Makefile before executing any targets."
	@echo "They can overwrite your script. Be careful!"

bash:
	@if [ -f .bashrc.local ]; then \
		[ ! -f ~/.bashrc.local ] || $(MOVE) ~/.bashrc.local ~/.bashrc.local-old || exit 1; \
		$(COPY) -p .bashrc.local ~/; \
	fi
	$(MOVE) ~/.bashrc ~/.bashrc-old
	$(COPY) .bashrc ~
	$(MOVE) ~/.bash_profile ~/.bash_profile-old
	$(COPY) .bash_profile ~
	$(MOVE) ~/.bash_prompt ~/.bash_prompt-old
	$(COPY) .bash_prompt ~
	$(MOVE) ~/.aliases ~/.aliases-old
	$(COPY) .aliases ~

grub:
	$(MOVE) /etc/default/grub /etc/default/grub-old
	$(COPY) grub/default/grub /etc/default/grub

i3:
	$(MOVE) ~/.config/i3/config ~/.config/i3/config-old
	$(COPY) dotconfig/i3/config ~/.config/i3/config

polybar:
	$(MOVE) ~/.config/polybar/* ~/.config/polybar-old/.
	$(COPY) -r dotconfig/polybar ~/.config/.

niri:
	$(MOVE) ~/.config/niri/config.kdl ~/.config/niri/config-old.kdl
	$(COPY) dotconfig/niri/config.kdl ~/.config/niri/config.kdl

waybar:
	mkdir -p "$(HOME)/.config/waybar"
	$(COPY) -r dotconfig/waybar/. "$(HOME)/.config/waybar/"

fonts:
	$(COPY) -r fonts ~/.local/share
	fc-cache -f -v
