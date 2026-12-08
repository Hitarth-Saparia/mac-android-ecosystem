import SwiftUI

struct FileBrowserView: View {
    let entries: [RemoteFile]
    let previewMode: Bool
    let location: FileLocation
    @State private var searchText = ""
    @State private var selectedIDs = Set<String>()
    @State private var gridMode = false

    private var filteredEntries: [RemoteFile] {
        let visible = entries.filter {
            searchText.isEmpty || $0.name.localizedCaseInsensitiveContains(searchText)
        }
        return visible.sorted {
            if $0.kind != $1.kind { return $0.kind == .folder }
            return $0.name.localizedStandardCompare($1.name) == .orderedAscending
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(location.title)
                        .font(.system(size: 19, weight: .semibold, design: .rounded))
                    Text("Android device · not connected")
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                }
                Spacer()
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("Search", text: $searchText)
                        .textFieldStyle(.plain)
                        .frame(width: 145)
                        .accessibilityLabel("Search files")
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))

                Picker("View style", selection: $gridMode) {
                    Image(systemName: "list.bullet").tag(false)
                    Image(systemName: "square.grid.2x2").tag(true)
                }
                .pickerStyle(.segmented)
                .frame(width: 70)
                .disabled(entries.isEmpty)
                .help("Switch file layout")
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)

            if previewMode {
                Label("Preview sample files — not from a connected device", systemImage: "eye")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.purple)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(.purple.opacity(0.08))
            }

            Divider()

            if entries.isEmpty {
                ContentUnavailableView(
                    "No Android device",
                    systemImage: "externaldrive.badge.questionmark",
                    description: Text("Pair a phone or tablet to browse folders you authorize on Android.")
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if gridMode {
                grid
            } else {
                table
            }

            Divider()
            HStack(spacing: 8) {
                Image(systemName: "arrow.left.arrow.right")
                    .foregroundStyle(.secondary)
                Text(previewMode ? "\(filteredEntries.count) preview items" : "Waiting for a paired device")
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Transfers unavailable")
                    .foregroundStyle(.tertiary)
            }
            .font(.system(size: 10))
            .padding(.horizontal, 18)
            .padding(.vertical, 9)
        }
        .background(Color(nsColor: .textBackgroundColor).opacity(0.35))
    }

    private var table: some View {
        Table(filteredEntries, selection: $selectedIDs) {
            TableColumn("Name") { file in
                HStack(spacing: 9) {
                    FileIcon(file: file)
                    Text(file.name)
                        .lineLimit(1)
                }
                .padding(.vertical, 2)
                .contextMenu {
                    Button("Open") {}
                        .disabled(true)
                    Divider()
                    Button("Rename…") {}
                        .disabled(true)
                    Button("Delete", role: .destructive) {}
                        .disabled(true)
                }
            }
            .width(min: 200)

            TableColumn("Size") { file in
                Text(file.sizeLabel)
                    .foregroundStyle(.secondary)
            }
            .width(90)

            TableColumn("Modified") { file in
                Text(file.modifiedAt, format: .dateTime.month(.abbreviated).day().hour().minute())
                    .foregroundStyle(.secondary)
            }
            .width(145)
        }
        .tableStyle(.inset(alternatesRowBackgrounds: true))
    }

    private var grid: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 135), spacing: 12)], spacing: 12) {
                ForEach(filteredEntries) { file in
                    VStack(alignment: .leading, spacing: 8) {
                        FileIcon(file: file)
                            .font(.system(size: 26))
                            .frame(height: 50)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text(file.name)
                            .font(.system(size: 11, weight: .medium))
                            .lineLimit(2)
                        Text(file.sizeLabel)
                            .font(.system(size: 10))
                            .foregroundStyle(.secondary)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.quaternary.opacity(0.5), in: RoundedRectangle(cornerRadius: 10))
                }
            }
            .padding(18)
        }
    }
}
