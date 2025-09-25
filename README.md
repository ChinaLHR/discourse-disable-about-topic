# Discourse Disable About Topic

A Discourse plugin that disables the automatic creation of "About" topics when creating new categories.

## Features

- Prevents automatic creation of About topics for new categories
- Simple on/off toggle via admin settings
- Does not affect existing categories or their About topics

## Installation

1. Add the plugin to your `app.yml`:
```yaml
hooks:
  after_code:
    - exec:
        cd: $home/plugins
        cmd:
          - git clone https://github.com/ChinaLHR/discourse-disable-about-topic.git
```

2. Rebuild your container:
```bash
./launcher rebuild app
```

## Configuration

1. Enable the plugin in Admin → Plugins
2. Go to Admin → Settings → Disable About Topic
3. Enable "Disable automatic creation of About topics when creating new categories"

## How it works

When enabled, this plugin prevents Discourse from automatically creating About topics when new categories are created. Existing About topics remain unaffected.

## License

MIT
