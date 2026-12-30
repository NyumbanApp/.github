#!/usr/bin/env bash
# Nyumban Forum Web App board constants (org project #9)
# Sourced by board-*.sh — do not run directly.


export GH_OWNER="NyumbanApp"
export BOARD_KEY="forum"
export BOARD_TITLE="Nyumban Forum Web App"
export BOARD_NUMBER=9
export PROJECT_ID="PVT_kwDODh8RKc4Beq5J"
export BOARD_URL="https://github.com/orgs/NyumbanApp/projects/9"
export STATUS_FIELD="PVTSSF_lADODh8RKc4Beq5JzhZDW3o"
export AREA_FIELD="PVTSSF_lADODh8RKc4Beq5JzhZDcwA"


export STATUS_BACKLOG="dd88ce1f"
export STATUS_TODO="f75ad846"
export STATUS_IN_PROGRESS="47fc9ee4"
export STATUS_IN_REVIEW="1f3cd5b8"
export STATUS_QA="93cf8730"
export STATUS_FAILED="8e303044"
export STATUS_DONE="98236657"


export AREA_FORUM_FRONTEND="b6701b44"
export AREA_FORUM_BACKEND="6efb1afe"
export AREA_DOCS="22ab0bde"
export AREA_PROCESS="3221df63"


export PRIORITY_FIELD_ID=37006962
export TYPE_BUG="IT_kwDODh8RKc4Bvrrv"
export TYPE_FEATURE="IT_kwDODh8RKc4Bvrrw"
export TYPE_TASK="IT_kwDODh8RKc4Bvrru"


status_option_id() {
  case "$(echo "$1" | tr '[:upper:]' '[:lower:]')" in
    backlog) echo "$STATUS_BACKLOG" ;;
    todo) echo "$STATUS_TODO" ;;
    "in progress"|in-progress) echo "$STATUS_IN_PROGRESS" ;;
    "in review"|in-review) echo "$STATUS_IN_REVIEW" ;;
    qa) echo "$STATUS_QA" ;;
    done) echo "$STATUS_DONE" ;;
    failed) echo "$STATUS_FAILED" ;;
    *)
      echo "Unknown status: $1 (Backlog|Todo|In Progress|In Review|QA|Failed|Done)" >&2
      return 1
      ;;
  esac
}


area_option_id() {
  case "$1" in
    "Forum Frontend") echo "$AREA_FORUM_FRONTEND" ;;
    "Forum Backend") echo "$AREA_FORUM_BACKEND" ;;
    "Docs") echo "$AREA_DOCS" ;;
    "Process") echo "$AREA_PROCESS" ;;
    *) echo "Unknown area for forum board: $1 (Forum Frontend|Forum Backend|Docs|Process)" >&2; return 1 ;;
  esac
}


type_id_for() {
  case "$(echo "$1" | tr '[:upper:]' '[:lower:]')" in
    bug) echo "$TYPE_BUG" ;;
    feature) echo "$TYPE_FEATURE" ;;
    task) echo "$TYPE_TASK" ;;
    *) echo "Unknown type: $1 (bug|feature|task)" >&2; return 1 ;;
  esac
}


normalize_priority() {
  case "$(echo "$1" | tr '[:upper:]' '[:lower:]')" in
    low) echo "Low" ;;
    medium) echo "Medium" ;;
    high) echo "High" ;;
    urgent) echo "Urgent" ;;
    *)
      echo "Unknown priority: $1 (Low|Medium|High|Urgent)" >&2
      return 1
      ;;
  esac
}


type_label_for() {
  case "$(echo "$1" | tr '[:upper:]' '[:lower:]')" in
    bug) echo "type/bug" ;;
    feature) echo "type/feature" ;;
    task) echo "type/task" ;;
    *) return 1 ;;
  esac
}


area_label_for() {
  case "$1" in
    "Forum Frontend") echo "area/forum-frontend" ;;
    "Forum Backend") echo "area/forum-backend" ;;
    "Docs") echo "area/docs" ;;
    "Process") echo "area/process" ;;
    *) echo "Unknown area label for forum board: $1" >&2; return 1 ;;
  esac
}


priority_label_for() {
  case "$(normalize_priority "$1")" in
    Urgent) echo "priority/P0-critical" ;;
    High) echo "priority/P1-high" ;;
    Medium) echo "priority/P2-medium" ;;
    Low) echo "priority/P3-low" ;;
    *) return 1 ;;
  esac
}


repo_short_name() {
  local r="$1"
  r="${r#NyumbanApp/}"
  echo "$r"
}
