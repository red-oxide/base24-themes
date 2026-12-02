# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# The Plymouth script for nixosModules.plymouth: the theme's background, the
# logo turning while the system boots, and prompts and messages in the
# theme's text color. `rgb` gives a color as Plymouth's "r, g, b" (0–1).
{ rgb, animated }:

''
  cx = Window.GetWidth() / 2;
  cy = Window.GetHeight() / 2;
  prompt_y = Window.GetHeight() * 0.85;
  message_y = Window.GetHeight() * 0.75;

  Window.SetBackgroundTopColor(${rgb "base00"});
  Window.SetBackgroundBottomColor(${rgb "base00"});

  logo.image = Image("logo.png");
  logo.sprite = Sprite(logo.image);
  logo.sprite.SetPosition(cx - logo.image.GetWidth() / 2, cy - logo.image.GetHeight() / 2, 1);

  # One turn in 64 frames, eased so it pauses between thirds (the snowflake
  # looks the same every third of a turn). Rotated once, up front.
  frames = 64;
  spinning = ${if animated then "1" else "0"};
  for (i = 0; i < frames; i++) {
    t = i / frames * 3;
    third = Math.Int(t);
    eased = third + (1 - Math.Cos(Math.Pi * (t - third))) / 2;
    turn[i] = logo.image.Rotate(2 * Math.Pi * eased / 3);
  }
  tick = 0;

  fun refresh() {
    if (spinning) {
      tick = (tick + 1) % (frames * 2);
      logo.sprite.SetImage(turn[Math.Int(tick / 2)]);
    }
  }
  Plymouth.SetRefreshFunction(refresh);

  fun stop_spinning() {
    spinning = 0;
    logo.sprite.SetImage(logo.image);
  }

  # Text centered at a height, replacing what was there.
  fun centered(text, y) {
    t.image = Image.Text(text, ${rgb "base05"});
    t.sprite = Sprite(t.image);
    t.sprite.SetPosition(cx - t.image.GetWidth() / 2, y - t.image.GetHeight() / 2, 1);
    return t;
  }

  bullet = Image.Text("•", ${rgb "base16"});

  # Globals, so the callbacks below set these rather than locals (a sprite
  # is shown only while something holds it).
  prompt = null;
  dots = null;
  answer = null;
  note = null;

  fun password(prompt_text, count) {
    stop_spinning();
    prompt = centered(prompt_text, prompt_y);
    dots = null;
    start = cx - count * bullet.GetWidth() / 2;
    for (i = 0; i < count; i++) {
      dots[i] = Sprite(bullet);
      dots[i].SetPosition(start + i * bullet.GetWidth(), prompt_y + bullet.GetHeight(), 1);
    }
  }
  Plymouth.SetDisplayPasswordFunction(password);

  fun question(prompt_text, entry) {
    stop_spinning();
    prompt = centered(prompt_text, prompt_y);
    answer = centered(entry, prompt_y + 2 * bullet.GetHeight());
  }
  Plymouth.SetDisplayQuestionFunction(question);

  fun message(text) {
    note = centered(text, message_y);
  }
  Plymouth.SetMessageFunction(message);

  fun normal() {
    prompt = null;
    dots = null;
    answer = null;
    note = null;
    spinning = ${if animated then "1" else "0"};
  }
  Plymouth.SetDisplayNormalFunction(normal);

  fun quit() {
    prompt = null;
    dots = null;
    stop_spinning();
  }
  Plymouth.SetQuitFunction(quit);
''
