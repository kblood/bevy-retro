//! Text to tokens.
use adv_contract::Fault;
use std::ops::Range;

#[derive(Clone, Debug, PartialEq)]
pub enum Tok {
    Word(String),
    Text(String),
    Number(f32),
    Sign(char),
    End,
}

impl std::fmt::Display for Tok {
    fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
        match self {
            Tok::Word(w) => write!(f, "`{w}`"),
            Tok::Text(_) => write!(f, "a text in quotes"),
            Tok::Number(n) => write!(f, "`{n}`"),
            Tok::Sign(c) => write!(f, "`{c}`"),
            Tok::End => write!(f, "the end of the file"),
        }
    }
}

/// A token and where it stands.
#[derive(Clone, Debug, PartialEq)]
pub struct Token {
    pub tok: Tok,
    /// Counted from 1.
    pub line: usize,
    /// Its bytes in the text of the file; those of a text with its quotes.
    pub span: Range<usize>,
}

/// Tokens with their places. The last one is always `End`.
pub fn tokens(file: &str, text: &str, faults: &mut Vec<Fault>) -> Vec<Token> {
    let mut out = Vec::new();
    let body = text.trim_start_matches('\u{feff}');
    let (mut last, mut next) = (1, text.len() - body.len());
    for (index, whole) in body.split_inclusive('\n').enumerate() {
        let words = whole.strip_suffix('\n').map_or(whole, |w| w.strip_suffix('\r').unwrap_or(w));
        let line = index + 1;
        let from = next;
        next += whole.len();
        last = line;
        let mut fault = |text: String| faults.push(Fault { file: file.into(), line, text });
        let mut rest = words.char_indices().peekable();
        while let Some((start, c)) = rest.next() {
            let tok = match c {
                '#' => break,
                c if c.is_whitespace() => continue,
                '"' => {
                    let mut said = String::new();
                    loop {
                        match rest.next().map(|r| r.1) {
                            Some('"') => break,
                            Some('\\') => match rest.next().map(|r| r.1) {
                                Some('n') => said.push('\n'),
                                Some(c @ ('"' | '\\')) => said.push(c),
                                _ => fault("after `\\` in a text only `\"`, `\\` or `n` can follow".into()),
                            },
                            Some(c) => said.push(c),
                            None => {
                                fault("the closing `\"` is missing".into());
                                break;
                            }
                        }
                    }
                    Tok::Text(said)
                }
                c if c.is_ascii_digit() => {
                    let mut digits = String::from(c);
                    while let Some((_, d)) = rest.next_if(|(_, d)| d.is_ascii_digit() || *d == '.') {
                        digits.push(d);
                    }
                    if rest.peek().is_some_and(|(_, d)| d.is_alphabetic() || *d == '_') {
                        digits.extend(std::iter::from_fn(|| rest.next_if(|(_, d)| d.is_alphanumeric() || *d == '_').map(|r| r.1)));
                        fault(format!("`{digits}`: a name cannot begin with a digit"));
                        Tok::Word(digits)
                    } else {
                        match digits.parse() {
                            Ok(n) => Tok::Number(n),
                            Err(_) => {
                                fault(format!("`{digits}` is not a number"));
                                Tok::Number(0.0)
                            }
                        }
                    }
                }
                c if c.is_alphabetic() || c == '_' => {
                    let mut word = String::from(c);
                    while let Some((_, d)) = rest.next_if(|(_, d)| d.is_alphanumeric() || *d == '_') {
                        word.push(d);
                    }
                    Tok::Word(word)
                }
                '{' | '}' | '(' | ')' | ',' | ':' | '=' | '<' | '>' | '+' | '-' => Tok::Sign(c),
                '“' | '”' | '„' => {
                    fault("a text needs straight quotes: `\"`".into());
                    break;
                }
                c => {
                    fault(format!("`{c}` means nothing here"));
                    continue;
                }
            };
            let end = rest.peek().map_or(words.len(), |r| r.0);
            out.push(Token { tok, line, span: from + start..from + end });
        }
    }
    out.push(Token { tok: Tok::End, line: last, span: text.len()..text.len() });
    out
}
