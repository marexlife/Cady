public struct Guid: Hashable {
    private var value: Int64 = 0

    internal init(keys children: [Guid: Managed]) {
        for usedId in children.keys {
            if usedId.value != value {
                break
            }

            value += 1
        }
    }
}
