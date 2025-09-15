extends Node
var save_payload = true
var refreshToken=""
var authToken =""
#var serverURL = "http://localhost:6060"
var serverURL = "https://pugad-maharlika-backend.onrender.com"
var appURL = "http://pugadmaharlika.site"
#var serverURL = "http://192.168.5.88:5050"
var payload = null
var profile_image = null
var img_url = ""


func get_serverUrl():
	return serverURL
	
func get_payload():
	var data = payload
	payload = null
	return data

func has_payload():
	if payload:
		return true
	return false

func _on_request_completed(result, response_code, headers, body, http_request):
	var json = (JSON.parse(body.get_string_from_utf8())).result
	if save_payload:
		payload = json

	http_request.queue_free()
	
func _on_email_request_completed(result, response_code, headers, body, http_request):
	http_request.queue_free()
	
func _on_image_request_completed(result, response_code, headers, body, http_request):
	if save_payload:
		var file_type = extract_file_type(img_url)
		
		if file_type == "png":
			var pngimage = Image.new()  # Create a new Image
			var pngerr = pngimage.load_png_from_buffer(body)
			
			if pngerr == OK:
				profile_image = pngimage
			
		if file_type == "jpg":
			var jpgimage = Image.new()  # Create a new Image
			var jpgerr = jpgimage.load_jpg_from_buffer(body)  # Load the image from the response body (binary data)
			
			if jpgerr == OK:
				profile_image = jpgimage
		
	http_request.queue_free()

func extract_file_type(url):
	var segments = url.split("/")
	var filename = segments[segments.size() - 1]
	var name_parts = filename.split(".")
	var file_extension = name_parts[name_parts.size() - 1].to_lower()

	if file_extension == "jpg" or file_extension == "JPG":
		return "jpg"
	elif file_extension == "png" or file_extension == "PNG":
	   return "png"
	else:
		print("Unsupported file format.")

func handle_get_request(is_saved, url, use_ssl=true):
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.connect("request_completed", self, "_on_request_completed", [http_request])
	save_payload = is_saved
	var headers =  [
		"Content-Type: application/json",
		"x-auth-token: " + DataStorage.get_jwt_token(),
		"x-refresh-token: " + DataStorage.get_refresh_token()
	]
	var error = http_request.request(serverURL+url, headers, use_ssl, HTTPClient.METHOD_GET, '{}')
	if error != OK:
		print("Failed to send request: ", error)
	if not is_saved:
		save_payload = false


func handle_image_get_request(is_saved, url, use_ssl=true):
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.connect("request_completed", self, "_on_image_request_completed", [http_request])
	save_payload = is_saved
	
	img_url = url
	
	var error = http_request.request(url)
	if error != OK:
		print("Failed to send request: ", error)
	if not is_saved:
		save_payload = false

func handle_put_request(is_saved, url, data_to_send, use_ssl=true):
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.connect("request_completed", self, "_on_request_completed", [http_request])
	
	var query = JSON.print(data_to_send)
	var headers = [
		"Content-Type: application/json",
		"x-auth-token: " + DataStorage.get_jwt_token(),
		"x-refresh-token: " + DataStorage.get_refresh_token()
	]
	var error = http_request.request(serverURL+url, headers, use_ssl, HTTPClient.METHOD_PUT, query)
	if error != OK:
		print("Failed to send request: ", error)
	if not is_saved:
		save_payload = false
		
func handle_post_request(is_saved, url, data_to_send, use_ssl=true, is_local=true):
	var http_request = HTTPRequest.new()
	add_child(http_request)
	
	var main_url = serverURL
	var headers = []
	
	if not is_local:
		main_url = ""
		headers = [ "Content-Type: application/json" ]
		http_request.connect("request_completed", self, "_on_email_request_completed", [http_request])
		
	else:
		headers =[
			"Content-Type: application/json",
			"x-auth-token: " + DataStorage.get_jwt_token(),
			"x-refresh-token: " + DataStorage.get_refresh_token()
		]
		http_request.connect("request_completed", self, "_on_request_completed", [http_request])
	
	var query = JSON.print(data_to_send)
	
	var error = http_request.request(main_url+url, headers, use_ssl, HTTPClient.METHOD_POST, query)
	if error != OK:
		print("Failed to send request: ", error)
	if not is_saved:
		save_payload = false
		

func handle_init_post_request(is_saved, url, data_to_send, use_ssl=true):
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.connect("request_completed", self, "_on_request_completed", [http_request])
	
	var query = JSON.print(data_to_send)
	var headers = [
		"Content-Type: application/json",
	]
	var error = http_request.request(serverURL+url, headers, use_ssl, HTTPClient.METHOD_POST, query)
	if error != OK:
		print("Failed to send request: ", error)
	if not is_saved:
		save_payload = false
	
# is save kung mo request siyakay mag kinahanglan og... imong i save imong response
# url = Kay slash = Route ex /game/notification
#Data to send kay email og ang password imong i pasa sa json
# 
	
