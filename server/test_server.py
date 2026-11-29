import unittest
from unittest.mock import patch
import io,json
import server
class ServerTest(unittest.TestCase):
    def test_retrieve(self):
        self.assertEqual(server.retrieve("price free")[0]["id"],"price")
        self.assertEqual(server.retrieve("unrelated astrophysics"),[])
    def test_redaction(self):
        self.assertNotIn("1234",server.clean("ID 1234 5678 9012"))
    def test_invalid_image(self):
        with self.assertRaises(ValueError): server.ocr({"image":"YWJj"})
    def test_model_source_filter(self):
        result={"message":{"content":json.dumps({"reply":"Test","sources":["price","invented"],"proposal":{}})}}
        with patch.dict("os.environ",{"OLLAMA_URL":"http://ollama:11434"}), patch("urllib.request.urlopen",return_value=io.BytesIO(json.dumps(result).encode())):
            self.assertEqual(server.ask_model({"text":"free price","lang":"en"})["sources"],["price"])
