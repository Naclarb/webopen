#!/usr/bin/env bats
#
# webopen — Bats integration tests
#
# Run with:  bats tests/test_webopen.bats
#

setup() {
    # Use a temporary bookmark file so we don't touch the real one
    export WEBOPEN_TEMP_DIR=$(mktemp -d)
    export BOOKMARK_FILE="${WEBOPEN_TEMP_DIR}/bookmarks.txt"
    export WEBOPEN_BOOKMARKS="$BOOKMARK_FILE"
    mkdir -p "$(dirname "$BOOKMARK_FILE")"
    touch "$BOOKMARK_FILE"

    # Path to the webopen script
    if [[ -f "$BATS_TEST_DIRNAME/../bin/webopen" ]]; then
        export WEBOPEN="$BATS_TEST_DIRNAME/../bin/webopen"
    elif command -v webopen &>/dev/null; then
        export WEBOPEN="webopen"
    else
        export WEBOPEN="../bin/webopen"
    fi
}

teardown() {
    rm -rf "$WEBOPEN_TEMP_DIR"
}

# ----- Help & Version -----

@test "show version" {
    run "$WEBOPEN" --version
    [[ "$output" =~ "webopen version" ]]
}

@test "show help" {
    run "$WEBOPEN" --help
    [[ "$output" =~ "webopen / wi" ]]
}

@test "show help via -h" {
    run "$WEBOPEN" -h
    [[ "$output" =~ "webopen / wi" ]]
}

# ----- Add -----

@test "add a bookmark" {
    run "$WEBOPEN" add testkey "https://example.com"
    [ "$status" -eq 0 ]
    [[ "$output" =~ "已添加" ]]
    grep -q "^testkey|https://example.com" "$BOOKMARK_FILE"
}

@test "add bookmark with auto-complete URL" {
    run "$WEBOPEN" add github
    [ "$status" -eq 0 ]
    grep -q "^github|https://github.com" "$BOOKMARK_FILE"
}

@test "add bookmark with URL auto-extract" {
    run "$WEBOPEN" add "https://example.com/page"
    [ "$status" -eq 0 ]
    grep -q "^example|https://example.com/page" "$BOOKMARK_FILE"
}

@test "reject duplicate bookmark" {
    "$WEBOPEN" add dup "https://example.com"
    run "$WEBOPEN" add dup "https://other.com"
    [[ "$output" =~ "已存在" ]]
    # First entry should remain
    grep -q "^dup|https://example.com" "$BOOKMARK_FILE"
    ! grep -q "^dup|https://other.com" "$BOOKMARK_FILE"
}

# ----- List -----

@test "list empty bookmarks" {
    run "$WEBOPEN" list
    [[ "$output" =~ "暂无书签" ]]
}

@test "list non-empty bookmarks" {
    "$WEBOPEN" add a "https://a.com"
    "$WEBOPEN" add b "https://b.com"
    run "$WEBOPEN" list
    [[ "$output" =~ "书签列表" ]]
    [[ "$output" =~ "a.com" ]]
    [[ "$output" =~ "b.com" ]]
}

# ----- Remove -----

@test "remove a bookmark" {
    "$WEBOPEN" add tokill "https://example.com"
    run "$WEBOPEN" rm tokill
    [ "$status" -eq 0 ]
    [[ "$output" =~ "已删除" ]]
    ! grep -q "^tokill|" "$BOOKMARK_FILE"
}

@test "remove non-existent bookmark" {
    run "$WEBOPEN" rm nonexistent
    [[ "$output" =~ "未找到" ]]
}

# ----- Open (dry-run: verify URL is looked up) -----

@test "open bookmark by key" {
    "$WEBOPEN" add openme "https://example.com/open"
    # We can't actually open in test (no browser), verify no crash
    run "$WEBOPEN" --quiet openme
    # In WSL without interop, this exits 1 with a known message
    if [ "$status" -ne 0 ]; then
        [[ "$output" =~ "WSL Interop" || "$output" == "" ]]
    fi
}

@test "open non-existent bookmark suggests adding" {
    run "$WEBOPEN" unknownkey
    [[ "$output" =~ "是否添加" ]]
}

# ----- Export -----

@test "export as txt" {
    "$WEBOPEN" add ex "https://example.com"
    run "$WEBOPEN" export
    [[ "$output" =~ "ex|https://example.com" ]]
}

@test "export as json" {
    "$WEBOPEN" add ex "https://example.com"
    run "$WEBOPEN" export --json
    [[ "$output" =~ '"key"' ]]
    [[ "$output" =~ '"url"' ]]
}

@test "export as markdown" {
    "$WEBOPEN" add ex "https://example.com"
    run "$WEBOPEN" export --md
    [[ "$output" =~ "| 快捷键 |" ]]
    [[ "$output" =~ "| ex |" ]]
}

# ----- Global options -----

@test "quiet mode suppresses output" {
    run "$WEBOPEN" --quiet add q "https://example.com"
    [[ "$output" == "" ]]
}

@test "--browser flag is accepted" {
    run "$WEBOPEN" --browser echo add b "https://example.com"
    [ "$status" -eq 0 ]
}
