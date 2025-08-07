# Minimal Test (FiveM Resource)

## What It Is
A minimal FiveM resource for testing server functionality and resource loading. Perfect for verifying your FiveM server setup and learning resource development basics.

## What It Can Do
* Test FiveM resource loading system
* Verify server configuration
* Provide a simple "Hello World" style resource
* Demonstrate basic resource structure
* Show proper fxmanifest.lua configuration
* Test client side script execution
* Help troubleshoot FiveM development environment

## How To Use

### Installation
1. Copy the entire `minimal-test` folder to your FiveM server's `resources` directory
2. Add `ensure minimal-test` to your server.cfg file
3. Start or restart your FiveM server

### Requirements
* FiveM server (any recent version)
* Basic server configuration
* Access to server console/logs

### What It Does
* Loads as a FiveM resource
* Executes client side script when players connect
* Prints "[MINIMAL-TEST] LOADED AND READY" to console
* Confirms resource system is working

### File Structure
```
minimal-test/
├── fxmanifest.lua    # Resource configuration
├── client.lua        # Client side script
└── README.md         # This documentation
```

### Expected Behavior
**Server Console:**
```
Started resource minimal-test
```

**Client Console (F8):**
```
[MINIMAL-TEST] LOADED AND READY
```

### Resource Configuration
```lua
fx_version 'bodacious'
game 'gta5'
client_script 'client.lua'
```

### Use Cases
* Testing new FiveM server installations
* Learning FiveM resource development
* Troubleshooting resource loading issues
* Template for new resources
* Verifying client script execution
* Quick server functionality check

### Customization
* Add server side scripts by including `server_script 'server.lua'`
* Modify client.lua to add more functionality
* Change resource name in fxmanifest.lua
* Add dependencies or other resources

### Tips
* Check server console for loading messages
* Use F8 in game to see client console output
* Perfect starting point for learning FiveM development
* Keep this resource for quick testing
* Can be used as template for new resources

### Troubleshooting
**Resource won't start:**
* Check fxmanifest.lua syntax
* Verify file permissions
* Ensure resource is in correct folder

**No console output:**
* Check if resource actually loaded
* Verify client.lua syntax
* Make sure you're connected to the server

**Server errors:**
* Check server console for detailed error messages
* Verify FiveM server version compatibility
* Ensure proper folder structure