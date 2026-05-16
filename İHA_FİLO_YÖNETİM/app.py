from flask import Flask, jsonify
from flask_cors import CORS
import mysql.connector
from flask import request

app = Flask(__name__)
CORS(app) 


def get_db_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="12345678", 
        database="iha_filo_yonetimi"
    )

@app.route('/api/sicil/<kuyruk_no>', methods=['GET'])
def iha_sicili_getir(kuyruk_no):
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        
        
        sorgu = """
        SELECT 
            i.kuyruk_no AS 'İHA Kuyruk No',
            i.model AS 'Model',
            i.durum AS 'Güncel Durum',
            COUNT(DISTINCT g.gorev_id) AS 'Çıktığı Toplam Görev',
            COUNT(h.tespit_id) AS 'Toplam Hedef Tespiti'
        FROM 
            IHA i
        LEFT JOIN 
            Gorev g ON i.iha_id = g.iha_id
        LEFT JOIN 
            Ucus_Telemetri t ON g.gorev_id = t.gorev_id
        LEFT JOIN 
            Tespit_Edilen_Hedefler h ON t.telemetri_id = h.telemetri_id
        WHERE 
            i.kuyruk_no = %s
        GROUP BY 
            i.kuyruk_no, i.model, i.durum;
        """
        
       
        cursor.execute(sorgu, (kuyruk_no,))
        
        
        sonuclar = cursor.fetchall()
            
        cursor.close()
        conn.close()

        
        if sonuclar:
            return jsonify(sonuclar[0])
        else:
            return jsonify({"hata": "Bu kuyruk numarasina ait IHA bulunamadi"}), 404

    except Exception as e:
        return jsonify({"sistem_hatasi": str(e)}), 500
    

@app.route('/api/istatistikler', methods=['GET'])
def istatistikleri_getir():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        
        cursor.execute("SELECT model, SUM(toplam_ucus_saati) as toplam_saat FROM IHA GROUP BY model")
        sonuclar = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify(sonuclar)
    except Exception as e:
        return jsonify({"hata": str(e)}), 500
    

@app.route('/api/personeller', methods=['GET'])
def personelleri_getir():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT ad_soyad, rol, sertifika_no FROM Personel")
        sonuclar = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify(sonuclar)
    except Exception as e:
        return jsonify({"hata": str(e)}), 500


@app.route('/api/gorevler', methods=['GET'])
def gorevleri_getir():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        
        sorgu = """
        SELECT 
            g.gorev_tipi, 
            CAST(g.kalkis_zamani AS CHAR) as kalkis, 
            i.kuyruk_no, 
            p.ad_soyad as pilot
        FROM Gorev g
        JOIN IHA i ON g.iha_id = i.iha_id
        JOIN Personel p ON g.sorumlu_pilot_id = p.personel_id
        ORDER BY g.kalkis_zamani DESC;
        """
        cursor.execute(sorgu)
        sonuclar = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify(sonuclar)
    except Exception as e:
        return jsonify({"hata": str(e)}), 500
    


@app.route('/api/ihalar', methods=['GET'])
def iha_listesi_getir():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT kuyruk_no FROM IHA")
        sonuclar = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify(sonuclar)
    except Exception as e:
        return jsonify({"hata": str(e)}), 500


@app.route('/api/telemetri', methods=['GET'])
def telemetri_getir():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        
        sorgu = """
            SELECT 
                CAST(t.zaman_damgasi AS CHAR) as zaman_damgasi, 
                i.kuyruk_no, 
                t.enlem, 
                t.boylam, 
                t.irtifa_metre, 
                t.hiz_knot, 
                t.batarya_yuzdesi 
            FROM Ucus_Telemetri t
            LEFT JOIN Gorev g ON t.gorev_id = g.gorev_id
            LEFT JOIN IHA i ON g.iha_id = i.iha_id
            ORDER BY t.zaman_damgasi DESC 
            LIMIT 50
        """
        cursor.execute(sorgu)
        sonuclar = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify(sonuclar)
    except Exception as e:
        return jsonify({"hata": str(e)}), 500


@app.route('/api/personel/ekle', methods=['POST'])
def personel_ekle():
    try:
        veri = request.json 
        conn = get_db_connection()
        cursor = conn.cursor()
        sorgu = "INSERT INTO Personel (ad_soyad, rol, sertifika_no) VALUES (%s, %s, %s)"
        cursor.execute(sorgu, (veri['ad_soyad'], veri['rol'], veri['sertifika_no']))
        conn.commit() 
        cursor.close()
        conn.close()
        return jsonify({"mesaj": "Personel başarıyla eklendi!"}), 201
    except Exception as e:
        return jsonify({"hata": str(e)}), 500
    

if __name__ == '__main__':
    app.run(debug=True, port=5000)