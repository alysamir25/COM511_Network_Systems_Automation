vagrant@vagrant:~/Desktop$ unzip c7200-adventerprisek9-mz.153-3.XB12.bin > c7200-adventerprisek9-mz.153-3.XB12.image
unzip:  cannot find or open c7200-adventerprisek9-mz.153-3.XB12.bin, c7200-adventerprisek9-mz.153-3.XB12.bin.zip or c7200-adventerprisek9-mz.153-3.XB12.bin.ZIP.
vagrant@vagrant:~/Desktop$ unzip -p c7200-adventerprisek9-mz.153-3.XB12.bin > c7200-adventerprisek9-mz.153-3.XB12.image
vagrant@vagrant:~/Desktop$ unzip -p c3725-adventerprisek9-mz.124-15.T14.bin > c3725-adventerprisek9-mz.124-15.T14.image
vagrant@vagrant:~/Desktop$ systemctl stop gns3
vagrant@vagrant:~/Desktop$ gns3
2026-12-02 10:47:26 INFO root:126 Log level: INFO
2026-12-02 10:47:26 INFO main:261 GNS3 GUI version 2.2.61
2026-12-02 10:47:26 INFO main:262 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-02 10:47:26 INFO main:263 Application started with /usr/bin/gns3
2026-12-02 10:47:27 WARNING main_window.py:1229 Another GNS3 GUI is already running. Continue?
2026-12-02 10:47:33 INFO local_server:339 Not the main GUI, will not auto start the server
2026-12-02 10:47:33 INFO controller:440 Listening for controller notifications on 'ws://localhost:3080/v2/notifications/ws'
2026-12-02 10:47:41 INFO project:650 Listening for project notifications on 'ws://localhost:3080/v2/projects/83e9c73d-e612-417e-b361-289025b4b940/notifications/ws'
2026-12-02 10:58:05 INFO dialogs.appliance_wizard:259 Image '/vagrant/router-images/c7200-adventerprisek9-mz.153-3.XB12.image' has been successfully uploaded
2026-12-02 10:59:30 INFO dialogs.appliance_wizard:259 Image '/vagrant/router-images/c3725-adventerprisek9-mz.124-15.T14.image' has been successfully uploaded
2026-12-02 11:04:53 WARNING graphics_view.py:1136 This node must be started before a console can be opened
2026-12-02 11:59:12 CRITICAL project_dialog.py:284 Project "Sirius_Network" is opened, it cannot be overwritten
2026-12-02 12:26:49 INFO project:735 Pulling 'adosztal/network_automation:latest' from Docker repository
2026-12-02 12:29:11 CRITICAL appliance_wizard.py:246 The selected server does not support KVM. A Linux server or the GNS3 VM running in VMware is required.
vagrant@vagrant:~/Desktop$ gns3
2026-12-02 12:36:40 INFO root:126 Log level: INFO
2026-12-02 12:36:40 INFO main:261 GNS3 GUI version 2.2.61
2026-12-02 12:36:40 INFO main:262 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-02 12:36:40 INFO main:263 Application started with /usr/bin/gns3
2026-12-02 12:37:02 INFO controller:440 Listening for controller notifications on 'ws://localhost:3080/v2/notifications/ws'
2026-12-02 12:37:27 INFO project:650 Listening for project notifications on 'ws://localhost:3080/v2/projects/83e9c73d-e612-417e-b361-289025b4b940/notifications/ws'
2026-12-02 12:37:38 ERROR template_manager:226 Error while creating node from template: Docker has returned an error: 409 Conflict. The container name "/GNS3.NetworkAutomation-1.83e9c73d-e612-417e-b361-289025b4b940" is already in use by container "9b4255255a3c0a59ccf20a9b2a66ffc91e358e3893532754ce3d943103f60ff5". You have to remove (or rename) that container to be able to reuse that name.
2026-12-02 12:46:15 ERROR template_manager:226 Error while creating node from template: Docker has returned an error: 409 Conflict. The container name "/GNS3.NetworkAutomation-2.83e9c73d-e612-417e-b361-289025b4b940" is already in use by container "4ceeb63c4dced6fc9cc22b9f06157e91328a70bc3e2de8907366a1cceb81b609". You have to remove (or rename) that container to be able to reuse that name.
2026-12-02 12:49:00 ERROR template_manager:226 Error while creating node from template: Docker has returned an error: 409 Conflict. The container name "/GNS3.NetworkAutomation-3.83e9c73d-e612-417e-b361-289025b4b940" is already in use by container "e86325a467f76c0ce5fdfba462c3c2a6cd3096ea9558fae1a99df24790e50e31". You have to remove (or rename) that container to be able to reuse that name.
2026-12-02 12:50:51 ERROR template_manager:226 Error while creating node from template: Docker has returned an error: 409 Conflict. The container name "/GNS3.NetworkAutomation-4.83e9c73d-e612-417e-b361-289025b4b940" is already in use by container "f252721d9a8bb826d1b623946027bd8821c1fe66807c82d4b788674e874d6f00". You have to remove (or rename) that container to be able to reuse that name.
2026-12-03 09:31:45 ERROR template_manager:226 Error while creating node from template: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-5.83e9c73d-e612-417e-b361-289025b4b940
2026-12-03 09:36:09 INFO main:292 Signal received exiting the application
2026-12-03 09:36:17 ERROR controller:461 Websocket controller notification stream error: The remote host closed the connection
2026-12-03 09:36:17 ERROR compute_manager:96 Error while getting compute list: Connection refused (localhost:3080)
vagrant@vagrant:~/Desktop$ gns3 &
[1] 4190
vagrant@vagrant:~/Desktop$ 2026-12-03 09:36:59 INFO root:126 Log level: INFO
2026-12-03 09:36:59 INFO main:261 GNS3 GUI version 2.2.61
2026-12-03 09:36:59 INFO main:262 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-03 09:36:59 INFO main:263 Application started with /usr/bin/gns3
2026-12-03 09:37:45 CRITICAL utils.progress_dialog:181 WaitForConnectionWorker thread stopping with an error: Could not connect to localhost on port 3080: [Errno 111] Connection refused
2026-12-03 09:37:45 CRITICAL progress_dialog.py:183 Could not connect to localhost on port 3080: [Errno 111] Connection refused
^C
[1]+  Done                    gns3
vagrant@vagrant:~/Desktop$ gns3 &
[1] 4240
vagrant@vagrant:~/Desktop$ 2026-12-03 09:40:39 INFO root:126 Log level: INFO
2026-12-03 09:40:39 INFO main:261 GNS3 GUI version 2.2.61
2026-12-03 09:40:39 INFO main:262 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-03 09:40:39 INFO main:263 Application started with /usr/bin/gns3
2026-12-03 09:40:45 INFO controller:440 Listening for controller notifications on 'ws://localhost:3080/v2/notifications/ws'
2026-12-03 09:40:57 CRITICAL topology.py:258 Error transferring http://admin@localhost:3080/v2/projects/load - server replied: Forbidden (localhost:3080)
2026-12-03 09:41:55 CRITICAL topology.py:258 Error transferring http://admin@localhost:3080/v2/projects/load - server replied: Forbidden (localhost:3080)
2026-12-03 09:43:07 ERROR compute_manager:96 Error while getting compute list: Connection refused (localhost:3080)
2026-12-03 09:43:23 INFO main:292 Signal received exiting the application
^C
[1]+  Done                    gns3
vagrant@vagrant:~/Desktop$ gns3 &
[1] 4327
vagrant@vagrant:~/Desktop$ 2026-12-03 09:51:11 INFO root:126 Log level: INFO
2026-12-03 09:51:11 INFO main:261 GNS3 GUI version 2.2.61
2026-12-03 09:51:11 INFO main:262 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-03 09:51:11 INFO main:263 Application started with /usr/bin/gns3
2026-12-03 09:51:20 INFO controller:440 Listening for controller notifications on 'ws://localhost:3080/v2/notifications/ws'
2026-12-03 09:51:33 CRITICAL topology.py:258 Error transferring http://admin@localhost:3080/v2/projects/load - server replied: Forbidden (localhost:3080)
2026-12-03 10:46:46 CRITICAL topology.py:258 Error transferring http://admin@localhost:3080/v2/projects/load - server replied: Forbidden (localhost:3080)
^C
[1]+  Done                    gns3
vagrant@vagrant:~/Desktop$ gns3 &
[1] 5550
vagrant@vagrant:~/Desktop$ 2026-12-04 19:45:07 INFO root:126 Log level: INFO
2026-12-04 19:45:07 INFO main:261 GNS3 GUI version 2.2.61
2026-12-04 19:45:07 INFO main:262 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-04 19:45:07 INFO main:263 Application started with /usr/bin/gns3
2026-12-04 19:45:18 INFO controller:440 Listening for controller notifications on 'ws://localhost:3080/v2/notifications/ws'
2026-12-04 19:46:07 INFO controller:440 Listening for controller notifications on 'ws://127.0.0.1:3080/v2/notifications/ws'
2026-12-04 19:46:07 INFO controller:440 Listening for controller notifications on 'ws://127.0.0.1:3080/v2/notifications/ws'
2026-12-04 19:47:59 INFO project:650 Listening for project notifications on 'ws://127.0.0.1:3080/v2/projects/83e9c73d-e612-417e-b361-289025b4b940/notifications/ws'
2026-12-04 20:16:28 ERROR template_manager:226 Error while creating node from template: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-3.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:22:40 ERROR template_manager:226 Error while creating node from template: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-4.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:54:16 ERROR template_manager:226 Error while creating node from template: Docker timeout POST containers/create?name=GNS3.NetworkAutomationUpdated-2.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:54:46 ERROR template_manager:226 Error while creating node from template: Docker timeout POST containers/create?name=GNS3.NetworkAutomationUpdated-3.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:59:40 WARNING preferences_dialog.py:224 You have unsaved preferences in Docker containers.

Continue without saving?
2026-12-04 21:02:56 CRITICAL project_dialog.py:284 Project "Sirius_Network" is opened, it cannot be overwritten
2026-12-04 21:11:32 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:32 ERROR node:496 error while deleting NetworkAutomationUpdated-5: Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:32 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:32 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:32 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:33 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:33 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:33 ERROR node:496 error while deleting NetworkAutomationUpdated-5: Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:33 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:34 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist
2026-12-04 21:11:34 CRITICAL graphics_view.py:1646 Node ID 91442824-ca48-4120-85f9-3d12331abc78 doesn't exist

