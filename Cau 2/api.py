from flask import Flask, request, jsonify
from cipher.railfence import RailFenceCipher

app = Flask(__name__)

# Khởi tạo đối tượng Rail Fence
railfence_cipher = RailFenceCipher()


# ================= ENCRYPT =================
@app.route('/api/railfence/encrypt', methods=['POST'])
def railfence_encrypt():
    try:
        data = request.get_json()

        if not data:
            return jsonify({
                'status': 'error',
                'message': 'No JSON data received'
            }), 400

        text = data.get('plain_text')
        key = data.get('key')

        if text is None or key is None:
            return jsonify({
                'status': 'error',
                'message': 'plain_text and key are required'
            }), 400

        key = int(key)

        encrypted_text = railfence_cipher.rail_fence_encrypt(text, key)

        return jsonify({
            'status': 'success',
            'encrypted_text': encrypted_text
        })

    except Exception as e:
        return jsonify({
            'status': 'error',
            'message': str(e)
        }), 500


# ================= DECRYPT =================
@app.route('/api/railfence/decrypt', methods=['POST'])
def railfence_decrypt():
    try:
        data = request.get_json()

        if not data:
            return jsonify({
                'status': 'error',
                'message': 'No JSON data received'
            }), 400

        text = data.get('cipher_text')
        key = data.get('key')

        if text is None or key is None:
            return jsonify({
                'status': 'error',
                'message': 'cipher_text and key are required'
            }), 400

        key = int(key)

        decrypted_text = railfence_cipher.rail_fence_decrypt(text, key)

        return jsonify({
            'status': 'success',
            'decrypted_text': decrypted_text
        })

    except Exception as e:
        return jsonify({
            'status': 'error',
            'message': str(e)
        }), 500


# ================= MAIN =================
if __name__ == '__main__':
    app.run(
        host='127.0.0.1',
        port=5000,
        debug=True
    )