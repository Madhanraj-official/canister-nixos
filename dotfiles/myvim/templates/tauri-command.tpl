// Tauri command template
#[tauri::command]
fn {{*camel_case_file*}}() -> String {
    // {{*cursor*}}
    "Response from Tauri command".to_string()
}
{{*end*}}