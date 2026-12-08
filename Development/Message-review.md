# Application message review

Status: **Approved and implemented locally.** Original wording is retained in this table as the review baseline; application source now uses the approved suggestions.

This inventory covers authored native-app labels, accessibility text, alerts, progress, errors, Recovery instructions, previews and debug simulation copy. Exact repeated strings share a row. Current text preserves Swift interpolation; proposed `{name}` values are placeholders, not literal text. Declared strings may not appear in every flow. Machine protocol values and arbitrary runtime diagnostics are covered separately below, rather than presented as a finite list of possible messages.

Approve individual row IDs or groups; “Keep” explicitly recommends retaining the current wording.

| ID | Current text | Suggested text | Review note | Approval |
| --- | --- | --- | --- | --- |
| M001 | The current Asahi installer does not support this Apple model. | This installer doesn’t support this Mac model yet. | Simplify wording and clarify the next action.<br>`MacHostInspection.swift` | Approved |
| M002 | Installation preparation requires the internal APFS system store. | Start this installer from macOS on your Mac’s internal storage. | Simplify wording and clarify the next action.<br>`MacHostInspection.swift` | Approved |
| M003 | macOS | Keep — macOS | Keep; clear label, value, or technical detail.<br>`InstallerComponents.swift`, `PlainLanguage.swift` | Approved |
| M004 | Unallocated | Keep — Unallocated | Keep; clear label, value, or technical detail.<br>`InstallerComponents.swift` | Approved |
| M005 | Omarchy | Keep — Omarchy | Keep; clear label, value, or technical detail.<br>`InstallerComponents.swift`, `OmarchyWordmark.swift` | Approved |
| M006 | Disk allocation | Disk space | Simplify wording and clarify the next action.<br>`InstallerComponents.swift` | Approved |
| M007 | macOS \(PlainLanguage.bytes(macOSBytes)), Omarchy \(PlainLanguage.bytes(omarchyBytes)), unallocated \(PlainLanguage.bytes(unallocatedBytes)) | Keep — macOS \(PlainLanguage.bytes(macOSBytes)), Omarchy \(PlainLanguage.bytes(omarchyBytes)), unallocated \(PlainLanguage.bytes(unallocatedBytes)) | Keep; clear label, value, or technical detail.<br>`InstallerComponents.swift` | Approved |
| M008 | \(step.number) | Keep — \(step.number) | Keep; clear label, value, or technical detail.<br>`InstallerComponents.swift` | Approved |
| M009 | Pinned engine inspection failed validation (\(String(describing: error))). Installation remains locked. | The disk compatibility check failed. Installation is unavailable. Details: {error} | Simplify wording and clarify the next action.<br>`LiveInstallerEnvironment.swift` | Approved |
| M010 | \(channel.rawValue.uppercased()) · \(release.assets.payload.fileURL.lastPathComponent) | {channel} · {release} | Keep low-level identifiers in technical details; retain their exact values there.<br>`LiveInstallerEnvironment.swift` | Approved |
| M011 | \(host.identity.chip) · \(PlainLanguage.bytes(host.storage.containerFreeBytes)) free | Keep — \(host.identity.chip) · \(PlainLanguage.bytes(host.storage.containerFreeBytes)) free | Keep; clear label, value, or technical detail.<br>`LiveInstallerEnvironment.swift` | Approved |
| M012 | \(review.plan.storeIdentifier) · \(review.plan.sourceIdentifier) · \(review.plan.candidateKind == "free" ? "Use free space" : "Resize macOS container") | Internal storage · {Use free space / Resize macOS} | Keep low-level identifiers in technical details; retain their exact values there.<br>`LiveInstallerEnvironment.swift` | Approved |
| M013 | Omarchy MX Mac Installer refused a duplicate or unsafe launch: \(error)\n | Keep — Omarchy MX Mac Installer refused a duplicate or unsafe launch: \(error)\n | Keep; clear label, value, or technical detail.<br>`OmarchyAppleInstallerApp.swift` | Approved |
| M014 | Simulation requires a debug build | Simulation is available in debug builds only. | Simplify wording and clarify the next action.<br>`OmarchyAppleInstallerApp.swift` | Approved |
| M015 | RC · BETA | Release candidate | Use release candidate consistently; RC and beta are different release stages.<br>`OnePageInstallerView.swift` | Approved |
| M016 | Stable | Keep — Stable | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift`, `SimulationDashboard.swift`, `PlainLanguage.swift` | Approved |
| M017 | Back to disk size | Edit disk size | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M018 | Close | Keep — Close | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift`, `PlainLanguage.swift` | Approved |
| M019 | Check again | Keep — Check again | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift`, `PlainLanguage.swift` | Approved |
| M020 | Technical details | Keep — Technical details | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M021 | Copy details | Copy error details | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M022 | A new installation is locked until the previous outcome is resolved. Keep power connected. | The previous installation result must be checked before you can start again. Keep your Mac connected to power. | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M023 | Last verified activity | Last verified steps | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M024 | No verified checkpoint was received. This does not prove that no disk changes occurred. | No completed disk step was confirmed. Disk changes may still have started. | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M025 | Keep these instructions on another device before shutting down. | Save these steps on another device before shutting down. | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M026 | Copy Recovery instructions | Copy Recovery steps | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M027 | \($0.number). \($0.title) | Keep — \($0.number). \($0.title) | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M028 | \(PlainLanguage.bytes(completed)) of \(PlainLanguage.bytes(total)) | Keep — \(PlainLanguage.bytes(completed)) of \(PlainLanguage.bytes(total)) | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M029 | macOS  | Keep — macOS  | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M030 | Omarchy  | Keep — Omarchy  | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M031 | Omarchy size | Space for Omarchy | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M032 | Size | Keep — Size | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M033 | Omarchy size in gigabytes | Keep — Omarchy size in gigabytes | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M034 | GB | Keep — GB | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M035 | Apply size | Keep — Apply size | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M036 | Apply size (Return) | Keep — Apply size (Return) | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M037 | Cancel size edit | Keep — Cancel size edit | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M038 | Cancel size edit (Escape) | Keep — Cancel size edit (Escape) | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M039 | Unallocated: \(PlainLanguage.bytes(plan.unallocatedBytes(for: displayedOmarchyBytes))). macOS keeps its current capacity. | {free} remains unallocated. macOS keeps its current size. | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M040 | Omarchy receives the space shown above. The remaining macOS capacity is shown on the left. Recovery authorization follows after shutdown. | Omarchy will use the space shown above. Finish setup in Recovery after restarting. | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M041 | Choose between \(PlainLanguage.bytes(plan.minimumBytes)) and \(PlainLanguage.bytes(plan.maximumBytes)). The engine verifies the final allocation. | Available range: {minimum}–{maximum}. Your chosen size is checked before installation. | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M042 | Step \(min(progress.stageIndex + 1, progress.stageLabels.count)) of \(progress.stageLabels.count) | Keep — Step \(min(progress.stageIndex + 1, progress.stageLabels.count)) of \(progress.stageLabels.count) | Keep; clear label, value, or technical detail.<br>`OnePageInstallerView.swift` | Approved |
| M043 | Activity details | View activity | Simplify wording and clarify the next action.<br>`OnePageInstallerView.swift` | Approved |
| M044 | Apple M4 · \(device) | Simulated Apple M4 · {model} | Simplify wording and clarify the next action.<br>`PreviewInstallerEnvironment.swift` | Approved |
| M045 | Apple M1 Pro · \(PlainLanguage.bytes(free)) free | Simulated Apple M1 Pro · {free} free | Simplify wording and clarify the next action.<br>`PreviewInstallerEnvironment.swift` | Approved |
| M046 | 128 GB | Keep — 128 GB | Keep; clear label, value, or technical detail.<br>`PreviewInstallerEnvironment.swift` | Approved |
| M047 | Recorded preview | Recorded simulation | Simplify wording and clarify the next action.<br>`PreviewInstallerEnvironment.swift` | Approved |
| M048 | Simulation uses a dummy account. Do not enter a real password. | This simulation uses a test account. No real password is needed. | Simplify wording and clarify the next action.<br>`CredentialSheet.swift` | Approved |
| M049 | Use the macOS account that owns this Mac. Its login password authorizes the reviewed disk changes and Recovery setup; it is not an Omarchy account password. | Use a macOS account authorized to install on this Mac. Your password authorizes the disk changes you reviewed and the Recovery setup. | Simplify wording and clarify the next action.<br>`CredentialSheet.swift` | Approved |
| M050 | SIMULATION · This Mac will not be changed | SIMULATION · No changes to your Mac | Simplify wording and clarify the next action.<br>`SimulationDashboard.swift` | Approved |
| M051 | Scenario | Keep — Scenario | Keep; clear label, value, or technical detail.<br>`SimulationDashboard.swift` | Approved |
| M052 | Reset simulation | Keep — Reset simulation | Keep; clear label, value, or technical detail.<br>`SimulationDashboard.swift` | Approved |
| M053 | Test channel | Keep — Test channel | Keep; clear label, value, or technical detail.<br>`SimulationDashboard.swift` | Approved |
| M054 | RC | Release candidate | Use release candidate consistently; RC and beta are different release stages.<br>`SimulationDashboard.swift`, `PlainLanguage.swift` | Approved |
| M055 | Slow events | Slow playback | Simplify wording and clarify the next action.<br>`SimulationDashboard.swift` | Approved |
| M056 | Dark appearance | Dark mode | Simplify wording and clarify the next action.<br>`SimulationDashboard.swift` | Approved |
| M057 | No downloads, helper, disk writes, shutdown, or real credentials. Scenario and speed changes reset the simulated session. | Test data only: no downloads, disk changes, or shutdown. Changing the scenario or speed restarts the simulation. | Simplify wording and clarify the next action.<br>`SimulationDashboard.swift` | Approved |
| M058 | User names are at most 255 characters. | Account names can contain up to 255 characters. | Simplify wording and clarify the next action.<br>`CredentialInput.swift` | Approved |
| M059 | Use the short account name: letters, numbers, dot, underscore, hyphen. | Use your short macOS account name (letters, numbers, dots, underscores, or hyphens). | Simplify wording and clarify the next action.<br>`CredentialInput.swift` | Approved |
| M060 | That password is too long to pass to Apple’s tool. | This password exceeds the supported length. | Simplify wording and clarify the next action.<br>`CredentialInput.swift` | Approved |
| M061 | Remove line breaks from the password. | Enter the password without line breaks or null characters. | Simplify wording and clarify the next action.<br>`CredentialInput.swift` | Approved |
| M062 | Enter a size from \(display(minimumBytes)) to \(display(maximumBytes)) GB. Use a decimal point for fractions. | Enter {minimum}–{maximum} GB using numbers and a decimal point. | Simplify wording and clarify the next action.<br>`DiskSizeInput.swift` | Approved |
| M063 | Verified release | Keep — Verified release | Keep; clear label, value, or technical detail.<br>`InstallerEnvironment.swift` | Approved |
| M064 | Internal storage | Keep — Internal storage | Keep; clear label, value, or technical detail.<br>`InstallerEnvironment.swift` | Approved |
| M065 | The available space allows \(PlainLanguage.bytes(plan.omarchyBytes)), adjusted from \(PlainLanguage.bytes(requested)). Review this allocation before installing. | The available disk space limits Omarchy to {confirmed size}. Review the updated size before installing. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M066 | Nothing was authorized. The disk must be inspected and planned again. | The plan needs a new disk check. Nothing was authorized. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M067 | Nothing was authorized. Inspect this Mac and review the plan again. | Check this Mac and review the plan again. Nothing was authorized. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M068 | Nothing was authorized. The installation remains stopped. | Authorization wasn’t granted. Installation remains stopped. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M069 | Simulation: shutdown request accepted. This Mac stays on. | Simulation complete: shutdown would begin now. Your Mac stays on. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M070 | Simulation: shutdown failed. The instructions remain available. | Simulated shutdown failed. You can still use the Recovery steps below. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M071 | Shutdown requested. If another app cancels it, use Apple menu → Shut Down when ready. | Shutdown requested. If another app stops it, save your work and choose Apple menu → Shut Down. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M072 | Could not request shutdown. Save your work, then choose Apple menu → Shut Down. Keep these instructions for the next step. | Your Mac couldn’t shut down. Save your work, then choose Apple menu → Shut Down. Keep the Recovery steps handy. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M073 | The installation stopped safely | The installer encountered an error | Simplify wording and clarify the next action.<br>`InstallerSession.swift`, `PlainLanguage.swift` | Approved |
| M074 | Review the last trusted checkpoint before continuing. | Check the last verified installation step before continuing. | Simplify wording and clarify the next action.<br>`InstallerSession.swift` | Approved |
| M075 | Successful install and Recovery | Successful installation → Recovery | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M076 | Large free extent · preserve macOS | Free space available · retain macOS | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M077 | Unsupported Mac | Keep — Unsupported Mac | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M078 | Engine unavailable | Keep — Engine unavailable | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M079 | Existing installation | Keep — Existing installation | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M080 | Missing helper | Installation service missing | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M081 | Download interrupted | Keep — Download interrupted | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M082 | Download verification failed | Keep — Download verification failed | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M083 | Installer out of date | Outdated installer | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M084 | Empty release channel | Keep — Empty release channel | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M085 | No eligible disk space | Not enough usable space | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M086 | Disk limit changes during replan | Disk size adjusted during review | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M087 | Plan changes before approval | Keep — Plan changes before approval | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M088 | First credentials rejected | Credentials rejected on first attempt | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M089 | Connection lost after disk checkpoint | Connection lost after a disk change | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M090 | Helper returns no outcome | Installation result missing | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M091 | Helper fails after disk checkpoint | Installation service fails after a disk change | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M092 | Live progress interrupted | Keep — Live progress interrupted | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M093 | Recovery fails, then retry succeeds | Keep — Recovery fails, then retry succeeds | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M094 | Manual recovery required | Keep — Manual recovery required | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M095 | Shutdown request fails | Keep — Shutdown request fails | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M096 | Installed-system verification handoff | Installation complete → first-boot check | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M097 | Installation media handoff | Installation media required | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M098 | Choose another size. The simulated disk limit shrinks to the original allocation; the returned size must replace your choice and clear acknowledgement. | Choose a larger size, then apply it. The simulated limit returns to the original size. Confirm the displayed size resets and acknowledgement clears. | Correct the simulation instructions to match the current control flow.<br>`InstallerSimulation.swift` | Approved |
| M099 | Continue and approve the plan. Install stays disabled; cancel and use Back to disk size. | Approve the plan. Install must remain unavailable. Use Edit disk size to return to review. | Correct the simulation instructions to match the current control flow.<br>`InstallerSimulation.swift` | Approved |
| M100 | Use the dummy credentials. The first attempt is rejected; submit again to continue. | Submit the test account. The first attempt is rejected; the next succeeds. | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M101 | Installation ends with an uncertain result. Check the last activity and confirm a new installation remains locked. | Check the last verified activity. Starting another installation must remain unavailable. | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M102 | The first run fails at Recovery. Retry uses dummy credentials and only the simulated Recovery path. | Retry Recovery using the test account. The simulation must not repeat disk preparation. | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M103 | Reach Recovery and request shutdown. This Mac stays on and instructions remain visible. | Request shutdown from Recovery. Confirm your Mac stays on and the steps remain visible. | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M104 | Walk through the real installer screens using synthetic data. Try keyboard navigation, resize the window, and expand activity details. Reset starts a fresh simulation. | Walk through the installer with test data. Check keyboard navigation, smaller windows, and activity details. Reset starts again. | Simplify wording and clarify the next action.<br>`InstallerSimulation.swift` | Approved |
| M105 | Simulated Mac · 464 GB free | Keep — Simulated Mac · 464 GB free | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M106 | Simulated disk | Keep — Simulated disk | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M107 | 137 GB | Keep — 137 GB | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M108 | Simulated Omarchy release | Keep — Simulated Omarchy release | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M109 | SIMULATION · \(channel.rawValue.uppercased()) · Omarchy test release | Keep — SIMULATION · \(channel.rawValue.uppercased()) · Omarchy test release | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M110 | Simulated internal disk · \(scenario == .freeSpace ? "Use free space" : "Resize macOS container") | Keep — Simulated internal disk · \(scenario == .freeSpace ? "Use free space" : "Resize macOS container") | Keep; clear label, value, or technical detail.<br>`InstallerSimulation.swift` | Approved |
| M112 |  • evidence \(PlainLanguage.shortDigest($0)) |  · verification {digest} | Keep low-level identifiers in technical details; retain their exact values there.<br>`LiveInstallJournalModel.swift` | Approved |
| M113 | Outcome:  | Result: {outcome} | Simplify wording and clarify the next action.<br>`LiveInstallJournalModel.swift` | Approved |
| M114 | Omarchy Installer | Keep — Omarchy Installer | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M115 | After installation, you can choose Omarchy or macOS when you start your Mac. | When setup is complete, you can choose Omarchy or macOS at startup. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M116 | Continue | Keep — Continue | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M117 | Checking this Mac | Keep — Checking this Mac | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M118 | Reading the model, macOS version, power, FileVault, and free space. | Checking your Mac model, macOS version, power connection, FileVault, and available disk space. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M119 | Omarchy is already installed on this Mac. | Omarchy is already installed | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M120 | Updating the plan for that size… | Checking the new size… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M121 | I have a current backup and approve the disk allocation shown above. | I have a current backup and approve the disk sizes shown above. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M122 | Install | Keep — Install | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M123 | Downloading the Omarchy packages | Downloading installation files | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M124 | Checking the signed catalog… | Checking the signed release… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M125 | Downloading verified files… | Downloading installation files… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M126 | Asking the pinned engine about this disk… | Checking disk compatibility… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M127 | Building the exact plan… | Preparing your installation plan… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M128 | Authorize the changes | Authorize installation | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M129 | Retry Recovery authorization. | Authorize the Recovery step | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M130 | macOS account name | Keep — macOS account name | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M131 | Verifying | Checking your credentials… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M132 | Still working. Once the password is accepted the installer package is prepared, which takes a few minutes. | This can take a few minutes. After your credentials are accepted, the installer prepares the installation package. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M133 | macOS login password | Keep — macOS login password | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M134 | Cancel | Keep — Cancel | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M135 | Authorize | Keep — Authorize | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M136 | The user name or password is not correct. | The account name or password wasn’t accepted. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M137 | Retry only Recovery authorization? | Retry the Recovery authorization step? | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M138 | The helper will revalidate the exact plan, artifacts, disk extent, and completed read-back checkpoint, then rerun only Apple’s boot-policy authorization. It cannot resize, repartition, or rewrite the installed system. | The installer will verify the approved plan, installation files, disk location, and completed checkpoint before retrying Apple’s boot authorization. This retry cannot resize the disk, change partitions, or rewrite the installed system. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M139 | Retry Recovery authorization | Keep — Retry Recovery authorization | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M140 | Keep the lid open and power connected. | Keep your Mac open and connected to power. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M141 | Live progress is unavailable. The installation continues; the sealed journal is still verified when it finishes. | Live progress is unavailable. The installer will verify the installation record when it receives a result. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M142 | Verifying machine owner… | Checking your macOS account… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M143 | Preparing the space | Preparing disk space | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M144 | Installing the boot files | Installing boot files | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M145 | Handing off to Recovery | Preparing the Recovery step | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M146 | Checking the disk… | Keep — Checking the disk… | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M147 | Removing the old Omarchy… | Removing the previous Omarchy installation… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M148 | Preparing space… | Preparing disk space… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M149 | Writing boot files… | Keep — Writing boot files… | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M150 | Handing off to Recovery… | Preparing the Recovery step… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M151 | Setting the boot policy… | Authorizing startup… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M152 | Handing off installation media… | Preparing installation media… | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M153 | Installing Omarchy… | Keep — Installing Omarchy… | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M154 | The old Omarchy is removed | Previous Omarchy installation removed | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M155 | Space for Omarchy is reserved | Disk space reserved for Omarchy | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M156 | Boot files are written and verified | Boot files written and verified | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M157 | Ready for the Recovery step | Ready for Recovery | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M158 | Started removing the old Omarchy | Started removing the previous Omarchy installation | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M159 | Started preparing space | Started preparing disk space | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M160 | Started writing boot files | Keep — Started writing boot files | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M161 | Started the Recovery handoff | Started preparing the Recovery step | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M162 | Follow the steps below to install | Finish setup in Recovery | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M163 | Shut down your Mac | Shut down | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M164 | Shut down this Mac now? | Keep — Shut down this Mac now? | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M165 | After it turns off, hold the power button until “Loading startup options” appears, then pick Omarchy → Finish Installation and sign in. | Save your work before shutting down. When your Mac is off, hold the power button until “Loading startup options” appears. Choose Omarchy → Finish Installation, then sign in with your macOS account. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M166 | Shut Down | Shut down | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M167 | Attach the installation media | Connect the installation media | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M168 | Shut down | Keep — Shut down | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M169 | After the Mac is off, hold the power button until startup options appear | When your Mac is off, press and hold the power button until startup options appear. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M170 | Pick Omarchy → Finish Installation, then sign in with your macOS account | Choose Omarchy → Finish Installation, then sign in with your macOS account. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M171 | Hold the power button | Hold the power button until startup options appear. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M172 | Omarchy is installed | Keep — Omarchy is installed | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M173 | Start over | Keep — Start over | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M174 | Download the installer | Keep — Download the installer | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M175 | BETA | RELEASE CANDIDATE | Use release candidate consistently; RC and beta are different release stages.<br>`PlainLanguage.swift` | Approved |
| M176 | Release Channel | Release channel | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M177 | Boot chain | Startup sequence | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M178 | m1n1 → U-Boot → GRUB → Omarchy | Keep — m1n1 → U-Boot → GRUB → Omarchy | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M179 | Read-back | File verification | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M180 | installed files re-hashed and matched | Installed files match the verified release | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M181 | untouched, full security | Existing macOS installation retained | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M182 | Recovery | Keep — Recovery | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M183 | partition intact | Recovery partition verified | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M184 | The helper accepted the exact plan and installation is continuing. | Your approved plan was accepted. Installation is continuing. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M185 | The complete Omarchy system is installed. Shut down, hold the power button to enter 1TR Recovery, then run Finish Installation to establish boot policy. | Omarchy’s files are installed. Finish setup in Recovery to allow your Mac to start Omarchy. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M186 | Preparation completed. Attach the verified installation media to continue. | Preparation is complete. Connect the verified installation media to continue. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M187 | Installation completed. Boot and verify the installed Omarchy system. | Installation is complete. Start Omarchy and check that it works. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M188 | The engine stopped safely and requires manual recovery before continuing. | Installation needs manual recovery before it can continue. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M189 | This Mac isn’t supported yet | Keep — This Mac isn’t supported yet | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M190 | Each model is tested and signed off individually. Nothing was downloaded or changed. | This Mac model has not been approved for this release. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M191 | The model list is signed and fails closed. Updates can remove a model, never add one. New models arrive only in a new signed release, after physical testing. | Each Mac model requires physical testing before it is included in a signed installer release. Catalog updates can withdraw support; adding a model requires a new signed release. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M192 | Blocked | Not supported | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M193 | This Mac isn’t ready yet | Keep — This Mac isn’t ready yet | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M194 | Nothing was downloaded or changed. The pinned engine could not confirm this Mac. | The installer couldn’t confirm that this Mac meets the installation requirements. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M195 | Supported | Keep — Supported | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M196 | Retry… | Try again | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M197 | The privileged helper is not installed. Run the Omarchy installer package again to install it, then reopen this app. | The system installation service is missing. Run the Omarchy installer package again, then reopen this app. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M198 | Pinned validation engine is not available in this build. Installation remains locked. | This build is missing the required validation engine. Installation is unavailable. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M199 | Pinned engine identity did not match this Mac. Installation remains locked. | The validation engine failed an identity check. Installation is unavailable. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M200 | This build has no sealed production release identity. Installation remains locked. | This build is missing a verified production release identity. Installation is unavailable. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M201 | The plan changed before approval. Prepare and review it again. | The installation plan changed. Prepare and review the new plan before continuing. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M202 | The approved plan or enabled helper is no longer available. Prepare and review the plan again. | The approved plan or installation service is no longer available. Prepare and review the plan again. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M203 | The exact Recovery retry checkpoint is no longer available. Installation remains stopped. | The verified checkpoint needed to retry Recovery authorization is unavailable. Installation remains stopped. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M204 | Read-only host and engine inspection must complete first. | Complete the Mac and disk checks before continuing. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M205 | Recovery authorization didn’t complete | Keep — Recovery authorization didn’t complete | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M206 | The disk work finished and was verified. macOS still boots. Retry the last step. | Disk preparation and file installation were verified. Retry the Recovery authorization step. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M207 | Re-enter the machine-owner password to retry only the checkpoint-bound boot-policy handoff. | Enter the authorized macOS account password again. Only the Recovery authorization step will be retried. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M208 | Nothing was changed. The helper checks the password before any disk work starts. | Your credentials were rejected before this request could change the disk. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M209 | Enter the machine owner’s macOS user name and password again. | Enter the account name and password of a macOS account authorized to install on this Mac. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M210 | The disk work finished and was verified. macOS still boots. | Disk preparation and file installation were verified. Recovery authorization is still required. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M211 | Retry only the Recovery authorization step. | Keep — Retry only the Recovery authorization step. | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M212 | The privileged helper is not responding | The installation service isn’t responding | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M213 | Nothing was changed. The helper was asked to start but did not answer, which usually means its installation is broken. | The app couldn’t get a response from the installation service. Installation has not started. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M214 | Reinstall the Omarchy installer package, then reopen this app. | Run the Omarchy installer package again, then reopen this app. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M215 | The privileged helper is not reachable | Connection to the installation service was lost | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M216 | Contact with the helper was lost. Disk changes may have started; the outcome is not yet confirmed. | Disk changes may have started. The app cannot yet confirm the installation result. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M217 | Keep power connected. Preserve the details below and review the trusted run journal before another installation attempt. | Keep your Mac connected to power. Save the error details and check the verified installation record before trying again. | Pair with an actionable way to save/view the existing installation record.<br>`PlainLanguage.swift` | Approved |
| M218 | An installation appears to be in progress | An installation may already be running | Simplify wording and clarify the next action.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M219 | Do not power off this Mac. Quit the app and reopen it later; the running installation keeps its own journal. | Keep your Mac powered on. An installation may still be running; check its installation record before starting another attempt. | Pair with an actionable way to save/view the existing installation record.<br>`PlainLanguage.swift` | Approved |
| M220 | The privileged helper refused this request | The installation service couldn’t complete the request | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M221 | The helper returned an error. This response alone does not establish whether disk changes started. | The service returned an error. The app cannot confirm whether disk changes have started. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M222 | Preserve the details and review the trusted run journal before another attempt. | Save the error details and check the verified installation record before trying again. | Pair with an actionable way to save/view the existing installation record.<br>`PlainLanguage.swift`, `PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M223 | The installation outcome is not confirmed | The installation result is unknown | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M224 | The helper did not return a confirmed result. Disk changes may have started. | The installation service did not return a verified result. Disk changes may have started. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M225 | Do not power off this Mac. Quit the app and reopen it later. | Keep your Mac powered on. Check the existing installation before trying again. | Pair with an actionable way to save/view the existing installation record.<br>`PlainLanguage.swift` | Approved |
| M226 | Nothing was changed. | This request did not change the disk. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M227 | Model \(identifier) is not in the signed catalog. | This release does not support Mac model {identifier}. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M228 | The privileged helper stopped the installation | The installation service reported an error | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M229 | The helper stopped with an error. Review the last verified checkpoint to determine what completed. | Check the last verified installation step to see what completed. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M230 | There is not enough eligible space | There isn’t enough usable disk space | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M231 | No disk allocation meets the installation requirements. No disk changes were made. | The installer couldn’t find a disk allocation that meets its requirements. The disk has not been changed. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M232 | Free up space in macOS, then check again. | Keep — Free up space in macOS, then check again. | Keep only for space-related failures; generic planning failures need a different action.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M233 | The download was interrupted | The network request didn’t finish | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M234 | The network request did not complete. Nothing was installed. | Check your internet connection before continuing. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M235 | Check your connection, then try again. | Check your internet connection, then try again. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M236 | The plan could not be built | An installation plan couldn’t be prepared | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M237 | Nothing was downloaded or changed beyond verified files. The pinned engine did not offer a usable place for Omarchy. | The installer couldn’t prepare a valid disk plan. Installation has not started. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M238 | This installer is out of date | Keep — This installer is out of date | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M239 | Nothing was downloaded. Omarchy now needs installer \(minimum) or newer, and this one is \(current). | This release requires installer {minimum} or later. You’re using {current}. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M240 | Download the current installer, run it, then open the app again. | Download and run the latest installer package, then reopen this app. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M241 | This Mac is not supported yet | This Mac isn’t supported yet | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M242 | This Mac is not in the signed catalog | This release doesn’t support this Mac | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M243 | Nothing was downloaded. The signed catalog does not list \(identifier). | Mac model {identifier} is not listed in this release’s signed support catalog. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M244 | The signed catalog is incomplete | Installation files aren’t listed for this Mac | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M245 | It names this Mac but not the files to install, so nothing was downloaded. | The signed release supports this Mac but doesn’t provide its installation file details. Installation cannot continue. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M246 | Check again later. | Keep — Check again later. | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M247 | A downloaded file did not match the signed catalog | An installation file couldn’t be verified | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M248 | The file was discarded. Nothing was installed and nothing was changed. | The file did not pass verification. Installation cannot continue. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M249 | Check again to download the files fresh. | Try downloading the installation files again. | Verify retry can recover the relevant cached-file conflict before promising it.<br>`PlainLanguage.swift` | Approved |
| M250 | The verified download did not complete | The installation files couldn’t be prepared | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M251 | Nothing was installed and nothing was changed. | Installation has not started. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift` | Approved |
| M252 | Check your network connection and try again. | Review the error details, then try again. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift`, `PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M253 | This build cannot install anything | Installation is unavailable in this build | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M254 | No Omarchy release was found | No release is available on this channel | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M255 | This release channel has nothing published yet, so there was nothing to download. | No downloadable release was found on the selected channel. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M256 | Try another channel under Release Channel in the menu bar, or check again later. | Choose another release channel from the menu bar, or check again later. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M257 | The release server did not answer properly | The release server returned an error | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M258 | Nothing was downloaded and nothing was changed. | Installation has not started. | Conditional: use only where verified evidence supports this claim; otherwise omit the assurance.<br>`PlainLanguage.swift`, `PlainLanguage.swift` | Approved |
| M259 | The published release could not be read | The release couldn’t be verified | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M260 | What the server returned was not a valid signed release, so nothing was downloaded. | The server response did not pass release verification. Installation cannot continue. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M261 | The release could not be reached | The release is unavailable | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M262 | The signed catalog was rejected | The support catalog couldn’t be verified | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M263 | Nothing was downloaded. The catalog must be signed, current, and newer than the one already accepted. | The catalog did not meet the installer’s signature or version requirements. Installation cannot continue. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M264 | Try again later, or install a newer signed release. | Try again later, or download the latest installer. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M265 | Review the last trusted checkpoint before continuing. Nothing continues automatically. | Review the last verified installation step before continuing. | Simplify wording and clarify the next action.<br>`PlainLanguage.swift` | Approved |
| M266 | If execution started, keep power connected and review the trusted run journal before another attempt. | If installation has started, keep your Mac connected to power and check the verified installation record before trying again. | Pair with an actionable way to save/view the existing installation record.<br>`PlainLanguage.swift` | Approved |
| M267 | \(Int((count / gb).rounded())) GB | Keep — \(Int((count / gb).rounded())) GB | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M268 | \(Int((count / mb).rounded())) MB | Keep — \(Int((count / mb).rounded())) MB | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M269 | \(Int((count / kb).rounded())) KB | Keep — \(Int((count / kb).rounded())) KB | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |
| M270 | \(value) bytes | Keep — \(value) bytes | Keep; clear label, value, or technical detail.<br>`PlainLanguage.swift` | Approved |

## Runtime and diagnostic templates

| ID | Current source/value | Recommendation | Approval |
| --- | --- | --- | --- |
| D001 | Unknown event/checkpoint identifiers, sometimes with underscores replaced by spaces | Show “Additional installation activity” in the summary and preserve the exact identifier in details. | Approved |
| D002 | Arbitrary error descriptions and underlying engine/service diagnostics | Preserve verbatim in copyable technical details; lead with the relevant plain-language error above. | Approved |
| D003 | Runtime host blocking reason | Preserve the factual reason; use a concise heading and supported next action. | Approved |
| D004 | Runtime model, storage, file, release and verification identifiers | Retain exact values in details; use human-readable names in the main layout. | Approved |
| D005 | Unknown Recovery instruction token | Show an explicit unsupported-instruction error; do not guess a recovery action. | Approved |
| D006 | Debug-only simulation refusal/startup diagnostics | Keep as technical startup diagnostics; explain that simulation needs a debug build. | Approved |

Inventory note: M111 was the NSError domain “Simulation”, a program identifier rather than application copy, and is intentionally excluded. There are 269 authored text entries plus six runtime/diagnostic categories. Approval of wording that makes a safety claim is conditional on the matching execution evidence, not permission to weaken a control.

## Implementation notes

- M181 and M183: removed the two completion assurances because they had no separate verification evidence.
- M050: narrowed the banner to “No installation changes to your Mac” so it does not imply that normal app caches are absent.
- M232: retained the free-space remedy only for allocation failures; generic planning errors now point to error details and a fresh check.
- D001: unknown activity is explicitly labeled, with its original identifier retained in activity details.
- D005: unsupported Recovery tokens now display an explicit instruction error rather than an unexplained token.
- Authorization actions use the approved layout wording: “Authorize & install” and “Authorize Recovery”.
- Debug: 292 tests passed. Release: 287 tests passed. Strict Swift formatting and patch whitespace checks passed.
