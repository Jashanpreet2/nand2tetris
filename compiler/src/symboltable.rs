use std::collections::HashMap;

use crate::symboltable::SymbolKind::*;

enum SymbolKind {
    Static,
    Arg,
    Field,
    Var,
}

struct SymbolInfo {
    var_type: String,
    kind: SymbolKind,
    index: usize,
}

struct SymbolTable {
    table: HashMap<String, SymbolInfo>,
    static_index: usize,
    arg_index: usize,
    field_index: usize,
    var_index: usize,
}

impl SymbolTable {
    pub fn create() -> Self {
        SymbolTable {
            table: HashMap::new(),
            static_index: 0,
            arg_index: 0,
            field_index: 0,
            var_index: 0,
        }
    }

    pub fn add(&mut self, name: &str, var_type: &str, kind: SymbolKind) {
        let index = match kind {
            Static => {
                self.static_index += 1;
                self.static_index - 1
            }
            Arg => {
                self.arg_index += 1;
                self.arg_index - 1
            }
            Field => {
                self.field_index += 1;
                self.field_index - 1
            }
            Var => {
                self.var_index += 1;
                self.var_index - 1
            }
        };
        self.table.insert(
            name.to_string(),
            SymbolInfo {
                var_type: var_type.to_string(),
                kind: kind,
                index: index,
            },
        );
    }

    pub fn contains(&self, name: &str) -> bool{
        return self.table.contains_key(name);
    }

    pub fn get(&self, name: &str) -> &SymbolInfo {
        return self.table.get(name).unwrap();
    }
}
