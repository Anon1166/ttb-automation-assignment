def simpleCipher(encrypted,k):
    alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    decrypted_chars = []
    for char in encrypted:
        current_index = alphabet.find(char)
        new_index = (current_index - k) % 26
        decrypted_chars.append(alphabet[new_index])

    return "".join(decrypted_chars)

encrypted_string = 'VTADG'
shift_key = 2

decrypted_string = simpleCipher(encrypted_string, shift_key)

print(f"Encrypted text: {encrypted_string}")
print(f"Shift key (k): {shift_key}")
print(f"Decrypted text: {decrypted_string}")
