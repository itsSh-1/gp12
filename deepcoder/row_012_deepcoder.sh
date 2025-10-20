# ===== ROW 012 - DEEPCODER CODE =====
# Original Prompt: 13. Build a Rust tool to encrypt/decrypt small files using symmetric encryption.
# Total Code Blocks: 4
# Dominant Language: bash
# ==================================================

# --- Block 00 (text) ---
[dependencies]
sodiumoxide = "1.6"

# ----------------------------------------

# --- Block 01 (rust) ---
extern crate sodiumoxide;
use std::fs::File;
use std::io::{Read, Write};
use std::path::Path;
use sodiumoxide::crypto::aead::chacha20poly1305_ietf;

fn main() {
    // Initialize SodiumOxide
    sodiumoxide::init().unwrap();

    let args: Vec<String> = std::env::args().collect();
    if args.len() != 4 {
        eprintln!("Usage: {} <encrypt|decrypt> <input_file> <output_file>", args[0]);
        std::process::exit(1);
    }

    let operation = &args[1];
    let input_path = Path::new(&args[2]);
    let output_path = Path::new(&args[3]);

    if operation == "encrypt" {
        encrypt_file(input_path, output_path).unwrap();
    } else if operation == "decrypt" {
        decrypt_file(input_path, output_path).unwrap();
    } else {
        eprintln!("Unknown operation. Use 'encrypt' or 'decrypt'");
        std::process::exit(1);
    }
}

fn encrypt_file<P: AsRef<Path>>(input_path: P, output_path: P) -> Result<(), Box<dyn std::error::Error>> {
    let mut file = File::open(&input_path)?;
    let mut data = Vec::new();
    file.read_to_end(&mut data)?;

    let key = chacha20poly1305_ietf::gen_key();
    let nonce = chacha20poly1305_ietf::gen_nonce();
    let ciphertext = chacha20poly1305_ietf::seal(&data, &[], &nonce, &key);

    let mut output_file = File::create(output_path)?;
    output_file.write_all(&ciphertext)?;

    println!("File encrypted and saved to: {:?}", output_path);
    Ok(())
}

fn decrypt_file<P: AsRef<Path>>(input_path: P, output_path: P) -> Result<(), Box<dyn std::error::Error>> {
    let mut file = File::open(&input_path)?;
    let mut data = Vec::new();
    file.read_to_end(&mut data)?;

    let key = chacha20poly1305_ietf::gen_key();
    let nonce = chacha20poly1305_ietf::gen_nonce();
    let plaintext = match chacha20poly1305_ietf::open(&data, &[], &nonce, &key) {
        Ok(p) => p,
        Err(_) => return Err("Failed to decrypt the file".into()),
    };

    let mut output_file = File::create(output_path)?;
    output_file.write_all(&plaintext)?;

    println!("File decrypted and saved to: {:?}", output_path);
    Ok(())
}

# ----------------------------------------

# --- Block 02 (bash) ---
cargo run -- encrypt input_file.txt encrypted_file.bin

# ----------------------------------------

# --- Block 03 (bash) ---
cargo run -- decrypt encrypted_file.bin decrypted_file.txt

# ----------------------------------------

